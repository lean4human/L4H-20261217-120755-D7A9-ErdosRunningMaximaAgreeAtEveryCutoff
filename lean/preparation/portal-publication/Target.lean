import Mathlib

/-- Erdős's f(n), the sum of the largest power at most n of each prime dividing n. -/
noncomputable def erdos878PrimePowerSum (n : ℕ) : ℕ :=
  n.primeFactors.sum (fun p => p ^ Nat.log p n)

/-- Erdős's F(n), the largest sum of a feasible set of pairwise coprime terms. -/
noncomputable def erdos878CoprimeSum (n : ℕ) : ℕ := by
  classical
  exact ((Finset.Icc 2 n).powerset.filter fun A =>
    (A : Set ℕ).Pairwise Nat.Coprime ∧
      ∀ a ∈ A, ∀ p : ℕ, p.Prime → p ∣ a → p ∣ n).sup (fun A => A.sum id)

/-- Erdős's m(x), the maximum of f(n) over positive n strictly below x. -/
noncomputable def erdos878PrimePowerMaximum (x : ℕ) : ℕ :=
  (Finset.Ico 1 x).sup erdos878PrimePowerSum

/-- Erdős's M(x), the maximum of F(n) over positive n strictly below x. -/
noncomputable def erdos878CoprimeMaximum (x : ℕ) : ℕ :=
  (Finset.Ico 1 x).sup erdos878CoprimeSum

/-- The all-cutoffs question following equation (6) in Erdős's paper. -/
def wishpool_target_prop : Prop :=
  ∀ x : ℕ, 2 ≤ x → erdos878PrimePowerMaximum x = erdos878CoprimeMaximum x
