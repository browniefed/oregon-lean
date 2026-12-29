import Oregon.Building.Equipment

/-! 2024 Oregon Elevator Specialty Code, Table 2-L p. 2, §§2.7.3.4.8,
    2.7.9.1.1, 2.8.1 and 2.8.1.2. Drainage and hoistways are separate.
    https://www.oregon.gov/bcd/codes-stand/Documents/24elevcode-table-2L-2024Jan.pdf -/
namespace Oregon.Building.LiftRoom
open Lean Equipment

inductive Check where
  | sign | materials | lighting | equipment | security
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  appealOrAlternate : Option Bool := none
  -- Derived from the surveyed room, assignments and reviewed equipment list.
  roomKind : Option String := none
  allDoorsSigned : Option Bool := none
  unrelatedPresent : Option Bool := none
  prohibitedSecurityPresent : Option Bool := none
  -- Room location, sign face, wording, materials and lighting need inspection.
  withinMachineRoom : Option Bool := none
  requiredLegendVerified : Option Bool := none
  outsideFaceVerified : Option Bool := none
  assembliesDurable : Option Bool := none
  assembliesBreakResistant : Option Bool := none
  accessFloorLightingDistributed : Option Bool := none
  bcdApproval : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def signResult (k : Check) (r : Record) (kind : String) : Option Finding := do
  if kind != "machineRoom" then
    if ← r.withinMachineRoom then
      return .outside "Review the enclosing machine room access doors instead."
  if !(← r.allDoorsSigned) then
    if k == .sign then return .failed "A reviewed access door lacks its sign."
    return .review "Complete the sign installation before reviewing all sign materials."
  if k == .sign then
    assess "The reviewed doors have exterior signs with the required wording."
      [(r.requiredLegendVerified, "required wording"), (r.outsideFaceVerified, "outside placement")]
  else
    assess "The inspection covers the signs and all installed frames and inserts."
      [(r.assembliesDurable, "durability"), (r.assembliesBreakResistant, "nonbreakable construction")]

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if ← r.appealOrAlternate then return .review "Review the appeal or alternate arrangement."
  let kind ← r.roomKind
  if !["machineRoom","machinerySpace","controlRoom","controlSpace"].contains kind then
    return .review "Confirm the room classification and relevant equipment requirements."
  match k with
  | .sign | .materials => signResult k r kind
  | .lighting =>
    assess "The reviewed lighting distribution covers the equipment access floor."
      [(r.accessFloorLightingDistributed, "lighting distribution over the required access floor")]
  | .equipment =>
    if !(← r.unrelatedPresent) then
      return .met "The equipment inventory identifies no unrelated equipment. Check security and drainage separately."
    if ← r.bcdApproval then return .review "Verify the scope and continued applicability of the division approval."
    return .failed "The room contains unrelated equipment without division approval."
  | .security =>
    if ← r.prohibitedSecurityPresent then
      return .failed "The room contains security components outside the elevator control exception."
    return .met "The reviewed security inventory is limited to eligible components, if any."

theorem missing_inventory (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

theorem missing_door_sign (r : Record) (h : r.allDoorsSigned = some false) :
    signResult .sign r "machineRoom" = some (.failed "A reviewed access door lacks its sign.") := by
  simp [signResult, h]

def metrics (k : Check) (r : Record) : Json :=
  match k with
  | .sign => Json.mkObj [("allDoorsSigned", toJson r.allDoorsSigned),
      ("requiredLegendVerified", toJson r.requiredLegendVerified),
      ("outsideFaceVerified", toJson r.outsideFaceVerified)]
  | .materials => Json.mkObj [("assembliesDurable", toJson r.assembliesDurable),
      ("assembliesBreakResistant", toJson r.assembliesBreakResistant)]
  | .lighting => Json.mkObj [("accessFloorLightingDistributed", toJson r.accessFloorLightingDistributed)]
  | .equipment => Json.mkObj [("unrelatedPresent", toJson r.unrelatedPresent),
      ("bcdApproval", toJson r.bcdApproval)]
  | .security => Json.mkObj [("prohibitedSecurityPresent", toJson r.prohibitedSecurityPresent)]

theorem metrics_ignore_strings (k : Check) (r : Record) (ref kind : Option String) :
    metrics k {r with roomKind := kind, recordRef := ref} = metrics k r := rfl

end Oregon.Building.LiftRoom
