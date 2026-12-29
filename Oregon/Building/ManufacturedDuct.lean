import Oregon.Building.Garage

/-! OMDISC 2010 §8-5. Straight under-floor HVAC ducts in manufactured dwellings.
    Use documented ratings and bounded measurements, never a nominal diameter. -/
namespace Oregon.Building.ManufacturedDuct
open Lean Equipment
open Garage (Reading)

inductive Check where
  | listed | insulation | vapor | diameter | clearance | support | condition
  deriving DecidableEq

structure Record where
  installationConfirmed : Option Bool := none
  underfloorHVAC : Option Bool := none
  recordConfirmed : Option Bool := none
  recordRef : Option String := none
  listedUL181 : Option Bool := none
  milliR : Option Reading := none
  milliPerm : Option Reading := none
  collarsConfirmed : Option Bool := none
  largestCollarUm : Option Reading := none
  boreUm : Option Reading := none
  outerEnvelopeConfirmed : Option Bool := none
  bearingSurfaceConfirmed : Option Bool := none
  clearanceUm : Option Reading := none
  supportMethod : Option String := none
  undamaged : Option Bool := none
  penetrationsSealed : Option Bool := none
  instructionsFollowed : Option Bool := none
  routeUnrestricted : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def compareMinimum (actual required : Reading) : Finding :=
  if actual.low ≥ required.high then .met "The lower bound meets the required minimum."
  else if actual.high < required.low then .failed "The upper bound falls below the required minimum."
  else .review "Resolve uncertainty around the specified limit."

theorem minimum_sound (actual required : Reading)
    (met : (compareMinimum actual required).value = some 1) :
    required.high ≤ actual.low := by
  unfold compareMinimum at met
  split at met
  · assumption
  · split at met <;> contradiction

def conditionFields (r : Record) : List (Option Bool × String) :=
  [(r.undamaged,"damage"), (r.penetrationsSealed,"sealing"),
       (r.instructionsFollowed,"support or connection instructions"), (r.routeUnrestricted,"airflow restrictions")]

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.installationConfirmed == some true)
  if !(← r.underfloorHVAC) then return .outside "Review the duct service and location separately."
  if k != .clearance then
    guard (r.recordConfirmed == some true && r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  match k with
  | .listed => assess "The product listing was verified." [(r.listedUL181,"duct listing")]
  | .insulation => return compareMinimum (← r.milliR) ⟨8000,0⟩
  | .vapor =>
    let rating ← r.milliPerm
    if rating.high ≤ 1000 then return .met "The retarder rating meets the maximum."
    if rating.low > 1000 then return .failed "The retarder rating exceeds the maximum."
    return .review "Resolve the permeance rating uncertainty."
  | .diameter =>
    guard (r.collarsConfirmed == some true)
    let collar ← r.largestCollarUm
    let bore ← r.boreUm
    guard (collar.low > 0 && bore.low > 0)
    return compareMinimum bore collar
  | .support =>
    match ← r.supportMethod with
    | "strap" | "masonryBlock" | "pressureTreatedBlock" => return .met "The recorded support method is recognized."
    | "none" => return .failed "The run lacks supports."
    | _ => return .review "Check approval of the alternative support method."
  | .condition =>
    assess "The route, condition and installation review is documented."
      (conditionFields r)
  | .clearance =>
    guard (r.outerEnvelopeConfirmed == some true && r.bearingSurfaceConfirmed == some true)
    return compareMinimum (← r.clearanceUm) ⟨25400,0⟩

def metrics (k : Check) (r : Record) : Json :=
  match k with
  | .insulation => Json.mkObj [("milliR",toJson r.milliR),("minimumMilliR",toJson 8000)]
  | .vapor => Json.mkObj [("milliPerm",toJson r.milliPerm),("maximumMilliPerm",toJson 1000)]
  | .diameter => Json.mkObj [("boreUm",toJson r.boreUm),("largestCollarUm",toJson r.largestCollarUm)]
  | .clearance => Json.mkObj [("clearanceUm",toJson r.clearanceUm),("minimumClearanceUm",toJson 25400)]
  | .condition => Json.mkObj [("issues",toJson ((conditionFields r).filterMap fun (v,label) =>
      if v == some false then some label else none))]
  | _ => Json.mkObj []

end Oregon.Building.ManufacturedDuct
