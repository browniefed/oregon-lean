import Oregon.Building.Garage

/-! 2025 OFC §§1004.5, 1004.5.1 and 1004.9, sample pp. 4–6 (printed 192–194).
    Each record covers one space and one area basis. Reviewers supply the
    applicable factor externally. A density finding alone cannot authorize
    an increase or establish compliance with other egress requirements. -/
namespace Oregon.Building.OccupantLoad
open Lean Equipment
open Garage (Reading)

inductive Check where
  | minimum | increase | diagram | posting | sign
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  authorityConfirmed : Option Bool := none
  newConstruction : Option Bool := none
  residentialException : Option Bool := none
  /-- One indoor function with an ordinary listed numeric factor.
      Excludes mixed, hybrid, special and unlisted calculations. -/
  ordinaryListedFunction : Option Bool := none
  fixedSeats : Option Bool := none
  approvedReduction : Option Bool := none
  factorFt2 : Option Nat := none
  /-- An independent reviewer verified the factor for this function. -/
  factorConfirmed : Option Bool := none
  /-- "gross" or "net" for the selected row, "occupiable" for an increase. -/
  areaBasis : Option String := none
  /-- The reviewer matched the survey to the applicable area definition. -/
  areaBasisConfirmed : Option Bool := none
  areaMm2 : Option Reading := none
  designLoad : Option Nat := none
  increaseRequested : Option Bool := none
  /-- Approval covers the other code requirements at the proposed load. -/
  increaseApproved : Option Bool := none
  basis : Option String := none
  basisConfirmed : Option Bool := none
  submissionRequired : Option Bool := none
  postingRequired : Option Bool := none
  /-- Approval of the layout documenting this increase. -/
  diagramApproved : Option Bool := none
  diagramSubmitted : Option Bool := none
  diagramPosted : Option Bool := none
  assembly : Option Bool := none
  loadPosted : Option Bool := none
  conspicuous : Option Bool := none
  /-- At the main exit or exit access doorway of this space. -/
  nearExit : Option Bool := none
  configurationsCovered : Option Bool := none
  signApproved : Option Bool := none
  legible : Option Bool := none
  permanent : Option Bool := none
  /-- Maintained by the owner or the owner's authorized agent. -/
  maintained : Option Bool := none
  deriving FromJson, ToJson, Inhabited

/-- Hundredths of a square millimetre per square foot, exactly. -/
def ft2Scaled : Nat := 9290304

def minimum (area : Reading) (factor load : Nat) : Finding :=
  if 100 * area.high ≤ load * factor * ft2Scaled then
    .met "The proposed load covers the full area interval at the verified factor."
  else if 100 * area.low > load * factor * ft2Scaled then
    .failed "The proposed load falls short even at the smallest surveyed area."
  else .review "Resolve area uncertainty at the minimum load."

theorem minimum_sound (area : Reading) (factor load a : Nat)
    (h : area.low ≤ a ∧ a ≤ area.high) :
    ((minimum area factor load).value = some 1 → 100 * a ≤ load * factor * 9290304) ∧
    ((minimum area factor load).value = some 0 → 100 * a > load * factor * 9290304) := by
  unfold minimum ft2Scaled
  repeat' split
  all_goals simp_all [Finding.value] <;> omega

/-- Minimum occupiable area per person, in hundredths of a square millimetre.
    The published metric threshold is independent of the US conversion. -/
def increaseLimit : Option String → Option Nat
  | some "US" => some (7 * ft2Scaled)
  | some "SI" => some 65000000
  | _ => none

def increase (area : Reading) (limit load : Nat) : Finding :=
  if load * limit ≤ 100 * area.low then
    .met "The increased load fits the smallest surveyed occupiable area."
  else if load * limit > 100 * area.high then
    .failed "The increased load exceeds the density cap throughout the survey interval."
  else .review "Resolve occupiable area uncertainty at the density cap."

theorem increase_sound (area : Reading) (limit load a : Nat)
    (h : area.low ≤ a ∧ a ≤ area.high) :
    ((increase area limit load).value = some 1 → load * limit ≤ 100 * a) ∧
    ((increase area limit load).value = some 0 → load * limit > 100 * a) := by
  unfold increase
  repeat' split
  all_goals simp_all [Finding.value] <;> omega

/-- Reject unsupported input pairs. The function match remains an
    independent review, including table notes and hybrid uses. -/
