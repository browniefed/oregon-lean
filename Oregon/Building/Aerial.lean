import Oregon.Building.Garage

/-! 2026 PFC D105.1, Portland Ordinance 192231 Exhibit B p. 31. Aerial fire
    apparatus access for a building whose highest roof surface stands more
    than 30 ft above the grade plane, and the local exception that removes
    the duty when every listed condition holds. Lengths and absolute errors
    are in µm. Roof slope is in hundredths of a percent.

    Every page of the exhibit carries a draft watermark. Nothing is compared
    until the record confirms the adopted text. The exception prints its
    hatch width as 36 inches beside 762 mm, which is 30 inches, and its hatch
    length as 8 feet beside 2438 mm, which is 0.4 mm short of 8 feet. Each
    pair is kept as two limits. A hatch is met only at the larger and failed
    only below the smaller. The clear width between handrails is printed in
    inches alone, and the roof slope limit is printed as a percentage.

    A record names one route. Approval is screened for the aerial route and
    the conditions for the exception route. A failed condition says only
    that the exception is unavailable. The exhibit prints no road geometry
    for this section, so none is compared here.
    A finding screens the record only and decides nothing about a permit. -/
namespace Oregon.Building.Aerial
open Lean Equipment
open Garage (Reading)

inductive Check where
  | access | sprinkler | attic | stairs | slope | roofAccess | hatch | signage | standpipe
  | exception
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  /-- Every building served by the reviewed access has its own record. -/
  inventoryConfirmed : Option Bool := none
  city : Option String := none
  /-- The integrated edition confirms the provision applies to the project. -/
  adoptionConfirmed : Option Bool := none
  modification : Option String := none
  /-- A ruling, appeal or alternate affects aerial access for this building. -/
  rulingOrException : Option Bool := none
  /-- The grade plane is established for this building. -/
  gradePlaneConfirmed : Option Bool := none
  /-- The height runs to the greatest of the eave of a pitched roof, the
      meeting of roof and exterior wall, and the top of a parapet. -/
  roofReferenceConfirmed : Option Bool := none
  heightUm : Option Reading := none
  /-- Either "aerial" or "exception". -/
  route : Option String := none
  /-- The authority approved the aerial access roads. -/
  aerialAccessApproved : Option Bool := none
  /-- The building has an approved automatic sprinkler system. -/
  sprinklerApproved : Option Bool := none
  combustibleConcealedAttic : Option Bool := none
  /-- Every stairway exit enclosure is rated at two hours or more. -/
  stairEnclosuresTwoHour : Option Bool := none
  /-- The slope is the steepest roof surface as rise over run. -/
  slopeBasisConfirmed : Option Bool := none
  roofSlopeBp : Option Reading := none
  /-- Approved access reaches the roof from every stairway. -/
  roofAccessFromAllStairs : Option Bool := none
  occupiedRoof : Option Bool := none
  /-- Roof access from the top story is by an alternating tread device, a
      ship stair or a ladder through a hatch or trap door. -/
  topStoryDevice : Option Bool := none
  /-- Each hatch dimension is a clear opening, with the width the shorter. -/
  hatchMeasureConfirmed : Option Bool := none
  handrailClearUm : Option Reading := none
  hatchWidthUm : Option Reading := none
  hatchLengthUm : Option Reading := none
  /-- Every stair with roof access carries the required stair signage. -/
  stairSignageConfirmed : Option Bool := none
  standpipesRequired : Option Bool := none
  /-- At least one standpipe terminates on the roof. -/
  roofStandpipe : Option Bool := none
  deriving FromJson, ToJson, Inhabited

/-- 30 ft at 304 800 µm per foot. The duty starts above this height. -/
def heightLimit : Nat := 9144000
/-- 33 percent. -/
def slopeLimit : Nat := 3300
/-- 30 in between handrails. -/
def clearLimit : Nat := 762000
/-- 762 mm as printed, and the 36 in printed beside it. -/
def widthLow : Nat := 762000
def widthHigh : Nat := 914400
/-- 2438 mm as printed, and the 8 ft printed beside it. -/
def lengthLow : Nat := 2438000
def lengthHigh : Nat := 2438400

