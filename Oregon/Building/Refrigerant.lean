import Oregon.Building.Garage

/-! 2025 OMSC as discussed in Oregon SAM 25-01. These are independent
    screens of the selected shaft route. No standard or charge table is embedded. -/
namespace Oregon.Building.Refrigerant
open Lean Equipment
open Garage (Reading)

inductive Check where
  | rated | water | charge | exterior | tested | standard
  deriving DecidableEq

/-- The adapter bounds the count over distinct, independently identified assemblies. -/
structure Crossings where
  definite : Nat
  possible : Nat
  deriving FromJson, ToJson, Inhabited

structure Space where
  volumeUm3 : Reading
  selected : Bool
  deriving FromJson, ToJson, Inhabited

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  crossings : Option Crossings := none
  assembliesConfirmed : Option Bool := none
  route : Option String := none
  enclosed : Option Bool := none
  ratingVerified : Option Bool := none
  waterRefrigerant : Option Bool := none
  directSystem : Option Bool := none
  spaceInventoryConfirmed : Option Bool := none
  spaces : Option (List Space) := none
  limitConfirmed : Option Bool := none
  chargeMg : Option Reading := none
  limitMg : Option Reading := none
  exterior : Option Bool := none
  outdoorVent : Option Bool := none
  elected : Option Bool := none
  methodConfirmed : Option Bool := none
  a2l : Option Bool := none
  standardVerified : Option Bool := none
  pipeOnly : Option Bool := none
  continuous : Option Bool := none
  allJoints : Option Bool := none
  testVerified : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def selected (k : Check) : String :=
  match k with
  | .rated => "rated"
  | .water => "water"
  | .charge => "charge"
  | .exterior => "exterior"
  | .tested => "tested"
  | .standard => "standard"

def compareCharge (charge limit : Reading) : Finding :=
  if charge.high ≤ limit.low then .met "The charge is within the independently verified allowance."
  else if limit.high < charge.low then .failed "The charge exceeds the verified allowance."
  else .review "Resolve the charge and allowance uncertainties."

def chargeResult (r : Record) : Option Finding := do
  if !(← r.directSystem) then return .failed "The selected route requires a direct system."
  guard (r.spaceInventoryConfirmed == some true && r.limitConfirmed == some true)
  let rooms ← r.spaces
  let [basis] := rooms.filter (·.selected) | none
  guard (rooms.all fun s => s.volumeUm3.low > 0)
  let others := rooms.filter (!·.selected)
  if others.any (fun s => s.volumeUm3.high < basis.volumeUm3.low) then
    return .failed "A smaller occupied space controls the quantity review."
  if others.any (fun s => s.volumeUm3.low < basis.volumeUm3.high) then
    return .review "Resolve the smallest occupied volume before choosing the limit."
  let charge ← r.chargeMg
  let limit ← r.limitMg
  guard (limit.low > 0 && charge.value > 0)
  return compareCharge charge limit

def alternate (k : Check) (r : Record) : Option Finding := do
  if !(← r.elected) then
    if k == .standard then return .outside "The applicant did not elect this alternate method."
    return .review "Confirm the applicant's choice of an alternate method."
  if !(← r.methodConfirmed) || !(← r.a2l) then
    return .review "Confirm the alternate method's applicability, edition and refrigerant classification."
  if k == .standard then
    assess "The alternate design basis was verified." [(r.standardVerified, "design standard")]
  else
    assess "The selected continuous piping and test records meet the reviewed conditions."
      [(r.standardVerified, "design standard"), (r.pipeOnly, "piping contents"),
       (r.continuous, "continuity"), (r.allJoints, "joint coverage"), (r.testVerified, "test record")]

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if k == .standard then return ← alternate k r
  guard (r.assembliesConfirmed == some true)
  let c ← r.crossings
  guard (c.definite ≤ c.possible)
  if c.possible < 2 then return .outside "The surveyed route falls below the shaft trigger."
  if c.definite < 2 then return .review "Verify the uncertain floor or ceiling penetrations."
  let route ← r.route
  if !["rated","water","charge","exterior","tested"].contains route then
    return .review "Resolve the selected shaft route."
  if route != selected k then return .outside "A different shaft route was selected."
  match k with
  | .rated =>
    if !(← r.enclosed) then return .failed "The selected shaft enclosure is absent."
    assess "The enclosure and structural code review are documented." [(r.ratingVerified, "shaft review")]
  | .water => assess "The water refrigerant classification is confirmed." [(r.waterRefrigerant, "refrigerant identity")]
  | .charge => chargeResult r
  | .exterior =>
    assess "Exterior routing and outdoor venting are confirmed."
      [(r.exterior, "exterior routing"), (r.outdoorVent, "outdoor venting")]
  | .tested => alternate k r
  | .standard => none

theorem charge_bound (charge limit : Reading) (msg : String)
    (h : compareCharge charge limit = .met msg)
    (actual allowed : Nat) (hc : actual ≤ charge.high) (hl : limit.low ≤ allowed) :
    actual ≤ allowed := by
  unfold compareCharge at h
  split at h
  · rename_i below
    exact Nat.le_trans hc (Nat.le_trans below hl)
  · split at h <;> contradiction

theorem election_required (r : Record) (h : r.elected = some false) :
    alternate .tested r = some (.review "Confirm the applicant's choice of an alternate method.") := by
  simp [alternate, h]

def metrics (k : Check) (r : Record) : Json := Id.run do
  if k == .standard then return Json.mkObj []
  let counts := [("crossings",toJson r.crossings)]
  if k == .charge && r.directSystem == some true then
    return Json.mkObj (counts ++ [("chargeMg",toJson r.chargeMg),("limitMg",toJson r.limitMg),
      ("volumesUm3",toJson (r.spaces.map fun ss => ss.map Space.volumeUm3))])
  return Json.mkObj counts

end Oregon.Building.Refrigerant
