import Oregon.Building.Garage

/-! Oregon BCD, SAM 08-02 / 08-04, updated 2026-10-01, pp. 2–3, introductory
    exclusions and conditions 1–16. The parent rule selects the 2026 OPSC.
    Each finding addresses one reviewed holding tank and its surrounding gray
    water reuse system in the standard supported configuration. Building owners
    retain responsibility for system design, maintenance and use. Piping
    marking conditions 17–19 are handled by a separate module.
    https://www.oregon.gov/bcd/codes-stand/Documents/sam-08-02-08-04-greywaterreusesystems.pdf -/
namespace Oregon.Building.GrayWater
open Lean Equipment
open Garage (Reading)

inductive Check where
  | isolation | listing | discharge | installation | testing | anchoring
  | access | signage | overflow | size | connections | material | valves
  deriving DecidableEq

/-- One reviewed holding tank and its surrounding gray water reuse system.
    Only confirmed nominal inlet and overflow pipe sizes come from the IFC
    adapter. Confirm all remaining facts independently. -/
structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  samChosen : Option Bool := none
  samConfirmed : Option Bool := none
  appealOrAlternate : Option Bool := none
  /-- residential, commercial, apartment, childcare, school, or other occupancy for review. -/
  occupancy : Option String := none
  /-- Explicit confirmation whether the installation is in an apartment building. -/
  apartmentBuilding : Option Bool := none
  /-- Explicit confirmation whether the building is used for a childcare facility or school. -/
  childcareOrSchool : Option Bool := none
  /-- toiletFlushing, urinalFlushing, toiletAndUrinalFlushing, or another use. -/
  waterUse : Option String := none
  /-- Item 16: another collection or distribution system requiring municipal approval. -/
  otherCollectionOrDistribution : Option Bool := none
  /-- Confirm every collection point against the permitted source list on page 2. -/
  approvedSourcesOnly : Option Bool := none
  includesToiletOrUrinalWaste : Option Bool := none
  includesKitchenOrDishwasherWaste : Option Bool := none
  includesOtherContaminatedWaste : Option Bool := none
  directPotableConnection : Option Bool := none
  otherOpscRequirementsMet : Option Bool := none
  listedNsf350 : Option Bool := none
  listedZ1324 : Option Bool := none
  listedCsaB128 : Option Bool := none
  listedAnsiProgram : Option Bool := none
  standardsEditionConfirmed : Option Bool := none
  standardSystemComponents : Option Bool := none
  componentsOpscOrAnsiListed : Option Bool := none
  dischargesOutsideStructure : Option Bool := none
  deqApproved : Option Bool := none
  componentsManufacturerIdentified : Option Bool := none
  installationMatchesManufacturer : Option Bool := none
  installationMatchesListing : Option Bool := none
  flowTestPerformed : Option Bool := none
  linesAndComponentsWatertight : Option Bool := none
  tankInstalledPerInstructions : Option Bool := none
  tankInstalledPerListing : Option Bool := none
  tankAnchoredAgainstOverturning : Option Bool := none
  tankFilledToOverflowForInspection : Option Bool := none
  tankSeamsAndJointsExposed : Option Bool := none
  tankWatertightDuringInspection : Option Bool := none
  tankVentedPerChapter9 : Option Bool := none
  lockingGasketedAccess : Option Bool := none
  approvedEquivalentAccess : Option Bool := none
  accessAllowsInspectionAndCleaning : Option Bool := none
  ratedCapacityMarked : Option Bool := none
  nonpotableSignMarked : Option Bool := none
  hasOverflowDrain : Option Bool := none
  overflowGravityDrain : Option Bool := none
  backwaterValveProtected : Option Bool := none
  overflowConnectedToBuildingDrainOrSewer : Option Bool := none
  hasSepticTank : Option Bool := none
  overflowUpstreamOfSeptic : Option Bool := none
  overflowHasShutoffValve : Option Bool := none
  inletUm : Option Reading := none
  overflowUm : Option Reading := none
  ventSizedPerTable7032 : Option Bool := none
  unionsOrEquivalentOnTankPiping : Option Bool := none
  alternateTankMaterial : Option Bool := none
  tankSolidDurableMaterial : Option Bool := none
  tankCorrosionDecayProtected : Option Bool := none
  tankConstructionWatertight : Option Bool := none
  tankMeetsRecognizedStandards : Option Bool := none
  tankAnsiListed : Option Bool := none
  allValvesAccessible : Option Bool := none
  deriving FromJson, ToJson, Inhabited

/-- A positive alternative suffices. Excluding every alternative requires
    a reviewed negative for each. -/
private def anyConfirmed (xs : List (Option Bool)) : Option Bool :=
  if xs.contains (some true) then some true
  else if xs.all (· == some false) then some false else none

-- Item 12. Decide only when both nominal size intervals unambiguously agree.
def overflowSize (inlet overflow : Reading) : Finding :=
  if overflow.high < inlet.low then
    .failed "The overflow drainpipe nominal size is smaller than the inlet pipe size."
  else if inlet.high ≤ overflow.low then
    .met "The nominal sizes satisfy the overflow comparison."
  else
    .review "Resolve measurement uncertainty between the inlet and overflow pipe nominal sizes."

theorem overflowSize_sound (inlet overflow : Reading) (x y : Nat)
    (hx : inlet.low ≤ x ∧ x ≤ inlet.high) (hy : overflow.low ≤ y ∧ y ≤ overflow.high) :
    ((overflowSize inlet overflow).value = some 1 → x ≤ y) ∧
    ((overflowSize inlet overflow).value = some 0 → y < x) ∧
    ((overflowSize inlet overflow).value = none →
      inlet.low ≤ overflow.high ∧ overflow.low < inlet.high) := by
  unfold overflowSize
  repeat' split
  all_goals simp_all [Finding.value] <;> omega

