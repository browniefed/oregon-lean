import Oregon.Building.Garage

/-! Selected Oregon amendments E301.3(b)–(e). Each decision is limited to
    the named condition and the reviewed occurrence or operating point. -/
namespace Oregon.Building.EnergyHVAC
open Lean Equipment
open Garage (Reading)

inductive Check where
  | supplemental | firstStage | selection | shutoff
  | recovery | shared | spotArea | spotControl
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  newBuilding : Option Bool := none
  coolingBtuH : Option Reading := none
  heatBasis : Option String := none
  basisConfirmed : Option Bool := none
  supplemental : Option Reading := none
  resistance : Option Reading := none
  selectionTable : Option String := none
  pumpFirst : Option Bool := none
  uses621 : Option Bool := none
  heatingMK : Option Reading := none
  coolingMK : Option Reading := none
  spaceMK : Option Reading := none
  supplyMlps : Option (List Reading) := none
  nontransient : Option Bool := none
  dwellings : Option Nat := none
  requiredMilliCfm : Option Reading := none
  recoveryUnits : Option Nat := none
  outdoorRecovery : Option Bool := none
  sharedVerified : Option Bool := none
  occupiedSpot : Option Bool := none
  floorUm2 : Option Reading := none
  heatedUm2 : Option Reading := none
  automatic : Option Bool := none
  controlPath : Option String := none
  controlVerified : Option Bool := none
  deriving FromJson, ToJson, Inhabited

/-- Independent published ratings. No implicit conversion between them. -/
def heatLimit : String → Option Nat
  | "Btu/h" => some 21500
  | "W" => some 6000
  | _ => none

def packaged (k : Check) (r : Record) : Option Finding := do
  if !(← r.newBuilding) then
    return .review "Confirm the applicable requirements for existing buildings."
  let c ← r.coolingBtuH
  if c.low == 0 then return .review "Establish positive rated cooling capacity."
  if c.low ≥ 241000 then return .outside "The cooling rating is outside this size band."
  if c.high ≥ 241000 then return .review "Resolve the cooling capacity boundary."
  guard (r.basisConfirmed == some true)
  let basis ← r.heatBasis
  let some limit := heatLimit basis | return .review "Resolve the heating rating basis."
  if k == .supplemental then
    let t ← r.selectionTable
    if t == "6.8.1-2" then return .outside "This equipment uses the other selection table."
    if t != "6.8.1-1" then return .review "Verify equipment classification."
    let x ← r.supplemental
    if x.high ≤ limit then return .met "Supplemental heating capacity is within the reviewed limit."
    if x.low > limit then return .failed "Supplemental electric heat exceeds the reviewed rating."
    return .review "Resolve uncertainty in the supplemental heat rating."
  let x ← r.resistance
  if x.high ≤ limit then return .outside "The resistance rating does not trigger this condition."
  if x.low ≤ limit then return .review "Resolve the electric resistance trigger."
  if k == .firstStage then
    if ← r.pumpFirst then return .met "The first heating stage uses a heat pump."
    return .failed "The first heating stage lacks heat pump operation."
  match ← r.selectionTable with
  | "6.8.1-2" => return .met "The equipment selection uses the required table."
  | "6.8.1-1" => return .failed "The selection uses an incompatible equipment table."
  | _ => return .review "Verify the equipment table against the applicable edition."

def shutoff (r : Record) : Option Finding := do
  if !(← r.uses621) then return .outside "The ventilation design uses another basis."
  let h ← r.heatingMK
  let c ← r.coolingMK
  let t ← r.spaceMK
  if h.low == 0 || t.low == 0 || h.high ≥ c.low then
    return .review "Verify the active set points and space temperature."
  if t.high < h.low || t.low > c.high then return .outside "The sample is outside the temperature band."
  if t.low ≤ h.high || t.high ≥ c.low then return .review "Resolve the set point boundary."
  let flows ← r.supplyMlps
  guard (!flows.isEmpty)
  if flows.any (·.low > 0) then return .failed "A supply outlet still delivers air at the tested point."
  if flows.all (·.high == 0) then return .met "All reviewed outlets are off at the sampled point."
  return .review "Verify zero flow at each supply outlet."

def dwelling (k : Check) (r : Record) : Option Finding := do
  if !(← r.nontransient) then return .outside "Verify the applicable occupancy provisions."
  let count ← r.dwellings
  guard (count > 0)
  if k == .shared then
    if count == 1 then return .outside "This system serves an individual unit."
    if ← r.sharedVerified then return .met "The shared system has an affirmative separate review."
    return .failed "The shared system failed the separate ventilation review."
  if count > 1 then return .outside "Apply the separate shared system requirements."
  let rate ← r.requiredMilliCfm
  if rate.high ≤ 60000 then return .outside "The required continuous rate does not trigger this check."
  if rate.low ≤ 60000 then return .review "Resolve the required continuous ventilation rate."
  let n ← r.recoveryUnits
  if n == 0 then
    if r.outdoorRecovery == some true then return .review "Reconcile the recovery schedule with the inventory."
    return .failed "No recovery unit was identified in the confirmed ventilation system."
  if ← r.outdoorRecovery then return .met "Outdoor air energy recovery is verified for this unit."
  return .failed "The reviewed system lacks qualifying outdoor air energy recovery."

def spotLimit (floor : Nat) := max (500 * 304800 ^ 2) (floor / 10)

theorem spotLimit_mono (a b : Nat) (h : a ≤ b) : spotLimit a ≤ spotLimit b := by
  unfold spotLimit
  omega

theorem spotLimit_exact (area floor : Nat) :
    area ≤ spotLimit floor ↔ area ≤ 500 * 304800 ^ 2 ∨ 10 * area ≤ floor := by
  unfold spotLimit
  omega

def spot (k : Check) (r : Record) : Option Finding := do
  if !(← r.occupiedSpot) then return .review "Check the heating method outside the occupied spot heating provision."
  if k == .spotControl then
    if !(← r.automatic) then return .failed "Automatic control is absent."
    let path ← r.controlPath
    if path != "6.4.3.3.1(b)" && path != "6.4.3.3.1(c)" then
      return .review "Identify the applicable control path."
    if ← r.controlVerified then return .met "The automatic control path has an affirmative review."
    return .failed "The selected control path failed review."
  let a ← r.heatedUm2
  let f ← r.floorUm2
  if f.low == 0 || a.low == 0 || a.low > f.high then return .review "Reconcile the heated footprint and floor."
  if a.high ≤ spotLimit f.low then return .met "The heated footprint is within the reviewed allowance."
  if a.low > spotLimit f.high then return .failed "The heated footprint exceeds the allowance."
  return .review "Resolve the uncertainty in heated and floor areas."

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  match k with
  | .supplemental | .firstStage | .selection => packaged k r
  | .shutoff => shutoff r
  | .recovery | .shared => dwelling k r
  | .spotArea | .spotControl => spot k r

theorem missing_inventory (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, h, guard]

theorem no_recovery_trigger_at_limit (r : Record) (a : Reading)
    (hn : r.nontransient = some true) (hc : r.dwellings = some 1)
    (hr : r.requiredMilliCfm = some a) (h : a.high ≤ 60000) :
    dwelling .recovery r = some (.outside "The required continuous rate does not trigger this check.") := by
  simp [dwelling, hn, hc, hr, h, guard]

end Oregon.Building.EnergyHVAC
