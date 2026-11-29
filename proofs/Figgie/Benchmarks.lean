import Figgie.Inference
import Figgie.Settlement

namespace Figgie

-- Payouts are integral in sixtieths of a chip for the four- and five-seat trials.
private def ticks (payout : Rat) : Nat := (60 * payout).floor.toNat

private def commonDenominator (slots : Nat) : Nat :=
  (List.range 13).foldl (fun common r => common.lcm (choose slots r)) 1

private def namedSeatMass (rivals capacity gate remaining : Nat) : Nat :=
  ((List.range (min remaining capacity + 1)).map fun held =>
    if gate ≤ held then choose capacity held * choose ((rivals - 1) * capacity) (remaining - held)
    else 0).sum

-- Weighted gross buy value and gross sale cost, restricted to the counterparty's gate.
private def goalTradeMass (rivals capacity gate total own : Nat) : Nat × Nat :=
  (splits capacity rivals (total - own)).foldl (init := (0, 0)) fun result counts =>
    match counts with
    | other :: outsiders =>
      if gate ≤ other then
        let mass := (counts.map (choose capacity)).prod
        let before := payout total own counts
        let buy := payout total (own + 1) ((other - 1) :: outsiders) - before
        let sell := if own = 0 then 0 else before - payout total (own - 1) ((other + 1) :: outsiders)
        (result.1 + mass * ticks buy, result.2 + mass * ticks sell)
      else result
    | [] => result

private structure QuoteMoments where
  mass : Nat := 0
  goalMass : Nat := 0
  buy : Nat := 0
  sell : Nat := 0

private structure GateModel where
  mass : Array Nat
  eight : Array (Nat × Nat)
  ten : Array (Nat × Nat)

private def gateModel (rivals capacity gate common : Nat) : GateModel :=
  let slots := rivals * capacity
  let mass := (List.range 13).toArray.map fun r =>
    (common / choose slots r) * namedSeatMass rivals capacity gate r
  let expand (total : Nat) := (List.range (total + 1)).toArray.map fun own =>
    let (buy, sell) := goalTradeMass rivals capacity gate total own
    let scale := common / choose slots (total - own)
    (scale * buy, scale * sell)
  ⟨mass, expand 8, expand 10⟩

private def quoteMoments (weights : List (Deck × Nat)) (cards : Suit → Nat)
    (suit : Suit) (model : GateModel) : QuoteMoments :=
  weights.foldl (init := {}) fun result (deck, weight) =>
    let total := deck.size suit
    let mass := weight * (model.mass[total - cards suit]?.getD 0)
    if deck.goal = suit then
      let values := (if total = 8 then model.eight else model.ten)[cards suit]?.getD (0, 0)
      ⟨result.mass + mass, result.goalMass + mass,
        result.buy + weight * values.1, result.sell + weight * values.2⟩
    else { result with mass := result.mass + mass }

private structure QuoteCell where
  calibrated : QuoteMoments
  possessionOnly : QuoteMoments
  mostLikely : Bool
  canSell : Bool

private def quoteCells (rivals capacity gate common : Nat) : List QuoteCell :=
  let actual := gateModel rivals capacity gate common
  let baseline := if gate = 1 then actual else gateModel rivals capacity 1 common
  (splits capacity 4 capacity).flatMap fun counts =>
    match counts with
    | [s, c, h, d] =>
      let cards := hand s c h d
      let weights := (decks.map fun deck => (deck, handWeight deck cards)).filter (fun x => x.2 != 0)
      let raw := suits.map fun suit =>
        (suit, ((weights.filter fun (deck, _) => deck.goal == suit).map Prod.snd).sum)
      let best := (raw.map Prod.snd).foldl max 0
      raw.map fun (suit, weight) =>
        let trial := quoteMoments weights cards suit actual
        let blind := if gate = 1 then trial else quoteMoments weights cards suit baseline
        ⟨trial, blind, weight == best, cards suit > 0⟩
    | _ => []

private structure PolicyTotals where
  optimal : Int := 0
  faceOnly : Int := 0
  goalFirst : Int := 0
  ignoreGate : Int := 0
  executions : Nat := 0
  nonGoal : Nat := 0

private def tally (totals : PolicyTotals) (quote : QuoteMoments) (gain face blind : Int)
    (goalFirst : Bool) : PolicyTotals :=
  let trade := gain > 0
  ⟨totals.optimal + (if trade then gain else 0),
   totals.faceOnly + (if face > 0 then gain else 0),
   totals.goalFirst + (if trade ∧ goalFirst then gain else 0),
   totals.ignoreGate + (if blind > 0 then gain else 0),
   totals.executions + (if trade then quote.mass else 0),
   totals.nonGoal + (if trade then quote.mass - quote.goalMass else 0)⟩

private def askTotals (cells : List QuoteCell) (price : Nat) : PolicyTotals :=
  cells.foldl (init := {}) fun totals cell =>
    let tickPrice := 60 * price
    let a := cell.calibrated
    let b := cell.possessionOnly
    let payment := tickPrice * a.mass
    tally totals a (Int.ofNat a.buy - payment) (Int.ofNat (600 * a.goalMass) - payment)
      (Int.ofNat b.buy - tickPrice * b.mass) cell.mostLikely

