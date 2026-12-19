import Target
import AmplitudeValue

open GraphAmplitude

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  unfold wishpool_target_prop at h
  have hh := h 10 T tree_connected X X_admissible Psi psi_spinor
  apply (not_le.mpr re_amplitude_lt_one)
  dsimp only at hh
  unfold num den
  convert hh using 4
  · ext σ
    simp [preserving]
  · apply Finset.prod_congr
    · ext e
      simp [oriented]
    · intro e _
      rfl
  · ext e
    simp [oriented]
  · rfl
