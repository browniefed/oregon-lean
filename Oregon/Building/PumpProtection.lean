import Oregon.Building.Garage

/-! 2026 OESC Table 1-E, p. 14, §422.5(A)(6). One reviewed sump or sewage
    pump. The exception addresses receptacle protection. Its effect on the
    appliance requires separate review. No device location is evaluated. -/
namespace Oregon.Building.PumpProtection
open Lean Equipment
open Garage (Reading)

inductive Check where
  | appliance | receptacle
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  pump : Option String := none
  connection : Option String := none
  phase : Option String := none
  milliVoltsToGround : Option Reading := none
  milliAmps : Option Reading := none
  exceptionClaimed : Option Bool := none
  singleReceptacle : Option Bool := none
  /-- A reviewer checked the exact warning on the receptacle. -/
  labelVerified : Option Bool := none
  /-- Reviewed Class A personnel protection for the pump, wherever provided. -/
  classAProtected : Option Bool := none
  deriving FromJson, ToJson, Inhabited

inductive Scope where
  | covered | excluded | uncertain
  deriving DecidableEq

def ratings (v a : Reading) : Scope :=
  if v.low > 150000 ∨ a.low > 60000 then .excluded
  else if v.high ≤ 150000 ∧ a.high ≤ 60000 then .covered
  else .uncertain

theorem ratings_sound (v a : Reading) (mv ma : Nat)
    (hv : v.low ≤ mv ∧ mv ≤ v.high) (ha : a.low ≤ ma ∧ ma ≤ a.high) :
    (ratings v a = .covered → mv ≤ 150000 ∧ ma ≤ 60000) ∧
    (ratings v a = .excluded → mv > 150000 ∨ ma > 60000) := by
  unfold ratings
  split
  · simp; omega
  · split <;> simp <;> omega

def scope (r : Record) : Option Scope := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  guard (["sump", "sewage"].contains (← r.pump))
  guard (["hardwired", "receptacle"].contains (← r.connection))
  guard (["single", "three"].contains (← r.phase))
  let v ← r.milliVoltsToGround
  let a ← r.milliAmps
  guard (v.low > 0 && a.low > 0)
  return ratings v a

private def appliance (r : Record) : Option Finding := do
  if ← r.classAProtected then return .met "The pump has Class A personnel protection."
  if ← r.exceptionClaimed then
    return .review "Review the claimed receptacle exception and its effect on Class A protection for the pump."
  return .failed "The pump lacks Class A personnel protection and no exception is claimed."

private def receptacle (r : Record) : Option Finding := do
  if !(← r.exceptionClaimed) then return .outside "No receptacle exception is claimed."
  if r.connection != some "receptacle" then
    return .failed "A hardwired pump has no receptacle supporting the claimed exception."
  let single ← r.singleReceptacle
  let labeled ← r.labelVerified
  if single && labeled then
    return .met "The single receptacle meets the labeling condition for the claimed receptacle exception."
  return .failed "The outlet count or warning label fails the claimed receptacle exception."

def evaluate (k : Check) (r : Record) : Option Finding := do
  match ← scope r with
  | .excluded => return .outside "The pump exceeds 150 V to ground or 60 A."
  | .uncertain => return .review "Resolve rating uncertainty at 150 V to ground or 60 A."
  | .covered =>
    match k with
    | .appliance => appliance r
    | .receptacle => receptacle r

def metrics (k : Check) (r : Record) : Json := Id.run do
  let some s := scope r | return Json.mkObj []
  let readings := [("milliVoltsToGround", toJson r.milliVoltsToGround),
    ("milliAmps", toJson r.milliAmps)]
  if s != .covered then return Json.mkObj readings
  let fields := match k with
    | .appliance => [("classAProtected", toJson r.classAProtected)]
    | .receptacle => [("receptacleConnected", toJson (r.connection == some "receptacle")),
        ("singleReceptacle", toJson r.singleReceptacle), ("labelVerified", toJson r.labelVerified)]
  return Json.mkObj (readings ++ [("exceptionClaimed", toJson r.exceptionClaimed)] ++ fields)

