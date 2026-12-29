import Oregon.Building.Garage

/-! 2026 OESC Table 1-E pp. 1, 13–14. Product checks on reviewed receptacles.
    The applicable location and all remaining base-code exclusions are external facts. -/
namespace Oregon.Building.OutletProduct
open Lean Equipment Std.Time
open Garage (Reading)

inductive Check where
  | damp | wet | identification | tamper
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  applicableDate : Option String := none
  applicableDateConfirmed : Option Bool := none
  ratedVolts : Option Reading := none
  ratedAmps : Option Reading := none
  nonlocking : Option Bool := none
  weatherScope : Option String := none
  occupancy : Option String := none
  /-- OSSC classification and use from approved design documents under 90.4(D). -/
  occupancyApproved : Option Bool := none
  commonAreaScopeConfirmed : Option Bool := none
  publicAccess : Option Bool := none
  commonArea : Option Bool := none
  tamperExceptionsCleared : Option Bool := none
  certifiedTamperResistant : Option Bool := none
  certifiedWeatherResistant : Option Bool := none
  identifiedWeatherResistant : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def ratingApplies (k : Check) (volts amps : Nat) : Bool :=
  (amps == 15 || amps == 20) && (volts == 125 || (k == .tamper && volts == 250))

theorem weather_excludes_250 (k : Check) (h : k ≠ .tamper) (amps : Nat) :
    ratingApplies k 250 amps = false := by
  cases k <;> simp_all [ratingApplies]

private def location (k : Check) (r : Record) : Option (Option Finding) := do
  if k == .tamper then
    if !(← r.occupancyApproved) then
      return some (.review "Resolve occupancy and use against approved construction documents.")
    let use ← r.occupancy
    if use == "other" then return some (.outside "Check other tamper resistance locations.")
    guard (["library", "museum", "agricultural"].contains use)
    let access ← r.publicAccess
    let common ← r.commonArea
    if !access && !common then return some (.outside "Review other locations outside the public or common areas.")
    if !access && common then
      if !(← r.commonAreaScopeConfirmed) then
        return some (.review "Confirm that this restricted shared space is a covered common area.")
    if !(← r.tamperExceptionsCleared) then
      return some (.review "Resolve product exceptions and other applicable provisions.")
  else
    let scope ← r.weatherScope
    guard (["damp", "wet", "other"].contains scope)
    if scope != (if k == .damp then "damp" else "wet") then
      return some (.outside "This weather exposure provision does not apply to the selected location.")
  return none

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty) && r.applicableDateConfirmed == some true)
  let s ← r.applicableDate
  guard (s.utf8ByteSize == 10 && !s.startsWith "0000")
  let day ← (PlainDate.fromSQLDateString s).toOption
  guard (day.toSQLDateString == s)
  if compare day date("2026-10-01") == .lt then return .outside "Review the earlier edition."
  if k != .tamper && compare day date("2027-10-01") != .lt then
    return .outside "The Oregon weather amendment expired. Review the underlying code."
  if !(← r.nonlocking) then return .outside "Review the rules for locking devices."
  let v ← r.ratedVolts
  let a ← r.ratedAmps
  guard (v.value > 0 && a.value > 0)
  if v.error != 0 || a.error != 0 then return .review "Confirm exact nameplate ratings."
  if !ratingApplies k v.value a.value then
    return .outside "Check other ratings under the governing edition."
  if let some result ← location k r then return result
  match k with
  | .tamper =>
    if ← r.certifiedTamperResistant then return .met "Tamper resistance is certified for the reviewed product."
    return .failed "The receptacle lacks the required tamper resistance certification."
  | .identification =>
    if ← r.identifiedWeatherResistant then return .met "Weather resistance is identified on the wet location device."
    return .failed "The wet location device lacks weather resistance identification."
  | .damp | .wet =>
    if ← r.certifiedWeatherResistant then return .met "Weather resistance is certified for the reviewed product."
    return .failed "The receptacle lacks the required weather resistance certification."

def metrics (_ : Check) (r : Record) : Json :=
  Json.mkObj [("ratedVolts", toJson (r.ratedVolts.map Reading.value)),
    ("ratedAmps", toJson (r.ratedAmps.map Reading.value))]

theorem missing_date (k : Check) (r : Record) (h : r.applicableDate = none) :
    evaluate k r = none := by simp [evaluate, h, guard]

#guard ratingApplies .tamper 250 15
#guard ratingApplies .wet 125 20
#guard !ratingApplies .damp 125 30

end Oregon.Building.OutletProduct
