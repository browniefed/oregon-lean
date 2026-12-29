import Oregon.Building.Garage

/-! 2026 OESC Table 1-E, pages 11–13. Only complete straight runs between
    reviewed endpoints. The selected published unit basis applies throughout. -/
namespace Oregon.Building.WiringSupport
open Lean Equipment
open Garage (Reading)

inductive Check where
  | mvGap | mvEnd | miGap | nmGap | nmEntry | nmLength | nmEdge
  | fmcGap | fmcEnd | lfmcGap | lfmcEnd | entGap | entEnd
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  method : Option String := none
  basis : Option String := none
  straightRunConfirmed : Option Bool := none
  endpointsConfirmed : Option Bool := none
  alternateOrException : Option Bool := none
  mvLocationConfirmed : Option Bool := none
  protectiveRaceway : Option Bool := none
  flatCable : Option Bool := none
  edgeStapled : Option Bool := none
  longestGapUm : Option Reading := none
  furthestEndUm : Option Reading := none
  deriving FromJson, ToJson, Inhabited

def method : Check → String
  | .mvGap | .mvEnd => "MV"
  | .miGap => "MI"
  | .nmGap | .nmEntry | .nmLength | .nmEdge => "NM"
  | .fmcGap | .fmcEnd => "FMC"
  | .lfmcGap | .lfmcEnd => "LFMC"
  | .entGap | .entEnd => "ENT"

def limit (k : Check) (si : Bool) : Nat :=
  let pair := fun mm inches : Nat => if si then mm * 1000 else inches * 25400
  match k with
  | .mvGap | .miGap => pair 1800 72
  | .mvEnd => pair 1500 60
  | .nmGap | .fmcGap | .lfmcGap => pair 1400 54
  | .nmEntry | .fmcEnd | .lfmcEnd => pair 300 12
  | .nmLength => pair 450 18
  | .entGap | .entEnd => pair 900 36
  | .nmEdge => 0

def isGap (k : Check) : Bool :=
  [Check.mvGap,.miGap,.nmGap,.fmcGap,.lfmcGap,.entGap].contains k

def atMost (x : Reading) (n : Nat) : Finding :=
  if x.high ≤ n then .met "The full distance interval meets the limit."
  else if x.low > n then .failed "Even the lower distance estimate exceeds the limit."
  else .review "Resolve survey uncertainty at the support limit."

theorem maximum_sound (x : Reading) (n d : Nat) (h : x.low ≤ d ∧ d ≤ x.high) :
    ((atMost x n).value = some 1 → d ≤ n) ∧
    ((atMost x n).value = some 0 → d > n) := by
  unfold atMost
  repeat' split
  all_goals simp_all [Finding.value] <;> omega

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  let m ← r.method
  if !["MV","MI","NM","FMC","LFMC","ENT"].contains m then return .review "Verify the wiring method."
  if m != method k then return .outside "This condition concerns another wiring method."
  if ← r.alternateOrException then return .review "Review the applicable securing exception or alternate."
  if m == "MV" then
    if !(← r.mvLocationConfirmed) then return .review "Confirm the equipment, pull box or vault scope."
  if k == .nmEdge then
    if !(← r.flatCable) then return .outside "The cable is not flat."
    if ← r.edgeStapled then return .failed "A flat cable was stapled on edge."
    return .met "No edge stapling of the flat cable was found."
  if m == "NM" then
    if ← r.protectiveRaceway then return .review "Resolve the protected portion and remaining cable supports."
  guard (r.straightRunConfirmed == some true && r.endpointsConfirmed == some true)
  let basis ← r.basis
  if !["SI","US"].contains basis then return .review "Select the governing published unit basis."
  let x ← if isGap k then r.longestGapUm else r.furthestEndUm
  if isGap k && x.value == 0 then return .review "Verify spacing where no distinct support pair is measured."
  return atMost x (limit k (basis == "SI"))

theorem incomplete (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

def metrics (k : Check) (r : Record) : Json :=
  if k == .nmEdge then Json.mkObj []
  else
    let x := if isGap k then r.longestGapUm else r.furthestEndUm
    Json.mkObj [("surveyUm",toJson x), ("maximumUm",toJson (limit k (r.basis == some "SI")))]

end Oregon.Building.WiringSupport
