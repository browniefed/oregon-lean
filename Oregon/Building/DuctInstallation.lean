import Oregon.Building.Garage

/-! 2023 ORSC. One above-ground rigid duct run, its joints and hangers.
    Material, system scope and external approvals come from the inspector. -/
namespace Oregon.Building.DuctInstallation
open Lean Equipment
open Garage (Reading)

inductive Check where
  | fastening | sealing | tape | spacing | strap | gauge | wire | factory | fibrous
  | weather | fireblock | earth | flood | envelope | protection
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  aboveGround : Option Bool := none
  otherException : Option Bool := none
  basis : Option String := none
  metal : Option Bool := none
  jointsFastened : Option Bool := none
  jointsSealed : Option Bool := none
  metalTapeUsed : Option Bool := none
  onlyReplacementConnections : Option Bool := none
  tapeOnlyTransition : Option Bool := none
  specialSupportRule : Option Bool := none
  alternateSupports : Option Bool := none
  supportKind : Option String := none
  supportSpacingUm : Option Reading := none
  strapWidthUm : Option Reading := none
  strapGaugeConfirmed : Option Bool := none
  galvanizedTwelveGauge : Option Bool := none
  listedFactoryDuct : Option Bool := none
  supportedPerInstructions : Option Bool := none
  fabricatedGlassDuct : Option Bool := none
  fibrousStandardVerified : Option Bool := none
  outdoors : Option Bool := none
  weatherProtected : Option Bool := none
  coveringThroughFireblock : Option Bool := none
  approvedCoverBetween : Option Bool := none
  earthGapUm : Option Reading := none
  floodHazard : Option Bool := none
  floodCompliance : Option Bool := none
  supplyOrReturn : Option Bool := none
  locationVerified : Option Bool := none
  beyondResidentialScope : Option Bool := none
  mechanicalProtectionVerified : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def minimum (k : Check) (r : Record) : Option Nat := do
  if k == .earth then
    if ← r.approvedCoverBetween then return 25400
  match k, ← r.basis with
  | .strap, "US" => return 12700
  | .strap, "SI" => return 13000
  | .earth, "US" => return 101600
  | .earth, "SI" => return 102000
  | _, _ => none

def atLeast (x : Reading) (n : Nat) : Finding :=
  if x.low ≥ n then .met "The measured minimum clears the selected limit."
  else if x.high < n then .failed "The measured minimum is too small even allowing for uncertainty."
  else .review "Resolve the uncertainty around the required minimum."

def spacing (x : Reading) : Finding :=
  if x.high ≤ 3048000 then .met "Every surveyed interval is within the support spacing limit."
  else if x.low > 3048000 then .failed "At least one support interval exceeds the limit."
  else .review "Resolve the uncertainty around the support spacing limit."

def hangers (k : Check) (r : Record) : Option Finding := do
  if !(← r.metal) then return .outside "The run is outside the metal support check."
  if ← r.specialSupportRule then return .review "Resolve the specific duct support rule before using generic metal limits."
  if r.listedFactoryDuct == some true || r.fabricatedGlassDuct == some true then
    return .review "Reconcile overlapping material and product support routes."
  if ← r.alternateSupports then return .review "Check approval and conditions for the alternate support system."
  let kind ← r.supportKind
  guard (["strap","wire","none"].contains kind)
  if kind == "none" then return .review "Review the unsupported run and its end conditions."
  if k == .spacing then
    let x ← r.supportSpacingUm
    guard (x.value > 0)
    return spacing x
  if k == .wire then
    if kind != "wire" then return .outside "This run uses straps."
    return ← assess "Wire gauge and galvanizing are confirmed."
      [(r.galvanizedTwelveGauge,"galvanized wire specification")]
  if kind != "strap" then return .outside "This run uses wire."
  if k == .gauge then
    return ← assess "The strap gauge is confirmed." [(r.strapGaugeConfirmed,"metal strap gauge")]
  return atLeast (← r.strapWidthUm) (← minimum k r)

