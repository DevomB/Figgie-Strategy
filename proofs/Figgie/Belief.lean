import Figgie.Sums

namespace Figgie

/-!
# Bayes consistency and posterior normalization

Public beliefs move by Bayes' rule. Two facts carry all the structure the
belief-dynamics note needs, and both are pure finite algebra.

* `bayes_martingale`: if signal `s` has probability `σ_s` and carries the unnormalized
  contribution `N_s` of some payoff, then weighting each posterior mean `N_s / σ_s` by
  `σ_s` and summing recovers the total contribution. In expectation form this is the
  statement that posterior means are a martingale under the prior.
* `expected_posterior_probability`: consequently the prior probability of any event is
  the `σ`-weighted average of its posterior probabilities. This is the "no expected
  drift" law, stated for an arbitrary finite signal set.
* `posterior_normalized`: the posterior masses `m / σ` of a signal sum to one.

No distributional form, signal count or payoff range is fixed.
-/

/-- Bayes consistency in expectation form. -/
theorem bayes_martingale (signals : List (Rat × Rat))
    (nonzero : ∀ s ∈ signals, s.1 ≠ 0) :
    (signals.map fun s => s.1 * (s.2 / s.1)).sum = (signals.map fun s => s.2).sum := by
  have termwise : ∀ s ∈ signals, s.1 * (s.2 / s.1) = s.2 := by
    intro s hs
    have := Rat.div_mul_cancel (a := s.2) (b := s.1) (nonzero s hs)
    grind
  rw [List.map_congr_left termwise]

/-- The prior probability of an event is the signal-probability-weighted average of its
posterior probabilities: beliefs have no expected drift. -/
theorem expected_posterior_probability (signals : List (Rat × Rat)) (prior : Rat)
    (nonzero : ∀ s ∈ signals, s.1 ≠ 0)
    (total : (signals.map fun s => s.2).sum = prior) :
    (signals.map fun s => s.1 * (s.2 / s.1)).sum = prior := by
  rw [bayes_martingale signals nonzero, total]

/-- Sums of quotients with a common denominator. -/
theorem sum_div_const (masses : List Rat) (total : Rat) :
    (masses.map fun m => m / total).sum = masses.sum / total := by
  induction masses with
  | nil => simp only [List.map_nil, List.sum_nil, Rat.div_def, Rat.zero_mul]
  | cons m ms ih =>
    simp only [List.map_cons, List.sum_cons, ih]
    grind

/-- Posterior masses of one signal sum to one. -/
theorem posterior_normalized (masses : List Rat) (total : Rat)
    (totalSum : masses.sum = total) (nonzero : total ≠ 0) :
    (masses.map fun m => m / total).sum = 1 := by
  rw [sum_div_const, totalSum]
  have := Rat.div_mul_cancel (a := total) (b := total) nonzero
  grind

/-- The same identity with a strictly positive total, the form that arises when the
signal has positive probability. -/
theorem posterior_normalized_of_pos (masses : List Rat) (total : Rat)
    (totalSum : masses.sum = total) (positive : 0 < total) :
    (masses.map fun m => m / total).sum = 1 :=
  posterior_normalized masses total totalSum (by grind)

end Figgie
