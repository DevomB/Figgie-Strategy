import Figgie.Settlement

namespace Figgie

theorem first_seller_continuation_cost :
    payout 8 4 [1, 2, 1] - payout 8 3 [2, 2, 1] = 10 ∧
    payout 8 4 [1, 2, 1] - payout 8 3 [3, 1, 1] = 70 ∧
    payout 8 2 [1, 2, 3] - payout 8 1 [3, 1, 3] = 10 ∧
    payout 8 1 [1, 1, 5] - payout 8 0 [3, 0, 5] = 10 := by decide +kernel

theorem outsider_continuation_payouts :
    payout 8 2 [1, 2, 3] - payout 8 1 [3, 1, 3] = 10 ∧
    payout 8 1 [1, 1, 5] - payout 8 0 [3, 0, 5] = 10 ∧
    payout 8 3 [1, 1, 3] - payout 8 2 [1, 2, 3] = 70 ∧
    payout 8 3 [0, 0, 5] - payout 8 2 [0, 1, 5] = 10 := by decide +kernel

theorem outsider_pooling_caps :
    (135 / 149 : Rat) * 70 + (14 / 149) * 10 = 9590 / 149 ∧
    10 + (9590 / 149 : Rat) - 25 - 49 = 54 / 149 ∧
    10 + (9590 / 149 : Rat) - 64 = 1544 / 149 ∧
    (1544 / 149 : Rat) < 12 := by decide +kernel

theorem outsider_path_prior_threshold (prior : Rat) :
    0 < 20 + 60 * prior - (49 + 25) ↔ 9 / 10 < prior := by grind

theorem downstream_tick_bounds_first_price (face continuation downstream : Rat)
    (tick : continuation < downstream + 1) :
    face + continuation - downstream < face + 1 := by grind

end Figgie
