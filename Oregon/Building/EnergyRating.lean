import Oregon.Building.Garage
import Oregon.Building.Equipment

/-! 2026 ORSC N1109.2–N1109.5.2.2, Chapter 11 pp. 17–18. Selected Energy
    Rating Index decisions for one dwelling unit that elected this path.
    The parent rule supplies the edition. The rating itself is not recomputed. -/
namespace Oregon.Building.EnergyRating
open Lean Equipment
open Garage (Reading)

inductive Check where
  | index | envelope | verifier | software | proposedReport | confirmedReport
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  ratingPath : Option Bool := none
  climateZone : Option String := none
  indexMilli : Option Reading := none
  powerExcluded : Option Bool := none
  referenceVerified : Option Bool := none
  uaUnit : Option String := none
  proposedMilliUa : Option Reading := none
  prescriptiveMilliUa : Option Reading := none
  prescriptiveVerified : Option Bool := none
  verifiedBy : Option String := none
  agencyApproved : Option Bool := none
  verificationComplete : Option Bool := none
  softwareApproved : Option Bool := none
  reportStage : Option String := none
  siteIdentified : Option Bool := none
  indexDeclared : Option Bool := none
  analystNamed : Option Bool := none
  toolVersioned : Option Bool := none
  inputsDocumented : Option Bool := none
  featuresCertified : Option Bool := none
  siteSpecific : Option Bool := none
  worstCase : Option Bool := none
  renewable : Option Bool := none
  renewableReported : Option Bool := none
  deriving FromJson, ToJson, Inhabited

/-- Index ceiling in thousandths of an index point. -/
def ceiling : String → Option Nat
  | "4C" => some 53000
  | "5B" => some 54000
  | _ => none

def atMost (x : Reading) (limit : Nat) : Option Bool :=
  if x.high ≤ limit then some true
  else if limit < x.low then some false else none

/-- Proposed envelope conductance against eleven tenths of the prescriptive one. -/
def conductance (proposed prescriptive : Reading) : Option Bool :=
  if proposed.high * 10 ≤ prescriptive.low * 11 then some true
  else if prescriptive.high * 11 < proposed.low * 10 then some false else none

theorem index_bound (x : Reading) (limit : Nat) (h : atMost x limit = some true)
    (score : Nat) (hs : score ≤ x.high) : score ≤ limit := by
  unfold atMost at h
  split at h
  · exact Nat.le_trans hs ‹_›
  · split at h <;> contradiction

theorem conductance_bound (p q : Reading) (h : conductance p q = some true)
    (proposed prescriptive : Nat) (hp : proposed ≤ p.high) (hq : q.low ≤ prescriptive) :
    proposed * 10 ≤ prescriptive * 11 := by
  unfold conductance at h
  split at h
  · rename_i limit
    exact Nat.le_trans (Nat.mul_le_mul_right _ hp) (Nat.le_trans limit (Nat.mul_le_mul_right _ hq))
  · split at h <;> contradiction

def reportFields (k : Check) (r : Record) : Option (List (Option Bool × String)) := do
  let installed ← r.renewable
  let specific ← r.siteSpecific
  let basis := if k == .confirmedReport then some specific
    else if specific then some true else r.worstCase
  return [(r.siteIdentified,"site identification"),(r.indexDeclared,"declared index"),
          (r.analystNamed,"analyst"),(r.toolVersioned,"software name and version"),
          (r.inputsDocumented,"software inputs"),(r.featuresCertified,"energy feature certificate"),
          (basis, if k == .confirmedReport then "site-specific basis" else "orientation basis"),
          (if installed then r.renewableReported else some true,"renewable system")]

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.ratingPath) then return .outside "Another energy compliance path was elected."
  match k with
  | .index =>
    let zone ← r.climateZone
    let score ← r.indexMilli
    let excluded ← r.powerExcluded
    let reference ← r.referenceVerified
    match ceiling zone with
    | none => return .review "Confirm the climate zone for the index ceiling."
    | some limit =>
      if !(excluded && reference) then
        return .review "Obtain an index without on-site power against the referenced rating standard."
      match atMost score limit with
      | some true => return .met "The upper bound on the index meets the zone ceiling."
      | some false => return .failed "The index exceeds the zone ceiling."
      | none => return .review "Resolve index uncertainty at the zone ceiling."
  | .envelope =>
    let unit ← r.uaUnit
    guard (unit == "Btu/h-F" || unit == "W/K")
    let proposed ← r.proposedMilliUa
    let prescriptive ← r.prescriptiveMilliUa
    guard (prescriptive.low > 0)
    if !(← r.prescriptiveVerified) then
      return .review "Verify the prescriptive envelope conductance before comparison."
    match conductance proposed prescriptive with
    | some true => return .met "The proposed envelope conductance meets the prescriptive allowance."
    | some false => return .failed "The proposed envelope conductance exceeds the prescriptive allowance."
    | none => return .review "Resolve conductance uncertainty at the allowance."
  | .verifier =>
    match ← r.verifiedBy with
    | "official" =>
      assess "The building official verified this compliance path."
        [(r.verificationComplete,"completed verification")]
    | "agency" =>
      assess "An approved inspection agency verified this compliance path."
        [(r.agencyApproved,"agency approval"),(r.verificationComplete,"completed verification")]
    | _ => return .review "Identify who verified this compliance path."
  | .software =>
    assess "The index came from an approved rating tool." [(r.softwareApproved,"software approval")]
  | .proposedReport | .confirmedReport =>
    let stage ← r.reportStage
    guard (stage == "permit" || stage == "occupancy")
    if (stage == "occupancy") != (k == .confirmedReport) then
      return .outside "This report belongs to the other submittal stage."
    assess "The compliance report carries the listed content." (← reportFields k r)

