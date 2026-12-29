import Oregon.Building.Measurement

/-! 2026 OESC Table 1-E, Oregon text of NEC §620.7(A) with its exception and
    §620.51(B). One record describes one receptacle or one disconnecting means.
    Only the conditions printed in the table are screened. The unamended NEC
    text, the rest of §620.7, §620.24 and NFPA 72 are not available here and go
    to review or are left to a separate determination.
    The location class, the ratings, the listing, the status of a device as the
    required disconnecting means and the presence of sprinklers are reviewer
    determinations. None is derived from geometry or model classes.
    A sprinkler-initiated opening is never a deficiency and is never confirmed
    without sprinklers in the named spaces, an elevator and a completed NFPA 72
    determination. -/
namespace Oregon.Building.LiftPower
open Lean Equipment

inductive Check where
  | gfci | remote | opening | autoClose | restore
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  /-- The device is a receptacle. -/
  receptacleConfirmed : Option Bool := none
  /-- Rated voltage of the receptacle, not the nominal circuit voltage. -/
  ratedVolts : Option Nat := none
  singlePhase : Option Bool := none
  ratedAmps : Option Nat := none
  /-- The location class was verified on site or on the reviewed drawings. -/
  locationConfirmed : Option Bool := none
  /-- `pit`, `hoistway`, `windTowerCar`, `liftPlatform`, `liftRunway`,
      `liftMachinerySpace`, `wellway`, `car`, `machineRoom`, `controlRoom`,
      `machinerySpace`, `controlSpace` or `other`. -/
  location : Option String := none
  /-- The receptacle supplies a permanently installed sump pump. -/
  sumpPump : Option Bool := none
  /-- A single receptacle, not a duplex or multiple device. -/
  singleReceptacle : Option Bool := none
  /-- It is in addition to the receptacle that §620.24 requires. -/
  additionalToRequired : Option Bool := none
  /-- The receptacle itself is the ground-fault circuit-interrupter type. -/
  gfciType : Option Bool := none
  listed : Option Bool := none
  classA : Option Bool := none
  /-- The device is the disconnecting means that §620.51 requires. -/
  disconnectConfirmed : Option Bool := none
  /-- A provision opens or closes the disconnect from another part of the
      premises. A sprinkler-initiated automatic opening is not counted here. -/
  remoteProvision : Option Bool := none
  /-- A provision opens the power supply automatically for sprinkler operation. -/
  sprinklerOpening : Option Bool := none
  /-- Sprinklers are installed in a hoistway, machine room, control room,
      machinery space or control space. -/
  sprinklersInstalled : Option Bool := none
  /-- The disconnect serves an elevator. -/
  servesElevator : Option Bool := none
  /-- The opening occurs before water is applied. -/
  opensBeforeWater : Option Bool := none
  /-- Conformance with NFPA 72 as adopted was established separately. -/
  fireAlarmConfirmed : Option Bool := none
  /-- A provision closes the disconnect automatically. -/
  autoCloseProvision : Option Bool := none
  /-- Power is restored by manual means only. -/
  manualRestoreOnly : Option Bool := none
  deriving FromJson, ToJson, Inhabited

/-- Receptacle ratings the provision names. -/
def rated (volts amps : Nat) (single : Bool) : Bool :=
  volts == 125 && single && (amps == 15 || amps == 20)

inductive Place where
  | named | unclear | base | elsewhere
  deriving DecidableEq

/-- `named` locations are the ones the provision lists. An ordinary car is
    `unclear` because the printed sentence can be read either way. Rooms and
    spaces covered only by text that is not in the table are `base`. -/
def place : String → Option Place
  | "pit" | "hoistway" | "windTowerCar" | "liftPlatform" | "liftRunway"
  | "liftMachinerySpace" | "wellway" => some .named
  | "car" => some .unclear
  | "machineRoom" | "controlRoom" | "machinerySpace" | "controlSpace" => some .base
  | "other" => some .elsewhere
  | _ => none

inductive Scope where
  | excluded (reason : String)
  | unsettled (reason : String)
  | judged (ok : Bool)

