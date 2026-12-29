import Oregon.Building.Measurement

/-! DOJ 2010 ADA §§604.2–604.7 and 604.8.1.1, PDF pp. 165–170. One adult
    wheelchair water closet. Compartment size is distinct from fixture clearance.
    Readings and absolute errors use µm. The basis selects one published
    dimension set throughout. §§309, 309.4 and 609 require inspections.
    Where available, check the mounting survey against §§609.3–4 (pp. 185–186). -/
namespace Oregon.Building.AccessibleToilet
open Lean Equipment
open Garage (Reading)
open Measurement (Range)

inductive Check where
  | location | clearance | overlap | seat | sideBar | rearBar | flush | dispenser
  | compartmentWidth | compartmentDepth
  deriving DecidableEq

/-- The envelope encloses the straight gripping surface alone. -/
structure Mounting where
  topUm : Reading
  wallGapUm : Reading
  deriving FromJson, ToJson

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  /-- Excludes children's and ambulatory layouts. -/
  adultWheelchair : Option Bool := none
  /-- Includes residential, private-office, detention, recessed-fixture and
      required flush-valve conflict exceptions, or any alternate arrangement. -/
  exceptionOrAlternate : Option Bool := none
  unitBasis : Option String := none
  /-- §604.8.1.1: clear extents perpendicular to the side and rear walls.
      Do not reuse the §604.3.1 fixture clearance measurements. -/
  wheelchairCompartment : Option Bool := none
  mounting : Option String := none
  compartmentWidthUm : Option Reading := none
  compartmentDepthUm : Option Reading := none
  rearAndSideWalls : Option Bool := none
  sideApproach : Option Bool := none
  /-- From the adjacent side wall or partition. -/
  centerlineUm : Option Reading := none
  /-- Perpendicular to the side and rear boundaries respectively. -/
  clearanceWidthUm : Option Reading := none
  clearanceDepthUm : Option Reading := none
  /-- Inspection found only §604.3.2 permitted overlaps, or none. -/
  overlapAllowed : Option Bool := none
  seatTopUm : Option Reading := none
  sprungSeat : Option Bool := none
  /-- One straight bar on the nearest side wall, start measured from the rear. -/
  sideBarProvided : Option Bool := none
  sideBar609 : Option Bool := none
  sideBarMounting : Option Mounting := none
  sideBarStartUm : Option Reading := none
  sideBarLengthUm : Option Reading := none
  /-- One continuous rear bar. Spans start at the fixture centerline and
      run toward the side wall and transfer side respectively (Fig. 604.5.2). -/
  rearBarProvided : Option Bool := none
  rearBar609 : Option Bool := none
  rearBarMounting : Option Mounting := none
  rearWallSideUm : Option Reading := none
  rearOpenSideUm : Option Reading := none
  /-- "hand", "automatic" or a known nonqualifying "other". -/
  flushMode : Option String := none
  flushOpenSide : Option Bool := none
  flush309 : Option Bool := none
  dispenserProvided : Option Bool := none
  dispenser3094 : Option Bool := none
  /-- Forward from the fixture front to the dispenser centerline. -/
  dispenserOffsetUm : Option Reading := none
  outletHeightUm : Option Reading := none
  outletClearOfBars : Option Bool := none
  continuousUncontrolledFlow : Option Bool := none
  deriving FromJson, ToJson, Inhabited

inductive Basis where
  | us | si

def basis : String → Option Basis
  | "US" => some .us
  | "SI" => some .si
  | _ => none

def dimension (b : Basis) (inches mm : Nat) : Nat :=
  match b with
  | .us => inches * 25400
  | .si => mm * 1000

/-- Both errors may act in the same direction. -/
def total (x y : Reading) : Reading := ⟨x.value + y.value, x.error + y.error⟩

theorem total_bounds (x y : Reading) (a b : Nat)
    (ha : x.low ≤ a ∧ a ≤ x.high) (hb : y.low ≤ b ∧ b ≤ y.high) :
    (total x y).low ≤ a + b ∧ a + b ≤ (total x y).high := by
  simp only [total, Reading.low, Reading.high] at *
  omega

def depthLimit (b : Basis) : String → Option Nat
  | "wallHung" => some (dimension b 56 1420)
  | "floorMounted" => some (dimension b 59 1500)
  | _ => none

