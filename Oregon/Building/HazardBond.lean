import Oregon.Building.Equipment

/-! 2026 OESC Table 1-E, p. 1, NFPA 70 TIA 26-7, §506.30(A).
    One reviewed bonding point on an IfcCableCarrierSegment (CONDUITSEGMENT).
    A local finding establishes nothing about continuity along the rest of the path. -/
namespace Oregon.Building.HazardBond
open Lean Equipment

inductive Check where
  | method | provided
  deriving DecidableEq

structure Method where
  /-- "threadedHub" identifies a hub on an enclosure. "other" identifies
      an installed means the reviewer confirmed cannot qualify. -/
  kind : Option String := none
  tight : Option Bool := none
  wrenchTight : Option Bool := none
  listed : Option Bool := none
  deriving FromJson, ToJson, Inhabited

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  /-- The reviewer included this point in Article 506 scope, including the
      applicable run to the service or separately derived system ground. -/
  zoneScope : Option Bool := none
  /-- The raceway is metal and normally carries no current. -/
  metalRaceway : Option Bool := none
  exceptionClaimed : Option Bool := none
  /-- All installed bonding means at this point. Exclude wire equipment
      grounding conductors. A wire alone therefore gives an empty list. -/
  methods : Option (List Method) := none
  deriving FromJson, ToJson, Inhabited

/-- The outer option validates the kind. The inner option records whether
    the evidence establishes or rules out qualification for that kind. -/
def Method.assessment (m : Method) : Option (Option Bool) := do
  match ← m.kind with
  | "threadedCoupling" | "threadedEntry" => return m.wrenchTight
  | "threadedHub" => return (do
      let wrench ← m.wrenchTight
      let listed ← m.listed
      return wrench && listed)
  | "threadlessCoupling" | "threadlessConnector" => return m.tight
  | "listedDevice" => return m.listed
  | "other" => return some false
  | _ => none

def inventory (r : Record) : Option (List (Option Bool)) := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  (← r.methods).mapM Method.assessment

def evaluate (k : Check) (r : Record) : Option Finding := do
  let results ← inventory r
  if r.exceptionClaimed == some true then
    return .review "Review the claimed §506.19 exception for this point."
  if !(← r.zoneScope) then return .outside "This point is outside the reviewed Article 506 scope."
  if !(← r.metalRaceway) then return .outside "The raceway is outside the selected metal raceway scope."
  guard (r.exceptionClaimed == some false)
  match k with
  | .provided =>
    if results.isEmpty then return .failed "No bonding means is installed at this point."
    return .met "The inventory identifies a bonding means at this point."
  | .method =>
    if results.contains (some true) then return .met "A bonding method qualifies at this point."
    if results.all (· == some false) then return .failed "No bonding method qualifies at this point."
    none

def metrics (_ : Check) (r : Record) : Json := Id.run do
  let some results := inventory r | return Json.mkObj []
  if r.zoneScope != some true || r.metalRaceway != some true || r.exceptionClaimed != some false then
    return Json.mkObj []
  return Json.mkObj [("methodCount", toJson results.length)]

theorem unconfirmed (k : Check) (r : Record)
    (h : r.recordConfirmed ≠ some true ∨ r.inventoryConfirmed ≠ some true ∨ r.methods = none) :
    evaluate k r = none := by
  have invalid : inventory r = none := by
    rcases h with h|h|h <;> simp [inventory, guard, h]
  simp [evaluate, invalid]

theorem unrecognized (k : Check) (r : Record) (ms : List Method) (m : Method)
    (hs : r.methods = some ms) (hm : m ∈ ms) (hu : m.assessment = none) :
    evaluate k r = none := by
  have blocked : ms.mapM Method.assessment = none := by
    clear hs
    induction ms with
    | nil => simp at hm
    | cons a ms ih =>
      rcases List.mem_cons.mp hm with rfl | h
      · simp [hu]
      · simp [ih h]
  have invalid : inventory r = none := by simp [inventory, hs, blocked]
  simp [evaluate, invalid]

theorem hub_exact (m : Method) (h : m.kind = some "threadedHub") :
    m.assessment = some (some true) ↔ m.wrenchTight = some true ∧ m.listed = some true := by
  simp [Method.assessment, h, Option.bind_eq_some_iff]

