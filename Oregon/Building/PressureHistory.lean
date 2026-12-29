import Oregon.Building.Garage

/-! Oregon BCD, 2024 OBPVSC Table 2-B, p. 2. Part 2 §§1.7, 2.3.6.11(b)(1),
    4.2.1(c) and Part 3 §3.4.1. These checks cover a reviewed boiler or
    pressure vessel. The underlying 2023 NBIC review remains independent.
    https://www.oregon.gov/bcd/codes-stand/Documents/24obpvsc-table2B.pdf -/
namespace Oregon.Building.PressureHistory
open Lean Equipment
open Garage (Reading)

inductive Check where
  | scrap | cycles | remote | alteration | rerating
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  appealOrAlternate : Option Bool := none
  /-- IFC equipment classification, boiler or vessel. Pressures use thousandths of psi. -/
  equipmentKind : Option String := none
  previousMawpMilliPsi : Option Reading := none
  revisedMawpMilliPsi : Option Reading := none
  inspectionPressureMilliPsi : Option Reading := none
  scrapped : Option Bool := none
  /-- The code mark is the item's code nameplate or stamping. -/
  codeMarkDefaced : Option Bool := none
  codeMarkClearlyMarked : Option Bool := none
  codeMarkRetained : Option Bool := none
  /-- Review confirms the pressure basis for §2.3.6.11 independently of MAWP. -/
  inspectionPressureBasisConfirmed : Option Bool := none
  fixedCycleDesign : Option Bool := none
  cycleRecordsKept : Option Bool := none
  inspectorVerifiedCycleRecords : Option Bool := none
  remoteVisualUsed : Option Bool := none
  ownerAgreed : Option Bool := none
  inspectorAcceptedProcess : Option Bool := none
  jurisdictionAcceptanceRequired : Option Bool := none
  jurisdictionAcceptedProcess : Option Bool := none
  /-- Inspector acceptance covers the results from every device used. -/
  inspectorAcceptedEquipmentResults : Option Bool := none
  treatedAsAlteration : Option Bool := none
  /-- Independent determination of conformity with NBIC Part 3 §3.4. -/
  nbicPart3Section34Verified : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def cycleThresholdMilliPsi : Nat := 10000 * 1000

def highPressure (p : Reading) : Option Bool :=
  if cycleThresholdMilliPsi ≤ p.low then some true
  else if p.high < cycleThresholdMilliPsi then some false
  else none

theorem highPressure_sound (p : Reading) (x : Nat) (hx : p.low ≤ x ∧ x ≤ p.high) :
    (highPressure p = some true → 10000000 ≤ x) ∧
    (highPressure p = some false → x < 10000000) ∧
    (highPressure p = none ↔ p.low < 10000000 ∧ 10000000 ≤ p.high) := by
  unfold highPressure cycleThresholdMilliPsi
  repeat' split
  all_goals simp_all <;> omega

theorem highPressure_exact (x : Nat) :
    highPressure ⟨x, 0⟩ = some true ↔ 10000000 ≤ x := by
  by_cases h : 10000000 ≤ x
  · simp [highPressure, cycleThresholdMilliPsi, Reading.low, h]
  · simp [highPressure, cycleThresholdMilliPsi, Reading.low, Reading.high, h, Nat.lt_of_not_le h]

/-- Equality is outside de-rating. A possible decrease alongside a possible
    unchanged or higher rating requires review. -/
def decrease (previous revised : Reading) : Option Bool :=
  if revised.high < previous.low then some true
  else if previous.high ≤ revised.low then some false
  else none

theorem decrease_sound (previous revised : Reading) (x y : Nat)
    (hx : previous.low ≤ x ∧ x ≤ previous.high) (hy : revised.low ≤ y ∧ y ≤ revised.high) :
    (decrease previous revised = some true → y < x) ∧
    (decrease previous revised = some false → x ≤ y) ∧
    (decrease previous revised = none ↔
      previous.low ≤ revised.high ∧ revised.low < previous.high) := by
  unfold decrease
  repeat' split
  all_goals simp_all <;> omega