def comparisons (k : Check) (r : Record) (b : Basis) : Option (List (String × Range)) := do
  let d := dimension b
  match k with
  | .compartmentWidth =>
    return [("compartmentWidthUm", ⟨← r.compartmentWidthUm, "um", d 60 1525, none⟩)]
  | .compartmentDepth =>
    let limit ← depthLimit b (← r.mounting)
    return [("compartmentDepthUm", ⟨← r.compartmentDepthUm, "um", limit, none⟩)]
  | .location =>
    return [("centerlineUm", ⟨← r.centerlineUm, "um", d 16 405, some (d 18 455)⟩)]
  | .clearance =>
    return [("clearanceWidthUm", ⟨← r.clearanceWidthUm, "um", d 60 1525, none⟩),
            ("clearanceDepthUm", ⟨← r.clearanceDepthUm, "um", d 56 1420, none⟩)]
  | .seat =>
    return [("seatTopUm", ⟨← r.seatTopUm, "um", d 17 430, some (d 19 485)⟩)]
  | .sideBar =>
    if !(← r.sideBarProvided) then return []
    let start ← r.sideBarStartUm
    let length ← r.sideBarLengthUm
    return [("sideBarStartUm", ⟨start, "um", 0, some (d 12 305)⟩),
            ("sideBarLengthUm", ⟨length, "um", d 42 1065, none⟩),
            ("sideBarEndUm", ⟨total start length, "um", d 54 1370, none⟩)]
  | .rearBar =>
    if !(← r.rearBarProvided) then return []
    let wall ← r.rearWallSideUm
    let transfer ← r.rearOpenSideUm
    return [("rearWallSideUm", ⟨wall, "um", d 12 305, none⟩),
            ("rearOpenSideUm", ⟨transfer, "um", d 24 610, none⟩),
            ("rearBarLengthUm", ⟨total wall transfer, "um", d 36 915, none⟩)]
  | .dispenser =>
    if !(← r.dispenserProvided) then return []
    return [("dispenserOffsetUm", ⟨← r.dispenserOffsetUm, "um", d 7 180, some (d 9 230)⟩),
            ("outletHeightUm", ⟨← r.outletHeightUm, "um", d 15 380, some (d 48 1220)⟩)]
  | .overlap | .flush => return []

def facts (k : Check) (r : Record) : List (Option Bool × String) :=
  match k with
  | .location => [(r.rearAndSideWalls, "rear and side boundaries"), (r.sideApproach, "side approach")]
  | .clearance | .compartmentWidth | .compartmentDepth => []
  | .overlap => [(r.overlapAllowed, "clearance overlaps")]
  | .seat => [(r.sprungSeat.map (!·), "seat return")]
  | .sideBar =>
    if r.sideBarProvided == some true then [(r.sideBar609, "side bar inspection")]
    else [(r.sideBarProvided, "side bar installation")]
  | .rearBar =>
    if r.rearBarProvided == some true then [(r.rearBar609, "rear bar inspection")]
    else [(r.rearBarProvided, "rear bar installation")]
  | .flush =>
    match r.flushMode with
    | some "hand" => [(r.flushOpenSide, "control position"), (r.flush309, "hand operation")]
    | some "automatic" => [(r.flushOpenSide, "control position")]
    | some "other" => [(some false, "control type")]
    | _ => [(none, "control type")]
  | .dispenser =>
    if r.dispenserProvided == some true then
      [(r.dispenser3094, "dispenser operation"), (r.outletClearOfBars, "outlet position"),
       (r.continuousUncontrolledFlow, "paper flow")]
    else [(r.dispenserProvided, "dispenser installation")]

def dimensions (xs : List (String × Range)) : Finding :=
  if let some (label, _) := xs.find? (fun x => x.2.decideReading.value == some 0) then
    .failed ("The measured interval misses the limit for " ++ label ++ ".")
  else if xs.all (fun x => x.2.decideReading.value == some 1) then
    .met "The inspection and all measured intervals meet the selected requirements."
  else .review "Resolve measurement uncertainty at the selected limits."

