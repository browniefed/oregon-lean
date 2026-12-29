import Oregon.Building.Garage

/-! 2025 OFC §1003, ordinary flat circulation paths. Test the ceiling,
    projection allowance and low-clearance safeguard independently. -/
namespace Oregon.Building.EgressVolume
open Lean Equipment
open Garage (Reading)

inductive Check where
  | ceiling | headroom | reduced | barrier | barrierEdge | accessible
  | surface | attachment | uninterrupted | capacity | conveyance
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  authorityConfirmed : Option Bool := none
  newConstruction : Option Bool := none
  residentialException : Option Bool := none
  ordinaryFlatPath : Option Bool := none
  alternateOrException : Option Bool := none
  ceilingUm : Option Reading := none
  ceilingMm2 : Option Reading := none
  hasProjections : Option Bool := none
  headroomUm : Option Reading := none
  reducedMm2 : Option Reading := none
  barriersConfirmed : Option Bool := none
  barrierProvided : Option Bool := none
  barrierEdgeUm : Option Reading := none
  basis : Option String := none
  basisConfirmed : Option Bool := none
  accessibleRoute : Option Bool := none
  accessibleWidthPreserved : Option Bool := none
  slipResistant : Option Bool := none
  securelyAttached : Option Bool := none
  uninterrupted : Option Bool := none
  capacityPreserved : Option Bool := none
  independentOfConveyance : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def minimum (x : Reading) (n : Nat) : Finding :=
  if x.low ≥ n then .met "The measured vertical interval clears the minimum."
  else if x.high < n then .failed "Even the upper clearance estimate falls short."
  else .review "Resolve the vertical measurement uncertainty."

def area (reduced total : Reading) : Finding :=
  if total.low == 0 || reduced.low > total.high then .review "Check the surveyed areas."
  else if 2 * reduced.high ≤ total.low then .met "The projected union fits the ceiling allowance."
  else if 2 * reduced.low > total.high then .failed "The projected union exceeds the ceiling allowance."
  else .review "Resolve the projected area uncertainty."

theorem area_sound (p c : Reading) (a b : Nat)
    (hp : p.low ≤ a ∧ a ≤ p.high) (hc : c.low ≤ b ∧ b ≤ c.high) :
    ((area p c).value = some 1 → 2*a ≤ b) ∧
    ((area p c).value = some 0 → 2*a > b) := by
  unfold area
  repeat' split
  all_goals simp_all [Finding.value] <;> omega

theorem minimum_sound (x : Reading) (n d : Nat) (h : x.low ≤ d ∧ d ≤ x.high) :
    ((minimum x n).value = some 1 → n ≤ d) ∧
    ((minimum x n).value = some 0 → d < n) := by
  unfold minimum
  repeat' split
  all_goals simp_all [Finding.value] <;> omega

def verify (flag : Option Bool) (issue : String) : Option Finding := do
  if ← flag then return .met "The reviewer confirmed this path condition."
  return .failed issue

def edgeLimit : Option String → Option Nat
  | some "SI" => some 686000
  | some "US" => some 685800
  | _ => none

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.authorityConfirmed == some true && r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.newConstruction) then return .review "Check existing egress and alteration requirements."
  if ← r.residentialException then return .outside "Use the residential egress provisions."
  if !(← r.ordinaryFlatPath) then return .review "Review the special location or geometry."
  if ← r.alternateOrException then return .review "Resolve exceptions and alternate methods."
  match k with
  | .surface => verify r.slipResistant "The path surface lacks slip resistance."
  | .attachment => verify r.securelyAttached "The surface is insecure."
  | .uninterrupted => verify r.uninterrupted "A building element interrupts travel."
  | .capacity => verify r.capacityPreserved "The route loses required width or capacity."
  | .conveyance => verify r.independentOfConveyance "Required travel relies on a mechanical conveyance."
  | .ceiling =>
    let x ← r.ceilingUm
    guard (x.low > 0)
    return minimum x 2286000
  | .accessible =>
    if !(← r.accessibleRoute) then return .outside "No accessible route here."
    verify r.accessibleWidthPreserved "A projection reduces required accessible width."
  | _ =>
    if !(← r.hasProjections) then
      if r.headroomUm.isSome || r.reducedMm2.any (·.value > 0) then
        return .review "Reconcile the projection inventory."
      return .outside "No surveyed projections."
    if k == .reduced then
      let p ← r.reducedMm2
      guard (p.value > 0)
      return area p (← r.ceilingMm2)
    else
      let h ← r.headroomUm
      let c ← r.ceilingUm
      if h.low == 0 || h.low ≥ c.high then return .review "Reconcile the underside and ceiling."
      if k == .headroom then return minimum h 2032000
      if h.low ≥ 2032000 then return .outside "No low projection triggers a barrier."
      if h.high ≥ 2032000 then return .review "Resolve whether a barrier is needed."
      let provided ← r.barrierProvided
      if provided then guard (r.barriersConfirmed == some true)
      if k == .barrier then return ← verify (some provided) "A low projection lacks a barrier."
      if !provided then return .outside "No barrier edge to measure."
      guard (r.basisConfirmed == some true)
      let n ← edgeLimit r.basis
      let x ← r.barrierEdgeUm
      if x.low == 0 then return .review "Verify the leading edge survey."
      if x.high ≤ n then return .met "The barrier edge is within the height limit."
      if x.low > n then return .failed "The barrier edge is too high."
      return .review "Resolve the barrier edge measurement."

theorem incomplete (k : Check) (r : Record) (h : r.authorityConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

def metrics (k : Check) (r : Record) : Json :=
  match k with
  | .ceiling => Json.mkObj [("ceilingUm",toJson r.ceilingUm), ("minimumUm",toJson 2286000)]
  | .reduced => Json.mkObj [("reducedMm2",toJson r.reducedMm2), ("ceilingMm2",toJson r.ceilingMm2)]
  | .headroom | .barrier => Json.mkObj [("headroomUm",toJson r.headroomUm), ("thresholdUm",toJson 2032000)]
  | .barrierEdge => Json.mkObj [("barrierEdgeUm",toJson r.barrierEdgeUm), ("maximumUm",toJson (edgeLimit r.basis))]
  | _ => Json.mkObj []

end Oregon.Building.EgressVolume
