import Oregon.Building.Measurement

/-! 2026 ORSC N1104.4.3 (p. 11), N1116.1 (p. 30) with N1104.3 (p. 11),
    N1104.8.2 and Table N1104.8 (p. 13), and N1113.1 (p. 24). Separate
    decisions for the tested leakage rate, the test, the manufacturer's
    listing and label, the installed sealing and insulating glass
    certification of one fenestration occurrence.

    Rates and absolute errors are thousandths of the published unit:
    milliCfmPerFt2 (0.001 cfm/ft²) or mLPerSPerM2 (0.001 L/s/m²). The record
    selects the published US or SI pair and no conversion enters a decision.
    Blower door results are thousandths of ACH50. -/
namespace Oregon.Building.Fenestration
open Lean Equipment
open Garage (Reading)
open Measurement (Range)

inductive Check where
  | rate | test | listing | sealing | glass
  deriving DecidableEq

inductive Kind where
  | window | skylight | slidingGlassDoor | swingingGlassDoor | swingingDoor | unlisted
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  /-- The occurrence sits in the building thermal envelope. -/
  prescriptive : Option Bool := none
  untestedDoorDefault : Option Bool := none
  thermalEnvelope : Option Bool := none
  /-- "window", "skylight", "slidingGlassDoor" or "swingingDoor". Never
      inferred from an IFC operation type. -/
  product : Option String := none
  /-- A swinging door that is a glass door. Read only for "swingingDoor". -/
  glassDoor : Option Bool := none
  siteBuilt : Option Bool := none
  unitBasis : Option String := none
  rateUnit : Option String := none
  /-- The rate is the result reported by the reviewed test for this product. -/
  rateFromTest : Option Bool := none
  rate : Option Reading := none
  /-- "NFRC 400" or "AAMA/WDMA/CSA 101/I.S.2/A440" as published. -/
  standard : Option String := none
  testCoversProduct : Option Bool := none
  laboratoryAccredited : Option Bool := none
  laboratoryIndependent : Option Bool := none
  /-- Listed by the manufacturer. -/
  listed : Option Bool := none
  /-- Labeled by the manufacturer. -/
  labeled : Option Bool := none
  /-- Exterior joints around the frame and between wall cavity and frame. -/
  jointsSealed : Option Bool := none
  sealingApproved : Option Bool := none
  /-- "table" or "blowerDoor". -/
  airBarrierPath : Option String := none
  /-- Window or door jambs, or the annular space at a skylight. -/
  jambsSealed : Option Bool := none
  cavityInsulated : Option Bool := none
  manufacturerInstalled : Option Bool := none
  blowerConfirmed : Option Bool := none
  blowerMilliAch50 : Option Reading := none
  sealedInsulatingGlass : Option Bool := none
  glassConforms : Option Bool := none
  glassCertified : Option Bool := none
  programAccredited : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def standards : List String := ["NFRC 400", "AAMA/WDMA/CSA 101/I.S.2/A440"]

def kind (product : String) (glassDoor : Option Bool) : Option Kind :=
  if product == "window" then some .window
  else if product == "skylight" then some .skylight
  else if product == "slidingGlassDoor" then some .slidingGlassDoor
  else if product == "swingingDoor" then
    glassDoor.map fun glass => if glass then .swingingGlassDoor else .swingingDoor
  else some .unlisted

def rateUnit (us : Bool) : String := if us then "milliCfmPerFt2" else "mLPerSPerM2"

/-- Lowest and highest published maximum that can govern the product. A
    swinging glass door is named with swinging doors and is also to be
    treated as a window, so both maximums stay open. -/
def ceilings (us : Bool) : Kind → Option (Nat × Nat)
  | .window | .skylight | .slidingGlassDoor => some (if us then (300, 300) else (1500, 1500))
  | .swingingDoor => some (if us then (500, 500) else (2600, 2600))
  | .swingingGlassDoor => some (if us then (300, 500) else (1500, 2600))
  | .unlisted => none

theorem ceilings_ordered (us : Bool) (k : Kind) (lo hi : Nat)
    (h : ceilings us k = some (lo, hi)) : lo ≤ hi := by
  cases us <;> cases k <;> simp [ceilings] at h <;> omega

