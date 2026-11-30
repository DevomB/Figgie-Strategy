import Figgie.Inference
import Figgie.Settlement

namespace Figgie

/-- Slot allocations in the order of the named capacities. -/
def capacitySplits : List Nat → Nat → List (List Nat)
  | [], total => if total = 0 then [[]] else []
  | capacity :: rest, total =>
    (List.range (min capacity total + 1)).flatMap fun first =>
      (capacitySplits rest (total - first)).map (first :: ·)

/-- Coordinatewise capacity and prescribed total, with no equality of capacities. -/
inductive SlotAllocation : List Nat → List Nat → Nat → Prop where
  | empty : SlotAllocation [] [] 0
  | prepend {capacity held rest counts total}
      (fits : held ≤ capacity) (tail : SlotAllocation rest counts total) :
      SlotAllocation (capacity :: rest) (held :: counts) (held + total)

theorem capacity_splits_iff (capacities counts : List Nat) (total : Nat) :
    counts ∈ capacitySplits capacities total ↔ SlotAllocation capacities counts total := by
  induction capacities generalizing counts total with
  | nil =>
    by_cases hz : total = 0
    · subst total
      constructor
      · intro h
        have : counts = [] := by simpa [capacitySplits] using h
        subst counts
        exact .empty
      · intro h
        cases h
        simp [capacitySplits]
    · constructor
      · simp [capacitySplits, hz]
      · intro h
        cases h
        exact (hz rfl).elim
  | cons capacity rest ih =>
    constructor
    · intro h
      simp only [capacitySplits, List.mem_flatMap, List.mem_range, List.mem_map] at h
      obtain ⟨held, hf, tail, ht, rfl⟩ := h
      have bounds : held ≤ capacity ∧ held ≤ total := by omega
      have allocated := SlotAllocation.prepend bounds.1 ((ih tail (total - held)).mp ht)
      rwa [Nat.add_sub_of_le bounds.2] at allocated
    · intro h
      cases h with
      | prepend fits tail =>
        rename_i held tailCounts tailTotal
        simp only [capacitySplits, List.mem_flatMap, List.mem_range, List.mem_map]
        refine ⟨held, by omega, tailCounts, ?_, rfl⟩
        simpa using (ih tailCounts tailTotal).mpr tail


private theorem distinct_prepended_allocations (heads : List Nat) (tails : Nat → List (List Nat))
    (headUnique : heads.Nodup) (tailUnique : ∀ h ∈ heads, (tails h).Nodup) :
    (heads.flatMap fun h => (tails h).map (h :: ·)).Nodup := by
  induction heads with
  | nil => simp
  | cons head rest ih =>
    obtain ⟨headAbsent, restUnique⟩ := List.nodup_cons.mp headUnique
    rw [List.flatMap_cons, List.nodup_append]
    refine ⟨?_, ih restUnique (fun h hmem => tailUnique h (List.mem_cons_of_mem _ hmem)), ?_⟩
    · have unique := tailUnique head (by simp)
      simpa [List.nodup_iff_pairwise_ne, List.pairwise_map] using unique
    · intro xs left ys right equal
      obtain ⟨l, _, rfl⟩ := List.mem_map.mp left
      obtain ⟨other, member, hr⟩ := List.mem_flatMap.mp right
      obtain ⟨r, _, rfl⟩ := List.mem_map.mp hr
      have headsEqual : head = other := (List.cons.inj equal).1
      exact headAbsent (headsEqual ▸ member)

theorem capacity_splits_unique (capacities : List Nat) (total : Nat) :
    (capacitySplits capacities total).Nodup := by
  induction capacities generalizing total with
  | nil => by_cases hz : total = 0 <;> simp [capacitySplits, hz]
  | cons cap rest ih =>
    unfold capacitySplits
    exact distinct_prepended_allocations _ _ List.nodup_range (fun held _ => ih (total - held))

def allocationWeight : List Nat → List Nat → Nat
  | [], [] => 1
  | capacity :: rest, held :: counts => choose capacity held * allocationWeight rest counts
  | _, _ => 0

/-- A named first rival's joint moment, before conditioning on its quote. -/
def slotMoment (capacities : List Nat) (total : Nat) (pay : List Nat → Rat) : Rat :=
  ((capacitySplits capacities total).map fun counts =>
    (allocationWeight capacities counts : Rat) * pay counts).sum

def rivalExpectation (capacities : List Nat) (total : Nat) (pay : List Nat → Rat) : Rat :=
  slotMoment capacities total pay / (choose capacities.sum total : Rat)

private theorem sum_flatMap_rat {α : Type} (items : List α) (f : α → List Rat) :
    (items.flatMap f).sum = (items.map fun x => (f x).sum).sum := by
  induction items with
  | nil => rfl
  | cons first rest ih =>
    simp only [List.flatMap_cons, List.map_cons, List.sum_cons, List.sum_append, ih]

