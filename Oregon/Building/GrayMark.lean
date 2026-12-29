import Oregon.Building.Garage

/-! Oregon plumbing SAM 08-02 / 08-04, October 2026 revision, p. 3,
    items 17–19. A surveyed run with repeated markings. Eligibility,
    end coverage and inspection of the marks require separate evidence. -/
namespace Oregon.Building.GrayMark
open Lean Equipment
open Garage (Reading)

inductive Check where
  | durability | identification | interval
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  samChosen : Option Bool := none
  samConfirmed : Option Bool := none
  appealOrAlternate : Option Bool := none
  commercialOrIndustrial : Option Bool := none
  permanent : Option Bool := none
  distinct : Option Bool := none
  recognizable : Option Bool := none
  purplePipe : Option Bool := none
  continuousPurpleTape : Option Bool := none
  purplePaint : Option Bool := none
  nonpotableLegend : Option Bool := none
  equivalentSymbol : Option Bool := none
  repeatedMarks : Option Bool := none
  maxGapUm : Option Reading := none
  deriving FromJson, ToJson, Inhabited

def limitUm : Nat := 5 * 12 * 25400

def compareGap (d : Reading) : Finding :=
  if d.high ≤ limitUm then .met "The longest surveyed marking interval meets the limit."
  else if d.low > limitUm then .failed "At least one marking interval is too long."
  else .review "Refine the marking survey near the spacing limit."

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if ← r.appealOrAlternate then return .review "Reconcile the separate approval or appeal."
  if !(← r.samChosen) then return .outside "The project did not select the graywater method."
  if !(← r.samConfirmed) then return .review "Confirm the occupancy, sources, end use and permit basis."
  match k with
  | .durability =>
    if !(← r.commercialOrIndustrial) then return .outside "This marking quality check applies to commercial and industrial systems."
    assess "The reviewed marking is durable and identifiable."
      [(r.permanent, "permanence"), (r.distinct, "distinctness"), (r.recognizable, "recognition")]
  | .identification =>
    let routes := [r.purplePipe, r.continuousPurpleTape, r.purplePaint,
      r.nonpotableLegend, r.equivalentSymbol]
    if routes.contains (some true) then return .met "A recognized pipe identification method is documented."
    guard (routes.all (· == some false))
    return .failed "None of the reviewed identification methods is present."
  | .interval =>
    if !(← r.repeatedMarks) then return .review "Resolve how the interval rule applies to this marking method."
    let d ← r.maxGapUm
    guard (d.low > 0)
    return compareGap d

theorem interval_sound (d : Reading) (x : Nat) (hx : d.low ≤ x ∧ x ≤ d.high) :
    ((compareGap d).value = some 1 → x ≤ limitUm) ∧
    ((compareGap d).value = some 0 → x > limitUm) := by
  unfold compareGap
  split
  · simp [Finding.value]; omega
  · split
    · simp [Finding.value]; omega
    · simp [Finding.value]

theorem missing_inventory (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

def metrics (k : Check) (r : Record) : Json :=
  match k with
  | .durability => Json.mkObj [("permanent", toJson r.permanent),
      ("distinct", toJson r.distinct), ("recognizable", toJson r.recognizable)]
  | .identification => Json.mkObj [("purplePipe", toJson r.purplePipe),
      ("continuousPurpleTape", toJson r.continuousPurpleTape), ("purplePaint", toJson r.purplePaint),
      ("nonpotableLegend", toJson r.nonpotableLegend), ("equivalentSymbol", toJson r.equivalentSymbol)]
  | .interval => Json.mkObj [("maxGapUm", toJson r.maxGapUm), ("limitUm", toJson limitUm)]

#guard (compareGap ⟨1524000, 0⟩).value == some 1
#guard (compareGap ⟨1524001, 0⟩).value == some 0
#guard (compareGap ⟨1524001, 1⟩).value == none
end Oregon.Building.GrayMark
