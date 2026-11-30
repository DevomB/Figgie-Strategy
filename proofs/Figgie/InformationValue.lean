import Figgie.Decision

namespace Figgie

theorem positive_part_absolute_identity (margin : Rat) :
    2 * positivePart margin = margin + margin.abs := by
  unfold positivePart
  split
  · rw [Rat.abs_of_nonneg (by grind)]
    grind
  · rw [Rat.abs_of_nonpos (by grind)]
    grind

theorem positive_part_value_of_refinement (q first second : Rat)
    (lower : 0 ≤ q) (upper : q ≤ 1) :
    positivePart (q * first + (1 - q) * second) ≤
      q * positivePart first + (1 - q) * positivePart second := by
  have firstWeighted := Rat.mul_le_mul_of_nonneg_left
    (take_rule_optimal first true) lower
  have secondWeighted := Rat.mul_le_mul_of_nonneg_left
    (take_rule_optimal second true) (show 0 ≤ 1 - q by grind)
  have firstNonnegative := Rat.mul_le_mul_of_nonneg_left
    (take_rule_optimal first false) lower
  have secondNonnegative := Rat.mul_le_mul_of_nonneg_left
    (take_rule_optimal second false) (show 0 ≤ 1 - q by grind)
  simp [choiceGain] at firstWeighted secondWeighted firstNonnegative secondNonnegative
  by_cases h : 0 < q * first + (1 - q) * second
  · rw [show positivePart (q * first + (1 - q) * second) = q * first + (1 - q) * second by
      simp [positivePart, h]]
    grind
  · rw [show positivePart (q * first + (1 - q) * second) = 0 by
      simp [positivePart, h]]
    grind

end Figgie
