import Oregon.Building.Equipment

/-! 2026 OESC, NFPA 70 TIAs 26-3 (§430.132) and 26-1 (§680.21(C)(1)–(2)).
    One reviewed motor and a single supply output. The device inventory covers
    only the run from that output to the motor. Review outlet protection
    separately across the circuit, including the supply side. -/
namespace Oregon.Building.MotorProtection
open Lean Equipment

inductive Check where
  | converter | poolDrive | poolOutlet | lowVoltage
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  /-- "converter" for power conversion equipment, "board" or "transformer". -/
  supplyKind : Option String := none
  /-- All ground-fault devices in order from supply output to motor.
      An explicit empty list records a reviewed run with none present. -/
  devices : Option (List String) := none
  poolMotor : Option Bool := none
  variableSpeed : Option Bool := none
  /-- The identified output belongs to the motor's adjustable-speed drive. -/
  adjustableSpeedDrive : Option Bool := none
  driveRoleConfirmed : Option Bool := none
  /-- A reviewer identified the outlet serving this motor. -/
  outletConfirmed : Option Bool := none
  /-- Independent finding under the applicable §680.5(B) or (C), including upstream protection. -/
  outletProtected : Option Bool := none
  exceptionClaimed : Option Bool := none
  lowVoltageMotor : Option Bool := none
  motorListed : Option Bool := none
  groundingRequired : Option Bool := none
  withinContactLimit : Option Bool := none
  supplyListed : Option Bool := none
  /-- Reviewed against §680.23(A)(2). -/
  supplyCompliant : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def path (r : Record) : Option (String × List String) := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  let supply ← r.supplyKind
  guard (["converter", "board", "transformer"].contains supply)
  let devices ← r.devices
  guard (devices.all fun d => ["GFCI", "SPGFCI", "otherGroundFault"].contains d)
  return (supply, devices)

private def converter (supply : String) (devices : List String) : Finding :=
  if supply != "converter" then .outside "The reviewed output is not a converter output."
  else if devices.contains "GFCI" || devices.contains "SPGFCI" then
    .failed "A GFCI or SPGFCI is on the converter output run."
  else .met "The converter output run is free of GFCIs and SPGFCIs."

private def poolDrive (r : Record) (devices : List String) : Option Finding := do
  if r.driveRoleConfirmed != some true then
    return .review "Verify the role of the supply output in speed control."
  let variableSpeed ← r.variableSpeed
  let drive ← r.adjustableSpeedDrive
  if !variableSpeed || !drive then
    return .outside "The motor and supply do not form a variable-speed pool drive."
  if devices.isEmpty then return .met "The drive output run has no ground-fault devices."
  return .failed "Ground-fault protection is present on the drive output run."

private def poolOutlet (r : Record) : Option Finding := do
  if ← r.outletProtected then return .met "The outlet protection review confirms §680.5(B) or (C)."
  if ← r.exceptionClaimed then
    return .review "Check the claimed low-voltage exception before accepting the unprotected outlet."
  return .failed "The outlet lacks the required protection and no exception is claimed."

def eligible (r : Record) : Option Bool := do
  let low ← r.lowVoltageMotor
  let listed ← r.motorListed
  let ground ← r.groundingRequired
  let within ← r.withinContactLimit
  let supplyListed ← r.supplyListed
  let compliant ← r.supplyCompliant
  return low && listed && !ground && within && supplyListed && compliant

private def lowVoltage (r : Record) (supply : String) : Option Finding := do
  if !(← r.exceptionClaimed) then return .outside "No low-voltage exception is claimed."
  if supply != "transformer" then
    return .review "Review the claimed exception separately for a supply other than a transformer."
  if ← eligible r then return .met "The motor and transformer qualify for the claimed exception."
  return .failed "A motor or transformer condition for the claimed exception is unmet."

def evaluate (k : Check) (r : Record) : Option Finding := do
  let (supply, devices) ← path r
  if k == .converter then return converter supply devices
  if !(← r.poolMotor) then
    if r.exceptionClaimed == some true then
      return .review "Reconcile the pool exception claim with the non-pool motor classification."
    return .outside "This motor does not serve a pool."
  if r.adjustableSpeedDrive == some true && (supply != "converter" || r.variableSpeed == some false) then
    return .review "Reconcile the drive role with the supply type and motor speed classification."
  if k == .poolDrive then return ← poolDrive r devices
  if r.outletConfirmed != some true then
    return .review "Identify and confirm the outlet serving this pool motor."
  if k == .poolOutlet then poolOutlet r else lowVoltage r supply

