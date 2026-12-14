import Mathlib

def wishpool_target_prop : Prop :=
  ∃ bound : ℕ, 0 < bound ∧
    ∃ weights : (k : ℕ) → (Fin 3 ⊕ Fin k) → (Fin 9 ⊕ Fin k) → ℕ,
      ∀ k : ℕ,
        let Player := Fin 3 ⊕ Fin k
        let Good := Fin 9 ⊕ Fin k
        let weight := weights k
        (Fintype.card Player = k + 3 ∧ Fintype.card Good = k + 9) ∧
        (∀ i g, 0 < weight i g ∧ weight i g ≤ bound * (k + 9)) ∧
        (∀ i : Player, Function.Injective (weight i)) ∧
        (∀ i j : Player, i ≠ j →
          ∃ g h : Good, weight i g < weight i h ∧ weight j h < weight j g) ∧
        Matrix.rank ((fun i g => (weight i g : ℝ)) : Matrix Player Good ℝ) = k + 3 ∧
        (∀ owner : Good → Player,
          let bundle (i : Player) : Finset Good := Finset.univ.filter fun g => owner g = i
          let value (i : Player) (goods : Finset Good) : ℕ := goods.sum (weight i)
          let sideValue (i j : Player) (cut : Good → Bool) (side : Bool) : ℕ :=
            value i (((bundle i) ∪ (bundle j)).filter fun g => cut g = side)
          let benchmark (i j : Player) : ℕ :=
            (Finset.univ : Finset (Good → Bool)).sup fun cut =>
              min (sideValue i j cut true) (sideValue i j cut false)
          let pairScore (i j : Player) : ℚ :=
            if i = j ∨ benchmark i j = 0 then 1
            else min 1 ((value i (bundle i) : ℚ) / benchmark i j)
          (Finset.univ : Finset (Player × Player)).inf'
            ⟨(Sum.inl 0, Sum.inl 0), Finset.mem_univ _⟩
            (fun pair => pairScore pair.1 pair.2) ≤ (78 : ℚ) / 79)
