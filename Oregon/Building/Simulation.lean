import Oregon.Building.Garage
import Oregon.Building.Equipment

/-! 2026 ORSC Chapter 11, N1110 (PDF pp. 18–24). Selected findings for one
    new dwelling using simulation. The parent supplies the edition and scope.
    Inputs are reviewed simulation outputs and attestations. No model is run
    here and no single finding establishes compliance with the whole path. -/
namespace Oregon.Building.Simulation
open Lean Equipment
open Garage (Reading)

inductive Check where
  | performance | envelope | software | inputs | vendorTesting | permitReport | occupancyReport
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  simulationPath : Option Bool := none
  newDwelling : Option Bool := none
  /-- N1110.1–.2, pp. 18–19. "cost" in US cents, or "site" / "source"
      in Btu or Btu per ft² of conditioned floor area. Both readings and
      their absolute errors use the same annual basis and unit. -/
  annualBasis : Option String := none
  annualUnit : Option String := none
  proposedAnnual : Option Reading := none
  referenceAnnual : Option Reading := none
  /-- Matched runs for this dwelling and its standard reference, using
      only HVAC and service water heating, on the declared annual basis. -/
  annualPairVerified : Option Bool := none
  /-- "bcd" for Oregon BCD residential prices, "approved" for a reviewed
      alternative approved for this calculation. -/
  priceSource : Option String := none
  timeOfUseRequired : Option Bool := none
  timeOfUseApplied : Option Bool := none
  /-- Reviewer checked each applicable fuel multiplier in both runs. -/
  sourceFactorsVerified : Option Bool := none
  /-- N1110.2 item 2, p. 18. Thousandths of Btu/h-F or W/K. The reference
      is unscaled and uses Table N1102.3(1), Equation 11-1 and N1104.1. -/
  uaUnit : Option String := none
  proposedMilliUa : Option Reading := none
  referenceMilliUa : Option Reading := none
  uaPairVerified : Option Bool := none
  /-- N1110.5.1 and N1110.6, pp. 19, 23. Approval covers this application.
      Selected capabilities from N1110.6.1 items 1–4. -/
  softwareApproved : Option Bool := none
  annualDifferencesCovered : Option Bool := none
  generatesBothDesigns : Option Bool := none
  referenceSizing : Option Bool := none
  hourlyYear : Option Bool := none
  hourlyHvac : Option Bool := none
  /-- N1110.5.3, p. 23. Inputs outside N1104–N1108 and N1110. -/
  supplementalInputs : Option Bool := none
  inputSourcesApproved : Option Bool := none
  /-- N1110.6.2, p. 23. Vendor testing to ASHRAE 140 Class II Tier 1
      before approval and public disclosures for each tested version. -/
  vendorTested : Option Bool := none
  resultsPublished : Option Bool := none
  filesPublished : Option Bool := none
  modelerReportsPublished : Option Bool := none
  /-- N1110.4 and N1110.6.4.1–.2, pp. 19, 23–24. One report per record. -/
  reportStage : Option String := none
  siteIdentified : Option Bool := none
  analystNamed : Option Bool := none
  toolVersioned : Option Bool := none
  siteSpecific : Option Bool := none
  worstCase : Option Bool := none
  inputsDocumented : Option Bool := none
  /-- Stage-specific N1110.2 certificate including insulation, leakage
      assumptions or results, and equipment types and efficiencies. -/
  featuresCertified : Option Bool := none
  renewable : Option Bool := none
  renewableReported : Option Bool := none
  analystStatement : Option Bool := none
  asBuiltInputs : Option Bool := none
  inspectionConfirmed : Option Bool := none
  deriving FromJson, ToJson, Inhabited

/-- Compare independent closed intervals without rounding the allowance. -/
def withinPercent (p q : Reading) (percent : Nat) : Option Bool :=
  if p.high * 100 ≤ q.low * percent then some true
  else if q.high * percent < p.low * 100 then some false else none

