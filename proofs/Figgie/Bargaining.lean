import Figgie.Settlement

namespace Figgie

theorem above_pooled_bid_threshold (q highValue lowValue highCost : Rat)
    (ordered : lowValue < highValue) :
    0 < q * highValue + (1 - q) * lowValue - highCost ↔
      (highCost - lowValue) / (highValue - lowValue) < q := by
  rw [Rat.div_lt_iff (show 0 < highValue - lowValue by grind)]
  grind

theorem incentive_compatible_allocation_antitone
    (highCost lowCost highFill lowFill highTransfer lowTransfer : Rat)
    (ordered : lowCost < highCost)
    (highIC : highTransfer - highCost * highFill ≥ lowTransfer - highCost * lowFill)
    (lowIC : lowTransfer - lowCost * lowFill ≥ highTransfer - lowCost * highFill) :
    highFill ≤ lowFill := by
  by_cases contrary : lowFill < highFill
  · have h := Rat.mul_pos (show 0 < highCost - lowCost by grind)
      (show 0 < highFill - lowFill by grind)
    grind
  · grind

theorem minimum_seller_transfers (highCost lowCost highFill lowFill highTransfer lowTransfer : Rat)
    (highIR : highCost * highFill ≤ highTransfer)
    (lowIC : lowTransfer - lowCost * lowFill ≥ highTransfer - lowCost * highFill) :
    highCost * highFill ≤ highTransfer ∧
      lowCost * lowFill + (highCost - lowCost) * highFill ≤ lowTransfer := by grind

/-- Below the pooled threshold, buyer participation and budget balance rule
out positive execution in the surplus-producing state of the concrete example. -/
theorem no_high_state_execution_below_threshold
    (q highFill lowFill highTransfer lowTransfer : Rat)
    (probability : 0 ≤ q) (below : q < 1 / 3) (validFill : 0 ≤ highFill)
    (highIR : 40 * highFill ≤ highTransfer)
    (lowIC : lowTransfer - 10 * lowFill ≥ highTransfer - 10 * highFill)
    (buyerIR : 0 ≤ q * (100 * highFill - highTransfer) +
      (1 - q) * (10 * lowFill - lowTransfer)) :
    highFill = 0 := by
  obtain ⟨highBound, lowBound⟩ :=
    minimum_seller_transfers 40 10 highFill lowFill highTransfer lowTransfer highIR lowIC
  have h := Rat.mul_le_mul_of_nonneg_left highBound probability
  have l := Rat.mul_le_mul_of_nonneg_left lowBound (show 0 ≤ 1 - q by grind)
  have bound : 0 ≤ (90 * q - 30) * highFill := by grind
  by_cases execution : 0 < highFill
  · have contra := Rat.mul_pos (show 0 < 30 - 90 * q by grind) execution
    grind
  · grind

theorem buyer_route_threshold (prior gain loss : Rat) (g : 0 < gain) (l : 0 < loss) :
    0 < prior * gain - (1 - prior) * loss ↔ loss / (gain + loss) < prior := by
  rw [Rat.div_lt_iff (show 0 < gain + loss by grind)]
  grind

theorem strong_type_prefers_reset
    (highGain lowGain resetAcceptance freeAcceptance fee : Rat)
    (higherGain : lowGain < highGain) (nonnegativeLow : 0 ≤ lowGain)
    (positiveFee : 0 < fee)
    (lowPrefersReset : lowGain * freeAcceptance ≤ lowGain * resetAcceptance - fee) :
    highGain * freeAcceptance < highGain * resetAcceptance - fee := by
  by_cases h : 0 < resetAcceptance - freeAcceptance
  · have advance := Rat.mul_pos (show 0 < highGain - lowGain by grind) h
    grind
  · have loss := Rat.mul_nonneg nonnegativeLow (show 0 ≤ freeAcceptance - resetAcceptance by grind)
    grind

theorem adverse_selection_holdings (extra : List Nat) (h : extra = [] ∨ extra = [0]) :
    payout 8 3 ([0, 5, 0] ++ extra) - payout 8 2 ([1, 5, 0] ++ extra) = 10 ∧
    payout 8 1 ([2, 5, 0] ++ extra) - payout 8 0 ([3, 5, 0] ++ extra) = 10 ∧
    payout 8 3 ([1, 2, 2] ++ extra) - payout 8 2 ([2, 2, 2] ++ extra) = 100 ∧
    payout 8 2 ([2, 2, 2] ++ extra) - payout 8 1 ([3, 2, 2] ++ extra) = 40 := by
  rcases h with rfl | rfl <;> decide +kernel

end Figgie
