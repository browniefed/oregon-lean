import Oregon.Building.Equipment

/-! Oregon BCD interpretation 24-01 for the 2026 OPSC. A confirmed
    horizontal wet vent with one reviewed water closet connection.
    The fitting inlet does not determine which connection is last. -/
namespace Oregon.Building.WetVent
open Lean Equipment

inductive Check where
  | lastConnection
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  horizontalWetVent : Option Bool := none
  fitting : Option String := none
  inlet : Option String := none
  boundaryConfirmed : Option Bool := none
  fixtureConnectionsConfirmed : Option Bool := none
  downstreamConnections : Option Nat := none
  deriving FromJson, ToJson, Inhabited

def evaluate (_ : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun s => !s.trimAscii.isEmpty))
  if !(← r.horizontalWetVent) then return .outside "Check the applicable vent system separately."
  guard (r.boundaryConfirmed == some true && r.fixtureConnectionsConfirmed == some true)
  let fitting ← r.fitting
  if fitting != "wye" && fitting != "combination" then
    return .review "Verify that this fitting is covered by the interpretation."
  let inlet ← r.inlet
  if inlet != "run" && inlet != "branch" then
    return .review "Verify the inlet used at the closet connection."
  if (← r.downstreamConnections) == 0 then
    return .met "The closet joins at the last fixture connection on the reviewed wet vent."
  return .failed "Another fixture joins the reviewed wet vent downstream of the closet."

theorem last_required (k : Check) (r : Record) (why : String)
    (h : evaluate k r = some (.met why)) : r.downstreamConnections = some 0 := by
  unfold evaluate at h
  simp [guard, Option.bind_eq_some_iff] at h
  obtain ⟨_, _, _, _, _, h⟩ := h
  split at h <;> simp [Option.bind_eq_some_iff] at h
  obtain ⟨_, _, h⟩ := h
  split at h <;> simp [Option.bind_eq_some_iff] at h
  grind

theorem inlet_independent (k : Check) (r : Record) :
    evaluate k {r with inlet := some "run"} =
    evaluate k {r with inlet := some "branch"} := by
  simp [evaluate]

theorem missing_boundary (k : Check) (r : Record) (h : r.boundaryConfirmed = none)
    (e : r.horizontalWetVent = some true) : evaluate k r = none := by
  simp [evaluate, h, e, guard]

def metrics (_ : Check) (r : Record) : Json :=
  Json.mkObj [("downstreamConnections", toJson r.downstreamConnections),
              ("branchInlet", toJson (r.inlet.map (· == "branch")))]

end Oregon.Building.WetVent