theorem met_bound (p q : Reading) (percent : Nat)
    (h : withinPercent p q percent = some true)
    (x y : Nat) (hx : x ≤ p.high) (hy : q.low ≤ y) : x * 100 ≤ y * percent := by
  unfold withinPercent at h
  split at h
  · rename_i limit
    exact Nat.le_trans (Nat.mul_le_mul_right _ hx) (Nat.le_trans limit (Nat.mul_le_mul_right _ hy))
  · split at h <;> contradiction

theorem failed_bound (p q : Reading) (percent : Nat)
    (h : withinPercent p q percent = some false)
    (x y : Nat) (hx : p.low ≤ x) (hy : y ≤ q.high) : y * percent < x * 100 := by
  unfold withinPercent at h
  split at h
  · contradiction
  · split at h
    · rename_i limit
      exact Nat.lt_of_le_of_lt (Nat.mul_le_mul_right _ hy)
        (Nat.lt_of_lt_of_le limit (Nat.mul_le_mul_right _ hx))
    · contradiction

/-- N1110.2 item 3 and exceptions 1–2. The exceptions change the quantity
    compared while retaining the same percentage. -/
def basisVerified (r : Record) : Option Bool := do
  let unit ← r.annualUnit
  match ← r.annualBasis with
  | "cost" =>
    guard (unit == "USD-cent")
    let source ← r.priceSource
    let required ← r.timeOfUseRequired
    let applied ← if required then r.timeOfUseApplied else some true
    return (source == "bcd" || source == "approved") && applied
  | "site" | "source" =>
    guard (unit == "Btu" || unit == "Btu/ft2")
    if r.annualBasis == some "source" then r.sourceFactorsVerified else some true
  | _ => none

def performance (r : Record) : Option Finding := do
  let p ← r.proposedAnnual
  let q ← r.referenceAnnual
  guard (q.low > 0)
  let pair ← r.annualPairVerified
  let basis ← basisVerified r
  if !(pair && basis) then
    return .review "Verify the annual model pair and the applicable pricing or source factors."
  match withinPercent p q 85 with
  | some true => return .met "The annual result is at most 85% of the reference across both intervals."
  | some false => return .failed "The annual result exceeds 85% of the reference across both intervals."
  | none => return .review "Resolve uncertainty at the 85% annual limit."

def envelope (r : Record) : Option Finding := do
  let unit ← r.uaUnit
  guard (unit == "Btu/h-F" || unit == "W/K")
  let p ← r.proposedMilliUa
  let q ← r.referenceMilliUa
  guard (q.low > 0)
  if !(← r.uaPairVerified) then
    return .review "Verify both envelope calculations and the unscaled prescriptive reference."
  match withinPercent p q 110 with
  | some true => return .met "The proposed envelope UA is within 110% of the reference."
  | some false => return .failed "The proposed envelope UA exceeds 110% of the reference."
  | none => return .review "Resolve uncertainty at the 110% envelope limit."

