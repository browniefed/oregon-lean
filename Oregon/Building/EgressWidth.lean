import Oregon.Building.EgressVolume

/-! OFC §1005. Capacity applies to the assigned design load at the
    surveyed component. Keep the separate component minimum visible. -/
namespace Oregon.Building.EgressWidth
open Lean Equipment
open Garage (Reading)

inductive Check where
  | component | stair | other | continuity
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  authorityConfirmed : Option Bool := none
  newConstruction : Option Bool := none
  residentialException : Option Bool := none
  assemblyOrAlternate : Option Bool := none
  isStair : Option Bool := none
  storyBasisConfirmed : Option Bool := none
  assignmentConfirmed : Option Bool := none
  servedLoad : Option Nat := none
  basis : Option String := none
  basisConfirmed : Option Bool := none
  groupHOrI2 : Option Bool := none
  sprinklerThroughout : Option Bool := none
  emergencyVoice : Option Bool := none
  clearWidthUm : Option Reading := none
  componentSection : Option String := none
  componentMinimumUm : Option Nat := none
  componentMinimumConfirmed : Option Bool := none
  maintainedToPublicWay : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def factor (stair reduced si : Bool) : Nat :=
  if stair && !reduced then (if si then 7600 else 7620)
  else if stair || !reduced then (if si then 5100 else 5080)
  else if si then 3800 else 3810

def rate (r : Record) : Option Nat := do
  let stair ← r.isStair
  let basis ← r.basis
  guard (basis == "SI" || basis == "US")
  if ← r.groupHOrI2 then return factor stair false (basis == "SI")
  let sprinkler ← r.sprinklerThroughout
  let voice ← r.emergencyVoice
  return factor stair (sprinkler && voice) (basis == "SI")

def threshold (k : Check) (r : Record) : Option Nat := do
  if k == .continuity then none
  else if k == .component then
    guard (r.componentMinimumConfirmed == some true)
    let citation ← r.componentSection
    let parts := citation.splitOn "."
    guard (parts.length ≥ 2 && parts.all fun part => !part.isEmpty && part.toList.all Char.isDigit)
    let n ← r.componentMinimumUm
    guard (n > 0)
    return n
  else
    let stair ← r.isStair
    guard ((k == .stair) == stair && r.assignmentConfirmed == some true)
    if stair then guard (r.storyBasisConfirmed == some true)
    guard (r.basisConfirmed == some true)
    let n ← r.servedLoad
    guard (n > 0)
    return (← rate r) * n

def compareWidth (x : Reading) (n : Nat) : Finding :=
  if x.low ≥ n then .met "The full clear span interval meets this width."
  else if x.high < n then .failed "Even the upper width estimate falls short."
  else .review "Resolve uncertainty at the required width."

theorem width_sound (x : Reading) (n w : Nat) (h : x.low ≤ w ∧ w ≤ x.high) :
    ((compareWidth x n).value = some 1 → w ≥ n) ∧
    ((compareWidth x n).value = some 0 → w < n) := by
  unfold compareWidth
  repeat' split
  all_goals simp_all [Finding.value] <;> omega

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.authorityConfirmed == some true && r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.newConstruction) then return .review "Check existing egress and alteration requirements."
  if ← r.residentialException then return .outside "Use the residential egress provisions."
  if ← r.assemblyOrAlternate then return .review "Review assembly and alternative capacity rules."
  if k == .continuity then
    return ← EgressVolume.verify r.maintainedToPublicWay "The route loses required width or capacity before the public way."
  if k != .component then
    let stair ← r.isStair
    if (k == .stair) != stair then return .outside "This factor applies to a different component."
  let x ← r.clearWidthUm
  guard (x.low > 0)
  return compareWidth x (← threshold k r)

theorem hazard_rate (r : Record) (h : r.groupHOrI2 = some true)
    (s : Bool) (hs : r.isStair = some s) (b : String) (hb : r.basis = some b)
    (valid : b = "SI" ∨ b = "US") :
    rate r = some (factor s false (b == "SI")) := by
  rcases valid with rfl | rfl <;> simp [rate, hs, hb, h, guard]

def metrics (k : Check) (r : Record) : Json :=
  if k == .continuity then Json.mkObj []
  else Json.mkObj <| [("clearWidthUm",toJson r.clearWidthUm), ("requiredUm",toJson (threshold k r))] ++
    if k == .component then [("componentSection",toJson r.componentSection)] else [("servedLoad",toJson r.servedLoad), ("umPerPerson",toJson (rate r))]

end Oregon.Building.EgressWidth
