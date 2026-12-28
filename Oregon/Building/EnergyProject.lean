import Oregon.Building.EnergyHVAC

/-! Oregon energy project evidence. Area readings use square micrometres,
    electrical nameplates use mW and credit amounts use thousandths.
    Eligibility for a provision is distinct from credit allocation. -/
namespace Oregon.Building.EnergyProject
open Lean Equipment
open Garage (Reading)

inductive Check where
  | ventilation | electrical | designation | radiant | leakage | report
  | compressed | renewables | onSite | adjustment | minimum | formula | cap
  deriving DecidableEq

structure Floor where
  gross : Reading
  conditioned : Reading
  deriving FromJson, ToJson, Inhabited

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  ventilationBasis : Option String := none
  alternateApproved : Option Bool := none
  electricalBasis : Option String := none
  classification : Option String := none
  officialApproved : Option Bool := none
  limitedRadiant : Option Bool := none
  spot : Option EnergyHVAC.Record := none
  floors : Option (List Floor) := none
  leakageMicroCfmFt2 : Option Reading := none
  testBasisConfirmed : Option Bool := none
  testVerified : Option Bool := none
  reportRequired : Option Bool := none
  reportSubmitted : Option Bool := none
  reliesCompressed : Option Bool := none
  reliesRenewables : Option Bool := none
  reliesOnSite : Option Bool := none
  usesAdjustmentE : Option Bool := none
  creditSelected : Option Bool := none
  electricBasisConfirmed : Option Bool := none
  ratingsMilliW : Option (List Reading) := none
  creditBasisConfirmed : Option Bool := none
  baseMilliCredits : Option Nat := none
  claimedMilliCredits : Option Nat := none
  requiredMilliCredits : Option Nat := none
  capConfirmed : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def ft2 : Nat := 304800 ^ 2

def sum (rs : List Reading) : Reading :=
  ⟨(rs.map Reading.value).sum, (rs.map Reading.error).sum⟩

def floors (r : Record) : Option (List Floor) := do
  let fs ← r.floors
  guard (!fs.isEmpty && fs.all (fun f => f.gross.low > 0 && f.conditioned.value ≤ f.gross.value))
  return fs

/-- Rank the lower and upper endpoints independently. Which floors
    contribute to the sum can change within the error intervals. -/
def largest (fs : List Floor) (bound : Reading → Nat) : Nat :=
  (((fs.map fun f => bound f.conditioned).mergeSort (· ≥ ·)).take 3).sum

def designation (k : Check) (r : Record) : Option Finding := do
  let c ← r.classification
  guard (["conditioned", "semiheated", "unconditioned"].contains c)
  if k == .designation then
    if c == "conditioned" then return .outside "The approval check covers other classifications."
    if ← r.officialApproved then return .met "The designation has official approval."
    return .failed "The designation lacks official approval."
  if !(← r.limitedRadiant) then return .outside "The limited radiant heating provision is outside this survey."
  let s ← r.spot
  guard (s.recordRef == r.recordRef)
  let area ← EnergyHVAC.evaluate .spotArea s
  let control ← EnergyHVAC.evaluate .spotControl s
  if area.value != some 1 || control.value != some 1 then
    return .review "Resolve the radiant footprint and controls before classifying the space."
  if c == "unconditioned" then return .met "The classification reflects the qualifying spot heating."
  return .failed "The classification conflicts with the verified limited radiant heating provision."

def leakageLimit := 25000 * ft2

def leakage (r : Record) : Option Finding := do
  let area := sum ((← floors r).map Floor.conditioned)
  if area.low ≥ leakageLimit then return .failed "The conditioned floor area excludes the building from this exception."
  guard (area.low > 0 && r.testBasisConfirmed == some true)
  let rate ← r.leakageMicroCfmFt2
  let verified ← r.testVerified
  if !verified then return .failed "The leakage test failed the required procedure review."
  if rate.low > 300000 then return .failed "The measured leakage is too high for this exception."
  if area.high < leakageLimit && rate.high ≤ 300000 then
    return .met "The reviewed area, rate and test satisfy this exception."
  return .review "Resolve the floor area or test uncertainty."

theorem leakage_area_excluded (r : Record) (fs : List Floor) (hf : floors r = some fs)
    (h : leakageLimit ≤ (sum (fs.map Floor.conditioned)).low) :
    leakage r = some (.failed "The conditioned floor area excludes the building from this exception.") := by
  simp [leakage, hf, h]

def rating (r : Record) : Option Reading := do
  guard (r.electricBasisConfirmed == some true)
  let rs ← r.ratingsMilliW
  guard (rs.all (·.low > 0))
  return sum rs

/-- Cross multiplication keeps the exact credit comparison independent
    of the display precision. A negative residual supports no positive claim. -/
def supports (claim base power project top : Nat) : Prop :=
  claim * (100 * project) + base * (500 * top) ≤ base * (power * ft2)

instance (c b p a t : Nat) : Decidable (supports c b p a t) := by
  unfold supports
  infer_instance

