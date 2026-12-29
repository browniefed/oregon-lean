import Oregon.Building.Garage
import Oregon.Building.InspectionDates

/-! OAR 918-225-0570(1)–(11). Check one completed pair of the same
    inspection kind under an independently confirmed anniversary basis.
    A special order, overlapping classification or waiver needs review. -/
namespace Oregon.Building.InspectionCycle
open Lean Equipment
open Garage (Reading)

inductive Check where
  | powerInternal | powerExternal
  | castExternal
  | steamInternal | steamExternal
  | waterInternal | waterExternal
  | ammoniaExternal
  | airInternal | airExternal
  | beverageInternal | beverageExternal
  | exposedInternal | exposedExternal
  | residualExternal
  | hazardInternal | hazardExternal
  | assemblyInternal | assemblyExternal
  deriving DecidableEq

structure Schedule where
  subsection : Nat
  internal : Bool
  years : Nat

def schedule : Check → Schedule
  | .powerInternal => ⟨1, true, 1⟩
  | .powerExternal => ⟨1, false, 1⟩
  | .castExternal => ⟨2, false, 2⟩
  | .steamInternal => ⟨3, true, 2⟩
  | .steamExternal => ⟨3, false, 2⟩
  | .waterInternal => ⟨4, true, 6⟩
  | .waterExternal => ⟨4, false, 2⟩
  | .ammoniaExternal => ⟨5, false, 3⟩
  | .airInternal => ⟨6, true, 6⟩
  | .airExternal => ⟨6, false, 6⟩
  | .beverageInternal => ⟨7, true, 6⟩
  | .beverageExternal => ⟨7, false, 6⟩
  | .exposedInternal => ⟨8, true, 2⟩
  | .exposedExternal => ⟨8, false, 2⟩
  | .residualExternal => ⟨9, false, 4⟩
  | .hazardInternal => ⟨10, true, 2⟩
  | .hazardExternal => ⟨10, false, 2⟩
  | .assemblyInternal => ⟨11, true, 2⟩
  | .assemblyExternal => ⟨11, false, 2⟩

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  equipmentKind : Option String := none
  classificationConfirmed : Option Bool := none
  periodicRequired : Option Bool := none
  serviceInterrupted : Option Bool := none
  internalAnchorConfirmed : Option Bool := none
  externalAnchorConfirmed : Option Bool := none
  beverageServiceTank : Option Bool := none
  portableBeverageTank : Option Bool := none
  determinationRef : Option String := none
  anniversaryBasisConfirmed : Option Bool := none
  specialPermission : Option Bool := none
  additionalOrders : Option Bool := none
  internalExtension : Option Bool := none
  internalWaiver : Option Bool := none
  internalPrevious : Option String := none
  internalNext : Option String := none
  externalPrevious : Option String := none
  externalNext : Option String := none
  internalPairAccepted : Option Bool := none
  externalPairAccepted : Option Bool := none
  power : Option Bool := none
  castIron : Option Bool := none
  lowSteam : Option Bool := none
  hotWaterHeatingOrSupply : Option Bool := none
  internalAccessible : Option Bool := none
  externalUnderPressure : Option Bool := none
  externalNormalOperation : Option Bool := none
  fertilizerAmmonia : Option Bool := none
  fixedAirOnly : Option Bool := none
  beverageCo2OrHydropneumatic : Option Bool := none
  unfired : Option Bool := none
  publicAssembly : Option Bool := none
  internalCorrosion : Option Bool := none
  erosion : Option Bool := none
  seriousShortExposureRisk : Option Bool := none
  volumeMilliFt3 : Option Reading := none
  operatingMilliPsig : Option Reading := none
  deriving FromJson, ToJson, Inhabited

/-- Simultaneous candidates must be reconciled by the reviewer, even when
    they happen to share an interval. Zero represents unresolved scope. -/
private def unique (candidates : List (Bool × Nat)) : Nat :=
  match (candidates.filter Prod.fst).map Prod.snd with
  | [n] => n
  | _ => 0

private def boiler (kind : String) (r : Record) : Option Nat := do
  let steam ← r.lowSteam
  let water ← r.hotWaterHeatingOrSupply
  if (steam && kind != "steamBoiler") || (water && kind != "waterBoiler") then return 0
  return unique [(← r.power, 1), (← r.castIron, 2), (steam, 3), (water, 4)]

def small (volume pressure : Reading) (limit : Nat) : Option Bool :=
  if volume.high ≤ 20000 && pressure.high ≤ limit then some true
  else if volume.low > 20000 || pressure.low > limit then some false
  else none

theorem small_sound (v p : Reading) (cap x y : Nat)
    (h : v.low ≤ x ∧ x ≤ v.high) (g : p.low ≤ y ∧ y ≤ p.high) :
    (small v p cap = some true → x ≤ 20000 ∧ y ≤ cap) ∧
    (small v p cap = some false → x > 20000 ∨ y > cap) := by
  unfold small
  split
  · simp_all <;> omega
  · split <;> simp_all <;> omega

