import Oregon.Building.Garage

/-! Oregon BCD, 2024 OBPVSC Table 2-B, effective Oct. 1, 2024, p. 1,
    Part 1 §§2.3.3(a) and 3.3.4(a) (amending 2023 NBIC ANSI/NB 23).
    Ordinary clearance checks for explicitly classified power boilers (§2)
    and heating boilers (§3). Manufacturer instructions, jurisdictional
    alternatives, heating top/side clearances and other Part 1 duties
    remain separate review paths.
    https://www.oregon.gov/bcd/codes-stand/Documents/24obpvsc-table2B.pdf -/
namespace Oregon.Building.BoilerBank
open Lean Equipment
open Garage (Reading)

inductive Check where | powerSide | powerBank | heatingBank | manhole deriving DecidableEq
inductive Basis where | customary | si deriving DecidableEq
inductive Section where | power | heating deriving DecidableEq
inductive OperatingClass where | atOrBelow2000000 | above2000000 deriving DecidableEq

def parseBasis : String → Option Basis | "customary" => some .customary | "si" => some .si | _ => none
def Basis.label : Basis → String | .customary => "customary" | .si => "si"
def parseSection : String → Option Section | "power" => some .power | "heating" => some .heating | _ => none
def parseOperatingClass : String → Option OperatingClass
  | "atOrBelow2000000" => some .atOrBelow2000000 | "above2000000" => some .above2000000 | _ => none
def OperatingClass.label : OperatingClass → String
  | .atOrBelow2000000 => "atOrBelow2000000" | .above2000000 => "above2000000"

/-- One reviewed boiler installation under 2024 OBPVSC Part 1 §2.3.3(a) or
    §3.3.4(a). IFC supplies minimumSideUm, nearestBoilerUm and manholeClearUm.
    Confirm classification, operating Btu band, unit basis, applicability and
    exceptions independently without inferring operating Btu from nameplates. -/
structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  obpvscApplies : Option Bool := none
  applicabilityConfirmed : Option Bool := none
  exceptionsCleared : Option Bool := none
  /-- Explicit section: "power" (Part 1 §2) or "heating" (Part 1 §3). -/
  boilerSection : Option String := none
  /-- Reviewed operating band vs printed 2,000,000 btu: "atOrBelow2000000" or "above2000000". -/
  operatingBtuClass : Option String := none
  manufacturerInstructions : Option Bool := none
  alternateClearance : Option Bool := none
  /-- Explicit published unit basis for dual-unit limits: "customary" or "si". -/
  unitBasis : Option String := none
  inBattery : Option Bool := none
  hasManhole : Option Bool := none
  minimumSideUm : Option Reading := none
  nearestBoilerUm : Option Reading := none
  manholeClearUm : Option Reading := none
  deriving FromJson, ToJson, Inhabited

-- Exact printed limits (25,400 µm/in, 1,000 µm/mm) and printed Btu threshold.
def printedThresholdBtu : Nat := 2000000
def powerSideCustomaryUm : Nat := 36 * 25400
def powerSideSiUm : Nat := 915 * 1000
def batteryMinUm : Nat := 48 * 25400
def manholeCustomaryUm : Nat := 84 * 25400
def manholeSiUm : Nat := 2135 * 1000

def sideLimitUm : Basis → Nat | .customary => powerSideCustomaryUm | .si => powerSideSiUm
def manholeLimitUm : Basis → Nat | .customary => manholeCustomaryUm | .si => manholeSiUm

def atLeast (minUm : Nat) (d : Reading) (label : String) : Finding :=
  if d.high < minUm then .failed s!"The {label} is below the published minimum."
  else if minUm ≤ d.low then .met s!"The {label} meets the published minimum."
  else .review s!"Resolve measurement uncertainty in the {label} at the published limit."

theorem atLeast_sound (minUm : Nat) (d : Reading) (label : String)
    (x : Nat) (hx : d.low ≤ x ∧ x ≤ d.high) :
    ((atLeast minUm d label).value = some 1 → minUm ≤ x) ∧
    ((atLeast minUm d label).value = some 0 → x < minUm) ∧
    (d.low < minUm → minUm ≤ d.high → (atLeast minUm d label).value = none) := by
  unfold atLeast
  repeat' split
  all_goals simp_all [Finding.value] <;> omega

private def requireBasis (r : Record) : Option (Except Finding Basis) := do
  let s ← r.unitBasis
  guard (!s.trimAscii.isEmpty)
  match parseBasis s with
  | some b => return .ok b
  | none => return .error (.review "Select an explicit unitBasis of customary or si.")

