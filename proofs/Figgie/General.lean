import Figgie.Settlement
import Figgie.Sums

namespace Figgie

/-!
# Parameterized settlement and priors

`Settlement.lean` fixes the official redemption of ten and pool of two hundred inside
`payout`, and `Rules.lean` fixes the four-suit deck family. The theorems here remove
those restrictions:

* `settle_general_conservation` holds for an arbitrary number of seats, arbitrary hand
  sizes, an arbitrary per-suit redemption vector and an arbitrary share rule that sums
  to one. Only the residual pool needs to be shared.
* `bonusGeneral` keeps the pool, the per-card redemption and the goal total symbolic,
  and `official_bonus` recovers the official rule as one instance.
* `payoutWith_difference` separates the linear card value from the bonus share, so a
  trade's payoff change depends on the rival list only through the share gap.
* `pivotal_buy_gain` replaces the two numeric buy witnesses with a universally
  quantified statement about any seat count and any rivals.
* `weighted_average_bounds` gives the posterior as a convex combination of payoffs for
  an arbitrary deck prior, not only the uniform one.

Every statement is universally quantified over the finite lists involved; none is a
numeric evaluation.
-/

/-- Sum of `f` over `xs` plus `c` times the sum over `ys`, where the two lists are
aligned index by index. -/
theorem sum_zipWith_add_right {α : Type} (xs : List α) (ys : List Rat) (f : α → Rat) (c : Rat)
    (aligned : ys.length = xs.length) :
    (List.zipWith (fun a b => f a + c * b) xs ys).sum = (xs.map f).sum + c * ys.sum := by
  induction xs generalizing ys with
  | nil =>
    obtain rfl : ys = [] := List.eq_nil_of_length_eq_zero aligned
    simp only [List.zipWith_nil_left, List.sum_nil, List.map_nil]
    grind
  | cons x xs ih =>
    cases ys with
    | nil => simp at aligned
    | cons y ys =>
      simp only [List.zipWith_cons_cons, List.sum_cons, List.map_cons,
        ih ys (by simpa using aligned)]
      grind

/-- Redemption value of one seat's holdings under an arbitrary per-suit redemption
vector, in the same suit order. -/
def redeemValue (holdings : List Nat) (redeem : List Rat) : Rat :=
  (List.zipWith (fun (h : Nat) (r : Rat) => (h : Rat) * r) holdings redeem).sum

/-- Total redemption the pot pays across all seats. -/
def potRedemption (seats : List (List Nat)) (redeem : List Rat) : Rat :=
  (seats.map fun holdings => redeemValue holdings redeem).sum

/-- Gross settlement of one seat: its own redemption plus its share of the residual
pool. No seat count, hand capacity, goal total or pool size is fixed. -/
def settleGeneral (seats : List (List Nat)) (redeem : List Rat) (pool share : Rat)
    (holdings : List Nat) : Rat :=
  redeemValue holdings redeem + (pool - potRedemption seats redeem) * share

/-- Conservation for an arbitrary seat count, arbitrary capacities, an arbitrary
redemption vector and any share rule that sums to one. -/
theorem settle_general_conservation (seats : List (List Nat)) (redeem : List Rat)
    (pool : Rat) (shares : List Rat) (aligned : shares.length = seats.length)
    (normalized : shares.sum = 1) :
    (List.zipWith (fun holdings share => settleGeneral seats redeem pool share holdings)
      seats shares).sum = pool := by
  have key : (List.zipWith (fun holdings share =>
      redeemValue holdings redeem + (pool - potRedemption seats redeem) * share)
        seats shares).sum =
      (seats.map fun holdings => redeemValue holdings redeem).sum
        + (pool - potRedemption seats redeem) * shares.sum :=
    sum_zipWith_add_right seats shares (fun holdings => redeemValue holdings redeem)
      (pool - potRedemption seats redeem) aligned
  simp only [settleGeneral]
  rw [key, normalized]
  unfold potRedemption
  grind

/-- Residual pool left for the bonus: pool minus total redemption at a symbolic
per-card redemption and goal total. -/
def bonusGeneral (pool redemption goalTotal : Rat) : Rat := pool - redemption * goalTotal

theorem bonus_nonneg_iff (pool redemption goalTotal : Rat) :
    0 ≤ bonusGeneral pool redemption goalTotal ↔ redemption * goalTotal ≤ pool := by
  unfold bonusGeneral
  grind

/-- The official bonus is the general residual pool at pool 200 and redemption 10. -/
theorem official_bonus (goalSize : Nat) :
    bonusGeneral 200 10 (goalSize : Rat) = bonus goalSize := by
  unfold bonusGeneral bonus
  grind

/-- Gross payout with symbolic redemption and bonus. -/
def payoutGeneral (redemption bonusAmount : Rat) (own : Nat) (rivals : List Nat) : Rat :=
  redemption * (own : Rat) + bonusAmount * shareAgainst own rivals

