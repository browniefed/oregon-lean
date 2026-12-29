import Oregon.Building.Garage

/-! 2024 Oregon Elevator Specialty Code, Table 2-L, p. 4, §7.1.7.4.
    https://www.oregon.gov/bcd/codes-stand/Documents/24elevcode-table-2L-2024Jan.pdf
    The Oregon amendment displaces §2.7.3.1 here. Conformance to Oregon
    OSHA and §2.7.3.3.4 requires separate review. -/
namespace Oregon.Building.Dumbwaiter
open Lean Equipment
open Garage (Reading)

inductive Check where
  | access | ascent | ladder | stairs
  deriving DecidableEq

/-- One reviewed dumbwaiter machinery access route. Only the panel height
    and presence of stairs and ladders come from the model. -/
structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  appealOrAlternate : Option Bool := none
  dumbwaiterMachinery : Option Bool := none
  machineRoomOrOverheadSpace : Option Bool := none
  /-- Elevator personnel can reach the reviewed space from outside the hoistway. -/
  externalPersonnelAccess : Option Bool := none
  machineryInHoistway : Option Bool := none
  /-- Reviewed printed basis, "si" or "customary". -/
  unitBasis : Option String := none
  /-- Highest point of the access panel above the associated landing, in µm. -/
  panelTopUm : Option Reading := none
  stairPresent : Option Bool := none
  ladderPresent : Option Bool := none
  /-- A permanent stair serves this panel. -/
  stairPermanent : Option Bool := none
  /-- A permanent ladder serves this panel. -/
  ladderPermanent : Option Bool := none
  /-- At least one of the provided ladders is fixed. -/
  ladderFixed : Option Bool := none
  /-- Review covers all fixed ladders on this route. -/
  oregonOshaDesignVerified : Option Bool := none
  oregonOshaInstallationVerified : Option Bool := none
  /-- Review of all provided stairs against §2.7.3.3.4. -/
  stairsConform : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def thresholdUm : String → Option Nat
  | "si" => some (2440 * 1000)
  | "customary" => some (96 * 25400)
  | _ => none

/-- Unknown here means the measured interval straddles the inclusive cutoff. -/
def highPanel (limit : Nat) (d : Reading) : Option Bool :=
  if limit ≤ d.low then some true
  else if d.high < limit then some false
  else none

theorem highPanel_sound (limit : Nat) (d : Reading) (x : Nat) (hx : d.low ≤ x ∧ x ≤ d.high) :
    (highPanel limit d = some true → limit ≤ x) ∧
    (highPanel limit d = some false → x < limit) ∧
    (highPanel limit d = none ↔ d.low < limit ∧ limit ≤ d.high) := by
  unfold highPanel
  repeat' split
  all_goals simp_all <;> omega

private def permanent (present verified : Option Bool) : Option Bool := do
  if ← present then verified else return false

/-- One confirmed route suffices. A failure requires ruling out both routes. -/
def permanentAscent (r : Record) : Option Bool :=
  match permanent r.stairPresent r.stairPermanent, permanent r.ladderPresent r.ladderPermanent with
  | some true, _ | _, some true => some true
  | some false, some false => some false
  | _, _ => none

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.dumbwaiterMachinery) then return .outside "This route does not serve dumbwaiter machinery."
  if ← r.appealOrAlternate then return .review "Review the appeal or alternate arrangement."
  match k with
  | .access =>
    if !(← r.machineRoomOrOverheadSpace) then
      return .outside "The route serves neither a machine room nor an overhead machinery space."
    assess "Elevator personnel can reach the reviewed space from outside the hoistway."
      [(r.externalPersonnelAccess, "external access for elevator personnel")]
  | .ascent =>
    if !(← r.machineryInHoistway) then return .outside "The machinery is outside the hoistway."
    let basis ← r.unitBasis
    guard (!basis.trimAscii.isEmpty)
    let some limit := thresholdUm basis | return .review "Select the printed SI or customary basis."
    let d ← r.panelTopUm
    guard (d.error ≤ d.value)
    match highPanel limit d with
    | none => return .review "Resolve measurement uncertainty at the panel height threshold."
    | some false => return .outside "The panel top is below the selected threshold."
    | some true =>
      assess "A permanent stair or ladder serves the panel."
        [(permanentAscent r, "permanent access by stair or ladder")]
  | .ladder =>
    if !(← r.ladderPresent) then return .outside "No ladder is provided on the reviewed route."
    if !(← r.ladderFixed) then return .outside "No fixed ladder is provided on the reviewed route."
    assess "The fixed ladders meet Oregon OSHA requirements for design and installation."
      [(r.oregonOshaDesignVerified, "fixed ladder design under Oregon OSHA"),
       (r.oregonOshaInstallationVerified, "fixed ladder installation under Oregon OSHA")]
  | .stairs =>
    if !(← r.stairPresent) then return .outside "No stairs are provided on the reviewed route."
    assess "The provided stairs meet §2.7.3.3.4."
      [(r.stairsConform, "stairs under §2.7.3.3.4")]

