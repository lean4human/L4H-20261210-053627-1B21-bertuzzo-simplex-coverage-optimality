-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Resource.SimplexCoverageOptimality

/-- The target's retrieval time is the upstream retrieval time for the whole space. -/
private theorem SimplexBridge.time_eq {K V alphabet : Type*} [Field K] [AddCommGroup V]
    [Module K V] (columns : alphabet → V) :
    simplexCoverageRetrievalTime (K := K) columns =
      D5.S3.Resource.MinimumRetrievalTime.retrievalTime columns (⊤ : Submodule K V) :=
  rfl

/-- The target's sampling measure is the upstream one. -/
private theorem SimplexBridge.samples_eq (alphabet : Type*) [Fintype alphabet]
    [Nonempty alphabet] [MeasurableSpace alphabet] :
    simplexCoverageUniformSamples alphabet =
      D5.S3.Resource.MinimumRetrievalTime.uniformSamples alphabet :=
  rfl

theorem wishpool_solution : wishpool_target_prop := by
  intro K _ _ dimension dimension_bound generator simplex generator_rank simplex_nonzero
    simplex_complete
  simp only [SimplexBridge.time_eq, SimplexBridge.samples_eq]
  exact D5.S3.Resource.SimplexCoverageOptimality.result dimension dimension_bound generator
    simplex generator_rank simplex_nonzero simplex_complete