def supported (areaBasis : String) (f : Nat) : Bool :=
  match areaBasis with
  | "net" => [5,7,15,20,30,35,40,50].contains f
  | "gross" => [11,15,20,50,60,100,120,150,200,240,300,500].contains f
  | _ => false

/-- Even the smallest credible area needs fewer people than proposed. -/
def possibleIncrease (r : Record) : Bool :=
  match r.areaMm2, r.designLoad, r.factorFt2 with
  | some a, some n, some f => n > 1 && (n - 1) * f * ft2Scaled ≥ 100 * a.low
  | _, _, _ => false

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.authorityConfirmed == some true && r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.newConstruction) then return .review "Check existing egress and alteration requirements."
  if ← r.residentialException then return .outside "Use the residential egress provisions."
  match k with
  | .minimum =>
    if !(← r.ordinaryListedFunction) then return .review "Review the function and calculation method."
    if ← r.fixedSeats then return .review "Use the fixed seating calculation."
    if ← r.approvedReduction then return .review "Review the approved reduced load separately."
    guard (r.factorConfirmed == some true && r.areaBasisConfirmed == some true)
    if !["gross", "net"].contains (← r.areaBasis) then
      return .review "Match the surveyed area basis to the verified factor."
    let factor ← r.factorFt2
    let area ← r.areaMm2
    let load ← r.designLoad
    guard (factor > 0 && area.low > 0 && load > 0)
    if !supported (← r.areaBasis) factor then return .review "Verify the factor and area basis pair."
    if possibleIncrease r && r.increaseRequested != some true then
      return .review "Reconcile the possible increase and review the occupiable area limit."
    return minimum area factor load
  | .increase =>
    if !(← r.increaseRequested) then
      if possibleIncrease r then return .review "Reconcile the apparent load increase."
      return .outside "No load increase was requested."
    if !(← r.increaseApproved) then return .review "Confirm approval for the increased design load."
    guard (r.areaBasisConfirmed == some true)
    if (← r.areaBasis) != "occupiable" then return .review "Survey the occupiable floor area."
    guard (r.basisConfirmed == some true)
    let limit ← increaseLimit r.basis
    let area ← r.areaMm2
    let load ← r.designLoad
    guard (area.low > 0 && load > 0)
    return increase area limit load
  | .diagram =>
    if !(← r.increaseRequested) then
      if possibleIncrease r then return .review "Reconcile the apparent load increase."
      return .outside "No load increase was requested."
    let submit ← r.submissionRequired
    let post ← r.postingRequired
    if !submit && !post then return .outside "The official requires neither diagram action."
    assess "The approved diagram satisfies the required actions."
      [(r.diagramApproved, "diagram approval"),
       (if submit then r.diagramSubmitted else some true, "submission"),
       (if post then r.diagramPosted else some true, "posting")]
  | .posting =>
    if !(← r.assembly) then return .outside "This space has no assembly occupancy."
    if !(← r.loadPosted) then return .failed "The assembly load is missing from the space."
    assess "The posted load covers the intended layouts at a visible exit location."
      [(r.conspicuous, "visibility"), (r.nearExit, "exit location"),
       (r.configurationsCovered, "loads for all intended layouts")]
  | .sign =>
    if !(← r.assembly) then return .outside "This space has no assembly occupancy."
    if !(← r.loadPosted) then return .outside "There is no posted sign to inspect."
    assess "The assembly sign meets the reviewed design and maintenance conditions."
      [(r.signApproved, "design approval"), (r.legible, "legibility"),
       (r.permanent, "permanence"), (r.maintained, "maintenance")]

theorem incomplete (k : Check) (r : Record) (h : r.authorityConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

def metrics (k : Check) (r : Record) : Json :=
  match k with
  | .minimum => Json.mkObj [("areaMm2", toJson r.areaMm2), ("designLoad", toJson r.designLoad),
      ("factorFt2", toJson r.factorFt2)]
  | .increase => Json.mkObj [("areaMm2", toJson r.areaMm2), ("designLoad", toJson r.designLoad),
      ("minimumHundredthsMm2PerPerson", toJson (increaseLimit r.basis))]
  | .diagram => Json.mkObj [("submissionRequired", toJson r.submissionRequired),
      ("postingRequired", toJson r.postingRequired)]
  | .posting | .sign => Json.mkObj []

end Oregon.Building.OccupantLoad
