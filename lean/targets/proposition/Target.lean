import Mathlib

open PowerSeries

/-- The bilateral summand, with integer powers in the rational Laurent series field. -/
noncomputable def HannaA380681.term (p : ℕ) (F : PowerSeries ℚ) (n : ℤ) : LaurentSeries ℚ :=
  let x : LaurentSeries ℚ := HahnSeries.ofPowerSeries ℤ ℚ X
  let G : LaurentSeries ℚ := HahnSeries.ofPowerSeries ℤ ℚ F
  (-1 : LaurentSeries ℚ) ^ n * x ^ ((p : ℤ) * n) * (G + x ^ n) ^ ((p : ℤ) * n)

/-- Normalization and the coefficient equations in all sufficiently large symmetric windows. -/
def HannaA380681.IsSolution (p : ℕ) (F : PowerSeries ℚ) : Prop :=
  constantCoeff F = 1 ∧
    ∀ N K : ℕ, N + 1 ≤ K →
      (∑ j ∈ Finset.Icc (-(K : ℤ)) K, (HannaA380681.term p F j).coeff (N : ℤ)) =
        if N = 1 then (p : ℚ) else 0

/-- Hanna's OEIS A380681 conjecture for natural parameters at least two. -/
def wishpool_target_prop : Prop :=
  ∀ p : ℕ, 2 ≤ p →
    ∀ F : PowerSeries ℚ, HannaA380681.IsSolution p F →
      (∀ n : ℕ, ∃ z : ℤ, coeff n F = (z : ℚ)) ↔ p.Prime
