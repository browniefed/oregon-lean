import Oregon.Building.Measurement

/-! Oregon BCD, Codebook Errata, Oregon Structural Specialty Code, 2025 edition,
    last updated June 2, 2026, PDF pp. 2–3 (`25ossc-errata.pdf`, SHA-256
    f7d44a930f2155e2b15f04bd2ac86d1d22849fdd283a0026c2c57c109f80d553).
    Strikeouts and additions were read from the rendered pages.

    Five independent checks on one reviewed record:

    * `assemblyPrimary` — Table 1604.5 footnote c (p. 2). The word "public" is
      struck. Assembly is assigned as the primary occupancy where the combined
      design occupant load of all assembly spaces exceeds 50 percent of the
      building design occupant load, or the aggregate assembly floor area
      exceeds 50 percent of the building area. This is a classification. It
      never yields a failure, and exactly 50 percent does not trigger it.
    * `sfrmThickness` — §1705.15.4.1 (p. 3). One individual SFRM thickness
      against the design thickness. The erratum changes the sampling reference
      to §§1705.15.4.2 through 1705.15.4.9.
    * `ercesBackbone` — §918.4 item 3 (p. 2, renumbered from 918.3). Item 3.3
      is cut back to approved equivalent alternative protection.
    * `ercesConnection` — §918.4 item 4 (p. 2), restored as its own item.
    * `weldInspection` — Table 1705.2 rows 5 and 6 (p. 3). The continuous mark
      is struck for single-pass fillet welds ≤ 5/16 inch and for floor and roof
      deck welds. The periodic mark remains.

    Units. Occupant loads are persons. Areas are mm² and enter only as a ratio.
    Thicknesses and fillet sizes are µm. Fire-resistance ratings are minutes.
    §1705.15.4.1 prints US and SI figures that differ (1 inch and 1/4 inch
    against 25 mm and 6.4 mm), so the record selects one set and no conversion
    enters a decision. The 5/16 inch fillet limit is 7,937.5 µm and is compared
    after doubling.

    Not covered: the risk category that follows from the primary occupancy,
    average SFRM thickness (§1705.15.4), the sampling procedure itself,
    §918.2 listing, §918.3 Form 918, §918.4 items 1 and 2, penetrations
    (§714) and openings (§716) of the rated enclosures, the other rows of
    Table 1705.2, the §1705.2.6 deletion, the special inspection exemptions
    of §1704.2 and every other erratum in the document. -/
namespace Oregon.Building.StructuralErrata
open Lean Equipment
open Garage (Reading)
open Measurement (Range)

inductive Check where
  | assemblyPrimary | sfrmThickness | ercesBackbone | ercesConnection | weldInspection
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  /-- Must be `2025 OSSC`. -/
  edition : Option String := none
  assemblyOccupantLoad : Option Reading := none
  buildingOccupantLoad : Option Reading := none
  assemblyFloorAreaMm2 : Option Reading := none
  buildingAreaMm2 : Option Reading := none
  /-- `US` or `SI`. Selects the published §1705.15.4.1 figures. -/
  unitBasis : Option String := none
  designThicknessUm : Option Reading := none
  individualThicknessUm : Option Reading := none
  astmE605Confirmed : Option Bool := none
  samplingConfirmed : Option Bool := none
  ercesInstalled : Option Bool := none
  fourOrMoreStories : Option Bool := none
  /-- `enclosure` (3.1), `listedCable` (3.2) or `alternative` (3.3). -/
  backboneMethod : Option String := none
  backboneRatingMinutes : Option Reading := none
  alternativeApproved : Option Bool := none
  connectionAlternative : Option Bool := none
  connectionRatingMinutes : Option Reading := none
  specialInspectionRequired : Option Bool := none
  /-- `singlePassFillet` (row 5) or `deckWeld` (row 6). -/
  weldType : Option String := none
  filletSizeUm : Option Reading := none
  periodicInspection : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def editionLabel := "2025 OSSC"

/-! ### Table 1604.5 footnote c -/

inductive Share where
  | exceeds | within | unsettled | inconsistent
  deriving DecidableEq

