import Oregon.Building.Equipment

/-! OMSC §302. Independent checks on a reviewed mechanical installation.
    Design evidence is an input. This module does not model structural mechanics. -/
namespace Oregon.Building.Structure
open Lean Equipment

structure Opening where
  penetration : Option Bool := none
  chapter7Protected : Option Bool := none
  deriving FromJson, ToJson, Inhabited

structure Record where
  recordConfirmed : Option Bool := none
  recordRef : Option String := none
  operation : Option String := none
  framing : Option String := none
  truss : Option Bool := none
  noWeakening : Option Bool := none
  finalConditionSafe : Option Bool := none
  floorCeiling : Option Bool := none
  ratingRequired : Option Bool := none
  openings : Option (List Opening) := none
  woodFramingVerified : Option Bool := none
  manufacturerPermits : Option Bool := none
  designerConsidered : Option Bool := none
  writtenConcurrence : Option Bool := none
  designerApproval : Option Bool := none
  loadAdded : Option Bool := none
  addedLoadsN : Option (List Nat) := none
  availableN : Option Nat := none
  basisConfirmed : Option Bool := none
  capacityVerified : Option Bool := none
  s240Verified : Option Bool := none
  s220Verified : Option Bool := none
  designerPrescribed : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def Record.cutting (r : Record) : Bool :=
  r.operation.any (["cut", "notch", "bore"].contains ·)

def Record.wood (r : Record) : Bool :=
  r.framing.any (["wood", "composite", "glulam", "iJoist"].contains ·)

def Record.safety (r : Record) : Option Finding :=
  assess "The structural review confirms the installation preserves safety."
    ([(r.noWeakening, "retained structural strength")] ++
      if r.operation == some "none" then [] else
        [(r.finalConditionSafe, "safe final condition under the building code")])

def alternative (a b : Option Bool) : Option Bool :=
  if a == some true || b == some true then some true
  else if a == some false && b == some false then some false
  else none

def Record.penetrations (r : Record) : Option Finding := do
  let xs ← r.openings
  if xs.isEmpty then return .outside "The confirmed inventory contains no openings."
  if !(← alternative r.floorCeiling r.ratingRequired) then
    return .outside "Neither assembly protection trigger applies."
  let ps ← xs.filterM fun x => x.penetration
  if ps.isEmpty then return .outside "No mechanical penetration was identified."
  let protectedAll ← ps.mapM fun x => x.chapter7Protected
  if protectedAll.all id then return .met "Each applicable penetration has a confirmed protection review."
  return .failed "At least one penetration lacks the required assembly protection."

def Record.woodReview (r : Record) : Option Finding := do
  if !r.cutting || !r.wood then return .outside "No applicable wood framing cut."
  assess "The wood framing review confirms the alteration."
    [(r.woodFramingVerified, "wood framing review under the building code")]

def Record.engineered (r : Record) : Option Finding := do
  if !r.cutting || !r.wood || (r.framing == some "wood" && r.truss == some false) then
    return .outside "No applicable engineered wood alteration."
  if ← alternative r.manufacturerPermits r.designerConsidered then
    return .met "The record supports a manufacturer or registered designer path for the alteration."
  return .failed "Neither the manufacturer nor the member design supports the alteration."

def Record.approval (r : Record) : Option Finding := do
  if r.truss == some false || r.operation == some "none" then
    return .outside "No physical alteration of a truss was recorded."
  assess "The registered designer's written concurrence and approval are confirmed."
    [(r.writtenConcurrence, "written concurrence"), (r.designerApproval, "registered designer approval")]

/-- A conservative scalar envelope for the exact, engineer-reviewed load pattern.
    An arithmetic check cannot replace verification of the member. -/
def verifiedDemand (loads : List Nat) (available : Nat) (verified : Bool) : Bool :=
  verified && loads.sum ≤ available

def Record.load (r : Record) : Option Finding := do
  if r.truss == some false then return .outside "This member is outside the truss load check."
  let added ← r.loadAdded
  let loads ← r.addedLoadsN
  if !added then
    if !loads.isEmpty then return .review "Reconcile added load records with the truss classification."
    return .outside "The review confirms no added loading."
  if loads.isEmpty || r.basisConfirmed != some true then none else
    if loads.contains 0 then return .review "Verify positive design contributions."
    let available ← r.availableN
    let verified ← r.capacityVerified
    if verifiedDemand loads available verified then
      return .met "The verified truss reserve covers the combined additional demand."
    if loads.sum > available then
      return .failed "The combined added demand exceeds the verified available reserve."
    return .failed "The engineering review did not verify truss capacity for this load pattern."

def Record.cold (r : Record) : Option Finding := do
  if !r.cutting then return .outside "No applicable hole or notch."
  if r.framing == some "coldStructural" then
    assess "The structural cold-formed member review is confirmed." [(r.s240Verified, "AISI S240 review")]
  else if r.framing == some "coldNonstructural" then
    assess "The nonstructural cold-formed member review is confirmed." [(r.s220Verified, "AISI S220 review")]
  else return .outside "No cold-formed member was identified."

def Record.steel (r : Record) : Option Finding := do
  if !r.cutting || r.framing != some "steel" then
    return .outside "No applicable structural steel alteration."
  assess "The alteration follows the registered designer's prescription."
    [(r.designerPrescribed, "registered designer direction for this steel alteration")]

theorem permitted_path (a b : Option Bool) :
    alternative a b = some true ↔ a = some true ∨ b = some true := by
  cases a with
  | none => cases b with
    | none => decide
    | some b => cases b <;> decide
  | some a => cases a <;> cases b with
    | none => decide
    | some b => cases b <;> decide

theorem demand_sound (loads : List Nat) (available : Nat) (verified : Bool)
    (h : verifiedDemand loads available verified = true) :
    verified = true ∧ loads.sum ≤ available := by
  simpa [verifiedDemand] using h

theorem truss_approval_sound (r : Record) (msg : String)
    (h : r.approval = some (.met msg)) :
    r.writtenConcurrence = some true ∧ r.designerApproval = some true := by
  unfold Record.approval at h
  split at h
  · simp at h
  · generalize r.writtenConcurrence = a at *
    generalize r.designerApproval = b at *
    cases a with
    | none => contradiction
    | some a =>
      cases b with
      | none => contradiction
      | some b => cases a <;> cases b <;> simp [assess] at *

theorem engineered_path_required (r : Record) (msg : String)
    (h : r.engineered = some (.met msg)) :
    r.manufacturerPermits = some true ∨ r.designerConsidered = some true := by
  apply (permitted_path _ _).mp
  unfold Record.engineered at h
  split at h
  · simp at h
  · generalize alternative r.manufacturerPermits r.designerConsidered = a at *
    cases a with
    | none => contradiction
    | some a => cases a <;> simp at *

end Oregon.Building.Structure
