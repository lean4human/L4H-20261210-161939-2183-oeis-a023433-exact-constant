import Mathlib

open Filter
open scoped Topology

def OeisA023433.IsGeneratingFunction (A : PowerSeries ℝ) : Prop :=
  (PowerSeries.X : PowerSeries ℝ) ^ 3 * A ^ 2 -
    (1 - PowerSeries.X + PowerSeries.X ^ 3 + PowerSeries.X ^ 4) * A + 1 = 0

def OeisA023433.IsGrowthRoot (d : ℝ) : Prop :=
  2 < d ∧ d ^ 5 - 2 * d ^ 4 + d ^ 3 - d ^ 2 - 2 * d - 1 = 0

noncomputable def OeisA023433.LeadingCoefficient (d : ℝ) : ℝ :=
  Real.sqrt ((d ^ 4 - 2 * d ^ 3 + 5 * d ^ 2 + d) / Real.pi) / 2

def wishpool_target_prop : Prop :=
  (∃! A : PowerSeries ℝ, OeisA023433.IsGeneratingFunction A) ∧
  (∃! d : ℝ, OeisA023433.IsGrowthRoot d) ∧
  ∀ (A : PowerSeries ℝ) (d : ℝ),
    OeisA023433.IsGeneratingFunction A → OeisA023433.IsGrowthRoot d →
      0 < OeisA023433.LeadingCoefficient d ∧
      Tendsto (fun n : ℕ => (n : ℝ) ^ (3 / 2 : ℝ) * PowerSeries.coeff n A / d ^ n)
        atTop (𝓝 (OeisA023433.LeadingCoefficient d))
