import Lean.Replay
import Lean.Util.Path

open Lean

/-- Recheck the private project and audit declarations in an environment
initially containing only their external library imports. -/
def main : IO Unit := do
  initSearchPath (← findSysroot)
  let project (m : Name) := m == `Audit || (`PhaseIII).isPrefixOf m
  let full ← importModules #[{module := `PhaseIII}] {}
  let modules := full.header.moduleNames
  let external := (modules.filter fun m => !(project m)).map fun m => ({module := m} : Import)
  let base ← importModules external {}
  let target := `PackingPhaseIII.unrestricted_five_ninths
  let corollary := `PackingPhaseIII.half_integer_square_root
  if base.contains target || base.contains corollary then
    throw <| IO.userError "The base environment already contains a target."
  let mut decls : Std.HashMap Name ConstantInfo := {}
  for m in full.header.modules, data in full.header.moduleData do
    if project m.module then
      for ci in data.constants do
        decls := decls.insert ci.name ci
  unless decls.contains target && decls.contains corollary do
    throw <| IO.userError "The private build is missing a target."
  let checked ← base.replay decls
  for name in #[target, corollary] do
    match checked.find? name, full.find? name with
    | some (.thmInfo a), some (.thmInfo b) =>
      unless a.type == b.type do
        throw <| IO.userError s!"Statement mismatch for {name}."
      IO.println s!"Rechecked {name}"
    | _, _ => throw <| IO.userError s!"Missing checked theorem {name}."