inductive Gate where
  | missing | stop (f : Finding) | clear
  deriving DecidableEq

def complete (r : Record) : Bool :=
  r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun x => !x.trimAscii.isEmpty)

/-- Scope first, then authority. An unanswered question is missing. A
    negative answer goes to review and never to a comparison. -/
def authority (r : Record) : Gate :=
  if r.city = none then .missing
  else if r.city ≠ some "Portland, OR" then .stop (.outside "The record is for another jurisdiction.")
  else if r.adoptionConfirmed = none ∨ r.modification = none ∨ r.rulingOrException = none then
    .missing
  else if r.adoptionConfirmed ≠ some true then
    .stop (.review "Confirm the adopted text against the integrated edition.")
  else if r.modification ≠ some "none" then .stop (.review "Review the recorded modification.")
  else if r.rulingOrException ≠ some false then
    .stop (.review "Review the ruling or alternate for this building.")
  else if r.gradePlaneConfirmed = none ∨ r.roofReferenceConfirmed = none then .missing
  else if r.gradePlaneConfirmed ≠ some true then .stop (.review "Establish the grade plane.")
  else if r.roofReferenceConfirmed ≠ some true then
    .stop (.review "Confirm the roof surface that governs the height.")
  else .clear

/-- The duty starts only when the whole interval lies above the height. -/
def trigger (h : Reading) : Gate :=
  if h.error ≥ h.value then .stop (.review "Resolve the conflicting height record.")
  else if h.high ≤ heightLimit then
    .stop (.outside "The upper bound of the roof height does not exceed the trigger height.")
  else if h.low ≤ heightLimit then
    .stop (.review "Resolve the height uncertainty near the trigger height.")
  else .clear

def routed (r : Record) : Gate :=
  if r.route = none then .missing
  else if r.route = some "aerial" ∨ r.route = some "exception" then .clear
  else .stop (.review "Identify the route the record relies on.")

/-- Authority first, then the height, then the route. -/
def gate (r : Record) : Gate :=
  match authority r with
  | .clear => match r.heightUm with
    | none => .missing
    | some h => match trigger h with
      | .clear => routed r
      | g => g
  | g => g

def answer (x : Option Bool) (good bad : String) : Option Finding :=
  x.map fun v => if v then .met good else .failed bad

/-- Met only when the whole interval stays within the limit. Failed only
    when the whole interval lies above it. -/
def flat (x : Reading) : Finding :=
  if x.high ≤ slopeLimit then .met "The upper bound of the roof slope stays within the limit."
  else if slopeLimit < x.low then .failed "The lower bound of the roof slope exceeds the limit."
  else .review "Resolve the slope uncertainty near the limit."

/-- Met only when every lower bound reaches the larger printed limit.
    Failed only when some upper bound falls short of the smaller one. -/
def opening (clear width length : Reading) : Finding :=
  if clear.error ≥ clear.value ∨ width.error ≥ width.value ∨ length.error ≥ length.value ∨
      width.low > length.high then
    .review "Resolve conflicting hatch records."
  else if clear.high < clearLimit ∨ width.high < widthLow ∨ length.high < lengthLow then
    .failed "An upper bound falls short of every printed reading of the hatch limits."
  else if clearLimit ≤ clear.low ∧ widthHigh ≤ width.low ∧ lengthHigh ≤ length.low then
    .met "Every lower bound reaches the larger printed hatch limits."
  else .review "Obtain the authority's reading of the printed hatch dimensions."

def hatch (r : Record) : Option Finding := do
  let device ← r.topStoryDevice
  if !device then return .outside "The record shows no top story device or hatch to review."
  let occupied ← r.occupiedRoof
  if occupied then return .review "Review device access to an occupied roof with the authority."
  let measured ← r.hatchMeasureConfirmed
  if !measured then return .review "Confirm how the hatch dimensions were taken."
  return opening (← r.handrailClearUm) (← r.hatchWidthUm) (← r.hatchLengthUm)