def rateRanges (k : Kind) (r : Record) : Option (Range × Range) := do
  let us := (← r.unitBasis) == "US"
  guard (r.rateFromTest == some true && r.rateUnit == some (rateUnit us))
  let (lo, hi) ← ceilings us k
  let x ← r.rate
  return (⟨x, rateUnit us, 0, some lo⟩, ⟨x, rateUnit us, 0, some hi⟩)

def decideRate (strict lenient : Range) : Finding :=
  match strict.decideReading, lenient.decideReading with
  | .met _, _ => .met "The entire tested interval meets the lowest applicable maximum."
  | _, .failed _ => .failed "The entire tested interval exceeds the highest applicable maximum."
  | _, .met _ => .review "Resolve whether the window or the swinging door maximum governs this glass door."
  | _, _ => .review "Resolve the measurement uncertainty at the maximum."

theorem rate_sound (strict lenient : Range) (reason : String)
    (h : decideRate strict lenient = .met reason)
    (n : Nat) (hl : strict.reading.low ≤ n) (hh : n ≤ strict.reading.high)
    (upper : Nat) (hu : strict.maximum = some upper) : n ≤ upper := by
  unfold decideRate at h
  split at h
  · rename_i met
    exact (Measurement.interval_sound strict _ met n hl hh).2 upper hu
  all_goals simp at h

/-- One confirmed alternative settles a two-way allowance. -/
def either (a b : Option Bool) : Option Bool :=
  if a == some true || b == some true then some true
  else if a.isSome && b.isSome then some false else none

def jointFields (r : Record) : List (Option Bool × String) :=
  [(r.jointsSealed, "frame joint sealing"), (r.sealingApproved, "approval of the sealing method")]

def tableFields (r : Record) : List (Option Bool × String) :=
  jointFields r ++
    [(r.jambsSealed, "jamb or annular space sealing"),
     (either r.cavityInsulated r.manufacturerInstalled,
      "framing cavity insulation or manufacturer installation")]

def blowerRange (r : Record) : Option Range := do
  guard (r.blowerConfirmed == some true)
  return ⟨← r.blowerMilliAch50, "milliACH50", 0, some 3250⟩

def sealing (k : Kind) (site : Bool) (r : Record) : Option Finding := do
  if site then
    if k == .swingingGlassDoor then
      return .review "Resolve whether the site-built glass door takes the window exception."
    if k != .swingingDoor then
      return .outside "Site-built windows are excepted here. Review the envelope sealing separately."
  let path ← r.airBarrierPath
  if path == "table" then
    assess "The frame joints, jambs and framing cavities are sealed in an approved manner." (tableFields r)
  else if path == "blowerDoor" then
    let joints ← assess "" (jointFields r)
    if joints.value == some 0 then return joints
    match (← blowerRange r).decideReading with
    | .met _ => return .met "The frame joints are sealed and the dwelling test meets the leakage maximum."
    | .failed _ => return .failed "The entire dwelling test interval exceeds the leakage maximum."
    | f => return f
  else return .review "Confirm the air barrier compliance path."

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.prescriptive) then return .review "Verify the elected energy compliance path."
  if !(← r.thermalEnvelope) then
    if k == .sealing then return .outside "This screen covers openings in the building thermal envelope."
    return .review "Confirm whether the fenestration standard reaches an opening outside the thermal envelope."
  if k == .glass then
    if !(← r.sealedInsulatingGlass) then return .outside "No sealed insulating glass unit is recorded."
    return ← assess "The insulating glass conforms and carries an accredited certification."
      [(r.glassConforms, "conformance to the glass standard"), (r.glassCertified, "unit certification"),
       (r.programAccredited, "certification program accreditation")]
  let kd ← kind (← r.product) r.glassDoor
  if kd == .unlisted then return .review "Classify the product among the published fenestration types."
  let site ← r.siteBuilt
  if k == .sealing then return ← sealing kd site r
  if site then return .outside "Site-built windows, skylights and doors are excepted."
  if kd == .swingingDoor then
    if ← r.untestedDoorDefault then return .review "Confirm the scope of the untested door exception."
  match k with
  | .rate =>
    let basis ← r.unitBasis
    if basis != "US" && basis != "SI" then return .review "Select the published unit basis."
    let (strict, lenient) ← rateRanges kd r
    return decideRate strict lenient
  | .test =>
    if !standards.contains (← r.standard) then
      return .review "Confirm the test method against the two published standards."
    assess "An accredited, independent laboratory tested this product to a published standard."
      [(r.testCoversProduct, "test coverage of this product"),
       (r.laboratoryAccredited, "laboratory accreditation"),
       (r.laboratoryIndependent, "laboratory independence")]
  | _ =>
    assess "The manufacturer has listed and labeled the product."
      [(r.listed, "manufacturer listing"), (r.labeled, "manufacturer labeling")]

