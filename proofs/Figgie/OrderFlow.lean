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

theorem probe_figgie_values (extra : Nat) :
    payout 10 3 ([3, 2, 2] ++ List.replicate extra 0) - payout 10 2 ([4, 2, 2] ++ List.replicate extra 0) = 60 ∧
    payout 10 3 ([1, 4, 2] ++ List.replicate extra 0) - payout 10 2 ([2, 4, 2] ++ List.replicate extra 0) = 10 := by
  simp (disch := first | decide | simp) only [payout, payout_append_zeros]
  decide +kernel

theorem probe_buy_on_early_mark (earlyGain loss likelihoodFactor : Rat)
    (positive : 0 < earlyGain) :
    0 < earlyGain * likelihoodFactor - loss ↔ loss / earlyGain < likelihoodFactor := by
  rw [Rat.div_lt_iff positive]
  grind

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

theorem voluntary_probe_payouts (extra : Nat) :
    payout 8 3 ([0, 3, 2] ++ List.replicate extra 0) - payout 8 2 ([1, 3, 2] ++ List.replicate extra 0) = 70 ∧
    payout 8 3 ([0, 1, 4] ++ List.replicate extra 0) - payout 8 2 ([1, 1, 4] ++ List.replicate extra 0) = 10 ∧
    payout 8 1 ([2, 3, 2] ++ List.replicate extra 0) - payout 8 0 ([3, 3, 2] ++ List.replicate extra 0) = 10 ∧
    payout 8 1 ([2, 1, 4] ++ List.replicate extra 0) - payout 8 0 ([3, 1, 4] ++ List.replicate extra 0) = 10 := by
  simp (disch := first | decide | simp) only [payout, payout_append_zeros]
  decide +kernel


theorem shared_signal_rent_bound (buyerValue price tick : Rat)
    (nextTickRejected : ¬ price + tick < buyerValue) :
    buyerValue - price ≤ tick := by grind

end Figgie
