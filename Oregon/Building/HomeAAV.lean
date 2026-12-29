import Oregon.Building.Garage

/-! Oregon BCD, SAM 07-01, updated 2026-10-01, p. 3, scope items 1–10.
    The parent rule selects the 2026 OPSC. Each finding addresses one
    aspect of a chosen method. Accessory structures need separate review.
    https://www.oregon.gov/bcd/codes-stand/Documents/sam-07-01-airadmittancevalves.pdf -/
namespace Oregon.Building.HomeAAV
open Lean Equipment
open Garage (Reading)

inductive Check where
  | workmanship | grouping | rating | elevation | connection | access | stack | prohibited | standards
  deriving DecidableEq

/-- One valve, all fixtures it vents and their drains, and the reviewed
    plumbing system. Only count, level, minimum rise and plenum status
    come from IFC. Confirm the remaining facts independently. -/
structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  samChosen : Option Bool := none
  samConfirmed : Option Bool := none
  appealOrAlternate : Option Bool := none
  /-- detachedOneFamily, detachedTwoFamily, townhouse, rowHouse or accessory. -/
  dwellingType : Option String := none
  /-- construction, alteration or repair. -/
  workScope : Option String := none
  atMostThreeStoriesAboveGrade : Option Bool := none
  separateEgress : Option Bool := none
  workmanlike : Option Bool := none
  otherOpscRequirementsMet : Option Bool := none
  applicableStandardsMet : Option Bool := none
  manufacturerInstructionsFollowed : Option Bool := none
  fixtureCount : Option Nat := none
  /-- The served fixtures form one plumbing group within this dwelling. -/
  fixtureGroupConfirmed : Option Bool := none
  sameLevel : Option Bool := none
  ratedForVentSize : Option Bool := none
  /-- Smallest vertical rise from any served drain to the valve, in µm. -/
  minimumRiseUm : Option Reading := none
  developedLengthWithinLimit : Option Bool := none
  inspectionAccess : Option Bool := none
  maintenanceAccess : Option Bool := none
  removalAccess : Option Bool := none
  spaceVentilated : Option Bool := none
  airCanEnterValve : Option Bool := none
  /-- Each reviewed system has an OPSC stack vent open to outdoor air. -/
  outdoorStackVent : Option Bool := none
  servesSump : Option Bool := none
  servesChemicalWaste : Option Bool := none
  inAirPlenum : Option Bool := none
  /-- The listing covers the actual use and the documented ASSE route. -/
  listedForApplication : Option Bool := none
  standardsEditionConfirmed : Option Bool := none
  nsf14Met : Option Bool := none
  asse1050Met : Option Bool := none
  asse1051Met : Option Bool := none
  deriving FromJson, ToJson, Inhabited

-- Item 5. Decide only when the whole interval agrees under both printed units.
def fourInchesUm : Nat := 4 * 25400
def metricRiseUm : Nat := 102 * 1000

def elevation (d : Reading) : Finding :=
  if d.high < fourInchesUm then .failed "The valve is too low above a served drain."
  else if metricRiseUm ≤ d.low then .met "The minimum rise meets both printed limits."
  else .review "Resolve measurement uncertainty or the difference between 4 inches and 102 mm."

theorem elevation_sound (d : Reading) (x : Nat) (hx : d.low ≤ x ∧ x ≤ d.high) :
    ((elevation d).value = some 1 → 102000 ≤ x) ∧
    ((elevation d).value = some 0 → x < 101600) ∧
    (101600 ≤ x → x < 102000 → (elevation d).value = none) := by
  unfold elevation fourInchesUm metricRiseUm
  repeat' split
  all_goals simp_all [Finding.value] <;> omega

/-- Item 10 allows either ASSE standard. A missing second result matters
    only when the first result does not establish the performance route. -/
