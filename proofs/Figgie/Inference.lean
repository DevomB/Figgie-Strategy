import Figgie.Rules

namespace Figgie

def factorial : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * factorial n

def choose (n k : Nat) : Nat :=
  if n < k then 0 else factorial n / (factorial k * factorial (n - k))


private def subsetCount : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => subsetCount n k + subsetCount n (k + 1)

private theorem subset_count_over (n k : Nat) (h : n < k) : subsetCount n k = 0 := by
  induction n generalizing k with
  | zero => cases k <;> simp_all [subsetCount]
  | succ n ih =>
    cases k with
    | zero => omega
    | succ k => simp [subsetCount, ih k (by omega), ih (k + 1) (by omega)]

private theorem subset_count_self (n : Nat) : subsetCount n n = 1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp [subsetCount, ih, subset_count_over n (n + 1) (by omega)]

private theorem factorial_pos (n : Nat) : 0 < factorial n := by
  induction n with
  | zero => decide
  | succ n ih =>
    exact Nat.mul_pos (by omega) ih

private theorem factorial_drop_one (n k : Nat) (inside : k < n) :
    factorial (n - k) = (n - k) * factorial (n - (k + 1)) := by
  have index : n - k = (n - (k + 1)) + 1 := by omega
  calc
    factorial (n - k) = factorial ((n - (k + 1)) + 1) := congrArg factorial index
    _ = ((n - (k + 1)) + 1) * factorial (n - (k + 1)) := rfl
    _ = (n - k) * factorial (n - (k + 1)) :=
      congrArg (· * factorial (n - (k + 1))) index.symm

private theorem subset_count_factorial (n k : Nat) (bound : k ≤ n) :
    subsetCount n k * (factorial k * factorial (n - k)) = factorial n := by
  induction n generalizing k with
  | zero =>
    have : k = 0 := by omega
    subst k
    decide
  | succ n ih =>
    cases k with
    | zero => simp [subsetCount, factorial]
    | succ k =>
      by_cases endPoint : k = n
      · subst k
        simp [subset_count_self, factorial]
      · have lt : k < n := by omega
        have remaining : n + 1 - (k + 1) = n - k := by omega
        have step : (k + 1) + (n - k) = n + 1 := by omega
        simp only [subsetCount, remaining, Nat.add_mul]
        calc
          _ = (k + 1) * (subsetCount n k * (factorial k * factorial (n - k))) +
                (n - k) * (subsetCount n (k + 1) * (factorial (k + 1) * factorial (n - (k + 1)))) := by
                  congr 1
                  · rw [show factorial (k + 1) = (k + 1) * factorial k from rfl]
                    ac_rfl
                  · rw [factorial_drop_one n k lt]
                    ac_rfl
          _ = _ := by
                rw [ih k (by omega), ih (k + 1) (by omega), ← Nat.add_mul, step, factorial]

private theorem choose_eq_subset_count (n k : Nat) : choose n k = subsetCount n k := by
  by_cases over : n < k
  · simp [choose, over, subset_count_over n k over]
  · rw [choose, if_neg over, ← subset_count_factorial n k (by omega)]
    exact Nat.mul_div_cancel _ (Nat.mul_pos (factorial_pos _) (factorial_pos _))

theorem choose_zero_column (n : Nat) : choose n 0 = 1 := by
  rw [choose_eq_subset_count]
  cases n <;> rfl

theorem choose_zero_slots (k : Nat) : choose 0 (k + 1) = 0 := by
  rw [choose_eq_subset_count]
  rfl

theorem choose_above_capacity (n k : Nat) (above : n < k) : choose n k = 0 := by
  simp [choose, above]

/-- Pascal's identity for every capacity and positive count. -/
theorem choose_pascal (n k : Nat) :
    choose (n + 1) (k + 1) = choose n k + choose n (k + 1) := by
  simp only [choose_eq_subset_count, subsetCount]



theorem choose_positive (n k : Nat) (fits : k ≤ n) : 0 < choose n k := by
  rw [choose_eq_subset_count]
  have product := subset_count_factorial n k fits
  have hf := factorial_pos n
  by_cases zero : subsetCount n k = 0
  · simp [zero] at product
    omega
  · omega

private theorem choose_neighbor (n k : Nat) (inside : k < n) :
    choose n (k + 1) * (k + 1) = choose n k * (n - k) := by
  have left := subset_count_factorial n (k + 1) (by omega)
  have right := subset_count_factorial n k (by omega)
  rw [show factorial (k + 1) = (k + 1) * factorial k from rfl] at left
  rw [factorial_drop_one n k inside] at right
  rw [choose_eq_subset_count, choose_eq_subset_count]
  apply Nat.eq_of_mul_eq_mul_right (Nat.mul_pos (factorial_pos k) (factorial_pos (n - (k + 1))))
  calc
    _ = subsetCount n (k + 1) * ((k + 1) * factorial k * factorial (n - (k + 1))) := by ac_rfl
    _ = factorial n := left
    _ = subsetCount n k * (factorial k * ((n - k) * factorial (n - (k + 1)))) := right.symm
    _ = _ := by ac_rfl

