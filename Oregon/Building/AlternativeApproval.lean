import Oregon.Building.Equipment

/-! BCD interpretation 94-05. One local decision for one proposal and use.
    The record cannot authorize an alternative or override a prescriptive check. -/
namespace Oregon.Building.AlternativeApproval
open Lean Equipment

inductive Check where
  | mechanical | structural | residential
  deriving DecidableEq

def edition : Check → String
  | .mechanical => "2025 OMSC"
  | .structural => "2025 OSSC"
  | .residential => "2023 ORSC"

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  codeEdition : Option String := none
  alternative : Option Bool := none
  rulingUnresolved : Option Bool := none
  prohibited : Option Bool := none
  authorityConfirmed : Option Bool := none
  sameUse : Option Bool := none
  decision : Option String := none
  satisfactory : Option Bool := none
  codeIntent : Option Bool := none
  quality : Option Bool := none
  strength : Option Bool := none
  effectiveness : Option Bool := none
  fireResistance : Option Bool := none
  durability : Option Bool := none
  safety : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def criteria (r : Record) : List (Option Bool × String) :=
  [(r.satisfactory, "suitability"), (r.codeIntent, "code intent"),
   (r.quality, "quality"), (r.strength, "strength"),
   (r.effectiveness, "effectiveness"), (r.fireResistance, "fire resistance"),
   (r.durability, "durability"), (r.safety, "safety")]

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun s => !s.trimAscii.isEmpty))
  if (← r.codeEdition) != edition k then return .review "Reconcile the edition of the local record."
  if !(← r.alternative) then return .outside "Use the prescribed product or design requirements."
  if ← r.rulingUnresolved then return .review "Resolve the open question of acceptability."
  if ← r.prohibited then return .failed "The proposed alternative is expressly prohibited."
  guard (r.authorityConfirmed == some true && r.sameUse == some true)
  match ← r.decision with
  | "denied" => return .failed "The local building official declined this alternative for this use."
  | "approved" =>
    let finding ← assess "The local approval and all required findings are documented." (criteria r)
    if finding.value != some 1 then
      return .review "Reconcile the approval with the adverse findings in its supporting record."
    return finding
  | _ => return .review "Obtain a final determination for this proposal from the local building official."

theorem approval_needed (k : Check) (r : Record) (reason : String)
    (h : evaluate k r = some (.met reason)) :
    r.prohibited = some false ∧ r.authorityConfirmed = some true ∧
    r.sameUse = some true ∧ r.decision = some "approved" := by
  unfold evaluate at h
  simp [guard, Option.bind_eq_some_iff] at h
  obtain ⟨_, _, _, h⟩ := h
  split at h <;> simp [Option.bind_eq_some_iff] at h
  obtain ⟨_, _, hp, ⟨ha, hu⟩, d, hd, h⟩ := h
  split at h <;> simp_all

def metrics (_ : Check) (r : Record) : Json :=
  Json.mkObj [("expresslyProhibited", toJson r.prohibited),
              ("localApproval", toJson (if r.prohibited == some true then none else r.decision.map (· == "approved")))]

end Oregon.Building.AlternativeApproval
