import Figgie.Inference
import Figgie.Settlement

namespace Figgie

inductive SellerType where
  | low | high
  deriving DecidableEq, Repr

def lastQuoteValue : SellerType → Rat
  | .low => 130 / 3
  | .high => 60

def lastQuoteCost : SellerType → Rat
  | .low => 10
  | .high => 60

theorem last_quote_figgie_values (outsiders : List Nat) (h : outsiders = [] ∨ outsiders = [0]) :
    payout 10 3 ([1, 3, 3] ++ outsiders) - payout 10 2 ([2, 3, 3] ++ outsiders) =
      lastQuoteValue .low ∧
    payout 10 2 ([2, 3, 3] ++ outsiders) - payout 10 1 ([3, 3, 3] ++ outsiders) =
      lastQuoteCost .low ∧
    payout 10 3 ([3, 2, 2] ++ outsiders) - payout 10 2 ([4, 2, 2] ++ outsiders) =
      lastQuoteValue .high ∧
    payout 10 4 ([2, 2, 2] ++ outsiders) - payout 10 3 ([3, 2, 2] ++ outsiders) =
      lastQuoteCost .high := by
  rcases h with rfl | rfl <;> decide +kernel

def typeWeight (handSize : Nat) : SellerType → Nat
  | .low => choose handSize 2 * choose handSize 3 ^ 2
  | .high => choose handSize 4 * choose handSize 2 ^ 2

def highPrior (handSize : Nat) : Rat :=
  (typeWeight handSize .high : Rat) /
    ((typeWeight handSize .high + typeWeight handSize .low : Nat) : Rat)

def pooledValue (handSize : Nat) : Rat :=
  let q := highPrior handSize
  (1 - q) * lastQuoteValue .low + q * lastQuoteValue .high

theorem last_quote_priors :
    highPrior 10 = 21 / 53 ∧ highPrior 8 = 5 / 13 ∧
    pooledValue 10 = 7940 / 159 ∧ pooledValue 8 = 1940 / 39 ∧
    (49 : Rat) < pooledValue 10 ∧ (49 : Rat) < pooledValue 8 ∧
    lastQuoteValue .low - 49 = -17 / 3 := by decide +kernel

-- At every quote, the buyer's conditional belief puts mass one on the low type.
def takeQuote (price : Nat) : Bool := price ≤ 43

def sellerGain (seller : SellerType) (quote : Option Nat) : Rat :=
  match quote with
  | none => 0
  | some p => if takeQuote p then (p : Rat) - lastQuoteCost seller else 0

def equilibriumQuote : SellerType → Option Nat
  | .low => some 43
  | .high => none

def buyerGain (price : Nat) (take : Bool) : Rat :=
  if take then lastQuoteValue .low - (price : Rat) else 0

theorem last_quote_buyer_best_response (price : Nat) (deviation : Bool) :
    buyerGain price deviation ≤ buyerGain price (takeQuote price) := by
  by_cases h : price ≤ 43
  · have cast : (price : Rat) ≤ 43 := Rat.natCast_le_natCast.mpr h
    cases deviation <;> simp [buyerGain, takeQuote, lastQuoteValue, h]
    grind
  · have tick : (44 : Nat) ≤ price := by omega
    have cast : (44 : Rat) ≤ (price : Rat) := Rat.natCast_le_natCast.mpr tick
    cases deviation <;> simp [buyerGain, takeQuote, lastQuoteValue, h]
    grind

theorem last_quote_seller_best_response (seller : SellerType) (deviation : Option Nat) :
    sellerGain seller deviation ≤ sellerGain seller (equilibriumQuote seller) := by
  cases deviation with
  | none => cases seller <;> decide +kernel
  | some p =>
    by_cases h : p ≤ 43
    · have cast : (p : Rat) ≤ 43 := Rat.natCast_le_natCast.mpr h
      cases seller <;> simp [sellerGain, equilibriumQuote, takeQuote, lastQuoteCost, h] <;> grind
    · cases seller <;> simp [sellerGain, equilibriumQuote, takeQuote, lastQuoteCost, h] <;> decide +kernel

def ignoringQuoteRegret (handSize : Nat) : Rat :=
  (1 - highPrior handSize) * (49 - lastQuoteValue .low)

theorem ignoring_quote_regret :
    pooledValue 10 < 50 ∧ pooledValue 8 < 50 ∧
    ignoringQuoteRegret 10 = 544 / 159 ∧ ignoringQuoteRegret 8 = 136 / 39 := by
  decide +kernel

-- In the reversed protocol, the seller accepts exactly when price exceeds cost.
def buyerPostedGain (handSize price : Nat) : Rat :=
  if price ≤ 10 then 0
  else if price ≤ 60 then (1 - highPrior handSize) * (lastQuoteValue .low - (price : Rat))
  else pooledValue handSize - (price : Rat)

theorem buyer_posted_optimal (handSize price : Nat) (h : handSize = 10 ∨ handSize = 8) :
    buyerPostedGain handSize price ≤ buyerPostedGain handSize 11 := by
  have lowMass : 0 ≤ 1 - highPrior handSize := by
    rcases h with rfl | rfl <;> decide +kernel
  have attainable : 0 ≤ buyerPostedGain handSize 11 := by
    rcases h with rfl | rfl <;> decide +kernel
  have pooledBound : pooledValue handSize < 50 := by
    rcases h with rfl | rfl <;> decide +kernel
  by_cases belowCost : price ≤ 10
  · simpa [buyerPostedGain, belowCost] using attainable
  · by_cases lowOnly : price ≤ 60
    · have lower := Rat.natCast_le_natCast.mpr (show 11 ≤ price by omega)
      simp [buyerPostedGain, belowCost, lowOnly]
      exact Rat.mul_le_mul_of_nonneg_left (by grind) lowMass
    · have lower := Rat.natCast_le_natCast.mpr (show 61 ≤ price by omega)
      have noGain : buyerPostedGain handSize price ≤ 0 := by
        simp [buyerPostedGain, belowCost, lowOnly]
        grind
      exact Rat.le_trans noGain attainable

theorem buyer_posted_values :
    buyerPostedGain 10 11 = 3104 / 159 ∧ buyerPostedGain 8 11 = 776 / 39 := by
  decide +kernel

end Figgie
