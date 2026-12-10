import Mathlib

open scoped BigOperators
open Set

-- Measure the complement in coordinates obtained by dropping the first column.
def wishpool_target_prop : Prop :=
  ∀ (N m : ℕ) (A : Matrix (Fin N) (Fin m) ℝ) (π : Fin m → ℝ)
    (β : ℝ) (f : Fin N → Set.Ioo (0 : ℝ) 1 → ℝ),
    2 ≤ N → 2 ≤ m → N ≤ m →
    (∀ ν z, 0 < A ν z) → ((∀ z, 0 < π z) ∧ ∑ z, π z = 1) →
    0 < β → LinearIndependent ℝ f →
    ∃ G : Set {D : Matrix (Fin N) (Fin m) ℝ // D.mulVec π = 0},
      IsOpen G ∧ Dense G ∧
      MeasureTheory.volume
        (Set.image
          (fun (D : {D : Matrix (Fin N) (Fin m) ℝ // D.mulVec π = 0})
            (i : Fin N × {z : Fin m // z.val ≠ 0}) => D.val i.1 i.2.val)
          Gᶜ) = 0 ∧
      ∀ D : {D : Matrix (Fin N) (Fin m) ℝ // D.mulVec π = 0},
        D ∈ G →
        (∀ z (γ : Set.Ioo (0 : ℝ) 1),
          0 < ∑ ν, f ν γ * (A ν z + (β * A ν z + D.1 ν z))) →
        ∀ (π' : Fin m → ℝ) (c : ℝ),
          ((∀ z, 0 ≤ π' z) ∧ ∑ z, π' z = 1) →
          (∀ γ : Set.Ioo (0 : ℝ) 1,
            (∑ z, π' z * (∑ ν, f ν γ * A ν z)) /
              (∑ z, π' z * (∑ ν, f ν γ * (A ν z + (β * A ν z + D.1 ν z)))) = c) →
          π' = π
