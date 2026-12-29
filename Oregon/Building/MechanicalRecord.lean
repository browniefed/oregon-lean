import Lean

/-! BCD 2025 OMSC errata. Review of recorded determinations and past
test results only. No field procedure is specified by this module. -/
namespace Oregon.Building.MechanicalRecord
open Lean

structure Record where
  correctionConfirmed : Option Bool := none
  recordRef : Option String := none
  typeI : Option Bool := none
  installed : Option Bool := none
  automatic : Option Bool := none
  approved : Option Bool := none
  buildingCodeVerified : Option Bool := none
  lpGas : Option Bool := none
  firstStageConfirmed : Option Bool := none
  lpSegment : Option String := none
  nfpa54 : Option Bool := none
  welded : Option Bool := none
  serviceMilliInWC : Option Nat := none
  serviceErrorMilliInWC : Option Nat := none
  minimumMilliPsig : Option Nat := none
  pressureErrorMilliPsi : Option Nat := none
  heldSeconds : Option Nat := none
  timeErrorSeconds : Option Nat := none
  perceptibleDrop : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def suppression (r : Record) : Option Nat := do
  if !(← r.installed) then return 0
  let auto ← r.automatic
  let approved ← r.approved
  let verified ← r.buildingCodeVerified
  return (auto && approved && verified).toNat

/-- Oregon BCD 93-79. A reviewed record must sit wholly on one side
of the delivery boundary. The first-stage regulator belongs to the fire side. -/
inductive Authority where
  | mechanical | fire | unresolved | missing
  deriving DecidableEq

def authority (r : Record) : Authority :=
  match r.lpGas with
  | none => .missing
  | some false =>
    if r.lpSegment.isSome || r.firstStageConfirmed.isSome then .unresolved
    else .mechanical
  | some true =>
    if r.firstStageConfirmed != some true || r.lpSegment.isNone then .missing
    else if r.lpSegment == some "downstream" then .mechanical
    else if r.lpSegment == some "upstream" || r.lpSegment == some "regulator" then .fire
    else .unresolved

theorem lp_scope (r : Record) (lp : r.lpGas = some true) (h : authority r = .mechanical) :
    r.firstStageConfirmed = some true ∧ r.lpSegment = some "downstream" := by
  simp [authority, lp] at h
  grind

inductive Service where
  | low | high | unresolved
  deriving DecidableEq

def band (p e : Nat) : Service :=
  if p + e < 14000 then .low else if 14000 + e < p then .high else .unresolved

def service (r : Record) : Option Service := do
  return band (← r.serviceMilliInWC) (← r.serviceErrorMilliInWC)

def higher (r : Record) : Bool := r.welded == some true || service r == some .high
def pressure (r : Record) := if higher r then 60000 else 10000
def duration (r : Record) := if higher r then 1800 else 900

theorem low_iff (p e : Nat) : band p e = .low ↔ p + e < 14000 := by
  unfold band
  repeat' split
  all_goals simp_all

theorem high_iff (p e : Nat) : band p e = .high ↔ 14000 + e < p := by
  unfold band
  repeat' split
  all_goals simp_all <;> omega

theorem uncertain (p e : Nat) :
    band p e = .unresolved ↔ 14000 ≤ p + e ∧ p ≤ 14000 + e := by
  unfold band
  repeat' split
  all_goals simp_all <;> omega

theorem welded_limits (r : Record) (h : r.welded = some true) :
    pressure r = 60000 ∧ duration r = 1800 := by
  simp [pressure, duration, higher, h]

theorem suppression_requires_all (r : Record) (h : suppression r = some 1) :
    r.installed = some true ∧ r.automatic = some true ∧
    r.approved = some true ∧ r.buildingCodeVerified = some true := by
  cases r with
  | mk c ref t i a p b =>
    cases i <;> cases a <;> cases p <;> cases b <;>
      simp [suppression, Bool.toNat] at h ⊢
    all_goals grind

end Oregon.Building.MechanicalRecord
