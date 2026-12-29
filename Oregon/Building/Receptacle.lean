import Oregon.Building.Measurement

/-! Selected 2026 OESC dwelling receptacle conditions. BCD Table 1-E, pages 1 and 6.
    Each published limit carries a metric and a customary value that differ slightly. A reading
    is decided only where both values agree, and is otherwise returned for review.
    The replacement equipment check screens the Oregon allowance alone and never the parent rule. -/
namespace Oregon.Building.Receptacle
open Lean Equipment
open Garage (Reading)

inductive Check where
  | alcove | hallway
  | outdoor | height
  | hvac
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  subject : Option String := none
  dwellingUnit : Option Bool := none
  adjoins : Option String := none
  returnsToCommonWall : Option Bool := none
  alcoveDepthUm : Option Reading := none
  alcoveLengthUm : Option Reading := none
  alcoveReceptacle : Option Bool := none
  /-- The required hallway outlets are satisfied without counting any alcove outlet. -/
  hallwayIndependent : Option Bool := none
  space : Option String := none
  gapUm : Option Reading := none
  grade : Option String := none
  areaMm2 : Option Reading := none
  /-- Outside face of the wall to the outside face of the outer framing member. -/
  projectionUm : Option Reading := none
  accessibleReceptacle : Option Bool := none
  receptacleHeightUm : Option Reading := none
  replacingExisting : Option Bool := none
  relianceOnExisting : Option Bool := none
  existingReceptacle : Option Bool := none
  sameLevel : Option Bool := none
  distanceUm : Option Reading := none
  deriving FromJson, ToJson, Inhabited

/-- Upper limit under both published unit values. `none` marks a reading the two disagree on. -/
def within (x : Reading) (us si : Nat) : Option Bool :=
  if x.high ≤ min us si then some true
  else if max us si < x.low then some false
  else none

/-- Lower limit under both published unit values. -/
def reaches (x : Reading) (us si : Nat) : Option Bool :=
  if max us si ≤ x.low then some true
  else if x.high < min us si then some false
  else none

theorem within_sound (x : Reading) (us si n : Nat) (h : within x us si = some true)
    (hn : n ≤ x.high) : n ≤ us ∧ n ≤ si := by
  unfold within at h
  split at h
  · omega
  split at h <;> contradiction

theorem within_excluded (x : Reading) (us si n : Nat) (h : within x us si = some false)
    (hn : x.low ≤ n) : us < n ∧ si < n := by
  unfold within at h
  split at h
  · contradiction
  split at h
  · omega
  · contradiction

theorem reaches_sound (x : Reading) (us si n : Nat) (h : reaches x us si = some true)
    (hn : x.low ≤ n) : us ≤ n ∧ si ≤ n := by
  unfold reaches at h
  split at h
  · omega
  split at h <;> contradiction

theorem reaches_excluded (x : Reading) (us si n : Nat) (h : reaches x us si = some false)
    (hn : n ≤ x.high) : n < us ∧ n < si := by
  unfold reaches at h
  split at h
  · contradiction
  split at h
  · omega
  · contradiction

def unitReview : Finding :=
  .review "Resolve the reading against both the metric and customary limit values."

def alcove (k : Check) (r : Record) : Option Finding := do
  if !(← r.dwellingUnit) then return .outside "The recess is not within a dwelling unit."
  let side ← r.adjoins
  guard (["hallway","foyer","entry","landing","other"].contains side)
  if side == "other" then return .outside "The recess does not open from a listed circulation space."
  if !(← r.returnsToCommonWall) then
    return .outside "The recess does not leave and rejoin one common wall."
  let depth ← r.alcoveDepthUm
  let length ← r.alcoveLengthUm
  guard (depth.low > 0 && length.low > 0)
  let deep := reaches depth 609600 600000
  let long := reaches length 914400 900000
  if deep == some false || long == some false then
    return .outside "The recess is smaller than a defined alcove."
  if deep != some true || long != some true then return unitReview
  let outlet ← r.alcoveReceptacle
  if k == .alcove then
    if outlet then return .met "The alcove has its own receptacle."
    return .failed "The alcove has no receptacle."
  if !outlet then return .outside "No alcove outlet is recorded to compare with the hallway count."
  if ← r.hallwayIndependent then
    return .met "The hallway outlets are satisfied without the alcove outlet."
  return .failed "The alcove outlet is also counted toward the required hallway outlets."

/-- `some true` where an Oregon small deck or porch exclusion applies. Balconies have none. -/
def excluded (r : Record) : Option (Option Bool) := do
  let space ← r.space
  guard (["balcony","deck","porch"].contains space)
  if space == "balcony" then return some false
  let grade ← r.grade
  guard (["atGrade","aboveGrade"].contains grade)
  if grade == "atGrade" then
    let area ← r.areaMm2
    guard (area.low > 0)
    -- The area exclusion is strict, so the largest excluded whole values are used.
    return within area 1858060 1899999
  let reach ← r.projectionUm
  guard (reach.low > 0)
  return within reach 304800 304000

def exterior (k : Check) (r : Record) : Option Finding := do
  if !(← r.dwellingUnit) then return .outside "The space does not serve a dwelling unit."
  let near := within (← r.gapUm) 101600 102000
  let small ← excluded r
  if near == some false then return .outside "The space stands apart from the dwelling unit."
  if near == none then return unitReview
  if small == some true then return .outside "A small deck or porch exclusion applies."
  if small == none then return unitReview
  let outlet ← r.accessibleReceptacle
  if k == .outdoor then
    if outlet then return .met "A receptacle is accessible from the space."
    return .failed "No receptacle is accessible from the space."
  if !outlet then return .outside "No outlet is recorded for a height comparison."
  match within (← r.receptacleHeightUm) 1981200 2000000 with
  | some true => return .met "The receptacle is within reach height above the walking surface."
  | some false => return .failed "The receptacle is too high above the walking surface."
  | none => return unitReview

