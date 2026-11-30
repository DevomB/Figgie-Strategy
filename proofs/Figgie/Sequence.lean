import Figgie.Decision
import Figgie.Settlement

namespace Figgie

theorem sequential_figgie_values (extra : Nat) :
    payout 8 2 ([3, 2, 1] ++ List.replicate extra 0) - payout 8 1 ([4, 2, 1] ++ List.replicate extra 0) = 10 ∧
    payout 8 2 ([1, 1, 4] ++ List.replicate extra 0) - payout 8 1 ([2, 1, 4] ++ List.replicate extra 0) = 10 ∧
    payout 8 2 ([4, 1, 1] ++ List.replicate extra 0) - payout 8 1 ([4, 2, 1] ++ List.replicate extra 0) = 10 ∧
    payout 8 2 ([2, 0, 4] ++ List.replicate extra 0) - payout 8 1 ([2, 1, 4] ++ List.replicate extra 0) = 10 ∧
    payout 8 3 ([3, 1, 1] ++ List.replicate extra 0) - payout 8 2 ([3, 2, 1] ++ List.replicate extra 0) = 70 ∧
    payout 8 3 ([1, 0, 4] ++ List.replicate extra 0) - payout 8 2 ([1, 1, 4] ++ List.replicate extra 0) = 10 := by
  simp (disch := first | decide | simp) only [payout, payout_append_zeros]
  decide +kernel

theorem follow_up_threshold (prior good bad : Rat) (positive : 0 < good + bad) :
    0 < prior * good - (1 - prior) * bad ↔ bad / (good + bad) < prior := by
  rw [Rat.div_lt_iff positive]
  grind

theorem first_execution_cap (firstSettlement cost : Rat) (takeMargins passMargins : List Rat) :
    0 < firstSettlement - cost + (takeMargins.map positivePart).sum -
        (passMargins.map positivePart).sum ↔
    cost < firstSettlement + (takeMargins.map positivePart).sum -
        (passMargins.map positivePart).sum := by grind

theorem positive_survival_threshold (loss followUp survival : Rat) (positive : 0 < followUp) :
    0 < -loss + survival * followUp ↔ loss / followUp < survival := by
  rw [Rat.div_lt_iff positive]
  grind

-- Official witness. Continuation margins are joint over the quote and the world.
def expensiveMargin (favorable : Rat) : Rat :=
  favorable * (3 / 4) * (70 - 30) + (1 - favorable) * (1 / 8) * (10 - 30)

def cheapMargin (favorable : Rat) : Rat :=
  favorable * (1 / 8) * (70 - 25) + (1 - favorable) * (1 / 2) * (10 - 25)

def firstBuyMargin (favorable price survival : Rat) : Rat :=
  10 - price + survival *
    (positivePart (expensiveMargin favorable) + positivePart (cheapMargin favorable))

theorem follow_up_boundaries (favorable : Rat) :
    (0 < expensiveMargin favorable ↔ 1 / 13 < favorable) ∧
    (0 < cheapMargin favorable ↔ 4 / 7 < favorable) := by
  unfold expensiveMargin cheapMargin
  constructor <;> grind

theorem first_buy_boundary (favorable : Rat) :
    0 < firstBuyMargin favorable 20 1 ↔ 5 / 13 < favorable := by
  unfold firstBuyMargin positivePart
  unfold expensiveMargin cheapMargin
  split <;> split <;> grind

theorem sequence_exact_values :
    expensiveMargin (1 / 2) = 55 / 4 ∧ cheapMargin (1 / 2) = -15 / 16 ∧
    expensiveMargin (1 / 2) / (7 / 16) = 220 / 7 ∧ cheapMargin (1 / 2) / (5 / 16) = -3 ∧
    firstBuyMargin (1 / 2) 20 1 = 15 / 4 ∧
    10 - 20 + expensiveMargin (1 / 2) + cheapMargin (1 / 2) = 45 / 16 := by decide +kernel

theorem sequence_survival_boundary (survival : Rat) :
    0 < firstBuyMargin (1 / 2) 20 survival ↔ 8 / 11 < survival := by
  have high := sequence_exact_values.1
  have low := sequence_exact_values.2.1
  unfold firstBuyMargin
  rw [high, low]
  have optionValue : positivePart (55 / 4) + positivePart (-15 / 16) = 55 / 4 := by decide +kernel
  rw [optionValue]
  grind

theorem sequence_price_boundary (price : Rat) :
    0 < firstBuyMargin (1 / 2) price 1 ↔ price < 95 / 4 := by
  have high := sequence_exact_values.1
  have low := sequence_exact_values.2.1
  unfold firstBuyMargin
  rw [high, low]
  have optionValue : positivePart (55 / 4) + positivePart (-15 / 16) = 55 / 4 := by decide +kernel
  rw [optionValue]
  grind

def realizedGains : List (Rat × Rat) := [(3 / 8, 30), (1 / 16, -30), (9 / 16, -10)]

theorem sequence_risk_metrics :
    (realizedGains.map (fun (p, x) => p*x)).sum = 15 / 4 ∧
    (realizedGains.filter (fun (_, x) => x < 0) |>.map Prod.fst).sum = 5 / 8 ∧
    (realizedGains.map (fun (p, x) => p * positivePart (-x))).sum = 15 / 2 ∧
    (realizedGains.map (fun (p, x) => p * x * x)).sum - (15 / 4) * (15 / 4) = 6975 / 16 := by
  decide +kernel

theorem sequence_downside_boundaries (penalty : Rat) (h : 0 ≤ penalty) :
    0 < (55 / 4 : Rat) + (5 / 2) * penalty ∧
    (-(15 / 16) : Rat) - (25 / 8) * penalty < 0 ∧
    (((0 : Rat) < (15 / 4) - (15 / 2) * penalty) ↔ penalty < 1 / 2) := by
  constructor
  · grind
  · constructor <;> grind

theorem sequence_selection_ratios :
    ((3 / 8 : Rat) * 40) / ((1 / 16 : Rat) * 20) = 12 ∧
    ((1 / 4 : Rat) * 15) / ((1 / 16 : Rat) * 45) = 4 / 3 ∧
    ((3 / 8 : Rat) * 30) / ((1 / 16 : Rat) * 30 + (9 / 16 : Rat) * 10) = 3 / 2 := by
  decide +kernel

theorem reset_defense_values :
    payout 8 3 [2, 2, 1] - payout 8 3 [3, 1, 1] = 60 ∧
    payout 8 4 [2, 2, 0] - payout 8 3 [2, 2, 1] = 10 := by decide +kernel

end Figgie
