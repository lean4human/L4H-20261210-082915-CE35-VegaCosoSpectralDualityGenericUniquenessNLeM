-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.ContinuousObservables.SpectralDualityUniquenessRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply D5.S3.ContinuousObservables.SpectralDualityUniquenessRefutation.result
  intro N m A π β f hN hm hNm hA hπ hβ hf
  obtain ⟨G, hOpen, hDense, _, hUnique⟩ := h N m A π β f hN hm hNm hA hπ hβ hf
  exact ⟨G, hOpen, hDense, hUnique⟩
