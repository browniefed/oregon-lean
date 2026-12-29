import Oregon.Building.Equipment

/-! Portland PP&D, BOD 19-09, p. 1, items 1–5 (revised 2024-05-20 in the PDF
    and dated 2024-05-30 on the web page; formerly Code Guide OPSC/9/#1).
    Targets a 2026 OPSC permit through explicit determination confirmation,
    limited to qualifying work for new plumbing fixtures in an existing
    commercial or industrial building in Portland. Detached one- and
    two-family dwellings and townhouses follow Oregon SAM 07-01 instead;
    general residential use is outside scope. BOD 19-09 does not state
    standalone access, ventilation, elevation, fixture-count, or roof-vent
    conditions; review those and other 2026 OPSC, incorporated ASSE,
    manufacturer, and appeal requirements separately.
    https://www.portland.gov/ppd/code-policy/building-official-determinations/bod-19-09-air-admittance-valves
    https://www.portland.gov/ppd/code-policy/documents/bod-19-09-air-admittance-valves/download -/
namespace Oregon.Building.CommercialAAV
open Lean Equipment

inductive Check where
  | justification | listing | standards | installation
  deriving DecidableEq

/-- One reviewed commercial or industrial air admittance valve installation.
    Every field is an explicit reviewer-confirmed record value; neither
    geometry nor a bare agency or standard name grants approval. -/
structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  portlandConfirmed : Option Bool := none
  determinationConfirmed : Option Bool := none
  existingBuilding : Option Bool := none
  /-- Expected values: `"commercial"`, `"industrial"`, `"oneTwoFamily"`,
      `"townhouse"`, `"residential"`, `"multifamily"`, or other occupancy for review. -/
  buildingClass : Option String := none
  /-- Expected values: `"alteration"`, `"remodel"`, `"addition"`,
      `"fixtureInstallation"`, `"newConstruction"`, or other work scope for review. -/
  workScope : Option String := none
  newFixtures : Option Bool := none
  aavAlternative : Option Bool := none
  appealOrAlternate : Option Bool := none
  /-- Item 1A: reviewer-confirmed structural preclusion (e.g., beams, columns,
      headers, post-tension slabs), not inferred from geometry alone. -/
  structuralPreclusion : Option Bool := none
  /-- Item 1B: reviewer-confirmed isolated fixture location relative to an
      existing vent pipe, not inferred from geometry alone. -/
  isolatedLocationPreclusion : Option Bool := none
  /-- Item 2: product listing status and agency confirmation. -/
  aavListed : Option Bool := none
  listingAgency : Option String := none
  listingAgencyApproved : Option Bool := none
  /-- Items 3–4: `"individualOrBranch"` (ASSE 1051), `"stack"` (ASSE 1050),
      or `"dual"` (both). -/
  valveApplication : Option String := none
  nsf14Met : Option Bool := none
  asse1050Met : Option Bool := none
  asse1051Met : Option Bool := none
  standardsEditionConfirmed : Option Bool := none
  enduranceTested : Option Bool := none
  airTightnessTested : Option Bool := none
  pressureContainmentTested : Option Bool := none
  frostClosureTested : Option Bool := none
  /-- Item 5: prohibited services and locations. -/
  servesSump : Option Bool := none
  servesChemicalWaste : Option Bool := none
  servesInterceptor : Option Bool := none
  inAirPlenum : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def namedListingAgency (agency : String) : Bool :=
  let a := agency.trimAscii.toString
  a == "IAPMO" || a == "UL" || a == "ICC-ES" ||
    a == "ICC Evaluation Services Inc." || a == "CSA" || a == "ASSE" || a == "NSF"

/-- Item 1A and/or 1B. One confirmed preclusion ground suffices; failure
    requires explicitly ruling out both structural and isolation grounds. -/
def justification (r : Record) : Option Finding :=
  match r.structuralPreclusion, r.isolatedLocationPreclusion with
  | some true, _ | _, some true =>
    some (.met "A confirmed structural condition or isolated fixture location precludes a conventional vent.")
  | some false, some false =>
    some (.failed "Neither structural conditions nor an isolated fixture location preclude a conventional vent.")
  | _, _ => none

/-- Item 2. A product must be listed and its agency explicitly confirmed;
    naming an agency alone does not certify listing or approval. -/
def listing (r : Record) : Option Finding := do
  if !(← r.aavListed) then
    return .failed "The air admittance valve lacks product listing by a recognized agency."
  let agency ← r.listingAgency
  if agency.trimAscii.isEmpty then none
  if !(← r.listingAgencyApproved) then
    return .failed "The cited listing agency is not confirmed as an approved listing agency."
  return .met "The air admittance valve is listed by a confirmed approved listing agency."

/-- Items 3 and 4. Checks NSF 14, applicable ASSE performance standard,
    incorporated test evidence, edition status, and BOD 19-09's conjunctive
    ASSE 1050-2009 / 1051-2009 phrasing. -/
def standards (r : Record) : Option Finding := do
  let app ← r.valveApplication
  if app.trimAscii.isEmpty then none
  if app != "individualOrBranch" && app != "stack" && app != "dual" then
    return .review "Confirm the air admittance valve application type (individualOrBranch, stack, or dual)."
  let nsf ← r.nsf14Met
  let s1050 ← r.asse1050Met
  let s1051 ← r.asse1051Met
  let applicableAsse := match app with
    | "stack" => s1050
    | "individualOrBranch" => s1051
    | _ => s1050 && s1051
  let baseFinding ← assess
    "NSF 14 and incorporated ASSE performance testing evidence are confirmed."
    [(some nsf, "NSF 14 materials compliance"),
     (some applicableAsse, "applicable ASSE performance standard"),
     (r.enduranceTested, "endurance testing"),
     (r.airTightnessTested, "air tightness testing"),
     (r.pressureContainmentTested, "pressure containment testing"),
     (r.frostClosureTested, "frost closure testing")]
  if baseFinding.value == some 0 then
    return baseFinding
  if !(← r.standardsEditionConfirmed) then
    return .review "Confirm with Portland PP&D whether the documented standard editions satisfy the 2009 editions cited in BOD 19-09."
  if !(s1050 && s1051) then
    return .review "Ask Portland whether evidence of a single ASSE standard suffices for this application."
  return .met "NSF 14, ASSE 1050/1051, and all four incorporated ASSE test criteria are documented."

/-- Item 5. All four prohibited services and locations must be explicitly excluded. -/
def installation (r : Record) : Option Finding :=
  assess "The air admittance valve does not serve a prohibited system or occupy an air plenum."
    [(r.servesSump.map (!·), "sump service"),
     (r.servesChemicalWaste.map (!·), "chemical waste service"),
     (r.servesInterceptor.map (!·), "interceptor service"),
     (r.inAirPlenum.map (!·), "supply or return air plenum location")]

/-- Returns `some none` when all BOD 19-09 scope and applicability gates pass,
    `some (some f)` for an `.outside` or `.review` scope finding, or `none`
    when required scope evidence is missing. -/
def scope (r : Record) : Option (Option Finding) := do
  if !(← r.portlandConfirmed) then return some (.outside "This permit is outside Portland.")
  if !(← r.aavAlternative) then
    return some (.outside "The proposal does not use an air admittance valve in lieu of a vent.")
  if !(← r.newFixtures) then
    return some (.outside "BOD 19-09 addresses new plumbing fixtures in lieu of a vent.")
  let building ← r.buildingClass
  if building.trimAscii.isEmpty then none
  if building == "oneTwoFamily" || building == "townhouse" then
    return some (.outside "Review detached one- and two-family dwellings and townhouses under Oregon Statewide Alternate Method 07-01.")
  if building == "residential" || building == "multifamily" then
    return some (.outside "Review residential venting separately.")
  if !(← r.existingBuilding) then
    return some (.outside "BOD 19-09 applies only to an existing commercial or industrial building.")
  if building != "commercial" && building != "industrial" then
    return some (.review "Confirm whether the building classification falls within BOD 19-09 commercial or industrial scope.")
  let work ← r.workScope
  if work.trimAscii.isEmpty then none
  if work == "newConstruction" then
    return some (.review "Reconcile existing-building status with new-construction work scope.")
  if work != "alteration" && work != "remodel" && work != "addition" &&
      work != "fixtureInstallation" then
    return some (.review "Confirm whether the proposed work scope qualifies under BOD 19-09.")
  if ← r.appealOrAlternate then
    return some (.review "Review the appeal or separate alternate approval independently.")
  if !(← r.determinationConfirmed) then
    return some (.review "Confirm that Portland BOD 19-09 applies to this 2026 OPSC permit.")
  return none

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if let some f ← scope r then return f
  match k with
  | .justification => justification r
  | .listing => listing r
  | .standards => standards r
  | .installation => installation r

theorem missing_inventory (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

private theorem scope_never_met (r : Record) (msg : String) :
    scope r ≠ some (some (.met msg)) := by
  unfold scope
  cases r.portlandConfirmed <;> simp
  rename_i p; cases p <;> simp
  cases r.aavAlternative <;> simp
  rename_i a; cases a <;> simp
  cases r.newFixtures <;> simp
  rename_i n; cases n <;> simp
  cases r.buildingClass <;> simp
  rename_i b
  cases b.trimAscii.isEmpty <;> simp
  by_cases h12 : b = "oneTwoFamily" ∨ b = "townhouse"
  · simp [h12]
  · simp [h12]
    by_cases hres : b = "residential" ∨ b = "multifamily"
    · simp [hres]
    · simp [hres]
      cases r.existingBuilding <;> simp
      rename_i e; cases e <;> simp
      by_cases hci : ¬b = "commercial" ∧ ¬b = "industrial"
      · simp [hci]
      · simp [hci]
        cases r.workScope <;> simp
        rename_i w
        cases w.trimAscii.isEmpty <;> simp
        by_cases hnc : w = "newConstruction"
        · simp [hnc]
        · simp [hnc]
          by_cases hws : ((¬w = "alteration" ∧ ¬w = "remodel") ∧ ¬w = "addition") ∧
              ¬w = "fixtureInstallation"
          · simp [hws]
          · simp [hws]
            cases r.appealOrAlternate <;> simp
            rename_i ap; cases ap <;> simp
            cases r.determinationConfirmed <;> simp
            rename_i d; cases d <;> simp

private theorem scope_pass_iff (r : Record) (h : scope r = some none) :
    r.portlandConfirmed = some true ∧ r.aavAlternative = some true ∧
    r.newFixtures = some true ∧ r.existingBuilding = some true ∧
    (r.buildingClass = some "commercial" ∨ r.buildingClass = some "industrial") ∧
    r.appealOrAlternate = some false ∧ r.determinationConfirmed = some true := by
  unfold scope at h
  cases hp : r.portlandConfirmed <;> simp [hp] at h
  rename_i p; cases p <;> simp at h
  cases ha : r.aavAlternative <;> simp [ha] at h
  rename_i a; cases a <;> simp at h
  cases hn : r.newFixtures <;> simp [hn] at h
  rename_i n; cases n <;> simp at h
  cases hb : r.buildingClass <;> simp [hb] at h
  rename_i b
  cases hbe : b.trimAscii.isEmpty <;> simp [hbe] at h
  by_cases h12 : b = "oneTwoFamily" ∨ b = "townhouse"
  · simp [h12] at h
  · simp [h12] at h
    by_cases hres : b = "residential" ∨ b = "multifamily"
    · simp [hres] at h
    · simp [hres] at h
      cases he : r.existingBuilding <;> simp [he] at h
      rename_i e; cases e <;> simp at h
      by_cases hci : ¬b = "commercial" ∧ ¬b = "industrial"
      · simp [hci] at h
      · simp [hci] at h
        cases hw : r.workScope <;> simp [hw] at h
        rename_i w
        cases hwe : w.trimAscii.isEmpty <;> simp [hwe] at h
        by_cases hnc : w = "newConstruction"
        · simp [hnc] at h
        · simp [hnc] at h
          by_cases hws : ((¬w = "alteration" ∧ ¬w = "remodel") ∧ ¬w = "addition") ∧
              ¬w = "fixtureInstallation"
          · simp [hws] at h
          · simp [hws] at h
            cases hap : r.appealOrAlternate <;> simp [hap] at h
            rename_i ap; cases ap <;> simp at h
            cases hd : r.determinationConfirmed <;> simp [hd] at h
            rename_i d; cases d <;> simp at h
            refine ⟨rfl, rfl, rfl, rfl, ?_, rfl, rfl⟩
            by_cases hc : b = "commercial"
            · exact Or.inl (congrArg some hc)
            · by_cases hi : b = "industrial"
              · exact Or.inr (congrArg some hi)
              · exact absurd ⟨hc, hi⟩ hci

private theorem evaluate_met_split (k : Check) (r : Record) (msg : String)
    (h : evaluate k r = some (.met msg)) :
    scope r = some none ∧
    (match k with
     | .justification => justification r
     | .listing => listing r
     | .standards => standards r
     | .installation => installation r) = some (.met msg) := by
  unfold evaluate at h
  cases hg : (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  · have hf : (failure : Option Unit) = none := rfl
    simp [guard, hg, hf] at h
  · simp [guard, hg] at h
    cases hs : scope r with
    | none => simp [hs] at h
    | some mf =>
      cases mf with
      | none =>
        simp [hs] at h
        exact ⟨rfl, h⟩
      | some f =>
        simp [hs] at h
        subst h
        exact absurd hs (scope_never_met r msg)

theorem met_requires_scope (k : Check) (r : Record) (msg : String)
    (h : evaluate k r = some (.met msg)) :
    r.portlandConfirmed = some true ∧ r.aavAlternative = some true ∧
    r.newFixtures = some true ∧ r.existingBuilding = some true ∧
    (r.buildingClass = some "commercial" ∨ r.buildingClass = some "industrial") ∧
    r.appealOrAlternate = some false ∧ r.determinationConfirmed = some true :=
  scope_pass_iff r (evaluate_met_split k r msg h).1

theorem justification_requires_ground (r : Record) (msg : String)
    (h : evaluate .justification r = some (.met msg)) :
    r.structuralPreclusion = some true ∨ r.isolatedLocationPreclusion = some true := by
  have hj := (evaluate_met_split .justification r msg h).2
  unfold justification at hj
  cases h1 : r.structuralPreclusion <;> cases h2 : r.isolatedLocationPreclusion <;>
    simp [h1, h2] at hj
  · rename_i b; cases b <;> simp at hj ⊢
  · rename_i b; cases b <;> simp at hj ⊢
  · rename_i b1 b2; cases b1 <;> cases b2 <;> simp at hj ⊢

theorem listing_requires_confirmation (r : Record) (msg : String)
    (h : evaluate .listing r = some (.met msg)) :
    r.aavListed = some true ∧ r.listingAgencyApproved = some true ∧
    r.listingAgency.any (fun a => !a.trimAscii.isEmpty) := by
  have hl := (evaluate_met_split .listing r msg h).2
  unfold listing at hl
  cases h1 : r.aavListed <;> simp [h1] at hl
  rename_i b; cases b <;> simp at hl
  cases h2 : r.listingAgency <;> simp [h2] at hl
  rename_i a
  cases hne : a.trimAscii.isEmpty <;> simp [hne] at hl
  cases h3 : r.listingAgencyApproved <;> simp [h3] at hl
  rename_i ok; cases ok <;> simp at hl
  simp [hne]

theorem standards_requires_evidence (r : Record) (msg : String)
    (h : evaluate .standards r = some (.met msg)) :
    r.nsf14Met = some true ∧ r.asse1050Met = some true ∧ r.asse1051Met = some true ∧
    r.standardsEditionConfirmed = some true ∧
    r.enduranceTested = some true ∧ r.airTightnessTested = some true ∧
    r.pressureContainmentTested = some true ∧ r.frostClosureTested = some true := by
  have hs := (evaluate_met_split .standards r msg h).2
  unfold standards at hs
  cases happ : r.valveApplication <;> simp [happ] at hs
  rename_i app
  cases hne : app.trimAscii.isEmpty <;> simp [hne] at hs
  by_cases hbad : (¬app = "individualOrBranch" ∧ ¬app = "stack") ∧ ¬app = "dual"
  · simp [hbad] at hs
  · simp [hbad] at hs
    cases hnsf : r.nsf14Met <;> simp [hnsf] at hs
    rename_i nsf
    cases h1050 : r.asse1050Met <;> simp [h1050] at hs
    rename_i s1050
    cases h1051 : r.asse1051Met <;> simp [h1051] at hs
    rename_i s1051
    cases hend : r.enduranceTested <;> simp [hend, assess] at hs
    rename_i b1
    cases hair : r.airTightnessTested <;> simp [hair] at hs
    rename_i b2
    cases hpre : r.pressureContainmentTested <;> simp [hpre] at hs
    rename_i b3
    cases hfro : r.frostClosureTested <;> simp [hfro] at hs
    rename_i b4
    generalize (match app with | "stack" => s1050 | "individualOrBranch" => s1051 | _ => s1050 && s1051) = appl at hs
    cases appl <;> cases nsf <;> cases b1 <;> cases b2 <;> cases b3 <;> cases b4 <;>
      simp [Finding.value] at hs
    cases hed : r.standardsEditionConfirmed <;> simp [hed] at hs
    rename_i ed; cases ed <;> simp at hs
    cases s1050 <;> cases s1051 <;> simp at hs
    exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem installation_excludes_prohibited (r : Record) (msg : String)
    (h : evaluate .installation r = some (.met msg)) :
    r.servesSump = some false ∧ r.servesChemicalWaste = some false ∧
    r.servesInterceptor = some false ∧ r.inAirPlenum = some false := by
  have hi := (evaluate_met_split .installation r msg h).2
  unfold installation at hi
  cases h1 : r.servesSump <;> simp [h1, assess] at hi
  rename_i b1
  cases h2 : r.servesChemicalWaste <;> simp [h2] at hi
  rename_i b2
  cases h3 : r.servesInterceptor <;> simp [h3] at hi
  rename_i b3
  cases h4 : r.inAirPlenum <;> simp [h4] at hi
  rename_i b4
  cases b1 <;> cases b2 <;> cases b3 <;> cases b4 <;> simp at hi
  exact ⟨rfl, rfl, rfl, rfl⟩

def metrics (k : Check) (r : Record) : Json :=
  match k with
  | .justification => Json.mkObj [
      ("structuralPreclusion", toJson r.structuralPreclusion),
      ("isolatedLocationPreclusion", toJson r.isolatedLocationPreclusion)]
  | .listing => Json.mkObj [
      ("aavListed", toJson r.aavListed),
      ("listingAgencyApproved", toJson r.listingAgencyApproved),
      ("namedInDetermination", toJson (r.listingAgency.map namedListingAgency))]
  | .standards => Json.mkObj [
      ("nsf14Met", toJson r.nsf14Met),
      ("asse1050Met", toJson r.asse1050Met),
      ("asse1051Met", toJson r.asse1051Met),
      ("standardsEditionConfirmed", toJson r.standardsEditionConfirmed),
      ("enduranceTested", toJson r.enduranceTested),
      ("airTightnessTested", toJson r.airTightnessTested),
      ("pressureContainmentTested", toJson r.pressureContainmentTested),
      ("frostClosureTested", toJson r.frostClosureTested)]
  | .installation => Json.mkObj [
      ("servesSump", toJson r.servesSump),
      ("servesChemicalWaste", toJson r.servesChemicalWaste),
      ("servesInterceptor", toJson r.servesInterceptor),
      ("inAirPlenum", toJson r.inAirPlenum)]

section Tests

private def tag : Option Finding → String
  | some (.met _) => "met" | some (.failed _) => "failed"
  | some (.review _) => "review" | some (.outside _) => "outside" | none => "missing"

private def base : Record :=
  { recordRef := some "AAV-1", recordConfirmed := some true, inventoryConfirmed := some true,
    portlandConfirmed := some true, determinationConfirmed := some true,
    existingBuilding := some true, buildingClass := some "commercial",
    workScope := some "remodel", newFixtures := some true,
    aavAlternative := some true, appealOrAlternate := some false }

private def surveyed : Record :=
  { base with
    structuralPreclusion := some true, isolatedLocationPreclusion := some false,
    aavListed := some true, listingAgency := some "IAPMO", listingAgencyApproved := some true,
    valveApplication := some "dual", nsf14Met := some true,
    asse1050Met := some true, asse1051Met := some true,
    standardsEditionConfirmed := some true, enduranceTested := some true,
    airTightnessTested := some true, pressureContainmentTested := some true,
    frostClosureTested := some true, servesSump := some false,
    servesChemicalWaste := some false, servesInterceptor := some false,
    inAirPlenum := some false }

#guard [Check.justification, .listing, .standards, .installation].all fun k =>
  tag (evaluate k surveyed) == "met" &&
  tag (evaluate k { surveyed with buildingClass := some "industrial" }) == "met" &&
  tag (evaluate k { surveyed with workScope := some "alteration" }) == "met" &&
  tag (evaluate k { surveyed with workScope := some "addition" }) == "met" &&
  tag (evaluate k { surveyed with workScope := some "fixtureInstallation" }) == "met" &&
  tag (evaluate k base) == "missing" &&
  tag (evaluate k { surveyed with recordRef := some "  " }) == "missing" &&
  tag (evaluate k { surveyed with recordConfirmed := some false }) == "missing" &&
  tag (evaluate k { surveyed with inventoryConfirmed := none }) == "missing" &&
  tag (evaluate k { surveyed with portlandConfirmed := none }) == "missing" &&
  tag (evaluate k { surveyed with portlandConfirmed := some false }) == "outside" &&
  tag (evaluate k { surveyed with aavAlternative := none }) == "missing" &&
  tag (evaluate k { surveyed with aavAlternative := some false }) == "outside" &&
  tag (evaluate k { surveyed with newFixtures := none }) == "missing" &&
  tag (evaluate k { surveyed with newFixtures := some false }) == "outside" &&
  tag (evaluate k { surveyed with buildingClass := none }) == "missing" &&
  tag (evaluate k { surveyed with buildingClass := some "  " }) == "missing" &&
  tag (evaluate k { surveyed with buildingClass := some "oneTwoFamily" }) == "outside" &&
  tag (evaluate k { surveyed with buildingClass := some "townhouse" }) == "outside" &&
  tag (evaluate k { surveyed with buildingClass := some "residential" }) == "outside" &&
  tag (evaluate k { surveyed with buildingClass := some "multifamily" }) == "outside" &&
  tag (evaluate k { surveyed with buildingClass := some "mixed" }) == "review" &&
  tag (evaluate k { surveyed with existingBuilding := none }) == "missing" &&
  tag (evaluate k { surveyed with existingBuilding := some false }) == "outside" &&
  tag (evaluate k { surveyed with workScope := none }) == "missing" &&
  tag (evaluate k { surveyed with workScope := some "  " }) == "missing" &&
  tag (evaluate k { surveyed with workScope := some "newConstruction" }) == "review" &&
  tag (evaluate k { surveyed with workScope := some "repair" }) == "review" &&
  tag (evaluate k { surveyed with appealOrAlternate := none }) == "missing" &&
  tag (evaluate k { surveyed with appealOrAlternate := some true }) == "review" &&
  tag (evaluate k { surveyed with determinationConfirmed := none }) == "missing" &&
  tag (evaluate k { surveyed with determinationConfirmed := some false }) == "review"

#guard tag (evaluate .justification { base with
  structuralPreclusion := some true, isolatedLocationPreclusion := none }) == "met"
#guard tag (evaluate .justification { base with
  structuralPreclusion := none, isolatedLocationPreclusion := some true }) == "met"
