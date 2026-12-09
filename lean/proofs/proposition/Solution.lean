-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.StatisticalMechanics.ThermalProcessSelfDualFactorizationRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro sourceClaim
  refine D5.S3.StatisticalMechanics.ThermalProcessSelfDualFactorizationRefutation.result ?_
  intro d hd g positive _distinct maxAtZero
  exact sourceClaim d hd g positive maxAtZero
