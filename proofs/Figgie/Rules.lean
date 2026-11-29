import Std

namespace Figgie

def initialBankroll : Nat := 350

inductive StandardSeats where
  | four | five

def StandardSeats.number : StandardSeats → Nat
  | .four => 4
  | .five => 5

def StandardSeats.handSize : StandardSeats → Nat
  | .four => 10
  | .five => 8

def StandardSeats.ante : StandardSeats → Nat
  | .four => 50
  | .five => 40

theorem standard_deal_and_ante (seats : StandardSeats) :
    seats.number * seats.handSize = 40 ∧ seats.number * seats.ante = 200 := by
  cases seats <;> decide

inductive Suit where
  | spades | clubs | hearts | diamonds
  deriving DecidableEq, Repr

def suits : List Suit := [.spades, .clubs, .hearts, .diamonds]

def Suit.mate : Suit → Suit
  | .spades => .clubs
  | .clubs => .spades
  | .hearts => .diamonds
  | .diamonds => .hearts

theorem mate_involution (s : Suit) : s.mate.mate = s := by cases s <;> rfl

structure Deck where
  long : Suit
  short : Suit
  deriving DecidableEq, Repr

def decks : List Deck :=
  suits.flatMap fun long =>
    (suits.filter (· != long)).map fun short => ⟨long, short⟩

def Deck.size (d : Deck) (s : Suit) : Nat :=
  if s = d.long then 12 else if s = d.short then 8 else 10

def Deck.goal (d : Deck) : Suit := d.long.mate

def bonus (goalSize : Nat) : Rat := 200 - 10 * (goalSize : Rat)

theorem deck_prior :
    decks.Nodup ∧ decks.length = 12 ∧
    (decks.map (fun d => d.size d.goal)).count 8 = 4 ∧
    (decks.map (fun d => d.size d.goal)).count 10 = 8 ∧
    suits.all (fun s => (decks.map Deck.goal).count s == 3) = true := by decide +kernel

theorem blind_card_prior :
    (((decks.map (fun d => d.size d.goal)).sum : Nat) : Rat) / (12 * 40) = 7 / 30 := by decide +kernel

end Figgie
