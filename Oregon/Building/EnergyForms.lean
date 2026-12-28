import Oregon.Building.EnergyProject

/-! Checks against the BCD project forms. A form result concerns only the
    named entry or criterion. Field work and rating eligibility are reviewed inputs. -/
namespace Oregon.Building.EnergyForms
open Lean Equipment
open Garage (Reading)
open EnergyProject (ft2)

inductive Check where
  | path | provider | rate | repairs | barrier | records
  | base | extra | total | earned | entries | deferred | software
  deriving DecidableEq

structure Sample where
  pressurePa : Nat
  flowMilliCfm : Reading
  reportedMicroCfmFt2 : Reading
  deriving FromJson, ToJson, Inhabited

structure Measure where
  code : String
  milliCredits : Nat
  deriving FromJson, ToJson, Inhabited

structure Portion where
  areaUm2 : Nat
  useType : String
  stage : String
  current : List Measure
  prior : Option (List Measure) := none
  permanentOnly : Option Bool := none
  locationsVerified : Option Bool := none
  deriving FromJson, ToJson, Inhabited

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  path : Option String := none
  floors : Option (List EnergyProject.Floor) := none
  independent : Option Bool := none
  approvedProcedure : Option Bool := none
  areaBasisConfirmed : Option Bool := none
  mode : Option String := none
  exteriorUm2 : Option Reading := none
  semiUm2 : Option Reading := none
  separatingUm2 : Option Reading := none
  samples : Option (List Sample) := none
  tracer : Option Bool := none
  infrared : Option Bool := none
  pressurized : Option Bool := none
  visual : Option Bool := none
  sealed : Option Bool := none
  nondestructive : Option Bool := none
  submittedOfficial : Option Bool := none
  submittedOwner : Option Bool := none
  design : Option Bool := none
  planLocation : Option Bool := none
  inspections : Option Bool := none
  accessible : Option Bool := none
  signedDated : Option Bool := none
  documented : Option Bool := none
  delivered : Option Bool := none
  retained : Option Bool := none
  deferredTest : Option Bool := none
  completionPlan : Option Bool := none
  climateZone : Option String := none
  scheduleConfirmed : Option Bool := none
  portions : Option (List Portion) := none
  outlet : Option Bool := none
  electrical : Option Bool := none
  whole : Option Bool := none
  baseMilliCredits : Option Nat := none
  extraMilliCredits : Option Nat := none
  totalMilliCredits : Option Nat := none
  deferred : Option Bool := none
  onPlans : Option Bool := none
  approvedAttachment : Option Bool := none
  comcheck : Option Bool := none
  onSite : Option Bool := none
  exceptionSetting : Option String := none
  r01Selected : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def path (r : Record) : Option Finding := do
  match ← r.path with
  | "measured" => return .met "The measured route is listed for both size bands."
  | "barrier" =>
    let fs ← EnergyProject.floors { floors := r.floors }
    let area := EnergyProject.sum (fs.map EnergyProject.Floor.conditioned)
    if area.low ≥ 10000 * ft2 then return .met "The floor area supports the verification route."
    if area.high < 10000 * ft2 then return .failed "The project is too small for this verification route."
    return .review "Resolve the conditioned area at the route boundary."
  | _ => return .review "Confirm the selected leakage compliance route."

/-- The denominator is an envelope area, distinct from the floor schedule. -/
def areas (r : Record) : Option (List Reading) := do
  guard (r.areaBasisConfirmed == some true)
  match ← r.mode with
  | "conditioned" => return [← r.exteriorUm2]
  | "semiheated" => return [← r.semiUm2]
  | "separate" => return [← r.exteriorUm2, ← r.semiUm2]
  | "combined" =>
    let x ← r.exteriorUm2
    let y ← r.semiUm2
    let shared ← r.separatingUm2
    guard (x.low > 0 && y.low > 0 && shared.high ≤ y.low)
    return [⟨x.value + y.value - shared.value, x.error + y.error + shared.error⟩]
  | _ => none

inductive Band where
  | within | remedy | over | uncertain
  deriving DecidableEq

def band (s : Sample) (area : Reading) : Band :=
  let flow := s.flowMilliCfm
  let rate := s.reportedMicroCfmFt2
  let lower := flow.low * ft2
  let upper := flow.high * ft2
  if s.pressurePa != 75 || area.low == 0 ||
      lower * 1000 > rate.high * area.high || upper * 1000 < rate.low * area.low then .uncertain
  else if upper ≤ 350 * area.low && rate.high ≤ 350000 then .within
  else if lower > 450 * area.high && rate.low > 450000 then .over
  else if lower > 350 * area.high && upper ≤ 450 * area.low &&
      rate.low > 350000 && rate.high ≤ 450000 then .remedy
  else .uncertain