theorem unconfirmed_record (k : Check) (r : Record) (h : r.recordConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

def metrics (k : Check) (r : Record) : Json :=
  match k with
  | .rate =>
    let ranges := do rateRanges (← kind (← r.product) r.glassDoor) r
    Json.mkObj [("comparison", toJson (ranges.map (·.1))),
      ("contestedMaximum", toJson (ranges.bind fun (strict, lenient) =>
        if strict.maximum == lenient.maximum then none else lenient.maximum))]
  | .sealing =>
    let fields := if r.airBarrierPath == some "table" then tableFields r else jointFields r
    Json.mkObj [("issues", toJson (fields.filterMap fun (v, label) =>
        if v == some false then some label else none)),
      ("comparison", toJson (if r.airBarrierPath == some "blowerDoor" then blowerRange r else none))]
  | _ => Json.mkObj []

/-! Tests. -/
private def base : Record where
  recordRef := some "W-1"
  recordConfirmed := some true
  inventoryConfirmed := some true
  prescriptive := some true
  untestedDoorDefault := some false
  thermalEnvelope := some true
  product := some "window"
  siteBuilt := some false
  unitBasis := some "US"
  rateUnit := some "milliCfmPerFt2"
  rateFromTest := some true
  rate := some ⟨250,10⟩
  standard := some "NFRC 400"
  testCoversProduct := some true
  laboratoryAccredited := some true
  laboratoryIndependent := some true
  listed := some true
  labeled := some true
  jointsSealed := some true
  sealingApproved := some true
  airBarrierPath := some "table"
  jambsSealed := some true
  cavityInsulated := some true
  sealedInsulatingGlass := some true
  glassConforms := some true
  glassCertified := some true
  programAccredited := some true

private def value (k : Check) (r : Record) := (evaluate k r).bind (·.value)
private def isReview : Option Finding → Bool | some (.review _) => true | _ => false
private def isOutside : Option Finding → Bool | some (.outside _) => true | _ => false
private def si : Record := { base with unitBasis := some "SI", rateUnit := some "mLPerSPerM2" }
private def door : Record := { base with product := some "swingingDoor", glassDoor := some false }
private def glassDoor : Record := { door with glassDoor := some true }
private def blower : Record :=
  { base with airBarrierPath := some "blowerDoor", blowerConfirmed := some true,
              blowerMilliAch50 := some ⟨3000,100⟩ }

-- Rate: both published unit pairs, exact boundaries and uncertainty.
#guard value .rate base == some 1
#guard value .rate { base with rate := some ⟨300,0⟩ } == some 1
#guard value .rate { base with rate := some ⟨301,0⟩ } == some 0
#guard isReview (evaluate .rate { base with rate := some ⟨300,1⟩ })
#guard value .rate { base with product := some "skylight", rate := some ⟨301,0⟩ } == some 0
#guard value .rate { base with product := some "slidingGlassDoor", rate := some ⟨300,0⟩ } == some 1
#guard value .rate { si with rate := some ⟨1500,0⟩ } == some 1
#guard value .rate { si with rate := some ⟨1501,0⟩ } == some 0
#guard isReview (evaluate .rate { base with prescriptive := some false })
#guard isReview (evaluate .rate { door with untestedDoorDefault := some true })
#guard (evaluate .rate { door with untestedDoorDefault := none }).isNone
#guard value .rate { door with rate := some ⟨500,0⟩ } == some 1
#guard value .rate { door with rate := some ⟨501,0⟩ } == some 0
#guard value .rate { door with unitBasis := some "SI", rateUnit := some "mLPerSPerM2",
                               rate := some ⟨2600,0⟩ } == some 1
#guard value .rate { door with unitBasis := some "SI", rateUnit := some "mLPerSPerM2",
                               rate := some ⟨2601,0⟩ } == some 0