/-- Whether a part exceeds half of the whole, over both measured intervals. -/
def share (part whole : Reading) : Share :=
  if whole.low == 0 || whole.high < part.low then .inconsistent
  else if whole.high < 2 * part.low then .exceeds
  else if 2 * part.high ≤ whole.low then .within
  else .unsettled

def loadShare (r : Record) : Option Share := do
  return share (← r.assemblyOccupantLoad) (← r.buildingOccupantLoad)

def areaShare (r : Record) : Option Share := do
  return share (← r.assemblyFloorAreaMm2) (← r.buildingAreaMm2)

def assemblyPrimary (r : Record) : Option Finding :=
  if loadShare r == some .inconsistent || areaShare r == some .inconsistent then
    some (.review "The assembly figure exceeds the building total or the building total may be zero.")
  else if loadShare r == some .exceeds || areaShare r == some .exceeds then
    some (.met "Assembly is assigned as the primary occupancy.")
  else match loadShare r, areaShare r with
    | some .within, some .within =>
      some (.outside "Neither assembly share exceeds 50 percent. The footnote assigns no primary occupancy.")
    | some _, some _ => some (.review "Resolve the measurement uncertainty at 50 percent.")
    | _, _ => none

/-! ### §1705.15.4.1 -/

structure Thickness where
  basis : String
  thresholdUm : Nat
  deductionUm : Nat

def thickness : String → Option Thickness
  | "US" => some ⟨"US", 25400, 6350⟩
  | "SI" => some ⟨"SI", 25000, 6400⟩
  | _ => none

def sfrmThickness (r : Record) : Option Finding := do
  let t ← r.unitBasis.bind thickness
  let d ← r.designThicknessUm
  let m ← r.individualThicknessUm
  let e605 ← r.astmE605Confirmed
  let sampled ← r.samplingConfirmed
  if !e605 then
    return .review "Determine the thickness in accordance with ASTM E605 before comparing it."
  if !sampled then
    return .review "Confirm sample selection under Sections 1705.15.4.2 through 1705.15.4.9."
  if d.low == 0 then
    return .review "The design thickness may be zero."
  if t.thresholdUm ≤ d.low then
    if d.high - t.deductionUm ≤ m.low then
      return .met "The individual thickness is within the fixed allowance below the design thickness."
    if m.high < d.low - t.deductionUm then
      return .failed "The individual thickness is below the design thickness less the fixed allowance."
    return .review "Resolve the measurement uncertainty at the minimum allowable thickness."
  if d.high < t.thresholdUm then
    if 3 * d.high ≤ 4 * m.low then
      return .met "The individual thickness is at least 75 percent of the design thickness."
    if 4 * m.high < 3 * d.low then
      return .failed "The individual thickness is below 75 percent of the design thickness."
    return .review "Resolve the measurement uncertainty at the minimum allowable thickness."
  return .review "Resolve which allowance applies to this design thickness."

/-! ### §918.4 items 3 and 4 -/

def requiredMinutes (fourOrMore : Bool) : Nat := if fourOrMore then 120 else 60

def ratingRange (fourOrMore : Bool) (x : Reading) : Range :=
  { reading := x, unit := "min", minimum := requiredMinutes fourOrMore, maximum := none }

def fixedMethod : String → Option String
  | "enclosure" => some "enclosure"
  | "listedCable" => some "listedCable"
  | "alternative" => some "alternative"
  | _ => none

def ercesBackbone (r : Record) : Option Finding := do
  if !(← r.ercesInstalled) then
    return .outside "The record identifies no emergency responder communications enhancement system."
  let four ← r.fourOrMoreStories
  match ← r.backboneMethod with
  | "enclosure" | "listedCable" =>
    return (ratingRange four (← r.backboneRatingMinutes)).decideReading
  | "alternative" =>
    if ← r.alternativeApproved then
      return .met "The record identifies approved equivalent alternative protection."
    return .review "Equivalent alternative protection needs approval."
  | _ => none

def ercesConnection (r : Record) : Option Finding := do
  if !(← r.ercesInstalled) then
    return .outside "The record identifies no emergency responder communications enhancement system."
  let four ← r.fourOrMoreStories
  if ← r.connectionAlternative then
    return .review "Resolve the equivalence of the alternative protection of the connection."
  return (ratingRange four (← r.connectionRatingMinutes)).decideReading