def standards (r : Record) : Option Finding := do
  if !(← r.standardsEditionConfirmed) then return .review "Verify the cited 2009 editions."
  if !(← r.nsf14Met) then return .failed "The record identifies a deficiency under NSF 14-2009."
  match r.asse1050Met, r.asse1051Met with
  | some true, _ | _, some true =>
    if !(← r.listedForApplication) then return .review "Verify listing coverage for this application."
    return .met "The record supports NSF 14 and an ASSE performance standard for this use."
  | some false, some false => return .failed "Neither ASSE performance standard is met."
  | _, _ => none

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if ← r.appealOrAlternate then return .review "Review the separate appeal or alternate method."
  if !(← r.samChosen) then return .outside "The applicant did not select SAM 07-01."
  let kind ← r.dwellingType
  guard (!kind.trimAscii.isEmpty)
  if kind == "accessory" then return .review "Verify the accessory structure and its associated dwelling."
  if ["commercial", "industrial", "multifamily"].contains kind then
    return .outside "This building type falls outside the dwelling method."
  if !["detachedOneFamily", "detachedTwoFamily", "townhouse", "rowHouse"].contains kind then
    return .review "Identify the dwelling type covered by the method."
  if !(← r.atMostThreeStoriesAboveGrade) then return .outside "The dwelling exceeds three stories above grade."
  if !(← r.separateEgress) then return .outside "The dwelling lacks separate egress."
  let work ← r.workScope
  guard (!work.trimAscii.isEmpty)
  if !["construction", "alteration", "repair"].contains work then
    return .review "Check whether this work falls within the method."
  if !(← r.samConfirmed) then return .review "Confirm SAM 07-01 applicability to this 2026 OPSC permit."
  match k with
  | .workmanship =>
    assess "The review covers workmanship, other OPSC duties, standards and installation instructions."
      [(r.workmanlike, "workmanship"), (r.otherOpscRequirementsMet, "other OPSC requirements"),
       (r.applicableStandardsMet, "applicable standards"),
       (r.manufacturerInstructionsFollowed, "manufacturer instructions")]
  | .grouping =>
    let n ← r.fixtureCount
    guard (n > 0)
    if n > 3 then return .failed "The valve serves more than three fixtures."
    if n == 1 then return .met "The valve serves one fixture."
    assess "The fixtures form one group on one level within the dwelling."
      [(r.fixtureGroupConfirmed, "fixture grouping within the dwelling"), (r.sameLevel, "a common level")]
  | .rating =>
    assess "The valve rating matches the connected vent size under the applicable standard."
      [(r.ratedForVentSize, "valve rating for the connected vent size")]
  | .elevation =>
    let d ← r.minimumRiseUm
    guard (d.error ≤ d.value)
    return elevation d
  | .connection =>
    assess "The reviewed vent connection stays within its developed length limit."
      [(r.developedLengthWithinLimit, "vent connection developed length")]
  | .access =>
    assess "The valve is accessible for service and can draw air from a ventilated space."
      [(r.inspectionAccess, "inspection access"), (r.maintenanceAccess, "maintenance access"),
       (r.removalAccess, "removal access"), (r.spaceVentilated, "space ventilation"),
       (r.airCanEnterValve, "air entry at the valve")]
  | .stack =>
    assess "Each reviewed system has at least one stack vent open to outdoor air."
      [(r.outdoorStackVent, "outdoor stack vent provision for each system")]
  | .prohibited =>
    assess "The record excludes sump and chemical waste service and supply or return air plenums."
      [(r.servesSump.map (!·), "sump service"), (r.servesChemicalWaste.map (!·), "chemical waste service"),
       (r.inAirPlenum.map (!·), "supply or return air plenum placement")]
  | .standards => standards r

