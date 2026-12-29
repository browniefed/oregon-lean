import Oregon.Building.Equipment

/-! 2024 Oregon Elevator Specialty Code, Table 2-L, p. 2 §2.27.3.2.1 and
    p. 3 §2.27.3.2.8(a). Review §2.27.3.2.8(b)–(e) separately.
    https://www.oregon.gov/bcd/codes-stand/Documents/24elevcode-table-2L-2024Jan.pdf -/
namespace Oregon.Building.LiftRecall
open Lean Equipment

inductive Check where
  | location | detector | installation | outdoorOperation
  deriving DecidableEq

/-- One record per served lobby or associated space. The two detector flags
    count only reviewed Phase I recall initiating devices in this space.
    IFC supplies the space kind and three presence flags. All other evidence
    comes from explicit review. -/
structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  appealOrAlternate : Option Bool := none
  nonNbcc : Option Bool := none
  associated : Option Bool := none
  spaceKind : Option String := none
  directlyOutside : Option Bool := none
  drivingMachineOrController : Option Bool := none
  sprinklersPresent : Option Bool := none
  smokePresent : Option Bool := none
  otherAutomaticPresent : Option Bool := none
  smokeUnsuitable : Option Bool := none
  nfpa72Verified : Option Bool := none
  outdoorOperationVerified : Option Bool := none
  deriving FromJson, ToJson, Inhabited

/-- Either observation establishes presence. Absence needs both observations. -/
def provided (r : Record) : Option Bool :=
  match r.smokePresent, r.otherAutomaticPresent with
  | some true, _ | _, some true => some true
  | some false, some false => some false
  | _, _ => none

private def locationResult (r : Record) (kind : String) : Option Finding := do
  match kind with
  | "lobby" =>
    if ← r.directlyOutside then
      return .outside "Detection is optional at this outdoor lobby. Check operation if provided."
  | "machinerySpace" =>
    if !(← r.drivingMachineOrController) then
      return .outside "This machinery space has neither a driving machine nor a motor controller."
  | "hoistway" =>
    if !(← r.sprinklersPresent) then
      return .outside "The reviewed hoistway has no sprinklers."
  | _ => pure () -- Machine rooms, control spaces and control rooms.
  if ← provided r then return .met "A Phase I recall detector is present at this required location."
  return .failed "The required location lacks a Phase I recall detector."

private def forDevices (r : Record) (result : Option Finding) : Option Finding := do
  if ← provided r then result
  else return .outside "There are no Phase I recall detectors to assess here. Check location separately."

def detectorResult (r : Record) : Option Finding := forDevices r do
  if r.smokeUnsuitable == some true then
    if ← r.smokePresent then
      return .review "Review the smoke detector in an environment identified as unsuitable."
  if ← r.otherAutomaticPresent then
    assess "The environment justifies the alternative automatic recall detectors."
      [(r.smokeUnsuitable, "environmental justification for alternative detection")]
  else
    return .met "The reviewed recall devices use smoke detection."

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.nonNbcc) then return .outside "Check the applicable NBCC provisions."
  if !(← r.associated) then return .outside "The reviewed space does not serve this elevator."
  if ← r.appealOrAlternate then return .review "Review the appeal or alternate arrangement."
  let kind ← r.spaceKind
  if !["lobby", "machineRoom", "machinerySpace", "controlSpace", "controlRoom", "hoistway"].contains kind then
    return .review "Confirm the classification of the reviewed space."
  match k with
  | .location => locationResult r kind
  | .detector => detectorResult r
  | .installation =>
    forDevices r <| assess "The review confirms NFPA 72 installation for the recall detectors."
      [(r.nfpa72Verified, "NFPA 72 installation")]
  | .outdoorOperation =>
    if kind != "lobby" then return .outside "The outdoor operation check covers lobbies only."
    if !(← r.directlyOutside) then return .outside "The lobby has no direct outdoor exposure."
    forDevices r <| assess "The outdoor lobby detectors operate as verified under §2.27.3."
      [(r.outdoorOperationVerified, "outdoor lobby recall operation under §2.27.3")]