def metrics (k : Check) (r : Record) : Json := Id.run do
  let some (supply, devices) := path r | return Json.mkObj []
  if k != .converter && r.poolMotor != some true then return Json.mkObj []
  let fields := match k with
    | .converter => [("converterOutput", toJson (supply == "converter")),
        ("gfciCount", toJson (devices.count "GFCI")), ("spgfciCount", toJson (devices.count "SPGFCI"))]
    | .poolDrive => [("converterOutput", toJson (supply == "converter")),
        ("driveRoleConfirmed", toJson r.driveRoleConfirmed), ("variableSpeed", toJson r.variableSpeed),
        ("adjustableSpeedDrive", toJson r.adjustableSpeedDrive), ("groundFaultCount", toJson devices.length)]
    | .poolOutlet => [("outletConfirmed", toJson r.outletConfirmed), ("outletProtected", toJson r.outletProtected),
        ("exceptionClaimed", toJson r.exceptionClaimed)]
    | .lowVoltage => [("outletConfirmed", toJson r.outletConfirmed), ("exceptionClaimed", toJson r.exceptionClaimed),
        ("transformerSupply", toJson (supply == "transformer")), ("lowVoltageMotor", toJson r.lowVoltageMotor),
        ("motorListed", toJson r.motorListed), ("groundingRequired", toJson r.groundingRequired),
        ("withinContactLimit", toJson r.withinContactLimit), ("supplyListed", toJson r.supplyListed),
        ("supplyCompliant", toJson r.supplyCompliant)]
  return Json.mkObj fields

theorem unconfirmed (k : Check) (r : Record)
    (h : r.recordConfirmed ≠ some true ∨ r.inventoryConfirmed ≠ some true ∨ r.devices = none) :
    evaluate k r = none := by
  have invalid : path r = none := by
    rcases h with h|h|h <;> simp [path, guard, h]
  simp [evaluate, invalid]

theorem converter_independent (r : Record) (pool : Option Bool) :
    evaluate .converter { r with poolMotor := pool } = evaluate .converter r := by
  simp [evaluate, path]

theorem converter_exact (r : Record) (ds : List String) (hp : path r = some ("converter", ds)) :
    ((evaluate .converter r).bind Finding.value = some 1 ↔ "GFCI" ∉ ds ∧ "SPGFCI" ∉ ds) ∧
    ((evaluate .converter r).bind Finding.value = some 0 ↔ "GFCI" ∈ ds ∨ "SPGFCI" ∈ ds) := by
  simp [evaluate, hp, converter]
  split <;> simp_all [Finding.value] <;> grind

theorem drive_exact (r : Record) (ds : List String) (hp : path r = some ("converter", ds))
    (pool : r.poolMotor = some true) (speed : r.variableSpeed = some true)
    (drive : r.adjustableSpeedDrive = some true) (verified : r.driveRoleConfirmed = some true) :
    ((evaluate .poolDrive r).bind Finding.value = some 1 ↔ ds = []) ∧
    ((evaluate .poolDrive r).bind Finding.value = some 0 ↔ ds ≠ []) := by
  cases ds <;> simp [evaluate, hp, pool, speed, drive, verified, poolDrive, Finding.value]

theorem outlet_exact (r : Record) :
    ((poolOutlet r).bind Finding.value = some 1 ↔ r.outletProtected = some true) ∧
    ((poolOutlet r).bind Finding.value = some 0 ↔
      r.outletProtected = some false ∧ r.exceptionClaimed = some false) := by
  rcases hp : r.outletProtected with _ | ⟨_ | _⟩ <;>
    rcases hc : r.exceptionClaimed with _ | ⟨_ | _⟩ <;>
    simp [poolOutlet, hp, hc, Finding.value]

theorem eligible_exact (r : Record) :
    eligible r = some true ↔ r.lowVoltageMotor = some true ∧ r.motorListed = some true ∧
      r.groundingRequired = some false ∧ r.withinContactLimit = some true ∧
      r.supplyListed = some true ∧ r.supplyCompliant = some true := by
  simp [eligible, Option.bind_eq_some_iff, and_assoc]

theorem claim_exact (r : Record) (supply : String) :
    (lowVoltage r supply).bind Finding.value = some 1 ↔
      r.exceptionClaimed = some true ∧ supply = "transformer" ∧ eligible r = some true := by
  rcases hc : r.exceptionClaimed with _ | ⟨_ | _⟩ <;> simp [lowVoltage, hc, Finding.value]
  by_cases hs : supply = "transformer"
  · rcases eligible r with _ | ⟨_ | _⟩ <;> simp [hs, Finding.value]
  · simp [hs, Finding.value]

theorem unverified_outlet (k : Check) (r : Record)
    (kind : k = .poolOutlet ∨ k = .lowVoltage) (h : r.outletConfirmed ≠ some true) :
    (evaluate k r).bind Finding.value = none := by
  rcases hp : path r with _ | ⟨supply, ds⟩
  · simp [evaluate, hp]
  rcases kind with rfl|rfl <;> rcases hm : r.poolMotor with _ | ⟨_ | _⟩ <;>
    simp [evaluate, hp, hm, h] <;> split <;> simp [Finding.value]

