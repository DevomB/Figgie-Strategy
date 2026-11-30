import Figgie.Inference
import Figgie.Settlement

namespace Figgie

-- With an eight-card goal, two possible revelation classes for the named seller.
inductive ResetSeller where
  | strong | weak

def resetSellerCost : ResetSeller → Rat
  | .strong => 40
  | .weak => 70

def resetBuyerValue : ResetSeller → Rat
  | .strong => 100
  | .weak => 70

theorem costly_reset_holdings (extra : Nat) :
    payout 8 3 ([1, 2, 2] ++ List.replicate extra 0) - payout 8 2 ([2, 2, 2] ++ List.replicate extra 0) =
      resetBuyerValue .strong ∧
    payout 8 2 ([2, 2, 2] ++ List.replicate extra 0) - payout 8 1 ([3, 2, 2] ++ List.replicate extra 0) =
      resetSellerCost .strong ∧
    payout 8 3 ([2, 0, 3] ++ List.replicate extra 0) - payout 8 2 ([3, 0, 3] ++ List.replicate extra 0) =
      resetBuyerValue .weak ∧
    payout 8 3 ([2, 0, 3] ++ List.replicate extra 0) - payout 8 2 ([3, 0, 3] ++ List.replicate extra 0) =
      resetSellerCost .weak := by
  simp (disch := first | decide | simp) only [payout, payout_append_zeros]
  decide +kernel


/-- Either positive receiver margin or negative margin is determined by the
    weighted mass of types using the route. -/
theorem two_type_route_margin (favorable unfavorable gain loss : Rat)
    (positiveGain : 0 < gain) :
    0 < favorable * gain - unfavorable * loss ↔
      unfavorable * loss / gain < favorable := by
  rw [Rat.div_lt_iff positiveGain]
  grind

theorem unfavorable_type_cannot_profit (gain fee acceptance : Rat)
    (nonnegativeGain : 0 ≤ gain) (boundedAcceptance : acceptance ≤ 1) (costly : gain < fee) :
    acceptance * gain - fee < 0 := by
  have scaled := Rat.mul_le_mul_of_nonneg_right boundedAcceptance nonnegativeGain
  rw [Rat.one_mul] at scaled
  grind

theorem free_route_rejected_below_pooling_cutoff (prior favorableFrequency gain loss : Rat)
    (priorNonnegative : 0 ≤ prior) (gainNonnegative : 0 ≤ gain)
    (boundedFrequency : favorableFrequency ≤ 1)
    (pooledLoss : prior * gain - (1 - prior) * loss < 0) :
    prior * favorableFrequency * gain - (1 - prior) * loss < 0 := by
  have mass := Rat.mul_le_mul_of_nonneg_left boundedFrequency priorNonnegative
  rw [Rat.mul_one] at mass
  have scaled := Rat.mul_le_mul_of_nonneg_right mass gainNonnegative
  grind

end Figgie