theorem unconfirmed (k : Check) (r : Record) (h : r.recordConfirmed = none) :
    evaluate k r = none := by
  simp [evaluate, h, guard]

def metrics (k : Check) (r : Record) : Json :=
  match k with
  | .index => Json.mkObj [("climateZone",toJson r.climateZone),("indexMilli",toJson r.indexMilli),
      ("ceilingMilli",toJson (r.climateZone.bind ceiling))]
  | .envelope => Json.mkObj [("uaUnit",toJson r.uaUnit),("proposedMilliUa",toJson r.proposedMilliUa),
      ("prescriptiveMilliUa",toJson r.prescriptiveMilliUa),("allowanceTenths",toJson 11)]
  | .verifier => Json.mkObj [("verifiedBy",toJson r.verifiedBy)]
  | .software => Json.mkObj []
  | _ =>
    let issues := ((reportFields k r).getD []).filterMap fun (v,label) =>
      if v == some false then some label else none
    Json.mkObj [("reportStage",toJson r.reportStage),("issues",toJson issues)]

section Tests

private def tag : Option Finding → String
  | some (.met _) => "met" | some (.failed _) => "failed"
  | some (.review _) => "review" | some (.outside _) => "outside" | none => "unknown"

private def base : Record :=
  { recordRef := some "Pset_EnergyRating", recordConfirmed := some true,
    inventoryConfirmed := some true, ratingPath := some true }

private def rated (zone : String) (value error : Nat) : Record :=
  { base with climateZone := some zone, indexMilli := some ⟨value,error⟩,
              powerExcluded := some true, referenceVerified := some true }

private def envelope (p q : Reading) : Record :=
  { base with uaUnit := some "Btu/h-F", proposedMilliUa := some p,
              prescriptiveMilliUa := some q, prescriptiveVerified := some true }

private def report (stage : String) : Record :=
  { base with reportStage := some stage, siteIdentified := some true, indexDeclared := some true,
              analystNamed := some true, toolVersioned := some true, inputsDocumented := some true,
              featuresCertified := some true, siteSpecific := some true, renewable := some false }

-- Index ceiling, both zones, each side of the boundary.
#guard tag (evaluate .index (rated "4C" 53000 0)) == "met"
#guard tag (evaluate .index (rated "4C" 53001 0)) == "failed"
#guard tag (evaluate .index (rated "5B" 54000 0)) == "met"
#guard tag (evaluate .index (rated "5B" 54001 0)) == "failed"
#guard tag (evaluate .index (rated "5B" 53500 0)) == "met"
#guard tag (evaluate .index (rated "4C" 53500 0)) == "failed"
#guard tag (evaluate .index (rated "4C" 53000 1)) == "review"
#guard tag (evaluate .index (rated "4C" 52999 1)) == "met"
#guard tag (evaluate .index (rated "4C" 53002 1)) == "failed"
#guard tag (evaluate .index (rated "6B" 40000 0)) == "review"
#guard tag (evaluate .index { rated "4C" 40000 0 with powerExcluded := some false }) == "review"
#guard tag (evaluate .index { rated "4C" 40000 0 with referenceVerified := some false }) == "review"
#guard tag (evaluate .index { rated "4C" 40000 0 with powerExcluded := none }) == "unknown"
#guard tag (evaluate .index { rated "4C" 40000 0 with climateZone := none }) == "unknown"
#guard tag (evaluate .index { rated "4C" 40000 0 with indexMilli := none }) == "unknown"

