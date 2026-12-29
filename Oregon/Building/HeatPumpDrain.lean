import Oregon.Building.Garage
import Oregon.Building.Equipment

/-! BCD interpretation 23-02 (2025-10-01), p. 1, answers 1–3.
    Selected 2025 OMSC §§304.1, 307.2.1–2 decisions for one reviewed
    heat-pump water heater drain. The parent rule supplies the edition. -/
namespace Oregon.Building.HeatPumpDrain
open Lean Equipment
open Garage (Reading)

inductive Check where
  | instructions | disposal | freezeRisk | outdoorTermination | coldClimate
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  heatPumpWaterHeater : Option Bool := none
  instructionsFollowed : Option Bool := none
  destination : Option String := none
  destinationApproved : Option Bool := none
  route : Option String := none
  exposedRunTraced : Option Bool := none
  terminatesOutdoors : Option Bool := none
  outletTraced : Option Bool := none
  tracedFromInteriorFace : Option Bool := none
  coldClause : Option Bool := none
  design99MilliK : Option Reading := none
  coldClauseMet : Option Bool := none
  deriving FromJson, ToJson, Inhabited

/-- 32 °F in millikelvins. An absolute scale permits subzero Fahrenheit readings. -/
def coldLimitMilliK : Nat := 273150

def cold (x : Reading) : Option Bool :=
  if x.high ≤ coldLimitMilliK then some true
  else if coldLimitMilliK < x.low then some false else none

theorem cold_bound (x : Reading) (h : cold x = some true)
    (t : Nat) (ht : t ≤ x.high) : t ≤ coldLimitMilliK := by
  unfold cold at h
  split at h
  · exact Nat.le_trans ht ‹_›
  · split at h <;> contradiction

theorem warm_bound (x : Reading) (h : cold x = some false)
    (t : Nat) (ht : x.low ≤ t) : coldLimitMilliK < t := by
  unfold cold at h
  split at h
  · contradiction
  · split at h
    · exact Nat.lt_of_lt_of_le ‹_› ht
    · contradiction

/-- The route covers the run before the final penetration. Mixed routes
    with any exposed segments require tracing evidence for all such segments. -/
def exposed : String → Option Bool
  | "ventedCrawlspace" | "attic" | "otherFreezing" | "mixedExposed" => some true
  | "garageOnly" | "protected" => some false
  | _ => none

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.heatPumpWaterHeater) then
    return .outside "This drain serves a different appliance."
  match k with
  | .instructions =>
    assess "The drain follows the manufacturer's general installation details."
      [(r.instructionsFollowed, "general drain instructions")]
  | .disposal =>
    match ← r.destination with
    | "indirect" | "grade" => return .met "The reviewed drain endpoint is a listed disposal option."
    | "other" =>
      assess "The alternate endpoint has approval."
        [(r.destinationApproved, "approval for the alternate endpoint")]
    | _ => return .review "Classify the drain endpoint before checking approval."
  | .freezeRisk =>
    match exposed (← r.route) with
    | some true =>
      assess "Heat tracing covers the exposed portions of the run."
        [(r.exposedRunTraced, "tracing along the exposed run")]
    | some false => return .outside "The run has no exposed section before the outlet."
    | none => return .review "Verify freeze exposure along the drain route."
  | .outdoorTermination =>
    if !(← r.terminatesOutdoors) then return .outside "The outlet is indoors."
    assess "Tracing covers the penetration from its inside face through the outdoor outlet."
      [(r.outletTraced, "outdoor outlet tracing"),
       (r.tracedFromInteriorFace, "tracing from the inside face of the penetration")]
  | .coldClimate =>
    if !(← r.coldClause) then return .outside "The manufacturer specifies no cold-climate condition."
    let design ← r.design99MilliK
    guard (design.low > 0)
    match cold design with
    | some true =>
      assess "The installation satisfies the manufacturer's cold-climate condition."
        [(r.coldClauseMet, "the manufacturer's cold-climate condition")]
    | some false => return .outside "The design temperature is above the cold-climate threshold."
    | none => return .review "Resolve the heating design temperature uncertainty at 32 °F."

theorem unconfirmed (k : Check) (r : Record) (h : r.recordConfirmed = none) :
    evaluate k r = none := by
  simp [evaluate, h, guard]

def metrics (k : Check) (r : Record) : Json :=
  match k with
  | .instructions => Json.mkObj [("instructionsFollowed", toJson r.instructionsFollowed)]
  | .disposal =>
    let destination := r.destination.filter (["indirect", "grade", "other"].contains ·)
    Json.mkObj [("destination", toJson destination),
      ("destinationApproved", toJson (if destination == some "other" then r.destinationApproved else none))]
  | .freezeRisk =>
    let route := r.route.filter fun s => (exposed s).isSome
    Json.mkObj [("route", toJson route), ("exposed", toJson (route.bind exposed)),
      ("exposedRunTraced", toJson r.exposedRunTraced)]
  | .outdoorTermination => Json.mkObj [("terminatesOutdoors", toJson r.terminatesOutdoors),
      ("outletTraced", toJson r.outletTraced), ("tracedFromInteriorFace", toJson r.tracedFromInteriorFace)]
  | .coldClimate => Json.mkObj [("coldClause", toJson r.coldClause),
      ("design99MilliK", toJson r.design99MilliK), ("coldLimitMilliK", toJson coldLimitMilliK),
      ("coldClauseMet", toJson r.coldClauseMet)]

