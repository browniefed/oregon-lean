import Oregon.Building.Equipment

/-! Selected OMSC §303 location checks. Distinguish equipment from every
    combustion-air source. No legal classification is inferred from room names. -/
namespace Oregon.Building.Location
open Lean Equipment

structure Probe where
  marginUm : Int
  overlapUm : Int
  assigned : Option Bool := none
  deriving FromJson, ToJson, Inhabited

structure Door where
  solid : Option Bool := none
  weatherStripped : Option Bool := none
  approvedCloser : Option Bool := none
  deriving FromJson, ToJson, Inhabited

structure Room where
  roomUse : Option String := none
  body : Option Probe := none
  intakes : Option (List Probe) := none
  hazardous : Option Bool := none
  careCondition : Option Bool := none
  dedicated : Option Bool := none
  doors : Option (List Door) := none
  deriving FromJson, ToJson, Inhabited

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  kind : Option String := none
  fuel : Option String := none
  rooms : Option (List Room) := none
  errorUm : Option Nat := none
  intakeCount : Option Nat := none
  locationConditions : Option Bool := none
  otherLocationRules : Option Bool := none
  hazardListed : Option Bool := none
  hazardApproved : Option Bool := none
  directVent : Option Bool := none
  directAirPath : Option Bool := none
  manufacturerAir : Option Bool := none
  chapter7Air : Option Bool := none
  damageExposure : Option Bool := none
  approvedBarrier : Option Bool := none
  enclosureListed : Option Bool := none
  outdoorListed : Option Bool := none
  outdoorLabeled : Option Bool := none
  careVerified : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def restricted (use : String) : Bool :=
  ["sleeping", "bathroom", "toilet", "storageCloset", "surgical"].contains use

def Room.known (r : Room) : Bool :=
  r.roomUse.any fun u => restricted u ||
    ["ordinary", "closet", "alcove", "outdoor", "shaft"].contains u

/-- Negative margin means some portion extends beyond the zone. Positive
    overlap means the two open interiors intersect on every axis. -/
def Probe.inside (p : Probe) (e : Nat) : Bool :=
  p.marginUm ≥ (e : Int) && p.overlapUm > (e : Int)

def Probe.clear (p : Probe) (e : Nat) : Bool :=
  p.overlapUm + (e : Int) ≤ 0

/-- One unambiguous containing room, with separation from every other room. -/
def locate (rooms : List Room) (e : Nat) (probe : Room → Option Probe) : Option Room := do
  let pairs ← rooms.mapM fun r => do return (r, ← probe r)
  guard (pairs.all fun (_, p) => p.marginUm < p.overlapUm &&
    (p.assigned != some true || p.inside e))
  let [(r, p)] := pairs.filter (fun pair => !pair.2.clear e) | none
  guard (p.inside e)
  return r

def Record.shaft (r : Record) : Option Finding := do
  let rooms ← r.rooms
  let e ← r.errorUm
  let probes ← (rooms.filter (·.roomUse == some "shaft")).mapM Room.body
  if probes.any (fun p => p.overlapUm > (e : Int)) then
    return .failed "A mechanical component intersects a reviewed elevator shaft."
  if rooms.any (fun s => s.body.any (fun p => p.assigned == some true && p.clear e)) then
    return .review "Resolve a spatial assignment that conflicts with the surveyed geometry."
  if probes.all (·.clear e) then return .met "The surveyed component clears the inventoried shafts."
  return .review "Resolve possible shaft intrusion within the geometry tolerance."

/-- Three-valued conjunction and disjunction let one known exception
    suffice while requiring evidence to rule out every alternative. -/
def every (xs : List (Option Bool)) : Option Bool :=
  if xs.contains (some false) then some false
  else if xs.all (· == some true) then some true else none

def either (a b : Option Bool) : Option Bool :=
  if a == some true || b == some true then some true
  else if a == some false && b == some false then some false else none

def Room.access (r : Room) : Option Bool := do
  let doors ← r.doors
  guard (!doors.isEmpty)
  every (doors.map fun d => every [d.solid, d.weatherStripped, d.approvedCloser])

def Record.exempt (r : Record) (host : Room) (sources : List Room) : Option Bool :=
  let outside := every [some (sources.all (·.roomUse == some "outdoor")), r.directAirPath]
  let vent := every [r.directVent, outside]
  let solid := every [some (r.fuel == some "solid"), r.manufacturerAir]
  let enclosed := every [host.dedicated, outside, r.chapter7Air, host.access]
  either solid (either vent enclosed)

def Record.sources (r : Record) : Option (List Room) := do
  let n ← r.intakeCount
  let rooms ← r.rooms
  let e ← r.errorUm
  guard (n > 0 && rooms.all (fun s => s.intakes.any (·.length == n)))
  (List.range n).mapM (fun i =>
    locate rooms e (fun s => s.intakes.bind (fun ps => ps[i]?)))

