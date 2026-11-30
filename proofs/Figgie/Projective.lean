import Figgie.Sums

namespace Figgie

/-!
# Projective decision robustness: the break-even tilt

A finite posterior is a list of states. Each state carries a probability `π`, a
nonnegative gain part `up` and a nonnegative loss part `down`; the net payoff of the
transaction in that state is `up - down`, and a state is *pure* when one of the two
parts vanishes. `projGain` is the nominal expected gain `A = Σ π·up` and `projLoss`
the nominal expected loss `B = Σ π·down`.

In Hilbert's projective metric a ball of radius `log r` around the nominal belief is
exactly the set of reweightings `π ↦ π·s` whose likelihood factor satisfies
`1 ≤ s ≤ r` with the extreme value `r` attained; `s` is the right coordinate because
`d_H(μ,ν) = log (max s / min s)` for `ν ∝ μ·s`. The two theorems below are the two
halves of the exact radius `R_H = log (A/B)` of the robustness chapter:

* `projective_lower_bound` — every reweighting with `1 ≤ s ≤ r` keeps the expected
  payoff at least `A - r·B`, so a reweighting of radius below `log (A/B)` cannot
  reverse the sign of a profitable transaction;
* `projective_tilt_zero` — the extremal reweighting, factor `1` on the pure-gain
  states and factor `r` on the pure-loss states, has expected payoff exactly
  `A - r·B`, which vanishes at `r = A/B`; the bound is therefore attained.

Nothing fixes the number of states, the probabilities or the payoff values.
-/

/-- A state: probability, nonnegative gain part, nonnegative loss part. -/
abbrev PayoffState := Rat × Rat × Rat

/-- Nominal expected gain `A = Σ π·up`. -/
def projGain (states : List PayoffState) : Rat :=
  (states.map fun s => s.1 * s.2.1).sum

/-- Nominal expected loss `B = Σ π·down`. -/
def projLoss (states : List PayoffState) : Rat :=
  (states.map fun s => s.1 * s.2.2).sum

/-- Expected payoff under the reweighting `π ↦ π·s`. -/
def projValue (states : List PayoffState) (s : PayoffState → Rat) : Rat :=
  (states.map fun x => x.1 * s x * (x.2.1 - x.2.2)).sum

/-- The extremal likelihood factor: `1` on pure-gain states, `r` on loss states. -/
def projTilt (r : Rat) : PayoffState → Rat :=
  fun x => if x.2.2 = 0 then 1 else r

/-- The reweighted expectation splits into a gain sum and a loss sum. -/
theorem projValue_split (states : List PayoffState) (s : PayoffState → Rat) :
    projValue states s
      = (states.map fun x => x.1 * s x * x.2.1).sum
        - (states.map fun x => x.1 * s x * x.2.2).sum := by
  unfold projValue
  have pointwise : (fun x : PayoffState => x.1 * s x * (x.2.1 - x.2.2))
      = fun x => x.1 * s x * x.2.1 - x.1 * s x * x.2.2 := by
    funext x
    grind
  rw [pointwise, sum_map_sub]

/-- A likelihood factor of at least one can only raise the expected gain. -/
theorem projGain_le_tilted (states : List PayoffState) (s : PayoffState → Rat)
    (hprob : ∀ x ∈ states, 0 ≤ x.1)
    (hup : ∀ x ∈ states, 0 ≤ x.2.1)
    (hs : ∀ x ∈ states, 1 ≤ s x) :
    projGain states ≤ (states.map fun x => x.1 * s x * x.2.1).sum := by
  unfold projGain
  apply sum_map_le
  intro x hx
  have hp := hprob x hx
  have hu := hup x hx
  have h1 := hs x hx
  have step : x.1 * 1 ≤ x.1 * s x := Rat.mul_le_mul_of_nonneg_left h1 hp
  have scaled := Rat.mul_le_mul_of_nonneg_right step hu
  grind

/-- A likelihood factor capped at `r` cannot raise the expected loss above `r·B`. -/
theorem tilted_loss_le (states : List PayoffState) (s : PayoffState → Rat) (r : Rat)
    (hprob : ∀ x ∈ states, 0 ≤ x.1)
    (hdown : ∀ x ∈ states, 0 ≤ x.2.2)
    (hs : ∀ x ∈ states, s x ≤ r) :
    (states.map fun x => x.1 * s x * x.2.2).sum ≤ r * projLoss states := by
  unfold projLoss
  rw [← sum_map_mul_left]
  apply sum_map_le
  intro x hx
  have hp := hprob x hx
  have hd := hdown x hx
  have hsr := hs x hx
  have step : x.1 * s x ≤ x.1 * r := Rat.mul_le_mul_of_nonneg_left hsr hp
  have scaled := Rat.mul_le_mul_of_nonneg_right step hd
  grind

/-- **Lower bound.** Every reweighting with likelihood factor in `[1, r]` leaves the
expected payoff at least `A - r·B`. -/
theorem projective_lower_bound (states : List PayoffState) (s : PayoffState → Rat)
    (r : Rat) (hprob : ∀ x ∈ states, 0 ≤ x.1)
    (hup : ∀ x ∈ states, 0 ≤ x.2.1)
    (hdown : ∀ x ∈ states, 0 ≤ x.2.2)
    (hs : ∀ x ∈ states, 1 ≤ s x ∧ s x ≤ r) :
    projGain states - r * projLoss states ≤ projValue states s := by
  rw [projValue_split]
  have gains := projGain_le_tilted states s hprob hup (fun x hx => (hs x hx).1)
  have losses := tilted_loss_le states s r hprob hdown (fun x hx => (hs x hx).2)
  grind

