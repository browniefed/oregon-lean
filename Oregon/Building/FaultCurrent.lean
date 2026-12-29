import Oregon.Building.Equipment

/-! 2026 OESC Table 1-E, 110.24(A) and 110.24(B), page 3. Experimental record
    checks for available fault current marking at service equipment in other
    than dwelling units. Oregon adds two exceptions to 110.24(A), for temporary
    service energization and for utility-provided fault-current values. Both are
    routed to separate review. Oregon does not adopt the 110.24(B) exception, so
    a claim of it changes no result. Whether a modification affects available
    fault current, whether equipment ratings are sufficient and whether a marking
    complies with 110.21(B) enter only as reviewed attestations. No rating is
    inferred or compared here. Section 110.10 is outside scope. -/
namespace Oregon.Building.FaultCurrent
open Lean Equipment

inductive Check where
  | marking | documentation | modification
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  /-- The record covers service equipment at other than a dwelling unit. -/
  scope11024Confirmed : Option Bool := none
  /-- The service is a temporary service, 110.24(A) Exception No. 1. -/
  temporaryService : Option Bool := none
  /-- The marked value is a figure provided by the serving utility, 110.24(A) Exception No. 2. -/
  utilityValueUsed : Option Bool := none
  /-- The service equipment carries a field marking of the available fault current. -/
  faultCurrentMarked : Option Bool := none
  /-- The field marking is legible. -/
  markingLegible : Option Bool := none
  /-- The field marking includes the date the fault-current calculation was performed. -/
  calculationDateMarked : Option Bool := none
  /-- Reviewed attestation that the field marking complies with 110.21(B). -/
  marking11021BAttested : Option Bool := none
  /-- The fault-current calculation is documented. -/
  calculationDocumented : Option Bool := none
  /-- The calculation is available to those authorized to design, install, inspect,
      maintain or operate the system. -/
  calculationAvailable : Option Bool := none
  /-- Reviewed attestation on whether a modification to the installation affects
      the available fault current at the service. -/
  modificationAffectsFaultCurrent : Option Bool := none
  /-- The available fault current was verified or recalculated after the modification. -/
  faultCurrentReverified : Option Bool := none
  /-- Reviewed attestation that the service equipment ratings are sufficient for the
      available fault current at the line terminals. -/
  ratingsSufficientAttested : Option Bool := none
  /-- The field marking reflects the available fault current after the modification. -/
  markingReflectsCurrentValue : Option Bool := none
  /-- The record claims the 110.24(B) exception, which Oregon does not adopt.
      Reported only. It never changes a result. -/
  exception11024BClaimed : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun s => !s.trimAscii.isEmpty))
  if !(← r.scope11024Confirmed) then
    return .outside "This equipment is outside the confirmed 110.24 scope of service equipment at other than dwelling units."
  if ← r.temporaryService then
    return .review "Review the temporary service energization under 110.24(A) Exception No. 1 separately."
  match k with
  | .marking =>
    if ← r.utilityValueUsed then
      return .review "Review the utility-provided fault-current value under 110.24(A) Exception No. 2 separately."
    if !(← r.faultCurrentMarked) then
      return .failed "The record identifies no field marking of available fault current on the service equipment."
    assess "The service equipment is legibly field marked with the available fault current and the calculation date."
      [(r.markingLegible, "legibility of the field marking"),
       (r.calculationDateMarked, "fault-current calculation date on the field marking"),
       (r.marking11021BAttested, "reviewed 110.21(B) compliance of the field marking")]
  | .documentation =>
    if ← r.utilityValueUsed then
      return .review "Review the utility-provided fault-current value under 110.24(A) Exception No. 2 separately."
    assess "The fault-current calculation is documented and available to authorized persons."
      [(r.calculationDocumented, "documentation of the fault-current calculation"),
       (r.calculationAvailable, "availability of the calculation to authorized persons")]
  | .modification =>
    if !(← r.modificationAffectsFaultCurrent) then
      return .outside "No reviewed modification affecting the available fault current at the service is recorded."
    if r.faultCurrentMarked == some false && r.markingReflectsCurrentValue == some true then
      return .review "Reconcile the claimed updated marking with its reported absence."
    assess "The available fault current was reverified after the modification, with ratings reviewed and the marking current."
      [(r.faultCurrentReverified, "verification or recalculation of the available fault current"),
       (r.ratingsSufficientAttested, "reviewed sufficiency of the service equipment ratings"),
       (r.markingReflectsCurrentValue, "field marking adjusted to the current available fault current")]

theorem unconfirmed (k : Check) (r : Record) (h : r.recordConfirmed ≠ some true) :
    evaluate k r = none := by
  simp [evaluate, guard, h]

