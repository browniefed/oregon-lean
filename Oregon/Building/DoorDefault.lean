import Oregon.Building.ThermalProduct

/-! 2026 ORSC Chapter 11 pp. 24–25 and 28. Check the selection and
    adjustments of a privately verified default for a low-volume glazed door.
    The base table and product records stay outside the public findings. -/
namespace Oregon.Building.DoorDefault
open Lean Equipment
open Garage (Reading)

inductive Check where
  | lite | gap | coating | breakMaterial | rating
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  defaultSelected : Option Bool := none
  productionBasisConfirmed : Option Bool := none
  installedCount : Option Reading := none
  alternateOrException : Option Bool := none
  fractionBasisConfirmed : Option Bool := none
  glazingPpm : Option Reading := none
  selectedLite : Option String := none
  /-- Minimum clear distance between panes, in micrometres. -/
  gapUm : Option Reading := none
  gas : Option String := none
  selectedGas : Option String := none
  selectedGapUm : Option Reading := none
  coating : Option String := none
  emissivityPpm : Option Reading := none
  material : Option String := none
  thermalBreak : Option Bool := none
  conductivityMilli : Option Reading := none
  thicknessUm : Option Reading := none
  noBreakRouteConfirmed : Option Bool := none
  insulatedSpacer : Option Bool := none
  divider : Option String := none
  dividerClearanceUm : Option Reading := none
  rowVerified : Option Bool := none
  baseMilliU : Option Reading := none
  assignedMilliU : Option Reading := none
  deriving FromJson, ToJson, Inhabited

def lite (x : Reading) : Option String :=
  if x.low == 0 || x.high > 1000000 then none
  else if x.low > 350000 then some "full"
  else if x.high ≤ 350000 then some "half"
  else none

theorem lite_sound (x : Reading) (v : Nat) (lo : x.low ≤ v) (hi : v ≤ x.high) :
    (lite x = some "full" → 350000 < v) ∧ (lite x = some "half" → v ≤ 350000) := by
  unfold lite
  repeat' split
  all_goals simp_all <;> omega

def liteCheck (r : Record) : Option Finding := do
  guard (r.fractionBasisConfirmed == some true)
  let x ← r.glazingPpm
  let selected ← r.selectedLite
  let some kind := lite x | return .review "Resolve the glazed fraction interval."
  if !["full","half"].contains selected then return .review "Identify the selected door column."
  if selected != kind then return .failed "The selected door column conflicts with the glazed fraction."
  return .met "The selected door column agrees with the glazed fraction."

def band (gap : Nat) :=
  if gap ≥ 12700 then 12700 else if gap ≥ 9525 then 9525 else if gap ≥ 6350 then 6350 else 0

theorem band_sound (gap : Nat) : band gap ≤ gap := by
  unfold band
  repeat' split
  all_goals omega

def gapCheck (r : Record) : Option Finding := do
  let gap ← r.gapUm
  let gas ← r.gas
  let chosen ← r.selectedGapUm
  let fill ← r.selectedGas
  if !["air","argon","co2","sf6","argonSf6","krypton"].contains gas ||
      !["air","argon"].contains fill then return .review "Verify the gas classification."
  if gap.low < 6350 || chosen.error != 0 then return .review "Verify the gap and selected row."
  let krypton := gas == "krypton"
  if !krypton && band gap.low != band gap.high then
    return .review "The pane spacing spans multiple rows."
  let expected := if krypton then 12700 else band gap.low
  let category := if gas == "air" then "air" else "argon"
  if chosen.value != expected || fill != category then
    return .failed "The row does not match the spacing and fill."
  return .met "The selected row uses the reviewed spacing and gas classification."

def coatingCheck (r : Record) : Option Finding := do
  let category ← r.coating
  if category == "clear" then return .outside "No low-emissivity classification was selected."
  let some limit := (match category with
    | "lowE1" => some 100000 | "lowE2" => some 200000 | "lowE4" => some 400000
    | _ => none) | return .review "Verify the selected coating category."
  let x ← r.emissivityPpm
  if x.high > 1000000 then return .review "Reconcile the emissivity fraction."
  if x.high ≤ limit then return .met "The coating meets the selected category."
  if x.low > limit then return .failed "The emissivity exceeds the selected category."
  return .review "Resolve emissivity uncertainty."

def breakCheck (r : Record) : Option Finding := do
  let material ← r.material
  if material == "wood" then return .outside "The wood column does not use the insulated door break."
  if material != "foamCore" then return .review "Verify the door material."
  if !(← r.thermalBreak) then return .outside "A break was not claimed. Review the adjustment route."
  let k ← r.conductivityMilli
  let t ← r.thicknessUm
  if k.low == 0 || t.low == 0 then return .review "Verify the material measurements."
  if k.low > 3600 || t.high < 5334 then
    return .failed "The break material is too conductive or too thin."
  if k.high ≤ 3600 && t.low ≥ 5334 then return .met "The recorded break meets both limits."
  return .review "Resolve break measurement uncertainty."

def ratingCheck (r : Record) : Option Finding := do
  guard (r.rowVerified == some true)
  if (← liteCheck r).value != some 1 || (← gapCheck r).value != some 1 then
    return .review "Resolve the column and spacing before applying adjustments."
  if (← r.coating) != "clear" then
    if (← coatingCheck r).value != some 1 then return .review "Resolve the coating selection."
  let mut extra := 0
  match ← r.material with
  | "wood" => pure ()
  | "foamCore" =>
    if ← r.thermalBreak then
      if (← breakCheck r).value != some 1 then return .review "Verify the claimed thermal break."
    else
      if r.noBreakRouteConfirmed != some true then
        return .review "Confirm the unbroken foam-core adjustment with the authority."
      extra := if r.selectedLite == some "full" then 50 else 60
  | _ => return .review "Verify the door material."
  match ← r.divider with
  | "none" => pure ()
  | "trueDivided" => extra := extra + 30
  | "between" =>
    if (← r.dividerClearanceUm).low < 3175 then
      return .review "Verify divider clearance to both panes or obtain another rating."
  | _ => return .review "Verify the divider construction."
  let discount := if ← r.insulatedSpacer then 20 else 0
  let base ← r.baseMilliU
  let assigned ← r.assignedMilliU
  if base.error != 0 || assigned.error != 0 || base.value ≤ discount || assigned.value == 0 then
    return .review "Confirm exact positive ratings."
  if assigned.value + discount != base.value + extra then
    return .failed "The assigned rating disagrees with the reviewed adjustments."
  return .met "The assigned rating reconciles with the reviewed base and adjustments."

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun x => !x.trimAscii.isEmpty))
  if !(← r.defaultSelected) then return .outside "The low-volume door default was not selected."
  if ← r.alternateOrException then return .review "Review the alternate or exception."
  guard (r.productionBasisConfirmed == some true)
  let cap ← ThermalProduct.maximum "glazedDoor"
  let count ← r.installedCount
  if count.low == 0 || count.high > cap then return .review "Reconcile eligibility for the low-volume default."
  match k with
  | .lite => liteCheck r
  | .gap => gapCheck r
  | .coating => coatingCheck r
  | .breakMaterial => breakCheck r
  | .rating => ratingCheck r

theorem unverified_base (r : Record) (h : r.rowVerified ≠ some true) :
    ratingCheck r = none := by simp [ratingCheck, guard, h]

def metrics (_ : Check) (r : Record) : Json :=
  Json.mkObj [("glazingPpm", toJson r.glazingPpm), ("gapUm", toJson r.gapUm)]

end Oregon.Building.DoorDefault
