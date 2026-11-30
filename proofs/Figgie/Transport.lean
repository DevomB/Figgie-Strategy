import Figgie.Settlement

namespace Figgie

structure TransportMove where
  mass : Rat
  drop : Rat
  distance : Rat

/-- A uniform bound on the slope of each move controls the total drop. -/
theorem transport_gain_certificate (moves : List TransportMove) (slope : Rat)
    (bounded : ∀ m ∈ moves, 0 ≤ m.mass ∧ m.drop ≤ slope * m.distance) :
    (moves.map fun m => m.mass * m.drop).sum ≤
      slope * (moves.map fun m => m.mass * m.distance).sum := by
  induction moves with
  | nil => simp
  | cons move rest ih =>
    obtain ⟨nonnegative, dropBound⟩ := bounded move (by simp)
    have first := Rat.mul_le_mul_of_nonneg_left dropBound nonnegative
    have tail := ih (fun m mem => bounded m (List.mem_cons_of_mem _ mem))
    simp only [List.map_cons, List.sum_cons]
    grind

theorem single_move_sharpness (budget distance slope drop : Rat)
    (positive : 0 < distance) (atSlope : drop = slope * distance) :
    (budget / distance) * drop = slope * budget := by
  have invert : distance ≠ 0 := by grind
  grind

theorem named_seller_transport_cliff :
    payout 8 3 [2, 2, 1] - payout 8 2 [3, 2, 1] = 130 ∧
    payout 8 3 [1, 3, 1] - payout 8 2 [2, 3, 1] = 70 := by
  decide +kernel

end Figgie