/-- Splitting off the named seat uses its own capacity and the residual moment. -/
theorem slot_moment_cons (capacity total : Nat) (rest : List Nat) (pay : List Nat → Rat) :
    slotMoment (capacity :: rest) total pay =
      ((List.range (min capacity total + 1)).map fun held =>
        (choose capacity held : Rat) *
          slotMoment rest (total - held) (fun counts => pay (held :: counts))).sum := by
  simp only [slotMoment, capacitySplits, List.map_flatMap, sum_flatMap_rat, List.map_map]
  congr 1
  apply List.map_congr_left
  intro held _
  generalize capacitySplits rest (total - held) = tails
  induction tails with
  | nil => simp
  | cons counts rest ih =>
    simp only [List.map_cons, List.sum_cons, Rat.mul_add]
    rw [ih]
    simp only [Function.comp_apply, allocationWeight, Rat.natCast_mul, Rat.mul_assoc]


private theorem sum_range_truncation (f : Nat → Nat) (cutoff upper : Nat)
    (inside : cutoff ≤ upper) (vanishes : ∀ k, cutoff ≤ k → k < upper → f k = 0) :
    ((List.range upper).map f).sum = ((List.range cutoff).map f).sum := by
  induction upper with
  | zero =>
    have : cutoff = 0 := by omega
    simp [this]
  | succ upper ih =>
    by_cases equal : cutoff = upper + 1
    · rw [equal]
    · rw [List.range_succ, List.map_append, List.sum_append_nat]
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, Nat.add_zero]
      rw [vanishes upper (by omega) (by omega), Nat.add_zero]
      exact ih (by omega) (fun k low high => vanishes k low (by omega))

private theorem nat_cast_sum (terms : List Nat) :
    (terms.sum : Rat) = (terms.map fun (a : Nat) => (a : Rat)).sum := by
  induction terms with
  | nil => simp
  | cons a rest ih => simp [Rat.natCast_add, ih]

/-- The product binomial weights add up to the number of suit-slot subsets. -/
theorem slot_weights_normalize (capacities : List Nat) (total : Nat) :
    slotMoment capacities total (fun _ => 1) = (choose capacities.sum total : Rat) := by
  induction capacities generalizing total with
  | nil =>
    cases total <;> simp [slotMoment, capacitySplits, allocationWeight, choose_zero_column, choose_zero_slots, Rat.add_zero]
  | cons cap rest ih =>
    rw [slot_moment_cons]
    simp only [ih, List.sum_cons, ← Rat.natCast_mul]
    have castEq := nat_cast_sum ((List.range (min cap total + 1)).map
      fun held => choose cap held * choose rest.sum (total - held))
    simp only [List.map_map, Function.comp_def] at castEq
    rw [← castEq]
    congr 1
    rw [← choose_vandermonde cap rest.sum total]
    symm
    apply sum_range_truncation
    · omega
    · intro k above inRange
      have exceeds : cap < k := by omega
      rw [choose_above_capacity cap k exceeds, Nat.zero_mul]


theorem rival_expectation_normalized (capacities : List Nat) (total : Nat)
    (feasible : total ≤ capacities.sum) :
    rivalExpectation capacities total (fun _ => 1) = 1 := by
  rw [rivalExpectation, slot_weights_normalize]
  have positive := Rat.natCast_pos.mpr (choose_positive _ _ feasible)
  rw [Rat.div_def, Rat.mul_inv_cancel _ (Rat.ne_of_gt positive)]

def goalPurchaseMoment (capacities : List Nat) (own total : Nat)
    (redemption bonusAmount : Rat) (quote : List Nat → Rat) : Rat :=
  rivalExpectation capacities (total - own) fun
    | (seller + 1) :: others =>
      quote ((seller + 1) :: others) *
        (redemption + bonusAmount *
          (shareAgainst (own + 1) (seller :: others) -
            shareAgainst own ((seller + 1) :: others)))
    | _ => 0

def goalSaleMoment (capacities : List Nat) (own total : Nat)
    (redemption bonusAmount : Rat) (quote : List Nat → Rat) : Rat :=
  rivalExpectation capacities (total - own) fun
    | buyer :: others =>
      if own = 0 then 0 else
        quote (buyer :: others) *
          (redemption + bonusAmount *
            (shareAgainst own (buyer :: others) -
              shareAgainst (own - 1) ((buyer + 1) :: others)))
    | [] => 0


/-- Nonzero quote probability makes conditioning equivalent to a joint-moment test. -/
theorem opening_cap_threshold (jointValue quoteMass price : Rat) (available : 0 < quoteMass) :
    price < jointValue / quoteMass ↔ price * quoteMass < jointValue :=
  Rat.lt_div_iff available

end Figgie