/-- Paired likelihood order for arbitrary long and short suit counts. -/
theorem opening_swap_kernel (long short first second : Nat) (longer : short ≤ long)
    (observed : first ≤ second) :
    choose long first * choose short second ≤ choose long second * choose short first := by
  induction second with
  | zero =>
    have same : first = 0 := by omega
    rw [same]
    exact Nat.le_refl _
  | succ second ih =>
    by_cases equal : first = second + 1
    · rw [equal]
      exact Nat.le_refl _
    · by_cases outside : short < second + 1
      · simp [choose_above_capacity short (second + 1) outside]
      · have subLe : short - second ≤ long - second := by omega
        apply Nat.le_of_mul_le_mul_right _ (show 0 < second + 1 by omega)
        calc
          _ = choose long first * (choose short (second + 1) * (second + 1)) := by ac_rfl
          _ = (choose long first * choose short second) * (short - second) := by
            rw [choose_neighbor short second (by omega)]
            ac_rfl
          _ ≤ (choose long second * choose short first) * (short - second) :=
            Nat.mul_le_mul_right _ (ih (by omega))
          _ ≤ (choose long second * choose short first) * (long - second) :=
            Nat.mul_le_mul_left _ subLe
          _ = (choose long second * (long - second)) * choose short first := by ac_rfl
          _ = _ := by
            rw [← choose_neighbor long second (by omega)]
            ac_rfl

private def chooseConvolution (left right total : Nat) : Nat :=
  ((List.range (total + 1)).map fun k => choose left k * choose right (total - k)).sum

private theorem sum_map_add (items : List Nat) (f g : Nat → Nat) :
    (items.map fun k => f k + g k).sum = (items.map f).sum + (items.map g).sum := by
  induction items with
  | nil => rfl
  | cons k rest ih =>
    simp only [List.map_cons, List.sum_cons, ih]
    ac_rfl

private theorem choose_convolution_zero (left total : Nat) :
    chooseConvolution left 0 total = choose left total := by
  cases total with
  | zero => simp [chooseConvolution, choose_zero_column]
  | succ total =>
    unfold chooseConvolution
    rw [List.range_succ, List.map_append, List.sum_append_nat]
    have zeroPrefix :
        ((List.range (total + 1)).map
          fun k => choose left k * choose 0 (total + 1 - k)) =
        (List.range (total + 1)).map (fun _ => 0) := by
      apply List.map_congr_left
      intro k hk
      have pos : 0 < total + 1 - k := by
        have := List.mem_range.mp hk
        omega
      rw [choose_above_capacity _ _ pos, Nat.mul_zero]
    rw [zeroPrefix]
    simp [choose_zero_column, List.map_const', List.sum_replicate_nat]

private theorem choose_convolution_step (left right total : Nat) :
    chooseConvolution left (right + 1) (total + 1) =
      chooseConvolution left right total + chooseConvolution left right (total + 1) := by
  unfold chooseConvolution
  rw [List.range_succ (n := total + 1)]
  simp only [List.map_append, List.sum_append_nat, List.map_cons, List.map_nil, List.sum_cons,
    List.sum_nil, Nat.sub_self, choose_zero_column, Nat.mul_one, Nat.add_zero]
  have prefixTerms :
      ((List.range (total + 1)).map fun k =>
        choose left k * choose (right + 1) (total + 1 - k)) =
      ((List.range (total + 1)).map fun k =>
        choose left k * choose right (total - k) + choose left k * choose right (total + 1 - k)) := by
    apply List.map_congr_left
    intro k hk
    have le : k ≤ total := by
      have := List.mem_range.mp hk
      omega
    have shift : total + 1 - k = (total - k) + 1 := by omega
    rw [shift, choose_pascal, Nat.mul_add]
  rw [prefixTerms, sum_map_add]
  ac_rfl

/-- Vandermonde's identity for two arbitrary named slot blocks. -/
theorem choose_vandermonde (left right total : Nat) :
    ((List.range (total + 1)).map fun k => choose left k * choose right (total - k)).sum =
      choose (left + right) total := by
  change chooseConvolution left right total = _
  induction right generalizing total with
  | zero =>
    simpa using choose_convolution_zero left total
  | succ right ih =>
    cases total with
    | zero => simp [chooseConvolution, choose_zero_column]
    | succ total =>
      rw [choose_convolution_step, ih total, ih (total + 1)]
      exact (choose_pascal (left + right) total).symm

def handWeightOn {Class : Type} (classes : List Class) (size counts : Class → Nat) : Nat :=
  (classes.map fun s => choose (size s) (counts s)).prod

def handWeight (d : Deck) (hand : Suit → Nat) : Nat :=
  handWeightOn suits d.size hand

def hand (s c h d : Nat) : Suit → Nat
  | .spades => s
  | .clubs => c
  | .hearts => h
  | .diamonds => d

-- Minimum initial count compatible with cumulative displacements on one coordinate.
def required : List Int → Int
  | [] => 0
  | displacement :: rest => max (-displacement) (required rest)

theorem feasible_iff_required (initial : Int) (trace : List Int) :
    required trace ≤ initial ↔ 0 ≤ initial ∧ ∀ d ∈ trace, 0 ≤ initial + d := by
  induction trace with
  | nil => simp [required]
  | cons d rest ih =>
    rw [required, Int.max_le, ih]
    constructor
    · rintro ⟨hd, h0, hr⟩
      refine ⟨h0, ?_⟩
      intro x hx
      rcases List.mem_cons.mp hx with rfl | hx
      · omega
      · exact hr x hx
    · rintro ⟨h0, hs⟩
      have hd := hs d (by simp)
      exact ⟨by omega, h0, fun x hx => hs x (List.mem_cons_of_mem d hx)⟩
-- Prior-weighted expectation on any finite family of worlds.
def weightedPriorExpectation {World : Type} (worlds : List World)
    (weight value : World → Rat) : Rat :=
  (worlds.map (fun w => weight w * value w)).sum / (worlds.map weight).sum

def deckExpectation (h : Suit → Nat) (value : Deck → Rat) : Rat :=
  weightedPriorExpectation decks (fun d => handWeight d h) value


/-- Uniform official deck prior, obtained from the same finite weighting rule. -/
def openingGoal (h : Suit → Nat) (s : Suit) : Rat :=
  deckExpectation h (fun d => if d.goal = s then 1 else 0)

end Figgie