def scope (k : Check) (r : Record) : Option Scope := do
  guard (r.recordConfirmed == some true && r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if k == .gfci then
    if !(← r.receptacleConfirmed) then return .excluded "The device is not recorded as a receptacle."
    let volts ← r.ratedVolts
    let amps ← r.ratedAmps
    guard (volts > 0 && amps > 0)
    if !rated volts amps (← r.singlePhase) then
      return .excluded "The receptacle ratings are not the ratings this provision names."
    guard (r.locationConfirmed == some true)
    match ← place (← r.location) with
    | .elsewhere =>
      return .excluded "The location is not one this provision names. Other provisions are not screened here."
    | .unclear =>
      return .unsettled "Confirm whether the provision reaches a car that is not part of a wind turbine tower installation."
    | .base =>
      return .unsettled "Review this room or space under the provisions that are not amended in the Oregon table."
    | .named =>
      if ← r.sumpPump then
        if (← r.singleReceptacle) && (← r.additionalToRequired) then
          return .excluded "The sump pump exception is recorded for this single additional receptacle."
      return .judged ((← r.gfciType) && (← r.listed) && (← r.classA))
  if !(← r.disconnectConfirmed) then
    return .excluded "The device is not recorded as the required disconnecting means."
  match k with
  | .remote =>
    if ← r.remoteProvision then return .judged false
    if !(← r.sprinklerOpening) then return .judged true
    if ← r.sprinklersInstalled then return .judged true
    return .unsettled "An automatic opening is recorded without sprinklers in the named spaces. Confirm its basis."
  | .opening =>
    if !(← r.sprinklerOpening) then return .excluded "No sprinkler-initiated opening is recorded."
    if !(← r.sprinklersInstalled) then
      return .unsettled "An automatic opening is recorded without sprinklers in the named spaces. Confirm its basis."
    if !(← r.servesElevator) then
      return .unsettled "The permitted automatic opening is stated for elevators. Confirm its use on other equipment."
    if !(← r.fireAlarmConfirmed) then
      return .unsettled "Establish conformance with NFPA 72 as adopted before relying on the automatic opening."
    if !(← r.opensBeforeWater) then
      return .unsettled "The opening is not recorded as occurring before water is applied. Confirm the sequence."
    return .judged true
  | .autoClose => return .judged !(← r.autoCloseProvision)
  | .restore => return .judged (← r.manualRestoreOnly)
  | .gfci => none

def evaluate (k : Check) (r : Record) : Option Finding :=
  (scope k r).map fun
    | .excluded reason => .outside reason
    | .unsettled reason => .review reason
    | .judged true => .met "The record confirms the selected condition."
    | .judged false => .failed "The record identifies a deficiency in the selected condition."

/-- Recorded ratings only, and only when the receptacle is judged. No record
    text is echoed. -/
def metrics (k : Check) (r : Record) : Json :=
  match k, scope k r, r.ratedVolts, r.ratedAmps with
  | .gfci, some (.judged _), some volts, some amps =>
    Json.mkObj [("ratedVolts", toJson volts), ("ratedAmps", toJson amps)]
  | _, _, _, _ => Json.mkObj []

/-! Soundness. -/

theorem met_sound (k : Check) (r : Record) (reason : String)
    (h : evaluate k r = some (.met reason)) : scope k r = some (.judged true) := by
  unfold evaluate at h
  cases hs : scope k r with
  | none => simp [hs] at h
  | some s =>
    cases s with
    | excluded why => simp [hs] at h
    | unsettled why => simp [hs] at h
    | judged ok => cases ok <;> simp [hs] at h ⊢

theorem failed_sound (k : Check) (r : Record) (reason : String)
    (h : evaluate k r = some (.failed reason)) : scope k r = some (.judged false) := by
  unfold evaluate at h
  cases hs : scope k r with
  | none => simp [hs] at h
  | some s =>
    cases s with
    | excluded why => simp [hs] at h
    | unsettled why => simp [hs] at h
    | judged ok => cases ok <;> simp [hs] at h ⊢

/-- The sprinkler sequence is a conditional permission. Missing or contrary
    evidence cannot by itself establish a violation. -/
theorem opening_never_failed (r : Record) (reason : String) :
    evaluate .opening r ≠ some (.failed reason) := by
  intro h
  have hs := failed_sound _ _ _ h
  simp [scope, guard, Option.bind_eq_some_iff] at hs
  repeat' first | split at hs | obtain ⟨_, hs⟩ := hs | contradiction

/-- No finding of any kind without a confirmed record. -/
theorem needs_record (k : Check) (r : Record) (h : r.recordConfirmed ≠ some true) :
    evaluate k r = none := by
  have : (r.recordConfirmed == some true) = false := by simpa using h
  simp [evaluate, scope, this, guard, failure]

/-- The ratings test admits exactly the two named combinations. -/
theorem rated_exact (volts amps : Nat) (single : Bool) :
    rated volts amps single = true ↔ volts = 125 ∧ single = true ∧ (amps = 15 ∨ amps = 20) := by
  simp [rated, and_assoc]

/-- Only the seven listed strings are named locations. -/
theorem place_named (s : String) (h : place s = some .named) :
    s ∈ ["pit", "hoistway", "windTowerCar", "liftPlatform", "liftRunway",
      "liftMachinerySpace", "wellway"] := by
  unfold place at h
  split at h <;> simp_all

/-! Tests. -/
private def outlet : Record where
  recordRef := some "E-601"
  recordConfirmed := some true
  receptacleConfirmed := some true
  ratedVolts := some 125
  singlePhase := some true
  ratedAmps := some 20
  locationConfirmed := some true
  location := some "pit"
  sumpPump := some false
  gfciType := some true
  listed := some true
  classA := some true

private def sump : Record :=
  { outlet with sumpPump := some true, singleReceptacle := some true,
                additionalToRequired := some true, gfciType := some false }

private def main : Record where
  recordRef := some "E-602"
  recordConfirmed := some true
  disconnectConfirmed := some true
  remoteProvision := some false
  sprinklerOpening := some false
  autoCloseProvision := some false
  manualRestoreOnly := some true

private def trip : Record :=
  { main with sprinklerOpening := some true, sprinklersInstalled := some true,
              servesElevator := some true, opensBeforeWater := some true,
              fireAlarmConfirmed := some true }

private def value (k : Check) (r : Record) := (evaluate k r).bind (·.value)
private def isReview : Option Finding → Bool | some (.review _) => true | _ => false
private def isOutside : Option Finding → Bool | some (.outside _) => true | _ => false

-- Receptacle type, listing and class are all required.
#guard value .gfci outlet == some 1
#guard value .gfci { outlet with ratedAmps := some 15 } == some 1
#guard value .gfci { outlet with gfciType := some false } == some 0
#guard value .gfci { outlet with listed := some false } == some 0
#guard value .gfci { outlet with classA := some false } == some 0
#guard (evaluate .gfci { outlet with gfciType := none }).isNone
#guard (evaluate .gfci { outlet with listed := none }).isNone
#guard (evaluate .gfci { outlet with classA := none }).isNone
#guard (evaluate .gfci { outlet with classA := none, gfciType := some false }).isNone
-- Every named location, and nothing else, is judged.
#guard ["pit", "hoistway", "windTowerCar", "liftPlatform", "liftRunway",
    "liftMachinerySpace", "wellway"].all fun s =>
  value .gfci { outlet with location := some s } == some 1 &&
  value .gfci { outlet with location := some s, classA := some false } == some 0
