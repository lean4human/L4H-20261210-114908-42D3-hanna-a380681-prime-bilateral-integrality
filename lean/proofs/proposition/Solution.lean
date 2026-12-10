-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Bilateral.HannaPrimeBilateralIntegrality

theorem wishpool_solution : wishpool_target_prop := by
  intro p hp F hF
  exact (D5.S1.Recurrence.Bilateral.HannaPrimeBilateralIntegrality.result p hp).2 F hF
