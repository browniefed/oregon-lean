import Oregon.Building.Measurement

/-! 2026 OPSC §402.5, fixture setting. One record describes one water closet,
    bidet, lavatory or urinal and its nearest surveyed surroundings.
    US and SI are the two printed pairs. Never infer a legal basis from IFC units.
    Level, alignment and accessible-fixture locations are reviewed elsewhere.
    A paper dispenser or grab bar never produces a deficiency by itself. -/
namespace Oregon.Building.FixtureSetting
open Lean Equipment
open Garage (Reading)
open Measurement (Range)

inductive Check where
  | side | front | spacing
  deriving DecidableEq

inductive Kind where
  | waterCloset | bidet | lavatory | urinal
  deriving DecidableEq

def Kind.parse : String → Option Kind
  | "waterCloset" => some .waterCloset
  | "bidet" => some .bidet
  | "lavatory" => some .lavatory
  | "urinal" => some .urinal
  | _ => none

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  /-- Every wall, partition, obstruction and fixture near this one is recorded. -/
  inventoryConfirmed : Option Bool := none
  basis : Option String := none
  /-- `waterCloset`, `bidet`, `lavatory`, `urinal` or `other`. -/
  fixture : Option String := none
  dwelling : Option Bool := none
  occupancyConfirmed : Option Bool := none
  /-- Side and spacing readings start at the verified fixture center. -/
  centerConfirmed : Option Bool := none
  /-- Each supplied reading is the smallest such distance for this fixture. -/
  nearestConfirmed : Option Bool := none
  /-- `wall`, `partition`, `obstruction`, `paperDispenser` or `grabBar`. -/
  sideTarget : Option String := none
  sideUm : Option Reading := none
  frontEdgeConfirmed : Option Bool := none
  frontUm : Option Reading := none
  hasNeighbor : Option Bool := none
  /-- Type of the nearest neighboring fixture, as for `fixture`. -/
  neighbor : Option String := none
  spacingUm : Option Reading := none
  deriving FromJson, ToJson, Inhabited

/-- Minimums in micrometers. Only the front space at a water closet or bidet
    depends on the dwelling classification. -/
def minimum (k : Check) (us dwelling : Bool) (f : Kind) : Option Nat :=
  let wide := if us then 609600 else 610000
  match k, f with
  | .side, .waterCloset | .side, .bidet => some 381000
  | .side, .urinal => some (if us then 304800 else 305000)
  | .spacing, .waterCloset | .spacing, .bidet => some 762000
  | .spacing, .urinal => some wide
  | .front, .waterCloset | .front, .bidet => some (if dwelling then 533400 else wide)
  | .front, .lavatory => some wide
  | _, _ => none

/-- Whether a limit governs the recorded target. `unclear` can confirm
    compliance but can never establish a deficiency. -/
inductive Applies where
  | yes | unclear | no
  deriving DecidableEq

def sideApplies (f : Kind) : String → Option Applies
  | "wall" | "partition" => some .yes
  | "obstruction" => some (if f == .urinal then .unclear else .yes)
  | "paperDispenser" | "grabBar" => some .unclear
  | _ => none

def similar (f : Kind) (neighbor : String) : Option Applies :=
  if neighbor == "other" then some (if f == .urinal then .unclear else .no)
  else do
    let n ← Kind.parse neighbor
    if n == f then return .yes
    if f == .urinal then return .unclear
    return if n == .lavatory then .no else .unclear

def usBasis : String → Option Bool
  | "US" => some true
  | "SI" => some false
  | _ => none

def positive (x : Option Reading) : Option Reading := do
  let reading ← x
  guard (reading.value > 0)
  return reading

inductive Scope where
  | excluded (reason : String)
  | compare (certain : Bool) (x : Range)

def scope (k : Check) (r : Record) : Option Scope := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  let fixture ← r.fixture
  if fixture == "other" then return .excluded "The fixture type is outside this screen."
  let f ← Kind.parse fixture
  if (minimum k true false f).isNone then
    return .excluded "This check sets no limit for the fixture type."
  let us ← usBasis (← r.basis)
  let dwelling ← if k == .front && (f == .waterCloset || f == .bidet) then
      (do guard (r.occupancyConfirmed == some true); r.dwelling) else some false
  let least ← minimum k us dwelling f
  guard (r.nearestConfirmed == some true)
  match k with
  | .side =>
    guard (r.centerConfirmed == some true)
    let applies ← sideApplies f (← r.sideTarget)
    return .compare (applies == .yes) ⟨← positive r.sideUm, "um", least, none⟩
  | .front =>
    guard (r.frontEdgeConfirmed == some true)
    return .compare true ⟨← r.frontUm, "um", least, none⟩
  | .spacing =>
    if !(← r.hasNeighbor) then return .excluded "No neighboring fixture is recorded."
    guard (r.centerConfirmed == some true)
    let applies ← similar f (← r.neighbor)
    if applies == .no then return .excluded "The nearest neighbor is not a similar fixture."
    return .compare (applies == .yes) ⟨← positive r.spacingUm, "um", least, none⟩

