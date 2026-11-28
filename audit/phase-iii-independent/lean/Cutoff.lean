import Mathlib.MeasureTheory.Integral.Average
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.Tactic.Linarith

open Set MeasureTheory
open scoped BigOperators

namespace IndependentCutoff

noncomputable def mark (t x : ℝ) : ℝ := if t ≤ x then 1 else 0
noncomputable def retained (t x : ℝ) : ℝ := if x < t then x^2 else 0

/-- Continuous clipping minus one step function. The identity includes ties. -/
theorem split (t x : ℝ) : retained t x = (min x t)^2 - t^2 * mark t x := by
  by_cases h : x < t
  · simp [retained,mark,h,not_le.mpr h,min_eq_left h.le]
  · simp [retained,mark,h,le_of_not_gt h]

theorem jump {t a b : ℝ} (ht : 0 ≤ t) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    |retained t a - retained t b| ≤
    2*t*|a-b| + t^2*|mark t a-mark t b| := by
  have close : |min a t - min b t| ≤ |a-b| := by simpa using abs_min_sub_min_le_max a t b t
  have small : |min a t + min b t| ≤ 2*t := by
    rw [abs_of_nonneg (add_nonneg (le_min ha ht) (le_min hb ht))]
    linarith [min_le_right a t,min_le_right b t]
  have eq : retained t a-retained t b =
      (min a t-min b t)*(min a t+min b t) - t^2*(mark t a-mark t b) := by
    rw [split,split]; ring
  rw [eq]
  exact (abs_sub _ _).trans (by
    rw [abs_mul,abs_mul,abs_of_nonneg (sq_nonneg t)]
    linarith only [mul_le_mul close small (abs_nonneg _) (abs_nonneg (a-b)),mul_comm (2*t) |a-b|])

private theorem band (a b t : ℝ) : |mark t a - mark t b| =
    (Ioc (min a b) (max a b)).indicator (fun _ => (1:ℝ)) t := by
  rcases le_total a b with h|h
  · simp only [min_eq_left h,max_eq_right h,Set.indicator,mem_Ioc,mark]
    split_ifs <;> norm_num <;> grind
  · simp only [min_eq_right h,max_eq_left h,Set.indicator,mem_Ioc,mark]
    split_ifs <;> norm_num <;> grind

/-- One threshold controls both the budget of separated faces and the squared
coefficient retained on the complementary cells. Edges may have unequal lengths. -/
theorem simultaneous {E : Type*} [Fintype E] (a b c : E → ℝ)
    (ha : ∀ i, 0 ≤ a i) (hb : ∀ i, 0 ≤ b i) (hc : ∀ i, 0 ≤ c i)
    {D : ℝ} (hD : 0<D) :
    let V := ∑ i, c i * |a i-b i|
    ∃ t ∈ Ioc D (2*D), (∑ i, c i * |mark t (a i)-mark t (b i)|) ≤ V/D ∧
      (∑ i, c i * |retained t (a i)-retained t (b i)|) ≤ 8*D*V := by
  classical
  intro V
  let h := fun i t => c i * |mark t (a i)-mark t (b i)|
  have hi (i : E) : Integrable (h i) := by
    simp only [h,band]
    exact ((integrableOn_const (hs := measure_Ioc_lt_top.ne)).integrable_indicator measurableSet_Ioc).const_mul _
  have mass (i : E) : ∫ t, h i t = c i * |a i-b i| := by
    simp only [h,band,integral_const_mul,integral_indicator measurableSet_Ioc,setIntegral_const,
      Real.volume_real_Ioc_of_le (min_le_max),smul_eq_mul,mul_one]
    rcases le_total (a i) (b i) with g|g
    · rw [min_eq_left g,max_eq_right g,abs_of_nonpos (sub_nonpos.mpr g)]; ring
    · rw [min_eq_right g,max_eq_left g,abs_of_nonneg (sub_nonneg.mpr g)]
  let F := fun t => ∑ i, h i t
  have fi : Integrable F := integrable_finset_sum _ fun i _ => hi i
  have pos (t) : 0 ≤ F t := Finset.sum_nonneg fun i _ => mul_nonneg (hc i) (abs_nonneg _)
  have vol : volume.real (Ioc D (2*D)) = D := by rw [Real.volume_real_Ioc_of_le (by linarith)]; ring
  have nz : volume (Ioc D (2*D)) ≠ 0 := by intro z; simp [measureReal_def,z] at vol; linarith
  obtain ⟨t,ht,ht'⟩ := exists_le_setAverage nz measure_Ioc_lt_top.ne fi.integrableOn
  have restricted : (∫ t in Ioc D (2*D), F t) ≤ ∫ t, F t := by
    simpa using setIntegral_mono_set (t := Set.univ) fi.integrableOn
      (Filter.Eventually.of_forall pos) (Filter.Eventually.of_forall fun x _ => Set.mem_univ x)
  have total : (∫ t, F t) = V := by
    unfold F; rw [integral_finset_sum _ fun i _ => hi i]; simp only [mass,V]
  rw [total] at restricted
  rw [setAverage_eq,vol,smul_eq_mul] at ht'
  have cost : F t ≤ V/D := ht'.trans (by rw [div_eq_inv_mul]; gcongr)
  refine ⟨t,ht,cost,?_⟩
  have tp := hD.trans ht.1
  have point (i) := mul_le_mul_of_nonneg_left (jump tp.le (ha i) (hb i)) (hc i)
  have sum := Finset.sum_le_sum (s:=Finset.univ) (fun i _ => point i)
  have factor (i) : c i*(2*t*|a i-b i|+t^2*|mark t (a i)-mark t (b i)|) =
      2*t*(c i*|a i-b i|)+t^2*h i t := by dsimp [h]; ring
  simp_rw [factor,Finset.sum_add_distrib,←Finset.mul_sum] at sum
  change _ ≤ 2*t*V+t^2*F t at sum
  have v0 : 0≤V := Finset.sum_nonneg fun i _ => mul_nonneg (hc i) (abs_nonneg _)
  have s1 := mul_le_mul_of_nonneg_right ht.2 v0
  have s2 := mul_le_mul (pow_le_pow_left₀ tp.le ht.2 2) cost (pos t) (sq_nonneg _)
  have cancel : (2*D)^2*(V/D)=4*D*V := by field_simp; ring
  rw [cancel] at s2
  linarith only [sum,s1,s2]

#print axioms simultaneous
end IndependentCutoff
