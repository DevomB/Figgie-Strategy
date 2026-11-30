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


theorem outsider_path_markup_threshold (firstFace secondFace premium prior firstAsk secondAsk : Rat) :
    0 < firstFace + secondFace + prior * premium - firstAsk - secondAsk ↔
      (firstAsk - firstFace) + (secondAsk - secondFace) < prior * premium := by grind

theorem downstream_tick_bounds_first_price (face continuation downstream tick : Rat)
    (nearCap : continuation ≤ downstream + tick) :
    face + continuation - downstream ≤ face + tick := by grind

end Figgie
