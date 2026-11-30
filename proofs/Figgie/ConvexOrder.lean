import Figgie.Decision
import Figgie.Sums

namespace Figgie

/-!
# Convex order of posterior payoff forecasts

A price experiment produces a forecast `F` of the gross value of a trade. Its decision
value at ask `p` is `E[(F - p)_+] - (E F - p)_+`. `OptimalTransport.lean` measures how a
small change of posterior moves one price. This module answers the global question:
when does one forecast dominate another **at every price**?

The answer is convex order. `convexPL` writes a convex piecewise-linear payoff as an
affine part plus a nonnegative combination of call payoffs `(x - b)_+`, and
`stop_loss_dominance` shows that call dominance at every strike, together with equality
of means, implies dominance for every such payoff. `call_payoff_is_convexPL` gives the
converse instantiation, so the two properties are equivalent. Equal means are necessary:
`convexPL 0 (-1) []` is the decreasing affine payoff, whose expectation reverses.
-/

theorem positivePart_convex (t x y : Rat) (ht : 0 ≤ t) (ht₂ : t ≤ 1) :
    positivePart (t * x + (1 - t) * y) ≤
      t * positivePart x + (1 - t) * positivePart y := by
  have ht₃ : 0 ≤ 1 - t := by grind
  have ppNonneg : ∀ z : Rat, 0 ≤ positivePart z := by
    intro z
    unfold positivePart
    split <;> grind
  have hxneg : x ≤ 0 → t * x ≤ 0 := fun hx => by
    have := Rat.mul_le_mul_of_nonneg_left hx ht
    simpa using this
  have hyneg : y ≤ 0 → (1 - t) * y ≤ 0 := fun hy => by
    have := Rat.mul_le_mul_of_nonneg_left hy ht₃
    simpa using this
  have hxnonneg : 0 ≤ x → 0 ≤ t * x := fun hx => Rat.mul_nonneg ht hx
  have hynonneg : 0 ≤ y → 0 ≤ (1 - t) * y := fun hy => Rat.mul_nonneg ht₃ hy
  have rhs : 0 ≤ t * positivePart x + (1 - t) * positivePart y := by
    have first := Rat.mul_nonneg ht (ppNonneg x)
    have second := Rat.mul_nonneg ht₃ (ppNonneg y)
    grind
  unfold positivePart
  split <;> split <;> split <;> grind

/-- Convex piecewise-linear payoff with breakpoints and nonnegative second differences. -/
def convexPL (base slope : Rat) (pairs : List (Rat × Rat)) (x : Rat) : Rat :=
  base + slope * x + (pairs.map fun p => p.2 * positivePart (x - p.1)).sum

theorem convexPL_convex (base slope : Rat) (pairs : List (Rat × Rat)) (x y t : Rat)
    (ht : 0 ≤ t) (ht₂ : t ≤ 1) (nonneg : ∀ p ∈ pairs, 0 ≤ p.2) :
    convexPL base slope pairs (t * x + (1 - t) * y) ≤
      t * convexPL base slope pairs x + (1 - t) * convexPL base slope pairs y := by
  have pointwise : ∀ p ∈ pairs,
      p.2 * positivePart (t * x + (1 - t) * y - p.1) ≤
        t * (p.2 * positivePart (x - p.1)) +
          (1 - t) * (p.2 * positivePart (y - p.1)) := by
    intro p hp
    have split : t * x + (1 - t) * y - p.1 = t * (x - p.1) + (1 - t) * (y - p.1) := by
      grind
    rw [split]
    have convex := positivePart_convex t (x - p.1) (y - p.1) ht ht₂
    have scaled := Rat.mul_le_mul_of_nonneg_left convex (nonneg p hp)
    grind
  have sumBound := sum_map_le pairs
    (fun p => p.2 * positivePart (t * x + (1 - t) * y - p.1))
    (fun p => t * (p.2 * positivePart (x - p.1)) +
      (1 - t) * (p.2 * positivePart (y - p.1))) pointwise
  unfold convexPL
  rw [sum_map_add, sum_map_mul_left, sum_map_mul_left] at sumBound
  grind

