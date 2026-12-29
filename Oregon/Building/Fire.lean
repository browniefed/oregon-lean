import Lean

/-! Portland and Yamhill fire access. Customary dimensions in micrometres.
These selectors require independent confirmation of the local amendment and
project-specific decisions. They do not select a jurisdiction from geometry. -/
namespace Oregon.Building.Fire
open Lean

structure Access where
  city : Option String := none
  adoptionConfirmed : Option Bool := none
  modification : Option String := none
  hydrantConfirmed : Option Bool := none
  deadEndConfirmed : Option Bool := none
  lengthUm : Option Nat := none
  lengthErrorUm : Option Nat := none
  roadWidthUm : Option Nat := none
  widthErrorUm : Option Nat := none
  signsConfirmed : Option Bool := none
  signedSides : Option Nat := none
  gateKind : Option String := none
  straightApproaches : Option Bool := none
  reductionConfirmed : Option Bool := none
  motion : Option String := none
  commercialIndustrial : Option Bool := none
  twoRoadsRequired : Option Bool := none
  exceptionClaimed : Option Bool := none
  accessPointsConfirmed : Option Bool := none
  diagonalUm : Option Nat := none
  diagonalErrorUm : Option Nat := none
  separationUm : Option Nat := none
  separationErrorUm : Option Nat := none
  deriving FromJson, ToJson

def ft (n : Nat) := n * 304800

inductive Selection where
  | limit (n : Nat) | outside | review | missing
  deriving DecidableEq

/-- Portland D104.3. Compare twice the separation with the maximum diagonal.
Use the upper diagonal bound for the reported design target, but require
a failure to miss even the lower bound. -/
def separation (d de s e : Nat) : Selection :=
  if d ≤ de ∨ d + de < s - e then .review
  else if d + de ≤ 2 * (s - e) ∨ 2 * (s + e) < d - de then
    .limit ((d + de + 1) / 2)
  else .review

theorem separation_sound (d de s e n : Nat) (h : separation d de s e = .limit n) :
    n = (d + de + 1) / 2 ∧
    ((n ≤ s - e ∧ d + de ≤ 2 * (s - e)) ∨
     (s + e < n ∧ 2 * (s + e) < d - de)) := by
  unfold separation at h
  split at h
  · contradiction
  split at h
  · rename_i ranges
    simp only [Selection.limit.injEq] at h
    rcases ranges with clear | short
    · exact ⟨h.symm, Or.inl ⟨by omega, clear⟩⟩
    · exact ⟨h.symm, Or.inr ⟨by omega, short⟩⟩
  · contradiction

def separationCheck (a : Access) : Selection :=
  match a.commercialIndustrial, a.twoRoadsRequired, a.exceptionClaimed with
  | some false, _, _ | _, some false, _ => .outside
  | some true, some true, some true => .review
  | some true, some true, some false =>
    match a.accessPointsConfirmed, a.diagonalUm, a.diagonalErrorUm, a.separationUm, a.separationErrorUm with
    | some true, some d, some de, some s, some e => separation d de s e
    | _, _, _, _, _ => .missing
  | _, _, _ => .missing

#guard separation 101 0 50 0 == .limit 51
#guard separation 100 1 50 0 == .review
#guard separation 100 0 50 0 == .limit 50

/-- Only the runs above the textual trigger. Do not interpolate the gap
between the two table bands or silently resolve the shared endpoint. -/
def deadEnd (length err : Nat) : Selection :=
  if length + err < ft 300 then .outside
  else if ft 300 + err < length && length + err ≤ ft 500 then .limit (ft 20)
  else if ft 501 + err ≤ length && length + err ≤ ft 750 then .limit (ft 26)
  else .review

theorem deadEnd_bands (length err n : Nat) (h : deadEnd length err = .limit n) :
    (ft 300 + err < length ∧ length + err ≤ ft 500 ∧ n = ft 20) ∨
    (ft 501 + err ≤ length ∧ length + err ≤ ft 750 ∧ n = ft 26) := by
  unfold deadEnd at h
  split at h
  · contradiction
  · split at h
    · simp_all
    · split at h
      · simp_all
      · contradiction

/-- The two operative inequalities leave exactly 26 ft unresolved. -/
def sides (width err : Nat) : Selection :=
  if ft 20 + err ≤ width && width + err < ft 26 then .limit 2
  else if ft 26 + err < width && width + err < ft 32 then .limit 1
  else if ft 32 + err ≤ width then .outside
  else .review

theorem side_boundary (width err : Nat)
    (left : width ≤ ft 26 + err) (right : ft 26 ≤ width + err) :
    sides width err = .review := by
  have stop : ¬ ft 32 + err ≤ width := by
    unfold ft at *
    omega
  simp [sides, Nat.not_lt.mpr left, Nat.not_lt.mpr right, stop]

