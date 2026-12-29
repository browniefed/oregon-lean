import Oregon.Building.Equipment

/-! 2026 OESC Table 1-E, 760.41(B), page 22. Narrow record checks for a
    confirmed fire alarm branch circuit. Oregon removes the qualified-person-only
    access restriction, so it is excluded here. Section 760.121 is outside scope. -/
namespace Oregon.Building.FireAlarm
open Lean Equipment

inductive Check where
  | dedicated | location | marking | legibility | protection
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  scope76041Confirmed : Option Bool := none
  exceptionOrAlternate : Option Bool := none
  /-- The branch circuit supplies no other loads. -/
  noOtherLoads : Option Bool := none
  /-- Overcurrent device location is identified at the fire alarm control unit. -/
  ocpdLocationAtControlUnit : Option Bool := none
  /-- Overcurrent device location identification is permanent. -/
  ocpdLocationPermanent : Option Bool := none
  /-- The disconnecting means is identified in red. -/
  disconnectRed : Option Bool := none
  /-- Required exact disconnect wording is verified in the inspection record. -/
  disconnectWordingVerified : Option Bool := none
  /-- Red identification does not damage the overcurrent device. -/
  deviceUndamaged : Option Bool := none
  /-- Red identification does not obscure manufacturer markings. -/
  markingsUnobscured : Option Bool := none
  /-- The circuit is not supplied through GFCI protection. -/
  noGfciSupply : Option Bool := none
  /-- The circuit is not supplied through AFCI protection. -/
  noAfciSupply : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun s => !s.trimAscii.isEmpty))
  if !(← r.scope76041Confirmed) then
    return .outside "This circuit is outside the confirmed 760.41(B) branch-circuit scope."
  if ← r.exceptionOrAlternate then
    return .review "Review the claimed exception or alternate arrangement separately."
  match k with
  | .dedicated =>
    assess "The fire alarm branch circuit supplies no other loads."
      [(r.noOtherLoads, "exclusive fire alarm circuit supply")]
  | .location =>
    assess "The overcurrent device location is permanently identified at the fire alarm control unit."
      [(r.ocpdLocationAtControlUnit, "overcurrent device location identification at the fire alarm control unit"),
       (r.ocpdLocationPermanent, "permanence of overcurrent device location identification")]
  | .marking =>
    assess "The disconnecting means is identified in red with the required wording verified."
      [(r.disconnectRed, "red disconnect identification"),
       (r.disconnectWordingVerified, "required disconnect marking wording")]
  | .legibility =>
    if !(← r.disconnectRed) then
      return .review "Establish red disconnect identification before evaluating its effect on manufacturer markings."
    assess "The red identification leaves the device intact and the manufacturer markings legible."
      [(r.deviceUndamaged, "overcurrent device condition"),
       (r.markingsUnobscured, "unobscured manufacturer markings")]
  | .protection =>
    assess "The fire alarm branch circuit is supplied through neither GFCI nor AFCI protection."
      [(r.noGfciSupply, "absence of GFCI supply"),
       (r.noAfciSupply, "absence of AFCI supply")]

theorem unconfirmed (k : Check) (r : Record) (h : r.recordConfirmed ≠ some true) :
    evaluate k r = none := by
  simp [evaluate, guard, h]