def fields (k : Check) (r : Record) : Option (List (Option Bool × String)) := do
  match k with
  | .software =>
    return [(r.softwareApproved, "approval for this use"),
            (r.annualDifferencesCovered, "annual modeling of all differing elements"),
            (r.generatesBothDesigns, "generation of both designs"),
            (r.referenceSizing, "single-zone reference sizing under M1401.3"),
            (r.hourlyYear, "8,760 hourly calculations"),
            (r.hourlyHvac, "hourly temperature and part-load effects on HVAC")]
  | .inputs =>
    if !(← r.supplementalInputs) then return []
    return [(r.inputSourcesApproved, "approval of supplemental input sources")]
  | .vendorTesting =>
    return [(r.vendorTested, "vendor testing before approval"),
            (r.resultsPublished, "public test results"), (r.filesPublished, "public test inputs"),
            (r.modelerReportsPublished, "public Annex A2 modeler reports")]
  | .permitReport | .occupancyReport =>
    let installed ← r.renewable
    let specific ← r.siteSpecific
    let shared := [(r.siteIdentified, "site identification"), (r.analystNamed, "analyst"),
                   (r.toolVersioned, "software name and version"),
                   (r.featuresCertified, "stage-specific compliance certificate and energy features"),
                   (if installed then r.renewableReported else some true, "renewable type and output size")]
    if k == .permitReport then
      return shared ++ [(r.inputsDocumented, "inputs for both designs"),
                        (if specific then some true else r.worstCase, "worst-case orientation and configuration")]
    return shared ++ [(some specific, "site-specific analysis"),
                      (r.analystStatement, "named analyst's as-built compliance statement"),
                      (r.asBuiltInputs, "confirmed installed features in the final simulation"),
                      (r.inspectionConfirmed, "inspection basis for final certification")]
  | _ => none

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.simulationPath) then return .outside "Another energy compliance path was elected."
  if !(← r.newDwelling) then return .outside "Simulation under N1110 is limited to new dwellings."
  match k with
  | .performance => performance r
  | .envelope => envelope r
  | .software => assess "The tool has approval and the selected modeling capabilities." (← fields k r)
  | .inputs =>
    let required ← fields k r
    if required.isEmpty then return .outside "The simulation uses no supplemental inputs."
    assess "Approved sources cover the supplemental inputs." required
  | .vendorTesting =>
    assess "The vendor testing and public disclosures are documented." (← fields k r)
  | .permitReport | .occupancyReport =>
    let stage ← r.reportStage
    guard (stage == "permit" || stage == "occupancy")
    if (stage == "occupancy") != (k == .occupancyReport) then
      return .outside "This report belongs to the other submittal stage."
    assess "The report covers the selected requirements for this stage." (← fields k r)

theorem unconfirmed (k : Check) (r : Record) (h : r.recordConfirmed = none) :
    evaluate k r = none := by
  simp [evaluate, h, guard]

def metrics (k : Check) (r : Record) : Json :=
  match k with
  | .performance =>
    Json.mkObj [("annualBasis", toJson r.annualBasis), ("annualUnit", toJson r.annualUnit),
                ("proposedAnnual", toJson r.proposedAnnual), ("referenceAnnual", toJson r.referenceAnnual),
                ("limitPercent", toJson 85), ("annualPairVerified", toJson r.annualPairVerified),
                ("basisVerified", toJson (basisVerified r))]
  | .envelope =>
    Json.mkObj [("uaUnit", toJson r.uaUnit), ("proposedMilliUa", toJson r.proposedMilliUa),
                ("referenceMilliUa", toJson r.referenceMilliUa), ("limitPercent", toJson 110),
                ("uaPairVerified", toJson r.uaPairVerified)]
  | _ =>
    let issues := ((fields k r).getD []).filterMap fun (v, label) =>
      if v == some false then some label else none
    let stage := if k == .permitReport || k == .occupancyReport then
      [("reportStage", toJson r.reportStage)] else []
    Json.mkObj (("issues", toJson issues) :: stage)

section Tests

private def tag : Option Finding → String
  | some (.met _) => "met" | some (.failed _) => "failed"
  | some (.review _) => "review" | some (.outside _) => "outside" | none => "unknown"

private def base : Record :=
  { recordRef := some "PRIVATE-SIM-1", recordConfirmed := some true,
    inventoryConfirmed := some true, simulationPath := some true, newDwelling := some true }

private def cost (p q : Reading) : Record :=
  { base with
    annualBasis := some "cost", annualUnit := some "USD-cent",
    proposedAnnual := some p, referenceAnnual := some q, annualPairVerified := some true,
    priceSource := some "bcd", timeOfUseRequired := some false }

private def boundary := cost ⟨85000,0⟩ ⟨100000,0⟩
private def site : Record :=
  { boundary with
    annualBasis := some "site", annualUnit := some "Btu",
    priceSource := none, timeOfUseRequired := none }
private def source : Record := { site with annualBasis := some "source", annualUnit := some "Btu/ft2" }
private def timed : Record := { boundary with priceSource := some "approved", timeOfUseRequired := some true }

