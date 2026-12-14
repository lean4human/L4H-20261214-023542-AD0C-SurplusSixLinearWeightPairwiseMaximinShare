-- trureturing-ref: 047ba5f86ce4b5965175f4152dad40d983c4e366
import Target
import D5.S3.Combinatorics.FairDivision.PMMSSurplusSix

open D5.S3.Combinatorics.FairDivision.PMMSSurplusSix

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  refine ⟨226, by decide, (fun k => weight (k := k)), ?_⟩
  intro k
  obtain ⟨hsize, hweights, _, hmax, hstrict, hdistinct, hrank, hscore, _⟩ :=
    surplus_six_family k
  refine ⟨hsize, ?_, hstrict, hdistinct, hrank.trans hsize.1, ?_⟩
  · intro i g
    have hp := (hweights i g).1
    have hb := (hweights i g).2
    refine ⟨hp, ?_⟩
    apply Nat.le_of_lt
    calc
      weight i g ≤ maxWeight k := hb
      _ < 226 * (k + 3 - 2) := hmax
      _ ≤ 226 * (k + 9) := by omega
  · intro owner
    change allocationScore owner ≤ (78 : ℚ) / 79
    exact hscore owner
