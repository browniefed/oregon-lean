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

/-- Perpendicular legs of one surveyed right triangle. Horizontal runs are exact.
    Rise bounds include the combined uncertainty of their endpoints. -/
structure Facet where
  runXUm : Nat
  runYUm : Nat
  riseXUm : Nat
  riseYUm : Nat
  deriving FromJson, ToJson

structure Slot where
  alongUm : Nat
  acrossUm : Nat
  deriving FromJson, ToJson

structure Surface where
  facets : Option (List Facet) := none
  gridConfirmed : Option Bool := none
  riseErrorUm : Option Nat := none
  nonCarpet : Option Bool := none
  stable : Option Bool := none
  firm : Option Bool := none
  slipResistant : Option Bool := none
  openingsConfirmed : Option Bool := none
  slots : Option (List Slot) := none
  slotErrorUm : Option Nat := none
  deriving FromJson, ToJson, Inhabited

structure Bay where
  stallSurface : Option Surface := none
  aisleSurface : Option Surface := none
  seamOffsetsUm : Option (List Nat) := none
  seamErrorUm : Option Nat := none
  noOtherSteps : Option Bool := none
  parkingConfirmed : Option Bool := none
  twiceGapsUm : Option (List Int) := none
  gapErrorUm : Option Nat := none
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

/-- An uncertain comparison must never become a definite shortfall. -/
inductive Survey where
  | met | failed | review | missing
  deriving DecidableEq, Repr

def Survey.combine (xs : List Survey) : Survey :=
  if xs.isEmpty || xs.contains .missing then .missing
  else if xs.contains .failed then .failed
  else if xs.contains .review then .review else .met

def Survey.value : Survey → Option Nat
  | .met => some 1
  | .failed => some 0
  | _ => none

def Survey.check (b : Bool) : Survey := if b then .met else .failed

/-- Compare squared gradient magnitude against the square of the slope cap
    without taking a root or rounding the two component slopes. -/
def withinSlope (dx dy x y : Nat) : Bool :=
  48^2 * ((x * dy)^2 + (y * dx)^2) ≤ (dx * dy)^2

def Facet.grade (f : Facet) (e : Nat) : Survey :=
  if f.runXUm == 0 || f.runYUm == 0 then .missing
  else if withinSlope f.runXUm f.runYUm (f.riseXUm + e) (f.riseYUm + e) then .met
  else if withinSlope f.runXUm f.runYUm (f.riseXUm - e) (f.riseYUm - e) then .review
  else .failed

theorem slope_mono {dx dy x y u v : Nat} (hx : x ≤ u) (hy : y ≤ v)
    (ok : withinSlope dx dy u v = true) : withinSlope dx dy x y = true := by
  simp only [withinSlope, decide_eq_true_eq] at *
  exact Nat.le_trans (Nat.mul_le_mul_left _ (Nat.add_le_add
    (Nat.pow_le_pow_left (Nat.mul_le_mul_right dy hx) _)
    (Nat.pow_le_pow_left (Nat.mul_le_mul_right dx hy) _))) ok

theorem grade_sound (f : Facet) (e x y : Nat)
    (hx : x ≤ f.riseXUm + e) (hy : y ≤ f.riseYUm + e)
    (lx : f.riseXUm ≤ x + e) (ly : f.riseYUm ≤ y + e) :
    (f.grade e = .met → withinSlope f.runXUm f.runYUm x y = true) ∧
    (f.grade e = .failed → withinSlope f.runXUm f.runYUm x y = false) := by
  unfold Facet.grade
  split
  · simp
  split
  · rename_i h
    exact ⟨fun _ => slope_mono hx hy h, by simp⟩
  split
  · simp
  · rename_i h
    constructor
    · simp
    · intro _
      cases he : withinSlope f.runXUm f.runYUm x y
      · rfl
      · exact False.elim (h (slope_mono (by omega) (by omega) he))

def Surface.validGrid (s : Surface) : Bool :=
  s.gridConfirmed == some true && s.facets.any (fun fs =>
    !fs.isEmpty && fs.length % 2 == 0 && fs.all (fun f => f.runXUm > 0 && f.runYUm > 0))

def Surface.grade (s : Surface) : Survey :=
  match s.validGrid, s.facets, s.riseErrorUm with
  | true, some fs, some e => Survey.combine (fs.map (·.grade e))
  | _, _, _ => .missing