theorem missing_inventory (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

theorem missing_scope (k : Check) (r : Record) (h : r.nonNbcc = none) :
    evaluate k r = none := by simp [evaluate, guard, h]

theorem missing_presence (r : Record) (h : r.smokePresent = some false)
    (ho : r.otherAutomaticPresent = none) : provided r = none := by
  simp [provided, h, ho]

theorem missing_justification (r : Record) (ho : r.otherAutomaticPresent = some true)
    (h : r.smokeUnsuitable = none) : detectorResult r = none := by
  have present : provided r = some true := by
    match hs : r.smokePresent with
    | none | some false | some true => simp [provided, ho, hs]
  simp [detectorResult, forDevices, present, ho, h]
  rfl

def metrics (k : Check) (r : Record) : Json :=
  Json.mkObj <| [("smokePresent", toJson r.smokePresent),
    ("otherAutomaticPresent", toJson r.otherAutomaticPresent)] ++ match k with
  | .location => [("directlyOutside", toJson r.directlyOutside),
      ("drivingMachineOrController", toJson r.drivingMachineOrController),
      ("sprinklersPresent", toJson r.sprinklersPresent)]
  | .detector => [("smokeUnsuitable", toJson r.smokeUnsuitable)]
  | .installation => [("nfpa72Verified", toJson r.nfpa72Verified)]
  | .outdoorOperation => [("directlyOutside", toJson r.directlyOutside),
      ("outdoorOperationVerified", toJson r.outdoorOperationVerified)]

theorem metrics_ignore_strings (k : Check) (r : Record) (ref kind : Option String) :
    metrics k {r with recordRef := ref, spaceKind := kind} = metrics k r := rfl

section Tests

private def tag : Option Finding → String
  | some (.met _) => "met" | some (.failed _) => "failed"
  | some (.review _) => "review" | some (.outside _) => "outside" | none => "missing"

private def lobby : Record :=
  { recordRef := some "L-1", recordConfirmed := some true, inventoryConfirmed := some true,
    appealOrAlternate := some false, nonNbcc := some true, associated := some true,
    spaceKind := some "lobby", directlyOutside := some false,
    smokePresent := some false, otherAutomaticPresent := some false }

#guard [Check.location, .detector, .installation, .outdoorOperation].all fun k =>
  tag (evaluate k { lobby with recordRef := some " " }) == "missing" &&
  tag (evaluate k { lobby with associated := none }) == "missing" &&
  tag (evaluate k { lobby with associated := some false }) == "outside" &&
  tag (evaluate k { lobby with nonNbcc := some false }) == "outside" &&
  tag (evaluate k { lobby with appealOrAlternate := some true }) == "review" &&
  tag (evaluate k { lobby with spaceKind := some "unknown" }) == "review"

#guard ["lobby", "machineRoom", "controlRoom", "controlSpace"].all fun kind =>
  tag (evaluate .location { lobby with spaceKind := some kind }) == "failed"
#guard tag (evaluate .detector lobby) == "outside"
#guard tag (evaluate .installation lobby) == "outside"
#guard tag (evaluate .location { lobby with directlyOutside := none }) == "missing"
#guard tag (evaluate .location { lobby with smokePresent := none }) == "missing"

private def machinery : Record := { lobby with spaceKind := some "machinerySpace" }
private def shaft : Record := { lobby with spaceKind := some "hoistway" }

#guard tag (evaluate .location machinery) == "missing"
#guard tag (evaluate .location { machinery with drivingMachineOrController := some false }) == "outside"
#guard tag (evaluate .location { machinery with drivingMachineOrController := some true }) == "failed"
#guard tag (evaluate .location shaft) == "missing"
#guard tag (evaluate .location { shaft with sprinklersPresent := some false }) == "outside"
#guard tag (evaluate .location { shaft with sprinklersPresent := some true }) == "failed"

private def alternative : Record := { lobby with otherAutomaticPresent := some true }

#guard tag (evaluate .location alternative) == "met"
#guard tag (evaluate .detector alternative) == "missing"
#guard tag (evaluate .detector { alternative with smokeUnsuitable := some false }) == "failed"
#guard tag (evaluate .detector { alternative with smokeUnsuitable := some true }) == "met"
#guard tag (evaluate .outdoorOperation alternative) == "outside"

private def outdoor : Record := { lobby with directlyOutside := some true }
private def installed : Record := { outdoor with smokePresent := some true }

#guard tag (evaluate .location outdoor) == "outside"
#guard tag (evaluate .outdoorOperation outdoor) == "outside"
#guard tag (evaluate .location installed) == "outside"
#guard tag (evaluate .detector installed) == "met"
#guard tag (evaluate .detector { installed with smokeUnsuitable := some true }) == "review"
#guard tag (evaluate .installation installed) == "missing"
#guard tag (evaluate .installation { installed with nfpa72Verified := some false }) == "failed"
#guard tag (evaluate .installation { installed with nfpa72Verified := some true }) == "met"
#guard tag (evaluate .outdoorOperation installed) == "missing"
#guard tag (evaluate .outdoorOperation { installed with outdoorOperationVerified := some false }) == "failed"
#guard tag (evaluate .outdoorOperation { installed with outdoorOperationVerified := some true }) == "met"

end Tests
end Oregon.Building.LiftRecall
