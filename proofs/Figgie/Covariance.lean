import Figgie.Sums

namespace Figgie

/-!
# Fisher–Rao sensitivity of a posterior expectation

A finite posterior is a list of states, each carrying a probability, the payoff `g` of
the action under study and a score `t` (a sufficient statistic for the family of
exponential perturbations). Tilting the law by `1 + ε t` and renormalizing is the
first-order exponential-family perturbation. The exact identities below are the
Fisher–Rao statements the information-geometry note uses:

* `tilted_expectation` and `tilted_mass` expand the tilted moments.
* `tilted_sensitivity` says the change in the expectation is `ε` times the covariance
  `Cov(g, t)`, exactly, with no derivative taken.
* `tilted_score_shift` is the same statement at `g = t`: the tilted mean of the score
  moves by `ε` times the Fisher information `Var(t)`.

Nothing here fixes the support, the number of states or the values of `g` and `t`.
-/

/-- A state: probability, payoff and score. -/
abbrev InfoState := Rat × Rat × Rat

/-- Probability-weighted expectation of a function of the state. -/
def infoExpectation (states : List InfoState) (f : InfoState → Rat) : Rat :=
  (states.map fun s => s.1 * f s).sum

def infoMass (states : List InfoState) : Rat := infoExpectation states fun _ => 1

def infoMeanG (states : List InfoState) : Rat := infoExpectation states fun s => s.2.1

def infoMeanT (states : List InfoState) : Rat := infoExpectation states fun s => s.2.2

def infoMeanGT (states : List InfoState) : Rat :=
  infoExpectation states fun s => s.2.1 * s.2.2

def infoMeanTT (states : List InfoState) : Rat :=
  infoExpectation states fun s => s.2.2 * s.2.2

/-- Expectation after tilting each state's probability by `1 + ε t`. -/
def infoTilted (states : List InfoState) (ε : Rat) : Rat :=
  infoExpectation states fun s => s.2.1 * (1 + ε * s.2.2)

/-- Tilted expectation of the score itself. -/
def infoTiltedScore (states : List InfoState) (ε : Rat) : Rat :=
  infoExpectation states fun s => s.2.2 * (1 + ε * s.2.2)

/-- Total tilted mass. -/
def infoTiltedMass (states : List InfoState) (ε : Rat) : Rat :=
  infoExpectation states fun s => 1 + ε * s.2.2

/-- Covariance of the payoff and the score. -/
def infoCovariance (states : List InfoState) : Rat :=
  infoMeanGT states - infoMeanG states * infoMeanT states

/-- Variance of the score, the Fisher information of the tilt family at `ε = 0`. -/
def infoVariance (states : List InfoState) : Rat :=
  infoMeanTT states - infoMeanT states * infoMeanT states

theorem tilted_expectation (states : List InfoState) (ε : Rat) :
    infoTilted states ε = infoMeanG states + ε * infoMeanGT states := by
  have pointwise : (fun s : InfoState => s.1 * (s.2.1 * (1 + ε * s.2.2))) =
      fun s => s.1 * s.2.1 + ε * (s.1 * (s.2.1 * s.2.2)) := by
    funext s
    grind
  unfold infoTilted infoMeanG infoMeanGT infoExpectation
  simp only [pointwise]
  rw [sum_map_add, sum_map_mul_left]

theorem tilted_mass (states : List InfoState) (ε : Rat) :
    infoTiltedMass states ε = infoMass states + ε * infoMeanT states := by
  have pointwise : (fun s : InfoState => s.1 * (1 + ε * s.2.2)) =
      fun s => s.1 * 1 + ε * (s.1 * s.2.2) := by
    funext s
    grind
  unfold infoTiltedMass infoMass infoMeanT infoExpectation
  simp only [pointwise]
  rw [sum_map_add, sum_map_mul_left]

/-- The exact Fisher–Rao sensitivity: a tilt of size `ε` changes the expectation by
`ε` times the covariance, with no derivative approximation. -/
theorem tilted_sensitivity (states : List InfoState) (ε : Rat)
    (normalized : infoMass states = 1) :
    infoTilted states ε - infoMeanG states * infoTiltedMass states ε =
      ε * infoCovariance states := by
  rw [tilted_expectation, tilted_mass, normalized]
  unfold infoCovariance
  grind

/-- Tilted mean of the score: the score's expectation moves by `ε` times its variance. -/
theorem tilted_score_shift (states : List InfoState) (ε : Rat)
    (normalized : infoMass states = 1) :
    infoTiltedScore states ε - infoMeanT states * infoTiltedMass states ε =
      ε * infoVariance states := by
  have expansion : infoTiltedScore states ε = infoMeanT states + ε * infoMeanTT states := by
    have pointwise : (fun s : InfoState => s.1 * (s.2.2 * (1 + ε * s.2.2))) =
        fun s => s.1 * s.2.2 + ε * (s.1 * (s.2.2 * s.2.2)) := by
      funext s
      grind
    unfold infoTiltedScore infoMeanT infoMeanTT infoExpectation
    simp only [pointwise]
    rw [sum_map_add, sum_map_mul_left]
  rw [expansion, tilted_mass, normalized]
  unfold infoVariance
  grind

end Figgie
