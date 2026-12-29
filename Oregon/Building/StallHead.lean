import Oregon.Building.Garage

/-! Portland BOD 06-01. Six separate conditions for a reviewed intrusion
    into parking garage headroom. No inference of van access or safe routes. -/
namespace Oregon.Building.StallHead
open Lean Equipment
open Garage (Reading)

inductive Check where
  | projection | clearance | material | van | circulation | impact
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  portlandConfirmed : Option Bool := none
  determinationConfirmed : Option Bool := none
  garageStall : Option Bool := none
  atHead : Option Bool := none
  wallMounted : Option Bool := none
  appealOrAlternate : Option Bool := none
  obstructionKind : Option String := none
  projectionUm : Option Reading := none
  clearanceUm : Option Reading := none
  typeOneOrTwo : Option Bool := none
  noncombustible : Option Bool := none
  sprinklerProtectionConfirmed : Option Bool := none
  vanSpaceOrAisle : Option Bool := none
  pedestrianConflict : Option Bool := none
  driveLaneConflict : Option Bool := none
  maneuveringConflict : Option Bool := none
  impactProtectionApproved : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def projection (p : Reading) : Finding :=
  if p.high ≤ 609600 then .met "The intrusion stays within the allowed depth."
  else if p.low > 609600 then .failed "The obstruction projects too far into the stall."
  else .review "Resolve depth uncertainty at the projection limit."

def clearance (h : Reading) : Finding :=
  if h.low ≥ 1219200 then .met "The underside clears the minimum height."
  else if h.high < 1219200 then .failed "The lowest point is too close to the floor."
  else .review "Resolve height uncertainty at the minimum clearance."

theorem depth_sound (p : Reading) (d : Nat) (h : p.low ≤ d ∧ d ≤ p.high) :
    ((projection p).value = some 1 → d ≤ 24 * 25400) ∧
    ((projection p).value = some 0 → d > 24 * 25400) := by
  unfold projection
  repeat' split
  all_goals simp_all [Finding.value] <;> omega

theorem height_sound (p : Reading) (d : Nat) (h : p.low ≤ d ∧ d ≤ p.high) :
    ((clearance p).value = some 1 → d ≥ 48 * 25400) ∧
    ((clearance p).value = some 0 → d < 48 * 25400) := by
  unfold clearance
  repeat' split
  all_goals simp_all [Finding.value] <;> omega

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.portlandConfirmed) then return .outside "Outside Portland."
  if !(← r.garageStall) then return .outside "This is not a garage stall."
  if !(← r.determinationConfirmed) then return .review "Confirm applicability of the determination."
  if ← r.appealOrAlternate then return .review "Resolve alternate design or appeal separately."
  if !(← r.atHead) then return .review "Review obstructions away from the stall head separately."
  let kind ← r.obstructionKind
  let service := kind == "pipe" || kind == "duct"
  if !service then
    if !["shelf","storage","cabinet"].contains kind then return .review "Classify the obstruction."
    if !(← r.wallMounted) then return .review "Confirm wall-mounted storage."
  let p ← r.projectionUm
  let h ← r.clearanceUm
  guard (h.value ≥ h.error)
  if p.high == 0 then return .outside "No projection into the stall."
  if p.low == 0 then return .review "Resolve the stall boundary."
  if h.low ≥ 2133600 then return .outside "Outside the reduced headroom case."
  if h.high ≥ 2133600 then return .review "Resolve the underside relative to ordinary headroom."
  match k with
  | .projection => return projection p
  | .clearance => return clearance h
  | .material =>
    if !(← r.typeOneOrTwo) then return .outside "Other construction type."
    if r.noncombustible == some true || r.sprinklerProtectionConfirmed == some true then
      return .met "Material or sprinkler protection is documented."
    guard (r.noncombustible.isSome && r.sprinklerProtectionConfirmed.isSome)
    return .failed "Combustible obstruction without the required sprinkler protection."
  | .van =>
    if ← r.vanSpaceOrAisle then return .failed "The obstruction enters a designated van space or aisle."
    return .met "The intrusion avoids van parking and its aisles."
  | .circulation =>
    let conflicts := [r.pedestrianConflict,r.driveLaneConflict,r.maneuveringConflict]
    if conflicts.contains (some true) then return .failed "A circulation or maneuvering area is obstructed."
    guard (conflicts.all Option.isSome)
    return .met "All reviewed circulation areas remain clear."
  | .impact =>
    if !service then return .outside "Vehicle protection here addresses piping and ducts."
    if ← r.impactProtectionApproved then return .met "Approved vehicle protection is documented."
    return .failed "The service lacks approved protection against vehicle damage."

theorem missing_inventory (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

def metrics (_ : Check) (r : Record) : Json :=
  Json.mkObj [("projectionUm",toJson r.projectionUm), ("clearanceUm",toJson r.clearanceUm)]

end Oregon.Building.StallHead