def sizeCheck (r : Record) : Option Finding := do
  let inlet ← r.inletUm
  let overflow ← r.overflowUm
  guard (0 < inlet.low ∧ 0 < overflow.low)
  return overflowSize inlet overflow

theorem sizeCheck_missing_reading (r : Record)
    (h : r.inletUm = none ∨ r.overflowUm = none) :
    sizeCheck r = none := by
  unfold sizeCheck
  rcases h with h | h
  · simp [h]
  · cases r.inletUm <;> simp [h]

theorem sizeCheck_nonpositive (r : Record) (i o : Reading)
    (hi : r.inletUm = some i) (ho : r.overflowUm = some o)
    (h : i.low = 0 ∨ o.low = 0) :
    sizeCheck r = none := by
  unfold sizeCheck
  have hfail : (failure : Option Unit) = none := rfl
  rcases h with h | h <;> simp [hi, ho, guard, h, hfail]

/-- Introductory source isolation and potable separation requirements (p. 2). -/
def isolation (r : Record) : Option Finding :=
  assess "The system collects only approved gray water sources and has no direct potable water connection."
    [(r.approvedSourcesOnly, "approved gray water sources"),
     (r.includesToiletOrUrinalWaste.map (!·), "exclusion of toilet or urinal waste"),
     (r.includesKitchenOrDishwasherWaste.map (!·), "exclusion of kitchen sink or dishwasher waste"),
     (r.includesOtherContaminatedWaste.map (!·), "exclusion of similarly contaminated sources"),
     (r.directPotableConnection.map (!·), "no direct connection to a potable water system")]

/-- Items 1–3. Other OPSC requirements, accepted system listing, and component approvals. -/
def listing (r : Record) : Option Finding := do
  let opsc ← r.otherOpscRequirementsMet
  let sysListed ← anyConfirmed [r.listedNsf350, r.listedZ1324, r.listedCsaB128, r.listedAnsiProgram]
  let compOk ← r.componentsOpscOrAnsiListed
  let baseFinding ← assess "Other OPSC requirements, system listing and component approvals are confirmed."
    [(some opsc, "other OPSC requirements"),
     (some sysListed, "system listing under an accepted standard or ANSI-accredited program"),
     (some compOk, "OPSC approval or ANSI-accredited listing for piping and components")]
  if baseFinding.value == some 0 then
    return baseFinding
  if r.listedAnsiProgram != some true then
    if !(← r.standardsEditionConfirmed) then
      return .review "Verify that the system listing matches the standard editions referenced in SAM 08-02 / 08-04."
  if !(← r.standardSystemComponents) then
    return .review "Verify separate approval for system components outside the standard holding tank, pump and chemical treatment configuration."
  return .met "The system meets other OPSC duties, accepted system listing and component approval criteria."

/-- Item 4. No exterior discharge unless approved by Oregon DEQ. -/
def discharge (r : Record) : Option Finding := do
  if !(← r.dischargesOutsideStructure) then
    return .met "No part of the gray water system discharges water outside the served structure."
  assess "Oregon DEQ approval is confirmed for water discharge outside the served structure."
    [(r.deqApproved, "Oregon Department of Environmental Quality approval for exterior discharge")]

/-- Items 5–6. Manufacturer identification and installation conformance. -/
def installation (r : Record) : Option Finding :=
  assess "System components identify their manufacturer and installation conforms to manufacturer and listing methods."
    [(r.componentsManufacturerIdentified, "manufacturer identification of system components"),
     (r.installationMatchesManufacturer, "conformance with manufacturer equipment and installation methods"),
     (r.installationMatchesListing, "conformance with product listing")]

/-- Item 7. Flow test to point of use and watertightness of lines and components. -/
def testing (r : Record) : Option Finding :=
  assess "A flow test to the point of use was performed and all lines and components are watertight."
    [(r.flowTestPerformed, "flow test through the system to the point of use"),
     (r.linesAndComponentsWatertight, "watertightness of all lines and components")]

/-- Item 8. Holding tank installation, anchoring, filled inspection, exposed seams and watertightness. -/
def anchoring (r : Record) : Option Finding :=
  assess "The holding tank is installed per instructions and listing, anchored against overturning, and verified watertight when filled with seams exposed."
    [(r.tankInstalledPerInstructions, "holding tank installation per manufacturer instructions"),
     (r.tankInstalledPerListing, "holding tank installation per product listing"),
     (r.tankAnchoredAgainstOverturning, "securing or anchoring against overturning"),
     (r.tankFilledToOverflowForInspection, "filling the tank to the overflow line prior to and during inspection"),
     (r.tankSeamsAndJointsExposed, "leaving all tank seams and joints exposed"),
     (r.tankWatertightDuringInspection, "holding tank watertightness during inspection")]

/-- Item 9. Chapter 9 venting and locking, gasketed or approved equivalent access opening. -/
def access (r : Record) : Option Finding := do
  let opening := anyConfirmed [r.lockingGasketedAccess, r.approvedEquivalentAccess]
  assess "The holding tank is vented per OPSC Chapter 9 and has a qualifying access opening for inspection and cleaning."
    [(r.tankVentedPerChapter9, "OPSC Chapter 9 tank venting"),
     (opening, "locking gasketed access opening or approved equivalent"),
     (r.accessAllowsInspectionAndCleaning, "access opening suitability for inspection and cleaning")]