theorem dimensions_sound (xs : List (String × Range)) (reason label : String) (x : Range)
    (met : dimensions xs = .met reason) (member : (label, x) ∈ xs)
    (n : Nat) (lo : x.reading.low ≤ n) (hi : n ≤ x.reading.high) :
    x.minimum ≤ n ∧ ∀ upper, x.maximum = some upper → n ≤ upper := by
  unfold dimensions at met
  split at met
  · contradiction
  split at met
  · rename_i h
    have good := List.all_eq_true.mp h (label, x) member
    cases hd : x.decideReading with
    | met _ => exact Measurement.interval_sound x _ hd n lo hi
    | _ => simp [hd, Finding.value] at good
  · contradiction

def mounting (k : Check) (r : Record) : Option Mounting :=
  match k with
  | .sideBar => r.sideBarMounting
  | .rearBar => r.rearBarMounting
  | _ => none

def wallGap : Basis → Nat
  | .us => 38100
  | .si => 38000

/-- A positive inspection independently establishes the fixed wall spacing.
    Require the design gap itself to match. A survey error is not a
    construction tolerance (§104.1.1). The whole height interval must fit. -/
def Mounting.consistent (m : Mounting) (b : Basis) : Bool :=
  m.wallGapUm.value == wallGap b &&
    dimension b 33 840 ≤ m.topUm.low && m.topUm.high ≤ dimension b 36 915

theorem Mounting.sound (m : Mounting) (b : Basis) (h : m.consistent b = true)
    (n : Nat) (lo : m.topUm.low ≤ n) (hi : n ≤ m.topUm.high) :
    m.wallGapUm.value = wallGap b ∧
    dimension b 33 840 ≤ n ∧ n ≤ dimension b 36 915 := by
  simp only [consistent, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h
  omega

def mountingConflict := "Reconcile the gripping surface height and wall gap with the §609.3–4 inspection."

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.adultWheelchair) then return .review "Review the fixture use and compartment type."
  if ← r.exceptionOrAlternate then return .review "Review the exception or alternate arrangement."
  let some b := basis (← r.unitBasis) | return .review "Select a published dimensional basis."
  if k == .compartmentWidth || k == .compartmentDepth then
    if !(← r.wheelchairCompartment) then return .review "Verify the wheelchair compartment type."
    if k == .compartmentDepth then
      if (depthLimit b (← r.mounting)).isNone then
        return .review "Confirm whether the toilet is wall hung or floor mounted."
  if k == .flush then
    if !["hand", "automatic", "other"].contains (← r.flushMode) then
      return .review "Identify the flush control type."
  let xs ← comparisons k r b
  let inspection ← assess "Inspection complete." (facts k r)
  if inspection.value == some 0 then return inspection
  let spans := dimensions xs
  if spans.value == some 0 then return spans
  if let some m := mounting k r then
    if !m.consistent b then
      return .review mountingConflict
  return spans