theorem missing_inventory (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

theorem missing_scope (k : Check) (r : Record) (h : r.dumbwaiterMachinery = none) :
    evaluate k r = none := by simp [evaluate, guard, h]

theorem missing_permanence (r : Record) (hs : r.stairPresent = some false)
    (hl : r.ladderPresent = some true) (hp : r.ladderPermanent = none) :
    permanentAscent r = none := by
  simp [permanentAscent, permanent, hs, hl, hp]

def metrics (k : Check) (r : Record) : Json :=
  match k with
  | .access => Json.mkObj [("machineRoomOrOverheadSpace", toJson r.machineRoomOrOverheadSpace),
      ("externalPersonnelAccess", toJson r.externalPersonnelAccess)]
  | .ascent => Json.mkObj [("machineryInHoistway", toJson r.machineryInHoistway),
      ("panelTopUm", toJson r.panelTopUm), ("thresholdUm", toJson (r.unitBasis.bind thresholdUm)),
      ("stairPresent", toJson r.stairPresent), ("stairPermanent", toJson r.stairPermanent),
      ("ladderPresent", toJson r.ladderPresent), ("ladderPermanent", toJson r.ladderPermanent)]
  | .ladder => Json.mkObj [("ladderPresent", toJson r.ladderPresent), ("ladderFixed", toJson r.ladderFixed),
      ("oregonOshaDesignVerified", toJson r.oregonOshaDesignVerified),
      ("oregonOshaInstallationVerified", toJson r.oregonOshaInstallationVerified)]
  | .stairs => Json.mkObj [("stairPresent", toJson r.stairPresent), ("stairsConform", toJson r.stairsConform)]

theorem metrics_ignore_ref (k : Check) (r : Record) (ref : Option String) :
    metrics k { r with recordRef := ref } = metrics k r := rfl

theorem metrics_ignore_unknown_basis (k : Check) (r : Record) (basis : String)
    (h : thresholdUm basis = none) :
    metrics k { r with unitBasis := some basis } = metrics k { r with unitBasis := none } := by
  simp [metrics, h]

section Tests

private def tag : Option Finding → String
  | some (.met _) => "met" | some (.failed _) => "failed"
  | some (.review _) => "review" | some (.outside _) => "outside" | none => "missing"

private def scope : Record :=
  { recordRef := some "D-1", recordConfirmed := some true, inventoryConfirmed := some true,
    dumbwaiterMachinery := some true, appealOrAlternate := some false }

private def panel : Record :=
  { scope with
    machineryInHoistway := some true, unitBasis := some "si",
    panelTopUm := some ⟨2440000, 0⟩, stairPresent := some false, ladderPresent := some false }

#guard [Check.access, .ascent, .ladder, .stairs].all fun k =>
  tag (evaluate k scope) == "missing" &&
  tag (evaluate k { panel with recordRef := some " " }) == "missing" &&
  tag (evaluate k { panel with recordConfirmed := some false }) == "missing" &&
  tag (evaluate k { panel with inventoryConfirmed := none }) == "missing" &&
  tag (evaluate k { panel with dumbwaiterMachinery := none }) == "missing" &&
  tag (evaluate k { panel with dumbwaiterMachinery := some false }) == "outside" &&
  tag (evaluate k { panel with appealOrAlternate := some true }) == "review"

#guard tag (evaluate .access { scope with machineRoomOrOverheadSpace := some false }) == "outside"
#guard tag (evaluate .access { scope with machineRoomOrOverheadSpace := some true }) == "missing"
#guard tag (evaluate .access { scope with
  machineRoomOrOverheadSpace := some true, externalPersonnelAccess := some true }) == "met"