/-- Item 10. Permanent rated capacity and nonpotable signage on the holding tank. -/
def signage (r : Record) : Option Finding :=
  assess "The holding tank permanently displays its rated capacity and required nonpotable system signage."
    [(r.ratedCapacityMarked, "permanent rated capacity marking on the holding tank"),
     (r.nonpotableSignMarked, "permanent nonpotable system signage on the holding tank")]

/-- Item 11. Gravity overflow drain, backwater protection, sewer/septic routing and no shutoff valve. -/
def overflow (r : Record) : Option Finding := do
  let septic ← r.hasSepticTank
  assess "The holding tank overflow gravity-drains with backwater protection, proper sewer connection and no shutoff valve."
    ([(r.hasOverflowDrain, "holding tank overflow drain"),
      (r.overflowGravityDrain, "gravity drainage of tank overflow to sewer or septic"),
      (r.backwaterValveProtected, "backwater valve protection against sewer backflow"),
      (r.overflowConnectedToBuildingDrainOrSewer, "overflow connection to building drain or building sewer"),
      (r.overflowHasShutoffValve.map (!·), "absence of a shutoff valve on the overflow drain")] ++
     if septic then [(r.overflowUpstreamOfSeptic, "overflow connection upstream of septic tank")] else [])

/-- Item 12 (vent table & tank connections). Attested Table 703.2 vent sizing and tank piping unions. -/
def connections (r : Record) : Option Finding :=
  assess "The vent sizing and tank connection details have been verified."
    [(r.ventSizedPerTable7032, "vent sizing based on total drainage fixture units under OPSC Table 703.2"),
     (r.unionsOrEquivalentOnTankPiping, "disconnect fittings for all tank piping")]

/-- Items 13–14. Holding tank construction, durability, standards and ANSI listing;
    alternate holding tank materials under item 14 route to municipal review. -/
def material (r : Record) : Option Finding := do
  if ← r.alternateTankMaterial then
    return .review "Review municipal approval and applicable standards or ANSI-accredited listing for an alternate holding tank material."
  assess "The holding tank uses solid, durable, corrosion-protected, watertight materials meeting recognized standards and ANSI-accredited listing."
    [(r.tankSolidDurableMaterial, "solid durable holding tank material"),
     (r.tankCorrosionDecayProtected, "internal and external corrosion and decay protection"),
     (r.tankConstructionWatertight, "watertight holding tank construction"),
     (r.tankMeetsRecognizedStandards, "nationally recognized standards for the intended use"),
     (r.tankAnsiListed, "listing by an ANSI-accredited listing agency")]

/-- Item 15. Valve accessibility. -/
def valves (r : Record) : Option Finding :=
  assess "All valves in the gray water conservation system are accessible."
    [(r.allValvesAccessible, "accessibility of all valves")]

/-- Common scope and applicability gates for SAM 08-02 / 08-04, including
    p. 2 occupancy and end-use exclusions and item 16 alternate systems.
    Returns `some none` when all gates pass, `some (some f)` for an `.outside`
    or `.review` scope finding, or `none` when required gate evidence is missing. -/
def scope (r : Record) : Option (Option Finding) := do
  if ← r.appealOrAlternate then
    return some (.review "Review the separate appeal or alternate method.")
  if !(← r.samChosen) then
    return some (.outside "The applicant did not select SAM 08-02 / 08-04.")
  let occ ← r.occupancy
  if occ.trimAscii.isEmpty then none
  if occ == "apartment" || occ == "childcare" || occ == "school" then
    return some (.outside "SAM 08-02 / 08-04 does not recognize installations in apartments, childcare facilities or schools.")
  if occ != "residential" && occ != "commercial" then
    return some (.review "Confirm whether this occupancy falls within SAM 08-02 / 08-04 residential or commercial scope.")
  if ← r.apartmentBuilding then
    return some (.outside "SAM 08-02 / 08-04 does not recognize installations in apartments.")
  if ← r.childcareOrSchool then
    if occ == "commercial" then
      return some (.outside "SAM 08-02 / 08-04 does not recognize installations in commercial buildings used for childcare facilities or schools.")
    else
      return some (.review "Confirm whether this residential childcare or school use falls within SAM 08-02 / 08-04.")
  let use ← r.waterUse
  if use.trimAscii.isEmpty then none
  if use == "irrigation" || use == "subsurfaceIrrigation" || use == "landscape" ||
      use == "potable" || use == "laundry" || use == "cooling" then
    return some (.outside "SAM 08-02 / 08-04 addresses gray water reuse only for flushing toilets and urinals.")
  if use != "toiletFlushing" && use != "urinalFlushing" && use != "toiletAndUrinalFlushing" then
    return some (.review "Confirm whether the gray water end use is limited to flushing toilets and urinals.")
  if ← r.otherCollectionOrDistribution then
    return some (.review "Verify local municipal approval for an alternate collection or distribution system.")
  if !(← r.samConfirmed) then
    return some (.review "Confirm SAM 08-02 / 08-04 applicability to this 2026 OPSC permit.")
  return none

private def dispatch (k : Check) (r : Record) : Option Finding :=
  match k with
  | .isolation => isolation r
  | .listing => listing r
  | .discharge => discharge r
  | .installation => installation r
  | .testing => testing r
  | .anchoring => anchoring r
  | .access => access r
  | .signage => signage r
  | .overflow => overflow r
  | .size => sizeCheck r
  | .connections => connections r
  | .material => material r
  | .valves => valves r

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if let some f ← scope r then return f
  dispatch k r

