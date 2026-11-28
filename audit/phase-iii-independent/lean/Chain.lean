import Lean.Replay
import Lean.Util.Path
import Lean.Util.CollectAxioms

open Lean

/-
Copyright (c) 2023 Kim Morrison. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kim Morrison
-/
namespace DirectKernel

namespace Replay

structure Context where
  newConstants : Std.HashMap Name ConstantInfo

structure State where
  env : Kernel.Environment
  remaining : NameSet := {}
  pending : NameSet := {}
  postponedConstructors : NameSet := {}
  postponedRecursors : NameSet := {}

abbrev M := ReaderT Context <| StateRefT State IO

/-- Check if a `Name` still needs processing. If so, move it from `remaining` to `pending`. -/
def isTodo (name : Name) : M Bool := do
  let r := (← get).remaining
  if r.contains name then
    modify fun s => { s with remaining := s.remaining.erase name, pending := s.pending.insert name }
    return true
  else
    return false

/-- Use the current `Environment` to throw a `Kernel.Exception`. -/
def throwKernelException (ex : Kernel.Exception) : M Unit := do
  throw <| .userError <| (← ex.toMessageData {} |>.toString)

/-- Add a declaration, possibly throwing a `Kernel.Exception`. -/
def addDecl (d : Declaration) : M Unit := do
  match (← get).env.addDeclCore 0 d none with
  | .ok env => modify fun s => { s with env := env }
  | .error ex => throwKernelException ex

mutual
/--
Check if a `Name` still needs to be processed (i.e. is in `remaining`).

If so, recursively replay any constants it refers to,
to ensure we add declarations in the right order.