def standpipe (r : Record) : Option Finding := do
  let required ← r.standpipesRequired
  if !required then return .outside "The record shows no standpipe is required."
  answer r.roofStandpipe "A standpipe terminates on the roof."
    "No standpipe terminates on the roof, so the selected exception is unavailable."

/-- One condition of the exception. The two remaining selectors have none. -/
def condition : Check → Record → Option Finding
  | .sprinkler, r => answer r.sprinklerApproved "An approved automatic sprinkler system is recorded."
      "No approved automatic sprinkler system is recorded, so the selected exception is unavailable."
  | .attic, r => answer (r.combustibleConcealedAttic.map not)
      "No combustible concealed attic space is recorded."
      "A combustible concealed attic space is recorded, so the selected exception is unavailable."
  | .stairs, r => answer r.stairEnclosuresTwoHour
      "Every stairway exit enclosure is recorded at two hours or more."
      "A stairway exit enclosure is rated below two hours, so the selected exception is unavailable."
  | .slope, r => do
      let basis ← r.slopeBasisConfirmed
      if !basis then return .review "Confirm how the roof slope was taken."
      return flat (← r.roofSlopeBp)
  | .roofAccess, r => answer r.roofAccessFromAllStairs
      "Approved roof access is recorded from every stairway."
      "Approved roof access is not recorded from every stairway, so the selected exception is unavailable."
  | .hatch, r => hatch r
  | .signage, r => answer r.stairSignageConfirmed
      "Stair signage is recorded for every stair with roof access."
      "Stair signage is incomplete, so the selected exception is unavailable."
  | .standpipe, r => standpipe r
  | .access, _ | .exception, _ => none

def parts : List Check :=
  [.sprinkler, .attic, .stairs, .slope, .roofAccess, .hatch, .signage, .standpipe]

def lost (x : Option Finding) : Bool := x.bind Finding.value == some 0

/-- A condition holds when it is met or has nothing to satisfy. -/
def held : Option Finding → Bool
  | some (.met _) | some (.outside _) => true
  | _ => false

/-- One failed condition settles the exception. Otherwise every condition
    must be answered, and all must hold before the exception is met. -/
def combined (r : Record) : Option Finding :=
  let found := parts.map (condition · r)
  if found.any lost then
    some (.failed "A condition of the selected exception is not satisfied. Review the access route.")
  else if found.any Option.isNone then none
  else if found.all held then some (.met "Every condition of the selected exception holds.")
  else some (.review "Resolve the conditions of the selected exception that remain open.")

def aerial (k : Check) (r : Record) : Option Finding :=
  if k = .access then
    answer r.aerialAccessApproved "Approved aerial access is recorded."
      "Aerial access is required and no approval is recorded."
  else some (.outside "The record relies on aerial access and not on the exception.")

def relief (k : Check) (r : Record) : Option Finding :=
  if k = .access then some (.outside "The record relies on the exception and not on aerial access.")
  else if k = .exception then combined r
  else condition k r

def evaluate (k : Check) (r : Record) : Option Finding :=
  if !complete r then none
  else match gate r with
    | .missing => none
    | .stop f => some f
    | .clear => if r.route = some "aerial" then aerial k r else relief k r

theorem incomplete (k : Check) (r : Record) (h : r.recordConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, complete, h]

theorem authority_stop (r : Record) (f : Finding) (h : authority r = .stop f) :
    f.value = none := by
  unfold authority at h
  repeat' first | contradiction | split at h
  all_goals cases h; rfl

theorem trigger_stop (x : Reading) (f : Finding) (h : trigger x = .stop f) : f.value = none := by
  unfold trigger at h
  repeat' first | contradiction | split at h
  all_goals cases h; rfl

theorem routed_stop (r : Record) (f : Finding) (h : routed r = .stop f) : f.value = none := by
  unfold routed at h
  repeat' first | contradiction | split at h
  all_goals cases h; rfl

theorem gate_stop (r : Record) (f : Finding) (h : gate r = .stop f) : f.value = none := by
  unfold gate at h
  split at h
  · split at h
    · contradiction
    · split at h
      · exact routed_stop r f h
      · rename_i x _ _ _
        exact trigger_stop x f h
  · exact authority_stop r f h

