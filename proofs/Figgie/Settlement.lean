import Figgie.Rules

namespace Figgie

def shareAgainst (own : Nat) (rivals : List Nat) : Rat :=
  if rivals.any (fun x => decide (own < x)) then 0
  else 1 / ((1 + rivals.count own : Nat) : Rat)

theorem share_nonneg (own : Nat) (rivals : List Nat) :
    0 ≤ shareAgainst own rivals := by
  unfold shareAgainst
  split
  · decide
  · have h : (0 : Rat) < ((1 + rivals.count own : Nat) : Rat) :=
      Rat.natCast_pos.mpr (by omega)
    exact Rat.le_of_lt ((Rat.lt_div_iff h).2 (by simp; decide))

theorem share_le_one (own : Nat) (rivals : List Nat) :
    shareAgainst own rivals ≤ 1 := by
  unfold shareAgainst
  split
  · decide
  · have h : (0 : Rat) < ((1 + rivals.count own : Nat) : Rat) :=
      Rat.natCast_pos.mpr (by omega)
    have naturalBound : (1 : Nat) ≤ 1 + rivals.count own := by omega
    have bound : (1 : Rat) ≤ ((1 + rivals.count own : Nat) : Rat) :=
      Rat.natCast_le_natCast.mpr naturalBound
    have nonzero : ((1 + rivals.count own : Nat) : Rat) ≠ 0 := by grind
    apply Rat.le_of_mul_le_mul_right _ h
    rw [Rat.div_mul_cancel nonzero, Rat.one_mul]
    exact bound

theorem share_of_strict_lead (own : Nat) (rivals : List Nat)
    (h : ∀ x ∈ rivals, x < own) : shareAgainst own rivals = 1 := by
  have noLarger : rivals.any (fun x => decide (own < x)) = false := by
    apply List.any_eq_false.mpr
    intro x hx
    have := h x hx
    simp [show ¬ own < x by omega]
  have noTie : rivals.count own = 0 := by
    apply List.count_eq_zero.mpr
    intro hx
    have := h own hx
    omega
  simp [shareAgainst, noLarger, noTie]
  decide +kernel

theorem buy_share_monotone (own seller : Nat) (outsiders : List Nat) :
    shareAgainst own ((seller + 1) :: outsiders) ≤
      shareAgainst (own + 1) (seller :: outsiders) := by
  by_cases behind : ((seller + 1) :: outsiders).any (fun x => decide (own < x)) = true
  · change (if _ then (0 : Rat) else _) ≤ _
    rw [if_pos behind]
    exact share_nonneg _ _
  · have notBehind := List.any_eq_false.mp (Bool.eq_false_iff.mpr behind)
    have strict : ∀ x ∈ seller :: outsiders, x < own + 1 := by
      intro x hx
      rcases List.mem_cons.mp hx with rfl | hx
      · have h := notBehind (x + 1) (by simp)
        simp at h
        omega
      · have h := notBehind x (by simp [hx])
        simp at h
        omega
    rw [share_of_strict_lead _ _ strict]
    exact share_le_one _ _

theorem count_le_total (count : Nat) (rivals : List Nat) (h : count ∈ rivals) :
    count ≤ rivals.sum := by
  induction rivals with
  | nil => simp at h
  | cons x xs ih =>
    rcases List.mem_cons.mp h with rfl | h
    · simp
    · have := ih h
      simp only [List.sum_cons]
      omega

theorem strict_majority_locks (own : Nat) (rivals : List Nat)
    (h : rivals.sum < own) : shareAgainst own rivals = 1 := by
  apply share_of_strict_lead
  intro x hx
  exact Nat.lt_of_le_of_lt (count_le_total x rivals hx) h

def bonusAwards (top : Nat) (award : Rat) (counts : List Nat) : Rat :=
  (counts.map fun x => if x = top then award else 0).sum

theorem sum_bonus_awards (top : Nat) (award : Rat) (counts : List Nat) :
    bonusAwards top award counts = (counts.count top : Rat) * award := by
  induction counts with
  | nil => simp [bonusAwards]
  | cons x rest ih =>
    change (if x = top then award else 0) + bonusAwards top award rest =
      ((x :: rest).count top : Rat) * award
    rw [ih]
    by_cases hx : x = top
    · subst x
      simp [Rat.natCast_add, Rat.add_mul, Rat.add_comm]
    · simp [hx, Rat.zero_add]