theorem missing_inventory (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

theorem missing_record_confirmed (k : Check) (r : Record) (h : r.recordConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

theorem missing_record_ref (k : Check) (r : Record) (h : r.recordRef = none) :
    evaluate k r = none := by simp [evaluate, guard, h]

private theorem scope_only_review_or_outside (r : Record) (f : Finding)
    (h : scope r = some (some f)) :
    (∃ m, f = .review m) ∨ (∃ m, f = .outside m) := by
  unfold scope at h
  cases hap : r.appealOrAlternate <;> simp [hap] at h
  rename_i ap; cases ap <;> simp at h
  · cases hsc : r.samChosen <;> simp [hsc] at h
    rename_i sc; cases sc <;> simp at h
    · subst h; exact Or.inr ⟨_, rfl⟩
    · cases hocc : r.occupancy <;> simp [hocc] at h
      rename_i occ
      cases hocce : occ.trimAscii.isEmpty <;> simp [hocce] at h
      split at h
      · simp at h; subst h; exact Or.inr ⟨_, rfl⟩
      split at h
      · simp at h; subst h; exact Or.inl ⟨_, rfl⟩
      cases hapt : r.apartmentBuilding <;> simp [hapt] at h
      rename_i apt; cases apt <;> simp at h
      · cases hcs : r.childcareOrSchool <;> simp [hcs] at h
        rename_i cs; cases cs <;> simp at h
        · cases hu : r.waterUse <;> simp [hu] at h
          rename_i u
          cases hue : u.trimAscii.isEmpty <;> simp [hue] at h
          split at h
          · simp at h; subst h; exact Or.inr ⟨_, rfl⟩
          split at h
          · simp at h; subst h; exact Or.inl ⟨_, rfl⟩
          cases hoc : r.otherCollectionOrDistribution <;> simp [hoc] at h
          rename_i oc; cases oc <;> simp at h
          · cases hcf : r.samConfirmed <;> simp [hcf] at h
            rename_i cf; cases cf <;> simp at h
            subst h; exact Or.inl ⟨_, rfl⟩
          · subst h; exact Or.inl ⟨_, rfl⟩
        · split at h <;> (simp at h; subst h)
          · exact Or.inr ⟨_, rfl⟩
          · exact Or.inl ⟨_, rfl⟩
      · subst h; exact Or.inr ⟨_, rfl⟩
  · subst h; exact Or.inl ⟨_, rfl⟩

private theorem scope_pass_iff (r : Record) (h : scope r = some none) :
    r.appealOrAlternate = some false ∧ r.samChosen = some true ∧
    (r.occupancy = some "residential" ∨ r.occupancy = some "commercial") ∧
    r.apartmentBuilding = some false ∧ r.childcareOrSchool = some false ∧
    (r.waterUse = some "toiletFlushing" ∨ r.waterUse = some "urinalFlushing" ∨
      r.waterUse = some "toiletAndUrinalFlushing") ∧
    r.otherCollectionOrDistribution = some false ∧ r.samConfirmed = some true := by
  unfold scope at h
  cases hap : r.appealOrAlternate <;> simp [hap] at h
  rename_i ap; cases ap <;> simp at h
  cases hsc : r.samChosen <;> simp [hsc] at h
  rename_i sc; cases sc <;> simp at h
  cases hocc : r.occupancy <;> simp [hocc] at h
  rename_i occ
  cases hocce : occ.trimAscii.isEmpty <;> simp [hocce] at h
  split at h
  · simp at h
  split at h
  · simp at h
  rename_i hrc
  cases hapt : r.apartmentBuilding <;> simp [hapt] at h
  rename_i apt; cases apt <;> simp at h
  cases hcs : r.childcareOrSchool <;> simp [hcs] at h
  rename_i cs; cases cs
  · cases hu : r.waterUse <;> simp [hu] at h
    rename_i u
    cases hue : u.trimAscii.isEmpty <;> simp [hue] at h
    split at h
    · simp at h
    split at h
    · simp at h
    rename_i hfl
    cases hoc : r.otherCollectionOrDistribution <;> simp [hoc] at h
    rename_i oc; cases oc <;> simp at h
    cases hcf : r.samConfirmed <;> simp [hcf] at h
    rename_i cf; cases cf <;> simp at h
    refine ⟨rfl, rfl, ?_, rfl, rfl, ?_, rfl, rfl⟩
    · by_cases hr : occ = "residential"
      · exact Or.inl (congrArg some hr)
      · by_cases hc : occ = "commercial"
        · exact Or.inr (congrArg some hc)
        · exact absurd ⟨hr, hc⟩ hrc
    · by_cases ht : u = "toiletFlushing"
      · exact Or.inl (congrArg some ht)
      · by_cases hur : u = "urinalFlushing"
        · exact Or.inr (Or.inl (congrArg some hur))
        · by_cases hb : u = "toiletAndUrinalFlushing"
          · exact Or.inr (Or.inr (congrArg some hb))
          · exact absurd ⟨⟨ht, hur⟩, hb⟩ hfl
  · simp at h
    split at h <;> simp at h

private theorem evaluate_dispatch (k : Check) (r : Record) (f : Finding)
    (hf : ∀ msg, f ≠ .review msg ∧ f ≠ .outside msg)
    (h : evaluate k r = some f) :
    r.recordConfirmed = some true ∧ r.inventoryConfirmed = some true ∧
    scope r = some none ∧ dispatch k r = some f := by
  unfold evaluate at h
  cases hg : (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  · have hfail : (failure : Option Unit) = none := rfl
    simp [guard, hg, hfail] at h
  · simp [guard, hg] at h
    have hrec : r.recordConfirmed = some true ∧ r.inventoryConfirmed = some true := by
      simp [Bool.and_eq_true] at hg
      exact ⟨hg.1.1, hg.1.2⟩
    cases hs : scope r with
    | none => simp [hs] at h
    | some mf =>
      cases mf with
      | none =>
        simp [hs] at h
        exact ⟨hrec.1, hrec.2, rfl, h⟩
      | some sf =>
        simp [hs] at h
        subst h
        rcases scope_only_review_or_outside r sf hs with ⟨m, rfl⟩ | ⟨m, rfl⟩
        · exact absurd rfl (hf m).1
        · exact absurd rfl (hf m).2

theorem met_requires_scope (k : Check) (r : Record) (msg : String)
    (h : evaluate k r = some (.met msg)) :
    r.recordConfirmed = some true ∧ r.inventoryConfirmed = some true ∧
    r.appealOrAlternate = some false ∧ r.samChosen = some true ∧
    (r.occupancy = some "residential" ∨ r.occupancy = some "commercial") ∧
    r.apartmentBuilding = some false ∧ r.childcareOrSchool = some false ∧
    (r.waterUse = some "toiletFlushing" ∨ r.waterUse = some "urinalFlushing" ∨
      r.waterUse = some "toiletAndUrinalFlushing") ∧
    r.otherCollectionOrDistribution = some false ∧ r.samConfirmed = some true := by
  have hd := evaluate_dispatch k r (.met msg) (by intro m; simp) h
  have hs := scope_pass_iff r hd.2.2.1
  exact ⟨hd.1, hd.2.1, hs.1, hs.2.1, hs.2.2.1, hs.2.2.2.1, hs.2.2.2.2.1,
    hs.2.2.2.2.2.1, hs.2.2.2.2.2.2.1, hs.2.2.2.2.2.2.2⟩

theorem size_met_implies_positive_and_le (r : Record) (msg : String)
    (h : evaluate .size r = some (.met msg)) :
    ∃ i o, r.inletUm = some i ∧ r.overflowUm = some o ∧
      0 < i.low ∧ 0 < o.low ∧ i.high ≤ o.low := by
  have hs := (evaluate_dispatch .size r (.met msg) (by intro m; simp) h).2.2.2
  simp [dispatch, sizeCheck] at hs
  cases hi : r.inletUm <;> simp [hi] at hs
  rename_i i
  cases ho : r.overflowUm <;> simp [ho] at hs
  rename_i o
  by_cases hpos : 0 < i.low ∧ 0 < o.low
  · simp [guard, hpos, overflowSize] at hs
    split at hs
    · simp at hs
    split at hs
    · exact ⟨i, o, rfl, rfl, hpos.1, hpos.2, by assumption⟩
    · simp at hs
  · have hfail : (failure : Option Unit) = none := rfl
    simp [guard, hpos, hfail] at hs

theorem size_failed_implies_positive_and_lt (r : Record) (msg : String)
    (h : evaluate .size r = some (.failed msg)) :
    ∃ i o, r.inletUm = some i ∧ r.overflowUm = some o ∧
      0 < i.low ∧ 0 < o.low ∧ o.high < i.low := by
  have hs := (evaluate_dispatch .size r (.failed msg) (by intro m; simp) h).2.2.2
  simp [dispatch, sizeCheck] at hs
  cases hi : r.inletUm <;> simp [hi] at hs
  rename_i i
  cases ho : r.overflowUm <;> simp [ho] at hs
  rename_i o
  by_cases hpos : 0 < i.low ∧ 0 < o.low
  · simp [guard, hpos, overflowSize] at hs
    split at hs
    · exact ⟨i, o, rfl, rfl, hpos.1, hpos.2, by assumption⟩
    · split at hs <;> simp at hs
  · have hfail : (failure : Option Unit) = none := rfl
    simp [guard, hpos, hfail] at hs

theorem alternate_material_never_met (r : Record) (msg : String)
    (halt : r.alternateTankMaterial = some true) :
    evaluate .material r ≠ some (.met msg) := by
  intro h
  have hm := (evaluate_dispatch .material r (.met msg) (by intro m; simp) h).2.2.2
  simp [dispatch, material, halt] at hm

theorem other_system_never_met (k : Check) (r : Record) (msg : String)
    (hother : r.otherCollectionOrDistribution = some true) :
    evaluate k r ≠ some (.met msg) := by
  intro h
  have hs := (met_requires_scope k r msg h).2.2.2.2.2.2.2.2.1
  rw [hother] at hs
  contradiction

def metrics (k : Check) (r : Record) : Json :=
  match k with
  | .isolation => Json.mkObj [
      ("approvedSourcesOnly", toJson r.approvedSourcesOnly),
      ("includesToiletOrUrinalWaste", toJson r.includesToiletOrUrinalWaste),
      ("includesKitchenOrDishwasherWaste", toJson r.includesKitchenOrDishwasherWaste),
      ("includesOtherContaminatedWaste", toJson r.includesOtherContaminatedWaste),
      ("directPotableConnection", toJson r.directPotableConnection)]
  | .listing => Json.mkObj [
      ("otherOpscRequirementsMet", toJson r.otherOpscRequirementsMet),
      ("listedNsf350", toJson r.listedNsf350),
      ("listedZ1324", toJson r.listedZ1324),
      ("listedCsaB128", toJson r.listedCsaB128),
      ("listedAnsiProgram", toJson r.listedAnsiProgram),
      ("standardsEditionConfirmed", toJson r.standardsEditionConfirmed),
      ("standardSystemComponents", toJson r.standardSystemComponents),
      ("componentsOpscOrAnsiListed", toJson r.componentsOpscOrAnsiListed)]
  | .discharge => Json.mkObj [
      ("dischargesOutsideStructure", toJson r.dischargesOutsideStructure),
      ("deqApproved", toJson r.deqApproved)]
  | .installation => Json.mkObj [
      ("componentsManufacturerIdentified", toJson r.componentsManufacturerIdentified),
      ("installationMatchesManufacturer", toJson r.installationMatchesManufacturer),
      ("installationMatchesListing", toJson r.installationMatchesListing)]
  | .testing => Json.mkObj [
      ("flowTestPerformed", toJson r.flowTestPerformed),
      ("linesAndComponentsWatertight", toJson r.linesAndComponentsWatertight)]
  | .anchoring => Json.mkObj [
      ("tankInstalledPerInstructions", toJson r.tankInstalledPerInstructions),
      ("tankInstalledPerListing", toJson r.tankInstalledPerListing),
      ("tankAnchoredAgainstOverturning", toJson r.tankAnchoredAgainstOverturning),
      ("tankFilledToOverflowForInspection", toJson r.tankFilledToOverflowForInspection),
      ("tankSeamsAndJointsExposed", toJson r.tankSeamsAndJointsExposed),
      ("tankWatertightDuringInspection", toJson r.tankWatertightDuringInspection)]
  | .access => Json.mkObj [
      ("tankVentedPerChapter9", toJson r.tankVentedPerChapter9),
      ("lockingGasketedAccess", toJson r.lockingGasketedAccess),
      ("approvedEquivalentAccess", toJson r.approvedEquivalentAccess),
      ("accessAllowsInspectionAndCleaning", toJson r.accessAllowsInspectionAndCleaning)]
  | .signage => Json.mkObj [
      ("ratedCapacityMarked", toJson r.ratedCapacityMarked),
      ("nonpotableSignMarked", toJson r.nonpotableSignMarked)]
  | .overflow => Json.mkObj [
      ("hasOverflowDrain", toJson r.hasOverflowDrain),
      ("overflowGravityDrain", toJson r.overflowGravityDrain),
      ("backwaterValveProtected", toJson r.backwaterValveProtected),
      ("overflowConnectedToBuildingDrainOrSewer", toJson r.overflowConnectedToBuildingDrainOrSewer),
      ("hasSepticTank", toJson r.hasSepticTank),
      ("overflowUpstreamOfSeptic", toJson r.overflowUpstreamOfSeptic),
      ("overflowHasShutoffValve", toJson r.overflowHasShutoffValve)]
  | .size => Json.mkObj [
      ("inletUm", toJson r.inletUm),
      ("overflowUm", toJson r.overflowUm)]
  | .connections => Json.mkObj [
      ("ventSizedPerTable7032", toJson r.ventSizedPerTable7032),
      ("unionsOrEquivalentOnTankPiping", toJson r.unionsOrEquivalentOnTankPiping)]
  | .material => Json.mkObj [
      ("alternateTankMaterial", toJson r.alternateTankMaterial),
      ("tankSolidDurableMaterial", toJson r.tankSolidDurableMaterial),
      ("tankCorrosionDecayProtected", toJson r.tankCorrosionDecayProtected),
      ("tankConstructionWatertight", toJson r.tankConstructionWatertight),
      ("tankMeetsRecognizedStandards", toJson r.tankMeetsRecognizedStandards),
      ("tankAnsiListed", toJson r.tankAnsiListed)]
  | .valves => Json.mkObj [
      ("allValvesAccessible", toJson r.allValvesAccessible)]

theorem metrics_ignore_strings (k : Check) (r : Record) (ref occ use : Option String) :
    metrics k { r with recordRef := ref, occupancy := occ, waterUse := use } = metrics k r := by
  cases k <;> rfl

section Tests

private def tag : Option Finding → String
  | some (.met _) => "met" | some (.failed _) => "failed"
  | some (.review _) => "review" | some (.outside _) => "outside" | none => "missing"

private def allChecks : List Check :=
  [.isolation, .listing, .discharge, .installation, .testing, .anchoring,
   .access, .signage, .overflow, .size, .connections, .material, .valves]

private def base : Record :=
  { recordRef := some "GW-T1", recordConfirmed := some true, inventoryConfirmed := some true,
    samChosen := some true, samConfirmed := some true, appealOrAlternate := some false,
    occupancy := some "commercial", apartmentBuilding := some false,
    childcareOrSchool := some false, waterUse := some "toiletAndUrinalFlushing",
    otherCollectionOrDistribution := some false }

private def surveyed : Record :=
  { base with
    approvedSourcesOnly := some true, includesToiletOrUrinalWaste := some false,
    includesKitchenOrDishwasherWaste := some false, includesOtherContaminatedWaste := some false,
    directPotableConnection := some false,
    otherOpscRequirementsMet := some true, listedNsf350 := some true,
    standardsEditionConfirmed := some true, standardSystemComponents := some true,
    componentsOpscOrAnsiListed := some true,
    dischargesOutsideStructure := some false,
    componentsManufacturerIdentified := some true, installationMatchesManufacturer := some true,
    installationMatchesListing := some true,
    flowTestPerformed := some true, linesAndComponentsWatertight := some true,
    tankInstalledPerInstructions := some true, tankInstalledPerListing := some true,
    tankAnchoredAgainstOverturning := some true, tankFilledToOverflowForInspection := some true,
    tankSeamsAndJointsExposed := some true, tankWatertightDuringInspection := some true,
    tankVentedPerChapter9 := some true, lockingGasketedAccess := some true,
    accessAllowsInspectionAndCleaning := some true,
    ratedCapacityMarked := some true, nonpotableSignMarked := some true,
    hasOverflowDrain := some true, overflowGravityDrain := some true,
    backwaterValveProtected := some true, overflowConnectedToBuildingDrainOrSewer := some true,
    hasSepticTank := some false, overflowHasShutoffValve := some false,
    inletUm := some ⟨50800, 0⟩, overflowUm := some ⟨50800, 0⟩,
    ventSizedPerTable7032 := some true, unionsOrEquivalentOnTankPiping := some true,
    alternateTankMaterial := some false, tankSolidDurableMaterial := some true,
    tankCorrosionDecayProtected := some true, tankConstructionWatertight := some true,
    tankMeetsRecognizedStandards := some true, tankAnsiListed := some true,
    allValvesAccessible := some true }

-- Common gate and missing evidence checks across every Check constructor.
#guard allChecks.all fun k =>
  tag (evaluate k surveyed) == "met" &&
  tag (evaluate k base) == "missing" &&
  tag (evaluate k { surveyed with recordRef := none }) == "missing" &&
  tag (evaluate k { surveyed with recordRef := some " " }) == "missing" &&
  tag (evaluate k { surveyed with recordConfirmed := some false }) == "missing" &&
  tag (evaluate k { surveyed with inventoryConfirmed := none }) == "missing" &&
  tag (evaluate k { surveyed with appealOrAlternate := none }) == "missing" &&
  tag (evaluate k { surveyed with appealOrAlternate := some true }) == "review" &&
  tag (evaluate k { surveyed with samChosen := none }) == "missing" &&
  tag (evaluate k { surveyed with samChosen := some false }) == "outside" &&
  tag (evaluate k { surveyed with occupancy := none }) == "missing" &&
  tag (evaluate k { surveyed with occupancy := some "  " }) == "missing" &&
  tag (evaluate k { surveyed with occupancy := some "apartment" }) == "outside" &&
  tag (evaluate k { surveyed with occupancy := some "childcare" }) == "outside" &&
  tag (evaluate k { surveyed with occupancy := some "school" }) == "outside" &&
  tag (evaluate k { surveyed with occupancy := some "industrial" }) == "review" &&
  tag (evaluate k { surveyed with apartmentBuilding := none }) == "missing" &&
  tag (evaluate k { surveyed with apartmentBuilding := some true }) == "outside" &&
  tag (evaluate k { surveyed with childcareOrSchool := none }) == "missing" &&
  tag (evaluate k { surveyed with childcareOrSchool := some true }) == "outside" &&
  tag (evaluate k { surveyed with occupancy := some "residential", childcareOrSchool := some true }) == "review" &&
  tag (evaluate k { surveyed with waterUse := none }) == "missing" &&
  tag (evaluate k { surveyed with waterUse := some "irrigation" }) == "outside" &&
  tag (evaluate k { surveyed with waterUse := some "other" }) == "review" &&
  tag (evaluate k { surveyed with otherCollectionOrDistribution := none }) == "missing" &&
  tag (evaluate k { surveyed with otherCollectionOrDistribution := some true }) == "review" &&
  tag (evaluate k { surveyed with samConfirmed := none }) == "missing" &&
  tag (evaluate k { surveyed with samConfirmed := some false }) == "review"

-- Accepted occupancy and end-use combinations.
#guard ["residential", "commercial"].all fun occ =>
  ["toiletFlushing", "urinalFlushing", "toiletAndUrinalFlushing"].all fun u =>
    tag (evaluate .valves { surveyed with occupancy := some occ, waterUse := some u }) == "met"

-- Isolation checks (p. 2 intro).
#guard tag (evaluate .isolation { surveyed with approvedSourcesOnly := none }) == "missing"
#guard tag (evaluate .isolation { surveyed with approvedSourcesOnly := some false }) == "failed"
#guard tag (evaluate .isolation { surveyed with includesToiletOrUrinalWaste := some true }) == "failed"
#guard tag (evaluate .isolation { surveyed with includesKitchenOrDishwasherWaste := some true }) == "failed"
#guard tag (evaluate .isolation { surveyed with includesOtherContaminatedWaste := some true }) == "failed"
#guard tag (evaluate .isolation { surveyed with directPotableConnection := some true }) == "failed"

-- Listing checks (items 1–3).
#guard tag (evaluate .listing { surveyed with otherOpscRequirementsMet := some false }) == "failed"
#guard tag (evaluate .listing { surveyed with componentsOpscOrAnsiListed := some false }) == "failed"
#guard tag (evaluate .listing { surveyed with listedNsf350 := none }) == "missing"
#guard tag (evaluate .listing { surveyed with listedNsf350 := some false }) == "missing"
#guard tag (evaluate .listing { surveyed with
  listedNsf350 := some false, listedZ1324 := some false,
  listedCsaB128 := some false, listedAnsiProgram := some false }) == "failed"
#guard tag (evaluate .listing { surveyed with listedNsf350 := none, listedZ1324 := some true }) == "met"
#guard tag (evaluate .listing { surveyed with listedNsf350 := none, listedCsaB128 := some true }) == "met"
#guard tag (evaluate .listing { surveyed with standardsEditionConfirmed := none }) == "missing"
#guard tag (evaluate .listing { surveyed with standardsEditionConfirmed := some false }) == "review"
#guard tag (evaluate .listing { surveyed with
  listedNsf350 := none, listedAnsiProgram := some true, standardsEditionConfirmed := none }) == "met"