/-- A single call payoff is the simplest convex piecewise-linear payoff. -/
theorem call_payoff_is_convexPL (strike x : Rat) :
    convexPL 0 0 [(strike, 1)] x = positivePart (x - strike) := by
  unfold convexPL
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  grind

theorem dot_map_const (weights xs : List Rat) (c : Rat) (aligned : weights.length = xs.length) :
    dot weights (xs.map fun _ => c) = weights.sum * c := by
  simp only [dot]
  induction weights generalizing xs with
  | nil =>
    obtain rfl : xs = [] := List.eq_nil_of_length_eq_zero aligned.symm
    simp only [List.map_nil, List.zipWith_nil_right, List.sum_nil]
    grind
  | cons w ws ih =>
    cases xs with
    | nil => simp at aligned
    | cons x xs =>
      simp only [List.map_cons, List.zipWith_cons_cons, List.sum_cons,
        ih xs (by simpa using aligned)]
      grind

/-- Expectation of a convex piecewise-linear payoff in terms of the call payoffs. -/
theorem convexPL_expectation (weights xs : List Rat) (base slope : Rat)
    (pairs : List (Rat × Rat)) (aligned : weights.length = xs.length) :
    dot weights (xs.map (convexPL base slope pairs)) =
      base * weights.sum + slope * dot weights xs +
        (pairs.map fun p => p.2 *
          dot weights (xs.map fun x => positivePart (x - p.1))).sum := by
  induction pairs with
  | nil =>
    have flat : (fun x => convexPL base slope [] x) = fun x => base + slope * x := by
      funext x
      unfold convexPL
      simp only [List.map_nil, List.sum_nil]
      grind
    rw [List.map_congr_left (fun x _ => congrFun flat x)]
    rw [map_add_pointwise]
    rw [dot_add_right _ _ _ (by simpa using aligned) (by simpa using aligned)]
    rw [dot_map_const _ _ _ aligned, dot_map_scale]
    simp only [List.map_nil, List.sum_nil]
    grind
  | cons p rest ih =>
    have pointwise : xs.map (convexPL base slope (p :: rest)) =
        xs.map (fun x => convexPL base slope rest x + p.2 * positivePart (x - p.1)) := by
      apply List.map_congr_left
      intro x _
      unfold convexPL
      simp only [List.map_cons, List.sum_cons]
      grind
    rw [pointwise, map_add_pointwise]
    rw [dot_add_right _ _ _ (by simpa using aligned) (by simpa using aligned)]
    rw [ih]
    rw [dot_map_mul_left]
    simp only [List.map_cons, List.sum_cons]
    grind

/-- Call dominance at every strike plus equal means implies dominance for every convex
piecewise-linear payoff. -/
theorem stop_loss_dominance (weights xs ys : List Rat) (base slope : Rat)
    (pairs : List (Rat × Rat))
    (alignedX : weights.length = xs.length) (alignedY : weights.length = ys.length)
    (nonneg : ∀ p ∈ pairs, 0 ≤ p.2)
    (mean : dot weights xs = dot weights ys)
    (stopLoss : ∀ strike,
      dot weights (xs.map fun x => positivePart (x - strike)) ≤
        dot weights (ys.map fun y => positivePart (y - strike))) :
    dot weights (xs.map (convexPL base slope pairs)) ≤
      dot weights (ys.map (convexPL base slope pairs)) := by
  rw [convexPL_expectation _ _ _ _ _ alignedX, convexPL_expectation _ _ _ _ _ alignedY]
  have termwise : (pairs.map (fun p => p.2 *
      dot weights (xs.map fun x => positivePart (x - p.1)))).sum ≤
      (pairs.map (fun p => p.2 *
        dot weights (ys.map fun y => positivePart (y - p.1)))).sum := by
    apply sum_map_le
    intro p hp
    exact Rat.mul_le_mul_of_nonneg_left (stopLoss p.1) (nonneg p hp)
  rw [mean]
  grind

end Figgie