def settle (certain : Bool) (x : Range) : Finding :=
  match x.decideReading with
  | .failed reason =>
    if certain then .failed reason
    else .review "Confirm that the limit governs the recorded target before treating the shortfall as a deficiency."
  | other => other

def evaluate (k : Check) (r : Record) : Option Finding :=
  (scope k r).map fun
    | .excluded reason => .outside reason
    | .compare certain x => settle certain x

/-- Numbers and the fixed unit label only. No record text is echoed. -/
def metrics (k : Check) (r : Record) : Json :=
  match scope k r with
  | some (.compare _ x) => Json.mkObj [("comparison", toJson x)]
  | _ => Json.mkObj []

/-! Soundness. -/

theorem settle_met (certain : Bool) (x : Range) (reason : String)
    (h : settle certain x = .met reason) : x.decideReading = .met reason := by
  unfold settle at h
  split at h
  · split at h <;> contradiction
  · exact h

theorem settle_failed (certain : Bool) (x : Range) (reason : String)
    (h : settle certain x = .failed reason) : certain = true ∧ x.decideReading = .failed reason := by
  unfold settle at h
  split at h
  · split at h
    · rename_i eq c
      injection h with h
      exact ⟨c, h ▸ eq⟩
    · contradiction
  · rename_i ne
    exact absurd h (ne reason)

/-- A met finding covers every value within the measurement interval. -/
theorem met_sound (k : Check) (r : Record) (reason : String)
    (h : evaluate k r = some (.met reason)) :
    ∃ certain x, scope k r = some (.compare certain x) ∧
      ∀ n, x.reading.low ≤ n → n ≤ x.reading.high → x.minimum ≤ n := by
  unfold evaluate at h
  cases hs : scope k r with
  | none => simp [hs] at h
  | some s =>
    cases s with
    | excluded why => simp [hs] at h
    | compare certain x =>
      simp [hs] at h
      exact ⟨certain, x, rfl, fun n hl hh =>
        (Measurement.interval_sound x reason (settle_met certain x reason h) n hl hh).1⟩

/-- A deficiency needs a governing limit and an interval entirely below it. -/
theorem failed_sound (k : Check) (r : Record) (reason : String)
    (h : evaluate k r = some (.failed reason)) :
    ∃ x, scope k r = some (.compare true x) ∧ x.decideReading = .failed reason := by
  unfold evaluate at h
  cases hs : scope k r with
  | none => simp [hs] at h
  | some s =>
    cases s with
    | excluded why => simp [hs] at h
    | compare certain x =>
      simp [hs] at h
      obtain ⟨c, d⟩ := settle_failed certain x reason h
      exact ⟨x, c ▸ rfl, d⟩

theorem minimum_floor (k : Check) (us dwelling : Bool) (f : Kind) (m : Nat)
    (h : minimum k us dwelling f = some m) : 304800 ≤ m := by
  cases k <;> cases us <;> cases dwelling <;> cases f <;> simp [minimum] at h <;> omega

/-- The SI pair never undercuts the US pair. -/
theorem si_covers_us (k : Check) (dwelling : Bool) (f : Kind) (a b : Nat)
    (ha : minimum k true dwelling f = some a) (hb : minimum k false dwelling f = some b) :
    a ≤ b := by
  cases k <;> cases dwelling <;> cases f <;> simp [minimum] at ha hb <;> omega

theorem dwelling_only_front (k : Check) (us : Bool) (f : Kind) (h : k ≠ .front) :
    minimum k us true f = minimum k us false f := by
  cases k <;> cases f <;> first | rfl | contradiction

theorem dwelling_never_lavatory (k : Check) (us : Bool) :
    minimum k us true .lavatory = minimum k us false .lavatory := by
  cases k <;> rfl