theorem missing_inventory (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

def metrics (k : Check) (r : Record) : Json :=
  match k with
  | .workmanship => Json.mkObj [
      ("workmanlike", toJson r.workmanlike), ("otherOpscRequirementsMet", toJson r.otherOpscRequirementsMet),
      ("applicableStandardsMet", toJson r.applicableStandardsMet),
      ("manufacturerInstructionsFollowed", toJson r.manufacturerInstructionsFollowed)]
  | .grouping => Json.mkObj [
      ("fixtureCount", toJson r.fixtureCount), ("fixtureGroupConfirmed", toJson r.fixtureGroupConfirmed),
      ("sameLevel", toJson r.sameLevel)]
  | .rating => Json.mkObj [("ratedForVentSize", toJson r.ratedForVentSize)]
  | .elevation => Json.mkObj [
      ("minimumRiseUm", toJson r.minimumRiseUm), ("fourInchesUm", toJson fourInchesUm),
      ("metricRiseUm", toJson metricRiseUm)]
  | .connection => Json.mkObj [("developedLengthWithinLimit", toJson r.developedLengthWithinLimit)]
  | .access => Json.mkObj [
      ("inspectionAccess", toJson r.inspectionAccess), ("maintenanceAccess", toJson r.maintenanceAccess),
      ("removalAccess", toJson r.removalAccess), ("spaceVentilated", toJson r.spaceVentilated),
      ("airCanEnterValve", toJson r.airCanEnterValve)]
  | .stack => Json.mkObj [("outdoorStackVent", toJson r.outdoorStackVent)]
  | .prohibited => Json.mkObj [
      ("servesSump", toJson r.servesSump), ("servesChemicalWaste", toJson r.servesChemicalWaste),
      ("inAirPlenum", toJson r.inAirPlenum)]
  | .standards => Json.mkObj [
      ("listedForApplication", toJson r.listedForApplication),
      ("standardsEditionConfirmed", toJson r.standardsEditionConfirmed), ("nsf14Met", toJson r.nsf14Met),
      ("asse1050Met", toJson r.asse1050Met), ("asse1051Met", toJson r.asse1051Met)]

theorem metrics_ignore_strings (k : Check) (r : Record) (ref kind work : Option String) :
    metrics k { r with recordRef := ref, dwellingType := kind, workScope := work } = metrics k r := by
  cases k <;> rfl

section Tests

private def tag : Option Finding → String
  | some (.met _) => "met" | some (.failed _) => "failed"
  | some (.review _) => "review" | some (.outside _) => "outside" | none => "missing"

private def base : Record :=
  { recordRef := some "AV-1", recordConfirmed := some true, inventoryConfirmed := some true,
    samChosen := some true, samConfirmed := some true, appealOrAlternate := some false,
    dwellingType := some "detachedOneFamily", workScope := some "construction",
    atMostThreeStoriesAboveGrade := some true, separateEgress := some true }

private def surveyed : Record :=
  { base with
    workmanlike := some true, otherOpscRequirementsMet := some true, applicableStandardsMet := some true,
    manufacturerInstructionsFollowed := some true, fixtureCount := some 3, fixtureGroupConfirmed := some true,
    sameLevel := some true, ratedForVentSize := some true, minimumRiseUm := some ⟨102000, 0⟩,
    developedLengthWithinLimit := some true, inspectionAccess := some true, maintenanceAccess := some true,
    removalAccess := some true, spaceVentilated := some true, airCanEnterValve := some true,
    outdoorStackVent := some true, servesSump := some false, servesChemicalWaste := some false,
    inAirPlenum := some false, listedForApplication := some true, standardsEditionConfirmed := some true,
    nsf14Met := some true, asse1051Met := some true }

#guard [Check.workmanship, .grouping, .rating, .elevation, .connection, .access, .stack,
    .prohibited, .standards].all fun k =>
  tag (evaluate k surveyed) == "met" &&
  tag (evaluate k base) == "missing" &&
  tag (evaluate k { surveyed with recordRef := some " " }) == "missing" &&
  tag (evaluate k { surveyed with recordConfirmed := some false }) == "missing" &&
  tag (evaluate k { surveyed with inventoryConfirmed := none }) == "missing" &&
  tag (evaluate k { surveyed with samChosen := some false }) == "outside" &&
  tag (evaluate k { surveyed with samConfirmed := some false }) == "review" &&
  tag (evaluate k { surveyed with appealOrAlternate := some true }) == "review" &&
  tag (evaluate k { surveyed with appealOrAlternate := none }) == "missing" &&
  tag (evaluate k { surveyed with dwellingType := some "accessory" }) == "review" &&
  tag (evaluate k { surveyed with dwellingType := some "commercial" }) == "outside" &&
  tag (evaluate k { surveyed with dwellingType := some "unknown" }) == "review" &&
  tag (evaluate k { surveyed with workScope := some "unknown" }) == "review" &&
  tag (evaluate k { surveyed with atMostThreeStoriesAboveGrade := none }) == "missing" &&
  tag (evaluate k { surveyed with atMostThreeStoriesAboveGrade := some false }) == "outside" &&
  tag (evaluate k { surveyed with separateEgress := some false }) == "outside"