theorem pot_conservation (counts : List Nat) (h : counts ≠ []) (pool redemption : Rat) :
    let top := counts.max h
    let winners := (counts.count top : Rat)
    redemption * (counts.sum : Rat) +
      bonusAwards top ((pool - redemption * (counts.sum : Rat)) / winners) counts = pool := by
  dsimp
  rw [sum_bonus_awards, Rat.mul_comm (counts.count (counts.max h) : Rat), Rat.div_mul_cancel]
  · grind
  · intro hz
    have := Rat.natCast_eq_zero_iff.mp hz
    have := List.count_pos_iff.mpr (List.max_mem h)
    omega

theorem cash_conservation (buyer seller price : Rat) :
    (buyer - price) + (seller + price) = buyer + seller := by grind
def payoutWith (redemption bonusAmount : Rat) (own : Nat) (rivals : List Nat) : Rat :=
  redemption * (own : Rat) + bonusAmount * shareAgainst own rivals

def payout (goalSize own : Nat) (rivals : List Nat) : Rat :=
  payoutWith 10 (bonus goalSize) own rivals

/-- Padding below the focal level, or changing only outsiders when already behind,
    cannot affect the focal share. -/
theorem share_append_irrelevant (own : Nat) (rivals extra : List Nat)
    (irrelevant : (∀ x ∈ extra, x < own) ∨ ∃ x ∈ rivals, own < x) :
    shareAgainst own (rivals ++ extra) = shareAgainst own rivals := by
  rcases irrelevant with below | ⟨x, member, greater⟩
  · have noGreater : extra.any (fun x => decide (own < x)) = false := by
      apply List.any_eq_false.mpr
      intro x member
      have hx := below x member
      simp [show ¬ own < x by omega]
    have noTies : extra.count own = 0 := by
      apply List.count_eq_zero.mpr
      intro member
      have hx := below own member
      omega
    simp [shareAgainst, noGreater, noTies]
  · have behind : rivals.any (fun x => decide (own < x)) = true :=
      List.any_eq_true.mpr ⟨x, member, by simp [greater]⟩
    simp [shareAgainst, behind]

/-- An arbitrary number of empty goal holdings preserves a share on a positive goal. -/
theorem payout_append_zeros (redemption bonusAmount : Rat) (own : Nat) (rivals : List Nat)
    (extra : Nat) (positive : 0 < own ∨ ∃ x ∈ rivals, 0 < x) :
    payoutWith redemption bonusAmount own (rivals ++ List.replicate extra 0) =
      payoutWith redemption bonusAmount own rivals := by
  unfold payoutWith
  have irrelevant : (∀ x ∈ List.replicate extra 0, x < own) ∨ ∃ x ∈ rivals, own < x := by
    by_cases owns : 0 < own
    · left
      intro x member
      have zero := (List.mem_replicate.mp member).2
      simpa [zero] using owns
    · right
      obtain ⟨x, member, greater⟩ := positive.resolve_left owns
      exact ⟨x, member, by omega⟩
  rw [share_append_irrelevant own rivals _ irrelevant]
-- Bonus changes for one transfer.

theorem share_positive_iff (own : Nat) (rivals : List Nat) :
    0 < shareAgainst own rivals ↔ ∀ x ∈ rivals, x ≤ own := by
  unfold shareAgainst
  cases h : rivals.any (fun x => decide (own < x)) with
  | false =>
    have noLarger : ∀ x ∈ rivals, x ≤ own := by
      intro x hx
      have := List.any_eq_false.mp h x hx
      simp at this
      omega
    have positive : (0 : Rat) < 1 / ((1 + rivals.count own : Nat) : Rat) := by
      have denom : (0 : Rat) < ((1 + rivals.count own : Nat) : Rat) :=
        Rat.natCast_pos.mpr (by omega)
      exact (Rat.lt_div_iff denom).mpr (by simp; decide)
    exact ⟨fun _ => noLarger, fun _ => positive⟩
  | true =>
    obtain ⟨x, hx, larger⟩ := List.any_eq_true.mp h
    simp at larger
    have notAll : ¬ ∀ x ∈ rivals, x ≤ own := fun h => Nat.not_le_of_lt larger (h x hx)
    simp [notAll]