theorem decrease_exact (x y : Nat) :
    decrease ⟨x, 0⟩ ⟨y, 0⟩ = some true ↔ y < x := by
  by_cases h : y < x
  · simp [decrease, Reading.low, Reading.high, h]
  · simp [decrease, Reading.low, Reading.high, h, Nat.le_of_not_lt h]

def scrapMark (r : Record) : Option Bool :=
  match r.codeMarkDefaced, r.codeMarkClearlyMarked with
  | some true, _ | _, some true => some true
  | some false, some false => some false
  | _, _ => none

private def remoteInspection (r : Record) : Option Finding := do
  if !(← r.remoteVisualUsed) then return .outside "The inspection used no remote visual method."
  let owner ← r.ownerAgreed
  let inspector ← r.inspectorAcceptedProcess
  let jurisdiction ← if ← r.jurisdictionAcceptanceRequired then r.jurisdictionAcceptedProcess
                      else some true
  if !(owner && inspector && jurisdiction) then
    return .review "Review whether the remote method can be used given the recorded process decisions."
  assess "The remote process has the necessary agreement and acceptance. The inspector accepted all equipment results."
    [(r.inspectorAcceptedEquipmentResults, "inspector acceptance of results from all remote inspection equipment")]

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  let kind ← r.equipmentKind
  guard (!kind.trimAscii.isEmpty)
  if kind != "boiler" && kind != "vessel" then
    return .review "Confirm the equipment classification as a boiler or pressure vessel."
  if ← r.appealOrAlternate then return .review "Review the appeal or alternate arrangement."
  match k with
  | .scrap =>
    if !(← r.scrapped) then return .outside "The item has not been scrapped."
    assess "The code identification remains in place and indicates scrapping."
      [(scrapMark r, "defacement or clear marking of the code identification"),
       (r.codeMarkRetained, "retention of the code identification in place for traceability")]
  | .cycles =>
    if kind != "vessel" then return .outside "The cycle record check covers pressure vessels."
    if !(← r.fixedCycleDesign) then return .outside "The design specifies no fixed cycle count."
    guard (r.inspectionPressureBasisConfirmed == some true)
    let p ← r.inspectionPressureMilliPsi
    guard (p.error < p.value)
    match highPressure p with
    | none => return .review "Resolve the inspection pressure uncertainty at 10,000 psi."
    | some false => return .outside "The reviewed inspection pressure is below 10,000 psi."
    | some true =>
      assess "Cycle records are maintained and the inspector verified this during inspection."
        [(r.cycleRecordsKept, "cycle record keeping"),
         (r.inspectorVerifiedCycleRecords, "inspector verification of cycle record keeping")]
  | .remote => remoteInspection r
  | .alteration | .rerating =>
    let previous ← r.previousMawpMilliPsi
    let revised ← r.revisedMawpMilliPsi
    guard (previous.error < previous.value && revised.error < revised.value)
    match decrease previous revised with
    | none => return .review "Resolve the MAWP intervals to determine whether the rating decreased."
    | some false => return .outside "The revised MAWP equals or exceeds the previous MAWP."
    | some true =>
      if k == .alteration then
        assess "The reviewer classified the MAWP reduction as an alteration."
          [(r.treatedAsAlteration, "classification of the MAWP reduction as an alteration")]
      else
        assess "Independent review confirmed that the MAWP reduction conforms to NBIC Part 3 §3.4."
          [(r.nbicPart3Section34Verified, "conformity of the MAWP reduction with NBIC Part 3 §3.4")]