private def bidTotals (cells : List QuoteCell) (price : Nat) : PolicyTotals :=
  cells.foldl (init := {}) fun totals cell =>
    if cell.canSell then
      let tickPrice := 60 * price
      let a := cell.calibrated
      let b := cell.possessionOnly
      let payment := Int.ofNat (tickPrice * a.mass)
      tally totals a (payment - a.sell) (payment - 600 * a.goalMass)
        (Int.ofNat (tickPrice * b.mass) - b.sell) false
    else totals

structure QuoteTrialResult where
  optimal : Rat
  faceOnly : Rat
  goalFirst : Rat
  ignoreGate : Rat
  executionProbability : Rat
  nonGoalExecutionProbability : Rat
  deriving BEq, Repr

private def normalizeTrial (totals : PolicyTotals) (mass : Nat) : QuoteTrialResult :=
  let payoutDenominator : Rat := 60 * (mass : Rat)
  ⟨(totals.optimal : Rat) / payoutDenominator, (totals.faceOnly : Rat) / payoutDenominator,
    (totals.goalFirst : Rat) / payoutDenominator, (totals.ignoreGate : Rat) / payoutDenominator,
    (totals.executions : Rat) / (mass : Rat), (totals.nonGoal : Rat) / (mass : Rat)⟩

inductive InventoryGate where
  | one | two

def InventoryGate.minimum : InventoryGate → Nat
  | .one => 1
  | .two => 2

-- Each row is a fixed price in a randomly selected suit. No quote is a zero-gain trial.
def openingQuoteTrials (table : StandardSeats) (gate : InventoryGate) (prices : List Nat) :
    List (QuoteTrialResult × QuoteTrialResult) :=
  let rivals := table.number - 1
  let capacity := table.handSize
  let common := commonDenominator (rivals * capacity)
  let cells := quoteCells rivals capacity gate.minimum common
  let mass := 48 * choose 40 capacity * common
  prices.map fun price =>
    if price ≤ initialBankroll - table.ante then
      (normalizeTrial (askTotals cells price) mass, normalizeTrial (bidTotals cells price) mass)
    else
      (normalizeTrial {} mass, normalizeTrial {} mass)

private def roundedChips (x : Rat) : Int := (1000 * x + 1 / 2).floor

private def trialSummary (table : StandardSeats) (gate : InventoryGate) : List (List Int) :=
  (openingQuoteTrials table gate [3, 5, 8, 12, 20]).map fun (ask, bid) =>
    [ask.optimal, ask.faceOnly, ask.goalFirst, ask.ignoreGate, ask.executionProbability,
     ask.nonGoalExecutionProbability, bid.optimal, bid.faceOnly, bid.ignoreGate,
     bid.executionProbability, bid.nonGoalExecutionProbability].map roundedChips

#guard trialSummary .four .one == [
  [6189, 2175, 3785, 6189, 770, 564, 238, -2833, 238, 280, 227],
  [4842, 105, 3178, 4842, 613, 450, 1040, -2070, 1040, 486, 366],
  [3215, 0, 2428, 3215, 490, 357, 2635, 656, 2635, 590, 446],
  [1574, 0, 1481, 1574, 353, 246, 5219, 4333, 5219, 714, 547],
  [244, 0, 244, 244, 59, 34, 11780, 11688, 11780, 900, 682]]

#guard trialSummary .five .one == [
  [5774, 2623, 3192, 5774, 738, 544, 174, -2054, 174, 209, 170],
  [4447, 121, 2603, 4447, 611, 451, 956, -1441, 956, 471, 361],
  [2921, 0, 1987, 2921, 418, 310, 2640, 1063, 2640, 588, 439],
  [1475, 0, 1268, 1475, 245, 172, 5154, 4418, 5154, 677, 514],
  [208, 0, 208, 208, 81, 52, 11225, 11130, 11225, 800, 610]]

#guard trialSummary .four .two == [
  [5111, 1837, 3167, 5111, 629, 466, 204, -2195, 203, 226, 184],
  [4041, 92, 2662, 4028, 483, 360, 875, -1552, 875, 411, 312],
  [2707, 0, 2053, 2706, 400, 296, 2216, 665, 2216, 491, 373],
  [1348, 0, 1275, 1344, 272, 191, 4365, 3657, 4365, 588, 454],
  [212, 0, 212, 212, 48, 28, 9719, 9640, 9719, 733, 562]]

#guard trialSummary .five .two == [
  [4105, 1492, 2327, 4104, 539, 405, 154, -1685, 144, 193, 158],
  [3158, 26, 1903, 3158, 425, 319, 768, -797, 758, 393, 301],
  [2106, 0, 1450, 2106, 295, 223, 1998, 968, 1998, 425, 322],
  [1112, 0, 944, 1112, 172, 124, 3799, 3324, 3794, 501, 387],
  [204, 0, 204, 199, 69, 46, 8082, 8035, 8082, 563, 436]]

#guard ((openingQuoteTrials .four .one [5]).map fun (ask, bid) =>
  (ask.optimal, ask.faceOnly, bid.optimal, bid.faceOnly)) ==
    [(1174514365354619 / 242552126463504, 19052595055831 / 181914094847628,
       1135598418379225 / 1091484569085768, -1129469686522387 / 545742284542884)]

#guard ((openingQuoteTrials .five .one [5]).map fun (ask, bid) =>
  (ask.optimal, ask.faceOnly, bid.optimal, bid.faceOnly)) ==
    [(2951755336177 / 663718193424, 1042103721239 / 8628336514512,
       8246967289813 / 8628336514512, -200496774937 / 139166717976)]

end Figgie
