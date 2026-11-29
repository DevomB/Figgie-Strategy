import Figgie.Decision
import Figgie.Settlement

namespace Figgie

def cueOutsiders : Bool → Bool → List Nat
  | false, false => [0, 0, 5]
  | false, true => [0, 2, 3]
  | true, false => [2, 0, 3]
  | true, true => [1, 4, 0]

theorem joint_cue_value (first second : Bool) :
    payout 8 3 (0 :: cueOutsiders first second) -
      payout 8 2 (1 :: cueOutsiders first second) =
      if first == second then 10 else 70 := by
  cases first <;> cases second <;> decide +kernel

theorem joint_cue_seller_cost (first second : Bool) :
    payout 8 1 (2 :: cueOutsiders first second) -
      payout 8 0 (3 :: cueOutsiders first second) = 10 := by
  cases first <;> cases second <;> decide +kernel

theorem fair_cues_force_joint_weights (p00 p01 p10 p11 theta : Rat)
    (row : p00 + p01 = 1 / 2) (otherRow : p10 + p11 = 1 / 2)
    (column : p00 + p10 = 1 / 2) (disagree : p01 + p10 = theta) :
    p00 = (1 - theta) / 2 ∧ p01 = theta / 2 ∧
    p10 = theta / 2 ∧ p11 = (1 - theta) / 2 := by
  repeat' constructor <;> grind

def jointCueMargin (price disagreement : Rat) : Rat :=
  (1 - disagreement) * (10 - price) + disagreement * (70 - price)

theorem joint_cue_margin (price disagreement : Rat) :
    jointCueMargin price disagreement = 10 + 60 * disagreement - price := by
  unfold jointCueMargin
  grind

theorem paired_cue_value (theta : Rat) :
    30 * theta - positivePart (jointCueMargin 40 theta) =
      if theta ≤ 1 / 2 then 30 * theta else 30 * (1 - theta) := by
  rw [joint_cue_margin]
  unfold positivePart
  split <;> split <;> grind

theorem joint_cue_exact_examples :
    jointCueMargin 40 (1 / 4) = -15 ∧
    jointCueMargin 40 (3 / 4) = 15 ∧
    30 * (1 / 2 : Rat) - positivePart (jointCueMargin 40 (1 / 2)) = 15 := by
  decide +kernel

end Figgie