#guard ["car", "machineRoom", "controlRoom", "machinerySpace", "controlSpace"].all fun s =>
  isReview (evaluate .gfci { outlet with location := some s }) &&
  isReview (evaluate .gfci { outlet with location := some s, gfciType := some false })
#guard isOutside (evaluate .gfci { outlet with location := some "other" })
#guard isOutside (evaluate .gfci { outlet with location := some "other", gfciType := some false })
#guard ["Pit", "pits", "elevatorPit", "runway", "platform", "escalator", ""].all fun s =>
  (evaluate .gfci { outlet with location := some s }).isNone
#guard (evaluate .gfci { outlet with location := none }).isNone
#guard (evaluate .gfci { outlet with locationConfirmed := none }).isNone
#guard (evaluate .gfci { outlet with locationConfirmed := some false }).isNone
-- Ratings: other ratings are outside, missing or zero ratings give no finding.
#guard isOutside (evaluate .gfci { outlet with ratedVolts := some 250, gfciType := some false })
#guard isOutside (evaluate .gfci { outlet with ratedVolts := some 120 })
#guard isOutside (evaluate .gfci { outlet with ratedAmps := some 30, gfciType := some false })
#guard isOutside (evaluate .gfci { outlet with singlePhase := some false })
#guard isOutside (evaluate .gfci { outlet with ratedAmps := some 30, location := some "elevatorPit" })
#guard (evaluate .gfci { outlet with ratedVolts := none }).isNone
#guard (evaluate .gfci { outlet with ratedAmps := none }).isNone
#guard (evaluate .gfci { outlet with singlePhase := none }).isNone
#guard (evaluate .gfci { outlet with ratedVolts := some 0 }).isNone
#guard (evaluate .gfci { outlet with ratedAmps := some 0 }).isNone
#guard isOutside (evaluate .gfci { outlet with receptacleConfirmed := some false })
#guard (evaluate .gfci { outlet with receptacleConfirmed := none }).isNone
-- Sump pump exception needs all three conditions and a named location.
#guard isOutside (evaluate .gfci sump)
#guard value .gfci { sump with singleReceptacle := some false } == some 0
#guard value .gfci { sump with additionalToRequired := some false } == some 0
#guard value .gfci { sump with additionalToRequired := some false, gfciType := some true } == some 1
#guard (evaluate .gfci { sump with singleReceptacle := none }).isNone
#guard (evaluate .gfci { sump with additionalToRequired := none }).isNone
#guard (evaluate .gfci { outlet with sumpPump := none }).isNone
#guard value .gfci { sump with sumpPump := some false } == some 0
#guard isReview (evaluate .gfci { sump with location := some "machineRoom" })
#guard isOutside (evaluate .gfci { sump with ratedAmps := some 30 })
-- Remote operation.
#guard value .remote main == some 1
#guard value .remote { main with remoteProvision := some true } == some 0
#guard value .remote { trip with remoteProvision := some true } == some 0
#guard value .remote trip == some 1
#guard value .remote { trip with fireAlarmConfirmed := some false, servesElevator := none } == some 1
#guard isReview (evaluate .remote { trip with sprinklersInstalled := some false })
#guard (evaluate .remote { trip with sprinklersInstalled := none }).isNone
#guard (evaluate .remote { main with remoteProvision := none }).isNone
#guard (evaluate .remote { main with sprinklerOpening := none }).isNone
-- Sprinkler-initiated opening is confirmed only with every gate, and never fails.
#guard value .opening trip == some 1
#guard isOutside (evaluate .opening main)
#guard isReview (evaluate .opening { trip with sprinklersInstalled := some false })
#guard isReview (evaluate .opening { trip with servesElevator := some false })
#guard isReview (evaluate .opening { trip with fireAlarmConfirmed := some false })
#guard isReview (evaluate .opening { trip with opensBeforeWater := some false })
#guard isReview (evaluate .opening { trip with fireAlarmConfirmed := some false, opensBeforeWater := none })
#guard (evaluate .opening { trip with sprinklersInstalled := none }).isNone
#guard (evaluate .opening { trip with servesElevator := none }).isNone
#guard (evaluate .opening { trip with fireAlarmConfirmed := none }).isNone
#guard (evaluate .opening { trip with opensBeforeWater := none }).isNone
#guard (evaluate .opening { main with sprinklerOpening := none }).isNone
#guard [some true, some false, none].all fun a => [some true, some false, none].all fun b =>
  [some true, some false, none].all fun c => [some true, some false, none].all fun d =>
    value .opening { trip with sprinklersInstalled := a, servesElevator := b,
                               fireAlarmConfirmed := c, opensBeforeWater := d } != some 0