#guard tag (evaluate .performance boundary) == "met"
#guard tag (evaluate .performance (cost ⟨85001,0⟩ ⟨100000,0⟩)) == "failed"
#guard tag (evaluate .performance (cost ⟨85000,1⟩ ⟨100000,0⟩)) == "review"
#guard tag (evaluate .performance (cost ⟨85000,0⟩ ⟨100000,1⟩)) == "review"
#guard tag (evaluate .performance (cost ⟨84999,1⟩ ⟨100001,1⟩)) == "met"
#guard tag (evaluate .performance (cost ⟨85002,1⟩ ⟨100000,1⟩)) == "failed"
#guard tag (evaluate .performance (cost ⟨0,0⟩ ⟨1,1⟩)) == "unknown"
#guard tag (evaluate .performance { boundary with annualPairVerified := some false }) == "review"
#guard tag (evaluate .performance { boundary with annualPairVerified := none }) == "unknown"
#guard tag (evaluate .performance { boundary with priceSource := none }) == "unknown"
#guard tag (evaluate .performance { boundary with priceSource := some "unverified" }) == "review"
#guard tag (evaluate .performance { boundary with annualUnit := some "Btu" }) == "unknown"
#guard tag (evaluate .performance { boundary with timeOfUseRequired := none }) == "unknown"
#guard tag (evaluate .performance timed) == "unknown"
#guard tag (evaluate .performance { timed with timeOfUseApplied := some false }) == "review"
#guard tag (evaluate .performance { timed with timeOfUseApplied := some true }) == "met"
#guard tag (evaluate .performance site) == "met"
#guard tag (evaluate .performance { site with annualUnit := some "kWh" }) == "unknown"
#guard tag (evaluate .performance { site with annualBasis := some "other" }) == "unknown"
#guard tag (evaluate .performance source) == "unknown"
#guard tag (evaluate .performance { source with sourceFactorsVerified := some false }) == "review"
#guard tag (evaluate .performance { source with sourceFactorsVerified := some true }) == "met"
#guard tag (evaluate .performance
  { source with sourceFactorsVerified := some true, proposedAnnual := some ⟨85001,0⟩ }) == "failed"

private def ua (p q : Reading) : Record :=
  { base with
    uaUnit := some "Btu/h-F", proposedMilliUa := some p,
    referenceMilliUa := some q, uaPairVerified := some true }

#guard tag (evaluate .envelope (ua ⟨110000,0⟩ ⟨100000,0⟩)) == "met"
#guard tag (evaluate .envelope (ua ⟨110001,0⟩ ⟨100000,0⟩)) == "failed"
#guard tag (evaluate .envelope (ua ⟨110000,1⟩ ⟨100000,0⟩)) == "review"
#guard tag (evaluate .envelope (ua ⟨110000,0⟩ ⟨100000,1⟩)) == "review"
#guard tag (evaluate .envelope (ua ⟨110003,1⟩ ⟨100000,1⟩)) == "failed"
#guard tag (evaluate .envelope (ua ⟨0,0⟩ ⟨0,0⟩)) == "unknown"
#guard tag (evaluate .envelope { ua ⟨1,0⟩ ⟨1,0⟩ with uaUnit := some "W/K" }) == "met"
#guard tag (evaluate .envelope { ua ⟨1,0⟩ ⟨1,0⟩ with uaUnit := some "W" }) == "unknown"
#guard tag (evaluate .envelope { ua ⟨1,0⟩ ⟨1,0⟩ with uaPairVerified := some false }) == "review"
#guard tag (evaluate .envelope { ua ⟨1,0⟩ ⟨1,0⟩ with uaPairVerified := none }) == "unknown"

private def tool : Record :=
  { base with
    softwareApproved := some true, annualDifferencesCovered := some true,
    generatesBothDesigns := some true, referenceSizing := some true, hourlyYear := some true,
    hourlyHvac := some true, supplementalInputs := some true, inputSourcesApproved := some true,
    vendorTested := some true, resultsPublished := some true, filesPublished := some true,
    modelerReportsPublished := some true }

