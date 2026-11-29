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

theorem costly_reset_holdings (extra : List Nat) (h : extra = [] ∨ extra = [0]) :
    payout 8 3 ([1, 2, 2] ++ extra) - payout 8 2 ([2, 2, 2] ++ extra) =
      resetBuyerValue .strong ∧
    payout 8 2 ([2, 2, 2] ++ extra) - payout 8 1 ([3, 2, 2] ++ extra) =
      resetSellerCost .strong ∧
    payout 8 3 ([2, 0, 3] ++ extra) - payout 8 2 ([3, 0, 3] ++ extra) =
      resetBuyerValue .weak ∧
    payout 8 3 ([2, 0, 3] ++ extra) - payout 8 2 ([3, 0, 3] ++ extra) =
      resetSellerCost .weak := by
  rcases h with rfl | rfl <;> decide +kernel

def strongResetPrior (handSize : Nat) : Rat :=
  let strong := choose handSize 2 ^ 3
  let weak := 2 * choose handSize 3 ^ 2
  (strong : Rat) / ((strong + weak : Nat) : Rat)

theorem costly_reset_priors :
    strongResetPrior 10 = 405 / 533 ∧ strongResetPrior 8 = 7 / 9 ∧
    strongResetPrior 10 < 5 / 6 ∧ strongResetPrior 8 < 5 / 6 := by
  decide +kernel

inductive OfferRoute where
  | free | reset | pass

def resetSignalStrategy : ResetSeller → OfferRoute
  | .strong => .reset
  | .weak => .free

-- The sequential strategy accepts only following a paid reset.
def routeGain (kind : ResetSeller) : OfferRoute → Rat
  | .free => 0
  | .reset => 95 - resetSellerCost kind - 30
  | .pass => 0

theorem costly_reset_seller_best_response (kind : ResetSeller) (route : OfferRoute) :
    routeGain kind route ≤ routeGain kind (resetSignalStrategy kind) := by
  cases kind <;> cases route <;> decide +kernel

theorem costly_reset_receiver_best_responses :
    0 < resetBuyerValue .strong - 95 ∧ resetBuyerValue .weak - 95 < 0 := by
  decide +kernel

theorem weak_type_never_recovers_reset (chanceTaken : Rat) (valid : chanceTaken ≤ 1) :
    chanceTaken * (95 - resetSellerCost .weak) - 30 ≤ -5 := by
  unfold resetSellerCost
  grind

theorem early_pooling_rejected (prior strongEarly : Rat)
    (positive : 0 ≤ prior) (below : prior < 5 / 6) (frequency : strongEarly ≤ 1) :
    prior * strongEarly * 5 - (1 - prior) * 25 < 0 := by
  have mass := Rat.mul_le_mul_of_nonneg_left frequency positive
  grind

theorem costly_reset_gains :
    routeGain .strong .reset = 25 ∧
    resetBuyerValue .strong - 95 = 5 ∧
    strongResetPrior 10 * (resetBuyerValue .strong - 95) = 2025 / 533 ∧
    strongResetPrior 8 * (resetBuyerValue .strong - 95) = 35 / 9 := by
  decide +kernel

end Figgie