private def checkReading (limit : Nat) (reading : Option Reading) (label : String) : Option Finding := do
  -- Contact and overlapping envelopes can yield a zero gap with nonzero error.
  -- Reading.low clips at zero, and a failure still requires a strict upper bound.
  return atLeast limit (← reading) label

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.obpvscApplies) then return .outside "The installation falls outside 2024 OBPVSC Part 1."
  if !(← r.applicabilityConfirmed) then return .review "Confirm 2024 OBPVSC Part 1 applicability to this installation."
  if !(← r.exceptionsCleared) then return .review "Resolve applicable code or statutory exceptions first."
  let secStr ← r.boilerSection; guard (!secStr.trimAscii.isEmpty)
  let some sec := parseSection secStr
    | return .review "Classify the boiler explicitly as power (Section 2) or heating (Section 3)."
  match k, sec with
  | .powerSide, .heating | .powerBank, .heating =>
    return .outside "This check applies to power boilers under Part 1, Section 2."
  | .heatingBank, .power | .manhole, .power =>
    return .outside "This check applies to heating boilers under Part 1, Section 3."
  | _, _ => pure ()
  let opStr ← r.operatingBtuClass; guard (!opStr.trimAscii.isEmpty)
  let some op := parseOperatingClass opStr
    | return .review "Classify operating capacity explicitly against the 2,000,000 btu threshold."
  if ← r.manufacturerInstructions then
    return .review (if op == .above2000000 then
      "The manufacturer's instructions exception applies only up to 2,000,000 btu; review jurisdictional approval."
    else "Review clearance compliance under the manufacturer's instructions route.")
  if ← r.alternateClearance then
    return .review "Review alternative clearances requiring acceptance by the Jurisdiction."
  match k with
  | .powerSide =>
    match ← requireBasis r with
    | .error f => return f
    | .ok b => checkReading (sideLimitUm b) r.minimumSideUm "power boiler side clearance (§2.3.3(a))"
  | .powerBank =>
    if !(← r.inBattery) then return .outside "The power boiler is not operated in battery."
    checkReading batteryMinUm r.nearestBoilerUm "power boiler battery clearance (§2.3.3(a))"
  | .heatingBank =>
    if !(← r.inBattery) then return .outside "The heating boiler is not operated in battery."
    if op == .atOrBelow2000000 then
      return .outside "The 48-inch §3.3.4(a) battery clearance applies only above 2,000,000 btu."
    checkReading batteryMinUm r.nearestBoilerUm "heating boiler battery clearance (§3.3.4(a))"
  | .manhole =>
    if !(← r.hasManhole) then return .outside "The heating boiler does not have a manhole."
    match ← requireBasis r with
    | .error f => return f
    | .ok b => checkReading (manholeLimitUm b) r.manholeClearUm "heating boiler manhole clearance (§3.3.4(a))"