theorem within_sound (s : Sample) (a : Reading) (h : band s a = .within)
    (flow area : Nat) (hf : flow ≤ s.flowMilliCfm.high) (ha : a.low ≤ area) :
    flow * ft2 ≤ 350 * area := by
  unfold band at h
  simp only at h
  split at h
  · contradiction
  split at h
  · rename_i h'
    simp at h'
    exact Nat.le_trans (Nat.mul_le_mul_right ft2 hf)
      (Nat.le_trans h'.1 (Nat.mul_le_mul_left 350 ha))
  · split at h <;> first | contradiction | split at h <;> contradiction

def eitherEvidence (a b : Option Bool) : Option Bool :=
  if a == some true || b == some true then some true
  else if a == some false && b == some false then some false else none

def airFields (k : Check) (r : Record) : List (Option Bool × String) :=
  match k with
  | .repairs =>
    [(eitherEvidence r.tracer r.infrared, "leak detection"), (r.pressurized, "pressurization"),
     (r.visual, "visual inspection"), (r.sealed, "sealing"), (r.nondestructive, "protection of existing work"),
     (r.submittedOfficial, "official submission"), (r.submittedOwner, "owner submission")]
  | .barrier =>
      [(r.design, "design review"), (r.planLocation, "plan reference"),
       (r.inspections, "periodic inspections"), (r.accessible, "inspection timing")]
  | .records =>
      [(r.signedDated, "certification"), (r.documented, "results"), (r.delivered, "owner delivery"),
       (r.retained, "record retention"), (if r.deferredTest == some false then some true else r.completionPlan, "deferred test plan")]
  | _ => []

def measurement (k : Check) (r : Record) : Option Finding := do
  let p ← r.path
  if p == "barrier" then return .outside "The project uses barrier verification."
  guard (p == "measured")
  if !(← r.approvedProcedure) then return .review "Obtain an approved measurement procedure."
  let ds ← areas r
  let samples ← r.samples
  guard (ds.length == samples.length)
  let results := samples.zipWith band ds
  if results.contains .over then
    if k == .repairs then return .outside "The readings exceed the listed follow-up range."
    return .failed "A measured rate exceeds the stated follow-up range."
  if results.contains .uncertain then return .review "Reconcile the pressure, flow, reported rate and envelope area."
  if !(results.contains .remedy) then
    if k == .repairs then return .outside "The results do not trigger the listed follow-up."
    return .met "Each measured rate meets the initial criterion."
  if k == .rate then return .review "Review the corrective work and its applicable acceptance criteria."
  assess "The reviewed corrective work and reporting entries are complete." (airFields k r)

def air (k : Check) (r : Record) : Option Finding := do
  match k with
  | .path => path r
  | .provider => assess "The provider is independent." [(r.independent, "provider independence")]
  | .barrier =>
    if (← r.path) == "measured" then return .outside "The project uses the measurement route."
    guard (r.path == some "barrier")
    assess "The design and construction reviews are documented." (airFields k r)
  | .records =>
    guard r.deferredTest.isSome
    assess "The test records and handover entries are complete." (airFields k r)
  | _ => measurement k r

def additional (outlet electrical whole : Bool) : Nat :=
  (if outlet then 5000 else 0) + (if electrical || whole then 2000 else 0)

theorem shared_monitoring (outlet : Bool) :
    additional outlet true true = additional outlet true false := by simp [additional]

def extra (r : Record) : Option Nat := do
  return additional (← r.outlet) (← r.electrical) (← r.whole)

abbrev Lookup := String → String → Option Nat

def measureTotal (ms : List Measure) (prior : Bool) : Option Nat := do
  let codes := ms.map Measure.code
  guard (codes.eraseDups.length == codes.length && codes.all fun c =>
    match c.toList with
    | [group, '0', n] =>
      let high := match group with
        | 'H' | 'G' => '7'
        | 'W' => '9'
        | 'P' | 'R' => '1'
        | 'L' => '6'
        | 'Q' => '3'
        | _ => '0'
      (if group == 'L' then '2' else '1') ≤ n && n ≤ high
    | _ => false)
  let eligible := ms.filter fun m => !prior || !["L02","L03","L04","L05","L06","G01","G02"].contains m.code
  return (eligible.map Measure.milliCredits).sum

/-- Numeric shares apply only to independently classified portions. The
    combined permit route filters prior measures before adding the remainder. -/
def portion (lookup : Lookup) (zone : String) (p : Portion) : Option (Nat × Nat) := do
  guard (p.areaUm2 > 0)
  let base ← lookup p.useType zone
  let earned ← measureTotal p.current false
  if p.stage == "combinedPermits" then
    return (1000 * base, earned + (← measureTotal (← p.prior) true))
  guard (p.prior.isNone)
  match p.stage with
  | "ordinary" => return (1000 * base, earned)
  | "centralShell" | "otherShell" =>
    guard (p.permanentOnly == some true)
    return ((if p.stage == "centralShell" then 500 else 330) * base, earned)
  | "buildOutGeneration" | "substantial" => return (500 * base, earned)
  | "buildOutServed" => return (250 * base, earned)
  | "unconditioned" | "semiheated" | "parking" =>
    guard (p.useType == "Other")
    return (500 * base, earned)
  | _ => none

structure Schedule where
  area : Nat
  required : Nat
  earned : Nat
  deriving Inhabited

def schedule (lookup : Lookup) (r : Record) : Option Schedule := do
  guard (r.scheduleConfirmed == some true)
  let ps ← r.portions
  guard (!ps.isEmpty)
  let zone ← r.climateZone
  let values ← ps.mapM fun p => do
    let (base, earned) ← portion lookup zone p
    return (p.areaUm2 * base, p.areaUm2 * earned)
  return ⟨(ps.map Portion.areaUm2).sum, (values.map Prod.fst).sum, (values.map Prod.snd).sum⟩

def credits (lookup : Lookup) (k : Check) (r : Record) : Option Finding := do
  match k with
  | .extra =>
    if (← r.extraMilliCredits) == (← extra r) then return .met "The exception subtotal counts shared monitoring once."
    return .failed "The exception subtotal does not match the selections."
  | .total =>
    if (← r.baseMilliCredits) + (← r.extraMilliCredits) == (← r.totalMilliCredits) then
      return .met "The required total equals the two entered amounts."
    return .failed "The form total differs from its component amounts."
  | .entries =>
    let ps ← r.portions
    guard (!ps.isEmpty)
    assess "Each portion has verified plan locations." (ps.map fun p => (p.locationsVerified, "measure locations"))
  | .deferred =>
    if !(← r.deferred) then return .outside "The submittal covers the full reviewed scope."
    assess "Deferred credit obligations are documented."
      [(eitherEvidence r.onPlans r.approvedAttachment, "deferred credit documentation")]
  | .software =>
    if !(← r.comcheck) then return .outside "A different reporting workflow is used."
    let setting ← r.exceptionSetting
    guard (["roofEquipment", "none", "other"].contains setting)
    let renewable ← r.onSite
    let selected ← r.r01Selected
    if (if renewable then setting == "none" && selected else setting == "roofEquipment" && !selected) then
      return .met "The software settings follow the reviewed Oregon workflow."
    return .failed "The software selection conflicts with the renewable election."
  | _ =>
    let s ← schedule lookup r
    if k == .base then
      if s.required % s.area != 0 then return .review "Confirm rounding for the weighted base amount."
      if (← r.baseMilliCredits) * s.area == s.required then return .met "The entered base matches the weighted schedule."
      return .failed "The entered base differs from the area-weighted requirement."
    let increment ← extra r
    if s.earned ≥ s.required + increment * s.area then
      return .met "The weighted measures cover the recalculated requirement."
    return .failed "The weighted measures fall short of the recalculated requirement."

def evaluate (lookup : Lookup) (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  match k with
  | .path | .provider | .rate | .repairs | .barrier | .records => air k r
  | _ => credits lookup k r

theorem missing_inventory (lookup : Lookup) (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate lookup k r = none := by simp [evaluate, h, guard]

def metrics (lookup : Lookup) (k : Check) (r : Record) : Json := Id.run do
  match k with
  | .path => return Json.mkObj [("conditionedUm2", toJson (r.floors.map fun fs =>
      EnergyProject.sum (fs.map EnergyProject.Floor.conditioned)))]
  | .barrier | .records | .rate | .repairs =>
    let issues := (airFields k r).filterMap fun (value, key) => if value == some false then some key else none
    if k == .barrier || k == .records then return Json.mkObj [("issues", toJson issues)]
    return Json.mkObj [("issues",toJson issues), ("envelopeUm2",toJson (areas r)),
      ("flowsMilliCfm",toJson (r.samples.map fun xs => xs.map Sample.flowMilliCfm))]
  | .extra => return Json.mkObj [("additionalMilliCredits",toJson (extra r))]
  | .total => return Json.mkObj [("enteredSumMilliCredits",toJson
      (r.baseMilliCredits.bind fun b => r.extraMilliCredits.map (b + ·)))]
  | .base | .earned =>
    let s := (schedule lookup r).getD default
    let total := s.required + (extra r).getD 0 * s.area
    let base := Json.mkObj [("areaUm2",toJson s.area), ("expectedBaseMilliCredits",toJson (s.required / s.area))]
    if k == .base then return base
    return Json.mkObj [("areaUm2",toJson s.area), ("requiredCeilingMilliCredits",toJson ((total + s.area - 1) / s.area)),
      ("earnedFloorMilliCredits",toJson (s.earned / s.area)), ("shortfallMilliCredits",toJson
      ((total - s.earned + s.area - 1) / s.area))]
  | _ => return Json.mkObj []

end Oregon.Building.EnergyForms
