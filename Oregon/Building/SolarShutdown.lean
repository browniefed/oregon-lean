import Oregon.Building.Equipment

/-! 2026 OESC 690.12 and NFPA 70 TIA 26-2. One complete reviewed system
    per record. Scope under (A) and (B) requires an independent determination.
    No array voltage, timing, labeling or operational test is inferred. -/
namespace Oregon.Building.SolarShutdown
open Lean Equipment

inductive Check where
  | function | existing | presence | kind | instructions | access | outdoor
  deriving DecidableEq

structure Initiator where
  role : Option String := none
  listed : Option Bool := none
  specified : Option Bool := none
  readilyAccessible : Option Bool := none
  outdoor : Option Bool := none
  deriving FromJson, ToJson, Inhabited

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  buildingCircuits : Option Bool := none
  work : Option String := none
  additionConfirmed : Option Bool := none
  functionProvided : Option Bool := none
  initiationRequired : Option Bool := none
  existingScopeConfirmed : Option Bool := none
  dwelling : Option Bool := none
  devices : Option (List Initiator) := none
  deriving FromJson, ToJson, Inhabited

private def eligible (device : Initiator) : Option Bool := do
  match ← device.role with
  | "service" | "pv" => return true
  | "switch" => device.listed
  | "other" => return false
  | _ => none

def tested (k : Check) (d : Initiator) : Option Bool :=
  match k with
  | .kind => eligible d
  | .instructions => d.specified
  | .access => d.readilyAccessible
  | .outdoor => d.outdoor
  | _ => none

def allVerified (k : Check) (devices : List Initiator) : Option Bool := do
  guard (!devices.isEmpty)
  let answers ← devices.mapM (tested k)
  return answers.all id

theorem all_verified_exact (k : Check) (devices : List Initiator) :
    allVerified k devices = some true ↔
      devices ≠ [] ∧ ∀ d ∈ devices, tested k d = some true := by
  have aux (ds : List Initiator) :
      (do let xs ← ds.mapM (tested k); pure (xs.all id)) = some true ↔
        ∀ d ∈ ds, tested k d = some true := by
    induction ds with
    | nil => simp
    | cons d ds ih =>
      cases h : tested k d with
      | none => simp [List.mapM_cons, h]
      | some b =>
        cases b <;> cases t : ds.mapM (tested k) <;>
          simp_all [List.mapM_cons]
  cases devices with
  | nil => simp [allVerified, guard, failure]
  | cons d ds => simpa [allVerified, guard] using aux (d :: ds)

private def devicesCheck (k : Check) (r : Record) : Option Finding := do
  if !(← r.initiationRequired) then
    return .outside "The reviewed circuits do not trigger the initiation provision."
  if k == .outdoor then
    if !(← r.dwelling) then return .outside "The dwelling location condition does not apply."
  let ds ← r.devices
  if k == .presence then
    if ds.isEmpty then return .failed "The verified inventory contains no initiation device."
    return .met "The reviewed system has an initiation device."
  if ds.isEmpty then return .review "Resolve the absent initiation device before checking its attributes."
  let ok ← allVerified k ds
  match k with
  | .kind =>
    if ok then return .met "All initiation devices have qualifying roles or switch certifications."
    return .failed "An initiation device lacks a qualifying disconnect role or switch certification."
  | .instructions =>
    if ok then return .met "The equipment instructions specify all reviewed devices."
    return .failed "The equipment instructions do not support every initiation device."
  | .access =>
    if ok then return .met "All initiation devices are readily accessible."
    return .failed "At least one initiation device is not readily accessible."
  | .outdoor =>
    if ok then return .met "All dwelling initiation devices are outdoors."
    return .failed "An indoor initiation device serves the reviewed dwelling."
  | _ => none

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.buildingCircuits) then return .outside "Outside the reviewed building circuit scope."
  let work ← r.work
  guard (["new", "addition", "existing"].contains work)
  if work != "new" then
    if !(← r.additionConfirmed) then
      return .review "Verify the addition and the affected systems on this building."
  let existing := work == "existing"
  if k == .function || k == .existing then
    if (k == .existing) != existing then return .outside "This check concerns a different part of the project."
    if ← r.functionProvided then return .met "The reviewed system includes the shutdown function."
    return .failed "The reviewed building system lacks the shutdown function."
  if existing then
    if !(← r.existingScopeConfirmed) then
      return .review "Resolve the Oregon exclusion for existing circuits before checking initiation."
  devicesCheck k r

def metrics (k : Check) (r : Record) : Json :=
  if k == .function || k == .existing then Json.mkObj [("functionProvided", toJson r.functionProvided)]
  else Json.mkObj [("initiators", toJson (r.devices.map List.length)),
    ("deficientInitiators", toJson (r.devices.map fun ds =>
      (ds.filter fun d => tested k d == some false).length))]

theorem missing_inventory (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

end Oregon.Building.SolarShutdown