theorem provided_exact (r : Record) (qs : List (Option Bool)) (hi : inventory r = some qs)
    (hz : r.zoneScope = some true) (hm : r.metalRaceway = some true)
    (he : r.exceptionClaimed = some false) :
    ((evaluate .provided r).bind Finding.value = some 1 ↔ qs ≠ []) ∧
    ((evaluate .provided r).bind Finding.value = some 0 ↔ qs = []) := by
  cases qs <;> simp [evaluate, guard, hi, hz, hm, he, Finding.value]

theorem method_exact (r : Record) (qs : List (Option Bool)) (hi : inventory r = some qs)
    (hz : r.zoneScope = some true) (hm : r.metalRaceway = some true)
    (he : r.exceptionClaimed = some false) :
    ((evaluate .method r).bind Finding.value = some 1 ↔ some true ∈ qs) ∧
    ((evaluate .method r).bind Finding.value = some 0 ↔ ∀ q ∈ qs, q = some false) := by
  simp [evaluate, guard, hi, hz, hm, he, List.all_eq_true]
  split
  · simp [Finding.value]
    grind
  · split <;> simp_all [Finding.value] <;> assumption

private def tag (k : Check) (r : Record) : String :=
  match evaluate k r with
  | none => "missing"
  | some (.met _) => "met"
  | some (.failed _) => "failed"
  | some (.review _) => "review"
  | some (.outside _) => "outside"

private def sample (ms : List Method) : Record :=
  { recordRef := some "private", recordConfirmed := some true, inventoryConfirmed := some true,
    zoneScope := some true, metalRaceway := some true, exceptionClaimed := some false, methods := some ms }

private def hub : Method :=
  { kind := some "threadedHub", wrenchTight := some true, listed := some true }

private def other : Method := { kind := some "other" }

#guard [Check.method, .provided].all fun k =>
  let r := sample [hub]
  tag k r == "met" &&
  tag k (sample []) == "failed" &&
  tag k { r with recordRef := some "  " } == "missing" &&
  tag k { r with recordConfirmed := none } == "missing" &&
  tag k { r with inventoryConfirmed := some false } == "missing" &&
  tag k { r with methods := none } == "missing" &&
  tag k (sample [hub, {}]) == "missing" &&
  tag k (sample [hub, { kind := some "unknown" }]) == "missing" &&
  tag k { r with zoneScope := none } == "missing" &&
  tag k { r with metalRaceway := none } == "missing" &&
  tag k { r with zoneScope := some false } == "outside" &&
  tag k { r with metalRaceway := some false } == "outside" &&
  tag k { r with exceptionClaimed := none } == "missing" &&
  tag k { r with exceptionClaimed := some true } == "review" &&
  (metrics k { r with recordRef := none }).compress == "{}" &&
  (metrics k r).compress == "{\"methodCount\":1}" &&
  !(evaluate k r).any (fun f => f.reason.contains "private")

#guard ["threadedCoupling", "threadedEntry"].all fun kind =>
  tag .method (sample [{ kind := some kind, wrenchTight := some true }]) == "met" &&
  tag .method (sample [{ kind := some kind, wrenchTight := some false }]) == "failed" &&
  tag .method (sample [{ kind := some kind, tight := some true }]) == "missing"

#guard ["threadlessCoupling", "threadlessConnector"].all fun kind =>
  tag .method (sample [{ kind := some kind, tight := some true }]) == "met" &&
  tag .method (sample [{ kind := some kind, tight := some false }]) == "failed" &&
  tag .method (sample [{ kind := some kind, wrenchTight := some true }]) == "missing"

#guard tag .method (sample [{ kind := some "listedDevice", listed := some true }]) == "met"
#guard tag .method (sample [{ kind := some "listedDevice", listed := some false }]) == "failed"
#guard tag .method (sample [{ kind := some "listedDevice" }]) == "missing"
#guard tag .method (sample [{ hub with listed := some false }]) == "failed"
#guard tag .method (sample [{ hub with wrenchTight := some false }]) == "failed"
#guard tag .method (sample [{ hub with listed := none, wrenchTight := some false }]) == "missing"
#guard tag .method (sample [other]) == "failed"
#guard tag .provided (sample [other]) == "met"
#guard tag .provided (sample [{ hub with listed := none }]) == "met"
#guard tag .method (sample [other, { hub with wrenchTight := none }]) == "missing"
#guard tag .method (sample [{ hub with listed := none }, hub, other]) == "met"

end Oregon.Building.HazardBond