section Tests

private def tag : Option Finding → String
  | some (.met _) => "met" | some (.failed _) => "failed"
  | some (.review _) => "review" | some (.outside _) => "outside" | none => "unknown"

private def base : Record :=
  { recordRef := some "PRIVATE-DRAIN", recordConfirmed := some true,
    inventoryConfirmed := some true, heatPumpWaterHeater := some true }

private def traced : Record :=
  { base with
    instructionsFollowed := some true, destination := some "grade",
    route := some "ventedCrawlspace", exposedRunTraced := some true,
    terminatesOutdoors := some true, outletTraced := some true, tracedFromInteriorFace := some true,
    coldClause := some true, design99MilliK := some ⟨273100,50⟩, coldClauseMet := some true }

private def deficient : Record :=
  { base with
    instructionsFollowed := some false, destination := some "other",
    destinationApproved := some false, route := some "attic", exposedRunTraced := some false,
    terminatesOutdoors := some true, outletTraced := some true, tracedFromInteriorFace := some false,
    coldClause := some true, design99MilliK := some ⟨273150,0⟩, coldClauseMet := some false }

#guard [Check.instructions, .disposal, .freezeRisk, .outdoorTermination, .coldClimate].all fun k =>
  tag (evaluate k traced) == "met" &&
  tag (evaluate k deficient) == "failed" &&
  tag (evaluate k { traced with recordRef := some "  " }) == "unknown" &&
  tag (evaluate k { traced with recordConfirmed := some false }) == "unknown" &&
  tag (evaluate k { traced with inventoryConfirmed := none }) == "unknown" &&
  tag (evaluate k { traced with heatPumpWaterHeater := some false }) == "outside" &&
  tag (evaluate k { traced with heatPumpWaterHeater := none }) == "unknown" &&
  tag (evaluate k base) == "unknown"

#guard tag (evaluate .disposal { base with destination := some "indirect" }) == "met"
#guard tag (evaluate .disposal { deficient with destinationApproved := some true }) == "met"
#guard tag (evaluate .disposal { deficient with destinationApproved := none }) == "unknown"
#guard tag (evaluate .disposal { traced with destination := some "unspecified" }) == "review"
#guard (metrics .disposal { deficient with destination := some "private" }).compress ==
  "{\"destination\":null,\"destinationApproved\":null}"

-- A garage run can still have an exposed outlet. Weather data do not override either check.
#guard tag (evaluate .freezeRisk { deficient with route := some "garageOnly" }) == "outside"
#guard tag (evaluate .outdoorTermination { deficient with route := some "garageOnly" }) == "failed"
#guard tag (evaluate .freezeRisk { base with route := some "protected" }) == "outside"
#guard tag (evaluate .freezeRisk { base with route := some "attic" }) == "unknown"
#guard tag (evaluate .freezeRisk { deficient with route := some "mixedExposed" }) == "failed"
#guard tag (evaluate .freezeRisk { traced with route := some "otherFreezing" }) == "met"
#guard tag (evaluate .freezeRisk { traced with route := some "unknown" }) == "review"
#guard (metrics .freezeRisk { base with route := some "private" }).compress ==
  "{\"exposed\":null,\"exposedRunTraced\":null,\"route\":null}"
#guard tag (evaluate .outdoorTermination { base with terminatesOutdoors := some false }) == "outside"
#guard tag (evaluate .outdoorTermination { traced with outletTraced := some false }) == "failed"
#guard tag (evaluate .outdoorTermination { traced with tracedFromInteriorFace := none }) == "unknown"
#guard tag (evaluate .outdoorTermination { traced with outletTraced := none }) == "unknown"

#guard tag (evaluate .coldClimate { base with coldClause := some false }) == "outside"
#guard tag (evaluate .coldClimate { traced with coldClauseMet := none }) == "unknown"
#guard tag (evaluate .coldClimate { traced with design99MilliK := none }) == "unknown"
#guard tag (evaluate .coldClimate { traced with design99MilliK := some ⟨0,0⟩ }) == "unknown"
#guard tag (evaluate .coldClimate { traced with design99MilliK := some ⟨273150,1⟩ }) == "review"
#guard tag (evaluate .coldClimate { deficient with design99MilliK := some ⟨273151,1⟩ }) == "review"
#guard tag (evaluate .coldClimate { deficient with design99MilliK := some ⟨273152,1⟩ }) == "outside"
#guard tag (evaluate .freezeRisk { deficient with design99MilliK := some ⟨273152,1⟩ }) == "failed"
#guard tag (evaluate .outdoorTermination { deficient with design99MilliK := some ⟨273152,1⟩ }) == "failed"

end Tests
end Oregon.Building.HeatPumpDrain
