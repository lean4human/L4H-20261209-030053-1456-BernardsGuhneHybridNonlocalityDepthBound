import Mathlib.Algebra.BigOperators.Fin
import Mathlib.InformationTheory.Hamming

open scoped BigOperators

/-- The sign in Eq. (28). Natural division gives `(weight + 1) / 2 = ⌈weight / 2⌉`. -/
private def bernardsGuhneSign (weight : ℕ) : ℤ :=
  (-1 : ℤ) ^ (1 + (weight + 1) / 2)

/-- The value of Eq. (28) for two deterministic cells. Each cell receives its full
setting string and returns the product of its outcomes as an integer unit. -/
def bernardsGuhneHybridValue (k m : ℕ)
    (left : (Fin k → Bool) → ℤˣ) (right : (Fin m → Bool) → ℤˣ) : ℤ :=
  ∑ x : Fin k → Bool, ∑ y : Fin m → Bool,
    let weight := hammingDist x (fun _ => false) + hammingDist y (fun _ => false)
    (weight : ℤ) * bernardsGuhneSign weight * (left x : ℤ) * (right y : ℤ)

/-- Bernards and Gühne, Eq. (28). For two cells of sizes at least two, the
classical value is bounded above by `(k + m) * 2 ^ (k + m - 2)` and attains it. -/
def wishpool_target_prop : Prop :=
  ∀ k m : ℕ, 2 ≤ k → 2 ≤ m →
    IsGreatest
      {v : ℤ | ∃ (left : (Fin k → Bool) → ℤˣ) (right : (Fin m → Bool) → ℤˣ),
        v = bernardsGuhneHybridValue k m left right}
      (((k + m) * 2 ^ (k + m - 2) : ℕ) : ℤ)