theorem missing_record (k : Check) (r : Record) (h : r.recordConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

theorem missing_inventory (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

theorem missing_reference (k : Check) (r : Record) (h : r.recordRef = none) :
    evaluate k r = none := by simp [evaluate, guard, h]

theorem missing_kind (k : Check) (r : Record) (h : r.equipmentKind = none) :
    evaluate k r = none := by simp [evaluate, guard, h]

theorem missing_inspection_basis (r : Record) (hv : r.equipmentKind = some "vessel")
    (ha : r.appealOrAlternate = some false) (hd : r.fixedCycleDesign = some true)
    (h : r.inspectionPressureBasisConfirmed ≠ some true) : evaluate .cycles r = none := by
  simp [evaluate, guard, hv, ha, hd, h]

theorem cycles_ignore_mawp (r : Record) (a b : Option Reading) :
    evaluate .cycles { r with previousMawpMilliPsi := a, revisedMawpMilliPsi := b } =
      evaluate .cycles r := rfl

theorem independent_review (r : Record) (v : Option Bool) :
    evaluate .rerating { r with treatedAsAlteration := v } = evaluate .rerating r ∧
    evaluate .alteration { r with nbicPart3Section34Verified := v } = evaluate .alteration r :=
  ⟨rfl, rfl⟩

def metrics (k : Check) (r : Record) : Json :=
  match k with
  | .scrap => Json.mkObj [("scrapped", toJson r.scrapped),
      ("codeMarkDefaced", toJson r.codeMarkDefaced), ("codeMarkClearlyMarked", toJson r.codeMarkClearlyMarked),
      ("codeMarkRetained", toJson r.codeMarkRetained)]
  | .cycles => Json.mkObj [("inspectionPressureMilliPsi", toJson r.inspectionPressureMilliPsi),
      ("cycleThresholdMilliPsi", toJson cycleThresholdMilliPsi),
      ("inspectionPressureBasisConfirmed", toJson r.inspectionPressureBasisConfirmed),
      ("fixedCycleDesign", toJson r.fixedCycleDesign), ("cycleRecordsKept", toJson r.cycleRecordsKept),
      ("inspectorVerifiedCycleRecords", toJson r.inspectorVerifiedCycleRecords)]
  | .remote => Json.mkObj [("remoteVisualUsed", toJson r.remoteVisualUsed),
      ("ownerAgreed", toJson r.ownerAgreed), ("inspectorAcceptedProcess", toJson r.inspectorAcceptedProcess),
      ("jurisdictionAcceptanceRequired", toJson r.jurisdictionAcceptanceRequired),
      ("jurisdictionAcceptedProcess", toJson r.jurisdictionAcceptedProcess),
      ("inspectorAcceptedEquipmentResults", toJson r.inspectorAcceptedEquipmentResults)]
  | .alteration | .rerating =>
    Json.mkObj [("previousMawpMilliPsi", toJson r.previousMawpMilliPsi),
      ("revisedMawpMilliPsi", toJson r.revisedMawpMilliPsi),
      if k == .alteration then ("treatedAsAlteration", toJson r.treatedAsAlteration)
      else ("nbicPart3Section34Verified", toJson r.nbicPart3Section34Verified)]

theorem metrics_ignore_strings (k : Check) (r : Record) (ref kind : Option String) :
    metrics k { r with recordRef := ref, equipmentKind := kind } = metrics k r := rfl

section Tests

private def vessel : Record :=
  { recordRef := some "V-1", recordConfirmed := some true, inventoryConfirmed := some true,
    appealOrAlternate := some false, equipmentKind := some "vessel",
    previousMawpMilliPsi := some ⟨12000000, 0⟩, revisedMawpMilliPsi := some ⟨11999999, 0⟩,
    inspectionPressureMilliPsi := some ⟨10000000, 0⟩, inspectionPressureBasisConfirmed := some true,
    scrapped := some true, codeMarkDefaced := some true, codeMarkRetained := some true,
    fixedCycleDesign := some true, cycleRecordsKept := some true, inspectorVerifiedCycleRecords := some true,
    remoteVisualUsed := some true, ownerAgreed := some true, inspectorAcceptedProcess := some true,
    jurisdictionAcceptanceRequired := some false, inspectorAcceptedEquipmentResults := some true,
    treatedAsAlteration := some true, nbicPart3Section34Verified := some true }

private def boiler : Record := { vessel with equipmentKind := some "boiler" }

private def tag (k : Check) (r : Record) : String :=
  match evaluate k r with
  | some (.met _) => "met" | some (.failed _) => "failed"
  | some (.review _) => "review" | some (.outside _) => "outside" | none => "missing"

#guard [Check.scrap, .cycles, .remote, .alteration, .rerating].all fun k =>
  tag k vessel == "met" && tag k { vessel with recordRef := some " " } == "missing" &&
  tag k { vessel with recordConfirmed := some false } == "missing" &&
  tag k { vessel with inventoryConfirmed := none } == "missing" &&
  tag k { vessel with equipmentKind := none } == "missing" &&
  tag k { vessel with equipmentKind := some "other" } == "review" &&
  tag k { vessel with appealOrAlternate := none } == "missing" &&
  tag k { vessel with appealOrAlternate := some true } == "review"

private def required (k : Check) (setField : Option Bool → Record) : Bool :=
  tag k (setField none) == "missing" && tag k (setField (some false)) == "failed"

#guard tag .scrap { vessel with scrapped := some false } == "outside"
#guard tag .scrap { boiler with codeMarkDefaced := none, codeMarkClearlyMarked := some true } == "met"
#guard tag .scrap { vessel with codeMarkDefaced := some false } == "missing"
#guard tag .scrap { vessel with codeMarkDefaced := some false, codeMarkClearlyMarked := some false } == "failed"
#guard required .scrap fun v => { vessel with codeMarkRetained := v }

#guard tag .cycles boiler == "outside"
#guard tag .cycles { vessel with fixedCycleDesign := some false } == "outside"
#guard tag .cycles { vessel with inspectionPressureBasisConfirmed := some false } == "missing"
#guard tag .cycles { vessel with inspectionPressureMilliPsi := none } == "missing"
#guard tag .cycles { vessel with inspectionPressureMilliPsi := some ⟨0, 0⟩ } == "missing"
#guard tag .cycles { vessel with inspectionPressureMilliPsi := some ⟨1, 2⟩ } == "missing"
#guard tag .cycles { vessel with inspectionPressureMilliPsi := some ⟨9999999, 0⟩ } == "outside"
#guard tag .cycles { vessel with inspectionPressureMilliPsi := some ⟨9999999, 1⟩ } == "review"
#guard tag .cycles { vessel with inspectionPressureMilliPsi := some ⟨10000001, 1⟩ } == "met"
#guard required .cycles fun v => { vessel with cycleRecordsKept := v }
#guard required .cycles fun v => { vessel with inspectorVerifiedCycleRecords := v }

private def localReview : Record := { boiler with jurisdictionAcceptanceRequired := some true }

#guard tag .remote { vessel with remoteVisualUsed := some false } == "outside"
#guard tag .remote { vessel with ownerAgreed := none } == "missing"
#guard tag .remote { vessel with ownerAgreed := some false } == "review"
#guard tag .remote { vessel with inspectorAcceptedProcess := some false } == "review"
#guard tag .remote { vessel with jurisdictionAcceptanceRequired := none } == "missing"
#guard tag .remote localReview == "missing"
#guard tag .remote { localReview with jurisdictionAcceptedProcess := some false } == "review"
#guard tag .remote { localReview with jurisdictionAcceptedProcess := some true } == "met"
#guard required .remote fun v => { vessel with inspectorAcceptedEquipmentResults := v }

#guard [Check.alteration, .rerating].all fun k =>
  tag k boiler == "met" && tag k { vessel with previousMawpMilliPsi := none } == "missing" &&
  tag k { vessel with revisedMawpMilliPsi := none } == "missing" &&
  tag k { vessel with previousMawpMilliPsi := some ⟨1, 1⟩ } == "missing" &&
  tag k { vessel with revisedMawpMilliPsi := some ⟨1, 2⟩ } == "missing" &&
  tag k { vessel with revisedMawpMilliPsi := some ⟨12000000, 0⟩ } == "outside" &&
  tag k { vessel with revisedMawpMilliPsi := some ⟨12000001, 1⟩ } == "outside" &&
  tag k { vessel with previousMawpMilliPsi := some ⟨12000000, 1⟩ } == "review" &&
  tag k { vessel with revisedMawpMilliPsi := some ⟨11999999, 1⟩ } == "review" &&
  tag k { vessel with
    previousMawpMilliPsi := some ⟨12000000, 1⟩, revisedMawpMilliPsi := some ⟨11999997, 1⟩ } == "met"
#guard required .alteration fun v => { vessel with treatedAsAlteration := v }
#guard required .rerating fun v => { vessel with nbicPart3Section34Verified := v }
#guard (fromJson? (α := Record) (toJson vessel)).toOption.map (tag .rerating) == some "met"

end Tests
end Oregon.Building.PressureHistory