def Surface.finish (s : Surface) : Survey :=
  match s.nonCarpet, s.stable, s.firm, s.slipResistant with
  | some false, _, _, _ => .review
  | some true, some a, some b, some c => .check (a && b && c)
  | _, _, _, _ => .missing

def Slot.result (s : Slot) (si : Bool) (e : Nat) : Survey :=
  let cap := if si then 13000 else 12700
  let small := min s.alongUm s.acrossUm
  if small == 0 then .missing
  else if small > cap + e || s.alongUm > s.acrossUm + 2*e then .failed
  else if small + e ≤ cap && s.alongUm + 2*e ≤ s.acrossUm then .met
  else .review

def Surface.openings (s : Surface) (si : Bool) : Survey :=
  match s.openingsConfirmed, s.slots, s.slotErrorUm with
  | some true, some [], _ => .met
  | some true, some slots, some e => Survey.combine (slots.map (·.result si e))
  | _, _, _ => .missing

def Bay.both (b : Bay) (test : Surface → Survey) : Survey :=
  match b.stallSurface, b.aisleSurface with
  | some s, some a => Survey.combine [test s, test a]
  | _, _ => .missing

def Bay.level (b : Bay) : Survey :=
  match b.stallSurface, b.aisleSurface, b.seamOffsetsUm, b.seamErrorUm, b.noOtherSteps with
  | some s, some a, some xs, some e, some clear =>
    if !s.validGrid || !a.validGrid || xs.length < 2 then .missing
    else if !clear || xs.any (· > e) then .failed
    else if e == 0 then .met else .review
  | _, _, _, _, _ => .missing

/-- Twice the signed gap on the best separating axis, for each parked
    vehicle and required route strip. Negative means overlap on both axes. -/
def Bay.overhang (b : Bay) : Survey :=
  match b.parkingConfirmed, b.twiceGapsUm, b.gapErrorUm with
  | some true, some gaps, some e =>
    let bound : Int := 2 * (e : Int)
    Survey.combine (gaps.map fun g =>
      if g ≥ bound then .met else if g < -bound then .failed else .review)
  | _, _, _ => .missing

theorem combine_met {xs : List Survey} (ok : Survey.combine xs = .met) :
    xs ≠ [] ∧ ∀ x ∈ xs, x = .met := by
  unfold Survey.combine at ok
  split at ok
  · contradiction
  · rename_i complete
    split at ok
    · contradiction
    · rename_i noFailure
      split at ok
      · contradiction
      · rename_i noReview
        simp at complete noFailure noReview
        constructor
        · exact complete.1
        · intro x hx
          cases x with
          | met => rfl
          | review => exact False.elim (noReview hx)
          | missing => exact False.elim (complete.2 hx)
          | failed => exact False.elim (noFailure hx)

theorem slot_sound (s : Slot) (si : Bool) (e a b : Nat)
    (a₁ : a ≤ s.alongUm + e) (a₂ : s.alongUm ≤ a + e)
    (b₁ : b ≤ s.acrossUm + e) (b₂ : s.acrossUm ≤ b + e) :
    let cap := if si then 13000 else 12700
    (s.result si e = .met → min a b ≤ cap ∧ a ≤ b) ∧
    (s.result si e = .failed → ¬(min a b ≤ cap ∧ a ≤ b)) := by
  simp only [Slot.result, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
  generalize (if si then 13000 else 12700 : Nat) = cap
  split
  · simp
  split
  · simp
    omega
  split
  · simp
    omega
  · simp

theorem overhang_met (b : Bay) (ok : b.overhang = .met) :
    b.parkingConfirmed = some true ∧
    ∃ gaps e, b.twiceGapsUm = some gaps ∧ b.gapErrorUm = some e ∧ gaps ≠ [] ∧
      ∀ g ∈ gaps, 2 * (e : Int) ≤ g := by
  unfold Bay.overhang at ok
  split at ok
  · rename_i gaps e hc hg he
    have h := combine_met ok
    refine ⟨hc, gaps, e, hg, he, ?_, ?_⟩
    · intro empty
      simp [empty] at h
    · intro g mem
      have met := h.2 _ (List.mem_map_of_mem mem)
      split at met
      · assumption
      · split at met <;> contradiction
  · contradiction

end ADA
end Oregon.Building
