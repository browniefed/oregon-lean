import Lean

/-! 2025 OMSC §§304.5–304.5.3. Local checks only. No inference about
ventilation performance, appliance listing or engineered adequacy. -/
namespace Oregon.Building.Hydrogen
open Lean

structure Opening where
  shortUm : Option Nat := none
  extentUm : Option Nat := none
  grossUm2 : Option Nat := none
  netUm2 : Option Nat := none
  ratingRef : Option String := none
  screen : Option String := none
  designAndAreaUnknown : Option Bool := none
  fixedOpen : Option Bool := none
  permanent : Option Bool := none
  outdoors : Option Bool := none
  deriving FromJson, ToJson, Inhabited

structure Survey where
  facility : Option String := none
  operation : Option String := none
  method : Option String := none
  floorUm2 : Option Nat := none
  floorErrorUm2 : Option Nat := none
  volumeUm3 : Option Nat := none
  volumeErrorUm3 : Option Nat := none
  ratings : Option (List Nat) := none
  ratingsRef : Option String := none
  outputError : Option Nat := none
  high : Option Opening := none
  low : Option Opening := none
  sameExteriorWall : Option Bool := none
  dimensionErrorUm : Option Nat := none
  areaErrorUm2 : Option Nat := none
  ignitionTopsUm : Option (List Nat) := none
  ceilingUm : Option Nat := none
  outletBottomsUm : Option (List Nat) := none
  ignitionErrorUm : Option Nat := none
  approved : Option Bool := none
  approvalRef : Option String := none
  deriving FromJson, ToJson, Inhabited

def documented (ref : Option String) : Bool :=
  ref.any fun r => !r.trimAscii.isEmpty

def foot := 304800
def maxFloor (si : Bool) := if si then 79 * 10^12 else 850 * foot^2
def band (si : Bool) := if si then 305000 else foot
def shortest (si : Bool) := if si then 76000 else 76200
def divisor (si : Bool) := if si then 610000000 else 2000 * foot

/-- Round a required area up to a whole square micrometre. -/
def required (si : Bool) (volume : Nat) := (volume + (divisor si - 1)) / divisor si

/-- Microlitres per second in SI or millionths of one standard cubic foot
per minute in customary units. The two published ratios differ. -/
def output (si : Bool) (area : Nat) :=
  if si then area * 1890000 / (23 * 10^12)
  else area * 4000000 / (250 * foot^2)

/-- A documented specific value has priority. Fallback fractions apply
only when both design and net free area are confirmed unknown. -/
def net (o : Opening) : Option Nat := do
  let gross ← o.grossUm2
  guard (gross > 0)
  if let some n := o.netUm2 then
    guard (documented o.ratingRef && n ≤ gross && o.designAndAreaUnknown != some true)
    return n
  guard o.ratingRef.isNone
  if o.screen == some "bare" then return gross
  guard (o.designAndAreaUnknown == some true)
  match o.screen with
  | some "woodLouver" => return gross / 4
  | some "metalLouver" | some "metalGrille" => return 3 * gross / 4
  | _ => none

def fractional (o : Opening) : Nat :=
  if o.netUm2.isSome || o.screen == some "bare" || o.grossUm2.getD 0 % 4 == 0 then 0 else 1

/-- Bound motion of a monotone integer threshold in either direction. -/
def spread (fn : Nat → Nat) (x e : Nat) :=
  max (fn x - fn (x - e)) (fn (x + e) - fn x)

theorem spread_bounds (fn : Nat → Nat) (mono : ∀ a b, a ≤ b → fn a ≤ fn b)
    (x e y : Nat) (lo : x ≤ y + e) (hi : y ≤ x + e) :
    fn x ≤ fn y + spread fn x e ∧ fn y ≤ fn x + spread fn x e := by
  have := mono (x-e) y (by omega)
  have := mono y (x+e) hi
  unfold spread
  omega

def qualifies (o : Opening) : Option Bool := do
  let permanent ← o.permanent
  let outdoors ← o.outdoors
  let fixed ← if o.screen == some "bare" then some true else o.fixedOpen
  return permanent && outdoors && fixed

def pair (s : Survey) : Option Nat := do
  let wall ← s.sameExteriorWall
  let h ← qualifies (← s.high)
  let l ← qualifies (← s.low)
  return (wall && h && l).toNat

def limitingArea (s : Survey) : Option Nat := do
  return min (← net (← s.high)) (← net (← s.low))

def ignitionDatum (s : Survey) : Option Nat :=
  if s.method == some "natural" then s.ceilingUm else s.outletBottomsUm.bind List.min?

def ignitionLimit (s : Survey) (si : Bool) : Nat :=
  (ignitionDatum s).getD 0 - (if s.method == some "natural" then band si else 0) - 1

theorem sufficient_area (si : Bool) (v a : Nat) :
    required si v ≤ a ↔ v ≤ a * divisor si := by
  cases si <;> simp [required, divisor, foot] <;> omega

theorem rated_output (si : Bool) (a r : Nat) :
    r ≤ output si a ↔ if si then r * (23 * 10^12) ≤ a * 1890000
      else r * (250 * foot^2) ≤ a * 4000000 := by
  cases si <;> simp [output, foot] <;> omega

theorem both_openings (si : Bool) (v hi lo e : Nat)
    (ok : required si v + e ≤ min hi lo) :
    v ≤ (hi - e) * divisor si ∧ v ≤ (lo - e) * divisor si := by
  rw [← sufficient_area, ← sufficient_area]
  omega

theorem below_each_outlet (sources outlets : List Nat) (top bottom err : Nat)
    (hs : sources.max? = some top) (ho : outlets.min? = some bottom)
    (ok : top + err < bottom) :
    ∀ a ∈ sources, ∀ b ∈ outlets, a + err < b := by
  intro a ha b hb
  have h : a ≤ sources.max?.getD 0 := List.le_max?_getD_of_mem ha
  have k : outlets.min?.getD 0 ≤ b := List.min?_getD_le_of_mem hb
  rw [hs] at h
  rw [ho] at k
  simp at h k
  omega

end Oregon.Building.Hydrogen
