import Std

namespace Figgie

/-!
# Finite sums over lists

`Std` in this toolchain has no `Finset`, so every finite average in the project is a
`List` sum. This module collects the distributivity, monotonicity and dot-product
lemmas that the parameterized settlement, convex-order and information-geometry
modules share. Each is stated for an arbitrary finite index list, so no seat count,
capacity or price grid is fixed.
-/

theorem sum_map_add {α : Type} (l : List α) (f g : α → Rat) :
    (l.map (fun x => f x + g x)).sum = (l.map f).sum + (l.map g).sum := by
  induction l with
  | nil => simp only [List.map_nil, List.sum_nil]; grind
  | cons x xs ih => simp only [List.map_cons, List.sum_cons, ih]; grind

theorem sum_map_sub {α : Type} (l : List α) (f g : α → Rat) :
    (l.map (fun x => f x - g x)).sum = (l.map f).sum - (l.map g).sum := by
  induction l with
  | nil => simp only [List.map_nil, List.sum_nil]; grind
  | cons x xs ih => simp only [List.map_cons, List.sum_cons, ih]; grind

theorem sum_map_mul_left {α : Type} (l : List α) (c : Rat) (f : α → Rat) :
    (l.map (fun x => c * f x)).sum = c * (l.map f).sum := by
  induction l with
  | nil => simp only [List.map_nil, List.sum_nil]; grind
  | cons x xs ih => simp only [List.map_cons, List.sum_cons, ih]; grind

theorem sum_map_mul_right {α : Type} (l : List α) (c : Rat) (f : α → Rat) :
    (l.map (fun x => f x * c)).sum = (l.map f).sum * c := by
  induction l with
  | nil => simp only [List.map_nil, List.sum_nil]; grind
  | cons x xs ih => simp only [List.map_cons, List.sum_cons, ih]; grind

theorem sum_map_const {α : Type} (l : List α) (c : Rat) :
    (l.map fun _ => c).sum = (l.length : Rat) * c := by
  induction l with
  | nil => simp only [List.map_nil, List.sum_nil, List.length_nil]; grind
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons, ih, Rat.natCast_add]
    grind

theorem sum_map_le {α : Type} (l : List α) (f g : α → Rat) (h : ∀ x ∈ l, f x ≤ g x) :
    (l.map f).sum ≤ (l.map g).sum := by
  induction l with
  | nil => simp only [List.map_nil, List.sum_nil]; grind
  | cons x xs ih =>
    have head := h x (List.mem_cons_self ..)
    have tail := ih (fun y hy => h y (List.mem_cons_of_mem x hy))
    simp only [List.map_cons, List.sum_cons]
    grind

theorem sum_map_nonneg {α : Type} (l : List α) (f : α → Rat) (h : ∀ x ∈ l, 0 ≤ f x) :
    0 ≤ (l.map f).sum := by
  induction l with
  | nil => simp only [List.map_nil, List.sum_nil]; grind
  | cons x xs ih =>
    have head := h x (List.mem_cons_self ..)
    have tail := ih (fun y hy => h y (List.mem_cons_of_mem x hy))
    simp only [List.map_cons, List.sum_cons]
    grind

theorem sum_map_nonpos {α : Type} (l : List α) (f : α → Rat) (h : ∀ x ∈ l, f x ≤ 0) :
    (l.map f).sum ≤ 0 := by
  induction l with
  | nil => simp only [List.map_nil, List.sum_nil]; grind
  | cons x xs ih =>
    have head := h x (List.mem_cons_self ..)
    have tail := ih (fun y hy => h y (List.mem_cons_of_mem x hy))
    simp only [List.map_cons, List.sum_cons]
    grind

/-- Weighted sum of a list of values, with one weight per value. -/
def dot (weights values : List Rat) : Rat := (List.zipWith (· * ·) weights values).sum