-- Envelope allowance at exactly eleven tenths.
#guard tag (evaluate .envelope (envelope ⟨110000,0⟩ ⟨100000,0⟩)) == "met"
#guard tag (evaluate .envelope (envelope ⟨110001,0⟩ ⟨100000,0⟩)) == "failed"
#guard tag (evaluate .envelope (envelope ⟨110000,1⟩ ⟨100000,0⟩)) == "review"
#guard tag (evaluate .envelope (envelope ⟨110000,0⟩ ⟨100000,1⟩)) == "review"
#guard tag (evaluate .envelope (envelope ⟨110013,1⟩ ⟨100000,1⟩)) == "failed"
#guard tag (evaluate .envelope (envelope ⟨0,0⟩ ⟨0,0⟩)) == "unknown"
#guard tag (evaluate .envelope { envelope ⟨1,0⟩ ⟨100,0⟩ with uaUnit := some "kW" }) == "unknown"
#guard tag (evaluate .envelope { envelope ⟨1,0⟩ ⟨100,0⟩ with uaUnit := none }) == "unknown"
#guard tag (evaluate .envelope { envelope ⟨1,0⟩ ⟨100,0⟩ with prescriptiveVerified := some false }) == "review"
#guard tag (evaluate .envelope { envelope ⟨1,0⟩ ⟨100,0⟩ with prescriptiveVerified := none }) == "unknown"

-- Verifier and software.
#guard tag (evaluate .verifier { base with verifiedBy := some "official", verificationComplete := some true }) == "met"
#guard tag (evaluate .verifier { base with verifiedBy := some "official", verificationComplete := some false }) == "failed"
#guard tag (evaluate .verifier { base with verifiedBy := some "agency", verificationComplete := some true }) == "unknown"
#guard tag (evaluate .verifier { base with verifiedBy := some "agency", verificationComplete := some true,
                                           agencyApproved := some false }) == "failed"
#guard tag (evaluate .verifier { base with verifiedBy := some "agency", verificationComplete := some true,
                                           agencyApproved := some true }) == "met"
#guard tag (evaluate .verifier { base with verifiedBy := some "rater", verificationComplete := some true }) == "review"
#guard tag (evaluate .verifier base) == "unknown"
#guard tag (evaluate .software { base with softwareApproved := some true }) == "met"
#guard tag (evaluate .software { base with softwareApproved := some false }) == "failed"
#guard tag (evaluate .software base) == "unknown"

-- Reports by submittal stage.
#guard tag (evaluate .proposedReport (report "permit")) == "met"
#guard tag (evaluate .confirmedReport (report "occupancy")) == "met"
#guard tag (evaluate .confirmedReport (report "permit")) == "outside"
#guard tag (evaluate .proposedReport (report "occupancy")) == "outside"
#guard tag (evaluate .proposedReport (report "draft")) == "unknown"
#guard tag (evaluate .proposedReport { report "permit" with siteSpecific := some false, worstCase := some true }) == "met"
#guard tag (evaluate .proposedReport { report "permit" with siteSpecific := some false, worstCase := some false }) == "failed"
#guard tag (evaluate .proposedReport { report "permit" with siteSpecific := some false }) == "unknown"
#guard tag (evaluate .confirmedReport { report "occupancy" with siteSpecific := some false, worstCase := some true }) == "failed"
#guard tag (evaluate .confirmedReport { report "occupancy" with renewable := some true }) == "unknown"
#guard tag (evaluate .confirmedReport { report "occupancy" with renewable := some true, renewableReported := some false }) == "failed"
#guard tag (evaluate .confirmedReport { report "occupancy" with renewable := some true, renewableReported := some true }) == "met"
#guard tag (evaluate .confirmedReport { report "occupancy" with renewable := none }) == "unknown"
#guard tag (evaluate .confirmedReport { report "occupancy" with inputsDocumented := none }) == "unknown"
#guard tag (evaluate .proposedReport { report "permit" with toolVersioned := some false }) == "failed"
#guard (metrics .proposedReport { report "permit" with toolVersioned := some false, analystNamed := some false }).compress
  == "{\"issues\":[\"analyst\",\"software name and version\"],\"reportStage\":\"permit\"}"

-- Record gate and path, for every selector.
#guard [Check.index, .envelope, .verifier, .software, .proposedReport, .confirmedReport].all fun k =>
  tag (evaluate k { base with ratingPath := some false }) == "outside" &&
  tag (evaluate k { base with ratingPath := none }) == "unknown" &&
  tag (evaluate k { (rated "4C" 1 0) with recordRef := some "  " }) == "unknown" &&
  tag (evaluate k { (rated "4C" 1 0) with recordConfirmed := some false }) == "unknown" &&
  tag (evaluate k { (rated "4C" 1 0) with inventoryConfirmed := none }) == "unknown" &&
  tag (evaluate k {}) == "unknown"

end Tests

end Oregon.Building.EnergyRating