#guard tag (evaluate .listing { surveyed with standardSystemComponents := none }) == "missing"
#guard tag (evaluate .listing { surveyed with standardSystemComponents := some false }) == "review"

-- Discharge checks (item 4).
#guard tag (evaluate .discharge { surveyed with dischargesOutsideStructure := none }) == "missing"
#guard tag (evaluate .discharge { surveyed with dischargesOutsideStructure := some true, deqApproved := none }) == "missing"
#guard tag (evaluate .discharge { surveyed with dischargesOutsideStructure := some true, deqApproved := some false }) == "failed"
#guard tag (evaluate .discharge { surveyed with dischargesOutsideStructure := some true, deqApproved := some true }) == "met"

-- Installation, testing, anchoring, access, signage checks (items 5–10).
#guard tag (evaluate .installation { surveyed with componentsManufacturerIdentified := some false }) == "failed"
#guard tag (evaluate .installation { surveyed with installationMatchesListing := some false }) == "failed"
#guard tag (evaluate .testing { surveyed with flowTestPerformed := some false }) == "failed"
#guard tag (evaluate .testing { surveyed with linesAndComponentsWatertight := some false }) == "failed"
#guard tag (evaluate .anchoring { surveyed with tankAnchoredAgainstOverturning := some false }) == "failed"
#guard tag (evaluate .anchoring { surveyed with tankSeamsAndJointsExposed := some false }) == "failed"
#guard tag (evaluate .access { surveyed with tankVentedPerChapter9 := some false }) == "failed"
#guard tag (evaluate .access { surveyed with lockingGasketedAccess := some false }) == "missing"
#guard tag (evaluate .access { surveyed with lockingGasketedAccess := some false, approvedEquivalentAccess := some false }) == "failed"
#guard tag (evaluate .access { surveyed with lockingGasketedAccess := some false, approvedEquivalentAccess := some true }) == "met"
#guard tag (evaluate .access { surveyed with accessAllowsInspectionAndCleaning := some false }) == "failed"
#guard tag (evaluate .signage { surveyed with ratedCapacityMarked := some false }) == "failed"
#guard tag (evaluate .signage { surveyed with nonpotableSignMarked := some false }) == "failed"

