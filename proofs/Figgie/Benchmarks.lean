import Figgie.Decision

namespace Figgie

/-- Joint quote-cell regret for any finite experiment and randomized decision rule. -/
theorem quote_experiment_regret_nonneg (cells : List (Rat × Rat))
    (takeProbability : Rat × Rat → Rat)
    (valid : ∀ cell ∈ cells, 0 ≤ cell.1 ∧ 0 ≤ takeProbability cell ∧ takeProbability cell ≤ 1) :
    0 ≤ (cells.map fun cell =>
      cell.1 * (positivePart cell.2 - takeProbability cell * cell.2)).sum := by
  induction cells with
  | nil => simp
  | cons cell rest ih =>
    obtain ⟨mass, lower, upper⟩ := valid cell (by simp)
    have tail := ih (fun c hc => valid c (List.mem_cons_of_mem _ hc))
    have localMargin : 0 ≤ positivePart cell.2 - takeProbability cell * cell.2 := by
      unfold positivePart
      by_cases nonnegative : 0 ≤ cell.2
      · have bound := Rat.mul_le_mul_of_nonneg_right upper nonnegative
        rw [Rat.one_mul] at bound
        grind
      · have negative : cell.2 ≤ 0 := by grind
        have bound := Rat.mul_le_mul_of_nonneg_left negative lower
        rw [Rat.mul_zero] at bound
        grind
    have head := Rat.mul_nonneg mass localMargin
    simp only [List.map_cons, List.sum_cons]
    exact Rat.add_nonneg head tail

end Figgie