/-! ### Table 1705.2 rows 5 and 6 -/

/-- Twice the 5/16 inch limit in µm. -/
def filletLimitHalfUm := 15875

def fixedWeld : String → Option String
  | "singlePassFillet" => some "singlePassFillet"
  | "deckWeld" => some "deckWeld"
  | _ => none

def weldStandard : String → Option String
  | "singlePassFillet" => some "AWS D1.1"
  | "deckWeld" => some "AWS D1.3"
  | _ => none

def periodic (r : Record) : Option Finding := do
  if ← r.periodicInspection then
    return .met "The record identifies periodic special inspection of this weld."
  return .failed "The record identifies no periodic special inspection of this weld."

def weldInspection (r : Record) : Option Finding := do
  if !(← r.specialInspectionRequired) then
    return .outside "The reviewed record does not require special inspection of this weld."
  match ← r.weldType with
  | "deckWeld" => periodic r
  | "singlePassFillet" =>
    let s ← r.filletSizeUm
    if 2 * s.high ≤ filletLimitHalfUm then periodic r
    else if filletLimitHalfUm < 2 * s.low then
      return .outside "Use the table row for the actual weld."
    else return .review "Resolve the measurement uncertainty at 5/16 inch."
  | _ => none

/-! ### Evaluation -/

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordRef.any (fun s => !s.trimAscii.isEmpty) && r.recordConfirmed == some true &&
    r.inventoryConfirmed == some true)
  if (← r.edition) != editionLabel then
    return .outside "These corrections apply to the 2025 OSSC."
  match k with
  | .assemblyPrimary => assemblyPrimary r
  | .sfrmThickness => sfrmThickness r
  | .ercesBackbone => ercesBackbone r
  | .ercesConnection => ercesConnection r
  | .weldInspection => weldInspection r

/-- Fixed labels and numeric readings only. No unvalidated record text is echoed. -/
def metrics (k : Check) (r : Record) : Json :=
  let edition := r.edition.bind fun s => if s == editionLabel then some editionLabel else none
  let required := r.fourOrMoreStories.map requiredMinutes
  match k with
  | .assemblyPrimary =>
    Json.mkObj [
      ("edition", toJson edition),
      ("assemblyOccupantLoad", toJson r.assemblyOccupantLoad),
      ("buildingOccupantLoad", toJson r.buildingOccupantLoad),
      ("assemblyFloorAreaMm2", toJson r.assemblyFloorAreaMm2),
      ("buildingAreaMm2", toJson r.buildingAreaMm2),
      ("exceedsPercent", toJson 50)
    ]
  | .sfrmThickness =>
    let t := r.unitBasis.bind thickness
    Json.mkObj [
      ("edition", toJson edition),
      ("unitBasis", toJson (t.map (·.basis))),
      ("designThicknessUm", toJson r.designThicknessUm),
      ("individualThicknessUm", toJson r.individualThicknessUm),
      ("thresholdUm", toJson (t.map (·.thresholdUm))),
      ("fixedAllowanceUm", toJson (t.map (·.deductionUm))),
      ("allowancePercentBelowThreshold", toJson 25),
      ("astmE605Confirmed", toJson r.astmE605Confirmed),
      ("samplingConfirmed", toJson r.samplingConfirmed)
    ]
  | .ercesBackbone =>
    Json.mkObj [
      ("edition", toJson edition),
      ("ercesInstalled", toJson r.ercesInstalled),
      ("fourOrMoreStories", toJson r.fourOrMoreStories),
      ("backboneMethod", toJson (r.backboneMethod.bind fixedMethod)),
      ("backboneRatingMinutes", toJson r.backboneRatingMinutes),
      ("minimumRatingMinutes", toJson required),
      ("alternativeApproved", toJson r.alternativeApproved)
    ]
  | .ercesConnection =>
    Json.mkObj [
      ("edition", toJson edition),
      ("ercesInstalled", toJson r.ercesInstalled),
      ("fourOrMoreStories", toJson r.fourOrMoreStories),
      ("connectionAlternative", toJson r.connectionAlternative),
      ("connectionRatingMinutes", toJson r.connectionRatingMinutes),
      ("minimumRatingMinutes", toJson required)
    ]
  | .weldInspection =>
    Json.mkObj [
      ("edition", toJson edition),
      ("specialInspectionRequired", toJson r.specialInspectionRequired),
      ("weldType", toJson (r.weldType.bind fixedWeld)),
      ("referencedStandard", toJson (r.weldType.bind weldStandard)),
      ("filletSizeUm", toJson r.filletSizeUm),
      ("twiceFilletLimitUm", toJson filletLimitHalfUm),
      ("periodicInspection", toJson r.periodicInspection)
    ]