-- Automatic closing and manual restoration are separate determinations.
#guard value .autoClose main == some 1
#guard value .autoClose { main with autoCloseProvision := some true } == some 0
#guard value .autoClose { trip with autoCloseProvision := some true } == some 0
#guard value .autoClose { main with manualRestoreOnly := none, remoteProvision := none } == some 1
#guard (evaluate .autoClose { main with autoCloseProvision := none }).isNone
#guard value .restore main == some 1
#guard value .restore { main with manualRestoreOnly := some false } == some 0
#guard value .restore { main with autoCloseProvision := none } == some 1
#guard (evaluate .restore { main with manualRestoreOnly := none }).isNone
-- The disconnect status and the record are never assumed.
#guard [Check.remote, .opening, .autoClose, .restore].all fun k =>
  isOutside (evaluate k { trip with disconnectConfirmed := some false }) &&
  (evaluate k { trip with disconnectConfirmed := none }).isNone &&
  (evaluate k outlet).isNone
#guard (evaluate .gfci main).isNone
#guard [Check.gfci, .remote, .opening, .autoClose, .restore].all fun k =>
  [outlet, sump, main, trip].all fun r =>
    (evaluate k { r with recordRef := some "  " }).isNone &&
    (evaluate k { r with recordRef := none }).isNone &&
    (evaluate k { r with recordConfirmed := some false }).isNone &&
    (evaluate k { r with recordConfirmed := none }).isNone
-- Metrics carry the recorded ratings for a judged receptacle only.
#guard (metrics .gfci outlet).compress == "{\"ratedAmps\":20,\"ratedVolts\":125}"
#guard (metrics .gfci { outlet with gfciType := some false }).compress == "{\"ratedAmps\":20,\"ratedVolts\":125}"
#guard (metrics .gfci sump).compress == "{}"
#guard (metrics .gfci { outlet with ratedAmps := some 30 }).compress == "{}"
#guard (metrics .gfci { outlet with location := some "car" }).compress == "{}"
#guard (metrics .gfci { outlet with classA := none }).compress == "{}"
#guard [Check.remote, .opening, .autoClose, .restore].all fun k =>
  (metrics k trip).compress == "{}" && (metrics k outlet).compress == "{}"
#guard (toJson outlet).compress.length > 0 && (fromJson? (toJson trip) : Except String Record).isOk

end Oregon.Building.LiftPower