#guard tag (evaluate .software tool) == "met"
#guard tag (evaluate .software { tool with hourlyYear := some false }) == "failed"
#guard tag (evaluate .software { tool with softwareApproved := some false }) == "failed"
#guard tag (evaluate .software { tool with hourlyHvac := none }) == "unknown"
#guard tag (evaluate .inputs tool) == "met"
#guard tag (evaluate .inputs { tool with inputSourcesApproved := some false }) == "failed"
#guard tag (evaluate .inputs { tool with inputSourcesApproved := none }) == "unknown"
#guard tag (evaluate .inputs { base with supplementalInputs := some false }) == "outside"
#guard tag (evaluate .vendorTesting tool) == "met"
#guard tag (evaluate .vendorTesting { tool with filesPublished := some false }) == "failed"
#guard tag (evaluate .vendorTesting { tool with vendorTested := none }) == "unknown"

private def permit : Record :=
  { base with
    reportStage := some "permit", siteIdentified := some true, analystNamed := some true,
    toolVersioned := some true, siteSpecific := some true, inputsDocumented := some true,
    featuresCertified := some true, renewable := some false }

private def occupancy : Record :=
  { permit with
    reportStage := some "occupancy", inputsDocumented := none, analystStatement := some true,
    asBuiltInputs := some true, inspectionConfirmed := some true }

#guard tag (evaluate .permitReport permit) == "met"
#guard tag (evaluate .occupancyReport occupancy) == "met"
#guard tag (evaluate .permitReport occupancy) == "outside"
#guard tag (evaluate .occupancyReport permit) == "outside"
#guard tag (evaluate .permitReport { permit with reportStage := some "draft" }) == "unknown"
#guard tag (evaluate .permitReport { permit with siteSpecific := some false }) == "unknown"
#guard tag (evaluate .permitReport { permit with siteSpecific := some false, worstCase := some true }) == "met"
#guard tag (evaluate .permitReport { permit with siteSpecific := some false, worstCase := some false }) == "failed"
#guard tag (evaluate .permitReport { permit with inputsDocumented := some false }) == "failed"
#guard tag (evaluate .occupancyReport { occupancy with siteSpecific := some false, worstCase := some true }) == "failed"
#guard tag (evaluate .occupancyReport { occupancy with asBuiltInputs := none }) == "unknown"
#guard tag (evaluate .occupancyReport { occupancy with inspectionConfirmed := some false }) == "failed"
#guard tag (evaluate .occupancyReport { occupancy with renewable := some true }) == "unknown"
#guard tag (evaluate .occupancyReport { occupancy with renewable := some true, renewableReported := some false }) == "failed"
#guard tag (evaluate .occupancyReport { occupancy with renewable := some true, renewableReported := some true }) == "met"
#guard (metrics .occupancyReport { occupancy with siteIdentified := some false }).compress ==
  "{\"issues\":[\"site identification\"],\"reportStage\":\"occupancy\"}"

#guard [(Check.performance, boundary), (.envelope, ua ⟨1,0⟩ ⟨1,0⟩), (.software, tool),
        (.inputs, tool), (.vendorTesting, tool), (.permitReport, permit), (.occupancyReport, occupancy)].all
  fun (k, r) =>
    tag (evaluate k { r with simulationPath := some false }) == "outside" &&
    tag (evaluate k { r with simulationPath := none }) == "unknown" &&
    tag (evaluate k { r with newDwelling := some false }) == "outside" &&
    tag (evaluate k { r with newDwelling := none }) == "unknown" &&
    tag (evaluate k { r with recordRef := some "  " }) == "unknown" &&
    tag (evaluate k { r with recordConfirmed := some false }) == "unknown" &&
    tag (evaluate k { r with inventoryConfirmed := none }) == "unknown" &&
    tag (evaluate k {}) == "unknown"

end Tests

end Oregon.Building.Simulation
