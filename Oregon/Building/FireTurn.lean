import Oregon.Building.Garage

/-! 2026 PFC D103.3, Portland Ordinance 192231 Exhibit B p. 29. Inside and
    outside radii of one turn on a fire apparatus access road, both taken from
    one center point. Lengths and absolute errors are in µm.

    Every page of the exhibit carries a draft watermark, and the printed
    sentence has no operative verb between the duty and the two dimensions.
    Reading both dimensions as minimums is an interpretation. Nothing is
    compared until the record confirms the adopted text and that reading.
    A finding screens the record only and decides nothing about a permit. -/
namespace Oregon.Building.FireTurn
open Lean Equipment
open Garage (Reading)

inductive Check where
  | inside | outside
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  /-- Every turn on the reviewed road has its own record. -/
  inventoryConfirmed : Option Bool := none
  city : Option String := none
  /-- The integrated edition confirms the provision applies to the project. -/
  adoptionConfirmed : Option Bool := none
  /-- The authority accepts both printed dimensions as minimums. -/
  minimumInterpretationConfirmed : Option Bool := none
  modification : Option String := none
  /-- No adopted road standard displaces the fire code geometry. -/
  roadStandardsCleared : Option Bool := none
  apparatusAccessRoad : Option Bool := none
  turnPresent : Option Bool := none
  /-- A ruling, appeal, alternate or design guide departure affects this turn. -/
  rulingOrException : Option Bool := none
  /-- Both radii are taken from the same identified center point. -/
  centerConfirmed : Option Bool := none
  /-- Each radius ends at the edge of the drivable surface. -/
  edgesConfirmed : Option Bool := none
  insideRadiusUm : Option Reading := none
  outsideRadiusUm : Option Reading := none
  deriving FromJson, ToJson, Inhabited

/-- 25 ft and 45 ft at 304 800 µm per foot. -/
def insideLimit : Nat := 7620000
def outsideLimit : Nat := 13716000

def Check.limit : Check → Nat
  | .outside => outsideLimit
  | .inside => insideLimit

inductive Gate where
  | missing | stop (f : Finding) | clear
  deriving DecidableEq

def complete (r : Record) : Bool :=
  r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun x => !x.trimAscii.isEmpty)

/-- Scope first, then every confirmation. An unanswered question is missing.
    A negative answer goes to review and never to a comparison. -/
def gate (r : Record) : Gate :=
  if r.city.isNone || r.apparatusAccessRoad.isNone || r.turnPresent.isNone then .missing
  else if r.city != some "Portland, OR" then .stop (.outside "The record is for another jurisdiction.")
  else if r.apparatusAccessRoad != some true then
    .stop (.outside "The record is not for a fire apparatus access road.")
  else if r.turnPresent != some true then .stop (.outside "The record shows no turn to review.")
  else if r.adoptionConfirmed.isNone || r.modification.isNone || r.roadStandardsCleared.isNone ||
      r.rulingOrException.isNone || r.minimumInterpretationConfirmed.isNone then .missing
  else if r.adoptionConfirmed != some true then
    .stop (.review "Confirm the adopted text against the integrated edition.")
  else if r.modification != some "none" then .stop (.review "Review the recorded modification.")
  else if r.roadStandardsCleared != some true then
    .stop (.review "Check the governing road standards first.")
  else if r.rulingOrException != some false then
    .stop (.review "Review the ruling, alternate or exception for this turn.")
  else if r.minimumInterpretationConfirmed != some true then
    .stop (.review "Obtain the authority's reading of the printed dimensions.")
  else .clear

/-- Met only when the whole interval reaches the limit. Failed only when the
    whole interval falls short. -/
def radius (limit : Nat) (x : Reading) : Finding :=
  if limit ≤ x.low then .met "The lower bound reaches the confirmed minimum radius."
  else if x.high < limit then .failed "The upper bound falls short of the confirmed minimum radius."
  else .review "Resolve the radius uncertainty near the limit."

def Check.pick (k : Check) (inner outer : Reading) : Reading :=
  if k = .outside then outer else inner

def geometry (k : Check) (r : Record) : Option Finding := do
  let center ← r.centerConfirmed
  let edges ← r.edgesConfirmed
  if !center then return .review "Identify one center point for both radii."
  if !edges then return .review "Confirm where each radius ends."
  let inner ← r.insideRadiusUm
  let outer ← r.outsideRadiusUm
  if inner.error ≥ inner.value || outer.error ≥ outer.value || outer.low ≤ inner.high then
    return .review "Resolve conflicting radius records."
  return radius k.limit (k.pick inner outer)

def evaluate (k : Check) (r : Record) : Option Finding :=
  if !complete r then none
  else match gate r with
    | .missing => none
    | .stop f => some f
    | .clear => geometry k r

theorem incomplete (k : Check) (r : Record) (h : r.recordConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, complete, h]

theorem gate_stop (r : Record) (f : Finding) (h : gate r = .stop f) : f.value = none := by
  unfold gate at h
  repeat' first | contradiction | split at h
  all_goals cases h; rfl

