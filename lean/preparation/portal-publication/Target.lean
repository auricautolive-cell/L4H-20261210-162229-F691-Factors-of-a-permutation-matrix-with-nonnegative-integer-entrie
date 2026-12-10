import Mathlib

-- A square matrix is a permutation matrix: entries are 1 exactly at (σ j, j)
-- for some bijection σ, and 0 elsewhere.
def pwIsPermMatrix {n : ℕ} (M : Matrix (Fin n) (Fin n) ℤ) : Prop :=
  ∃ σ : Fin n ≃ Fin n, ∀ i j, M i j = if i = σ j then 1 else 0

-- Lemma (matrix): M_1,…,M_m are indexed by Fin m (M 0 = M_1, …);
-- the product M_m ⋯ M_1 is (List.ofFn M).reverse.prod.
def wishpool_target_prop : Prop :=
  ∀ (n m : ℕ) (M : Fin m → Matrix (Fin n) (Fin n) ℤ),
    (∀ j i k, 0 ≤ M j i k) →
    pwIsPermMatrix (List.ofFn M).reverse.prod →
    ∀ j, pwIsPermMatrix (M j)
