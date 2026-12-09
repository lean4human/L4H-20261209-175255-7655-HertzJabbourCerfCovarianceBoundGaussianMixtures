import Mathlib

open MeasureTheory
open scoped BigOperators

/-- The one-mode Gaussian Wigner density, in units with normalized Planck units. -/
noncomputable def HertzJabbourCerf2017.gaussianWigner (μx μp a b c x p : ℝ) : ℝ :=
  (2 * Real.pi * Real.sqrt (a * c - b ^ 2))⁻¹ *
    Real.exp (-(c * (x - μx) ^ 2 - 2 * b * (x - μx) * (p - μp) +
      a * (p - μp) ^ 2) / (2 * (a * c - b ^ 2)))

noncomputable def HertzJabbourCerf2017.marginalX (W : ℝ → ℝ → ℝ) (x : ℝ) : ℝ := ∫ p, W x p

noncomputable def HertzJabbourCerf2017.marginalP (W : ℝ → ℝ → ℝ) (p : ℝ) : ℝ := ∫ x, W x p

noncomputable def HertzJabbourCerf2017.densityEntropy (f : ℝ → ℝ) : ℝ := -(∫ x, f x * Real.log (f x))

noncomputable def HertzJabbourCerf2017.meanX (W : ℝ → ℝ → ℝ) : ℝ := ∫ r : ℝ × ℝ, r.1 * W r.1 r.2

noncomputable def HertzJabbourCerf2017.meanP (W : ℝ → ℝ → ℝ) : ℝ := ∫ r : ℝ × ℝ, r.2 * W r.1 r.2

noncomputable def HertzJabbourCerf2017.covarianceXX (W : ℝ → ℝ → ℝ) : ℝ :=
  ∫ r : ℝ × ℝ, (r.1 - HertzJabbourCerf2017.meanX W) ^ 2 * W r.1 r.2

noncomputable def HertzJabbourCerf2017.covariancePP (W : ℝ → ℝ → ℝ) : ℝ :=
  ∫ r : ℝ × ℝ, (r.2 - HertzJabbourCerf2017.meanP W) ^ 2 * W r.1 r.2

noncomputable def HertzJabbourCerf2017.covarianceXP (W : ℝ → ℝ → ℝ) : ℝ :=
  ∫ r : ℝ × ℝ, (r.1 - HertzJabbourCerf2017.meanX W) * (r.2 - HertzJabbourCerf2017.meanP W) * W r.1 r.2

/-- Eq. (25) for finite mixtures of physical one-mode Gaussian Wigner densities. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (w μx μp a b c : Fin n → ℝ),
    (∀ i, 0 ≤ w i) → (∑ i, w i) = 1 →
    (∀ i, 0 < a i) → (∀ i, 0 < c i) →
    (∀ i, (1 : ℝ) / 4 ≤ a i * c i - b i ^ 2) →
    let W := fun x p => ∑ i : Fin n,
      w i * HertzJabbourCerf2017.gaussianWigner (μx i) (μp i) (a i) (b i) (c i) x p
    Integrable (fun x => HertzJabbourCerf2017.marginalX W x * Real.log (HertzJabbourCerf2017.marginalX W x)) →
    Integrable (fun p => HertzJabbourCerf2017.marginalP W p * Real.log (HertzJabbourCerf2017.marginalP W p)) →
    Integrable (fun r : ℝ × ℝ => (r.1 ^ 2 + r.2 ^ 2) * W r.1 r.2) →
    Real.log (Real.pi * Real.exp 1) ≤
      HertzJabbourCerf2017.densityEntropy (HertzJabbourCerf2017.marginalX W) + HertzJabbourCerf2017.densityEntropy (HertzJabbourCerf2017.marginalP W) -
        1 / 2 * Real.log (HertzJabbourCerf2017.covarianceXX W * HertzJabbourCerf2017.covariancePP W /
          (HertzJabbourCerf2017.covarianceXX W * HertzJabbourCerf2017.covariancePP W - HertzJabbourCerf2017.covarianceXP W ^ 2))
