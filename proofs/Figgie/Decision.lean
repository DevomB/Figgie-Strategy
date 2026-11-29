import Std

namespace Figgie

theorem strict_mutual_gain_iff (value cost : Rat) :
    (∃ price : Rat, 0 < value - price ∧ 0 < price - cost) ↔ cost < value := by
  constructor
  · rintro ⟨price, hv, hc⟩
    grind
  · intro h
    refine ⟨(cost + value) / 2, ?_, ?_⟩ <;> grind
-- Unnormalized mean over worlds given as (probability mass, net gain).
def weightedGain (worlds : List (Rat × Rat)) (likelihood : Rat × Rat → Rat) : Rat :=
  (worlds.map fun w => w.1 * (likelihood w * w.2)).sum

def adverseLikelihood (ratio : Rat) (world : Rat × Rat) : Rat :=
  if world.2 < 0 then ratio else 1

theorem adverse_likelihood_minimizes (worlds : List (Rat × Rat)) (ratio : Rat)
    (likelihood : Rat × Rat → Rat)
    (h : ∀ w ∈ worlds, 0 ≤ w.1 ∧ 1 ≤ likelihood w ∧ likelihood w ≤ ratio) :
    weightedGain worlds (adverseLikelihood ratio) ≤ weightedGain worlds likelihood := by
  induction worlds with
  | nil => simp [weightedGain] <;> grind
  | cons w rest ih =>
    have ⟨mass, lower, upper⟩ := h w (by simp)
    have tail := ih (fun x hx => h x (List.mem_cons_of_mem w hx))
    have term : adverseLikelihood ratio w * w.2 ≤ likelihood w * w.2 := by
      unfold adverseLikelihood
      split
      · rename_i loss
        have nonneg : 0 ≤ (ratio - likelihood w) * (-w.2) :=
          Rat.mul_nonneg ((Rat.le_iff_sub_nonneg _ _).mp upper) (by grind)
        grind
      · rename_i gain
        exact Rat.mul_le_mul_of_nonneg_right lower (by grind)
    have weighted := Rat.mul_le_mul_of_nonneg_left term mass
    simp only [weightedGain, List.map_cons, List.sum_cons] at *
    grind
theorem quote_pivot_threshold (goalProb pivotalProb premium price : Rat)
    (hg : 0 < goalProb) (hp : 0 < premium) :
    price < goalProb * (10 + pivotalProb * premium) ↔
      (price / goalProb - 10) / premium < pivotalProb := by
  rw [Rat.div_lt_iff hp, Rat.sub_lt_iff, Rat.div_lt_iff hg]
  grind

def positivePart (gain : Rat) : Rat :=
  if 0 < gain then gain else 0

def choiceGain (take : Bool) (gain : Rat) : Rat :=
  if take then gain else 0

theorem take_rule_optimal (gain : Rat) (take : Bool) :
    choiceGain take gain ≤ positivePart gain := by
  cases take <;> unfold choiceGain positivePart <;> split <;> grind

theorem take_rule_regret (gain : Rat) (take : Bool) :
    positivePart gain - choiceGain take gain =
      if take then positivePart (-gain) else positivePart gain := by
  cases take <;> unfold positivePart choiceGain <;> split <;> grind

theorem positive_part_pooling (first second : Rat) :
    positivePart (first + second) ≤ positivePart first + positivePart second := by
  unfold positivePart
  split <;> split <;> split <;> grind

theorem positive_mass_preserves_decision (joint mass : Rat) (h : 0 < mass) :
    0 < joint / mass ↔ 0 < joint := by
  simpa [Rat.zero_mul] using (Rat.lt_div_iff (a := 0) (b := joint) h)

theorem buy_penny_increment (oldMass oldGross addedMass addedGross price : Rat) :
    oldGross + addedGross - (oldMass + addedMass) * (price + 1) -
      (oldGross - oldMass * price) =
      addedGross - addedMass * (price + 1) - oldMass := by grind

theorem sell_penny_increment (oldMass oldCost addedMass addedCost price : Rat) :
    (oldMass + addedMass) * (price - 1) - (oldCost + addedCost) -
      (oldMass * price - oldCost) =
      addedMass * (price - 1) - addedCost - oldMass := by grind

theorem best_response_error_bound (actualBest actualChosen fittedBest fittedChosen error : Rat)
    (bestError : actualBest ≤ fittedBest + error)
    (chosenError : fittedChosen ≤ actualChosen + error)
    (fittedOptimal : fittedBest ≤ fittedChosen) :
    actualBest - actualChosen ≤ 2 * error := by grind

-- Chance branches represent observations available to the player. Hidden states
-- are integrated in the leaf payoffs and observation probabilities.
inductive DecisionTree where
  | leaf (payoff : Rat)
  | action (first second : DecisionTree)
  | observe (probability : Rat) (nonneg : 0 ≤ probability) (atMostOne : probability ≤ 1)
      (first second : DecisionTree)

namespace DecisionTree

def average (probability first second : Rat) : Rat :=
  probability * first + (1 - probability) * second

def optimal : DecisionTree → Rat
  | .leaf payout => payout
  | .action first second =>
    let a := first.optimal
    let b := second.optimal
    if a ≤ b then b else a
  | .observe probability _ _ first second =>
    average probability first.optimal second.optimal

inductive Attainable : DecisionTree → Rat → Prop where
  | leaf (payoff : Rat) : Attainable (.leaf payoff) payoff
  | first {a b : DecisionTree} {value : Rat} (choice : Attainable a value) :
      Attainable (.action a b) value
  | second {a b : DecisionTree} {value : Rat} (choice : Attainable b value) :
      Attainable (.action a b) value
  | observe {a b : DecisionTree} {av bv prob : Rat} {lower upper}
      (first : Attainable a av) (second : Attainable b bv) :
      Attainable (.observe prob lower upper a b) (average prob av bv)

theorem dominates (tree : DecisionTree) (value : Rat) (h : tree.Attainable value) :
    value ≤ tree.optimal := by
  induction h with
  | leaf payoff => exact Rat.le_refl
  | first _ ih =>
    simp only [optimal]
    split <;> grind
  | second _ ih =>
    simp only [optimal]
    split <;> grind
  | @observe a b av bv prob lower upper _ _ ia ib =>
    have wa := Rat.mul_le_mul_of_nonneg_left ia lower
    have wb := Rat.mul_le_mul_of_nonneg_left ib (show 0 ≤ 1 - prob by grind)
    simp only [optimal, average]
    grind

theorem optimal_attainable (tree : DecisionTree) : tree.Attainable tree.optimal := by
  induction tree with
  | leaf payoff => exact .leaf payoff
  | action first second ia ib =>
    simp only [optimal]
    split
    · exact .second ib
    · exact .first ia
  | observe probability lower upper first second ia ib =>
    exact .observe ia ib

end DecisionTree

end Figgie