theorem authority_clear (r : Record) (h : authority r = .clear) :
    r.city = some "Portland, OR" ∧ r.adoptionConfirmed = some true ∧
    r.modification = some "none" ∧ r.rulingOrException = some false ∧
    r.gradePlaneConfirmed = some true ∧ r.roofReferenceConfirmed = some true := by
  unfold authority at h
  repeat' first | contradiction | split at h
  simp_all

theorem trigger_clear (x : Reading) (h : trigger x = .clear) :
    x.error < x.value ∧ heightLimit < x.low := by
  unfold trigger at h
  repeat' first | contradiction | split at h
  omega

theorem gate_clear (r : Record) (h : gate r = .clear) :
    r.city = some "Portland, OR" ∧ r.adoptionConfirmed = some true ∧
    r.modification = some "none" ∧ r.rulingOrException = some false ∧
    r.gradePlaneConfirmed = some true ∧ r.roofReferenceConfirmed = some true ∧
    (∃ x, r.heightUm = some x ∧ x.error < x.value ∧ heightLimit < x.low) ∧
    (r.route = some "aerial" ∨ r.route = some "exception") := by
  unfold gate at h
  split at h
  · rename_i cleared
    obtain ⟨c, a, m, e, g, s⟩ := authority_clear r cleared
    split at h
    · contradiction
    · rename_i x hx
      split at h
      · rename_i above
        obtain ⟨sane, high⟩ := trigger_clear x above
        refine ⟨c, a, m, e, g, s, ⟨x, hx, sane, high⟩, ?_⟩
        unfold routed at h
        repeat' first | contradiction | split at h
        assumption
      · rename_i stay
        exact absurd h (stay · )
  · rename_i stay
    exact absurd h stay

/-- No met or failed finding without the adoption, no ruling or
    modification, and a confirmed height wholly above the trigger. -/
theorem decided_requires_confirmation (k : Check) (r : Record) (f : Finding)
    (h : evaluate k r = some f) (decided : f.value ≠ none) :
    r.recordConfirmed = some true ∧ r.inventoryConfirmed = some true ∧
    r.adoptionConfirmed = some true ∧ r.modification = some "none" ∧
    r.rulingOrException = some false ∧ r.gradePlaneConfirmed = some true ∧
    r.roofReferenceConfirmed = some true ∧
    ∃ x, r.heightUm = some x ∧ heightLimit < x.low := by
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
      obtain ⟨_, a, m, e, g, s, ⟨x, hx, _, above⟩, _⟩ := gate_clear r cleared
      exact ⟨ready.1.1, ready.1.2, a, m, e, g, s, x, hx, above⟩

theorem answer_sound (x : Option Bool) (good bad : String) (f : Finding)
    (h : answer x good bad = some f) :
    (f.value = some 1 → x = some true) ∧ (f.value = some 0 → x = some false) := by
  cases x with
  | none => simp [answer] at h
  | some v => cases v <;> simp [answer] at h <;> subst h <;> simp [Finding.value]

/-- A failed condition never reaches the aerial route. -/
theorem aerial_ignores_conditions (k : Check) (r : Record) (f : Finding)
    (other : k ≠ .access) (h : aerial k r = some f) : f.value = none := by
  simp [aerial, other] at h
  subst h; rfl

/-- The exception route never decides the approval of aerial access. -/
theorem relief_ignores_approval (r : Record) (f : Finding)
    (h : relief .access r = some f) : f.value = none := by
  simp [relief] at h
  subst h; rfl

/-- Met approval rests on a recorded approval and never on a condition. -/
theorem aerial_met (r : Record) (f : Finding) (h : aerial .access r = some f)
    (met : f.value = some 1) : r.aerialAccessApproved = some true := by
  simp only [aerial, ite_true] at h
  exact (answer_sound _ _ _ _ h).1 met

theorem flat_sound (x : Reading) :
    ((flat x).value = some 1 → x.high ≤ slopeLimit) ∧
    ((flat x).value = some 0 → slopeLimit < x.low) := by
  unfold flat
  repeat' split
  all_goals simp_all [Finding.value]

