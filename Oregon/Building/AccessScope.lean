import Oregon.Building.Measurement

/-!
2025 ORS 447.210(1), (4), (10), (11) and 447.247(1)–(2).
BCD statewide interpretation 21-01, 2025 OSSC ch. 11, updated 2025-10-01,
pp. 1–2, resolves the floor-level condition for the private uses in 447.210.
It does not interpret the elevator statute.

One reviewed building and one resolved use classification. Review overlapping
uses, changes to existing buildings, waivers and other access duties separately.
A positive scope finding identifies a trigger only. No result grants an exemption
from another provision or establishes accessible design.
-/
namespace Oregon.Building.AccessScope
open Lean Equipment
open Garage (Reading)

inductive Check where
  | affected | elevatorRequired | elevatorProvided
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  /-- Complete use and level inventory, including elevator observations for a presence check. -/
  inventoryConfirmed : Option Bool := none
  /-- Reviewed statutory class. Use the specific listed classes before the general ones.
      privateEntity means the exam/course providers of (10), privateClub a membership
      club under 21-01, and church a worship use. Ownership alone is insufficient. -/
  useClass : Option String := none
  /-- The public accommodation or commercial facility satisfies the ADA-related
      predicate of 447.210(1). This is a reviewer determination for this branch. -/
  adaFacility : Option Bool := none
  titleII : Option Bool := none
  titleIII : Option Bool := none
  /-- Group A worship occupancy confirmed, including any accessory-space review. -/
  groupA : Option Bool := none
  multipleLevels : Option Bool := none
  /-- Ground area in square millimetres, excluding other floors from the sum. -/
  groundAreaMm2 : Option Reading := none
  /-- Height in micrometres from the reviewed lowest floor surface to the
      uppermost interior finish overhead. See also ORS 447.260(2). -/
  interiorHeightUm : Option Reading := none
  heightBasisConfirmed : Option Bool := none
  /-- True routes a claimed exception to review. False means the applicable
      rules and project-specific relief have been checked and none applies.
      Federal nonrequirement alone does not establish a 447.247(2) exception. -/
  elevatorException : Option Bool := none
  elevatorProvided : Option Bool := none
  deriving FromJson, ToJson, Inhabited

-- Exact conversions. One international foot is 304.8 mm.
def area3000 : Nat := 278709120
def area4000 : Nat := 371612160
def height20 : Nat := 6096000

#guard area3000 * 100 == 3000 * 3048 ^ 2
#guard area4000 * 100 == 4000 * 3048 ^ 2
#guard height20 == 20 * 304800

/-- Scope alone cannot establish a deficiency. -/
inductive Scope where
  | triggered (reason : String)
  | outside (reason : String)
  | review (reason : String)

def Scope.finding : Scope → Finding
  | .triggered reason => .met reason
  | .outside reason => .outside reason
  | .review reason => .review reason

/-- A single conclusive exceedance suffices. To rule out the disjunction
    both upper bounds must be known and within their respective limits. -/
def sizeTrigger (limit : Nat) (r : Record) : Option Scope := do
  let area := r.groundAreaMm2.filter (·.low > 0)
  let height := r.interiorHeightUm.filter fun h => r.heightBasisConfirmed == some true && h.low > 0
  if area.any (·.low > limit) || height.any (·.low > height20) then
    return .triggered "The reviewed building exceeds a size threshold."
  let a ← area
  let h ← height
  if a.high ≤ limit && h.high ≤ height20 then
    return .outside "Neither size threshold is exceeded for this use. Check other access duties."
  return .review "Resolve measurement uncertainty at the ground area or interior height threshold."

private def thresholds (k : Check) (limit : Nat) (r : Record) : Option Scope := do
  if !(← r.multipleLevels) then
    if k == .affected then
      return .outside "The single-level private use does not trigger the 21-01 test. Review other uses separately."
    return .review "Review single-level elevator applicability under ORS 447.247 separately."
  sizeTrigger limit r

private def areaLimit (k : Check) : String → Option Nat
  | "privateClub" | "church" => some area4000
  | "privateEntity" => some (if k == .affected then area4000 else area3000)
  | "commercial" | "publicAccommodation" => if k == .affected then none else some area3000
  | _ => none

/-- One branch per reviewed use. In (1)(a) the Title II qualification is
    applied to government buildings. There is no area or height test there.
    For (1)(b) screen only confirmed Title III cases. Do not gate (1)(b)
    on the different private-entity area threshold in 447.210. -/