private def vessel (r : Record) : Option Nat := do
  let ammonia ← r.fertilizerAmmonia
  let air ← r.fixedAirOnly
  let beverage ← r.beverageCo2OrHydropneumatic
  if (ammonia && (air || beverage)) || (air && beverage) then return 0
  let publicUse ← r.publicAssembly
  let unfired ← r.unfired
  let corrosion ← r.internalCorrosion
  let erosion ← r.erosion
  let airCandidate := air && !publicUse
  let size ← if airCandidate || beverage then do
      let v ← r.volumeMilliFt3
      let p ← r.operatingMilliPsig
      guard (v.low > 0 && p.low > 0)
      some (small v p (if airCandidate then 200000 else 300000))
    else some (some false)
  let some qualifies := size | return 0
  let prior := ammonia || qualifies
  let damage := !prior && (corrosion || erosion)
  let base := unfired && !corrosion
  let hazardous ← if base then r.seriousShortExposureRisk else some false
  let assembly := base && publicUse && !damage
  -- (9) excludes corrosion, but does not expressly exclude erosion.
  let residual := base && !prior && !hazardous && !assembly
  return unique [(ammonia, 5), (airCandidate && qualifies, 6), (beverage && qualifies, 7),
    (damage, 8), (residual, 9), (hazardous, 10), (assembly, 11)]

def interval (s : Schedule) (r : Record) : Option Finding := do
  if s.internal then
    if s.subsection ≤ 4 then
      if ← r.internalExtension then return .review "Check the division's internal extension decision."
      if !(← r.internalAccessible) then
        return .outside "The reviewed boiler construction prevents internal inspection."
    else if ← r.internalWaiver then
      return .review "Verify the inspector's waiver and alternate method under subsection (13)."
    guard (r.internalPairAccepted == some true)
    InspectionDates.compareInterval s.years (← r.internalPrevious) (← r.internalNext)
  else
    if s.subsection ≤ 4 then
      let pressurized ← r.externalUnderPressure
      let operating ← r.externalNormalOperation
      if !(pressurized && operating) then
        return .review "Verify qualifying external examinations under pressure in normal operation."
    guard (r.externalPairAccepted == some true)
    InspectionDates.compareInterval s.years (← r.externalPrevious) (← r.externalNext)

/-- ORS 480.525(4) separates beverage tanks from the broader service
    description in OAR 918-225-0570(7). Apply the statutory screen before
    routing to *any* vessel class, including oversized or public-use vessels. -/
private def jurisdiction (kind : String) (r : Record) : Option (Option Finding) := do
  let required ← r.periodicRequired
  if kind == "vessel" then
    let serviceTank ← r.beverageServiceTank
    let portable ← r.portableBeverageTank
    if serviceTank || portable then
      if required then
        return some (.review "Reconcile the periodic inspection claim with ORS 480.525(4).")
      return some (.outside "Beverage tank under ORS 480.525(4). Check installation duties separately.")
    if required && r.beverageCo2OrHydropneumatic == some true then
      if !(r.determinationRef.any fun ref => !ref.trimAscii.isEmpty &&
          some ref.trimAscii.toString != r.recordRef.map (fun id => id.trimAscii.toString)) then
        return some (.review "Document why the beverage vessel falls outside ORS 480.525(4).")
  if !required then
    return some (.outside "The reviewed asset is exempt from periodic inspection under ORS 480.560.")
  return none

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty) && r.classificationConfirmed == some true)
  let kind ← r.equipmentKind
  guard (["steamBoiler", "waterBoiler", "vessel"].contains kind)
  if ← r.specialPermission then return .review "Verify the division's special schedule."
  if ← r.additionalOrders then return .review "Reconcile additional inspections or tests with the inspector."
  let s := schedule k
  if (kind == "vessel") != decide (s.subsection > 4) then
    return .outside "This interval applies to a different equipment family."
  if let some stop ← jurisdiction kind r then return stop
  let subsection ← if kind == "vessel" then vessel r else boiler kind r
  if subsection == 0 then
    return .review "Resolve overlapping or unsupported classifications and any uncertain vessel limits."
  if subsection != s.subsection then return .outside "A different inspection category applies."
  if ← r.serviceInterrupted then
    return .review "Confirm the inspection schedule across the interruption in service."
  guard (r.anniversaryBasisConfirmed == some true)
  let anchor ← if s.internal then r.internalAnchorConfirmed else r.externalAnchorConfirmed
  if !anchor then
    return .review "Confirm that the earlier periodic inspection starts the applicable cycle."
  interval s r

theorem exempt_tank (r : Record) (h : r.beverageServiceTank = some true ∨
    r.portableBeverageTank = some true) :
    jurisdiction "vessel" r ≠ some none := by
  cases hp : r.periodicRequired <;> cases ht : r.beverageServiceTank <;>
    cases hb : r.portableBeverageTank <;> simp_all [jurisdiction]
  all_goals repeat' split
  all_goals simp_all

def metrics (k : Check) (_ : Record) : Json :=
  let s := schedule k
  Json.mkObj [("intervalYears", toJson s.years), ("internal", toJson s.internal)]

theorem missing_inventory (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

theorem missing_class (k : Check) (r : Record) (h : r.classificationConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

theorem internal_pair_required (s : Schedule) (r : Record) (hs : s.internal)
    (h : r.internalPairAccepted ≠ some true) :
    (interval s r).bind Finding.value = none := by
  cases h₁ : r.internalExtension <;> cases h₂ : r.internalAccessible <;>
    cases h₃ : r.internalWaiver <;>
    simp [interval, hs, h₁, h₂, h₃, guard, h, failure, Alternative.failure, Finding.value]
  all_goals repeat' split
  all_goals simp_all

end Oregon.Building.InspectionCycle