theorem unconfirmed (k : Check) (r : Record) (h : r.recordConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

def metrics (k : Check) (r : Record) : Json :=
  let b := r.unitBasis.bind basis
  let readings := b.bind (comparisons k r)
  let checks := (facts k r).map fun (v, label) => (label, toJson v)
  let survey := do
    let m ← mounting k r
    let units ← b
    return Json.mkObj [
      ("topUm", toJson m.topUm), ("wallGapUm", toJson m.wallGapUm),
      ("minimumTopUm", toJson (dimension units 33 840)),
      ("maximumTopUm", toJson (dimension units 36 915)),
      ("requiredGapUm", toJson (wallGap units)),
      ("consistent", toJson (m.consistent units))]
  Json.mkObj <| (survey.toList.map fun x => ("mountingSurvey", x)) ++ [
    ("unitBasis", toJson (b.map fun | .us => "US" | .si => "SI")),
    ("comparisons", toJson (readings.map fun xs => Json.mkObj (xs.map fun (label, x) => (label, toJson x)))),
    ("inspection", Json.mkObj checks)]

theorem missing_compartment_depth (r : Record) (b : Basis)
    (h : r.compartmentDepthUm = none ∨ r.mounting = none) :
    comparisons .compartmentDepth r b = none := by
  rcases h with h | h <;> simp [comparisons, h, Option.bind_eq_bind]

theorem compartment_depth_sound (r : Record) (reason : String)
    (met : evaluate .compartmentDepth r = some (.met reason)) :
    ∃ b kind limit x, r.wheelchairCompartment = some true ∧
      r.unitBasis.bind basis = some b ∧ r.mounting = some kind ∧
      depthLimit b kind = some limit ∧ r.compartmentDepthUm = some x ∧
      ∀ n, x.low ≤ n → n ≤ x.high → limit ≤ n := by
  simp [evaluate, guard, Option.bind_eq_some_iff, comparisons, facts, assess, mounting] at met
  obtain ⟨_, _, _, units, hu, met⟩ := met
  cases hb : basis units with
  | none => simp [hb] at met
  | some b =>
    simp [hb, Option.bind_eq_some_iff, Finding.value] at met
    obtain ⟨hc, kind, hk, met⟩ := met
    cases hl : depthLimit b kind with
    | none => simp [hl] at met
    | some limit =>
      cases hx : r.compartmentDepthUm with
      | none => simp [hk, hl, hx] at met
      | some x =>
        simp [hk, hl, hx] at met
        refine ⟨b, kind, limit, x, hc, by simp [hu, hb], hk, hl, rfl, ?_⟩
        intro n lo hi
        exact (dimensions_sound _ _ "compartmentDepthUm" ⟨x, "um", limit, none⟩
          met (by simp) n lo hi).1

theorem compartment_width_sound (r : Record) (reason : String)
    (met : evaluate .compartmentWidth r = some (.met reason)) :
    ∃ b x, r.wheelchairCompartment = some true ∧
      r.unitBasis.bind basis = some b ∧ r.compartmentWidthUm = some x ∧
      ∀ n, x.low ≤ n → n ≤ x.high → dimension b 60 1525 ≤ n := by
  simp [evaluate, guard, Option.bind_eq_some_iff, comparisons, facts, assess, mounting] at met
  obtain ⟨_, _, _, units, hu, met⟩ := met
  cases hb : basis units with
  | none => simp [hb] at met
  | some b =>
    cases hx : r.compartmentWidthUm with
    | none => simp [hb, hx, Option.bind_eq_some_iff] at met
    | some x =>
      simp [hb, hx, Option.bind_eq_some_iff, Finding.value] at met
      refine ⟨b, x, met.1, by simp [hu, hb], rfl, ?_⟩
      intro n lo hi
      exact (dimensions_sound _ _ "compartmentWidthUm" ⟨x, "um", dimension b 60 1525, none⟩
        met.2 (by simp) n lo hi).1

section Tests

private def tag (k : Check) (r : Record) : String :=
  match evaluate k r with
  | some (.met _) => "met"
  | some (.failed _) => "failed"
  | some (.review _) => "review"
  | some (.outside _) => "outside"
  | none => "unknown"

-- Correspond to the two occurrence records in ada-toilet.ifc.
private def inspected : Record where
  recordRef := some "PRIVATE-20"
  recordConfirmed := some true
  inventoryConfirmed := some true
  adultWheelchair := some true
  exceptionOrAlternate := some false
  unitBasis := some "US"
  rearAndSideWalls := some true
  sideApproach := some true
  centerlineUm := some ⟨430000,1000⟩
  clearanceWidthUm := some ⟨1530000,1000⟩
  clearanceDepthUm := some ⟨1450000,1000⟩
  overlapAllowed := some true
  seatTopUm := some ⟨450000,1000⟩
  sprungSeat := some false
  sideBarProvided := some true
  sideBar609 := some true
  sideBarStartUm := some ⟨290000,1000⟩
  sideBarLengthUm := some ⟨1100000,1000⟩
  rearBarProvided := some true
  rearBar609 := some true
  rearWallSideUm := some ⟨320000,1000⟩
  rearOpenSideUm := some ⟨620000,1000⟩
  flushMode := some "hand"
  flushOpenSide := some true
  flush309 := some true
  dispenserProvided := some true
  dispenser3094 := some true
  dispenserOffsetUm := some ⟨200000,1000⟩
  outletHeightUm := some ⟨600000,1000⟩
  outletClearOfBars := some true
  continuousUncontrolledFlow := some true

private def si : Record := { inspected with unitBasis := some "SI" }

#guard tag .sideBar { inspected with sideBarMounting := some ⟨⟨838200,0⟩,⟨38100,0⟩⟩ } == "met"
#guard tag .sideBar { inspected with sideBarMounting := some ⟨⟨838200,1⟩,⟨38100,0⟩⟩ } == "review"
#guard tag .rearBar { inspected with rearBarMounting := some ⟨⟨914400,0⟩,⟨38000,99⟩⟩ } == "review"
#guard tag .rearBar { inspected with rearBarMounting := some ⟨⟨914400,0⟩,⟨38000,100⟩⟩ } == "review"
#guard tag .rearBar { si with rearBarMounting := some ⟨⟨915000,0⟩,⟨38000,0⟩⟩ } == "met"
#guard tag .rearBar { si with rearBarMounting := some ⟨⟨915001,0⟩,⟨38000,0⟩⟩ } == "review"
#guard tag .sideBar { inspected with sideBarMounting := some ⟨⟨880000,0⟩,⟨200000,170000⟩⟩ } == "review"
#guard tag .sideBar { inspected with sideBarLengthUm := some ⟨800000,0⟩,
                                     sideBarMounting := some ⟨⟨200000,0⟩,⟨0,0⟩⟩ } == "failed"