private def trigger (k : Check) (r : Record) : Option Scope := do
  let use ← r.useClass
  if use == "church" then
    if !(← r.groupA) then return .review "Classify non-Group A spaces independently of church ownership."
  if let some limit := areaLimit k use then
    if limit == area3000 then
      if !(← r.titleIII) then return .review "Review the facility outside the Title III branch."
    return ← thresholds k limit r
  match use with
  | "government" =>
    if !(← r.titleII) then return .review "Review the government building outside the Title II branch."
    if k == .affected then return .triggered "The government building is covered by Title II."
  | "commercial" | "publicAccommodation" | "shoppingCenter" | "shoppingMall" | "healthCareOffice" =>
    if k == .affected then
      if !(← r.adaFacility) then return .review "Verify the ADA-related facility classification under ORS 447.210."
      return .triggered "The reviewed facility meets the public accommodation or commercial facility branch."
  | _ => return .review "Resolve the statutory use classification and any overlapping uses."
  if !(← r.multipleLevels) then return .review "Verify elevator applicability to this single-level building."
  return .triggered "The reviewed use is listed in ORS 447.247(1)(a)."

private def elevator (k : Check) (r : Record) : Option Finding := do
  let result ← trigger k r
  let .triggered _ := result | return result.finding
  if ← r.elevatorException then
    return .review "Verify the applicable Oregon rule or relief and its conditions before deciding elevator scope."
  if k == .elevatorRequired then return .met "The recorded use triggers the Oregon elevator requirement."
  if ← r.elevatorProvided then return .met "The inventory confirms elevator presence. Check service and design separately."
  return .failed "The reviewed inventory confirms that the required elevator is absent."

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if k == .affected then (trigger k r).map Scope.finding else elevator k r

/-- No record identifiers, unchecked strings or free-form evidence in output. -/
def metrics (k : Check) (r : Record) : Json :=
  let limit := r.useClass.bind (areaLimit k)
  let dimensions := if limit.isSome then
      [("groundAreaMm2", toJson r.groundAreaMm2), ("areaTriggerMm2", toJson limit),
       ("interiorHeightUm", toJson r.interiorHeightUm), ("heightTriggerUm", toJson height20),
       ("heightBasisConfirmed", toJson r.heightBasisConfirmed)]
    else []
  let lift := if k == .affected then [] else [("elevatorException", toJson r.elevatorException)]
  let observed := if k == .elevatorProvided then [("elevatorProvided", toJson r.elevatorProvided)] else []
  Json.mkObj ([("multipleLevels", toJson r.multipleLevels)] ++ dimensions ++ lift ++ observed)

