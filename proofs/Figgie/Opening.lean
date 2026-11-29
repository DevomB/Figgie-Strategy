import Figgie.Inference
import Figgie.Settlement

namespace Figgie

def openingGross (h : Suit → Nat) (rivals capacity : Nat) : Rat :=
  deckExpectation h fun d =>
    let g := d.goal
    goalExpectation rivals capacity (d.size g - h g) (payout (d.size g) (h g))

def offerFeasible (h : Suit → Nat) (rivals capacity : Nat) (s : Suit) : Rat :=
  deckExpectation h fun d =>
    let other := d.size s - h s
    1 - (choose ((rivals - 1) * capacity) other : Rat) /
      (choose (rivals * capacity) other : Rat)

def goalBuyJoint (own rivals capacity total : Nat) : Rat :=
  goalExpectation rivals capacity (total - own) fun
    | (seller + 1) :: others =>
      payout total (own + 1) (seller :: others) -
        payout total own ((seller + 1) :: others)
    | _ => 0

def openingBuy (h : Suit → Nat) (rivals capacity : Nat) (s : Suit) : Rat :=
  let payoff := deckExpectation h fun d =>
    if d.goal = s then goalBuyJoint (h s) rivals capacity (d.size s) else 0
  payoff / offerFeasible h rivals capacity s

def openingSell (h : Suit → Nat) (rivals capacity : Nat) (s : Suit) : Rat :=
  deckExpectation h fun d =>
    if d.goal = s ∧ 0 < h s then
      goalExpectation rivals capacity (d.size s - h s) fun
        | buyer :: others =>
          payout (d.size s) (h s) (buyer :: others) -
            payout (d.size s) (h s - 1) ((buyer + 1) :: others)
        | [] => 0
    else 0

set_option maxHeartbeats 0 in
set_option maxRecDepth 4096 in
theorem opening_valuation_examples :
    openingGross (hand 4 2 3 1) 3 10 = 1009271305 / 20884669 ∧
    openingGross (hand 3 1 3 1) 4 8 = 1210645510 / 30865367 ∧
    suits.map (openingBuy (hand 4 2 3 1) 3 10) =
      [4445096840 / 1227599831, 123451378875 / 6982116643,
        59170513920 / 6881056403, 4507534535 / 1411291277] ∧
    suits.map (openingSell (hand 4 2 3 1) 3 10) =
      [22167420 / 1606513, 91339875 / 20884669, 156926280 / 20884669, 152075 / 55397] ∧
    suits.map (openingBuy (hand 3 1 3 1) 4 8) =
      [1530541200 / 195453941, 22002297625 / 4350033337,
        1530541200 / 195453941, 22002297625 / 4350033337] ∧
    suits.map (openingSell (hand 3 1 3 1) 4 8) =
      [19469400 / 1624493, 8525 / 2641, 19469400 / 1624493, 8525 / 2641] := by
  decide +kernel
-- Distributions of opening positions and values.

structure OpeningCensus where
  hands : Nat := 0
  mass : Nat := 0
  disjoint : Nat := 0
  inversion : Nat := 0
  premium : Nat := 0
  deriving BEq, Repr

def openingFace (h : Suit → Nat) (rivals capacity : Nat) (s : Suit) : Rat :=
  let joint := deckExpectation h fun d =>
    if d.goal = s then
      let other := d.size s - h s
      1 - (choose ((rivals - 1) * capacity) other : Rat) /
        (choose (rivals * capacity) other : Rat)
    else 0
  10 * joint / offerFeasible h rivals capacity s

def openingCensus (rivals capacity : Nat) : OpeningCensus :=
  let eight := (List.range 9).toArray.map fun own => goalBuyJoint own rivals capacity 8
  let ten := (List.range 11).toArray.map fun own => goalBuyJoint own rivals capacity 10
  (splits 12 4 capacity).foldl (init := {}) fun census counts =>
    match counts with
    | [s, c, h, d] =>
      let cards := hand s c h d
      let weight := (decks.map (fun deck => handWeight deck cards)).sum
      if weight = 0 then census else
        let goals := suits.map (openingGoal cards)
        let values := suits.filterMap fun suit =>
          let feasible := offerFeasible cards rivals capacity suit
          if feasible = 0 then none else
            let joint := deckExpectation cards fun d =>
              if d.goal != suit then 0
              else (if d.size suit = 8 then eight else ten)[cards suit]?.getD 0
            some (openingGoal cards suit, joint / feasible, openingFace cards rivals capacity suit)
        let bestGoal := goals.foldl (fun best goal => if best < goal then goal else best) 0
        let bestBuy := values.foldl (fun best (_, buy, _) => if best < buy then buy else best) 0
        let disjoint := !(values.any fun (goal, buy, _) => goal == bestGoal && buy == bestBuy)
        let inversion := values.any fun (p, v, _) =>
          values.any fun (q, w, _) => decide (q < p ∧ v < w)
        let premium := values.all fun (_, buy, face) =>
          buy != bestBuy || decide (2 * face < buy)
        ⟨census.hands + 1, census.mass + weight,
          census.disjoint + (if disjoint then weight else 0),
          census.inversion + (if inversion then weight else 0),
          census.premium + (if premium then weight else 0)⟩
    | _ => census

-- Exhaustive rational evaluations via Lean's evaluator.
#guard openingCensus 1 20 == ⟨1291, 1654158345840, 224459833380, 731379726176, 1516298457776⟩
#guard openingCensus 3 10 == ⟨286, 10171926336, 2015208576, 6448058112, 9341925840⟩
#guard openingCensus 4 8 == ⟨165, 922856220, 331518804, 775543836, 855611052⟩
#guard openingCensus 7 5 == ⟨56, 7896096, 5355328, 7492848, 7879872⟩

def openingPivotalMass (seats capacity goalSize : Nat) : Nat :=
  ((splits capacity seats goalSize).map fun counts =>
    match counts with
    | own :: (seller + 1) :: outsiders =>
      let wasContested := own ≤ seller + 1 || outsiders.any (own ≤ ·)
      let reachesTie := seller ≤ own + 1 && outsiders.all (· ≤ own + 1)
      if wasContested && reachesTie then (counts.map (choose capacity)).prod else 0
    | _ => 0).sum

#guard (openingPivotalMass 2 20 8, openingPivotalMass 2 20 10) == (41148585, 428166216)
#guard (openingPivotalMass 4 10 8, openingPivotalMass 4 10 10) == (32196465, 377890254)
#guard (openingPivotalMass 5 8 8, openingPivotalMass 5 8 10) == (32222596, 353383688)
#guard (openingPivotalMass 8 5 8, openingPivotalMass 8 5 10) == (28283410, 333354276)

end Figgie
