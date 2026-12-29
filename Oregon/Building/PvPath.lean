import Oregon.Building.PvShare
import Oregon.Building.PvLocation

/-! 2023 ORSC R324.6.8. One solar roof plane, one array and one reviewed
    common-attic roof. Survey distances separately from the plan projections. -/
namespace Oregon.Building.PvPath
open Lean Equipment
open Garage (Reading)

inductive Check where
  | sides | support | bottom | ridge | traverse
  | intermediate | spacing | blocks | cutouts | reach | valley
  | disconnect | junction | combiner | gutters | raceways
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  solarRoofPlane : Option Bool := none
  otherException : Option Bool := none
  townhouseGrouping : Option Bool := none
  nonhabitableAccessory : Option Bool := none
  twoHourSeparation : Option Bool := none
  separationUm : Option Reading := none
  basis : Option String := none
  dimensionsVerified : Option Bool := none
  arrayXUm : Option Reading := none
  arrayYUm : Option Reading := none
  roofXUm : Option Reading := none
  roofYUm : Option Reading := none
  commonAtticVerified : Option Bool := none
  arrayAreaMm2 : Option Reading := none
  longestUm : Option Reading := none
  steep : Option Bool := none
  intersectingClearPlane : Option Bool := none
  reducedClaimed : Option Bool := none
  thirdSideUm : Option Reading := none
  supported : Option Bool := none
  bottomUsed : Option Bool := none
  horizontalRidge : Option Bool := none
  ridgeMinimumUm : Option Reading := none
  traverseUm : Option Reading := none
  intermediateWidthUm : Option Reading := none
  longestBlockUm : Option Reading := none
  largestBlockMm2 : Option Reading := none
  cutoutsAdjacent : Option Bool := none
  farthestCutoutUm : Option Reading := none
  valleyPresent : Option Bool := none
  valleyDistanceUm : Option Reading := none
  disconnectClear : Option Bool := none
  junctionClear : Option Bool := none
  combinerClear : Option Bool := none
  guttersClear : Option Bool := none
  racewayCrossing : Option Bool := none
  flatRoof : Option Bool := none
  bridged : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def maximum (x : Reading) (n : Nat) : Finding :=
  if x.high ≤ n then .met "The recorded maximum stays within the limit."
  else if x.low > n then .failed "The recorded maximum exceeds the limit even allowing for uncertainty."
  else .review "Resolve uncertainty around the maximum."

def wide (us : Bool) : Nat := if us then 914400 else 914000
def narrow (us : Bool) : Nat := if us then 304800 else 305000
def small (us : Bool) : Nat := if us then 92903040 else 92900000
def large (us : Bool) : Nat := if us then 2090318400 else 2092000000
def span : Nat := 45720000

/-- A reduced route is assessed only if selected and supported by the
    reviewed roof and array survey. An unresolved claim never grants relief. -/
def perimeter (k : Check) (r : Record) (us : Bool) : Option Finding := do
  if !(← r.reducedClaimed) then
    if k != .sides then return .outside "This survey uses the ordinary perimeter route."
    let w ← r.thirdSideUm
    if ← r.steep then
      if ← r.bottomUsed then return .review "Recompute usable sides without the lower roof edge."
    return PvLocation.minimum w (wide us)
  if !(← r.steep) then return .review "The reduced route needs a steeper roof."
  if !(← r.intersectingClearPlane) then
    return .review "Verify an intersecting adjacent roof plane free of photovoltaic panels."
  let a ← r.arrayAreaMm2
  let d ← r.longestUm
  guard (a.low > 0 && d.low > 0)
  if a.high > small us || d.high > span then
    return .review "The size evidence does not establish eligibility for reduced pathways."
  let x ← r.arrayXUm
  let y ← r.arrayYUm
  guard (x.low > 0 && y.low > 0)
  if x.low * y.low > a.high * 1000000 then
    return .review "The verified array area conflicts with the plan projection."
  if k == .sides then return .outside "Evaluate the selected ridge route separately."
  if !(← r.horizontalRidge) then return .review "Resolve the reduced route for a roof without a horizontal ridge."
  if k == .ridge then return PvLocation.minimum (← r.ridgeMinimumUm) (narrow us)
  guard (r.commonAtticVerified == some true)
  let w ← r.roofXUm
  let h ← r.roofYUm
  match PvShare.quarter x y w h with
  | some true => return .outside "The array occupies at most a quarter of the verified roof projection."
  | some false => return PvLocation.minimum (← r.traverseUm) (wide us)
  | none => return .review "Verify the plan dimensions and resolve uncertainty at one quarter coverage."