def tape (r : Record) : Option Finding := do
  if r.tapeOnlyTransition == some true then
    return .failed "A transition from metal to flexible or fibrous duct relies on tape alone."
  if r.metalTapeUsed == some true && r.onlyReplacementConnections == some false then
    return .failed "Tape seals metal duct outside replaceable equipment connections."
  guard (r.tapeOnlyTransition == some false)
  if ← r.metalTapeUsed then
    guard (r.onlyReplacementConnections == some true)
  return .met "The reviewed metal connections meet both tape restrictions."

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.aboveGround) then return .outside "Review the underground installation separately."
  if ← r.otherException then return .review "Resolve the other exception or alternate method."
  match k with
  | .fastening => assess "The surveyed joints are fastened." [(r.jointsFastened,"joint fastening")]
  | .sealing => assess "The surveyed joints are sealed." [(r.jointsSealed,"joint sealing")]
  | .tape => tape r
  | .spacing | .strap | .gauge | .wire => hangers k r
  | .factory =>
    if !(← r.listedFactoryDuct) then return .outside "No listed factory duct was identified."
    assess "The support installation matches the instructions." [(r.supportedPerInstructions,"listed duct supports")]
  | .fibrous =>
    if !(← r.fabricatedGlassDuct) then return .outside "No field or shop fabricated fiberglass duct was identified."
    assess "The support standard was verified." [(r.fibrousStandardVerified,"fiberglass support standard")]
  | .weather =>
    if !(← r.outdoors) then return .outside "The surveyed duct is indoors."
    assess "Outdoor protection is confirmed." [(r.weatherProtected,"outdoor weather protection")]
  | .fireblock =>
    if ← r.coveringThroughFireblock then return .failed "Duct covering crosses a fireblocked wall or floor."
    return .met "No covering crosses a surveyed fireblock."
  | .earth => return atLeast (← r.earthGapUm) (← minimum k r)
  | .flood =>
    if !(← r.floodHazard) then return .outside "No flood hazard was identified by the administrator."
    assess "The flood review confirms the installation." [(r.floodCompliance,"R322.1.6 flood protection")]
  | .envelope =>
    if !(← r.supplyOrReturn) then return .outside "This run is outside the supply and return check."
    assess "The reviewer verified the duct location under N1105.3." [(r.locationVerified,"N1105.3 duct location")]
  | .protection =>
    if !(← r.beyondResidentialScope) then return .outside "Review residential penetration protection separately."
    assess "Mechanical code protection was verified." [(r.mechanicalProtectionVerified,"OMSC 607 protection")]

def metrics (k : Check) (r : Record) : Json := Json.mkObj (match k with
  | .earth => [("earthGapUm",toJson r.earthGapUm),("minimumUm",toJson (minimum k r))]
  | .strap => [("strapWidthUm",toJson r.strapWidthUm),("minimumUm",toJson (minimum k r))]
  | .spacing => [("supportSpacingUm",toJson r.supportSpacingUm),("maximumUm",toJson 3048000)]
  | _ => [])

theorem incomplete (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate,guard,h]

theorem spacing_sound (x : Reading) (actual : Nat)
    (h : x.low ≤ actual ∧ actual ≤ x.high) :
    ((spacing x).value = some 1 → actual ≤ 3048000) ∧
    ((spacing x).value = some 0 → actual > 3048000) := by
  unfold spacing
  repeat' split
  all_goals simp_all [Finding.value] <;> omega

theorem clearance_sound (x : Reading) (n actual : Nat)
    (h : x.low ≤ actual ∧ actual ≤ x.high) :
    ((atLeast x n).value = some 1 → actual ≥ n) ∧
    ((atLeast x n).value = some 0 → actual < n) := by
  unfold atLeast
  repeat' split
  all_goals simp_all [Finding.value] <;> omega

#guard (spacing ⟨3048000,0⟩).value == some 1
#guard (spacing ⟨3048000,1⟩).value == none
#guard minimum .earth {basis := some "US", approvedCoverBetween := some false} == some 101600
#guard minimum .earth {basis := some "SI", approvedCoverBetween := some true} == some 25400
#guard minimum .earth {basis := some "SI"} == none
end Oregon.Building.DuctInstallation
