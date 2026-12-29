import Oregon.Building.Garage

/-! 2023 ORSC R330.1 (Oregon BCD amendment summary, p. 85).
    The reviewer establishes scope and installation conformance. The linked
    IfcEngine supplies the drive. Only internal combustion is supported here. -/
namespace Oregon.Building.StationaryGenerator
open Lean Equipment

inductive Check where
  | location | listing | instructions | electrical
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  otherException : Option Bool := none
  stationaryEngineGenerator : Option Bool := none
  drive : Option String := none
  locationApproved : Option Bool := none
  installedPerListing : Option Bool := none
  installedPerInstructions : Option Bool := none
  electricalVerified : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.stationaryEngineGenerator) then
    return .outside "The equipment is not a stationary engine generator."
  if ← r.otherException then return .review "Resolve the alternative installation."
  if (← r.drive) != "internalCombustion" then
    return .review "Review the generator installation for this drive type."
  match k with
  | .location =>
    assess "The generator location is approved."
      [(r.locationApproved, "approval of the generator location")]
  | .listing =>
    assess "The installation follows the generator listing."
      [(r.installedPerListing, "installation per the generator listing")]
  | .instructions =>
    assess "The installation follows the manufacturer's instructions."
      [(r.installedPerInstructions, "installation per manufacturer instructions")]
  | .electrical =>
    assess "The reviewer confirms Electrical Code conformance for this installation."
      [(r.electricalVerified, "Electrical Code compliance")]

def metrics (_ : Check) (_ : Record) : Json := Json.mkObj []

theorem incomplete (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

theorem unconfirmed (k : Check) (r : Record) (h : r.recordConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

namespace Tests

private def base : Record := {
  recordRef := some "G1", recordConfirmed := some true, inventoryConfirmed := some true
  otherException := some false, stationaryEngineGenerator := some true
  drive := some "internalCombustion", locationApproved := some true
  installedPerListing := some true, installedPerInstructions := some true
  electricalVerified := some true }

private def tag (k : Check) (r : Record) : String :=
  match evaluate k r with
  | some (.met _) => "met"
  | some (.failed _) => "failed"
  | some (.review _) => "review"
  | some (.outside _) => "outside"
  | none => "missing"

#guard [Check.location, .listing, .instructions, .electrical].all fun k =>
  tag k base == "met" &&
  tag k { base with recordRef := some " " } == "missing" &&
  tag k { base with recordConfirmed := some false } == "missing" &&
  tag k { base with inventoryConfirmed := none } == "missing" &&
  tag k { base with stationaryEngineGenerator := none } == "missing" &&
  tag k { base with stationaryEngineGenerator := some false, drive := none } == "outside" &&
  tag k { base with otherException := none } == "missing" &&
  tag k { base with otherException := some true } == "review" &&
  tag k { base with drive := none } == "missing" &&
  tag k { base with drive := some "turbine" } == "review"

#guard tag .location { base with locationApproved := some false } == "failed"
#guard tag .listing { base with installedPerListing := some false } == "failed"
#guard tag .instructions { base with installedPerInstructions := some false } == "failed"
#guard tag .electrical { base with electricalVerified := some false } == "failed"
#guard tag .location { base with locationApproved := none } == "missing"
#guard tag .listing { base with installedPerListing := none } == "missing"
#guard tag .instructions { base with installedPerInstructions := none } == "missing"
#guard tag .electrical { base with electricalVerified := none } == "missing"

end Tests
end Oregon.Building.StationaryGenerator
