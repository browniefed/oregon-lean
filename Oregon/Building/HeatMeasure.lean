import Oregon.Building.Garage
import Oregon.Building.Equipment

/-! ORSC Tables N1101.1(2) (2023 with May corrections) and N1102.3(2)
    (2026). Selected equipment alternatives only. No project credit is awarded. -/
namespace Oregon.Building.HeatMeasure
open Lean Equipment
open Garage (Reading)

inductive Kind where
  | gas | air | ground | combustion | gasWater | pumpWater
  deriving DecidableEq

structure Check where
  kind : Kind
  revised : Bool

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  prescriptive : Option Bool := none
  selected : Option Bool := none
  system : Option String := none
  afue : Option Reading := none
  hspf : Option Reading := none
  seer : Option Reading := none
  hspf2 : Option Reading := none
  seer2 : Option Reading := none
  cop : Option Reading := none
  energyStar : Option Bool := none
  combustionInside : Option Bool := none
  sealed : Option Bool := none
  directOutdoor : Option Bool := none
  uef : Option Reading := none
  instantaneous : Option Bool := none
  showerRecovery : Option Bool := none
  deriving FromJson, ToJson, Inhabited

-- All ratings use thousandths. AFUE is a fraction, not a percentage.
def compareRating (x : Reading) (minimum : Nat) : Option Bool :=
  if minimum ≤ x.low then some true
  else if x.high < minimum then some false else none

theorem lower_bound (x : Reading) (t : Nat) (h : compareRating x t = some true) :
    t ≤ x.low := by
  unfold compareRating at h
  split at h
  · assumption
  · split at h <;> contradiction

def verdict : Option Bool → Finding
  | some true => .met "The selected equipment rating qualifies."
  | some false => .failed "The selected equipment rating falls short."
  | none => .review "Resolve rating uncertainty at the eligibility boundary."

def pair (heat cool : Reading) (h c : Nat) : Option Bool :=
  let a := compareRating heat h
  let b := compareRating cool c
  if a == some false || b == some false then some false
  else if a == some true && b == some true then some true else none

def airRating (r : Record) (revised : Bool) : Option Finding := do
  let modern := r.hspf2.isSome || r.seer2.isSome
  let legacy := !revised && (r.hspf.isSome || r.seer.isSome)
  guard (modern || legacy)
  let recent := do pair (← r.hspf2) (← r.seer2) 8500 15000
  let old := do pair (← r.hspf) (← r.seer) 10000 16000
  if recent == some true || (legacy && old == some true) then return verdict (some true)
  if (modern && (r.hspf2.isNone || r.seer2.isNone)) ||
     (legacy && (r.hspf.isNone || r.seer.isNone)) then
    if legacy && modern then return .review "Resolve unmatched heating and cooling rating pairs."
    return ← none
  if (modern && recent.isNone) || (legacy && old.isNone) then return verdict none
  return verdict (some false)

def gasWaterRating (r : Record) (revised : Bool) : Option Finding := do
  let u ← r.uef
  if u.low ≥ 900 then return verdict (some true)
  if u.high < 800 then return verdict (some false)
  let recovery ← r.showerRecovery
  let eligible ← if revised || !recovery then some recovery else r.instantaneous
  return verdict (compareRating u (if eligible then 800 else 900))

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.prescriptive) then return .review "Confirm the compliance path for this measure."
  if !(← r.selected) then return .outside "This option was not selected."
  let system ← r.system
  let hvac := ["gasFurnace","gasBoiler","airSource","groundSource"]
  match k.kind with
  | .gas =>
    guard (system == "gasFurnace" || system == "gasBoiler")
    let rating ← r.afue
    if rating.high > 1000 then return .review "Verify the efficiency scale."
    return verdict (compareRating rating (if k.revised then 950 else 940))
  | .air =>
    guard (system == "airSource")
    airRating r k.revised
  | .ground =>
    guard (system == "groundSource")
    if r.energyStar == some true then return .met "The equipment certification qualifies."
    let efficiency := compareRating (← r.cop) 3500
    guard (efficiency == some true || r.energyStar == some false)
    return verdict efficiency
  | .combustion =>
    guard (hvac.contains system)
    if !(← r.combustionInside) then return .outside "No combustion appliance is inside the envelope."
    assess "Sealed combustion air comes directly from outside."
      [(r.sealed,"sealed combustion"), (r.directOutdoor,"outdoor ducting")]
  | .gasWater =>
    guard (system == "naturalGasWater" || system == "propaneWater")
    gasWaterRating r k.revised
  | .pumpWater =>
    guard (system == "electricPumpWater")
    return verdict (compareRating (← r.uef) 3450)

theorem missing_inventory (k : Check) (r : Record) (h : r.inventoryConfirmed = none) :
    evaluate k r = none := by
  simp [evaluate, h, guard]

def metrics (k : Check) (r : Record) : Json :=
  match k.kind with
  | .gas => Json.mkObj [("afue",toJson r.afue)]
  | .air => Json.mkObj ([("hspf2",toJson r.hspf2),("seer2",toJson r.seer2)] ++
      if k.revised then [] else [("hspf",toJson r.hspf),("seer",toJson r.seer)])
  | .ground => Json.mkObj [("cop",toJson r.cop),("energyStar",toJson r.energyStar)]
  | .combustion => Json.mkObj [("sealed",toJson r.sealed),("directOutdoor",toJson r.directOutdoor)]
  | _ => Json.mkObj [("uef",toJson r.uef)]

end Oregon.Building.HeatMeasure