-- Overflow checks (item 11).
#guard tag (evaluate .overflow { surveyed with hasSepticTank := none }) == "missing"
#guard tag (evaluate .overflow { surveyed with hasSepticTank := some true, overflowUpstreamOfSeptic := none }) == "missing"
#guard tag (evaluate .overflow { surveyed with hasSepticTank := some true, overflowUpstreamOfSeptic := some false }) == "failed"
#guard tag (evaluate .overflow { surveyed with hasSepticTank := some true, overflowUpstreamOfSeptic := some true }) == "met"
#guard tag (evaluate .overflow { surveyed with backwaterValveProtected := some false }) == "failed"
#guard tag (evaluate .overflow { surveyed with overflowHasShutoffValve := some true }) == "failed"

-- Sizing checks (item 12): positive lower bounds and interval comparison.
#guard tag (evaluate .size { surveyed with inletUm := none }) == "missing"
#guard tag (evaluate .size { surveyed with overflowUm := none }) == "missing"
#guard tag (evaluate .size { surveyed with inletUm := some ⟨0, 0⟩ }) == "missing"
#guard tag (evaluate .size { surveyed with overflowUm := some ⟨0, 0⟩ }) == "missing"
#guard tag (evaluate .size { surveyed with inletUm := some ⟨50800, 50800⟩ }) == "missing"
#guard tag (evaluate .size { surveyed with overflowUm := some ⟨50800, 50801⟩ }) == "missing"
#guard tag (evaluate .size { surveyed with inletUm := some ⟨50800, 0⟩, overflowUm := some ⟨76200, 0⟩ }) == "met"
#guard tag (evaluate .size { surveyed with inletUm := some ⟨50800, 100⟩, overflowUm := some ⟨51000, 100⟩ }) == "met"
#guard tag (evaluate .size { surveyed with inletUm := some ⟨50800, 0⟩, overflowUm := some ⟨38100, 0⟩ }) == "failed"
#guard tag (evaluate .size { surveyed with inletUm := some ⟨50800, 100⟩, overflowUm := some ⟨50599, 100⟩ }) == "failed"
#guard tag (evaluate .size { surveyed with inletUm := some ⟨50800, 100⟩, overflowUm := some ⟨50800, 100⟩ }) == "review"
#guard tag (evaluate .size { surveyed with inletUm := some ⟨50800, 100⟩, overflowUm := some ⟨50600, 100⟩ }) == "review"
#guard tag (evaluate .size { surveyed with inletUm := some ⟨50800, 100⟩, overflowUm := some ⟨50999, 100⟩ }) == "review"

-- Connections, material (13–14), and valves (15) checks.
#guard tag (evaluate .connections { surveyed with ventSizedPerTable7032 := none }) == "missing"
#guard tag (evaluate .connections { surveyed with ventSizedPerTable7032 := some false }) == "failed"
#guard tag (evaluate .connections { surveyed with unionsOrEquivalentOnTankPiping := some false }) == "failed"
#guard tag (evaluate .material { surveyed with alternateTankMaterial := none }) == "missing"
#guard tag (evaluate .material { surveyed with alternateTankMaterial := some true }) == "review"
#guard tag (evaluate .material { base with alternateTankMaterial := some true }) == "review"
#guard tag (evaluate .material { surveyed with tankCorrosionDecayProtected := some false }) == "failed"
#guard tag (evaluate .material { surveyed with tankAnsiListed := some false }) == "failed"
#guard tag (evaluate .valves { surveyed with allValvesAccessible := none }) == "missing"
#guard tag (evaluate .valves { surveyed with allValvesAccessible := some false }) == "failed"

-- JSON round-trip check.
#guard (fromJson? (α := Record) (toJson surveyed)).toOption.map
  (fun r => tag (evaluate .size r)) == some "met"

end Tests
end Oregon.Building.GrayWater
