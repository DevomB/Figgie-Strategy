import Figgie.Decision
import Figgie.Settlement

namespace Figgie

def postedSaleGain (floor : Rat) (accept : Rat → Bool) : Option Rat → Rat
  | none => 0
  | some p => if accept p then p - floor else 0

/-- At a posterior cap, acceptance at equality is a best response. -/
theorem last_quote_buyer_best_response (cap price : Rat) (deviation : Bool) :
    choiceGain deviation (cap - price) ≤
      choiceGain (decide (price ≤ cap)) (cap - price) := by
  by_cases affordable : price ≤ cap
  · cases deviation <;> simp [choiceGain, affordable] <;> grind
  · cases deviation <;> simp [choiceGain, affordable] <;> grind

/-- Largest accepted price weakly dominates any alternative offer or passing. -/
theorem largest_accepted_ask_optimal (cap floor selected : Rat) (menu : List Rat)
    (accepted : selected ≤ cap) (viable : floor ≤ selected)
    (largest : ∀ p ∈ menu, p ≤ cap → p ≤ selected)
    (alternative : Option Rat) (feasible : ∀ p, alternative = some p → p ∈ menu) :
    postedSaleGain floor (fun p => decide (p ≤ cap)) alternative ≤
      postedSaleGain floor (fun p => decide (p ≤ cap)) (some selected) := by
  cases alternative with
  | none => simp [postedSaleGain, accepted]; grind
  | some p =>
    by_cases take : p ≤ cap
    · have highest := largest p (feasible p rfl) take
      simp [postedSaleGain, accepted, take]
      grind
    · simp [postedSaleGain, accepted, take]
      grind

/-- A type with a floor above the take cap cannot gain by imitating an accepted ask. -/
theorem pass_if_floor_above_cap (cap floor : Rat) (h : cap ≤ floor)
    (alternative : Option Rat) :
    postedSaleGain floor (fun p => decide (p ≤ cap)) alternative ≤ 0 := by
  cases alternative with
  | none => simp [postedSaleGain]
  | some p =>
    by_cases take : p ≤ cap
    · simp [postedSaleGain, take]
      grind
    · simp [postedSaleGain, take]

/-- In a region of a bid menu with the same selected types, the price slope
    is minus their joint mass. -/
theorem fixed_fill_mass_price_difference (gross mass old new : Rat) :
    (gross - new * mass) - (gross - old * mass) = -(new - old) * mass := by grind

/-- A settlement witness to selection within the two-type model, with arbitrary
    redemption and bonus parameters. -/
theorem last_quote_figgie_values (redemption bonusAmount : Rat) :
    payoutWith redemption bonusAmount 3 [1, 3, 3] -
      payoutWith redemption bonusAmount 2 [2, 3, 3] = redemption + bonusAmount / 3 ∧
    payoutWith redemption bonusAmount 2 [2, 3, 3] -
      payoutWith redemption bonusAmount 1 [3, 3, 3] = redemption ∧
    payoutWith redemption bonusAmount 3 [3, 2, 2] -
      payoutWith redemption bonusAmount 2 [4, 2, 2] = redemption + bonusAmount / 2 ∧
    payoutWith redemption bonusAmount 4 [2, 2, 2] -
      payoutWith redemption bonusAmount 3 [3, 2, 2] = redemption + bonusAmount / 2 := by
  have shares : shareAgainst 3 [1, 3, 3] = 1 / 3 ∧
      shareAgainst 2 [2, 3, 3] = 0 ∧ shareAgainst 1 [3, 3, 3] = 0 ∧
      shareAgainst 3 [3, 2, 2] = 1 / 2 ∧ shareAgainst 2 [4, 2, 2] = 0 ∧
      shareAgainst 4 [2, 2, 2] = 1 := by decide +kernel
  unfold payoutWith
  grind [Rat.div_def]

end Figgie
