import Figgie.Settlement

namespace Figgie

-- In the timed model, K = exp(mu * horizon) and v = exp(mu * remaining).
def resetScore (loss cost remainingFactor : Rat) : Rat :=
  loss * remainingFactor - loss - cost * remainingFactor * remainingFactor

def resetGain (loss cost horizonFactor remainingFactor : Rat) : Rat :=
  resetScore loss cost remainingFactor / (horizonFactor * horizonFactor)

theorem reset_score_difference (loss cost x y : Rat) :
    resetScore loss cost y - resetScore loss cost x =
      (y - x) * (loss - cost * (x + y)) := by
  unfold resetScore
  grind

theorem reset_score_at_vertex (loss cost peak x : Rat) (vertex : loss = 2 * cost * peak) :
    resetScore loss cost peak - resetScore loss cost x = cost * (peak - x) * (peak - x) := by
  rw [reset_score_difference, vertex]
  grind

private theorem square_nonneg (x : Rat) : 0 ≤ x * x := by
  by_cases h : 0 ≤ x
  · exact Rat.mul_nonneg h h
  · have positive : 0 ≤ -x := by grind
    have := Rat.mul_nonneg positive positive
    grind

def resetRemainingFactor (peak horizonFactor : Rat) : Rat :=
  if peak < 1 then 1 else if horizonFactor < peak then horizonFactor else peak

theorem reset_schedule_optimal (loss cost peak horizonFactor candidate : Rat)
    (costNonneg : 0 ≤ cost) (vertex : loss = 2 * cost * peak)
    (within : 1 ≤ candidate ∧ candidate ≤ horizonFactor) :
    resetScore loss cost candidate ≤
      resetScore loss cost (resetRemainingFactor peak horizonFactor) := by
  unfold resetRemainingFactor
  split
  · rename_i before
    have factor : loss - cost * (candidate + 1) ≤ 0 := by
      have bound := Rat.mul_le_mul_of_nonneg_left
        (show 2 * peak ≤ candidate + 1 by grind) costNonneg
      grind
    have nonneg := Rat.mul_nonneg (show 0 ≤ candidate - 1 by grind) (show 0 ≤ -(loss - cost * (candidate + 1)) by grind)
    have diff := reset_score_difference loss cost candidate 1
    grind
  · split
    · rename_i after
      have factor : 0 ≤ loss - cost * (candidate + horizonFactor) := by
        have bound := Rat.mul_le_mul_of_nonneg_left
          (show candidate + horizonFactor ≤ 2 * peak by grind) costNonneg
        grind
      have nonneg := Rat.mul_nonneg (show 0 ≤ horizonFactor - candidate by grind) factor
      have diff := reset_score_difference loss cost candidate horizonFactor
      grind
    · have nonneg := Rat.mul_nonneg costNonneg (square_nonneg (peak - candidate))
      have diff := reset_score_at_vertex loss cost peak candidate vertex
      grind

theorem one_shot_reset_values :
    resetRemainingFactor 3 4 = 3 ∧ resetRemainingFactor 3 8 = 3 ∧
    resetGain 60 10 4 4 = 5 / 4 ∧ resetGain 60 10 4 3 = 15 / 8 ∧
    resetGain 60 10 8 8 = -55 / 16 ∧ resetGain 60 10 8 3 = 15 / 32 := by
  decide +kernel

theorem reset_cost_ceiling (v : Rat) :
    resetScore 60 15 v ≤ 0 := by
  have nonneg := Rat.mul_le_mul_of_nonneg_left
    (square_nonneg (v - 2)) (show 0 ≤ (15 : Rat) by decide)
  unfold resetScore
  grind

-- Reposting has rate alpha and filling has rate 2 * alpha.
def repostThenFillSurvival (slowSurvival : Rat) : Rat :=
  2 * slowSurvival - slowSurvival * slowSurvival

theorem repost_gain_reduction (loss slowSurvival : Rat) :
    loss * (repostThenFillSurvival slowSurvival - slowSurvival * slowSurvival) =
      (2 * loss) * (slowSurvival - slowSurvival * slowSurvival) := by
  unfold repostThenFillSurvival
  grind

theorem repost_model_values :
    resetRemainingFactor 6 4 = 4 ∧ resetGain 120 10 4 4 = 25 / 2 ∧
    resetRemainingFactor 6 8 = 6 ∧ resetGain 120 10 8 8 = 25 / 8 ∧
    resetGain 120 10 8 6 = 15 / 4 := by
  decide +kernel

theorem reset_threat_loss (extra : Nat) :
    payout 8 3 ([2, 2, 1] ++ List.replicate extra 0) - payout 8 3 ([3, 1, 1] ++ List.replicate extra 0) = 60 := by
  simp (disch := first | decide | simp) only [payout, payout_append_zeros]
  decide +kernel

end Figgie