theorem gate_clear (r : Record) (h : gate r = .clear) :
    r.city = some "Portland, OR" ∧ r.apparatusAccessRoad = some true ∧
    r.turnPresent = some true ∧ r.adoptionConfirmed = some true ∧
    r.modification = some "none" ∧ r.roadStandardsCleared = some true ∧
    r.rulingOrException = some false ∧ r.minimumInterpretationConfirmed = some true := by
  unfold gate at h
  repeat' first | contradiction | split at h
  simp_all

/-- No met or failed finding without the adoption, the accepted reading of
    the wording, cleared road standards and no ruling or modification. -/
theorem decided_requires_confirmation (k : Check) (r : Record) (f : Finding)
    (h : evaluate k r = some f) (decided : f.value ≠ none) :
    r.recordConfirmed = some true ∧ r.inventoryConfirmed = some true ∧
    r.adoptionConfirmed = some true ∧ r.minimumInterpretationConfirmed = some true ∧
    r.modification = some "none" ∧ r.roadStandardsCleared = some true ∧
    r.rulingOrException = some false := by
  unfold evaluate at h
  split at h
  · contradiction
  · rename_i ready
    have ready : complete r = true := by simpa using ready
    simp only [complete, Bool.and_eq_true, beq_iff_eq] at ready
    split at h
    · contradiction
    · rename_i g stopped
      cases h
      exact absurd (gate_stop r _ stopped) decided
    · rename_i cleared
      have c := gate_clear r cleared
      exact ⟨ready.1.1, ready.1.2, c.2.2.2.1, c.2.2.2.2.2.2.2, c.2.2.2.2.1, c.2.2.2.2.2.1,
        c.2.2.2.2.2.2.1⟩

theorem radius_sound (limit : Nat) (x : Reading) :
    ((radius limit x).value = some 1 → limit ≤ x.low) ∧
    ((radius limit x).value = some 0 → x.high < limit) := by
  unfold radius
  repeat' split
  all_goals simp_all [Finding.value]

/-- A met radius finding rests on a confirmed center and on a lower bound at
    or above the limit for the radius under review. -/
theorem met_sound (k : Check) (r : Record) (f : Finding)
    (h : geometry k r = some f) (met : f.value = some 1) :
    r.centerConfirmed = some true ∧ r.edgesConfirmed = some true ∧
    ∃ inner outer, r.insideRadiusUm = some inner ∧ r.outsideRadiusUm = some outer ∧
      inner.high < outer.low ∧ k.limit ≤ (k.pick inner outer).low := by
  unfold geometry at h
  cases hc : r.centerConfirmed <;> simp [hc] at h
  cases he : r.edgesConfirmed <;> simp [he] at h
  rename_i center edges
  cases center <;> simp at h
  · cases h; simp [Finding.value] at met
  cases edges <;> simp at h
  · cases h; simp [Finding.value] at met
  cases hi : r.insideRadiusUm <;> simp [hi] at h
  cases ho : r.outsideRadiusUm <;> simp [ho] at h
  rename_i inner outer
  split at h
  · cases h; simp [Finding.value] at met
  · rename_i consistent
    cases h
    exact ⟨rfl, rfl, inner, outer, rfl, rfl, by omega, (radius_sound _ _).1 met⟩

#guard radius insideLimit ⟨7620000, 0⟩ == .met "The lower bound reaches the confirmed minimum radius."
#guard (radius insideLimit ⟨7620000, 1⟩).value == none
#guard (radius outsideLimit ⟨13715000, 999⟩).value == some 0

private def sample : Record :=
  { recordRef := some "T1", recordConfirmed := some true, inventoryConfirmed := some true,
    city := some "Portland, OR", adoptionConfirmed := some true,
    minimumInterpretationConfirmed := some true, modification := some "none",
    roadStandardsCleared := some true, apparatusAccessRoad := some true, turnPresent := some true,
    rulingOrException := some false, centerConfirmed := some true, edgesConfirmed := some true,
    insideRadiusUm := some ⟨7620000, 0⟩, outsideRadiusUm := some ⟨13716000, 0⟩ }

#guard ((evaluate .inside sample).bind Finding.value) == some 1
#guard ((evaluate .outside sample).bind Finding.value) == some 1
#guard ((evaluate .outside { sample with outsideRadiusUm := some ⟨13000000, 0⟩ }).bind Finding.value) == some 0
#guard ((evaluate .inside { sample with minimumInterpretationConfirmed := some false }).bind Finding.value) == none
#guard (evaluate .inside { sample with minimumInterpretationConfirmed := none }).isNone
#guard (evaluate .inside { sample with adoptionConfirmed := none }).isNone

def metrics (k : Check) (r : Record) : Json :=
  Json.mkObj [("limitUm",toJson k.limit),("insideRadiusUm",toJson r.insideRadiusUm),
    ("outsideRadiusUm",toJson r.outsideRadiusUm),("centerConfirmed",toJson r.centerConfirmed),
    ("edgesConfirmed",toJson r.edgesConfirmed),
    ("minimumInterpretationConfirmed",toJson r.minimumInterpretationConfirmed)]
end Oregon.Building.FireTurn
