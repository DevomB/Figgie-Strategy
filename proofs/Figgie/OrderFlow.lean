import Figgie.Inference
import Figgie.Settlement

namespace Figgie

-- The two rows have equal prior mass. Slow survival is exp(-mu * t).
def silencePosterior (slowSurvival : Rat) : Rat :=
  (slowSurvival * slowSurvival) / (slowSurvival * slowSurvival + slowSurvival)

def censoredArrivalPosterior (slowSurvival : Rat) : Rat :=
  (1 - slowSurvival * slowSurvival) /
    ((1 - slowSurvival * slowSurvival) + (1 - slowSurvival))

def exactArrivalPosterior (slowSurvival : Rat) : Rat :=
  (2 * slowSurvival) / (1 + 2 * slowSurvival)

-- Joint gain of taking a terminal trade for observations arriving by the cutoff.
def probeGain (goodGain badLoss cutoffSurvival : Rat) : Rat :=
  (goodGain * (1 - cutoffSurvival * cutoffSurvival) -
    badLoss * (1 - cutoffSurvival)) / 2

theorem probe_figgie_values (extra : List Nat) (h : extra = [] ∨ extra = [0]) :
    payout 10 3 ([3, 2, 2] ++ extra) - payout 10 2 ([4, 2, 2] ++ extra) = 60 ∧
    payout 10 3 ([1, 4, 2] ++ extra) - payout 10 2 ([2, 4, 2] ++ extra) = 10 := by
  rcases h with rfl | rfl <;> decide +kernel

theorem probe_buy_on_early_mark (survival : Rat) :
    0 < (25 : Rat) * (2 * survival) - 25 ↔ (1 / 2 : Rat) < survival := by grind

theorem probe_silence_and_censored_mark (survival : Rat)
    (positive : 0 < survival) (before : survival < 1) :
    (25 : Rat) * (survival * survival) - 25 * survival < 0 ∧
    0 < (25 : Rat) * (1 - survival * survival) - 25 * (1 - survival) := by
  have product := Rat.mul_pos positive (show 0 < 1 - survival by grind)
  have scaled := Rat.mul_pos (show 0 < (25 : Rat) by decide) product
  constructor <;> grind

theorem probe_peak_identity (survival : Rat) :
    (25 / 8 : Rat) - probeGain 25 25 survival =
      (25 / 2 : Rat) * (survival - 1 / 2) * (survival - 1 / 2) := by
  unfold probeGain
  grind

theorem probe_gain_at_cutoff (goodGain badLoss peak survival : Rat)
    (cutoff : badLoss = 2 * goodGain * peak) :
    probeGain goodGain badLoss peak - probeGain goodGain badLoss survival =
      goodGain * (peak - survival) * (peak - survival) / 2 := by
  rw [cutoff]
  unfold probeGain
  grind

theorem probe_exact_values :
    silencePosterior (1 / 2) = 1 / 3 ∧ censoredArrivalPosterior (1 / 2) = 3 / 5 ∧
    exactArrivalPosterior (1 / 2) = 1 / 2 ∧
    probeGain 25 25 (1 / 2) - 3 = 1 / 8 ∧
    probeGain 25 25 (1 / 4) - 3 = -21 / 32 ∧
    probeGain 25 25 (1 / 2) - probeGain 25 25 (1 / 4) = 25 / 32 ∧
    probeGain 24 26 (13 / 24) = 121 / 48 ∧
    probeGain 24 26 (13 / 24) - 3 = -23 / 48 := by
  decide +kernel

def voluntaryProbePrior (handSize : Nat) : Rat :=
  let favorable := choose handSize 1 * choose handSize 3 * choose handSize 2
  let stranded := choose handSize 1 * choose handSize 1 * choose handSize 4
  (favorable : Rat) / ((favorable + stranded : Nat) : Rat)

def voluntaryProbeGain (prior price cutoffSurvival : Rat) : Rat :=
  probeGain (2 * prior * (70 - price)) (2 * (1 - prior) * (price - 10)) cutoffSurvival

theorem voluntary_probe_payouts (extra : List Nat) (h : extra = [] ∨ extra = [0]) :
    payout 8 3 ([0, 3, 2] ++ extra) - payout 8 2 ([1, 3, 2] ++ extra) = 70 ∧
    payout 8 3 ([0, 1, 4] ++ extra) - payout 8 2 ([1, 1, 4] ++ extra) = 10 ∧
    payout 8 1 ([2, 3, 2] ++ extra) - payout 8 0 ([3, 3, 2] ++ extra) = 10 ∧
    payout 8 1 ([2, 1, 4] ++ extra) - payout 8 0 ([3, 1, 4] ++ extra) = 10 := by
  rcases h with rfl | rfl <;> decide +kernel

theorem voluntary_probe_exact_values :
    voluntaryProbePrior 10 = 18 / 25 ∧ voluntaryProbePrior 8 = 14 / 19 ∧
    voluntaryProbeGain (voluntaryProbePrior 10) 54 (77 / 144) = 4489 / 1800 ∧
    voluntaryProbeGain (voluntaryProbePrior 10) 54 (1 / 4) = 39 / 25 ∧
    voluntaryProbeGain (voluntaryProbePrior 8) 55 (15 / 28) = 2535 / 1064 ∧
    voluntaryProbeGain (voluntaryProbePrior 8) 55 (1 / 4) = 225 / 152 := by
  decide +kernel

theorem shared_signal_rent_bound (buyerValue : Rat) (price : Nat)
    (nextTickRejected : ¬ ((price + 1 : Nat) : Rat) < buyerValue) :
    buyerValue - (price : Rat) ≤ 1 := by
  simp only [Rat.natCast_add, Rat.natCast_ofNat] at nextTickRejected
  grind

end Figgie