/-! ### Proofs -/

theorem share_exceeds (p w : Reading) (h : share p w = .exceeds)
    (a b : Nat) (ha : p.low ≤ a) (hb : b ≤ w.high) : b < 2 * a := by
  unfold share at h
  split at h
  · contradiction
  split at h
  · omega
  split at h <;> contradiction

theorem share_within (p w : Reading) (h : share p w = .within)
    (a b : Nat) (ha : a ≤ p.high) (hb : w.low ≤ b) : 2 * a ≤ b := by
  unfold share at h
  split at h
  · contradiction
  split at h
  · contradiction
  split at h
  · omega
  · contradiction

/-- The footnote classifies. It never reports a deficiency. -/
theorem assembly_never_failed (r : Record) (reason : String) :
    assemblyPrimary r ≠ some (.failed reason) := by
  unfold assemblyPrimary
  intro h
  split at h
  · simp at h
  split at h
  · simp at h
  split at h <;> simp at h

theorem assembly_met (r : Record) (reason : String)
    (h : assemblyPrimary r = some (.met reason)) :
    loadShare r = some .exceeds ∨ areaShare r = some .exceeds := by
  unfold assemblyPrimary at h
  split at h
  · simp at h
  split at h
  · rename_i cond
    simpa using cond
  split at h <;> simp at h

theorem assembly_outside (r : Record) (reason : String)
    (h : assemblyPrimary r = some (.outside reason)) :
    loadShare r = some .within ∧ areaShare r = some .within := by
  unfold assemblyPrimary at h
  split at h
  · simp at h
  split at h
  · simp at h
  split at h
  · rename_i hl ha
    exact ⟨hl, ha⟩
  · simp at h
  · simp at h

/-- A rated backbone or connection result rests on the whole measured interval. -/
theorem rating_sound (four : Bool) (x : Reading) (reason : String)
    (h : (ratingRange four x).decideReading = .met reason)
    (n : Nat) (hl : x.low ≤ n) (hh : n ≤ x.high) : requiredMinutes four ≤ n :=
  (Measurement.interval_sound (ratingRange four x) reason h n hl hh).1

theorem periodic_met (r : Record) (reason : String)
    (h : periodic r = some (.met reason)) : r.periodicInspection = some true := by
  unfold periodic at h
  cases hp : r.periodicInspection with
  | none => simp [hp] at h
  | some v => cases v <;> simp [hp] at h ⊢

theorem weld_met (r : Record) (reason : String)
    (h : weldInspection r = some (.met reason)) :
    r.specialInspectionRequired = some true ∧ r.periodicInspection = some true := by
  unfold weldInspection at h
  cases hs : r.specialInspectionRequired with
  | none => simp [hs] at h
  | some req =>
    cases req
    · simp [hs] at h
    · refine ⟨rfl, ?_⟩
      cases hw : r.weldType with
      | none => simp [hs, hw] at h
      | some w =>
        simp [hs, hw] at h
        split at h
        · exact periodic_met r reason h
        · cases hf : r.filletSizeUm with
          | none => simp [hf] at h
          | some f =>
            simp [hf] at h
            split at h
            · exact periodic_met r reason h
            · split at h <;> simp at h
        · simp at h

theorem missing_edition (k : Check) (r : Record) (h : r.edition = none) :
    evaluate k r = none := by
  simp [evaluate, h, guard]

theorem missing_record (k : Check) (r : Record) (h : r.recordConfirmed = none) :
    evaluate k r = none := by
  simp [evaluate, h, guard]

/-! ### Examples -/

private def base : Record :=
  { recordRef := some "Synthetic-1", recordConfirmed := some true,
    inventoryConfirmed := some true, edition := some editionLabel }

