import Figgie.Identification

namespace Figgie

def cueTradeNet (first second : Bool) : Rat :=
  if first == second then -20 else 40

def cueBranch (fee probe buy gain : Rat) : Rat :=
  (1 - probe) * buy * gain + probe * (positivePart gain - fee)

-- Across the two possible rival policies, the second cue is fixed at either
-- false or true. The first cue is fair under both.
def persistentValue (second : Bool) (fee probe0 probe1 buy0 buy1 : Rat) : Rat :=
  (cueBranch fee probe0 buy0 (cueTradeNet false second) +
    cueBranch fee probe1 buy1 (cueTradeNet true second)) / 2

private theorem cue_positive_parts :
    positivePart (-20) = 0 ∧ positivePart 40 = 40 := by decide +kernel

theorem persistent_value_average (fee r0 r1 q0 q1 : Rat) :
    (persistentValue false fee r0 r1 q0 q1 + persistentValue true fee r0 r1 q0 q1) / 2 =
      (((1 - r0) * q0 * 10 + r0 * (20 - fee)) +
        ((1 - r1) * q1 * 10 + r1 * (20 - fee))) / 2 := by
  simp [persistentValue, cueTradeNet, cueBranch, cue_positive_parts]
  grind

private theorem cue_mixture_bound (fee probe buy cap : Rat)
    (probeRange : 0 ≤ probe ∧ probe ≤ 1) (buyBound : buy ≤ 1)
    (tradeBound : 10 ≤ cap) (probeBound : 20 - fee ≤ cap) :
    (1 - probe) * buy * 10 + probe * (20 - fee) ≤ cap := by
  have trade := Rat.mul_le_mul_of_nonneg_right buyBound (show 0 ≤ (10 : Rat) by decide)
  have weightedTrade := Rat.mul_le_mul_of_nonneg_left
    (show buy * 10 ≤ cap by grind) (show 0 ≤ 1 - probe by grind)
  have weightedProbe := Rat.mul_le_mul_of_nonneg_left probeBound probeRange.1
  grind

theorem persistent_upper_bound (fee r0 r1 q0 q1 cap : Rat)
    (range0 : 0 ≤ r0 ∧ r0 ≤ 1) (range1 : 0 ≤ r1 ∧ r1 ≤ 1)
    (buy0 : q0 ≤ 1) (buy1 : q1 ≤ 1) (tradeBound : 10 ≤ cap) (probeBound : 20 - fee ≤ cap) :
    persistentValue false fee r0 r1 q0 q1 ≤ cap ∨
      persistentValue true fee r0 r1 q0 q1 ≤ cap := by
  have a := cue_mixture_bound fee r0 q0 cap range0 buy0 tradeBound probeBound
  have b := cue_mixture_bound fee r1 q1 cap range1 buy1 tradeBound probeBound
  have average := persistent_value_average fee r0 r1 q0 q1
  grind

theorem persistent_policies_attain (second : Bool) (fee : Rat) :
    persistentValue second fee 0 0 1 1 = 10 ∧
    persistentValue second fee 1 1 0 0 = 20 - fee := by
  cases second <;> simp [persistentValue, cueBranch, cueTradeNet, cue_positive_parts] <;> grind

theorem rectangular_counterexample (fee probe buy : Rat) (costNonneg : 0 ≤ fee)
    (probeRange : 0 ≤ probe ∧ probe ≤ 1) (buyNonneg : 0 ≤ buy) :
    cueBranch fee probe buy (-20) ≤ 0 := by
  have weight := Rat.mul_nonneg (show 0 ≤ 1 - probe by grind) buyNonneg
  have cost := Rat.mul_nonneg probeRange.1 costNonneg
  unfold cueBranch
  rw [cue_positive_parts.1]
  grind

end Figgie