theorem missing_inventory (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by
  simp [evaluate, guard, h]

theorem missing_scope (k : Check) (r : Record) (h : r.scope11024Confirmed = none) :
    evaluate k r = none := by
  simp [evaluate, guard, h]

theorem scope_required (k : Check) (r : Record) (reason : String)
    (h : evaluate k r = some (.met reason)) :
    r.recordConfirmed = some true ∧ r.inventoryConfirmed = some true ∧
    r.scope11024Confirmed = some true ∧ r.temporaryService = some false := by
  unfold evaluate at h
  simp [guard, Option.bind_eq_some_iff] at h
  grind

theorem missing_scope_cannot_meet (k : Check) (r : Record) (reason : String)
    (h : r.scope11024Confirmed ≠ some true) :
    evaluate k r ≠ some (.met reason) := by
  intro ok
  exact h (scope_required k r reason ok).2.2.1

/-- A temporary service never yields a met finding. Exception No. 1 is reviewed separately. -/
theorem temporary_cannot_meet (k : Check) (r : Record) (reason : String)
    (h : r.temporaryService ≠ some false) :
    evaluate k r ≠ some (.met reason) := by
  intro ok
  exact h (scope_required k r reason ok).2.2.2

theorem marking_requires_all (r : Record) (reason : String)
    (h : evaluate .marking r = some (.met reason)) :
    r.utilityValueUsed = some false ∧ r.faultCurrentMarked = some true ∧
    r.markingLegible = some true ∧ r.calculationDateMarked = some true ∧
    r.marking11021BAttested = some true := by
  have ⟨hc, hi, hs, ht⟩ := scope_required .marking r reason h
  unfold evaluate at h
  simp [guard, hc, hi, hs, ht, assess, Option.bind_eq_some_iff] at h
  obtain ⟨_, h⟩ := h
  rcases hu : r.utilityValueUsed with _ | ⟨_ | _⟩ <;>
    rcases hm : r.faultCurrentMarked with _ | ⟨_ | _⟩ <;>
    rcases hl : r.markingLegible with _ | ⟨_ | _⟩ <;>
    rcases hd : r.calculationDateMarked with _ | ⟨_ | _⟩ <;>
    rcases hb : r.marking11021BAttested with _ | ⟨_ | _⟩ <;>
    simp [hu, hm, hl, hd, hb] at h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem documentation_requires_both (r : Record) (reason : String)
    (h : evaluate .documentation r = some (.met reason)) :
    r.utilityValueUsed = some false ∧ r.calculationDocumented = some true ∧
    r.calculationAvailable = some true := by
  have ⟨hc, hi, hs, ht⟩ := scope_required .documentation r reason h
  unfold evaluate at h
  simp [guard, hc, hi, hs, ht, assess, Option.bind_eq_some_iff] at h
  obtain ⟨_, h⟩ := h
  rcases hu : r.utilityValueUsed with _ | ⟨_ | _⟩ <;>
    rcases hd : r.calculationDocumented with _ | ⟨_ | _⟩ <;>
    rcases ha : r.calculationAvailable with _ | ⟨_ | _⟩ <;>
    simp [hu, hd, ha] at h
  exact ⟨rfl, rfl, rfl⟩

theorem modification_requires_all (r : Record) (reason : String)
    (h : evaluate .modification r = some (.met reason)) :
    r.modificationAffectsFaultCurrent = some true ∧ r.faultCurrentReverified = some true ∧
    r.ratingsSufficientAttested = some true ∧ r.markingReflectsCurrentValue = some true := by
  have ⟨hc, hi, hs, ht⟩ := scope_required .modification r reason h
  unfold evaluate at h
  simp [guard, hc, hi, hs, ht, assess, Option.bind_eq_some_iff] at h
  obtain ⟨_, h⟩ := h
  rcases hm : r.modificationAffectsFaultCurrent with _ | ⟨_ | _⟩ <;>
    rcases hv : r.faultCurrentReverified with _ | ⟨_ | _⟩ <;>
    rcases hs : r.ratingsSufficientAttested with _ | ⟨_ | _⟩ <;>
    rcases hk : r.markingReflectsCurrentValue with _ | ⟨_ | _⟩ <;>
    simp [hm, hv, hs, hk] at h <;> try (split at h <;> simp_all)

/-- Oregon does not adopt the 110.24(B) exception. Claiming it changes no result. -/
theorem exception_gives_no_relief (k : Check) (r : Record) (claim : Option Bool) :
    evaluate k { r with exception11024BClaimed := claim } = evaluate k r := rfl

/-- Boolean inspection fields only. No record reference or free-form text is returned. -/
def metrics (k : Check) (r : Record) : Json :=
  let fields := match k with
    | .marking => [("utilityValueUsed", toJson r.utilityValueUsed),
                   ("faultCurrentMarked", toJson r.faultCurrentMarked),
                   ("markingLegible", toJson r.markingLegible),
                   ("calculationDateMarked", toJson r.calculationDateMarked),
                   ("marking11021BAttested", toJson r.marking11021BAttested)]
    | .documentation => [("utilityValueUsed", toJson r.utilityValueUsed),
                         ("calculationDocumented", toJson r.calculationDocumented),
                         ("calculationAvailable", toJson r.calculationAvailable)]
    | .modification => [("modificationAffectsFaultCurrent", toJson r.modificationAffectsFaultCurrent),
                        ("faultCurrentReverified", toJson r.faultCurrentReverified),
                        ("ratingsSufficientAttested", toJson r.ratingsSufficientAttested),
                        ("markingReflectsCurrentValue", toJson r.markingReflectsCurrentValue),
                        ("exception11024BClaimed", toJson r.exception11024BClaimed)]
  Json.mkObj ([("scope11024Confirmed", toJson r.scope11024Confirmed),
               ("temporaryService", toJson r.temporaryService)] ++ fields)

private def sample : Record :=
  { recordRef := some "SE-1", recordConfirmed := some true, inventoryConfirmed := some true,
    scope11024Confirmed := some true, temporaryService := some false,
    utilityValueUsed := some false, faultCurrentMarked := some true,
    markingLegible := some true, calculationDateMarked := some true,
    marking11021BAttested := some true, calculationDocumented := some true,
    calculationAvailable := some true, modificationAffectsFaultCurrent := some true,
    faultCurrentReverified := some true, ratingsSufficientAttested := some true,
    markingReflectsCurrentValue := some true, exception11024BClaimed := some false }

private def score (k : Check) (r : Record) := (evaluate k r).map Finding.value

#guard score .marking sample == some (some 1)
#guard score .documentation sample == some (some 1)
#guard score .modification sample == some (some 1)

#guard score .marking { sample with faultCurrentMarked := some false } == some (some 0)
#guard score .marking { sample with faultCurrentMarked := some false, markingLegible := none } == some (some 0)
#guard score .marking { sample with markingLegible := some false } == some (some 0)
#guard score .marking { sample with calculationDateMarked := some false } == some (some 0)
#guard score .marking { sample with marking11021BAttested := some false } == some (some 0)
#guard score .documentation { sample with calculationDocumented := some false } == some (some 0)
#guard score .documentation { sample with calculationAvailable := some false } == some (some 0)
#guard score .modification { sample with faultCurrentReverified := some false } == some (some 0)
#guard score .modification { sample with ratingsSufficientAttested := some false } == some (some 0)
#guard score .modification { sample with markingReflectsCurrentValue := some false } == some (some 0)

-- The unadopted 110.24(B) exception neither rescues a failure nor blocks a pass.
#guard score .modification
  { sample with exception11024BClaimed := some true, faultCurrentReverified := some false } == some (some 0)
#guard score .modification { sample with exception11024BClaimed := some true } == some (some 1)
#guard score .modification { sample with exception11024BClaimed := none } == some (some 1)

#guard evaluate .marking { sample with recordConfirmed := some false } == none
#guard evaluate .marking { sample with inventoryConfirmed := none } == none
#guard evaluate .marking { sample with recordRef := some "  " } == none
#guard evaluate .marking { sample with recordRef := none } == none
#guard evaluate .marking { sample with scope11024Confirmed := none } == none
#guard evaluate .marking { sample with scope11024Confirmed := some false } ==
  some (.outside "This equipment is outside the confirmed 110.24 scope of service equipment at other than dwelling units.")
#guard evaluate .marking { sample with temporaryService := none } == none
#guard evaluate .modification { sample with temporaryService := some true } ==
  some (.review "Review the temporary service energization under 110.24(A) Exception No. 1 separately.")
#guard evaluate .marking { sample with utilityValueUsed := none } == none
#guard evaluate .marking { sample with utilityValueUsed := some true } ==
  some (.review "Review the utility-provided fault-current value under 110.24(A) Exception No. 2 separately.")
#guard evaluate .documentation { sample with utilityValueUsed := some true } ==
  some (.review "Review the utility-provided fault-current value under 110.24(A) Exception No. 2 separately.")
-- A utility figure does not defer a missing marking into a pass, and 110.24(B) still applies to it.
#guard score .marking { sample with utilityValueUsed := some true, faultCurrentMarked := some false } == some none
#guard score .modification { sample with utilityValueUsed := some true } == some (some 1)
#guard score .modification
  { sample with utilityValueUsed := none, faultCurrentReverified := some false } == some (some 0)
#guard evaluate .marking { sample with faultCurrentMarked := none } == none
#guard evaluate .marking { sample with marking11021BAttested := none } == none
#guard evaluate .documentation { sample with calculationAvailable := none } == none
#guard evaluate .modification { sample with modificationAffectsFaultCurrent := none } == none
#guard evaluate .modification { sample with modificationAffectsFaultCurrent := some false } ==
  some (.outside "No reviewed modification affecting the available fault current at the service is recorded.")
#guard evaluate .modification { sample with ratingsSufficientAttested := none } == none
#guard ((metrics .marking sample).getObjVal? "recordRef").toOption.isNone
#guard ((metrics .modification sample).getObjVal? "exception11024BClaimed").toOption.isSome

end Oregon.Building.FaultCurrent