/-- **Sign preservation.** If `r·B < A` then no reweighting of likelihood radius
`log r` makes a nominally profitable transaction lose money. -/
theorem projective_robust_sign (states : List PayoffState) (s : PayoffState → Rat)
    (r : Rat) (hprob : ∀ x ∈ states, 0 ≤ x.1)
    (hup : ∀ x ∈ states, 0 ≤ x.2.1)
    (hdown : ∀ x ∈ states, 0 ≤ x.2.2)
    (hs : ∀ x ∈ states, 1 ≤ s x ∧ s x ≤ r)
    (hpos : r * projLoss states < projGain states) :
    0 < projValue states s := by
  have lower := projective_lower_bound states s r hprob hup hdown hs
  grind

/-- The extremal factor sends a pure state's payoff to `up - r·down`. -/
theorem tilt_pointwise (x : PayoffState) (r : Rat) (h : x.2.1 = 0 ∨ x.2.2 = 0) :
    x.1 * projTilt r x * (x.2.1 - x.2.2) = x.1 * x.2.1 - r * (x.1 * x.2.2) := by
  unfold projTilt
  by_cases hd : x.2.2 = 0
  · rw [if_pos hd]
    grind
  · rw [if_neg hd]
    rcases h with h | h
    · grind
    · grind

/-- **Attainment.** On pure states the extremal reweighting has expected payoff exactly
`A - r·B`, so the lower bound is attained at every `r`. -/
theorem projective_break_even (states : List PayoffState) (r : Rat)
    (hdisj : ∀ x ∈ states, x.2.1 = 0 ∨ x.2.2 = 0) :
    projValue states (projTilt r) = projGain states - r * projLoss states := by
  unfold projValue projGain projLoss
  induction states with
  | nil => simp only [List.map_nil, List.sum_nil]; grind
  | cons x xs ih =>
    have hx := hdisj x (List.mem_cons_self ..)
    have htail : ∀ y ∈ xs, y.2.1 = 0 ∨ y.2.2 = 0 :=
      fun y hy => hdisj y (List.mem_cons_of_mem x hy)
    have ih' := ih htail
    have head := tilt_pointwise x r hx
    simp only [List.map_cons, List.sum_cons]
    rw [head, ih']
    grind

/-- **Break-even.** If the likelihood factor satisfies `r·B = A` — that is, if
`r = A/B`, the exponential of the projective radius — the extremal reweighting makes
the transaction exactly marginal. -/
theorem projective_tilt_zero (states : List PayoffState) (r : Rat)
    (hdisj : ∀ x ∈ states, x.2.1 = 0 ∨ x.2.2 = 0)
    (hAB : r * projLoss states = projGain states) :
    projValue states (projTilt r) = 0 := by
  rw [projective_break_even states r hdisj, hAB]
  grind

/-- The reweighting normaliser `Σ π·s`, i.e. the denominator that turns the weighted
numerator `projValue` into an expectation. -/
def projMass (states : List PayoffState) (s : PayoffState → Rat) : Rat :=
 (states.map fun x => x.1 * s x).sum

/-- **Normalised versus unnormalised.** With positive normaliser the sign of the
normalised expected payoff `projValue / projMass` is the sign of `projValue`; this is
the only step needed to pass from the arithmetic the theorems below establish to the
statement about probabilities. -/
theorem projValue_sign_iff (states : List PayoffState) (s : PayoffState → Rat)
 (hmass : 0 < projMass states s) :
 0 < projValue states s ↔ 0 < projValue states s / projMass states s := by
 unfold projMass at hmass ⊢
 rw [Rat.div_def]
 exact ⟨fun h => Rat.mul_pos h (Rat.inv_pos.mpr hmass), fun h => by
  have hpos := Rat.mul_lt_mul_of_pos_right h hmass
  rw [Rat.mul_assoc, Rat.inv_mul_cancel _ (Rat.ne_of_gt hmass), Rat.mul_one,
   Rat.zero_mul] at hpos
  exact hpos⟩

/-- **Normalised break-even.** At `r = A/B` the extremal reweighting makes the
*normalised* expected payoff zero, not merely the unnormalised numerator. The
hypothesis is not decoration: division by a zero normaliser is meaningless as a
probability statement, so the normalised conclusion is stated only for a positive
normaliser. It is bound as `_hmass` because the rational identity does not consume it
arithmetically; the caller still has to supply it. -/
theorem projTilt_zero_normalised (states : List PayoffState) (r : Rat)
 (hdisj : ∀ x ∈ states, x.2.1 = 0 ∨ x.2.2 = 0)
 (hAB : r * projLoss states = projGain states)
 (_hmass : 0 < projMass states (projTilt r)) :
 projValue states (projTilt r) / projMass states (projTilt r) = 0 := by
 unfold projMass
 rw [projective_tilt_zero states r hdisj hAB, Rat.div_def, Rat.zero_mul]

end Figgie
