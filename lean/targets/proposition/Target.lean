import Mathlib

open scoped BigOperators

def MatharA386844Target.a (n : ℕ) : ℕ :=
  ∑ k ∈ Finset.range (n + 1), (3 * n + 2).choose k * (3 * n - k).choose (n - k)

def MatharA386844Target.R3 (n : ℕ) : ℤ :=
  let m : ℤ := n
  3 * m * (2 * m - 1) * (MatharA386844Target.a n : ℤ) +
    (-353 * m^2 + 1009 * m - 672) * (MatharA386844Target.a (n - 1) : ℤ) +
    (3938 * m^2 - 15029 * m + 13872) * (MatharA386844Target.a (n - 2) : ℤ) -
    399 * (3 * m - 4) * (3 * m - 5) * (MatharA386844Target.a (n - 3) : ℤ)

def MatharA386844Target.R2 (n : ℕ) : ℤ :=
  let m : ℤ := n
  m * (2 * m - 1) * (5 * m - 8) * (MatharA386844Target.a n : ℤ) +
    (-145 * m^3 + 362 * m^2 - 264 * m + 63) * (MatharA386844Target.a (n - 1) : ℤ) +
    3 * (3 * m - 1) * (5 * m - 3) * (3 * m - 2) * (MatharA386844Target.a (n - 2) : ℤ)

noncomputable def MatharA386844Target.A : PowerSeries ℚ :=
  PowerSeries.mk fun n => (MatharA386844Target.a n : ℚ)

noncomputable def MatharA386844Target.D (j : ℕ) (f : PowerSeries ℚ) : PowerSeries ℚ :=
  (fun g : PowerSeries ℚ => PowerSeries.derivative g)^[j] f

noncomputable def MatharA386844Target.op (r : ℕ) (p : Fin (r + 1) → Polynomial ℚ)
    (f : PowerSeries ℚ) : PowerSeries ℚ :=
  ∑ j : Fin (r + 1), (p j : PowerSeries ℚ) * MatharA386844Target.D j.val f

def wishpool_target_prop : Prop :=
  (∀ n : ℕ, 3 ≤ n → MatharA386844Target.R3 n = 0) ∧
  (∀ n : ℕ, 2 ≤ n → MatharA386844Target.R2 n = 0) ∧
  (∃ r : ℕ, ∃ p : Fin (r + 1) → Polynomial ℚ,
    (∃ j, p j ≠ 0) ∧ MatharA386844Target.op r p MatharA386844Target.A = 0)
