import PhaseIII.Residuals

open Set Complex MeasureTheory PackingPhaseIII PackingAudit
open scoped BigOperators

namespace IndependentExterior

/-- Complete a physical phase signal before convolving it. Exterior data may
extend to infinity. The interior and exterior contributions share one unit bound. -/
noncomputable def complete {L : ℝ} {n : ℕ} (P : Packing L n) (p : Mode)
    (outside : ℂ → ℂ) : ℂ → ℂ := by
  classical
  exact (container 1).piecewise (tileSignal P p.phase) outside

theorem complete_unit {L : ℝ} {n : ℕ} (P : Packing L n) (p : Mode)
    (outside : ℂ → ℂ) (ho : ∀ z, ‖outside z‖ ≤ 1) (z : ℂ) :
    ‖complete P p outside z‖ ≤ 1 := by
  classical
  by_cases hz : z ∈ container 1
  · simpa [complete,hz] using signal_bound P p.phase zero_le_one (fun i => (mode_phase_norm p _).le) z
  · simpa [complete,hz] using ho z

/-- A single whole-plane commutator pays for the mesh replacement and exterior
strip multiplication together. The smoothed complete field has norm at most one. -/
theorem complete_commutation {L η σ : ℝ} (hp : 0<η) (hs : 0<σ) {m n : ℕ}
    (P : Packing L n) (p : Mode) (v : Cell (m+1) → ℝ) (side : ((m+1:ℕ):ℝ)*σ=1)
    (outside : ℂ → ℂ) (mo : Measurable outside) (ho : ∀ z, ‖outside z‖ ≤ 1) :
    let f := complete P p outside
    let β := field σ v
    (∀ Z, ‖smooth (productK η) f Z‖ ≤ 1) ∧
      MassBound (fun Z => smooth (productK η) (fun x => (β x:ℂ)*tileSignal P p.phase x) Z -
        (β Z:ℂ)*smooth (productK η) f Z)
        (2*η*(σ*∑ e : Face m, |(ends 0 v e).1-(ends 0 v e).2|)) := by
  classical
  intro f β
  have mΩ : MeasurableSet (container 1) := by
    exact (measurableSet_le measurable_const Complex.continuous_re.measurable).inter
      ((measurableSet_le Complex.continuous_re.measurable measurable_const).inter
      ((measurableSet_le measurable_const Complex.continuous_im.measurable).inter
      (measurableSet_le Complex.continuous_im.measurable measurable_const)))
  have mf : Measurable f := (signal_measurable P p.phase).piecewise mΩ mo
  have bound := complete_unit P p outside ho
  have ik : Integrable (productK η) := (averagingJet hp).int₀
  have mK := (productK_diff η).continuous.measurable
  constructor
  · intro Z
    calc
      _ ≤ ∫ t, ‖productK η t*f (Z-t)‖ := norm_integral_le_integral_norm _
      _ ≤ ∫ t, ‖productK η t‖ := by
        apply integral_mono_of_nonneg (Filter.Eventually.of_forall fun _ => norm_nonneg _) ik.norm
        apply Filter.Eventually.of_forall
        intro t
        change ‖productK η t * f (Z-t)‖ ≤ ‖productK η t‖
        rw [norm_mul]
        exact mul_le_of_le_one_right (norm_nonneg _) (bound _)
      _ = 1 := productK_mass hp
  · have eq : (fun x => (β x:ℂ)*tileSignal P p.phase x) = (fun x => (β x:ℂ)*f x) := by
      funext x
      by_cases hx : x∈container 1
      · simp [f,complete,hx]
      · simp [β,field_outside hs side v hx]
    rw [eq]
    have H := mesh_commutator hs v (productK η) f mK mf ik (kernel_moment hp).1 bound
    exact ⟨H.1,H.2.trans (mul_le_mul_of_nonneg_right (kernel_moment hp).2
      (mul_nonneg hs.le (Finset.sum_nonneg fun e _ => abs_nonneg _)))⟩

#print axioms complete_commutation
end IndependentExterior
