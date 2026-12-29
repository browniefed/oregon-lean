import Oregon.Building.OwnerWelding
import Oregon.Building.Garage

/-! OAR 918-225-0570(12) and 918-225-0720. One reviewed work event on one
    pressure piping segment. Other inspections and the underlying technical
    standards need independent verification. -/
namespace Oregon.Building.PipeWork
open Lean Equipment
open Garage (Reading)

inductive Check where
  | timing | material | welding | brazing | support | tests
  | program | programReview | repairMaterials | notice | proposedReview | completedInspection
  deriving DecidableEq

def ownerCheck : Check → Option OwnerWelding.Check
  | .program => some .program
  | .programReview => some .programReview
  | .repairMaterials => some .repairMaterials
  | .notice => some .notice
  | .proposedReview => some .proposedReview
  | .completedInspection => some .completedInspection
  | _ => none

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  service : Option String := none
  work : Option String := none
  inspectedDuringWork : Option Bool := none
  pressurePiping : Option Bool := none
  pipingCode : Option String := none
  nonboilerExternal : Option Bool := none
  specialPermission : Option Bool := none
  scopeResolutionConfirmed : Option Bool := none
  oneOrTwoFamily : Option Bool := none
  comfortOnly : Option Bool := none
  refrigerantOtherThanA1B1 : Option Bool := none
  nominalMilliInch : Option Reading := none
  mechanicalJoint : Option Bool := none
  categoryMConfirmed : Option Bool := none
  processBoundaryConfirmed : Option Bool := none
  processInspectionScopeConfirmed : Option Bool := none
  supportScopeConfirmed : Option Bool := none
  welded : Option Bool := none
  brazed : Option Bool := none
  ownerEmployees : Option Bool := none
  ownerRepairException : Option Bool := none
  qualifiedInspector : Option Bool := none
  materialVerified : Option Bool := none
  weldingVerified : Option Bool := none
  brazingVerified : Option Bool := none
  supportVerified : Option Bool := none
  weldTestsOrdered : Option Bool := none
  weldTestsVerified : Option Bool := none
  ownerWelding : Option OwnerWelding.Record := none
  deriving FromJson, ToJson, Inhabited

/-- Nominal pipe size, never outside diameter. Limit is strict. -/
def exceedsTwo (n : Reading) : Option Bool :=
  if n.low > 2000 then some true else if n.high ≤ 2000 then some false else none

theorem nps_sound (n : Reading) (x : Nat) (hx : n.low ≤ x ∧ x ≤ n.high) :
    (exceedsTwo n = some true → x > 2000) ∧
    (exceedsTwo n = some false → x ≤ 2000) := by
  unfold exceedsTwo
  repeat' split
  all_goals simp_all <;> omega

private def applicable (r : Record) (service code : String) : Option (Option Finding) := do
  if !(← r.pressurePiping) then
    return some (.outside "Outside the confirmed pressure piping scope. Review the applicable specialty code.")
  if !["B31.1", "B31.3", "B31.5", "B31.9"].contains code then
    return some (.review "Reconcile the pressure piping standard under OAR 918-225-0240(16).")
  if service == "refrigerant" || code == "B31.5" then
    if service != "refrigerant" || code != "B31.5" then
      return some (.review "Reconcile refrigeration service with the governing standard.")
    if (← r.oneOrTwoFamily) || (← r.comfortOnly) then
      return some (.review "Check the dwelling or comfort exemption and the mechanical code referral.")
    if !(← r.refrigerantOtherThanA1B1) then
      return some (.review "Review the refrigerant classification and mechanical code scope.")
    let n ← r.nominalMilliInch
    guard (n.value > 0)
    if exceedsTwo n != some true then
      return some (.review "Confirm nominal size and mechanical code scope at the two inch boundary.")
    if !(← r.welded) && !(← r.brazed) then
      if !(← r.mechanicalJoint) then return some (.review "Confirm the refrigeration joint method.")
  if code == "B31.3" then
    if !(← r.categoryMConfirmed) then
      return some (.review "Confirm the treatment of process piping outside Category M.")
    if !(← r.processBoundaryConfirmed) then
      return some (.review "Resolve the process piping boundaries and exclusions.")
  if code == "B31.3" || code == "B31.5" then
    if !(← r.scopeResolutionConfirmed) then
      return some (.review "Resolve the cross-reference to the adopted piping standard with the authority.")
  return none