/-- A met hatch reaches the larger of each printed pair. A failed hatch
    falls short of the smaller of some pair. -/
theorem opening_sound (c w l : Reading) :
    ((opening c w l).value = some 1 →
      clearLimit ≤ c.low ∧ widthHigh ≤ w.low ∧ lengthHigh ≤ l.low) ∧
    ((opening c w l).value = some 0 →
      c.high < clearLimit ∨ w.high < widthLow ∨ l.high < lengthLow) := by
  unfold opening
  repeat' split
  all_goals simp_all [Finding.value]

/-- A met hatch finding needs an unoccupied roof, a confirmed measure and
    all three readings. -/
theorem hatch_met (r : Record) (f : Finding) (h : hatch r = some f) (met : f.value = some 1) :
    r.topStoryDevice = some true ∧ r.occupiedRoof = some false ∧
    r.hatchMeasureConfirmed = some true ∧
    ∃ c w l, r.handrailClearUm = some c ∧ r.hatchWidthUm = some w ∧ r.hatchLengthUm = some l ∧
      clearLimit ≤ c.low ∧ widthHigh ≤ w.low ∧ lengthHigh ≤ l.low := by
  unfold hatch at h
  cases hd : r.topStoryDevice <;> simp [hd] at h
  rename_i device
  cases device <;> simp at h
  · subst h; simp [Finding.value] at met
  cases ho : r.occupiedRoof <;> simp [ho] at h
  rename_i occupied
  cases occupied <;> simp at h
  · cases hm : r.hatchMeasureConfirmed <;> simp [hm] at h
    rename_i measured
    cases measured <;> simp at h
    · subst h; simp [Finding.value] at met
    cases hc : r.handrailClearUm <;> simp [hc] at h
    cases hw : r.hatchWidthUm <;> simp [hw] at h
    cases hl : r.hatchLengthUm <;> simp [hl] at h
    rename_i c w l
    subst h
    exact ⟨rfl, rfl, rfl, c, w, l, rfl, rfl, rfl, (opening_sound c w l).1 met⟩
  · subst h; simp [Finding.value] at met

/-- The exception is met only when every condition is answered and holds. -/
theorem combined_met (r : Record) (f : Finding) (h : combined r = some f)
    (met : f.value = some 1) : ∀ k ∈ parts, held (condition k r) = true := by
  unfold combined at h
  simp only at h
  split at h
  · cases h; simp [Finding.value] at met
  split at h
  · contradiction
  split at h
  · rename_i all
    intro k hk
    exact List.all_eq_true.mp all _ (List.mem_map_of_mem hk)
  · cases h; simp [Finding.value] at met

/-- A failed exception rests on a failed condition. -/
theorem combined_failed (r : Record) (f : Finding) (h : combined r = some f)
    (failed : f.value = some 0) : ∃ k ∈ parts, lost (condition k r) = true := by
  unfold combined at h
  simp only at h
  split at h
  · rename_i any
    obtain ⟨x, hx, hl⟩ := List.any_eq_true.mp any
    obtain ⟨k, hk, rfl⟩ := List.mem_map.mp hx
    exact ⟨k, hk, hl⟩
  split at h
  · contradiction
  split at h <;> cases h <;> simp [Finding.value] at failed

#guard (opening ⟨762000, 0⟩ ⟨914400, 0⟩ ⟨2438400, 0⟩).value == some 1
#guard (opening ⟨762000, 0⟩ ⟨914399, 0⟩ ⟨2438400, 0⟩).value == none
#guard (opening ⟨762000, 0⟩ ⟨762000, 0⟩ ⟨2438000, 0⟩).value == none
#guard (opening ⟨762000, 0⟩ ⟨761999, 0⟩ ⟨2438400, 0⟩).value == some 0
#guard (opening ⟨762000, 0⟩ ⟨914400, 0⟩ ⟨2437999, 0⟩).value == some 0
#guard (opening ⟨761000, 999⟩ ⟨914400, 0⟩ ⟨2438400, 0⟩).value == some 0
#guard (opening ⟨762000, 1⟩ ⟨914400, 0⟩ ⟨2438400, 0⟩).value == none
#guard (opening ⟨762000, 0⟩ ⟨914400, 914400⟩ ⟨2438400, 0⟩).value == none
#guard (flat ⟨0, 0⟩).value == some 1
#guard (flat ⟨3300, 0⟩).value == some 1
#guard (flat ⟨3300, 1⟩).value == none
#guard (flat ⟨3302, 1⟩).value == some 0