/-- The official payout is the general one at the official constants. -/
theorem official_payout (goalSize own : Nat) (rivals : List Nat) :
    payoutGeneral 10 (bonus goalSize) own rivals = payout goalSize own rivals := by
  unfold payoutGeneral payout payoutWith
  rfl

/-- A payoff difference splits into a linear card term and a bonus term that depends on
the rival list only through the share gap. -/
theorem payoutWith_difference (redemption bonusAmount : Rat) (own other : Nat)
    (first second : List Nat) :
    payoutWith redemption bonusAmount own first -
        payoutWith redemption bonusAmount other second =
      redemption * ((own : Rat) - (other : Rat)) +
        bonusAmount * (shareAgainst own first - shareAgainst other second) := by
  unfold payoutWith
  grind

/-- Any rival strictly above the focal count kills the focal share. -/
theorem share_zero_of_behind (own : Nat) (rivals : List Nat)
    (h : ∃ x ∈ rivals, own < x) : shareAgainst own rivals = 0 := by
  obtain ⟨x, hx, hlt⟩ := h
  unfold shareAgainst
  have anyTrue : rivals.any (fun y => decide (own < y)) = true :=
    List.any_eq_true.mpr ⟨x, hx, by simp [hlt]⟩
  simp [anyTrue]

/-- A buy that takes the buyer from behind to a strict lead raises gross payout by
exactly `redemption + bonus`, for any seat count and any rivals. This is the
parameterized form of the numeric pivotal-buy witnesses. -/
theorem pivotal_buy_gain (redemption bonusAmount : Rat) (own seller : Nat)
    (outsiders : List Nat)
    (behind : ∃ x ∈ (seller + 1) :: outsiders, own < x)
    (lead : ∀ x ∈ seller :: outsiders, x < own + 1) :
    payoutWith redemption bonusAmount (own + 1) (seller :: outsiders) -
        payoutWith redemption bonusAmount own ((seller + 1) :: outsiders) =
      redemption + bonusAmount := by
  rw [payoutWith_difference]
  have h0 := share_zero_of_behind own ((seller + 1) :: outsiders) behind
  have h1 := share_of_strict_lead (own + 1) (seller :: outsiders) lead
  rw [h0, h1]
  have cast : ((own + 1 : Nat) : Rat) = (own : Rat) + 1 := by simp
  rw [cast]
  grind

/-- Posterior expectation for an arbitrary prior: a weighted average of the payoff
over the worlds. -/
def weightedAverage (pairs : List (Rat × Rat)) : Rat :=
  (pairs.map fun p => p.1 * p.2).sum / (pairs.map (·.1)).sum

/-- A posterior expectation of a bounded payoff lies in the payoff range, for any prior
weights. This is what the uniform-deck assumption was doing in the opening notes. -/
theorem weighted_average_bounds (pairs : List (Rat × Rat)) (lower upper : Rat)
    (nonneg : ∀ p ∈ pairs, 0 ≤ p.1)
    (positive : 0 < (pairs.map (·.1)).sum)
    (lowerBound : ∀ p ∈ pairs, 0 < p.1 → lower ≤ p.2)
    (upperBound : ∀ p ∈ pairs, 0 < p.1 → p.2 ≤ upper) :
    lower ≤ weightedAverage pairs ∧ weightedAverage pairs ≤ upper := by
  have lowerSum : lower * (pairs.map (·.1)).sum ≤ (pairs.map fun p => p.1 * p.2).sum := by
    have step : ((pairs.map fun p => p.1 * lower).sum) ≤
        (pairs.map fun p => p.1 * p.2).sum := by
      apply sum_map_le
      intro p hp
      by_cases zero : p.1 = 0
      · simp [zero]
      · have pos : 0 < p.1 := Rat.lt_of_le_of_ne (nonneg p hp) (fun h => zero h.symm)
        exact Rat.mul_le_mul_of_nonneg_left (lowerBound p hp pos) (Rat.le_of_lt pos)
    rw [sum_map_mul_right] at step
    grind
  have upperSum : (pairs.map fun p => p.1 * p.2).sum ≤ upper * (pairs.map (·.1)).sum := by
    have step : (pairs.map fun p => p.1 * p.2).sum ≤
        (pairs.map fun p => p.1 * upper).sum := by
      apply sum_map_le
      intro p hp
      by_cases zero : p.1 = 0
      · simp [zero]
      · have pos : 0 < p.1 := Rat.lt_of_le_of_ne (nonneg p hp) (fun h => zero h.symm)
        exact Rat.mul_le_mul_of_nonneg_left (upperBound p hp pos) (Rat.le_of_lt pos)
    rw [sum_map_mul_right] at step
    grind
  constructor
  · unfold weightedAverage
    exact Rat.not_lt.mp fun lowerLt => by
      have h := (Rat.div_lt_iff positive).mp lowerLt
      grind
  · unfold weightedAverage
    exact Rat.not_lt.mp fun upperLt => by
      have h := (Rat.lt_div_iff positive).mp upperLt
      grind

end Figgie