private def fixed (n : Nat) : Option Reading := some ⟨n, 0⟩

-- Table 1604.5 footnote c. Exactly 50 percent does not trigger.
#guard evaluate .assemblyPrimary { base with
    assemblyOccupantLoad := fixed 301, buildingOccupantLoad := fixed 600,
    assemblyFloorAreaMm2 := fixed 400000000, buildingAreaMm2 := fixed 1000000000 }
  matches some (.met _)
#guard evaluate .assemblyPrimary { base with
    assemblyOccupantLoad := fixed 300, buildingOccupantLoad := fixed 600,
    assemblyFloorAreaMm2 := fixed 500000000, buildingAreaMm2 := fixed 1000000000 }
  matches some (.outside _)
#guard evaluate .assemblyPrimary { base with
    assemblyOccupantLoad := fixed 100, buildingOccupantLoad := fixed 600,
    assemblyFloorAreaMm2 := fixed 500000001, buildingAreaMm2 := fixed 1000000000 }
  matches some (.met _)
#guard evaluate .assemblyPrimary { base with
    assemblyOccupantLoad := fixed 301, buildingOccupantLoad := fixed 600 }
  matches some (.met _)
#guard evaluate .assemblyPrimary { base with
    assemblyOccupantLoad := fixed 300, buildingOccupantLoad := fixed 600 } == none
#guard evaluate .assemblyPrimary { base with
    assemblyOccupantLoad := some ⟨300, 5⟩, buildingOccupantLoad := fixed 600,
    assemblyFloorAreaMm2 := fixed 1, buildingAreaMm2 := fixed 10 }
  matches some (.review _)
#guard evaluate .assemblyPrimary { base with
    assemblyOccupantLoad := fixed 700, buildingOccupantLoad := fixed 600 }
  matches some (.review _)

-- §1705.15.4.1. US: 1 1/2 inch design allows 1 1/4 inch. 3/4 inch allows 9/16 inch.
#guard evaluate .sfrmThickness { base with
    unitBasis := some "US",
    designThicknessUm := fixed 38100, individualThicknessUm := fixed 31750,
    astmE605Confirmed := some true, samplingConfirmed := some true }
  matches some (.met _)
#guard evaluate .sfrmThickness { base with
    unitBasis := some "US",
    designThicknessUm := fixed 38100, individualThicknessUm := fixed 31749,
    astmE605Confirmed := some true, samplingConfirmed := some true }
  matches some (.failed _)
#guard evaluate .sfrmThickness { base with
    unitBasis := some "US",
    designThicknessUm := fixed 19050, individualThicknessUm := fixed 14288,
    astmE605Confirmed := some true, samplingConfirmed := some true }
  matches some (.met _)
#guard evaluate .sfrmThickness { base with
    unitBasis := some "US",
    designThicknessUm := fixed 19050, individualThicknessUm := fixed 14287,
    astmE605Confirmed := some true, samplingConfirmed := some true }
  matches some (.failed _)
-- SI: 25 mm allows 18.6 mm. 24 mm allows 18 mm.
#guard evaluate .sfrmThickness { base with
    unitBasis := some "SI",
    designThicknessUm := fixed 25000, individualThicknessUm := fixed 18600,
    astmE605Confirmed := some true, samplingConfirmed := some true }
  matches some (.met _)
#guard evaluate .sfrmThickness { base with
    unitBasis := some "SI",
    designThicknessUm := fixed 24000, individualThicknessUm := fixed 17999,
    astmE605Confirmed := some true, samplingConfirmed := some true }
  matches some (.failed _)
#guard evaluate .sfrmThickness { base with
    unitBasis := some "SI",
    designThicknessUm := fixed 25000, individualThicknessUm := some ⟨18600, 100⟩,
    astmE605Confirmed := some true, samplingConfirmed := some true }
  matches some (.review _)
#guard evaluate .sfrmThickness { base with
    unitBasis := some "SI",
    designThicknessUm := fixed 25000, individualThicknessUm := fixed 10000,
    astmE605Confirmed := some true, samplingConfirmed := some false }
  matches some (.review _)
