import Oregon.Building.Measurement

/-! 2026 OESC Table 1-E, Oregon additions to NEC §620.51(C), §620.51(C)(4) and
    the last sentence of §620.6. One record describes one disconnecting means
    and the room or lift it serves.
    US and SI are the two printed pairs. Never infer a legal basis from IFC units.
    The open side of a door, the status of a device as the required
    disconnecting means, "within sight", the lift type and the occupancy are
    reviewer determinations. None is derived from geometry or model classes.
    Residential lifts, stairway chairlifts and rooms with both a machine room
    and a control room or space go to review. The size of the §110.26(A)
    working space is established elsewhere. -/
namespace Oregon.Building.LiftDisconnect
open Lean Equipment
open Garage (Reading)
open Measurement (Range)

inductive Check where
  | door | group | control | controller | sight | runway | swing
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  basis : Option String := none
  /-- The device is the disconnecting means that §620.51 requires. -/
  disconnectConfirmed : Option Bool := none
  machineRoom : Option Bool := none
  /-- A control room or control space is provided. -/
  controlArea : Option Bool := none
  inControlArea : Option Bool := none
  /-- More than one disconnect is required for a multi-car group. -/
  multiCar : Option Bool := none
  /-- This device is the first disconnect of the group. -/
  firstDisconnect : Option Bool := none
  groupAdjacent : Option Bool := none
  /-- The open side of the machine room access door was verified on site or on
      the reviewed drawings. -/
  openSideConfirmed : Option Bool := none
  /-- The reading starts at the edge of the disconnect nearest the door. -/
  nearestEdgeConfirmed : Option Bool := none
  /-- Nearest disconnect edge to the verified open side of the door. -/
  doorGapUm : Option Reading := none
  /-- `platformLift`, `stairwayChairlift` or `other`. -/
  lift : Option String := none
  residential : Option Bool := none
  occupancyConfirmed : Option Bool := none
  /-- `nearest` or `farthest` points of the disconnect and the motor controller. -/
  controllerSpan : Option String := none
  controllerGapUm : Option Reading := none
  sightOfController : Option Bool := none
  sightOfLift : Option Bool := none
  inRunwayEnclosure : Option Bool := none
  /-- Some machine room door swings into the room. -/
  doorSwingsInward : Option Bool := none
  /-- Relief from §110.26(A) under §620.6(A) through (D) is relied on. -/
  clearanceRelief : Option Bool := none
  /-- Every §110.26(A) working space in the room was established separately. -/
  workingSpaceConfirmed : Option Bool := none
  /-- The arc of an inward-swinging door enters one of those spaces. -/
  arcEncroaches : Option Bool := none
  deriving FromJson, ToJson, Inhabited

/-- Maximums in micrometers: 24 in. or 610 mm at the door, 6 ft or 1.83 m at
    the motor controller. -/
def limit (door us : Bool) : Nat :=
  if door then (if us then 609600 else 610000) else (if us then 1828800 else 1830000)

def usBasis : String → Option Bool
  | "US" => some true
  | "SI" => some false
  | _ => none

def positive (x : Option Reading) : Option Reading := do
  let reading ← x
  guard (reading.value > 0)
  return reading

/-- The text names no measuring points at the motor controller. A farthest-point
    reading can confirm compliance only. A nearest-point reading can establish
    a deficiency only. -/
def span : String → Option (Bool × Bool)
  | "farthest" => some (true, false)
  | "nearest" => some (false, true)
  | _ => none

inductive Scope where
  | excluded (reason : String)
  | unsettled (reason : String)
  | judged (ok : Bool)
  | compare (canMeet canFail : Bool) (x : Range)

def bothRooms : String :=
  "Both a machine room and a control room or space are recorded. Confirm which location governs."

/-- Common gate for the platform lift checks. `none` continues to the check. -/
def liftGate (r : Record) : Option (Option Scope) := do
  match ← r.lift with
  | "other" => return some (.excluded "The equipment is not a platform lift.")
  | "stairwayChairlift" => return some (.unsettled "Stairway chairlifts are not screened here.")
  | "platformLift" =>
    guard (r.occupancyConfirmed == some true)
    if ← r.residential then
      return some (.unsettled "Review residential installations under the separate residential provision.")
    return none
  | _ => none

