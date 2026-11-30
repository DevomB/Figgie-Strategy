import Figgie.InformationValue
import Figgie.Settlement

namespace Figgie

/-- Dollar value of an equally likely signed forecast amplitude over a base margin. -/
theorem signed_signal_value (margin amplitude : Rat) (nonnegative : 0 ≤ amplitude) :
    (positivePart (margin + amplitude) + positivePart (margin - amplitude)) / 2 -
      positivePart margin = positivePart (amplitude - margin.abs) / 2 := by
  by_cases sign : 0 ≤ margin
  · rw [Rat.abs_of_nonneg sign]
    simp only [positivePart]
    split <;> split <;> split <;> split <;> grind
  · rw [Rat.abs_of_nonpos (by grind)]
    simp only [positivePart]
    split <;> split <;> split <;> split <;> grind

/-- After integrating each positive-part term over prices, the arbitrary
lower limit cancels and the remaining binary effect is half the variance. -/
theorem integrated_binary_signal_variance (weight first second lower : Rat) :
    (weight * (first - lower) ^ 2 + (1 - weight) * (second - lower) ^ 2 -
      (weight * first + (1 - weight) * second - lower) ^ 2) / 2 =
      weight * (1 - weight) * (first - second) ^ 2 / 2 := by
  grind

private def parityRows : List (List Nat) :=
  [[4, 1, 0], [1, 1, 3], [3, 2, 0], [1, 0, 4],
   [0, 3, 2], [0, 1, 4], [0, 0, 5], [0, 2, 3]]

theorem parity_trade_signals :
    (parityRows.map fun outsiders =>
      let b := outsiders[0]?.getD 0
      let c := outsiders[1]?.getD 0
      let d := outsiders[2]?.getD 0
      [b == 0, c == 0 || c == 2, d == 3 || d == 4]) =
      [[false, false, false], [false, false, true], [false, true, false], [false, true, true],
       [true, false, false], [true, false, true], [true, true, false], [true, true, true]] := by
  decide +kernel

theorem parity_trade_settlements :
    (parityRows.map fun outsiders =>
      payout 8 3 (0 :: outsiders) - payout 8 2 (1 :: outsiders)) =
      [10, 70, 70, 10, 70, 10, 10, 70] ∧
    (parityRows.map fun outsiders =>
      payout 8 1 (2 :: outsiders) - payout 8 0 (3 :: outsiders)) =
      [10, 10, 10, 10, 10, 10, 10, 10] := by decide +kernel

end Figgie
