import Mathlib

open MeasureTheory
open scoped ENNReal

/-- Independent uniform draws from the physical column positions. -/
noncomputable def simplexCoverageUniformSamples (alphabet : Type*) [Fintype alphabet]
    [Nonempty alphabet] [MeasurableSpace alphabet] : Measure (ℕ → alphabet) :=
  Measure.infinitePi (fun _ => (PMF.ofFintype
    (fun _ : alphabet => (Fintype.card alphabet : ℝ≥0∞)⁻¹) (by
      simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
      exact ENNReal.mul_inv_cancel (Nat.cast_ne_zero.mpr Fintype.card_ne_zero)
        (ENNReal.natCast_ne_top _))).toMeasure)

open Classical in
/-- The first draw count at which the sampled columns span the ambient space. -/
noncomputable def simplexCoverageRetrievalTime {K V alphabet : Type*}
    [Field K] [AddCommGroup V] [Module K V]
    (columns : alphabet → V) (sample : ℕ → alphabet) : ℝ≥0∞ :=
  if found : ∃ time : ℕ, (⊤ : Submodule K V) ≤
      Submodule.span K (Set.range (fun index : Fin time => columns (sample index)))
  then (Nat.find found : ℝ≥0∞)
  else ⊤

/-- At simplex length a simplex generator attains the minimum mean retrieval time. -/
def wishpool_target_prop : Prop :=
  ∀ {K : Type*} [Field K] [Fintype K]
    (dimension : ℕ) (dimension_bound : 2 ≤ dimension)
    (generator simplex : Matrix (Fin dimension)
      (Fin ((Fintype.card K ^ dimension - 1) / (Fintype.card K - 1))) K)
    (generator_rank : generator.rank = dimension)
    (simplex_nonzero : ∀ index, simplex.col index ≠ 0)
    (simplex_complete : Function.Bijective
      (fun index => Projectivization.mk K (simplex.col index) (simplex_nonzero index))),
    letI : Nonempty (Fin ((Fintype.card K ^ dimension - 1) / (Fintype.card K - 1))) := by
      have nonzero : (fun _ : Fin dimension => (1 : K)) ≠ 0 := by
        intro vanishes
        exact one_ne_zero (congrFun vanishes ⟨0, by omega⟩)
      obtain ⟨index, _⟩ := simplex_complete.2 (Projectivization.mk K _ nonzero)
      exact ⟨index⟩
    (∫ sample, (simplexCoverageRetrievalTime (K := K) simplex.col sample).toReal
      ∂simplexCoverageUniformSamples (Fin ((Fintype.card K ^ dimension - 1) /
        (Fintype.card K - 1)))) ≤
    ∫ sample, (simplexCoverageRetrievalTime (K := K) generator.col sample).toReal
      ∂simplexCoverageUniformSamples (Fin ((Fintype.card K ^ dimension - 1) /
        (Fintype.card K - 1)))