#guard tag .rearBar { si with rearBar609 := none, rearBarMounting := some ⟨⟨840000,0⟩,⟨38000,0⟩⟩ } == "unknown"

private def compartment : Record := { inspected with
  wheelchairCompartment := some true, mounting := some "wallHung",
  compartmentWidthUm := some ⟨1524000,0⟩, compartmentDepthUm := some ⟨1422400,0⟩ }

#guard tag .compartmentWidth compartment == "met"
#guard tag .compartmentWidth { compartment with mounting := none } == "met"
#guard tag .compartmentDepth compartment == "met"
#guard tag .compartmentDepth { compartment with mounting := none } == "unknown"
#guard tag .compartmentDepth { compartment with mounting := some "unknown" } == "review"
#guard tag .compartmentDepth { compartment with mounting := some "floorMounted" } == "failed"
#guard tag .compartmentDepth { compartment with wheelchairCompartment := some false } == "review"
#guard tag .compartmentDepth { compartment with compartmentDepthUm := some ⟨1422400,1⟩ } == "review"
#guard tag .compartmentWidth { compartment with unitBasis := some "SI" } == "failed"
#guard tag .compartmentWidth inspected == "unknown"
#guard tag .compartmentDepth inspected == "unknown"

private def deficient : Record :=
  { si with recordRef := some "PRIVATE-30", centerlineUm := some ⟨480000,1000⟩,
            clearanceWidthUm := some ⟨1500000,1000⟩, overlapAllowed := some false,
            seatTopUm := some ⟨500000,1000⟩, sideBarLengthUm := some ⟨1070000,1000⟩,
            rearOpenSideUm := some ⟨600000,1000⟩, flushOpenSide := some false,
            dispenserOffsetUm := some ⟨240000,1000⟩ }

#guard [Check.location, .clearance, .overlap, .seat, .sideBar, .rearBar, .flush, .dispenser].all fun k =>
  tag k inspected == "met" && tag k si == "met" && tag k deficient == "failed" &&
  tag k { inspected with recordRef := some "   " } == "unknown" &&
  tag k { inspected with recordConfirmed := some false } == "unknown" &&
  tag k { inspected with inventoryConfirmed := none } == "unknown" &&
  tag k { inspected with unitBasis := none } == "unknown" &&
  tag k { inspected with unitBasis := some "metric" } == "review" &&
  tag k { deficient with adultWheelchair := some false } == "review" &&
  tag k { deficient with exceptionOrAlternate := some true } == "review" &&
  tag k { inspected with exceptionOrAlternate := none } == "unknown"

#guard tag .location { inspected with centerlineUm := some ⟨406400,0⟩ } == "met"
#guard tag .location { inspected with centerlineUm := some ⟨406400,1⟩ } == "review"
#guard tag .location { inspected with centerlineUm := some ⟨457200,0⟩ } == "met"
#guard tag .location { si with centerlineUm := some ⟨457200,0⟩ } == "failed"
#guard tag .location { si with centerlineUm := some ⟨430000,25000⟩ } == "met"
#guard tag .location { si with rearAndSideWalls := some false } == "failed"
#guard tag .location { si with sideApproach := none } == "unknown"
#guard tag .clearance { inspected with clearanceWidthUm := some ⟨1524000,0⟩,
                                       clearanceDepthUm := some ⟨1422400,0⟩ } == "met"
