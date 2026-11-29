import Figgie.Settlement

namespace Figgie

theorem bundle_increments :
    (payout 8 2 [1, 2, 3] - payout 8 1 [2, 2, 3] - 20 = -10) ∧
    (payout 8 2 [2, 1, 3] - payout 8 1 [2, 2, 3] - 20 = -10) ∧
    (payout 8 3 [1, 1, 3] - payout 8 1 [2, 2, 3] - 40 = 40) := by decide +kernel

theorem bundle_positive_iff (followUp : Rat) :
    0 < -10 + 50 * followUp ↔ 1 / 5 < followUp := by grind
theorem same_holding_examples :
    payout 8 3 [5] - payout 8 2 [6] = 10 ∧
    payout 8 3 [2, 2, 1] - payout 8 2 [3, 2, 1] = 130 ∧
    payout 8 3 [3, 2, 0] - payout 8 2 [3, 2, 1] = 70 ∧
    payout 8 3 [1, 2, 1, 1] - payout 8 2 [2, 2, 1, 1] = 90 ∧
    payout 8 2 [2, 2, 2] - payout 8 1 [3, 2, 2] = 40 ∧
    payout 8 2 [3, 1, 2] - payout 8 1 [3, 2, 2] = 10 := by decide +kernel

end Figgie