The construct the `Declaration` from its stored `ConstantInfo`,
and add it to the environment.
-/
partial def replayConstant (name : Name) : M Unit := do
  if ← isTodo name then
    let some ci := (← read).newConstants[name]? | unreachable!
    replayConstants ci.getUsedConstantsAsSet
    -- Check that this name is still pending: a mutual block may have taken care of it.
    if (← get).pending.contains name then
      match ci with
      | .defnInfo   info =>
        addDecl (Declaration.defnDecl   info)
      | .thmInfo    info =>
        addDecl (Declaration.thmDecl    info)
      | .axiomInfo  info =>
        unless #[`propext, `Classical.choice, `Quot.sound].contains info.name do
          throw <| IO.userError s!"Unapproved axiom {info.name}"
        addDecl (Declaration.axiomDecl info)
      | .opaqueInfo info =>
        addDecl (Declaration.opaqueDecl info)
      | .inductInfo info =>
        let lparams := info.levelParams
        let nparams := info.numParams
        let all ← info.all.mapM fun n => do pure <| ((← read).newConstants[n]!)
        for o in all do
          modify fun s =>
            { s with remaining := s.remaining.erase o.name, pending := s.pending.erase o.name }
        let ctorInfo ← all.mapM fun ci => do
          pure (ci, ← ci.inductiveVal!.ctors.mapM fun n => do
            pure ((← read).newConstants[n]!))
        -- Make sure we are really finished with the constructors.
        for (_, ctors) in ctorInfo do
          for ctor in ctors do
            replayConstants ctor.getUsedConstantsAsSet
        let types : List InductiveType := ctorInfo.map fun ⟨ci, ctors⟩ =>
          { name := ci.name
            type := ci.type
            ctors := ctors.map fun ci => { name := ci.name, type := ci.type } }
        addDecl (Declaration.inductDecl lparams nparams types false)
      -- We postpone checking constructors,
      -- and at the end make sure they are identical
      -- to the constructors generated when we replay the inductives.
      | .ctorInfo info =>
        modify fun s => { s with postponedConstructors := s.postponedConstructors.insert info.name }
      -- Similarly we postpone checking recursors.
      | .recInfo info =>
        modify fun s => { s with postponedRecursors := s.postponedRecursors.insert info.name }
      | .quotInfo _ =>
        unless ((← get).env.find? `Quot).isSome do
          addDecl (Declaration.quotDecl)
      modify fun s => { s with pending := s.pending.erase name }

/-- Replay a set of constants one at a time. -/
partial def replayConstants (names : NameSet) : M Unit := do
  for n in names do replayConstant n

end

/--
Check that all postponed constructors are identical to those generated
when we replayed the inductives.
-/
def checkPostponedConstructors : M Unit := do
  for ctor in (← get).postponedConstructors do
    match (← get).env.find? ctor, (← read).newConstants[ctor]? with
    | some (.ctorInfo info), some (.ctorInfo info') =>
      if ! (info == info') then throw <| IO.userError s!"Invalid constructor {ctor}"
    | _, _ => throw <| IO.userError s!"No such constructor {ctor}"

/--
Check that all postponed recursors are identical to those generated
when we replayed the inductives.
-/
def checkPostponedRecursors : M Unit := do
  for ctor in (← get).postponedRecursors do
    match (← get).env.find? ctor, (← read).newConstants[ctor]? with
    | some (.recInfo info), some (.recInfo info') =>
      if ! (info == info') then throw <| IO.userError s!"Invalid recursor {ctor}"
    | _, _ => throw <| IO.userError s!"No such recursor {ctor}"

end Replay

open Replay

/--
"Replay" some constants into an `Environment`, sending them to the kernel for checking.

Throws a `IO.userError` if the kernel rejects a constant,
or if there are malformed recursors or constructors for inductive types.
-/
def replay (newConstants : Std.HashMap Name ConstantInfo) (env : Kernel.Environment) : IO Kernel.Environment := do
  let mut remaining : NameSet := ∅
  for (n, ci) in newConstants.toList do
    if ci.isUnsafe || ci.isPartial then throw (IO.userError s!"Nonlogical dependency: {n}")
    remaining := remaining.insert n
  let (_, s) ← StateRefT'.run (s := { env, remaining }) do
    ReaderT.run (r := { newConstants }) do
      for n in remaining do
        replayConstant n
      checkPostponedConstructors
      checkPostponedRecursors
  return s.env

end DirectKernel

/-- Follow proof bodies as well as types, and include the whole mutual inductive
block for the kernel replay. The replay starts with the empty kernel. -/
partial def visit (env base : Environment) (n : Name) :
    StateT (Std.HashMap Name ConstantInfo) IO Unit := do
  if base.contains n || (← get).contains n then return
  let some c := env.checked.get.find? n | throw (IO.userError s!"Missing {n}")
  if c.isUnsafe || c.isPartial then throw (IO.userError s!"Unexpected declaration {n}")
  modify (·.insert n c)
  for d in c.getUsedConstantsAsSet do visit env base d
  if let .inductInfo info := c then
    for d in info.all do visit env base d
  if let .ctorInfo info := c then visit env base info.induct

def main : IO Unit := do
  initSearchPath (← findSysroot)
  let env ← importModules #[{module := `PhaseIII}] {}
  let base ← mkEmptyEnvironment 0
  unless base.constants.toList.isEmpty do throw (IO.userError "Kernel base is nonempty")
  let targets := #[`PackingPhaseIII.unrestricted_five_ninths,
    `PackingPhaseIII.minimum_waste_lower_bound, `PackingPhaseIII.half_integer_square_root]
  let mut decls : Std.HashMap Name ConstantInfo := {}
  for t in targets do
    if base.contains t then throw (IO.userError "Target is preloaded")
    let (_, st) := ((CollectAxioms.collect t).run env).run {}
    let ax := st.axioms.qsort Name.quickLt
    if ax.size != 3 || !(ax.all fun a => #[`propext,`Classical.choice,`Quot.sound].contains a) then
      throw (IO.userError s!"Unexpected axioms {ax}")
    IO.println s!"{t}: {st.visited.size} reachable declarations including foundations; axioms {ax}"
    if t == `PackingPhaseIII.unrestricted_five_ninths then
      for n in #[`PackingPhaseIII.paired_local_rigidity, `PackingPhaseIII.wall_local_rigidity,
          `PackingPhaseIII.edited_waste, `PackingPhaseIII.coefficient_cutoff,
          `PackingPhaseIII.good_rows, `PackingPhaseIII.packing_balance, `PackingPhaseIII.macro_balance,
          `PackingPhaseIII.resolved_fields, `PackingPhaseIII.interior_coherence,
          `PackingPhaseIII.selected_rows, `PackingAudit.small_error] do
        unless st.visited.contains n do throw (IO.userError s!"Expected dependency missing: {n}")
        IO.println s!"Reachable from principal proof: {n}"
    let (_, next) ← (visit env base t).run decls
    decls := next
  IO.println s!"Dependencies to replay: {decls.size}; base module count: {base.header.moduleNames.size}"
  (← IO.getStdout).flush
  let checked ← DirectKernel.replay decls base.checked.get
  for t in targets do
    match checked.find? t, env.find? t with
    | some (.thmInfo a), some (.thmInfo b) =>
      unless a.type == b.type do throw (IO.userError s!"Type mismatch for {t}")
      IO.println s!"Passed {t}"
    | _, _ => throw (IO.userError s!"Missing theorem {t}")