#guard evaluate .sfrmThickness { base with
    unitBasis := some "mm",
    designThicknessUm := fixed 25000, individualThicknessUm := fixed 25000,
    astmE605Confirmed := some true, samplingConfirmed := some true } == none

-- §918.4 items 3 and 4.
#guard evaluate .ercesBackbone { base with
    ercesInstalled := some true,
    fourOrMoreStories := some true, backboneMethod := some "enclosure",
    backboneRatingMinutes := fixed 120 }
  matches some (.met _)
#guard evaluate .ercesBackbone { base with
    ercesInstalled := some true,
    fourOrMoreStories := some true, backboneMethod := some "listedCable",
    backboneRatingMinutes := fixed 60 }
  matches some (.failed _)
#guard evaluate .ercesBackbone { base with
    ercesInstalled := some true,
    fourOrMoreStories := some false, backboneMethod := some "listedCable",
    backboneRatingMinutes := fixed 60 }
  matches some (.met _)
#guard evaluate .ercesBackbone { base with
    ercesInstalled := some true,
    fourOrMoreStories := some true, backboneMethod := some "alternative",
    alternativeApproved := some true }
  matches some (.met _)
#guard evaluate .ercesBackbone { base with
    ercesInstalled := some true,
    fourOrMoreStories := some true, backboneMethod := some "alternative",
    alternativeApproved := some false }
  matches some (.review _)
#guard evaluate .ercesBackbone { base with ercesInstalled := some false }
  matches some (.outside _)
#guard evaluate .ercesConnection { base with
    ercesInstalled := some true,
    fourOrMoreStories := some false, connectionAlternative := some false,
    connectionRatingMinutes := fixed 60 }
  matches some (.met _)
#guard evaluate .ercesConnection { base with
    ercesInstalled := some true,
    fourOrMoreStories := some true, connectionAlternative := some false,
    connectionRatingMinutes := fixed 90 }
  matches some (.failed _)
#guard evaluate .ercesConnection { base with
    ercesInstalled := some true,
    fourOrMoreStories := some true, connectionAlternative := some true }
  matches some (.review _)

-- Table 1705.2 rows 5 and 6. 5/16 inch is 7,937.5 µm.
#guard evaluate .weldInspection { base with
    specialInspectionRequired := some true,
    weldType := some "singlePassFillet", filletSizeUm := fixed 7937,
    periodicInspection := some true }
  matches some (.met _)
#guard evaluate .weldInspection { base with
    specialInspectionRequired := some true,
    weldType := some "singlePassFillet", filletSizeUm := fixed 6350,
    periodicInspection := some false }
  matches some (.failed _)
#guard evaluate .weldInspection { base with
    specialInspectionRequired := some true,
    weldType := some "singlePassFillet", filletSizeUm := fixed 9525,
    periodicInspection := some false }
  matches some (.outside _)
#guard evaluate .weldInspection { base with
    specialInspectionRequired := some true,
    weldType := some "singlePassFillet", filletSizeUm := some ⟨7937, 10⟩,
    periodicInspection := some true }
  matches some (.review _)
#guard evaluate .weldInspection { base with
    specialInspectionRequired := some true,
    weldType := some "deckWeld", periodicInspection := some true }
  matches some (.met _)
#guard evaluate .weldInspection { base with
    specialInspectionRequired := some true,
    weldType := some "deckWeld", periodicInspection := some false }
  matches some (.failed _)
#guard evaluate .weldInspection { base with specialInspectionRequired := some false }
  matches some (.outside _)

-- Record gates.
#guard evaluate .weldInspection { base with edition := some "2022 OSSC" } matches some (.outside _)
#guard evaluate .weldInspection { base with
    recordRef := some "  ", weldType := some "deckWeld",
    specialInspectionRequired := some true, periodicInspection := some true } == none
#guard evaluate .assemblyPrimary {} == none
#guard (metrics .ercesBackbone { base with
    fourOrMoreStories := some true,
    backboneMethod := some "<script>" }).compress ==
  "{\"alternativeApproved\":null,\"backboneMethod\":null,\"backboneRatingMinutes\":null,\"edition\":\"2025 OSSC\",\"ercesInstalled\":null,\"fourOrMoreStories\":true,\"minimumRatingMinutes\":120}"

end Oregon.Building.StructuralErrata