theorem unconfirmed (r : Record) (k : Check)
    (h : r.recordConfirmed ≠ some true ∨ r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by
  have invalid : scope r = none := by
    rcases h with h|h <;> simp [scope, guard, h]
  simp [evaluate, invalid]

theorem scored_scope (k : Check) (r : Record) (f : Finding)
    (h : evaluate k r = some f) (score : f.value ≠ none) : scope r = some .covered := by
  rcases hs : scope r with _ | ⟨_ | _ | _⟩ <;> simp [evaluate, hs] at h ⊢ <;>
    subst f <;> exact score rfl

theorem appliance_exact (r : Record) (hs : scope r = some .covered) :
    ((evaluate .appliance r).bind Finding.value = some 1 ↔ r.classAProtected = some true) ∧
    ((evaluate .appliance r).bind Finding.value = some 0 ↔
      r.classAProtected = some false ∧ r.exceptionClaimed = some false) := by
  rcases hp : r.classAProtected with _ | ⟨_ | _⟩ <;>
    rcases hc : r.exceptionClaimed with _ | ⟨_ | _⟩ <;>
    simp [evaluate, hs, appliance, hp, hc, Finding.value]

theorem claimed_unprotected_review (r : Record) (hs : scope r = some .covered)
    (hc : r.exceptionClaimed = some true) (hp : r.classAProtected = some false) :
    ∃ reason, evaluate .appliance r = some (.review reason) := by
  simp [evaluate, hs, appliance, hp, hc]

theorem receptacle_exact (r : Record) (hs : scope r = some .covered) :
    (evaluate .receptacle r).bind Finding.value = some 1 ↔
      r.exceptionClaimed = some true ∧ r.connection = some "receptacle" ∧
      r.singleReceptacle = some true ∧ r.labelVerified = some true := by
  rcases hc : r.exceptionClaimed with _ | ⟨_ | _⟩ <;>
    simp [evaluate, hs, receptacle, hc, Finding.value]
  by_cases hr : r.connection = some "receptacle"
  · rcases r.singleReceptacle with _ | ⟨_ | _⟩ <;>
      rcases r.labelVerified with _ | ⟨_ | _⟩ <;>
      simp [hr, Finding.value]
  · simp [hr, Finding.value]

private def tag (k : Check) (r : Record) : String :=
  match evaluate k r with
  | none => "missing"
  | some (.met _) => "met"
  | some (.failed _) => "failed"
  | some (.review _) => "review"
  | some (.outside _) => "outside"

private def sample : Record :=
  { recordRef := some "private", recordConfirmed := some true, inventoryConfirmed := some true,
    pump := some "sump", connection := some "hardwired", phase := some "single",
    milliVoltsToGround := some ⟨150000, 0⟩, milliAmps := some ⟨60000, 0⟩,
    exceptionClaimed := some false, classAProtected := some true }

private def claim : Record :=
  { sample with
    pump := some "sewage", phase := some "three", connection := some "receptacle",
    exceptionClaimed := some true, singleReceptacle := some true, labelVerified := some true,
    classAProtected := some false }

#guard tag .appliance sample == "met"
#guard tag .appliance { sample with classAProtected := some false } == "failed"
#guard tag .appliance { sample with classAProtected := none } == "missing"
#guard tag .receptacle sample == "outside"
#guard tag .receptacle claim == "met"
#guard tag .appliance claim == "review"
#guard tag .appliance { claim with classAProtected := some true } == "met"
#guard tag .appliance { claim with exceptionClaimed := none } == "missing"
#guard tag .appliance { claim with labelVerified := some false } == "review"
#guard tag .receptacle { claim with labelVerified := some false } == "failed"
#guard tag .receptacle { claim with singleReceptacle := some false } == "failed"
#guard tag .receptacle { claim with connection := some "hardwired" } == "failed"
#guard tag .receptacle { claim with labelVerified := none } == "missing"
#guard tag .receptacle { claim with singleReceptacle := none } == "missing"
#guard tag .receptacle { claim with classAProtected := none } == "met"

#guard [Check.appliance, .receptacle].all fun k =>
  tag k { claim with milliVoltsToGround := some ⟨150001, 0⟩ } == "outside" &&
  tag k { claim with milliAmps := some ⟨60001, 0⟩ } == "outside" &&
  tag k { claim with milliVoltsToGround := some ⟨150001, 1⟩ } == "review" &&
  tag k { claim with milliAmps := some ⟨60000, 1⟩ } == "review" &&
  tag k { claim with milliVoltsToGround := some ⟨0, 0⟩ } == "missing" &&
  tag k { claim with milliAmps := some ⟨1, 1⟩ } == "missing" &&
  tag k { claim with recordRef := some "  " } == "missing" &&
  tag k { claim with pump := some "other" } == "missing" &&
  tag k { claim with phase := some "two" } == "missing" &&
  tag k { claim with connection := some "unknown" } == "missing"

#guard (metrics .appliance { sample with inventoryConfirmed := none }).compress == "{}"
#guard !(metrics .receptacle claim).compress.contains "private"

end Oregon.Building.PumpProtection