def gateWidth (a : Access) : Selection :=
  match a.gateKind with
  | some "dwelling" | some "divided" => .limit (ft 12)
  | some "single" =>
    match a.straightApproaches, a.reductionConfirmed with
    | some true, some true => .limit (ft 14)
    | some false, some true => .review
    | some false, _ => .limit (ft 20)
    | some true, some false => .limit (ft 20)
    | _, _ => .missing
  | none => .missing
  | _ => .review

theorem reduction_requires_evidence (a : Access)
    (h : gateWidth a = .limit (ft 14)) :
    a.gateKind = some "single" ∧ a.straightApproaches = some true ∧
    a.reductionConfirmed = some true := by
  unfold gateWidth at h
  split at h <;> try contradiction
  split at h <;> simp_all [ft]

def motionValue (motion : String) : Option Nat :=
  if ["swing", "slide"].contains motion then some 1
  else if ["lift", "pivotVertical", "rolling", "revolving", "folding"].contains motion then some 0
  else none


/-- Absolute elevation change and horizontal distance between successive grade breaks.
Errors bound the differences, not individual coordinates. -/
structure Segment where
  riseUm : Nat
  runUm : Nat
  riseErrorUm : Nat
  runErrorUm : Nat
  deriving FromJson, ToJson

structure Profile where
  jurisdiction : Option String := none
  adoptionConfirmed : Option Bool := none
  modification : Option String := none
  kind : Option String := none
  gradeApproval : Option Bool := none
  roadStandardsCleared : Option Bool := none
  approvedBasis : Option String := none
  approvalRef : Option String := none
  authorityConfirmed : Option Bool := none
  pavedConfirmed : Option Bool := none
  sprinklerApproved : Option Bool := none
  profileConfirmed : Option Bool := none
  segments : Option (List Segment) := none
  deriving FromJson, ToJson

/-- April 2026 Yamhill guide, PDF p7. Confirm the actual decision and the
basis of approval. No automatic increase for paving or sprinklers alone. -/
def countyApproval (p : Profile) : Selection :=
  if p.approvedBasis.isNone || p.pavedConfirmed.isNone || p.authorityConfirmed.isNone ||
      !p.approvalRef.any (fun s => !s.trimAscii.isEmpty) then .missing
  else if p.authorityConfirmed != some true || p.pavedConfirmed != some true then .review
  else if p.approvedBasis == some "paved" then .limit 12
  else if p.approvedBasis != some "pavedSprinklered" then .review
  else if p.sprinklerApproved.isNone then .missing
  else if p.sprinklerApproved == some true then .limit 15
  else .review

def countyGrade (p : Profile) : Selection :=
  if p.gradeApproval == some true then
    if p.kind == some "road" then countyApproval p else .review
  else if p.gradeApproval != some false then .missing
  else if p.approvedBasis.isSome || p.approvalRef.isSome then .review
  else if p.kind == some "road" then .limit 10
  else if p.kind.any (["intersection", "turnaround", "waterBar"].contains ·) then .limit 5
  else .review

theorem county_approval_required (p : Profile) (n : Nat) (higher : 10 < n)
    (h : countyGrade p = .limit n) :
    p.gradeApproval = some true ∧ p.kind = some "road" ∧
    p.authorityConfirmed = some true ∧ p.pavedConfirmed = some true ∧
    (n = 12 ∨ (n = 15 ∧ p.sprinklerApproved = some true)) := by
  unfold countyGrade at h
  split at h
  · split at h
    · unfold countyApproval at h
      repeat' first | contradiction | split at h
      all_goals simp_all
    · contradiction
  · repeat' first | contradiction | split at h
    all_goals cases h <;> omega

theorem county_maximum (p : Profile) (h : countyGrade p = .limit 18) : False := by
  have := (county_approval_required p 18 (by decide) h).2.2.2.2
  omega

def portlandGrade (p : Profile) : Selection :=
  if p.approvedBasis.isSome then .review
  else if p.kind == some "intersection" || p.kind == some "turnaround" then
    if p.gradeApproval == some false then .limit 6 else .review
  else if p.kind != some "road" then .review
  else if p.gradeApproval == some false then .limit 15
  else if p.sprinklerApproved.isNone then .missing
  else if p.gradeApproval == some true && p.sprinklerApproved == some true then
    if p.authorityConfirmed.isNone || !p.approvalRef.any (fun s => !s.trimAscii.isEmpty) then .missing
    else if p.authorityConfirmed == some true then .limit 18 else .review
  else .review

/-- Portland Exhibit B p29 and Yamhill access guide p8. ORS 368.039
requires checking governing road specifications before either comparison. -/
def gradeLimit (portland : Bool) (p : Profile) : Selection :=
  if p.jurisdiction.isNone || p.adoptionConfirmed.isNone || p.modification.isNone then .missing
  else if p.jurisdiction != some (if portland then "Portland, OR" else "Yamhill County, OR") then .outside
  else if p.adoptionConfirmed != some true || p.modification != some "none" then .review
  else if p.kind.isNone || p.gradeApproval.isNone then .missing
  else if p.roadStandardsCleared.isNone then .missing
  else if p.roadStandardsCleared != some true then .review
  else if !portland then countyGrade p
  else portlandGrade p

