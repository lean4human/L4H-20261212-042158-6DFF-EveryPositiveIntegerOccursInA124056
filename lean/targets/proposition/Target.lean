import Mathlib

def wishpool_target_prop : Prop :=
  ∀ a : ℕ → ℕ,
    a 1 = 1 →
    (∀ n : ℕ, 0 < n →
      a (n + 1) = ((Finset.Icc 1 n).filter (fun i => a i ∣ a n)).card) →
    ∀ k : ℕ, 0 < k → ∃ n : ℕ, 0 < n ∧ a n = k