private def tag (k : Check) (r : Record) : String :=
  match evaluate k r with
  | none => "missing"
  | some (.met _) => "met"
  | some (.failed _) => "failed"
  | some (.review _) => "review"
  | some (.outside _) => "outside"

private def sample : Record :=
  { recordRef := some "private", recordConfirmed := some true, inventoryConfirmed := some true,
    supplyKind := some "converter", devices := some [], poolMotor := some true,
    variableSpeed := some true, adjustableSpeedDrive := some true, driveRoleConfirmed := some true,
    outletConfirmed := some true, outletProtected := some true, exceptionClaimed := some false }

private def claim : Record :=
  { sample with
    supplyKind := some "transformer", variableSpeed := some false,
    adjustableSpeedDrive := some false, outletProtected := some false, exceptionClaimed := some true,
    lowVoltageMotor := some true, motorListed := some true, groundingRequired := some false,
    withinContactLimit := some true, supplyListed := some true, supplyCompliant := some true }

#guard [Check.converter, .poolDrive, .poolOutlet, .lowVoltage].all fun k =>
  tag k { claim with recordRef := some "  " } == "missing" &&
  tag k { claim with inventoryConfirmed := some false } == "missing" &&
  tag k { claim with recordConfirmed := none } == "missing" &&
  tag k { claim with supplyKind := some "unknown" } == "missing" &&
  tag k { claim with devices := none } == "missing" &&
  tag k { claim with devices := some ["GFCI", "unknown"] } == "missing" &&
  (metrics k { claim with inventoryConfirmed := none }).compress == "{}" &&
  !(metrics k claim).compress.contains "private"

#guard tag .converter { sample with poolMotor := none } == "met"
#guard tag .converter { sample with poolMotor := some false, devices := some ["GFCI"] } == "failed"
#guard tag .converter { sample with devices := some ["otherGroundFault", "SPGFCI"] } == "failed"
#guard tag .converter { sample with devices := some ["otherGroundFault"] } == "met"
#guard tag .converter claim == "outside"
#guard tag .converter { sample with supplyKind := some "board" } == "outside"

#guard tag .poolDrive sample == "met"
#guard ["GFCI", "SPGFCI", "otherGroundFault"].all fun d =>
  tag .poolDrive { sample with devices := some [d] } == "failed"
#guard tag .poolDrive { sample with poolMotor := some false } == "outside"
#guard tag .poolDrive { sample with poolMotor := none } == "missing"
#guard tag .poolDrive { sample with driveRoleConfirmed := none } == "review"
#guard tag .poolDrive { sample with driveRoleConfirmed := some false } == "review"
#guard tag .poolDrive { sample with adjustableSpeedDrive := none } == "missing"
#guard tag .poolDrive { sample with variableSpeed := some false } == "review"
#guard tag .poolDrive { sample with supplyKind := some "board" } == "review"
#guard tag .poolDrive claim == "outside"

#guard tag .poolOutlet sample == "met"
#guard tag .poolOutlet { sample with outletProtected := none, devices := some ["GFCI"] } == "missing"
#guard tag .poolOutlet { sample with outletProtected := some false, devices := some ["GFCI"] } == "failed"
#guard tag .poolOutlet { sample with outletConfirmed := some false } == "review"
#guard tag .poolOutlet { claim with exceptionClaimed := none } == "missing"
#guard tag .poolOutlet claim == "review"
#guard tag .lowVoltage sample == "outside"
#guard tag .lowVoltage claim == "met"
#guard tag .lowVoltage { claim with outletConfirmed := none } == "review"
#guard tag .lowVoltage { claim with exceptionClaimed := none } == "missing"
#guard tag .lowVoltage { claim with poolMotor := some false } == "review"
#guard tag .lowVoltage { claim with adjustableSpeedDrive := some true } == "review"
#guard tag .lowVoltage { claim with supplyKind := some "board" } == "review"
#guard tag .lowVoltage { claim with supplyKind := some "converter" } == "review"
#guard tag .lowVoltage { claim with lowVoltageMotor := some false } == "failed"
#guard tag .lowVoltage { claim with motorListed := some false } == "failed"
#guard tag .lowVoltage { claim with groundingRequired := some true } == "failed"
#guard tag .lowVoltage { claim with withinContactLimit := some false } == "failed"
#guard tag .lowVoltage { claim with supplyListed := some false } == "failed"
#guard tag .lowVoltage { claim with supplyCompliant := some false } == "failed"
#guard tag .lowVoltage { claim with supplyCompliant := none } == "missing"

end Oregon.Building.MotorProtection