def service (r : Record) : Option Finding := do
  if !(← r.replacingExisting) then
    return .outside "Only replacement of existing equipment is screened here."
  if !(← r.relianceOnExisting) then
    return .outside "The replacement does not rely on an existing outlet."
  if !(← r.existingReceptacle) then
    return .failed "No existing outlet supports the claimed replacement allowance."
  if !(← r.sameLevel) then
    return .failed "The existing outlet is on a different level from the equipment."
  let distance ← r.distanceUm
  guard (distance.high > 0)
  match within distance 22860000 23000000 with
  | some true => return .met "An existing outlet on the same level is close enough to the equipment."
  | some false => return .failed "The existing outlet is too far from the replaced equipment."
  | none => return unitReview

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  let subject ← r.subject
  match k with
  | .alcove | .hallway =>
    guard (subject == "alcove")
    alcove k r
  | .outdoor | .height =>
    guard (subject == "outdoorSpace")
    exterior k r
  | .hvac =>
    guard (subject == "hvacReplacement")
    service r

theorem missing_inventory (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate,guard,h]

theorem missing_confirmation (k : Check) (r : Record) (h : r.recordConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate,guard,h]

/-- Readings and limits only. No reference, product or occupant data is returned. -/
def metrics (k : Check) (r : Record) : Json :=
  match k with
  | .alcove | .hallway => Json.mkObj [("depthUm",toJson r.alcoveDepthUm),
      ("lengthUm",toJson r.alcoveLengthUm),("depthMinimumUm",toJson [600000,609600]),
      ("lengthMinimumUm",toJson [900000,914400])]
  | .outdoor => Json.mkObj [("gapUm",toJson r.gapUm),("areaMm2",toJson r.areaMm2),
      ("projectionUm",toJson r.projectionUm),("gapMaximumUm",toJson [101600,102000])]
  | .height => Json.mkObj [("readingUm",toJson r.receptacleHeightUm),
      ("maximumUm",toJson [1981200,2000000])]
  | .hvac => Json.mkObj [("readingUm",toJson r.distanceUm),
      ("maximumUm",toJson [22860000,23000000])]

private def base (subject : String) : Record :=
  { recordRef := some "x", recordConfirmed := some true, inventoryConfirmed := some true,
    subject := some subject, dwellingUnit := some true }

private def nook : Record :=
  { base "alcove" with
    adjoins := some "hallway", returnsToCommonWall := some true,
    alcoveDepthUm := some ⟨700000,0⟩, alcoveLengthUm := some ⟨1000000,0⟩,
    alcoveReceptacle := some true, hallwayIndependent := some true }

private def deck : Record :=
  { base "outdoorSpace" with
    space := some "deck", gapUm := some ⟨0,0⟩, grade := some "atGrade",
    areaMm2 := some ⟨4000000,0⟩, accessibleReceptacle := some true,
    receptacleHeightUm := some ⟨1200000,0⟩ }

private def swap : Record :=
  { base "hvacReplacement" with
    replacingExisting := some true, relianceOnExisting := some true,
    existingReceptacle := some true, sameLevel := some true, distanceUm := some ⟨15000000,0⟩ }

private def score (k : Check) (r : Record) := (evaluate k r).map Finding.value

#guard score .alcove nook == some (some 1)
#guard score .alcove { nook with alcoveReceptacle := some false } == some (some 0)
#guard score .hallway nook == some (some 1)
#guard score .hallway { nook with hallwayIndependent := some false } == some (some 0)
#guard score .alcove { nook with alcoveDepthUm := some ⟨605000,0⟩ } == some none
#guard evaluate .alcove { nook with alcoveDepthUm := some ⟨605000,0⟩ } == some unitReview
#guard evaluate .alcove { nook with alcoveLengthUm := some ⟨800000,0⟩, alcoveReceptacle := some false }
  == some (.outside "The recess is smaller than a defined alcove.")
#guard evaluate .alcove { nook with recordRef := some " " } == none
#guard score .outdoor deck == some (some 1)
#guard score .outdoor { deck with accessibleReceptacle := some false } == some (some 0)
#guard score .height deck == some (some 1)
#guard score .height { deck with receptacleHeightUm := some ⟨2100000,0⟩ } == some (some 0)
#guard evaluate .height { deck with receptacleHeightUm := some ⟨1990000,0⟩ } == some unitReview
#guard evaluate .outdoor { deck with areaMm2 := some ⟨1500000,0⟩, accessibleReceptacle := some false }
  == some (.outside "A small deck or porch exclusion applies.")
#guard evaluate .outdoor { deck with areaMm2 := some ⟨1880000,0⟩ } == some unitReview
#guard evaluate .outdoor { deck with grade := some "aboveGrade", projectionUm := some ⟨300000,0⟩ }
  == some (.outside "A small deck or porch exclusion applies.")
#guard score .outdoor { deck with
  space := some "balcony", grade := none, areaMm2 := none, accessibleReceptacle := some false }
  == some (some 0)
#guard evaluate .outdoor { deck with gapUm := some ⟨101800,0⟩ } == some unitReview
#guard score .hvac swap == some (some 1)
#guard score .hvac { swap with distanceUm := some ⟨24000000,0⟩ } == some (some 0)
#guard score .hvac { swap with sameLevel := some false } == some (some 0)
#guard evaluate .hvac { swap with distanceUm := some ⟨22900000,0⟩ } == some unitReview
#guard score .hvac { swap with replacingExisting := some false } == some none
#guard evaluate .hvac deck == none

end Oregon.Building.Receptacle