private def sample : Record :=
  { recordRef := some "B1", recordConfirmed := some true, inventoryConfirmed := some true,
    city := some "Portland, OR", adoptionConfirmed := some true, modification := some "none",
    rulingOrException := some false, gradePlaneConfirmed := some true,
    roofReferenceConfirmed := some true, heightUm := some ⟨12000000, 5000⟩,
    route := some "aerial", aerialAccessApproved := some true }

private def relieved : Record :=
  { sample with
    route := some "exception", aerialAccessApproved := none,
    sprinklerApproved := some true, combustibleConcealedAttic := some false,
    stairEnclosuresTwoHour := some true, slopeBasisConfirmed := some true,
    roofSlopeBp := some ⟨200, 10⟩, roofAccessFromAllStairs := some true,
    occupiedRoof := some false, topStoryDevice := some true, hatchMeasureConfirmed := some true,
    handrailClearUm := some ⟨800000, 1000⟩, hatchWidthUm := some ⟨920000, 1000⟩,
    hatchLengthUm := some ⟨2440000, 1000⟩, stairSignageConfirmed := some true,
    standpipesRequired := some true, roofStandpipe := some true }

private def value (k : Check) (r : Record) : Option Nat := (evaluate k r).bind Finding.value

private def all : List Check := .access :: .exception :: parts

#guard value .access sample == some 1
#guard value .access { sample with aerialAccessApproved := some false } == some 0
#guard (evaluate .access { sample with aerialAccessApproved := none }).isNone
#guard parts.all fun k => (evaluate k sample).isSome && value k sample == none
#guard value .exception { sample with sprinklerApproved := some false } == none
#guard all.all fun k => (evaluate k { sample with recordRef := some " " }).isNone
#guard all.all fun k => (evaluate k { sample with inventoryConfirmed := some false }).isNone
#guard all.all fun k => (evaluate k { sample with city := none }).isNone
#guard all.all fun k => (evaluate k { sample with adoptionConfirmed := none }).isNone
#guard all.all fun k => (evaluate k { sample with heightUm := none }).isNone
#guard all.all fun k => (evaluate k { sample with route := none }).isNone
#guard evaluate .access { sample with city := some "Salem, OR" } ==
  some (.outside "The record is for another jurisdiction.")
#guard value .access { sample with adoptionConfirmed := some false } == none
#guard value .access { sample with modification := some "appeal" } == none
#guard value .access { sample with rulingOrException := some true } == none
#guard value .access { sample with gradePlaneConfirmed := some false } == none
#guard value .access { sample with roofReferenceConfirmed := some false } == none
#guard evaluate .access { sample with heightUm := some ⟨9144000, 0⟩ } ==
  some (.outside "The upper bound of the roof height does not exceed the trigger height.")
#guard evaluate .access { sample with heightUm := some ⟨9144001, 1⟩ } ==
  some (.review "Resolve the height uncertainty near the trigger height.")
#guard value .access { sample with heightUm := some ⟨9144002, 1⟩ } == some 1
#guard value .access { sample with heightUm := some ⟨5, 9⟩ } == none
#guard evaluate .access { sample with route := some "other" } ==
  some (.review "Identify the route the record relies on.")