-- A swinging glass door is decided only where both maximums agree.
#guard value .rate { glassDoor with rate := some ⟨300,0⟩ } == some 1
#guard isReview (evaluate .rate { glassDoor with rate := some ⟨400,0⟩ })
#guard isReview (evaluate .rate { glassDoor with rate := some ⟨500,0⟩ })
#guard value .rate { glassDoor with rate := some ⟨501,0⟩ } == some 0
#guard ((metrics .rate glassDoor).getObjValAs? Nat "contestedMaximum").toOption == some 500
#guard ((metrics .rate base).getObjValAs? Nat "contestedMaximum").toOption == none
-- Units are never converted or inferred.
#guard (evaluate .rate { base with rateUnit := some "mLPerSPerM2" }).isNone
#guard (evaluate .rate { si with rateUnit := some "milliCfmPerFt2" }).isNone
#guard isReview (evaluate .rate { base with unitBasis := some "metric" })
#guard (evaluate .rate { base with rateFromTest := some false }).isNone
#guard (evaluate .rate { base with rate := none }).isNone
-- Scope: site-built exception, envelope, product type.
#guard isOutside (evaluate .rate { base with siteBuilt := some true, rate := some ⟨900,0⟩ })
#guard isOutside (evaluate .test { door with siteBuilt := some true, standard := none })
#guard isOutside (evaluate .listing { base with siteBuilt := some true, listed := some false })
#guard (evaluate .rate { base with siteBuilt := none }).isNone
#guard isReview (evaluate .rate { base with thermalEnvelope := some false })
#guard isOutside (evaluate .sealing { base with thermalEnvelope := some false })
#guard isReview (evaluate .rate { base with product := some "slidingDoor" })
#guard (evaluate .rate { base with product := some "swingingDoor" }).isNone
#guard (evaluate .rate { base with product := none }).isNone
-- Test and listing.
#guard value .test base == some 1
#guard value .test { base with standard := some "AAMA/WDMA/CSA 101/I.S.2/A440" } == some 1
#guard isReview (evaluate .test { base with standard := some "ASTM E283" })
#guard value .test { base with laboratoryIndependent := some false } == some 0
#guard value .test { base with testCoversProduct := some false } == some 0
#guard (evaluate .test { base with laboratoryAccredited := none }).isNone
#guard value .listing base == some 1
#guard value .listing { base with labeled := some false } == some 0
#guard (evaluate .listing { base with listed := none }).isNone
-- Sealing: table path, dwelling test path and the narrower site-built exception.
#guard value .sealing base == some 1
#guard value .sealing { base with cavityInsulated := some false, manufacturerInstalled := some true } == some 1
#guard value .sealing { base with cavityInsulated := some false, manufacturerInstalled := some false } == some 0
#guard (evaluate .sealing { base with cavityInsulated := some false }).isNone
#guard value .sealing { base with sealingApproved := some false } == some 0
#guard value .sealing blower == some 1
#guard value .sealing { blower with blowerMilliAch50 := some ⟨3250,0⟩ } == some 1
#guard value .sealing { blower with blowerMilliAch50 := some ⟨3251,0⟩ } == some 0
#guard isReview (evaluate .sealing { blower with blowerMilliAch50 := some ⟨3250,1⟩ })
#guard value .sealing { blower with jointsSealed := some false } == some 0
#guard (evaluate .sealing { blower with blowerConfirmed := none }).isNone
#guard isReview (evaluate .sealing { base with airBarrierPath := some "other" })
#guard isOutside (evaluate .sealing { base with siteBuilt := some true })
#guard isOutside (evaluate .sealing { base with product := some "skylight", siteBuilt := some true })
#guard isReview (evaluate .sealing { glassDoor with siteBuilt := some true })
#guard value .sealing { door with siteBuilt := some true, jambsSealed := some false } == some 0
#guard ((metrics .sealing { base with jambsSealed := some false }).getObjValAs? (List String)
  "issues").toOption == some ["jamb or annular space sealing"]
-- Insulating glass has no site-built exception.
#guard value .glass { base with siteBuilt := some true } == some 1
#guard value .glass { base with programAccredited := some false } == some 0
#guard isOutside (evaluate .glass { base with sealedInsulatingGlass := some false })
#guard isReview (evaluate .glass { base with thermalEnvelope := some false })
-- Record gate and JSON round trip.
#guard (evaluate .rate {}).isNone
#guard (evaluate .rate { base with inventoryConfirmed := some false }).isNone
#guard (evaluate .listing { base with recordRef := some " " }).isNone
#guard (fromJson? (α := Record) (toJson base)).toOption.map (value .rate) == some (some 1)

end Oregon.Building.Fenestration