private def inspection (k : Check) (r : Record) : Option Finding := do
  if ← r.specialPermission then return .review "Check the division's specific inspection instructions."
  let seen ← r.inspectedDuringWork
  if k == .timing then
    if !seen then return .failed "The complete work log shows no inspection during this work."
    guard (r.qualifiedInspector == some true)
    return .met "A qualifying inspection occurred during this work."
  if !seen then return .review "Resolve the missing work inspection before assessing its findings."
  guard (r.qualifiedInspector == some true)
  match k with
  | .material =>
    assess "The inspector verified material conformity."
      [(r.materialVerified, "verification of piping materials")]
  | .support =>
    assess "The inspector verified support conformity."
      [(r.supportVerified, "verification of structural supports")]
  | .welding | .tests =>
    if !(← r.welded) then return .outside "The event involved no welding."
    if k == .tests then
      if !(← r.weldTestsOrdered) then return .outside "No additional weld tests were ordered."
      assess "The inspector verified the ordered weld tests."
        [(r.weldTestsVerified, "verification of ordered weld tests")]
    else
      assess "The inspector verified welding conformity."
        [(r.weldingVerified, "verification of welding requirements")]
  | .brazing =>
    if !(← r.brazed) then return .outside "The event involved no brazing."
    assess "The inspector verified brazing conformity."
      [(r.brazingVerified, "verification of brazing requirements")]
  | _ => none

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun id => !id.trimAscii.isEmpty))
  let service ← r.service
  let work ← r.work
  guard (["steam", "condensate", "refrigerant"].contains service &&
    ["fabrication", "installation", "repair", "alteration"].contains work)
  let code ← r.pipingCode
  if let some stop ← applicable r service code then return stop
  if let some check := ownerCheck k then
    if !["repair", "installation"].contains work then
      return .outside "Review other work separately from owner installation or repair."
    if !(← r.welded) then return .outside "This work involved no welding."
    if !(← r.ownerEmployees) then return .outside "The work did not use the owner-user's employees."
    let owner ← r.ownerWelding
    if [OwnerWelding.Check.notice, .proposedReview, .completedInspection].contains check && code != "B31.3" &&
        owner.recipientProcessPipingInspector == some true &&
        owner.recipientDeputyInspector != some true && owner.recipientSpecialInspector != some true then
      return .review "A process piping inspector alone cannot establish authority outside Category M."
    return ← OwnerWelding.evaluate check (work == "repair") owner
  if work == "repair" then
    let excluded ← r.ownerRepairException
    if excluded then
      if (← r.welded) && (← r.ownerEmployees) then
        return .outside "Check this owner-user welded repair separately under OAR 918-225-0720."
      return .review "Resolve the inconsistent owner-user welded repair classification."
    if ← r.welded then
      if ← r.ownerEmployees then
        return .review "Resolve the owner-user welding classification before applying the work schedule."
  else if r.ownerRepairException == some true then
    return .review "The owner-user welded repair exclusion cannot establish scope for other work."
  if (← r.nonboilerExternal) && work != "installation" then
    return .review "Reconcile the installation-only limit in ORS 480.560(2) with the work scope."
  if code == "B31.3" then
    if !(← r.processInspectionScopeConfirmed) then
      return .review "Reconcile the work inspection with the process inspector duties in OAR 918-225-0562."
    if k == .support then
      if !(← r.supportScopeConfirmed) then
        return .review "Separate piping supports from the structural code seismic and attachment review."
  inspection k r

def metrics (k : Check) (r : Record) : Json :=
  if (ownerCheck k).isSome then Json.mkObj [("ownerEmployees", toJson r.ownerEmployees)]
  else Json.mkObj [("inspectedDuringWork", toJson r.inspectedDuringWork)]

theorem missing_inventory (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

theorem missing_work (k : Check) (r : Record) (h : r.work = none) :
    evaluate k r = none := by simp [evaluate, guard, h]

#guard exceedsTwo ⟨2000, 0⟩ == some false
#guard exceedsTwo ⟨2001, 0⟩ == some true
#guard exceedsTwo ⟨2001, 1⟩ == none

end Oregon.Building.PipeWork
