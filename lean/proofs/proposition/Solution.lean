-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Resource.SimplexCoverageOptimality

open D5.S3.Resource.MinimumRetrievalTime (minimumTime prefixSpan recovered retrievalTime uniformSamples)
open D5.S0.Diagonal.Probability.EquivariantEscape (uniformPmf)

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro K field finite dimension dimension_bound generator simplex generator_rank
    simplex_nonzero simplex_complete
  simpa only [simplexCoverageRetrievalTime, simplexCoverageUniformSamples,
    retrievalTime, minimumTime, recovered, prefixSpan, uniformSamples, uniformPmf] using
    (@D5.S3.Resource.SimplexCoverageOptimality.result K field finite dimension
      dimension_bound generator simplex generator_rank simplex_nonzero simplex_complete)
