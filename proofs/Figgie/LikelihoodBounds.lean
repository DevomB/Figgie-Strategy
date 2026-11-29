import Std

namespace Figgie

def independentAccept (old fresh : Rat) : Rat :=
  if fresh ≤ old then fresh / old else 1

theorem independent_accept_minorizes
    (old fresh cap : Rat) (oldPos : 0 < old) (oldBound : old ≤ cap)
    (freshNonneg : 0 ≤ fresh) (freshBound : fresh ≤ cap) :
    fresh / cap ≤ independentAccept old fresh := by
  have capPos : 0 < cap := by grind
  have capNZ : cap ≠ 0 := by grind
  have oldNZ : old ≠ 0 := by grind
  have ratioMass : fresh / cap * cap = fresh := Rat.div_mul_cancel capNZ
  have ratioNonneg : 0 ≤ fresh / cap := by
    apply Rat.le_of_mul_le_mul_right _ capPos
    rw [ratioMass, Rat.zero_mul]
    exact freshNonneg
  unfold independentAccept
  split
  · apply Rat.le_of_mul_le_mul_right _ oldPos
    rw [Rat.div_mul_cancel oldNZ]
    have ordered := Rat.mul_le_mul_of_nonneg_left oldBound ratioNonneg
    simpa only [ratioMass] using ordered
  · apply Rat.le_of_mul_le_mul_right _ capPos
    rw [ratioMass, Rat.one_mul]
    exact freshBound

theorem weighted_minorization (proposal old fresh cap : Rat)
    (proposalNonneg : 0 ≤ proposal) (oldPos : 0 < old) (oldBound : old ≤ cap)
    (freshNonneg : 0 ≤ fresh) (freshBound : fresh ≤ cap) :
    proposal * (fresh / cap) ≤ proposal * independentAccept old fresh :=
  Rat.mul_le_mul_of_nonneg_left
    (independent_accept_minorizes old fresh cap oldPos oldBound freshNonneg freshBound)
    proposalNonneg

end Figgie
