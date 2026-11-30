import Std

namespace Figgie

def BoundedAllocation : List (Nat × Nat) → Nat → Prop
  | [], total => total = 0
  | (low, high) :: rest, total =>
    ∃ first tail, low ≤ first ∧ first ≤ high ∧
      BoundedAllocation rest tail ∧ first + tail = total

private theorem sum_bounds_ordered (bounds : List (Nat × Nat))
    (valid : ∀ bound ∈ bounds, bound.1 ≤ bound.2) :
    (bounds.map Prod.fst).sum ≤ (bounds.map Prod.snd).sum := by
  induction bounds with
  | nil => simp
  | cons bound rest ih =>
    have first := valid bound (by simp)
    have tail := ih (fun b mem => valid b (List.mem_cons_of_mem _ mem))
    simp only [List.map_cons, List.sum_cons]
    omega

/-- Every integer total between the sum of lower bounds and the sum of upper
bounds has a feasible allocation. This includes fixed quantities with equal bounds. -/
theorem bounded_allocation_iff (bounds : List (Nat × Nat)) (total : Nat)
    (valid : ∀ bound ∈ bounds, bound.1 ≤ bound.2) :
    BoundedAllocation bounds total ↔
      (bounds.map Prod.fst).sum ≤ total ∧ total ≤ (bounds.map Prod.snd).sum := by
  induction bounds generalizing total with
  | nil =>
    simp [BoundedAllocation]
  | cons bound rest ih =>
    obtain ⟨low, high⟩ := bound
    have firstValid : low ≤ high := valid (low, high) (by simp)
    have restValid : ∀ bound ∈ rest, bound.1 ≤ bound.2 :=
      fun bound mem => valid bound (List.mem_cons_of_mem _ mem)
    simp only [BoundedAllocation, List.map_cons, List.sum_cons]
    constructor
    · rintro ⟨first, tail, firstLow, firstHigh, allocated, rfl⟩
      obtain ⟨tailLow, tailHigh⟩ := (ih tail restValid).mp allocated
      omega
    · intro ⟨totalLow, totalHigh⟩
      let first := max low (total - (rest.map Prod.snd).sum)
      have firstLow : low ≤ first := Nat.le_max_left _ _
      have firstHigh : first ≤ high := Nat.max_le.mpr ⟨firstValid, by omega⟩
      have tailBounds :
          (rest.map Prod.fst).sum ≤ total - first ∧
          total - first ≤ (rest.map Prod.snd).sum := by
        have sumsOrdered := sum_bounds_ordered rest restValid
        dsimp [first]
        omega
      have firstFits : first ≤ total := Nat.max_le.mpr ⟨by omega, Nat.sub_le _ _⟩
      exact ⟨first, total - first, firstLow, firstHigh,
        (ih _ restValid).mpr tailBounds, by omega⟩

/-- Rival j can stay below the target exactly when the mandatory sale fits. -/
theorem mandatory_sale_iff (holding focal purchased strict sold : Nat)
    (available : sold ≤ holding) :
    holding - sold + strict ≤ focal + purchased ↔
      holding + strict - (focal + purchased) ≤ sold := by omega

def positiveDeficitSum (deficits : List Int) : Int :=
  (deficits.map (max 0)).sum

private theorem prefix_sum_le_deficit_sum (deficits : List Int) (count : Nat) :
    (deficits.take count).sum ≤ positiveDeficitSum deficits := by
  induction deficits generalizing count with
  | nil => simp [positiveDeficitSum]
  | cons x rest ih =>
    have nonnegative := ih 0
    simp only [List.take_zero, List.sum_nil] at nonnegative
    have bound : x ≤ max 0 x := Int.le_max_right _ _
    have cap : 0 ≤ max 0 x := Int.le_max_left _ _
    cases count with
    | zero =>
      simp only [List.take_zero, List.sum_nil, positiveDeficitSum, List.map_cons, List.sum_cons]
      unfold positiveDeficitSum at nonnegative
      omega
    | succ count =>
      have remaining := ih count
      simp only [List.take_succ_cons, List.sum_cons, positiveDeficitSum, List.map_cons] at *
      omega

private theorem nonpositive_deficits_have_zero_sum (deficits : List Int)
    (nonpositive : ∀ x ∈ deficits, x ≤ 0) : positiveDeficitSum deficits = 0 := by
  induction deficits with
  | nil => rfl
  | cons x rest ih =>
    have first := nonpositive x (by simp)
    have tail := ih (fun y mem => nonpositive y (List.mem_cons_of_mem _ mem))
    have clipped : max 0 x = 0 := Int.max_eq_left first
    simp [positiveDeficitSum, clipped, show (rest.map (max 0)).sum = 0 from tail]

private theorem sorted_prefix_attains_deficit_sum (deficits : List Int)
    (sorted : deficits.Pairwise (· ≥ ·)) :
    ∃ count ≤ deficits.length, (deficits.take count).sum = positiveDeficitSum deficits := by
  induction deficits with
  | nil => exact ⟨0, by simp, rfl⟩
  | cons x rest ih =>
    obtain ⟨head, tail⟩ := List.pairwise_cons.mp sorted
    by_cases positive : 0 < x
    · obtain ⟨count, fits, eq⟩ := ih tail
      have clipped : max 0 x = x := Int.max_eq_right (by omega)
      refine ⟨count + 1, by simpa using Nat.succ_le_succ fits, ?_⟩
      simp [positiveDeficitSum, clipped, show (rest.take count).sum = _ from eq]
    · have allNonpositive : ∀ y ∈ x :: rest, y ≤ 0 := by
        intro y mem
        rcases List.mem_cons.mp mem with rfl | above
        · omega
        · have order := head y above
          omega
      exact ⟨0, by omega, by simpa using (nonpositive_deficits_have_zero_sum _ allNonpositive).symm⟩

/-- A sorted prefix witness detects exactly when aggregate mandatory sales
exceed a proposed transaction count. -/
theorem deficit_feasible_iff_prefixes (deficits : List Int) (budget : Int)
    (sorted : deficits.Pairwise (· ≥ ·)) :
    positiveDeficitSum deficits ≤ budget ↔
      ∀ count ≤ deficits.length, (deficits.take count).sum ≤ budget := by
  constructor
  · intro fits count _
    exact Int.le_trans (prefix_sum_le_deficit_sum deficits count) fits
  · intro fits
    obtain ⟨count, bound, eq⟩ := sorted_prefix_attains_deficit_sum deficits sorted
    rw [← eq]
    exact fits count bound

end Figgie
