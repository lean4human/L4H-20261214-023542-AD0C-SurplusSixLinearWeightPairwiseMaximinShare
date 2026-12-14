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
    change 0 < weight (k := k) i g ∧ weight (k := k) i g ≤ 226 * (k + 9)
    have sizeBound : k + 3 - 2 ≤ k + 9 :=
      (Nat.sub_le (k + 3) 2).trans (Nat.add_le_add_left (by decide : 3 ≤ 9) k)
    have maxBound : maxWeight k ≤ 226 * (k + 9) :=
      maximum.le.trans (Nat.mul_le_mul_left 226 sizeBound)
    exact ⟨positive, bounded.trans maxBound⟩
  · intro owner
    change allocationScore owner ≤ (78 : ℚ) / 79
    exact upper owner
