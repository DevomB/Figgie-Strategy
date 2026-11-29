import Figgie.Inference
import Figgie.Settlement

namespace Figgie

private def firstTable : List (List Nat) := [[3, 2, 3, 2], [3, 2, 3, 2], [3, 2, 2, 3]]
private def secondTable : List (List Nat) := [[2, 3, 3, 2], [3, 1, 4, 2], [4, 2, 1, 3]]

private def rowMasks : List (List (List Nat)) :=
  (List.zipWith (fun a b => [a, b]) firstTable secondTable).foldr
    (fun permitted assembled =>
      permitted.flatMap fun row => assembled.map (row :: ·)) [[]]

private def columnSums (table : List (List Nat)) : List Nat :=
  (List.range 4).map fun suit => (table.map fun row => row[suit]?.getD 0).sum

private def changedCells (a b : List (List Nat)) : Nat :=
  (List.zipWith (fun x y =>
    (List.zipWith (fun j k => if j = k then 0 else 1) x y).sum) a b).sum

private def tableWeight (table : List (List Nat)) : Rat :=
  1 / (((table.map fun row => (row.map factorial).prod).prod : Nat) : Rat)

theorem disconnected_quote_filter :
    firstTable.map List.sum = [10, 10, 10] ∧
    secondTable.map List.sum = [10, 10, 10] ∧
    rowMasks.filter (fun x => columnSums x == [9, 6, 8, 7]) = [firstTable, secondTable] ∧
    changedCells firstTable secondTable = 6 := by decide +kernel

theorem disconnected_quote_posterior :
    tableWeight secondTable / tableWeight firstTable = 1 / 4 ∧
    tableWeight secondTable / (tableWeight firstTable + tableWeight secondTable) = 1 / 5 := by
  decide +kernel

theorem disconnected_quote_pricing :
    payout 8 3 [2, 1, 2] - payout 8 2 [2, 2, 2] = 100 ∧
    payout 8 3 [3, 0, 2] - payout 8 2 [3, 1, 2] = 70 ∧
    payout 8 2 [2, 2, 2] - payout 8 1 [3, 2, 2] = 40 ∧
    payout 8 1 [2, 3, 2] - payout 8 0 [3, 3, 2] = 10 ∧
    (4 / 5 : Rat) * 100 + (1 / 5 : Rat) * 70 - 90 = 4 := by decide +kernel

end Figgie