theorem grade_requires_road_review (portland : Bool) (p : Profile) (n : Nat)
    (h : gradeLimit portland p = .limit n) : p.roadStandardsCleared = some true := by
  cases portland <;> simp only [gradeLimit, Bool.not_false, Bool.not_true, Bool.false_eq_true,
    ↓reduceIte] at h
  all_goals
    repeat' first | contradiction | split at h
    simp_all

theorem higher_grade_approval (portland : Bool) (p : Profile)
    (h : gradeLimit portland p = .limit 18) :
    portland = true ∧ p.authorityConfirmed = some true ∧
    p.gradeApproval = some true ∧ p.sprinklerApproved = some true := by
  cases portland with
  | false =>
    simp only [gradeLimit, Bool.not_false, ↓reduceIte] at h
    repeat' first | contradiction | split at h
    exact False.elim (county_maximum p h)
  | true =>
    simp only [gradeLimit, Bool.not_true, Bool.false_eq_true, ↓reduceIte] at h
    repeat' first | contradiction | split at h
    unfold portlandGrade at h
    repeat' first | contradiction | split at h
    simp only [true_and, Bool.and_eq_true, beq_iff_eq] at *
    exact ⟨by assumption, by assumption⟩

/-- Compare by cross multiplication. Never compare a rounded percent. -/
def Segment.clear (percent : Nat) (s : Segment) : Bool :=
  decide (100 * (s.riseUm + s.riseErrorUm) ≤ percent * (s.runUm - s.runErrorUm))

def Segment.steep (percent : Nat) (s : Segment) : Bool :=
  decide (percent * (s.runUm + s.runErrorUm) < 100 * (s.riseUm - s.riseErrorUm))

def Segment.uncertain (percent : Nat) (s : Segment) : Bool :=
  !s.clear percent && !s.steep percent

theorem clear_sound (s : Segment) (percent rise run : Nat) (h : s.clear percent)
    (hr : rise ≤ s.riseUm + s.riseErrorUm) (hd : s.runUm - s.runErrorUm ≤ run) :
    100 * rise ≤ percent * run := by
  simp [Segment.clear] at h
  exact Nat.le_trans (Nat.mul_le_mul_left 100 hr) (Nat.le_trans h (Nat.mul_le_mul_left percent hd))

theorem steep_sound (s : Segment) (percent rise run : Nat) (h : s.steep percent)
    (hr : s.riseUm - s.riseErrorUm ≤ rise) (hd : run ≤ s.runUm + s.runErrorUm) :
    percent * run < 100 * rise := by
  simp [Segment.steep] at h
  exact Nat.lt_of_le_of_lt (Nat.mul_le_mul_left percent hd)
    (Nat.lt_of_lt_of_le h (Nat.mul_le_mul_left 100 hr))

def failures (percent : Nat) (xs : List Segment) :=
  xs.countP (Segment.steep percent)

def unresolved (percent : Nat) (xs : List Segment) :=
  xs.any (Segment.uncertain percent)

/-- Passing a complete profile implies every segment passes, independent of
the relative lengths or the net elevation change. -/
theorem every_segment (percent : Nat) (xs : List Segment)
    (hf : failures percent xs = 0) (hu : unresolved percent xs = false)
    (s : Segment) (hs : s ∈ xs) : s.clear percent := by
  simp [failures, List.countP_eq_zero] at hf
  simp [unresolved] at hu
  have h := hu s hs
  simpa [Segment.uncertain, hf s hs] using h

/-- Largest whole-micrometre elevation change at the same run and uncertainty.
A negative allowance needs a new survey or a longer run. -/
def Segment.target (percent : Nat) (s : Segment) : Option Nat :=
  let allowance := percent * (s.runUm - s.runErrorUm) / 100
  if s.riseErrorUm ≤ allowance then some (allowance - s.riseErrorUm) else none

theorem target_clear (s : Segment) (percent rise : Nat)
    (h : s.target percent = some rise) :
    Segment.clear percent { s with riseUm := rise } := by
  simp only [Segment.target] at h
  split at h
  · rename_i fits
    cases h
    simp only [Segment.clear, decide_eq_true_eq, Nat.sub_add_cancel fits]
    rw [Nat.mul_comm]
    exact Nat.div_mul_le_self _ _
  · contradiction

def firstFailure (percent : Nat) (xs : List Segment) : Json :=
  match xs.find? (Segment.steep percent) with
  | none => Json.null
  | some s => (toJson s).setObjVal! "targetRiseUm" (toJson (s.target percent))

end Oregon.Building.Fire
