import Figgie.Rules

namespace Figgie

def factorial : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * factorial n

def choose (n k : Nat) : Nat :=
  if n < k then 0 else factorial n / (factorial k * factorial (n - k))

def handWeight (d : Deck) (hand : Suit → Nat) : Nat :=
  (suits.map (fun s => choose (d.size s) (hand s))).prod

def hand (s c h d : Nat) : Suit → Nat
  | .spades => s
  | .clubs => c
  | .hearts => h
  | .diamonds => d

def openingGoal (h : Suit → Nat) (s : Suit) : Rat :=
  (((decks.filter (fun d => d.goal == s)).map (fun d => handWeight d h)).sum : Rat) /
    ((decks.map (fun d => handWeight d h)).sum : Rat)

-- Pairwise comparison for a long suit swapped with its same-color mate.
theorem opening_swap_kernel :
    ∀ a b : Fin 11, a ≤ b →
      choose 12 a * choose 8 b ≤ choose 12 b * choose 8 a ∧
      choose 12 a * choose 10 b ≤ choose 12 b * choose 10 a := by decide +kernel

theorem opening_goal_examples :
    suits.map (openingGoal (hand 4 2 3 1)) =
      [11088 / 55397, 42075 / 110794, 8064 / 55397, 30415 / 110794] ∧
    suits.map (openingGoal (hand 3 1 3 1)) =
      [468 / 2641, 1705 / 5282, 468 / 2641, 1705 / 5282] := by decide +kernel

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
-- Exact finite sums for the two worked opening hands.
def splits (capacity : Nat) : Nat → Nat → List (List Nat)
  | 0, total => if total = 0 then [[]] else []
  | seats + 1, total =>
    (List.range (min capacity total + 1)).flatMap fun first =>
      (splits capacity seats (total - first)).map (first :: ·)

def goalExpectation (seats capacity total : Nat) (pay : List Nat → Rat) : Rat :=
  let weighted := (splits capacity seats total).map fun counts =>
    (((counts.map (choose capacity)).prod : Nat) : Rat) * pay counts
  weighted.sum / (choose (seats * capacity) total : Rat)

def deckExpectation (h : Suit → Nat) (value : Deck → Rat) : Rat :=
  (decks.map (fun d => (handWeight d h : Rat) * value d)).sum /
    ((decks.map (fun d => handWeight d h)).sum : Nat)

end Figgie
