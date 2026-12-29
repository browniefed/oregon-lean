import Oregon.Building.ChimneyArea

/-! 2023 ORSC M1804.3.2.1. Survey the existing masonry chimney as it stands.
    CommonVent covers the repeated fuel connection provisions. -/
namespace Oregon.Building.Chimney
open Lean Equipment
open Garage (Reading)

inductive Check where
  | safety | exposure | condensate | upper | lower | passage | cleanout
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  otherException : Option Bool := none
  existingMasonry : Option Bool := none
  commonOilGas : Option Bool := none
  draftHoods : Option Bool := none
  safeForUse : Option Bool := none
  initiallyUnlined : Option Bool := none
  multipleExposedSides : Option Bool := none
  alternateLiningApproved : Option Bool := none
  linerRequiredByOfficial : Option Bool := none
  approvedLinerInstalled : Option Bool := none
  passageMm2 : Option Reading := none
  connectorsMm2 : Option (List Reading) := none
  passageReviewedConforming : Option Bool := none
  basis : Option String := none
  entryHeightUm : Option Reading := none
  normalHeightAvailable : Option Bool := none
  chimneyCleanout : Option Bool := none
  cappedTeeAdjacent : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def threshold : Option String → Option Nat
  | some "US" => some 152400
  | some "SI" => some 153000
  | _ => none

/-- The minimum entry height and the physical availability of that height
    are independent. A short installation alone cannot invoke the tee route. -/
def cleanout (r : Record) : Option Finding := do
  let n ← threshold r.basis
  let h ← r.entryHeightUm
  if h.low ≥ n then
    if r.normalHeightAvailable == some false then
      return .review "Reconcile the recorded height with the claimed lack of clearance."
    return ← assess "The entry height and chimney cleanout are verified."
      [(r.chimneyCleanout, "chimney cleanout")]
  if h.high ≥ n then return .review "Resolve uncertainty in entry height above the chimney bottom."
  if ← r.normalHeightAvailable then
    return .failed "An entry is too low despite available clearance."
  assess "The survey confirms the adjacent capped tee cleanout for the constrained entry."
    [(r.cappedTeeAdjacent, "capped tee cleanout next to the chimney")]

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.existingMasonry) then return .outside "The survey concerns a different chimney type."
  if ← r.otherException then return .review "Resolve the alternative installation."
  if k == .safety then
    return ← assess "The inspection confirms suitability for the intended use."
      [(r.safeForUse, "inspection of the existing chimney for the intended service")]
  if k == .exposure || k == .condensate then
    if !(← r.initiallyUnlined) then return .outside "The surveyed chimney was already lined."
    if k == .exposure then
      if !(← r.multipleExposedSides) then return .outside "At most one side is exposed outdoors."
      if r.approvedLinerInstalled == some true then return .met "An approved liner is installed."
      if ← r.alternateLiningApproved then return .review "Verify the scope of the official's alternate approval."
    else
      if !(← r.linerRequiredByOfficial) then return .outside "The official did not require a liner for condensate."
    return ← assess "The required approved liner is installed."
      [(r.approvedLinerInstalled, "approved chimney liner")]
  if !(← r.commonOilGas) then return .outside "This survey concerns a shared oil and gas installation."
  if !(← r.draftHoods) then return .review "Check the venting method for equipment without draft hoods."
  match k with
  | .upper | .lower => ChimneyArea.evaluate (k == .upper) (← r.passageMm2) (← r.connectorsMm2)
  | .passage =>
    assess "The recorded passageway review confirms conformity with M1801.3.2."
      [(r.passageReviewedConforming, "M1801.3.2 passageway review")]
  | .cleanout => cleanout r
  | _ => none

def metrics (k : Check) (r : Record) : Json := Id.run do
  if k == .upper || k == .lower then
    let some p := r.passageMm2 | return Json.mkObj []
    let some cs := r.connectorsMm2 | return Json.mkObj []
    return ChimneyArea.metrics (k == .upper) p cs
  if k == .cleanout then
    return Json.mkObj [("entryHeightUm",toJson r.entryHeightUm),("ordinaryMinimumUm",toJson (threshold r.basis))]
  return Json.mkObj []

theorem incomplete (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

#guard (cleanout {
  basis := some "US", entryHeightUm := some ⟨152400,0⟩,
  chimneyCleanout := some true}).bind Finding.value == some 1
#guard (cleanout {
  basis := some "SI", entryHeightUm := some ⟨152400,0⟩,
  normalHeightAvailable := some true, cappedTeeAdjacent := some true}).bind Finding.value == some 0

end Oregon.Building.Chimney
