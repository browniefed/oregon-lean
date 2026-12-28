import Lean

namespace Oregon.Building
open Lean

/-- Shared numerical schedule. Oregon and ADA scope and van rules differ. -/
def accessibleMinimum (total : Nat) : Nat :=
  if total ≤ 100 then (total + 24) / 25
  else if total ≤ 200 then 4 + (total - 100 + 49) / 50
  else if total ≤ 500 then 6 + (total - 200 + 99) / 100
  else if total ≤ 1000 then (total + 49) / 50
  else 20 + (total - 1000 + 99) / 100

namespace ADA

structure Group where
  total : Nat
  eligible : Nat
  deriving FromJson, ToJson, Inhabited

/-- One facility with a verified disjoint parking allocation. -/
structure Facility where
  general : Group
  hospital : Group
  therapy : Group
  resident : Group
  extra : Group
  vans : Nat
  dwellingUnits : Nat
  mobilityUnits : Nat
  distributionConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def Facility.groups (f : Facility) := [f.general, f.hospital, f.therapy, f.resident, f.extra]
def Facility.valid (f : Facility) : Bool :=
  f.groups.all (fun g => g.eligible ≤ g.total) &&
  (f.groups.map Group.total).sum > 0 && f.vans ≤ (f.groups.map Group.eligible).sum &&
  f.mobilityUnits ≤ f.dwellingUnits && f.resident.total ≤ f.dwellingUnits &&
  (f.extra.total == 0 || (f.dwellingUnits > 0 && f.resident.total == f.dwellingUnits))

structure Allocation where
  general : Nat
  hospital : Nat
  therapy : Nat
  resident : Nat
  extra : Nat
  deriving ToJson

def Allocation.total (a : Allocation) := a.general + a.hospital + a.therapy + a.resident + a.extra

def requirements (f : Facility) : Allocation :=
  { general := accessibleMinimum f.general.total
    hospital := (f.hospital.total + 9) / 10
    therapy := (f.therapy.total + 4) / 5
    resident := if f.resident.total < f.dwellingUnits then accessibleMinimum f.resident.total
      else f.mobilityUnits
    extra := (f.extra.total + 49) / 50 }

def shortages (f : Facility) : Allocation :=
  let r := requirements f
  ⟨r.general - f.general.eligible, r.hospital - f.hospital.eligible,
    r.therapy - f.therapy.eligible, r.resident - f.resident.eligible,
    r.extra - f.extra.eligible⟩

def vanCount (f : Facility) := ((requirements f).total + 5) / 6

theorem no_cross_credit (f : Facility) :
    (shortages f).total = 0 ↔
    (requirements f).general ≤ f.general.eligible ∧
    (requirements f).hospital ≤ f.hospital.eligible ∧
    (requirements f).therapy ≤ f.therapy.eligible ∧
    (requirements f).resident ≤ f.resident.eligible ∧
    (requirements f).extra ≤ f.extra.eligible := by
  unfold shortages Allocation.total
  dsimp
  omega

theorem van_iff (f : Facility) (v : Nat) :
    vanCount f ≤ v ↔ (requirements f).total ≤ 6 * v := by
  unfold vanCount
  omega

theorem percentages (hospital therapy extra : Nat) :
    (hospital + 9) / 10 ≤ hospital ∧ hospital ≤ 10 * ((hospital + 9) / 10) ∧
    therapy ≤ 5 * ((therapy + 4) / 5) ∧ extra ≤ 50 * ((extra + 49) / 50) := by
  omega

structure Bay where
  van : Option Bool := none
  angled : Option Bool := none
  passengerSide : Option Bool := none
  stallWidthUm : Option Nat := none
  aisleWidthUm : Option Nat := none
  stallErrorUm : Option Nat := none
  aisleErrorUm : Option Nat := none
  stallLengthUm : Option Nat := none
  aisleLengthUm : Option Nat := none
  twiceOffsetUm : Option Nat := none
  lengthErrorUm : Option Nat := none
  clearancesUm : Option (List Nat) := none
  probeUm : Option Nat := none
  clearanceErrorUm : Option Nat := none
  routesConfirmed : Option Bool := none
  stallMarked : Option Bool := none
  aisleMarked : Option Bool := none
  routeAdjoins : Option Bool := none
  roadwayOverlap : Option Bool := none
  siteTotal : Option Nat := none
  assignedResidential : Option Bool := none
  signPresent : Option Bool := none
  symbol : Option Bool := none
  vanLegend : Option Bool := none
  signHeightUm : Option Nat := none
  signErrorUm : Option Nat := none
  deriving FromJson, ToJson, Inhabited

def ordinary (si : Bool) := if si then 2440000 else 2438400
def wide (si : Bool) := if si then 3350000 else 3352800
def aisle (si : Bool) := if si then 1525000 else 1524000
def clearance (si : Bool) := if si then 2490000 else 2489200

/-- Each alternative must be satisfied by the same stall and aisle. -/
def widths (si van : Bool) (s a : Nat) : Bool :=
  s ≥ ordinary si && a ≥ aisle si && (!van || s ≥ wide si || a ≥ ordinary si)

theorem van_options (si : Bool) (s a : Nat) :
    widths si true s a = true ↔ (s ≥ wide si ∧ a ≥ aisle si) ∨
      (s ≥ ordinary si ∧ a ≥ ordinary si) := by
  cases si <;> simp [widths, ordinary, aisle, wide] <;> omega

theorem wider (si van : Bool) (s a s' a' : Nat) (hs : s ≤ s') (ha : a ≤ a')
    (ok : widths si van s a = true) : widths si van s' a' = true := by
  cases van <;> simp [widths] at * <;> omega

inductive WidthResult where
  | met | failed | review
  deriving DecidableEq

def classify (si van : Bool) (s a ds da : Nat) : WidthResult :=
  if widths si van (s - ds) (a - da) then .met
  else if widths si van (s + ds) (a + da) then .review else .failed

theorem exact_envelope (si van : Bool) (s a ds da x y : Nat)
    (sx : s ≤ x + ds) (ax : a ≤ y + da) (xs : x ≤ s + ds) (ya : y ≤ a + da) :
    (classify si van s a ds da = .met → widths si van x y = true) ∧
    (classify si van s a ds da = .failed → widths si van x y = false) := by
  unfold classify
  split
  · rename_i h
    exact ⟨fun _ => wider si van _ _ _ _ (by omega) (by omega) h, by simp⟩
  split
  · simp
  · rename_i h
    constructor
    · simp
    · intro _
      cases he : widths si van x y
      · rfl
      · exact False.elim (h (wider si van _ _ _ _ xs ya he))

def widthResult (b : Bay) (si : Bool) : Option WidthResult := do
  return classify si (← b.van) (← b.stallWidthUm) (← b.aisleWidthUm)
    (← b.stallErrorUm) (← b.aisleErrorUm)

def signContent (b : Bay) : Option Nat := do
  if !(← b.signPresent) then return 0
  let symbol ← b.symbol
  let van ← b.van
  let legend ← if van then b.vanLegend else some true
  return (symbol && legend).toNat

def layout (b : Bay) : Option Nat := do
  let stall ← b.stallMarked
  let marked ← b.aisleMarked
  let route ← b.routeAdjoins
  let overlap ← b.roadwayOverlap
  return (stall && marked && route && !overlap).toNat

end ADA
end Oregon.Building
