import Figgie.Identification

namespace Figgie

-- The unknown joint cell r is inside the interval precisely when the four
-- coordinates (1-α-β+r, β-r, α-r, r) are nonnegative.
theorem joint_cell_feasible (alpha beta cell : Rat) :
    (0 ≤ 1 - alpha - beta + cell ∧ 0 ≤ beta - cell ∧ 0 ≤ alpha - cell ∧ 0 ≤ cell) ↔
    (0 ≤ cell ∧ alpha + beta - 1 ≤ cell ∧ cell ≤ alpha ∧ cell ≤ beta) := by grind

def cuePolicyBranch (gain loss fee branch good pProbe pTake : Rat) : Rat :=
  (1 - pProbe) * pTake * ((gain + loss) * good - loss * branch) +
    pProbe * (gain * good - fee * branch)

theorem cue_branch_mono (gain loss fee branch smaller larger pProbe pTake : Rat)
    (g : 0 ≤ gain) (l : 0 ≤ loss) (order : smaller ≤ larger)
    (pr : 0 ≤ pProbe) (pr' : pProbe ≤ 1) (take : 0 ≤ pTake) :
    cuePolicyBranch gain loss fee branch smaller pProbe pTake ≤
    cuePolicyBranch gain loss fee branch larger pProbe pTake := by
  have i := Rat.mul_le_mul_of_nonneg_left order (show 0 ≤ gain + loss by grind)
  have j := Rat.mul_le_mul_of_nonneg_left order g
  have k := Rat.mul_nonneg (show 0 ≤ 1 - pProbe by grind) take
  have a := Rat.mul_le_mul_of_nonneg_left
    (show (gain + loss) * smaller - loss * branch ≤ (gain + loss) * larger - loss * branch by grind) k
  have b := Rat.mul_le_mul_of_nonneg_left
    (show gain * smaller - fee * branch ≤ gain * larger - fee * branch by grind) pr
  unfold cuePolicyBranch
  grind

theorem probe_strict_improvement (gain loss goodProbability fee : Rat) :
    (0 < gain * goodProbability - fee ∧
     (gain + loss) * goodProbability - loss < gain * goodProbability - fee) ↔
    (fee < gain * goodProbability ∧ fee < loss * (1 - goodProbability)) := by grind

/-- A feasible dual certificate bounds expected payoff under every nonnegative
    mass on a finite support, once the moments fix the certificate's mean. -/
theorem finite_payoff_certificate {World : Type} (worlds : List World)
    (mass payoff certificate : World → Rat)
    (valid : ∀ w ∈ worlds, 0 ≤ mass w ∧ certificate w ≤ payoff w) :
    (worlds.map fun w => mass w * certificate w).sum ≤
      (worlds.map fun w => mass w * payoff w).sum := by
  induction worlds with
  | nil => simp
  | cons w rest ih =>
    have localBound := valid w (by simp)
    have head := Rat.mul_le_mul_of_nonneg_left localBound.2 localBound.1
    have tail := ih (fun v hv => valid v (List.mem_cons_of_mem _ hv))
    simp only [List.map_cons, List.sum_cons]
    grind

-- A finite arithmetic witness to the strict selective-probe interval.
theorem asymmetric_cue_example :
    cuePolicyBranch 30 30 6 (7 / 10) (1 / 2) 1 0 = 54 / 5 ∧
    cuePolicyBranch 30 30 6 (7 / 10) (1 / 2) 0 1 = 9 ∧
    (1 / 2 : Rat) * 30 - 6 = 9 := by decide +kernel

end Figgie