#guard tag (evaluate .justification { base with
  structuralPreclusion := some true, isolatedLocationPreclusion := some true }) == "met"
#guard tag (evaluate .justification { base with
  structuralPreclusion := some false, isolatedLocationPreclusion := some false }) == "failed"
#guard tag (evaluate .justification { base with
  structuralPreclusion := some false, isolatedLocationPreclusion := none }) == "missing"
#guard tag (evaluate .justification { base with
  structuralPreclusion := none, isolatedLocationPreclusion := some false }) == "missing"

#guard tag (evaluate .listing { base with aavListed := some false }) == "failed"
#guard tag (evaluate .listing { surveyed with listingAgency := some "  " }) == "missing"
#guard tag (evaluate .listing { surveyed with listingAgencyApproved := none }) == "missing"
#guard tag (evaluate .listing { surveyed with listingAgencyApproved := some false }) == "failed"
#guard tag (evaluate .listing { surveyed with
  listingAgency := some "Intertek", listingAgencyApproved := some true }) == "met"

#guard tag (evaluate .standards { surveyed with valveApplication := some "  " }) == "missing"
#guard tag (evaluate .standards { surveyed with valveApplication := some "other" }) == "review"
#guard tag (evaluate .standards { surveyed with nsf14Met := some false }) == "failed"
#guard tag (evaluate .standards { surveyed with
  valveApplication := some "stack", asse1050Met := some false, asse1051Met := some true }) == "failed"