theorem unconfirmed_inventory (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

theorem unconfirmed_record (k : Check) (r : Record) (h : r.recordConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

theorem size_met (limit : Nat) (r : Record) (reason : String)
    (h : sizeTrigger limit r = some (.triggered reason)) :
    (∃ a, r.groundAreaMm2 = some a ∧ limit < a.low) ∨
    (∃ x, r.interiorHeightUm = some x ∧ r.heightBasisConfirmed = some true ∧ height20 < x.low) := by
  unfold sizeTrigger at h
  simp only [Option.bind_eq_bind, Option.pure_def] at h
  split at h
  · rename_i cond
    simp only [Bool.or_eq_true] at cond
    rcases cond with ha | hx
    · left
      cases eq : r.groundAreaMm2 <;> simp [eq, Option.filter] at ha
      split at ha <;> simp_all
    · right
      cases eq : r.interiorHeightUm <;> simp [eq, Option.filter] at hx
      split at hx <;> simp_all
  · simp [Option.bind_eq_some_iff] at h
    obtain ⟨_, _, _, _, h⟩ := h
    split at h <;> simp at h

/-- Only the presence check can fail. Neither silence about exceptions
    nor an absent inventory entry constitutes a negative observation. -/
theorem failed_presence (k : Check) (r : Record) (reason : String)
    (h : evaluate k r = some (.failed reason)) :
    k = .elevatorProvided ∧ r.elevatorException = some false ∧ r.elevatorProvided = some false := by
  cases k
  · simp [evaluate, guard, Option.bind_eq_some_iff, Option.map_eq_some_iff] at h
    obtain ⟨_, a, _, h⟩ := h
    cases a <;> simp [Scope.finding] at h
  · simp [evaluate, guard, elevator, Option.bind_eq_some_iff] at h
    obtain ⟨_, a, _, h⟩ := h
    cases a <;> simp [Scope.finding, Option.bind_eq_some_iff] at h
  · simp [evaluate, guard, elevator, Option.bind_eq_some_iff] at h
    obtain ⟨_, a, _, h⟩ := h
    cases a <;> simp [Scope.finding, Option.bind_eq_some_iff] at h
    exact ⟨rfl, h.1, h.2.1⟩

theorem size_outside (limit : Nat) (r : Record) (reason : String)
    (h : sizeTrigger limit r = some (.outside reason)) :
    (∃ a, r.groundAreaMm2 = some a ∧ a.high ≤ limit) ∧
    (∃ x, r.interiorHeightUm = some x ∧ r.heightBasisConfirmed = some true ∧ x.high ≤ height20) := by
  unfold sizeTrigger at h
  simp only [Option.bind_eq_bind, Option.pure_def] at h
  split at h
  · simp at h
  · simp [Option.bind_eq_some_iff] at h
    obtain ⟨a, ⟨ha, _⟩, x, ⟨hx, hb, _⟩, h⟩ := h
    split at h
    · rename_i limits
      exact ⟨⟨a, ha, limits.1⟩, ⟨x, hx, hb, limits.2⟩⟩
    · simp at h

private def base : Record where
  recordRef := some "survey-A"
  recordConfirmed := some true
  inventoryConfirmed := some true
  useClass := some "privateClub"
  multipleLevels := some true
  groundAreaMm2 := some ⟨371612160, 0⟩
  interiorHeightUm := some ⟨6096000, 0⟩
  heightBasisConfirmed := some true
  elevatorException := some false

private def value (k : Check) (r : Record) := (evaluate k r).bind (·.value)
private def review : Option Finding → Bool | some (.review _) => true | _ => false
private def outside : Option Finding → Bool | some (.outside _) => true | _ => false

#guard (evaluate .affected {}).isNone
#guard (evaluate .affected { base with recordRef := some "  " }).isNone
#guard (evaluate .affected { base with inventoryConfirmed := some false }).isNone
#guard review (evaluate .affected { base with useClass := some "mixed" })
#guard value .affected { base with useClass := some "government", titleII := some true } == some 1
#guard (evaluate .affected { base with useClass := some "government" }).isNone
#guard value .affected { base with useClass := some "publicAccommodation", adaFacility := some true } == some 1
#guard review (evaluate .affected { base with useClass := some "commercial", adaFacility := some false })

-- Exact upper bounds fail to trigger. A missing second bound cannot exclude a use.
#guard outside (evaluate .affected base)
#guard outside (evaluate .elevatorRequired base)
#guard (evaluate .affected { base with interiorHeightUm := none }).isNone
#guard (evaluate .affected { base with groundAreaMm2 := some ⟨0, 0⟩ }).isNone
#guard review (evaluate .affected { base with groundAreaMm2 := some ⟨area4000, 1⟩ })
#guard review (evaluate .elevatorRequired { base with interiorHeightUm := some ⟨height20, 1⟩ })
#guard value .affected { base with groundAreaMm2 := some ⟨area4000 + 1, 0⟩, interiorHeightUm := none } == some 1
private def tall : Record := { base with groundAreaMm2 := none, interiorHeightUm := some ⟨height20 + 1, 0⟩ }
#guard value .affected tall == some 1
#guard (evaluate .affected { tall with heightBasisConfirmed := some false }).isNone
#guard outside (evaluate .affected { tall with multipleLevels := some false })
#guard review (evaluate .elevatorRequired { tall with multipleLevels := some false })
#guard (evaluate .elevatorRequired { tall with multipleLevels := none }).isNone
#guard (evaluate .affected { tall with useClass := some "church" }).isNone
#guard review (evaluate .affected { tall with useClass := some "church", groupA := some false })
#guard value .affected { tall with useClass := some "church", groupA := some true } == some 1

private def exams : Record :=
  { base with useClass := some "privateEntity", titleIII := some true, groundAreaMm2 := some ⟨area3000 + 1, 0⟩ }
#guard outside (evaluate .affected exams)
#guard value .elevatorRequired exams == some 1
#guard outside (evaluate .elevatorRequired { exams with groundAreaMm2 := some ⟨area3000, 0⟩ })
#guard review (evaluate .elevatorRequired { exams with groundAreaMm2 := some ⟨area3000, 1⟩ })
#guard (evaluate .elevatorRequired { exams with titleIII := none }).isNone
#guard review (evaluate .elevatorRequired { exams with titleIII := some false })
#guard value .elevatorRequired { exams with useClass := some "commercial" } == some 1

private def listed : Record :=
  { base with useClass := some "shoppingMall", groundAreaMm2 := none, interiorHeightUm := none }
#guard value .elevatorRequired listed == some 1
#guard value .elevatorRequired { listed with useClass := some "shoppingCenter" } == some 1
#guard value .elevatorRequired { listed with useClass := some "healthCareOffice" } == some 1
#guard value .elevatorRequired { listed with useClass := some "government", titleII := some true } == some 1
#guard (evaluate .elevatorProvided listed).isNone
#guard value .elevatorProvided { listed with elevatorProvided := some true } == some 1
#guard value .elevatorProvided { listed with elevatorProvided := some false } == some 0
#guard (evaluate .elevatorProvided { listed with elevatorException := none, elevatorProvided := some false }).isNone
#guard review (evaluate .elevatorProvided { listed with elevatorException := some true, elevatorProvided := some false })
#guard outside (evaluate .elevatorProvided { base with elevatorProvided := some false })
#guard (fromJson? (α := Record) (toJson exams)).toOption.map (value .elevatorRequired) == some (some 1)
#guard ((metrics .elevatorRequired exams).getObjValAs? Nat "areaTriggerMm2").toOption == some area3000
#guard ((metrics .affected exams).getObjValAs? Nat "areaTriggerMm2").toOption == some area4000
#guard metrics .affected base == metrics .affected { base with recordRef := some "private" }

end Oregon.Building.AccessScope