def interior (k : Check) (r : Record) (us : Bool) : Option Finding := do
  let d ← r.longestUm
  let a ← r.arrayAreaMm2
  guard (d.low > 0 && a.low > 0)
  if d.high ≤ span && a.high ≤ large us then
    return .outside "The array stays within both intermediate pathway triggers."
  if d.low ≤ span && a.low ≤ large us then
    return .review "Resolve the array size uncertainty before applying the intermediate route."
  match k with
  | .intermediate => return PvLocation.minimum (← r.intermediateWidthUm) (wide us)
  | .spacing =>
    let x ← r.longestBlockUm
    guard (x.low > 0 && x.value ≤ d.value)
    return maximum x span
  | .blocks =>
    let x ← r.largestBlockMm2
    guard (x.low > 0 && x.value ≤ a.value)
    return maximum x (large us)
  | .cutouts =>
    assess "Every intermediate pathway has an adjacent cutout."
      [(r.cutoutsAdjacent,"cutouts next to intermediate pathways")]
  | .reach =>
    guard (r.cutoutsAdjacent == some true)
    return maximum (← r.farthestCutoutUm) 7620000
  | _ => none

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.solarRoofPlane) then return .outside "No qualifying solar roof plane was identified."
  if ← r.otherException then return .review "Verify the approved alternative or waiver separately."
  if ← r.townhouseGrouping then return .review "Resolve townhouse separation and the grouped roof treatment."
  if ← r.nonhabitableAccessory then
    if r.twoHourSeparation == some true then return .outside "The reviewed accessory has the required fire separation."
    let s ← r.separationUm
    if s.low ≥ 1524000 then return .outside "The accessory meets the separation distance."
    if s.high ≥ 1524000 then return .review "Resolve the accessory separation distance."
    guard (r.twoHourSeparation == some false)
  let basis ← r.basis
  guard (basis == "US" || basis == "SI")
  let us := basis == "US"
  guard (r.dimensionsVerified == some true)
  match k with
  | .sides | .ridge | .traverse => perimeter k r us
  | .support =>
    assess "The surveyed pathways have structural support."
      [(r.supported,"structural support under the required paths")]
  | .bottom =>
    if !(← r.steep) then return .outside "The bottom edge restriction applies to steeper roof planes."
    if ← r.bottomUsed then return .failed "A path runs along the lower edge on a steep plane."
    return .met "The surveyed paths avoid the lower edge of the steep plane."
  | .intermediate | .spacing | .blocks | .cutouts | .reach => interior k r us
  | .valley =>
    if !(← r.valleyPresent) then
      if r.valleyDistanceUm.isSome then return .review "Reconcile the valley survey."
      return .outside "This roof has no valley."
    return PvLocation.exclusion (← r.valleyDistanceUm) (narrow us)
  | .disconnect => assess "Disconnects clear all required routes." [(r.disconnectClear,"disconnect location")]
  | .junction => assess "Junction boxes clear all required routes." [(r.junctionClear,"junction box location")]
  | .combiner => assess "Combiner boxes clear all required routes." [(r.combinerClear,"combiner box location")]
  | .gutters => assess "Electrical gutters clear all required routes." [(r.guttersClear,"electrical gutter location")]
  | .raceways =>
    if !(← r.racewayCrossing) then return .met "No raceway occupies a required path."
    let steep ← r.steep
    let flat ← r.flatRoof
    if steep && flat then return .review "Resolve the conflicting roof classifications."
    if steep then return .failed "A raceway occupies a required path on a steep roof."
    if !flat then return .review "Confirm the treatment of this low-slope roof with the official."
    assess "Required paths cross the raceways on reviewed bridges." [(r.bridged,"raceway bridge protection")]

def metrics (k : Check) (r : Record) : Json := Id.run do
  let some b := r.basis | return Json.mkObj []
  if b != "US" && b != "SI" then return Json.mkObj []
  let us := b == "US"
  if k == .blocks then return Json.mkObj [("blockMm2",toJson r.largestBlockMm2), ("limitMm2",toJson (large us))]
  let (x,n) := match k with
    | .sides => (r.thirdSideUm,wide us)
    | .ridge => (r.ridgeMinimumUm,narrow us)
    | .traverse => (r.traverseUm,wide us)
    | .intermediate => (r.intermediateWidthUm,wide us)
    | .spacing => (r.longestBlockUm,span)
    | .reach => (r.farthestCutoutUm,7620000)
    | .valley => (r.valleyDistanceUm,narrow us)
    | _ => (none,0)
  if n == 0 then return Json.mkObj []
  return Json.mkObj [("distanceUm",toJson x), ("limitUm",toJson n)]

theorem incomplete (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

end Oregon.Building.PvPath