def Record.combustion (r : Record) (host : Room) (air : Bool) : Option Finding := do
  let fuel ← r.fuel
  if fuel == "none" then
    if r.intakeCount.any (· > 0) || r.directVent == some true then
      return .review "Reconcile the nonfuel classification with the combustion-air record."
    return .outside "No fuel firing was identified."
  if fuel != "solid" && fuel != "other" then return .review "Verify the fuel classification."
  let n ← r.intakeCount
  let rooms ← r.rooms
  guard (n > 0 && rooms.all (fun s => s.intakes.any (·.length == n)))
  let some sources := r.sources |
    return .review "Locate every combustion-air source unambiguously."
  let relevant := if air then sources else [host]
  if !relevant.any (fun s => s.roomUse.any restricted) then
    return .met (if air then "All identified intakes are outside restricted rooms."
                 else "The appliance is outside restricted rooms.")
  if ← r.exempt host sources then
    return .outside "A verified combustion-air exception applies to this appliance."
  return .failed (if air then "A combustion-air source is in a restricted room without an established exception."
                  else "The appliance occupies a restricted room without an established exception.")

def general (r : Record) (_ : Room) :=
  assess "The listing conditions and other applicable placement provisions were reviewed."
    [(r.locationConditions, "listing location conditions"), (r.otherLocationRules, "other location provisions")]

def hazard (r : Record) (host : Room) : Option Finding := do
  if !(← host.hazardous) then return .outside "The host is outside the hazardous location classification."
  assess "Listing and approval cover this hazardous installation."
    [(r.hazardListed, "hazard-specific listing"), (r.hazardApproved, "hazard-specific approval")]

def damage (r : Record) (_ : Room) : Option Finding := do
  if !(← r.damageExposure) then return .outside "The survey identified no mechanical damage exposure."
  assess "The installed barrier is approved for the identified exposure."
    [(r.approvedBarrier, "approved impact protection")]

def enclosure (r : Record) (host : Room) : Option Finding := do
  if !r.kind.any (["boiler", "furnace"].contains ·) ||
      !host.roomUse.any (["storageCloset", "closet", "alcove"].contains ·) then
    return .outside "No boiler or furnace in a closet or alcove was identified."
  assess "The listing covers this enclosure." [(r.enclosureListed, "listing for the enclosure")]

def outdoor (r : Record) (host : Room) : Option Finding := do
  if host.roomUse != some "outdoor" then return .outside "The surveyed installation is indoors."
  assess "The appliance has an outdoor listing and label."
    [(r.outdoorListed, "outdoor listing"), (r.outdoorLabeled, "outdoor label")]

def care (r : Record) (host : Room) : Option Finding := do
  if !(← host.careCondition) then return .outside "The identified care occupancy condition does not apply."
  if r.kind != some "fireplace" then
    let fuel ← r.fuel
    if fuel == "none" then return .outside "No fuel-burning appliance or fireplace was identified."
    if fuel != "solid" && fuel != "other" then return .review "Verify the fuel classification."
  assess "The care occupancy review confirms the referenced provision."
    [(r.careVerified, "care occupancy appliance review")]

theorem inside_sound (p : Probe) (e : Nat) (h : p.inside e = true)
    (actual : Int) (bound : p.marginUm ≤ actual + (e : Int)) : 0 ≤ actual := by
  simp [Probe.inside] at h
  omega

theorem clear_sound (p : Probe) (e : Nat) (h : p.clear e = true)
    (actual : Int) (bound : actual ≤ p.overlapUm + (e : Int)) : actual ≤ 0 := by
  simp [Probe.clear] at h
  omega

theorem all_confirmed (xs : List (Option Bool)) (h : every xs = some true) :
    ∀ x ∈ xs, x = some true := by
  unfold every at h
  split at h
  · contradiction
  · split at h
    · rename_i hx
      simpa using hx
    · contradiction

theorem access_requires_doors (r : Room) (h : r.access = some true) :
    ∃ ds, r.doors = some ds ∧ ds ≠ [] ∧
      ∀ d ∈ ds, d.solid = some true ∧ d.weatherStripped = some true ∧ d.approvedCloser = some true := by
  cases hd : r.doors with
  | none => simp [Room.access, guard, hd] at h
  | some ds =>
    cases ds with
    | nil => rw [Room.access, hd] at h; contradiction
    | cons d rest =>
      refine ⟨d :: rest, rfl, by simp, ?_⟩
      intro door member
      let check := fun x : Door => every [x.solid, x.weatherStripped, x.approvedCloser]
      have all : every ((d :: rest).map check) = some true := by
        simpa [Room.access, guard, hd, check] using h
      have one := all_confirmed _ all _ (List.mem_map_of_mem (f := check) member)
      have fields := all_confirmed _ one
      exact ⟨fields _ (by simp), fields _ (by simp), fields _ (by simp)⟩

end Oregon.Building.Location