#guard tag (evaluate .standards { surveyed with
  valveApplication := some "individualOrBranch", asse1050Met := some true,
  asse1051Met := some false }) == "failed"
#guard tag (evaluate .standards { surveyed with
  valveApplication := some "individualOrBranch", asse1050Met := some false,
  asse1051Met := some true }) == "review"
#guard tag (evaluate .standards { surveyed with
  valveApplication := some "stack", asse1050Met := some true,
  asse1051Met := some false }) == "review"
#guard tag (evaluate .standards { surveyed with standardsEditionConfirmed := some false }) == "review"
#guard tag (evaluate .standards { surveyed with enduranceTested := some false }) == "failed"
#guard tag (evaluate .standards { surveyed with airTightnessTested := some false }) == "failed"
#guard tag (evaluate .standards { surveyed with pressureContainmentTested := some false }) == "failed"
#guard tag (evaluate .standards { surveyed with frostClosureTested := some false }) == "failed"
#guard tag (evaluate .standards { surveyed with frostClosureTested := none }) == "missing"

#guard tag (evaluate .installation { surveyed with servesSump := some true }) == "failed"
#guard tag (evaluate .installation { surveyed with servesChemicalWaste := some true }) == "failed"
#guard tag (evaluate .installation { surveyed with servesInterceptor := some true }) == "failed"
#guard tag (evaluate .installation { surveyed with inAirPlenum := some true }) == "failed"
#guard tag (evaluate .installation { surveyed with servesInterceptor := none }) == "missing"

#guard (fromJson? (α := Record) (toJson surveyed)).toOption.map
  (fun r => tag (evaluate .standards r)) == some "met"

end Tests
end Oregon.Building.CommercialAAV
