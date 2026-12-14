-- trureturing-ref: c5cd6018eca6e243569927da6ae1c22f6ed2f31a
import Target
import D5.S3.Combinatorics.FairDivision.PMMSSurplusSix

open D5.S3.Combinatorics.FairDivision.PMMSSurplusSix

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  refine ⟨226, by decide, fun k => weight (k := k), ?_⟩
  intro k
  obtain ⟨dimensions, weights, _, maximum, strict, distinct, rank, upper, _⟩ :=
    surplus_six_family k
  refine ⟨dimensions, ?_, strict, distinct, rank.trans dimensions.1, ?_⟩
  · intro i g
    obtain ⟨positive, bounded⟩ := weights i g
    exact ⟨positive, by omega⟩
  · intro owner
    change allocationScore owner ≤ (78 : ℚ) / 79
    exact upper owner
