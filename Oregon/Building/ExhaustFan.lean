import Oregon.Building.Garage

/-! 2023 ORSC M1505. Oregon local exhaust rules, distinct from whole-house
    outdoor air and the unadopted model-code local exhaust table. -/
namespace Oregon.Building.ExhaustFan
open Lean Equipment
open Garage (Reading)

inductive Check where
  | capacity | rating | pressure | sound | automatic | outdoors | circulation
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  residentialScope : Option Bool := none
  newConstruction : Option Bool := none
  alternateOrException : Option Bool := none
  service : Option String := none
  mode : Option String := none
  naturalVentilation : Option Bool := none
  localFan : Option Bool := none
  ratingBasisConfirmed : Option Bool := none
  capacityMilliCfm : Option Reading := none
  sourceSpecific : Option Bool := none
  hviOrAmca : Option Bool := none
  staticPressureVerified : Option Bool := none
  soundMilliSone : Option Reading := none
  maxMilliCfm : Option Reading := none
  timer : Option Bool := none
  approvedAutomatic : Option Bool := none
  directOutdoors : Option Bool := none
  noRecirculation : Option Bool := none
  noTransfer : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def minimum (service mode : String) : Option Nat :=
  match service, mode with
  | "bathSpa", "continuous" => some 20000
  | "bathSpa", "intermittent" => some 80000
  | "kitchen", "intermittent" => some 150000
  | "toilet", "intermittent" | "toilet", "continuous" => some 50000
  | _, _ => none

def capacity (x : Reading) (n : Nat) : Finding :=
  if x.low ≥ n then .met "Rated exhaust capacity meets the selected minimum."
  else if x.high < n then .failed "Even the upper rated capacity falls short."
  else .review "Resolve exhaust flow uncertainty."

theorem capacity_sound (x : Reading) (n v : Nat) (h : x.low ≤ v ∧ v ≤ x.high) :
    ((capacity x n).value = some 1 → v ≥ n) ∧
    ((capacity x n).value = some 0 → v < n) := by
  unfold capacity
  repeat' split
  all_goals simp_all [Finding.value] <;> omega

def sound (mode : String) (r : Record) : Option Finding := do
  if mode == "intermittent" then
    let mx ← r.maxMilliCfm
    guard (mx.low > 0)
    if mx.low > 400000 then return .outside "The maximum fan rating exceeds the intermittent sound threshold."
    if mx.high > 400000 then return .review "Confirm the maximum airflow before applying the sound limit."
  let x ← r.soundMilliSone
  let limit := if mode == "continuous" then 1000 else 3000
  if x.high ≤ limit then return .met "The sound rating meets the limit for this operating mode."
  if x.low > limit then return .failed "The sound rating exceeds the applicable limit."
  return .review "Resolve sound rating uncertainty."

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun x => !x.trimAscii.isEmpty))
  if !(← r.residentialScope) then return .outside "Outside the reviewed residential scope."
  if !(← r.newConstruction) then return .review "Verify existing work requirements."
  if ← r.alternateOrException then return .review "Review exceptions including ductless equipment."
  let s ← r.service
  if !["bathSpa","toilet","kitchen"].contains s then return .review "Verify room and exhaust service."
  if !(← r.localFan) then return .review "Check remote fan placement and service separately."
  match k with
  | .outdoors =>
    assess "The surveyed exhaust discharges directly outdoors." [(r.directOutdoors,"outdoor discharge")]
  | .circulation =>
    if s == "kitchen" then return .review "Verify hood type and recirculation exceptions."
    assess "No recirculation or transfer was identified."
      [(r.noRecirculation,"recirculation"),(r.noTransfer,"transfer to another dwelling")]
  | .automatic =>
    if s == "kitchen" then return .outside "This control check concerns sanitary spaces."
    if r.timer == some true || r.approvedAutomatic == some true then
      return .met "A timer or approved automatic control was confirmed."
    guard (r.timer.isSome && r.approvedAutomatic.isSome)
    return .failed "Neither a timer nor an approved automatic control was provided."
  | .rating =>
    assess "The source-specific rating method is documented."
      [(r.sourceSpecific,"source-specific rating"),(r.hviOrAmca,"recognized residential rating method")]
  | .capacity | .pressure | .sound =>
    if s != "bathSpa" && k != .capacity then return .outside "This check concerns bathing or spa rooms."
    if s == "toilet" then
      if ← r.naturalVentilation then return .outside "Qualifying natural ventilation was verified."
    let mode ← r.mode
    let some n := minimum s mode | return .review "Verify operating mode and the selected exhaust route."
    if k == .pressure then
      if mode != "intermittent" then return .outside "This pressure condition concerns intermittent fans."
      assess "The specified static pressure rating was verified." [(r.staticPressureVerified,"static pressure rating")]
    else
      guard (r.ratingBasisConfirmed == some true)
      if k == .sound then sound mode r
      else
        if s == "bathSpa" && mode == "intermittent" then
          guard (r.staticPressureVerified == some true)
        let x ← r.capacityMilliCfm
        guard (x.value > 0)
        return capacity x n

theorem incomplete (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

def metrics (k : Check) (r : Record) : Json :=
  if k == .capacity then
    Json.mkObj [("ratedMilliCfm",toJson r.capacityMilliCfm),
      ("minimumMilliCfm",toJson (minimum (r.service.getD "") (r.mode.getD "")))]
  else if k == .sound then Json.mkObj [("soundMilliSone",toJson r.soundMilliSone)]
  else Json.mkObj []

end Oregon.Building.ExhaustFan