theorem missing_inventory (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

theorem missing_evidence (k : Check) (r : Record)
    (h : r.recordConfirmed ≠ some true ∨ r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by rcases h with h | h <;> simp [evaluate, guard, h]

def metrics (k : Check) (r : Record) : Json :=
  let b := r.unitBasis.bind parseBasis
  let op := r.operatingBtuClass.bind parseOperatingClass
  match k with
  | .powerSide => Json.mkObj [
      ("unitBasis", toJson (b.map Basis.label)), ("minimumSideUm", toJson r.minimumSideUm),
      ("requiredMinUm", toJson (b.map sideLimitUm)), ("customaryMinUm", toJson powerSideCustomaryUm),
      ("siMinUm", toJson powerSideSiUm)]
  | .powerBank | .heatingBank => Json.mkObj [
      ("inBattery", toJson r.inBattery), ("operatingBtuClass", toJson (op.map OperatingClass.label)),
      ("printedThresholdBtu", toJson printedThresholdBtu), ("nearestBoilerUm", toJson r.nearestBoilerUm),
      ("requiredMinUm", toJson batteryMinUm)]
  | .manhole => Json.mkObj [
      ("hasManhole", toJson r.hasManhole), ("unitBasis", toJson (b.map Basis.label)),
      ("manholeClearUm", toJson r.manholeClearUm), ("requiredMinUm", toJson (b.map manholeLimitUm)),
      ("customaryMinUm", toJson manholeCustomaryUm), ("siMinUm", toJson manholeSiUm)]

theorem metrics_ignore_free_strings (k : Check) (r : Record) (ref sec : Option String) :
    metrics k { r with recordRef := ref, boilerSection := sec } = metrics k r := by cases k <;> rfl

theorem metrics_reject_unknown_tags (k : Check) (r : Record) (u op : String)
    (hu : parseBasis u = none) (hop : parseOperatingClass op = none) :
    metrics k { r with unitBasis := some u, operatingBtuClass := some op } =
    metrics k { r with unitBasis := none, operatingBtuClass := none } := by
  cases k <;> simp [metrics, hu, hop]

section Tests

private def tag : Option Finding → String
  | some (.met _) => "met" | some (.failed _) => "failed"
  | some (.review _) => "review" | some (.outside _) => "outside" | none => "missing"

private def common : Record :=
  { recordRef := some "B-1", recordConfirmed := some true, inventoryConfirmed := some true,
    obpvscApplies := some true, applicabilityConfirmed := some true, exceptionsCleared := some true,
    operatingBtuClass := some "above2000000", manufacturerInstructions := some false,
    alternateClearance := some false, unitBasis := some "customary" }

private def powerRec : Record :=
  { common with
    boilerSection := some "power", inBattery := some true,
    minimumSideUm := some ⟨914400, 0⟩, nearestBoilerUm := some ⟨1219200, 0⟩ }

private def heatingRec : Record :=
  { common with
    boilerSection := some "heating", inBattery := some true, hasManhole := some true,
    nearestBoilerUm := some ⟨1219200, 0⟩, manholeClearUm := some ⟨2133600, 0⟩ }

#guard [(Check.powerSide, powerRec), (.powerBank, powerRec),
    (.heatingBank, heatingRec), (.manhole, heatingRec)].all fun (k, r) =>
  tag (evaluate k r) == "met" && tag (evaluate k { r with recordRef := some " " }) == "missing" &&
  tag (evaluate k { r with recordConfirmed := some false }) == "missing" &&
  tag (evaluate k { r with inventoryConfirmed := none }) == "missing" &&
  tag (evaluate k { r with obpvscApplies := some false }) == "outside" &&
  tag (evaluate k { r with applicabilityConfirmed := some false }) == "review" &&
  tag (evaluate k { r with exceptionsCleared := some false }) == "review" &&
  tag (evaluate k { r with boilerSection := some "vessel" }) == "review" &&
  tag (evaluate k { r with operatingBtuClass := some " " }) == "missing" &&
  tag (evaluate k { r with operatingBtuClass := some "other" }) == "review" &&
  tag (evaluate k { r with manufacturerInstructions := some true }) == "review" &&
  tag (evaluate k { r with alternateClearance := some true }) == "review"

#guard tag (evaluate .powerSide heatingRec) == "outside" && tag (evaluate .powerBank heatingRec) == "outside" &&
  tag (evaluate .heatingBank powerRec) == "outside" && tag (evaluate .manhole powerRec) == "outside"
#guard tag (evaluate .powerSide { powerRec with unitBasis := none }) == "missing" &&
  tag (evaluate .powerSide { powerRec with unitBasis := some "metric" }) == "review" &&
  tag (evaluate .powerSide { powerRec with minimumSideUm := some ⟨1, 2⟩ }) == "failed" &&
  tag (evaluate .powerSide { powerRec with minimumSideUm := some ⟨914399, 0⟩ }) == "failed" &&
  tag (evaluate .powerSide { powerRec with minimumSideUm := some ⟨914400, 1⟩ }) == "review" &&
  tag (evaluate .powerSide { powerRec with unitBasis := some "si", minimumSideUm := some ⟨914600, 0⟩ }) == "failed" &&
  tag (evaluate .powerSide { powerRec with unitBasis := some "si", minimumSideUm := some ⟨915000, 0⟩ }) == "met"
#guard tag (evaluate .powerBank { powerRec with inBattery := some false }) == "outside" &&
  tag (evaluate .powerBank { powerRec with unitBasis := none, operatingBtuClass := some "atOrBelow2000000" }) == "met" &&
  tag (evaluate .powerBank { powerRec with nearestBoilerUm := some ⟨1219199, 0⟩ }) == "failed" &&
  tag (evaluate .powerBank { powerRec with nearestBoilerUm := some ⟨1219200, 1⟩ }) == "review" &&
  tag (evaluate .powerBank { powerRec with nearestBoilerUm := some ⟨1, 2⟩ }) == "failed"
#guard tag (evaluate .heatingBank { heatingRec with inBattery := some false }) == "outside" &&
  tag (evaluate .heatingBank { heatingRec with operatingBtuClass := some "atOrBelow2000000" }) == "outside" &&
  tag (evaluate .heatingBank { heatingRec with unitBasis := none }) == "met" &&
  tag (evaluate .heatingBank { heatingRec with nearestBoilerUm := some ⟨1219199, 0⟩ }) == "failed" &&
  tag (evaluate .heatingBank { heatingRec with nearestBoilerUm := some ⟨1219200, 1⟩ }) == "review"
#guard tag (evaluate .manhole { heatingRec with hasManhole := some false }) == "outside" &&
  tag (evaluate .manhole { heatingRec with unitBasis := some " " }) == "missing" &&
  tag (evaluate .manhole { heatingRec with manholeClearUm := some ⟨1, 2⟩ }) == "failed" &&
  tag (evaluate .manhole { heatingRec with unitBasis := some "si", manholeClearUm := some ⟨2134000, 0⟩ }) == "failed" &&
  tag (evaluate .manhole { heatingRec with unitBasis := some "si", manholeClearUm := some ⟨2135000, 0⟩ }) == "met" &&
  tag (evaluate .manhole { heatingRec with manholeClearUm := some ⟨2133600, 1⟩ }) == "review" &&
  tag (evaluate .manhole { heatingRec with operatingBtuClass := some "atOrBelow2000000" }) == "met"
#guard (fromJson? (α := Record) (toJson powerRec)).toOption.map (fun r => tag (evaluate .powerSide r)) == some "met"

end Tests
end Oregon.Building.BoilerBank