/-! Tests. -/
private def base : Record where
  recordRef := some "A-401"
  recordConfirmed := some true
  inventoryConfirmed := some true
  basis := some "US"
  fixture := some "waterCloset"
  dwelling := some false
  occupancyConfirmed := some true
  centerConfirmed := some true
  nearestConfirmed := some true
  sideTarget := some "wall"
  sideUm := some ⟨400000,2000⟩
  frontEdgeConfirmed := some true
  frontUm := some ⟨650000,2000⟩
  hasNeighbor := some true
  neighbor := some "waterCloset"
  spacingUm := some ⟨800000,2000⟩

private def urinal : Record := { base with fixture := some "urinal", neighbor := some "urinal" }
private def lav : Record := { base with fixture := some "lavatory", neighbor := some "lavatory" }
private def si : Record := { base with basis := some "SI" }

private def value (k : Check) (r : Record) := (evaluate k r).bind (·.value)
private def isReview : Option Finding → Bool | some (.review _) => true | _ => false
private def isOutside : Option Finding → Bool | some (.outside _) => true | _ => false

-- Side: exact boundary, uncertainty and each fixture type.
#guard value .side base == some 1
#guard value .side { base with sideUm := some ⟨381000,0⟩ } == some 1
#guard isReview (evaluate .side { base with sideUm := some ⟨381000,1⟩ })
#guard value .side { base with sideUm := some ⟨380999,0⟩ } == some 0
#guard value .side { base with sideUm := some ⟨379000,1999⟩ } == some 0
#guard isReview (evaluate .side { base with sideUm := some ⟨379000,2000⟩ })
#guard value .side { base with fixture := some "bidet", sideUm := some ⟨380999,0⟩ } == some 0
#guard value .side { base with sideTarget := some "obstruction", sideUm := some ⟨380999,0⟩ } == some 0
#guard value .side { urinal with sideUm := some ⟨304800,0⟩ } == some 1
#guard value .side { urinal with sideUm := some ⟨304799,0⟩ } == some 0
#guard value .side { urinal with basis := some "SI", sideUm := some ⟨304800,0⟩ } == some 0
#guard value .side { urinal with basis := some "SI", sideUm := some ⟨305000,0⟩ } == some 1
#guard value .side { urinal with sideTarget := some "partition", sideUm := some ⟨304799,0⟩ } == some 0
#guard isOutside (evaluate .side lav)
-- Dispensers and grab bars can confirm compliance but never a deficiency.
#guard value .side { base with sideTarget := some "grabBar" } == some 1
#guard isReview (evaluate .side { base with sideTarget := some "grabBar", sideUm := some ⟨200000,0⟩ })
#guard isReview (evaluate .side { base with sideTarget := some "paperDispenser", sideUm := some ⟨200000,0⟩ })
#guard isReview (evaluate .side { urinal with sideTarget := some "obstruction", sideUm := some ⟨200000,0⟩ })
#guard value .side { urinal with sideTarget := some "obstruction" } == some 1
-- Front: general and dwelling limits in both unit pairs.
#guard value .front base == some 1
-- A flush obstruction is a measured zero, distinct from a missing reading.
#guard value .front { base with frontUm := some ⟨0,1000⟩ } == some 0
#guard value .front { base with frontUm := some ⟨609600,0⟩ } == some 1
#guard value .front { base with frontUm := some ⟨609599,0⟩ } == some 0
#guard value .front { si with frontUm := some ⟨609600,0⟩ } == some 0
#guard value .front { si with frontUm := some ⟨610000,0⟩ } == some 1
#guard value .front { base with dwelling := some true, frontUm := some ⟨533400,0⟩ } == some 1
#guard value .front { base with dwelling := some true, frontUm := some ⟨533399,0⟩ } == some 0
#guard isReview (evaluate .front { base with dwelling := some true, frontUm := some ⟨533400,1⟩ })
#guard value .front { si with dwelling := some true, frontUm := some ⟨533400,0⟩ } == some 1
#guard value .front { base with fixture := some "bidet", dwelling := some true, frontUm := some ⟨533400,0⟩ } == some 1
#guard value .front { base with fixture := some "bidet", frontUm := some ⟨533400,0⟩ } == some 0
#guard value .front { lav with dwelling := some true, frontUm := some ⟨533400,0⟩ } == some 0
#guard value .front { lav with dwelling := none, occupancyConfirmed := none } == some 1
#guard isOutside (evaluate .front urinal)
-- Spacing: similar fixtures, uncertain similarity and unrelated neighbors.
#guard value .spacing base == some 1
#guard value .spacing { base with spacingUm := some ⟨762000,0⟩ } == some 1
#guard value .spacing { base with spacingUm := some ⟨761999,0⟩ } == some 0
#guard isReview (evaluate .spacing { base with spacingUm := some ⟨762000,1⟩ })
#guard value .spacing { si with spacingUm := some ⟨761999,0⟩ } == some 0
#guard value .spacing { urinal with spacingUm := some ⟨609600,0⟩ } == some 1
#guard value .spacing { urinal with spacingUm := some ⟨609599,0⟩ } == some 0
#guard value .spacing { urinal with basis := some "SI", spacingUm := some ⟨609600,0⟩ } == some 0
#guard value .spacing { urinal with basis := some "SI", spacingUm := some ⟨610000,0⟩ } == some 1
#guard isReview (evaluate .spacing { base with neighbor := some "bidet", spacingUm := some ⟨500000,0⟩ })
#guard value .spacing { base with neighbor := some "bidet" } == some 1
#guard isReview (evaluate .spacing { base with neighbor := some "urinal", spacingUm := some ⟨500000,0⟩ })
#guard isReview (evaluate .spacing { urinal with neighbor := some "lavatory", spacingUm := some ⟨500000,0⟩ })
#guard isReview (evaluate .spacing { urinal with neighbor := some "other", spacingUm := some ⟨500000,0⟩ })
#guard isOutside (evaluate .spacing { base with neighbor := some "lavatory", spacingUm := some ⟨500000,0⟩ })
#guard isOutside (evaluate .spacing { base with neighbor := some "other", spacingUm := some ⟨500000,0⟩ })
#guard isOutside (evaluate .spacing { base with hasNeighbor := some false, neighbor := none, spacingUm := none })
#guard isOutside (evaluate .spacing lav)
-- Type exclusions never depend on the unit basis or measurements.
#guard isOutside (evaluate .side { base with fixture := some "other", basis := none, sideUm := none })
#guard isOutside (evaluate .front { urinal with basis := none, frontUm := none })
-- Missing or unrecognized evidence gives no finding.
#guard (evaluate .side { base with recordRef := some "  " }).isNone
#guard (evaluate .side { base with recordConfirmed := some false }).isNone
#guard (evaluate .side { base with inventoryConfirmed := none }).isNone
#guard (evaluate .side { base with fixture := none }).isNone
#guard (evaluate .side { base with fixture := some "toilet" }).isNone
#guard (evaluate .side { base with basis := none }).isNone
#guard (evaluate .side { base with basis := some "metric" }).isNone
#guard (evaluate .side { base with centerConfirmed := none }).isNone
#guard (evaluate .side { base with nearestConfirmed := some false }).isNone
#guard (evaluate .side { base with sideTarget := none }).isNone
#guard (evaluate .side { base with sideTarget := some "vanity" }).isNone
#guard (evaluate .side { base with sideUm := none }).isNone
#guard (evaluate .side { base with sideUm := some ⟨0,0⟩ }).isNone
#guard (evaluate .front { base with dwelling := none }).isNone
#guard (evaluate .front { base with occupancyConfirmed := none }).isNone
#guard (evaluate .front { base with frontEdgeConfirmed := none }).isNone
#guard (evaluate .front { base with frontUm := none }).isNone
#guard (evaluate .spacing { base with hasNeighbor := none }).isNone
#guard (evaluate .spacing { base with neighbor := none }).isNone
#guard (evaluate .spacing { base with neighbor := some "sink" }).isNone
#guard (evaluate .spacing { base with spacingUm := none }).isNone
-- An error wider than the value truncates the lower bound to zero.
#guard isReview (evaluate .side { base with sideUm := some ⟨400000,500000⟩ })
-- Metrics appear only for numeric comparisons and carry no record text.
#guard (metrics .side base).compress ==
  "{\"comparison\":{\"maximum\":null,\"minimum\":381000,\"reading\":{\"error\":2000,\"value\":400000},\"unit\":\"um\"}}"
#guard (metrics .front { base with dwelling := some true }).compress ==
  "{\"comparison\":{\"maximum\":null,\"minimum\":533400,\"reading\":{\"error\":2000,\"value\":650000},\"unit\":\"um\"}}"
#guard (metrics .side lav).compress == "{}"
#guard (metrics .spacing { base with hasNeighbor := some false }).compress == "{}"
#guard (metrics .side { base with basis := none }).compress == "{}"
#guard (toJson base).compress.length > 0 && (fromJson? (toJson base) : Except String Record).isOk

end Oregon.Building.FixtureSetting