theorem supports_sound {c b p a t p' a' t' : Nat}
    (h : supports c b p a t) (hp : p ≤ p') (ha : a' ≤ a) (ht : t' ≤ t) :
    supports c b p' a' t' := by
  exact Nat.le_trans (Nat.add_le_add
    (Nat.mul_le_mul_left c (Nat.mul_le_mul_left 100 ha))
    (Nat.mul_le_mul_left b (Nat.mul_le_mul_left 500 ht)))
    (Nat.le_trans h (Nat.mul_le_mul_left b (Nat.mul_le_mul_right ft2 hp)))

def renewable (k : Check) (r : Record) : Option Finding := do
  if !(← r.creditSelected) then return .outside "The project does not seek this credit."
  if k == .cap then
    guard (r.capConfirmed == some true)
    let c ← r.claimedMilliCredits
    let req ← r.requiredMilliCredits
    guard (req > 0)
    if 5 * c ≤ 3 * req then return .met "The allocation stays within the independently confirmed share."
    return .failed "The allocation exceeds the confirmed renewable share."
  let fs ← floors r
  let project := sum (fs.map Floor.gross)
  let p ← rating r
  if p.high * ft2 < 100 * project.low then
    if k == .formula then return .review "Resolve the minimum rating before applying the credit formula."
    return .failed "The on-site rating falls short for the project floor area."
  if p.low * ft2 < 100 * project.high then return .review "Resolve the project area and rating uncertainty."
  if k == .minimum then return .met "The rated output meets the initial eligibility threshold."
  guard (r.creditBasisConfirmed == some true)
  let base ← r.baseMilliCredits
  let c ← r.claimedMilliCredits
  guard (base > 0 && c > 0)
  if supports c base p.low project.high (largest fs Reading.high) then
    return .met "The rating supports the claimed amount before the separate allocation cap."
  if ¬ supports c base p.high project.low (largest fs Reading.low) then
    return .failed "The rating after the conditioned floor deduction cannot support the claim."
  return .review "Resolve the rating and floor schedule uncertainty before allocating credits."

def omitted (claim : Option Bool) : Option Finding := do
  if ← claim then return .failed "The review relies on a provision omitted by Oregon."
  return .met "The review avoids this omitted provision."

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  match k with
  | .ventilation =>
    match ← r.ventilationBasis with
    | "OMSC" => return .met "The ventilation review uses the Oregon mechanical code."
    | "alternate" =>
      if ← r.alternateApproved then return .met "The alternate ventilation reference has approval."
      return .failed "The alternate ventilation reference lacks approval."
    | _ => return .review "Resolve the ventilation reference and applicable modifications."
  | .electrical =>
    match ← r.electricalBasis with
    | "OESC" => return .met "The reference includes Oregon electrical amendments."
    | "unamended" => return .failed "The electrical reference omits the Oregon amendments."
    | _ => return .review "Resolve the electrical reference and applicable modifications."
  | .designation | .radiant => designation k r
  | .leakage => leakage r
  | .report =>
    if !(← r.reportRequired) then return .outside "No report submission is required under the reviewed scope."
    if ← r.reportSubmitted then return .met "Submission of the leakage report is documented."
    return .failed "The required leakage report was not submitted."
  | .compressed => omitted r.reliesCompressed
  | .renewables => omitted r.reliesRenewables
  | .onSite => omitted r.reliesOnSite
  | .adjustment => omitted r.usesAdjustmentE
  | .minimum | .formula | .cap => renewable k r

theorem missing_inventory (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, h, guard]

def metrics (k : Check) (r : Record) : Json := Id.run do
  let fs := r.floors.getD []
  match k with
  | .leakage =>
    let area := sum (fs.map Floor.conditioned)
    let issue := if area.low ≥ leakageLimit then "area" else if r.testVerified == some false then "test"
      else if r.leakageMicroCfmFt2.any (·.low > 300000) then "rate" else ""
    return Json.mkObj [("conditionedUm2", toJson area), ("leakageIssue", toJson issue),
      ("leakageMicroCfmFt2", toJson r.leakageMicroCfmFt2)]
  | .minimum | .formula =>
    let gross := sum (fs.map Floor.gross)
    let power := (rating r).getD ⟨0,0⟩
    let info := Json.mkObj [("projectUm2", toJson gross), ("ratingMilliW", toJson power),
      ("minimumLowerMilliW", toJson ((100 * gross.high + ft2 - 1) / ft2))]
    if k == .minimum then return info
    let top := largest fs Reading.high
    let limit := (r.baseMilliCredits.getD 0) * (power.low * ft2 - 500 * top) / (100 * gross.high)
    return Json.mkObj [("ratingMilliW", toJson power), ("projectUm2", toJson gross),
      ("topUpperUm2", toJson top), ("supportedMilliCredits", toJson limit),
      ("claimedMilliCredits", toJson r.claimedMilliCredits)]
  | .cap => return Json.mkObj [("claimedMilliCredits", toJson r.claimedMilliCredits),
      ("capMilliCredits", toJson (3 * r.requiredMilliCredits.getD 0 / 5))]
  | _ => return Json.mkObj []

end Oregon.Building.EnergyProject