#guard (parts.filter (· != .standpipe)).all fun k => value k relieved == some 1
#guard value .standpipe relieved == some 1
#guard value .exception relieved == some 1
#guard (evaluate .access relieved).isSome && value .access relieved == none
#guard value .access { relieved with aerialAccessApproved := some false } == none
#guard value .sprinkler { relieved with sprinklerApproved := some false } == some 0
#guard value .exception { relieved with sprinklerApproved := some false } == some 0
#guard value .attic { relieved with combustibleConcealedAttic := some true } == some 0
#guard value .stairs { relieved with stairEnclosuresTwoHour := some false } == some 0
#guard value .roofAccess { relieved with roofAccessFromAllStairs := some false } == some 0
#guard value .signage { relieved with stairSignageConfirmed := some false } == some 0
#guard value .standpipe { relieved with roofStandpipe := some false } == some 0
#guard value .slope { relieved with roofSlopeBp := some ⟨3400, 50⟩ } == some 0
#guard value .slope { relieved with roofSlopeBp := some ⟨3300, 50⟩ } == none
#guard value .slope { relieved with slopeBasisConfirmed := some false } == none
#guard (evaluate .slope { relieved with roofSlopeBp := none }).isNone
#guard (evaluate .sprinkler { relieved with sprinklerApproved := none }).isNone
#guard (evaluate .exception { relieved with sprinklerApproved := none }).isNone
#guard (evaluate .exception { relieved with roofStandpipe := none }).isNone
#guard value .exception { relieved with roofStandpipe := none, sprinklerApproved := some false } == some 0
#guard value .exception { relieved with roofSlopeBp := some ⟨3300, 50⟩ } == none
#guard value .hatch { relieved with hatchWidthUm := some ⟨800000, 0⟩ } == none
#guard value .exception { relieved with hatchWidthUm := some ⟨800000, 0⟩ } == none
#guard value .hatch { relieved with hatchWidthUm := some ⟨700000, 0⟩ } == some 0
#guard value .hatch { relieved with hatchLengthUm := some ⟨2438200, 0⟩ } == none
#guard value .hatch { relieved with occupiedRoof := some true } == none
#guard value .hatch { relieved with hatchMeasureConfirmed := some false } == none
#guard (evaluate .hatch { relieved with hatchLengthUm := none }).isNone
#guard (evaluate .hatch { relieved with occupiedRoof := none }).isNone
#guard evaluate .hatch { relieved with topStoryDevice := some false, hatchWidthUm := none } ==
  some (.outside "The record shows no top story device or hatch to review.")
#guard value .exception { relieved with topStoryDevice := some false, hatchWidthUm := none } == some 1
#guard evaluate .standpipe { relieved with standpipesRequired := some false, roofStandpipe := none } ==
  some (.outside "The record shows no standpipe is required.")
#guard value .exception { relieved with standpipesRequired := some false, roofStandpipe := none } == some 1
#guard (evaluate .standpipe { relieved with standpipesRequired := none }).isNone

def metrics (k : Check) (r : Record) : Json :=
  let shared := [("heightLimitUm",toJson heightLimit),("heightUm",toJson r.heightUm),
    ("exceptionSelected",toJson (r.route == some "exception"))]
  let own := match k with
    | .slope => [("slopeLimitBp",toJson slopeLimit),("roofSlopeBp",toJson r.roofSlopeBp),
        ("slopeBasisConfirmed",toJson r.slopeBasisConfirmed)]
    | .hatch => [("clearLimitUm",toJson clearLimit),("widthLowUm",toJson widthLow),
        ("widthHighUm",toJson widthHigh),("lengthLowUm",toJson lengthLow),
        ("lengthHighUm",toJson lengthHigh),("handrailClearUm",toJson r.handrailClearUm),
        ("hatchWidthUm",toJson r.hatchWidthUm),("hatchLengthUm",toJson r.hatchLengthUm),
        ("occupiedRoof",toJson r.occupiedRoof),("topStoryDevice",toJson r.topStoryDevice),
        ("hatchMeasureConfirmed",toJson r.hatchMeasureConfirmed)]
    | .standpipe => [("standpipesRequired",toJson r.standpipesRequired),
        ("roofStandpipe",toJson r.roofStandpipe)]
    | .access => [("aerialAccessApproved",toJson r.aerialAccessApproved)]
    | _ => []
  Json.mkObj (shared ++ own)
end Oregon.Building.Aerial
