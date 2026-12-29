import Oregon.Building.Equipment

/-! ORS 447.241 and BCD interpretation 14-01 (structural, 2025 update).
    One affected primary-function area and a verified same-path history.
    Cost evidence stays private. The strict comparison tests a claim,
    never the grant of relief or the accessibility of newly installed work. -/
namespace Oregon.Building.AccessTravel
open Lean Equipment

inductive Check where
  | basis | claim | priority | documents | equivalent | review
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  affectedBuilding : Option Bool := none
  alteration : Option Bool := none
  primaryFunctionAffected : Option Bool := none
  alternateOrException : Option Bool := none
  planRoute : Option Bool := none
  costBasisConfirmed : Option Bool := none
  historyConfirmed : Option Bool := none
  aggregationRequired : Option Bool := none
  currentCents : Option Nat := none
  priorCents : Option Nat := none
  claimedBasisCents : Option Nat := none
  pathCents : Option Nat := none
  disproportionClaimed : Option Bool := none
  choicesRequired : Option Bool := none
  greatestAccess : Option Bool := none
  /-- First unmet feasible priority and first selected priority, after
      excluding already accessible or inapplicable items in the survey. -/
  firstDue : Option String := none
  firstChosen : Option String := none
  ownerLetter : Option Bool := none
  barrierSurvey : Option Bool := none
  improvementSchedule : Option Bool := none
  implementationAgreement : Option Bool := none
  equivalentRemoval : Option Bool := none
  acceptanceConfirmed : Option Bool := none
  completionOrPeriodicReviewDue : Option Bool := none
  reviewDocumented : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def costs (k : Check) (r : Record) : Option Finding := do
  if k == .claim then
    if !(← r.disproportionClaimed) then return .outside "No disproportionate cost claim is being tested."
  guard (r.costBasisConfirmed == some true && r.historyConfirmed == some true)
  let current ← r.currentCents
  let stated ← r.claimedBasisCents
  let aggregate ← r.aggregationRequired
  let prior := r.priorCents.getD 0
  if current == 0 then return .review "Confirm a positive primary function project cost."
  if aggregate && r.priorCents.isNone then return ← none
  if aggregate != (prior > 0) then return .review "Reconcile the same-path history and prior costs."
  let total := current + prior
  if k == .basis then
    if stated == total then return .met "The stated cost basis matches the reviewed alteration history."
    return .failed "The stated basis differs from the required primary function cost total."
  if stated != total then return .review "Correct the cost basis before testing the claim."
  let cost ← r.pathCents
  if 4 * cost > total then return .met "The cost claim meets the numerical test. Confirm relief separately."
  return .failed "The cost of full access does not exceed the statutory share."

def order := ["parking", "entrance", "route", "restroom", "telephone", "fountain", "additional"]

def priority (r : Record) : Option Finding := do
  if !(← r.choicesRequired) then return .outside "The reviewed project requires no choice among elements."
  let due ← r.firstDue
  let selected ← r.firstChosen
  if !order.contains due || !order.contains selected then
    return .review "Identify the highest outstanding feasible element and first selection."
  if order.idxOf selected < order.idxOf due then return .review "Reconcile the outstanding priority inventory."
  assess "The first selection matches the reviewed priority."
    [(r.greatestAccess,"greatest access"),(some (due == selected),"first outstanding priority")]

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun x => !x.trimAscii.isEmpty))
  if !(← r.affectedBuilding) then return .outside "The surveyed area is outside the affected building scope."
  if !(← r.alteration) then return .outside "The record is outside this alteration screen."
  if !(← r.primaryFunctionAffected) then return .outside "The reviewed work does not affect primary function access or usability."
  if ← r.alternateOrException then return .review "Confirm special circumstances or a separate approval."
  let plan ← r.planRoute
  if plan != [Check.documents,.equivalent,.review].contains k then
    return .outside "The project is using another path of travel route."
  match k with
  | .basis | .claim => costs k r
  | .priority => priority r
  | .documents =>
    assess "The reviewed plan contains all listed document types."
      [(r.ownerLetter,"owner participation"),(r.barrierSurvey,"barrier survey"),
       (r.improvementSchedule,"improvements and timing"),(r.implementationAgreement,"implementation agreement")]
  | .equivalent =>
    assess "Equivalent or greater barrier removal was established."
      [(r.equivalentRemoval,"equivalent barrier removal")]
  | .review =>
    if !(← r.acceptanceConfirmed) then return .review "Verify waiver review and acceptance with the authority."
    if !(← r.completionOrPeriodicReviewDue) then return .outside "No completion or periodic review is due."
    assess "The required plan review is documented." [(r.reviewDocumented,"plan review")]

theorem strict_claim (r : Record) (amount : Nat) (h : r.pathCents = some amount)
    (msg : String) (met : costs .claim r = some (.met msg)) :
    ∃ basis, r.claimedBasisCents = some basis ∧ 4 * amount > basis := by
  simp [costs, guard, h, Option.bind_eq_some_iff] at met
  grind

theorem no_history (k : Check) (r : Record) (h : r.historyConfirmed ≠ some true)
    (msg : String) : costs k r ≠ some (.met msg) := by
  simp [costs, guard, h, Option.bind_eq_some_iff, show (failure : Option Unit) = none from rfl]

def metrics (_ : Check) (_ : Record) : Json := Json.mkObj []

end Oregon.Building.AccessTravel