#guard tag .clearance { si with clearanceWidthUm := some ⟨1524000,0⟩ } == "failed"
#guard tag .clearance { si with clearanceDepthUm := some ⟨1420000,1⟩ } == "review"
#guard tag .clearance { si with clearanceWidthUm := some ⟨1525000,1⟩,
                                clearanceDepthUm := some ⟨1419999,0⟩ } == "failed"
#guard tag .overlap { si with overlapAllowed := none } == "unknown"
#guard tag .seat { inspected with seatTopUm := some ⟨457200,25400⟩ } == "met"
#guard tag .seat { inspected with seatTopUm := some ⟨482600,1⟩ } == "review"
#guard tag .seat { si with seatTopUm := some ⟨457500,27500⟩ } == "met"
#guard tag .seat { si with sprungSeat := some true } == "failed"

-- A sufficient length alone cannot establish reach from the rear wall.
#guard tag .sideBar { inspected with sideBarStartUm := some ⟨304800,0⟩,
                                     sideBarLengthUm := some ⟨1066800,0⟩ } == "met"
#guard tag .sideBar { inspected with sideBarStartUm := some ⟨304801,0⟩ } == "failed"
#guard tag .sideBar { si with sideBarStartUm := some ⟨305000,0⟩,
                              sideBarLengthUm := some ⟨1065000,0⟩ } == "met"
#guard tag .sideBar { si with sideBarStartUm := some ⟨300000,1000⟩,
                              sideBarLengthUm := some ⟨1071000,1000⟩ } == "review"
#guard tag .sideBar { si with sideBarProvided := some false, sideBarLengthUm := none,
                              sideBar609 := none } == "failed"
#guard tag .sideBar { si with sideBar609 := some false } == "failed"
#guard tag .rearBar { inspected with rearWallSideUm := some ⟨304800,0⟩,
                                     rearOpenSideUm := some ⟨609600,0⟩ } == "met"
#guard tag .rearBar { si with rearWallSideUm := some ⟨305000,1⟩ } == "review"
#guard tag .rearBar { si with rearOpenSideUm := some ⟨609600,0⟩ } == "failed"
#guard tag .rearBar { si with rearBarProvided := some false, rearWallSideUm := none } == "failed"
#guard tag .rearBar { si with rearBar609 := none } == "unknown"

#guard tag .flush { si with flushMode := some "automatic", flush309 := none } == "met"
#guard tag .flush { deficient with flushMode := some "automatic" } == "failed"
#guard tag .flush { si with flush309 := none } == "unknown"
#guard tag .flush { si with flush309 := some false } == "failed"
#guard tag .flush { si with flushMode := some "other" } == "failed"
#guard tag .flush { si with flushMode := some "unspecified" } == "review"
#guard tag .dispenser { inspected with dispenserOffsetUm := some ⟨203200,25400⟩,
                                       outletHeightUm := some ⟨800100,419100⟩ } == "met"
#guard tag .dispenser { si with dispenserOffsetUm := some ⟨205000,25000⟩,
                                outletHeightUm := some ⟨800000,420000⟩ } == "met"
#guard tag .dispenser { si with dispenserOffsetUm := some ⟨180000,1⟩ } == "review"
#guard tag .dispenser { si with outletHeightUm := some ⟨1220001,0⟩ } == "failed"
#guard tag .dispenser { si with dispenserProvided := some false, dispenserOffsetUm := none } == "failed"
#guard tag .dispenser { si with outletClearOfBars := some false } == "failed"
#guard tag .dispenser { si with continuousUncontrolledFlow := some false } == "failed"
#guard tag .dispenser { si with dispenser3094 := none } == "unknown"

#guard (fromJson? (α := Record) (toJson inspected)).toOption.map (tag .seat) == some "met"
#guard (metrics .flush { si with recordRef := some "secret", flushMode := some "secret",
                                 unitBasis := some "secret" }).compress ==
  "{\"comparisons\":null,\"inspection\":{\"control type\":null},\"unitBasis\":null}"

end Tests

end Oregon.Building.AccessibleToilet