#guard tag (evaluate .access { scope with
  machineRoomOrOverheadSpace := some true, externalPersonnelAccess := some false }) == "failed"

#guard tag (evaluate .ascent { scope with machineryInHoistway := some false }) == "outside"
#guard tag (evaluate .ascent { panel with panelTopUm := none }) == "missing"
#guard tag (evaluate .ascent { panel with panelTopUm := some ⟨1, 2⟩ }) == "missing"
#guard tag (evaluate .ascent { panel with unitBasis := none }) == "missing"
#guard tag (evaluate .ascent { panel with unitBasis := some "unknown" }) == "review"
#guard tag (evaluate .ascent { panel with panelTopUm := some ⟨2439999, 0⟩ }) == "outside"
#guard tag (evaluate .ascent { panel with panelTopUm := some ⟨2439999, 1⟩ }) == "review"
#guard tag (evaluate .ascent panel) == "failed"
#guard tag (evaluate .ascent { panel with panelTopUm := some ⟨2440001, 1⟩ }) == "failed"

private def customary : Record :=
  { panel with unitBasis := some "customary", panelTopUm := some ⟨2438400, 0⟩ }

#guard tag (evaluate .ascent { customary with panelTopUm := some ⟨2438399, 0⟩ }) == "outside"
#guard tag (evaluate .ascent { customary with panelTopUm := some ⟨2438400, 1⟩ }) == "review"
#guard tag (evaluate .ascent customary) == "failed"
#guard tag (evaluate .ascent { customary with unitBasis := some "si" }) == "outside"

private def ladderOnly : Record := { panel with ladderPresent := some true }
private def fixed : Record :=
  { ladderOnly with
    ladderFixed := some true, oregonOshaDesignVerified := some true,
    oregonOshaInstallationVerified := some true }

#guard tag (evaluate .ascent ladderOnly) == "missing"
#guard tag (evaluate .ascent fixed) == "missing"
#guard tag (evaluate .ascent { ladderOnly with ladderPermanent := some false }) == "failed"
#guard tag (evaluate .ascent { ladderOnly with ladderPermanent := some true }) == "met"
#guard tag (evaluate .ascent { ladderOnly with stairPresent := some true, stairPermanent := some true }) == "met"
#guard tag (evaluate .ascent { panel with stairPresent := none, stairPermanent := some true }) == "missing"
#guard tag (evaluate .ladder panel) == "outside"
#guard tag (evaluate .ladder { ladderOnly with ladderPermanent := some true }) == "missing"
#guard tag (evaluate .ladder { ladderOnly with ladderFixed := some false }) == "outside"
#guard tag (evaluate .ladder { fixed with oregonOshaDesignVerified := none }) == "missing"
#guard tag (evaluate .ladder { fixed with oregonOshaInstallationVerified := some false }) == "failed"
#guard tag (evaluate .ladder { fixed with machineryInHoistway := some false }) == "met"
#guard tag (evaluate .stairs panel) == "outside"
#guard tag (evaluate .stairs { scope with stairPresent := some true }) == "missing"
#guard tag (evaluate .stairs { scope with stairPresent := some true, stairsConform := some true }) == "met"
#guard tag (evaluate .stairs { panel with
  panelTopUm := some ⟨1000000, 0⟩, stairPresent := some true, stairsConform := some false }) == "failed"
#guard (fromJson? (α := Record) (toJson fixed)).toOption.map
  (fun r => tag (evaluate .ladder r)) == some "met"

end Tests
end Oregon.Building.Dumbwaiter