theorem dot_add_right (weights first second : List Rat)
    (aligned : weights.length = first.length) (aligned₂ : weights.length = second.length) :
    dot weights (List.zipWith (· + ·) first second) = dot weights first + dot weights second := by
  simp only [dot]
  induction weights generalizing first second with
  | nil =>
    obtain rfl : first = [] := List.eq_nil_of_length_eq_zero aligned.symm
    obtain rfl : second = [] := List.eq_nil_of_length_eq_zero aligned₂.symm
    simp only [List.zipWith_nil_left, List.sum_nil]
    grind
  | cons w ws ih =>
    cases first with
    | nil => simp at aligned
    | cons x xs =>
      cases second with
      | nil => simp at aligned₂
      | cons y ys =>
        simp only [List.zipWith_cons_cons, List.sum_cons,
          ih xs ys (by simpa using aligned) (by simpa using aligned₂)]
        grind

theorem map_add_pointwise (values : List Rat) (f g : Rat → Rat) :
    values.map (fun x => f x + g x) =
      List.zipWith (· + ·) (values.map f) (values.map g) := by
  induction values with
  | nil => rfl
  | cons x xs ih => simp only [List.map_cons, List.zipWith_cons_cons, ih]

theorem map_sub_pointwise (values : List Rat) (f g : Rat → Rat) :
    values.map (fun x => f x - g x) =
      List.zipWith (· - ·) (values.map f) (values.map g) := by
  induction values with
  | nil => rfl
  | cons x xs ih => simp only [List.map_cons, List.zipWith_cons_cons, ih]

theorem dot_map_add (weights values : List Rat) (f g : Rat → Rat)
    (aligned : weights.length = values.length) :
    dot weights (values.map (fun x => f x + g x)) =
      dot weights (values.map f) + dot weights (values.map g) := by
  rw [map_add_pointwise]
  exact dot_add_right weights _ _ (by simpa using aligned) (by simpa using aligned)
theorem dot_map_mul_left (weights values : List Rat) (c : Rat) (f : Rat → Rat) :
    dot weights (values.map (fun x => c * f x)) = c * dot weights (values.map f) := by
  simp only [dot]
  induction weights generalizing values with
  | nil => simp only [List.zipWith_nil_left, List.sum_nil]; grind
  | cons w ws ih =>
    cases values with
    | nil => simp only [List.map_nil, List.zipWith_nil_right, List.sum_nil]; grind
    | cons x xs =>
      simp only [List.map_cons, List.zipWith_cons_cons, List.sum_cons, ih xs]
      grind

theorem dot_map_sub (weights values : List Rat) (f g : Rat → Rat) :
    dot weights (values.map (fun x => f x - g x)) =
      dot weights (values.map f) - dot weights (values.map g) := by
  rw [map_sub_pointwise]
  simp only [dot]
  induction weights generalizing values with
  | nil => simp only [List.zipWith_nil_left, List.sum_nil]; grind
  | cons w ws ih =>
    cases values with
    | nil => simp only [List.map_nil, List.zipWith_nil_right, List.sum_nil]; grind
    | cons x xs =>
      simp only [List.map_cons, List.zipWith_cons_cons, List.sum_cons, ih xs]
      grind

/-- Scaling the values scales the weighted sum. -/
theorem dot_map_scale (weights xs : List Rat) (c : Rat) :
    dot weights (xs.map fun x => c * x) = c * dot weights xs := by
  simp only [dot]
  induction weights generalizing xs with
  | nil => simp only [List.zipWith_nil_left, List.sum_nil]; grind
  | cons w ws ih =>
    cases xs with
    | nil => simp only [List.map_nil, List.zipWith_nil_right, List.sum_nil]; grind
    | cons x xs =>
      simp only [List.map_cons, List.zipWith_cons_cons, List.sum_cons, ih xs]
      grind

theorem dot_comm (first second : List Rat) (aligned : first.length = second.length) :
    dot first second = dot second first := by
  simp only [dot]
  induction first generalizing second with
  | nil =>
    obtain rfl : second = [] := List.eq_nil_of_length_eq_zero aligned.symm
    simp only [List.zipWith_nil_left, List.sum_nil]
  | cons x xs ih =>
    cases second with
    | nil => simp at aligned
    | cons y ys =>
      simp only [List.zipWith_cons_cons, List.sum_cons,
        ih ys (by simpa using aligned)]
      grind

end Figgie