def scope (k : Check) (r : Record) : Option Scope := do
  guard (r.recordConfirmed == some true && r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if k == .swing then
    if !(← r.machineRoom) then return .excluded "No machine room is recorded."
    if !(← r.doorSwingsInward) then return .excluded "No machine room door swings inward."
    if ← r.clearanceRelief then
      return .unsettled "Confirm which working clearances remain required where relief is relied on."
    guard (r.workingSpaceConfirmed == some true)
    return .judged !(← r.arcEncroaches)
  if !(← r.disconnectConfirmed) then
    return .excluded "The device is not recorded as the required disconnecting means."
  match k with
  | .door | .group =>
    if !(← r.machineRoom) then return .excluded "No machine room is recorded."
    let multi ← r.multiCar
    if k == .group && !multi then return .excluded "No multi-car group is recorded."
    if ← r.controlArea then return .unsettled bothRooms
    if k == .group then return .judged (← r.groupAdjacent)
    if multi then
      if !(← r.firstDisconnect) then
        return .excluded "The door distance applies to the first disconnect of the group."
    let us ← usBasis (← r.basis)
    guard (r.openSideConfirmed == some true && r.nearestEdgeConfirmed == some true)
    return .compare true true ⟨← positive r.doorGapUm, "um", 0, some (limit true us)⟩
  | .control =>
    if !(← r.controlArea) then return .excluded "No control room or control space is recorded."
    if ← r.machineRoom then return .unsettled bothRooms
    return .judged (← r.inControlArea)
  | .controller | .sight | .runway =>
    if let some early ← liftGate r then return early
    match k with
    | .sight =>
      if r.sightOfController == some true || r.sightOfLift == some true then return .judged true
      guard (r.sightOfController == some false && r.sightOfLift == some false)
      return .judged false
    | .runway => return .judged !(← r.inRunwayEnclosure)
    | _ =>
      let us ← usBasis (← r.basis)
      let (canMeet, canFail) ← span (← r.controllerSpan)
      return .compare canMeet canFail ⟨← positive r.controllerGapUm, "um", 0, some (limit false us)⟩
  | .swing => none

def settle (canMeet canFail : Bool) (x : Range) : Finding :=
  match x.decideReading with
  | .failed reason =>
    if canFail then .failed reason
    else .review "Measure between the nearest points before treating the excess as a deficiency."
  | .met reason =>
    if canMeet then .met reason
    else .review "Measure between the farthest points before treating the distance as compliant."
  | other => other

def evaluate (k : Check) (r : Record) : Option Finding :=
  (scope k r).map fun
    | .excluded reason => .outside reason
    | .unsettled reason => .review reason
    | .judged true => .met "The record confirms the placement condition."
    | .judged false => .failed "The record identifies a placement deficiency."
    | .compare canMeet canFail x => settle canMeet canFail x

/-- Numbers and the fixed unit label only. No record text is echoed. -/
def metrics (k : Check) (r : Record) : Json :=
  match scope k r with
  | some (.compare _ _ x) => Json.mkObj [("comparison", toJson x)]
  | _ => Json.mkObj []

/-! Soundness. -/

theorem settle_met (m f : Bool) (x : Range) (reason : String)
    (h : settle m f x = .met reason) : m = true ∧ x.decideReading = .met reason := by
  unfold settle at h
  split at h
  · split at h <;> contradiction
  · split at h
    · rename_i eq c
      injection h with h
      exact ⟨c, h ▸ eq⟩
    · contradiction
  · rename_i _ ne
    exact absurd h (ne reason)

theorem settle_failed (m f : Bool) (x : Range) (reason : String)
    (h : settle m f x = .failed reason) : f = true ∧ x.decideReading = .failed reason := by
  unfold settle at h
  split at h
  · split at h
    · rename_i eq c
      injection h with h
      exact ⟨c, h ▸ eq⟩
    · contradiction
  · split at h <;> contradiction
  · rename_i ne _
    exact absurd h (ne reason)

/-- A met finding is a recorded determination or covers every value within
    the measurement interval. -/
theorem met_sound (k : Check) (r : Record) (reason : String)
    (h : evaluate k r = some (.met reason)) :
    scope k r = some (.judged true) ∨ ∃ f x, scope k r = some (.compare true f x) ∧
      ∀ n, x.reading.low ≤ n → n ≤ x.reading.high → ∀ upper, x.maximum = some upper → n ≤ upper := by
  unfold evaluate at h
  cases hs : scope k r with
  | none => simp [hs] at h
  | some s =>
    cases s with
    | excluded why => simp [hs] at h
    | unsettled why => simp [hs] at h
    | judged ok => cases ok <;> simp [hs] at h ⊢
    | compare m f x =>
      simp [hs] at h
      obtain ⟨c, d⟩ := settle_met m f x reason h
      exact .inr ⟨f, x, c ▸ rfl, fun n hl hh =>
        (Measurement.interval_sound x reason d n hl hh).2⟩

/-- A deficiency is a recorded determination or a governing reading whose
    whole interval lies beyond the limit. -/
theorem failed_sound (k : Check) (r : Record) (reason : String)
    (h : evaluate k r = some (.failed reason)) :
    scope k r = some (.judged false) ∨
      ∃ m x, scope k r = some (.compare m true x) ∧ x.decideReading = .failed reason := by
  unfold evaluate at h
  cases hs : scope k r with
  | none => simp [hs] at h
  | some s =>
    cases s with
    | excluded why => simp [hs] at h
    | unsettled why => simp [hs] at h
    | judged ok => cases ok <;> simp [hs] at h ⊢
    | compare m f x =>
      simp [hs] at h
      obtain ⟨c, d⟩ := settle_failed m f x reason h
      exact .inr ⟨m, x, c ▸ rfl, d⟩

/-- The US pair never exceeds the SI pair, so a US pass is also an SI pass. -/
theorem us_within_si (door : Bool) : limit door true ≤ limit door false := by
  cases door <;> decide

theorem limit_exact : limit true true = 24 * 25400 ∧ limit true false = 610 * 1000 ∧
    limit false true = 72 * 25400 ∧ limit false false = 1830 * 1000 := by decide

/-- One reading never both confirms and defeats the controller distance. -/
theorem span_one_way (s : String) (m f : Bool) (h : span s = some (m, f)) : m ≠ f := by
  unfold span at h
  split at h <;> simp at h <;> obtain ⟨rfl, rfl⟩ := h <;> decide

/-! Tests. -/
private def room : Record where
  recordRef := some "E-501"
  recordConfirmed := some true
  basis := some "US"
  disconnectConfirmed := some true
  machineRoom := some true
  controlArea := some false
  multiCar := some false
  openSideConfirmed := some true
  nearestEdgeConfirmed := some true
  doorGapUm := some ⟨500000,2000⟩
  doorSwingsInward := some true
  clearanceRelief := some false
  workingSpaceConfirmed := some true
  arcEncroaches := some false

private def bank : Record :=
  { room with multiCar := some true, firstDisconnect := some true, groupAdjacent := some true }

private def control : Record :=
  { room with machineRoom := some false, controlArea := some true, inControlArea := some true }

private def lift : Record where
  recordRef := some "E-502"
  recordConfirmed := some true
  basis := some "US"
  disconnectConfirmed := some true
  lift := some "platformLift"
  residential := some false
  occupancyConfirmed := some true
  controllerSpan := some "farthest"
  controllerGapUm := some ⟨1500000,5000⟩
  sightOfController := some true
  inRunwayEnclosure := some false

private def value (k : Check) (r : Record) := (evaluate k r).bind (·.value)
private def isReview : Option Finding → Bool | some (.review _) => true | _ => false
private def isOutside : Option Finding → Bool | some (.outside _) => true | _ => false

-- Door: exact boundary, uncertainty and both unit pairs.
#guard value .door room == some 1
#guard value .door { room with doorGapUm := some ⟨609600,0⟩ } == some 1
#guard value .door { room with doorGapUm := some ⟨609601,0⟩ } == some 0
#guard isReview (evaluate .door { room with doorGapUm := some ⟨609600,1⟩ })
#guard isReview (evaluate .door { room with doorGapUm := some ⟨611600,2000⟩ })
#guard value .door { room with doorGapUm := some ⟨611601,2000⟩ } == some 0
#guard value .door { room with basis := some "SI", doorGapUm := some ⟨610000,0⟩ } == some 1
#guard value .door { room with basis := some "SI", doorGapUm := some ⟨610001,0⟩ } == some 0
#guard value .door { room with doorGapUm := some ⟨610000,0⟩ } == some 0
-- Door: multi-car groups, rooms and classification.
#guard value .door bank == some 1
#guard value .door { bank with doorGapUm := some ⟨700000,0⟩ } == some 0
#guard isOutside (evaluate .door { bank with firstDisconnect := some false, doorGapUm := some ⟨900000,0⟩ })
#guard (evaluate .door { bank with firstDisconnect := none }).isNone
#guard isOutside (evaluate .door { room with machineRoom := some false })
#guard isOutside (evaluate .door { room with disconnectConfirmed := some false })
#guard isReview (evaluate .door { room with controlArea := some true })
#guard isReview (evaluate .door { room with controlArea := some true, doorGapUm := some ⟨900000,0⟩ })
-- Group adjacency is a recorded determination for multi-car groups only.
#guard value .group bank == some 1
#guard value .group { bank with groupAdjacent := some false } == some 0
#guard value .group { bank with firstDisconnect := some false } == some 1
#guard isOutside (evaluate .group room)
#guard isOutside (evaluate .group { bank with machineRoom := some false })
#guard isReview (evaluate .group { bank with controlArea := some true })
#guard (evaluate .group { bank with groupAdjacent := none }).isNone
-- Control room or control space.
#guard value .control control == some 1
#guard value .control { control with inControlArea := some false } == some 0
#guard isOutside (evaluate .control room)
#guard isReview (evaluate .control { control with machineRoom := some true })
#guard (evaluate .control { control with inControlArea := none }).isNone
#guard (evaluate .control { control with machineRoom := none }).isNone
-- Controller distance: a farthest reading confirms, a nearest reading defeats.
#guard value .controller lift == some 1
#guard value .controller { lift with controllerGapUm := some ⟨1828800,0⟩ } == some 1
#guard isReview (evaluate .controller { lift with controllerGapUm := some ⟨1828800,1⟩ })
#guard isReview (evaluate .controller { lift with controllerGapUm := some ⟨1828801,0⟩ })
#guard isReview (evaluate .controller { lift with controllerSpan := some "nearest" })
#guard value .controller { lift with controllerSpan := some "nearest", controllerGapUm := some ⟨1828801,0⟩ } == some 0
#guard isReview (evaluate .controller { lift with controllerSpan := some "nearest", controllerGapUm := some ⟨1830000,5000⟩ })
#guard value .controller { lift with controllerSpan := some "nearest", controllerGapUm := some ⟨1833801,5000⟩ } == some 0
#guard value .controller { lift with basis := some "SI", controllerGapUm := some ⟨1830000,0⟩ } == some 1
#guard value .controller { lift with basis := some "SI", controllerSpan := some "nearest", controllerGapUm := some ⟨1830000,0⟩ } == none
#guard value .controller { lift with basis := some "SI", controllerSpan := some "nearest", controllerGapUm := some ⟨1830001,0⟩ } == some 0
-- Sight needs one confirmed view or two confirmed failures.
#guard value .sight lift == some 1
#guard value .sight { lift with sightOfController := some false, sightOfLift := some true } == some 1
#guard value .sight { lift with sightOfController := none, sightOfLift := some true } == some 1
#guard value .sight { lift with sightOfController := some false, sightOfLift := some false } == some 0
#guard (evaluate .sight { lift with sightOfController := some false }).isNone
#guard (evaluate .sight { lift with sightOfController := none }).isNone
-- Runway enclosure.
#guard value .runway lift == some 1
#guard value .runway { lift with inRunwayEnclosure := some true } == some 0
#guard (evaluate .runway { lift with inRunwayEnclosure := none }).isNone
-- Lift type and occupancy are never assumed.
#guard [Check.controller, .sight, .runway].all fun k =>
  isReview (evaluate k { lift with residential := some true }) &&
  isReview (evaluate k { lift with lift := some "stairwayChairlift" }) &&
  isOutside (evaluate k { lift with lift := some "other" }) &&
  isOutside (evaluate k { lift with disconnectConfirmed := some false }) &&
  (evaluate k { lift with lift := none }).isNone &&
  (evaluate k { lift with lift := some "wheelchairLift" }).isNone &&
  (evaluate k { lift with residential := none }).isNone &&
  (evaluate k { lift with occupancyConfirmed := none }).isNone &&
  (evaluate k { lift with disconnectConfirmed := none }).isNone
#guard isReview (evaluate .runway { lift with residential := some true, inRunwayEnclosure := some true })
-- Door swing.
#guard value .swing room == some 1
#guard value .swing { room with arcEncroaches := some true } == some 0
#guard isOutside (evaluate .swing { room with doorSwingsInward := some false, arcEncroaches := some true })
#guard isOutside (evaluate .swing { room with machineRoom := some false })
#guard isReview (evaluate .swing { room with clearanceRelief := some true, arcEncroaches := some true })
#guard value .swing { room with disconnectConfirmed := none, basis := none, doorGapUm := none } == some 1
#guard (evaluate .swing { room with workingSpaceConfirmed := some false }).isNone
#guard (evaluate .swing { room with clearanceRelief := none }).isNone
#guard (evaluate .swing { room with doorSwingsInward := none }).isNone
#guard (evaluate .swing { room with arcEncroaches := none }).isNone
-- Missing or unrecognized evidence gives no finding.
#guard (evaluate .door { room with recordRef := some "  " }).isNone
#guard (evaluate .door { room with recordConfirmed := some false }).isNone
#guard (evaluate .door { room with disconnectConfirmed := none }).isNone
#guard (evaluate .door { room with machineRoom := none }).isNone
#guard (evaluate .door { room with controlArea := none }).isNone
#guard (evaluate .door { room with multiCar := none }).isNone
#guard (evaluate .door { room with basis := none }).isNone
#guard (evaluate .door { room with basis := some "metric" }).isNone
#guard (evaluate .door { room with openSideConfirmed := none }).isNone
#guard (evaluate .door { room with openSideConfirmed := some false }).isNone
#guard (evaluate .door { room with nearestEdgeConfirmed := none }).isNone
#guard (evaluate .door { room with doorGapUm := none }).isNone
#guard (evaluate .door { room with doorGapUm := some ⟨0,0⟩ }).isNone
#guard (evaluate .controller { lift with basis := none }).isNone
#guard (evaluate .controller { lift with controllerSpan := none }).isNone
#guard (evaluate .controller { lift with controllerSpan := some "center" }).isNone
#guard (evaluate .controller { lift with controllerGapUm := none }).isNone
#guard (evaluate .swing { room with recordConfirmed := none }).isNone
-- An error wider than the value truncates the lower bound to zero.
#guard isReview (evaluate .door { room with doorGapUm := some ⟨500000,700000⟩ })
-- Metrics appear only for numeric comparisons and carry no record text.
#guard (metrics .door room).compress ==
  "{\"comparison\":{\"maximum\":609600,\"minimum\":0,\"reading\":{\"error\":2000,\"value\":500000},\"unit\":\"um\"}}"
#guard (metrics .controller { lift with basis := some "SI" }).compress ==
  "{\"comparison\":{\"maximum\":1830000,\"minimum\":0,\"reading\":{\"error\":5000,\"value\":1500000},\"unit\":\"um\"}}"
#guard [Check.group, .control, .sight, .runway, .swing].all fun k =>
  (metrics k bank).compress == "{}" && (metrics k control).compress == "{}" &&
  (metrics k lift).compress == "{}"
#guard (metrics .door { room with controlArea := some true }).compress == "{}"
#guard (metrics .door { room with basis := none }).compress == "{}"
#guard (toJson room).compress.length > 0 && (fromJson? (toJson lift) : Except String Record).isOk

end Oregon.Building.LiftDisconnect
