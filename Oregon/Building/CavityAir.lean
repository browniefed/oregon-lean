import Oregon.Building.Garage

/-! 2023 ORSC M1601.1.1.1–2 and M1601.5. Conditions on a cavity being
    used as an air path differ from those on a duct running through it. -/
namespace Oregon.Building.CavityAir
open Lean Equipment
open Garage (Reading)

inductive Check where
  | newUse | gypsumHeat | condensation | supply | rated | levels
  | penetrations | blocking | leakage | crawl
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  otherException : Option Bool := none
  role : Option String := none
  service : Option String := none
  work : Option String := none
  gypsum : Option Bool := none
  basis : Option String := none
  airTemperature : Option Reading := none
  condensationExposure : Option Bool := none
  ratedAssembly : Option Bool := none
  sourceLevels : Option Nat := none
  penetrationsProtected : Option Bool := none
  fireblockingVerified : Option Bool := none
  sealedFromOtherSpaces : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def limit (r : Record) : Option Nat := do
  match ← r.basis with
  | "US" => return 125000
  | "SI" => return 52000
  | _ => none

def temperature (x : Reading) (n : Nat) : Finding :=
  if x.high ≤ n then .met "The maximum air temperature interval stays within the gypsum limit."
  else if x.low > n then .failed "Air temperature exceeds the gypsum limit."
  else .review "Resolve the uncertainty at the gypsum limit."

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  let role ← r.role
  guard (["stud","joist","crawl","other"].contains role)
  let service ← r.service
  guard (["supplyDuct","returnDuct","supplyPlenum","returnPlenum","none"].contains service)
  if ← r.otherException then return .review "Review the claimed cavity allowance or alternative."
  if k == .crawl then
    if role != "crawl" then return .outside "The surveyed space is not a crawlspace."
    if ["supplyPlenum","returnPlenum"].contains service then
      return .failed "The crawlspace serves as an air plenum."
    return .met "The survey excludes use of this crawlspace as a supply or return plenum."
  let work ← r.work
  guard (["new","addition","alteration","remodel"].contains work)
  if ["new","addition"].contains work then
    if k != .newUse then return .outside "Use the new work cavity check."
    if service == "none" then return .met "The cavity is separate from the air conveyance system."
    return .failed "New work uses the building cavity as a duct or plenum."
  if k == .newUse then return .outside "Review the existing building conditions."
  if service == "none" then return .outside "This cavity does not convey air."
  if k == .gypsumHeat || k == .condensation then
    if !(← r.gypsum) then return .outside "The air path does not use gypsum."
    if k == .gypsumHeat then return temperature (← r.airTemperature) (← limit r)
    if ← r.condensationExposure then return .failed "An exposed gypsum surface is subject to condensation."
    return .met "The reviewer excludes condensation exposure."
  if role != "stud" && role != "joist" then return .outside "Review this other cavity separately."
  match k with
  | .supply =>
    if ["supplyDuct","supplyPlenum"].contains service then
      return .failed "This stud or joist cavity conveys supply air."
    return .met "The cavity carries return air only."
  | .rated =>
    if ← r.ratedAssembly then return .failed "This air path uses a cavity in a required rated assembly."
    return .met "The cavity is outside required rated assemblies."
  | .levels =>
    if role != "stud" then return .outside "The single-level check concerns stud cavities."
    let n ← r.sourceLevels
    guard (n > 0)
    if n > 1 then return .failed "The stud cavity draws air from multiple floors."
    return .met "The surveyed source rooms share one floor."
  | .penetrations =>
    assess "Floor penetration protection was verified." [(r.penetrationsProtected,"floor penetration protection")]
  | .blocking =>
    assess "Fireblocking is confirmed." [(r.fireblockingVerified,"tight fireblocking under R302.11")]
  | .leakage =>
    assess "Isolation from other spaces is confirmed." [(r.sealedFromOtherSpaces,"air sealing against other spaces")]
  | _ => none

def metrics (k : Check) (r : Record) : Json := Id.run do
  if k == .levels then return Json.mkObj [("sourceLevels",toJson r.sourceLevels)]
  if k != .gypsumHeat then return Json.mkObj []
  let some n := limit r | return Json.mkObj []
  let us := r.basis == some "US"
  return Json.mkObj [(if us then "airTemperatureMilliF" else "airTemperatureMilliC", toJson r.airTemperature),
    (if us then "maximumMilliF" else "maximumMilliC",toJson n)]

theorem incomplete (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate,guard,h]

theorem gypsum_sound (x : Reading) (n actual : Nat) (h : x.low ≤ actual ∧ actual ≤ x.high) :
    ((temperature x n).value = some 1 → actual ≤ n) ∧
    ((temperature x n).value = some 0 → actual > n) := by
  unfold temperature
  repeat' split
  all_goals simp_all [Finding.value] <;> omega

#guard (temperature ⟨125000,0⟩ 125000).value == some 1
#guard (temperature ⟨52000,1⟩ 52000).value == none
#guard (temperature ⟨52002,1⟩ 52000).value == some 0
end Oregon.Building.CavityAir