theorem share_below_one_iff (own : Nat) (rivals : List Nat) :
    shareAgainst own rivals < 1 ↔ ∃ x ∈ rivals, own ≤ x := by
  constructor
  · intro h
    classical
    by_cases hasCompetitor : ∃ x ∈ rivals, own ≤ x
    · exact hasCompetitor
    · have strict : ∀ x ∈ rivals, x < own := by
        intro x hx
        by_cases hx' : own ≤ x
        · exact False.elim (hasCompetitor ⟨x, hx, hx'⟩)
        · omega
      have sole := share_of_strict_lead own rivals strict
      grind
  · rintro ⟨x, hx, competes⟩
    unfold shareAgainst
    split
    · decide
    · rename_i notBehind
      have noLarger := List.any_eq_false.mp (Bool.eq_false_iff.mpr notBehind) x hx
      have tied : x = own := by
        simp at noLarger
        omega
      have ht : 0 < rivals.count own := by
        subst x
        exact List.count_pos_iff.mpr hx
      have denominator : (1 : Rat) < ((1 + rivals.count own : Nat) : Rat) :=
        Rat.natCast_lt_natCast.mpr (show 1 < 1 + rivals.count own by omega)
      have positive : (0 : Rat) < ((1 + rivals.count own : Nat) : Rat) := by grind
      apply (Rat.div_lt_iff positive).mpr
      simpa only [Rat.one_mul] using denominator

theorem share_after_buy_of_competitive (own seller : Nat) (outsiders : List Nat)
    (h : 0 < shareAgainst own ((seller + 1) :: outsiders)) :
    shareAgainst (own + 1) (seller :: outsiders) = 1 := by
  have before := (share_positive_iff _ _).mp h
  apply share_of_strict_lead
  intro x hx
  rcases List.mem_cons.mp hx with rfl | hx
  · have := before (x + 1) (by simp)
    omega
  · have := before x (List.mem_cons_of_mem _ hx)
    omega

-- The seller starts at seller + 1 because the transfer must be feasible.
theorem buy_pivotal_iff (own seller : Nat) (outsiders : List Nat) :
    shareAgainst own ((seller + 1) :: outsiders) < shareAgainst (own + 1) (seller :: outsiders) ↔
      (own ≤ seller + 1 ∨ ∃ x ∈ outsiders, own ≤ x) ∧
      seller ≤ own + 1 ∧ ∀ x ∈ outsiders, x ≤ own + 1 := by
  have old := share_below_one_iff own ((seller + 1) :: outsiders)
  have new := share_positive_iff (own + 1) (seller :: outsiders)
  simp only [List.mem_cons, exists_eq_or_imp, forall_eq_or_imp] at old new
  constructor
  · intro gains
    have before := share_nonneg own ((seller + 1) :: outsiders)
    have after := share_le_one (own + 1) (seller :: outsiders)
    exact ⟨old.mp (by grind), new.mp (by grind)⟩
  · rintro ⟨before, after⟩
    have notSolo := old.mpr before
    have inRace := new.mpr after
    by_cases oldShare : 0 < shareAgainst own ((seller + 1) :: outsiders)
    · rw [share_after_buy_of_competitive own seller outsiders oldShare]
      exact notSolo
    · grind


theorem heads_up_share (own rival : Nat) :
    shareAgainst own [rival] =
      if own < rival then 0 else if own = rival then 1 / 2 else 1 := by
  by_cases lt : own < rival
  · simp [shareAgainst, lt]
  · by_cases eq : own = rival
    · subst rival
      simp [shareAgainst]
    · simp [shareAgainst, lt, eq, Ne.symm eq]
      decide +kernel

theorem heads_up_even (buyer seller half : Nat) (hasCard : 0 < seller)
    (total : buyer + seller = 2 * half) :
    shareAgainst (buyer + 1) [seller - 1] - shareAgainst buyer [seller] =
      if buyer = half ∨ buyer + 1 = half then 1 / 2 else 0 := by
  simp only [heads_up_share]
  repeat' first | omega | split
  all_goals decide +kernel

theorem heads_up_odd (buyer seller half : Nat) (hasCard : 0 < seller)
    (total : buyer + seller = 2 * half + 1) :
    shareAgainst (buyer + 1) [seller - 1] - shareAgainst buyer [seller] =
      if buyer = half then 1 else 0 := by
  simp only [heads_up_share]
  repeat' first | omega | split
  all_goals decide +kernel

end Figgie