#guard ["detachedTwoFamily", "townhouse", "rowHouse"].all fun kind =>
  ["alteration", "repair"].all fun work =>
    tag (evaluate .rating { surveyed with dwellingType := some kind, workScope := some work }) == "met"
#guard tag (evaluate .workmanship { surveyed with otherOpscRequirementsMet := some false }) == "failed"
#guard tag (evaluate .grouping { base with fixtureCount := some 0 }) == "missing"
#guard tag (evaluate .grouping { base with fixtureCount := some 1 }) == "met"
#guard tag (evaluate .grouping { surveyed with fixtureCount := some 2, sameLevel := none }) == "missing"
#guard tag (evaluate .grouping { surveyed with sameLevel := some false }) == "failed"
#guard tag (evaluate .grouping { surveyed with fixtureGroupConfirmed := some false }) == "failed"
#guard tag (evaluate .grouping { base with fixtureCount := some 4 }) == "failed"
#guard tag (evaluate .rating { surveyed with ratedForVentSize := some false }) == "failed"
#guard tag (evaluate .elevation { surveyed with minimumRiseUm := some ⟨1, 2⟩ }) == "missing"
#guard tag (evaluate .elevation { surveyed with minimumRiseUm := some ⟨101598, 1⟩ }) == "failed"
#guard [⟨101600, 0⟩, ⟨101999, 0⟩, ⟨102000, 1⟩, ⟨101800, 300⟩].all fun d =>
  tag (evaluate .elevation { surveyed with minimumRiseUm := some d }) == "review"
#guard tag (evaluate .elevation { surveyed with minimumRiseUm := some ⟨102001, 1⟩ }) == "met"
#guard tag (evaluate .connection { surveyed with developedLengthWithinLimit := some false }) == "failed"
#guard tag (evaluate .access { surveyed with removalAccess := some false }) == "failed"
#guard tag (evaluate .access { surveyed with airCanEnterValve := some false }) == "failed"
#guard tag (evaluate .stack { surveyed with outdoorStackVent := some false }) == "failed"
#guard tag (evaluate .prohibited { surveyed with servesSump := some true }) == "failed"
#guard tag (evaluate .prohibited { surveyed with servesChemicalWaste := some true }) == "failed"
#guard tag (evaluate .prohibited { surveyed with inAirPlenum := some true }) == "failed"
#guard tag (evaluate .standards { surveyed with nsf14Met := some false }) == "failed"
#guard tag (evaluate .standards { surveyed with listedForApplication := none }) == "missing"
#guard tag (evaluate .standards { surveyed with listedForApplication := some false }) == "review"
#guard tag (evaluate .standards { surveyed with standardsEditionConfirmed := some false }) == "review"
#guard tag (evaluate .standards { surveyed with asse1051Met := some false }) == "missing"
#guard tag (evaluate .standards { surveyed with asse1050Met := some false, asse1051Met := some false }) == "failed"
#guard tag (evaluate .standards { surveyed with asse1050Met := some true, asse1051Met := none }) == "met"
#guard tag (evaluate .standards { surveyed with asse1050Met := some false }) == "met"
#guard (fromJson? (α := Record) (toJson surveyed)).toOption.map
  (fun r => tag (evaluate .elevation r)) == some "met"

end Tests
end Oregon.Building.HomeAAV