theorem missing_inventory (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by
  simp [evaluate, guard, h]

theorem missing_scope (k : Check) (r : Record) (h : r.scope76041Confirmed = none) :
    evaluate k r = none := by
  simp [evaluate, guard, h]

theorem scope_required (k : Check) (r : Record) (reason : String)
    (h : evaluate k r = some (.met reason)) :
    r.recordConfirmed = some true ∧ r.inventoryConfirmed = some true ∧
    r.scope76041Confirmed = some true ∧ r.exceptionOrAlternate = some false := by
  unfold evaluate at h
  simp [guard, Option.bind_eq_some_iff] at h
  grind

theorem missing_scope_cannot_meet (k : Check) (r : Record) (reason : String)
    (h : r.scope76041Confirmed ≠ some true) :
    evaluate k r ≠ some (.met reason) := by
  intro ok
  exact h (scope_required k r reason ok).2.2.1

theorem marking_requires_both (r : Record) (reason : String)
    (h : evaluate .marking r = some (.met reason)) :
    r.disconnectRed = some true ∧ r.disconnectWordingVerified = some true := by
  have ⟨hc, hi, hs, he⟩ := scope_required .marking r reason h
  unfold evaluate at h
  simp [guard, hc, hi, hs, he, assess, Option.bind_eq_some_iff] at h
  obtain ⟨_, h⟩ := h
  rcases hr : r.disconnectRed with _ | ⟨_ | _⟩ <;>
    rcases hw : r.disconnectWordingVerified with _ | ⟨_ | _⟩ <;>
    simp [hr, hw] at h
  exact ⟨rfl, rfl⟩

theorem protection_requires_neither (r : Record) (reason : String)
    (h : evaluate .protection r = some (.met reason)) :
    r.noGfciSupply = some true ∧ r.noAfciSupply = some true := by
  have ⟨hc, hi, hs, he⟩ := scope_required .protection r reason h
  unfold evaluate at h
  simp [guard, hc, hi, hs, he, assess, Option.bind_eq_some_iff] at h
  obtain ⟨_, h⟩ := h
  rcases hg : r.noGfciSupply with _ | ⟨_ | _⟩ <;>
    rcases ha : r.noAfciSupply with _ | ⟨_ | _⟩ <;>
    simp [hg, ha] at h
  exact ⟨rfl, rfl⟩

/-- Boolean inspection fields only. No record reference or free-form text is returned. -/
def metrics (k : Check) (r : Record) : Json :=
  let fields := match k with
    | .dedicated => [("noOtherLoads", toJson r.noOtherLoads)]
    | .location => [("ocpdLocationAtControlUnit", toJson r.ocpdLocationAtControlUnit),
                    ("ocpdLocationPermanent", toJson r.ocpdLocationPermanent)]
    | .marking => [("disconnectRed", toJson r.disconnectRed),
                   ("disconnectWordingVerified", toJson r.disconnectWordingVerified)]
    | .legibility => [("disconnectRed", toJson r.disconnectRed),
                      ("deviceUndamaged", toJson r.deviceUndamaged),
                      ("markingsUnobscured", toJson r.markingsUnobscured)]
    | .protection => [("noGfciSupply", toJson r.noGfciSupply),
                      ("noAfciSupply", toJson r.noAfciSupply)]
  Json.mkObj ([("scope76041Confirmed", toJson r.scope76041Confirmed),
               ("exceptionOrAlternate", toJson r.exceptionOrAlternate)] ++ fields)

private def sample : Record :=
  { recordRef := some "FA-1", recordConfirmed := some true, inventoryConfirmed := some true,
    scope76041Confirmed := some true, exceptionOrAlternate := some false,
    noOtherLoads := some true, ocpdLocationAtControlUnit := some true,
    ocpdLocationPermanent := some true, disconnectRed := some true,
    disconnectWordingVerified := some true, deviceUndamaged := some true,
    markingsUnobscured := some true, noGfciSupply := some true, noAfciSupply := some true }

private def score (k : Check) (r : Record) := (evaluate k r).map Finding.value

#guard score .dedicated sample == some (some 1)
#guard score .location sample == some (some 1)
#guard score .marking sample == some (some 1)
#guard score .legibility sample == some (some 1)
#guard score .protection sample == some (some 1)

#guard score .dedicated { sample with noOtherLoads := some false } == some (some 0)
#guard score .location { sample with ocpdLocationAtControlUnit := some false } == some (some 0)
#guard score .location { sample with ocpdLocationPermanent := some false } == some (some 0)
#guard score .marking { sample with disconnectRed := some false } == some (some 0)
#guard score .marking { sample with disconnectWordingVerified := some false } == some (some 0)
#guard score .legibility { sample with deviceUndamaged := some false } == some (some 0)
#guard score .legibility { sample with markingsUnobscured := some false } == some (some 0)
#guard score .protection { sample with noGfciSupply := some false } == some (some 0)
#guard score .protection { sample with noAfciSupply := some false } == some (some 0)

#guard evaluate .dedicated { sample with recordConfirmed := some false } == none
#guard evaluate .dedicated { sample with inventoryConfirmed := none } == none
#guard evaluate .dedicated { sample with recordRef := some "  " } == none
#guard evaluate .dedicated { sample with scope76041Confirmed := none } == none
#guard evaluate .dedicated { sample with scope76041Confirmed := some false } ==
  some (.outside "This circuit is outside the confirmed 760.41(B) branch-circuit scope.")
#guard evaluate .dedicated { sample with exceptionOrAlternate := none } == none
#guard evaluate .dedicated { sample with exceptionOrAlternate := some true } ==
  some (.review "Review the claimed exception or alternate arrangement separately.")
#guard evaluate .legibility { sample with disconnectRed := some false } ==
  some (.review "Establish red disconnect identification before evaluating its effect on manufacturer markings.")
#guard evaluate .legibility { sample with disconnectRed := none } == none
#guard evaluate .protection { sample with noAfciSupply := none } == none
#guard ((metrics .dedicated sample).getObjVal? "recordRef").toOption.isNone

end Oregon.Building.FireAlarm
