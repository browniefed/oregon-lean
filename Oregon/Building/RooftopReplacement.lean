import Oregon.Building.Garage
import Oregon.Building.Equipment

/-! BCD Statewide Code Interpretation 16-01, pp. 1–2, read with 2025 OSSC
    Chapter 34. Selected comparisons between an existing rooftop mechanical
    unit and its replacement. The parent rule supplies the edition. Each
    selector reports one recorded condition. No selector, and no combination
    of selectors, decides which permits a project needs. -/
namespace Oregon.Building.RooftopReplacement
open Lean Equipment
open Garage (Reading)

inductive Check where
  | weight | dimensions | structure | location | curb | evidence
  deriving DecidableEq

/-- Weights are tenths of a pound. Dimensions are hundredths of an inch. -/
structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  rooftopReplacement : Option Bool := none
  existingWeightDeciLb : Option Reading := none
  replacementWeightDeciLb : Option Reading := none
  existingLengthCentiIn : Option Reading := none
  replacementLengthCentiIn : Option Reading := none
  existingWidthCentiIn : Option Reading := none
  replacementWidthCentiIn : Option Reading := none
  existingHeightCentiIn : Option Reading := none
  replacementHeightCentiIn : Option Reading := none
  structureUnmodified : Option Bool := none
  openingsUnchanged : Option Bool := none
  sameLocation : Option Bool := none
  curbMount : Option String := none
  curbSizeChanged : Option Bool := none
  existingSpecsProvided : Option Bool := none
  replacementSpecsProvided : Option Bool := none
  attachmentDetailsProvided : Option Bool := none
  applicationDocumented : Option Bool := none
  deriving FromJson, ToJson, Inhabited

/-- Ten times the heaviest replacement allowed beside an existing weight:
    the greater of a tenth more and one hundred pounds more. -/
def weightCap (existing : Nat) : Nat := max (existing * 11) (existing * 10 + 10000)

/-- Ten times the permitted change in one dimension: the greater of a tenth
    of the existing dimension and six inches. -/
def slack (existing : Nat) : Nat := max existing 6000

def weight (new old : Reading) : Option Bool :=
  if new.high * 10 ≤ weightCap old.low then some true
  else if weightCap old.high < new.low * 10 then some false else none

/-- One dimension, larger or smaller. Decided only when every pair of values
    inside the two intervals agrees. -/
def span (new old : Reading) : Option Bool :=
  if new.high * 10 ≤ old.low * 10 + slack old.low ∧
     old.high * 10 ≤ new.low * 10 + slack old.high then some true
  else if old.high * 10 + slack old.high < new.low * 10 ∨
          new.high * 10 + slack old.low < old.low * 10 then some false
  else none

theorem weight_bound (p q : Reading) (h : weight p q = some true)
    (new old : Nat) (hn : new ≤ p.high) (ho : q.low ≤ old) :
    new * 10 ≤ weightCap old := by
  unfold weight at h
  split at h
  · rename_i limit
    unfold weightCap at *
    omega
  · split at h <;> contradiction

theorem span_bound (p q : Reading) (h : span p q = some true)
    (new old : Nat) (hn : p.low ≤ new ∧ new ≤ p.high) (ho : q.low ≤ old ∧ old ≤ q.high) :
    new * 10 ≤ old * 10 + slack old ∧ old * 10 ≤ new * 10 + slack old := by
  unfold span at h
  split at h
  · rename_i limit
    unfold slack at *
    omega
  · split at h <;> contradiction

theorem span_exceeds (p q : Reading) (h : span p q = some false)
    (new old : Nat) (hn : p.low ≤ new ∧ new ≤ p.high) (ho : q.low ≤ old ∧ old ≤ q.high) :
    old * 10 + slack old < new * 10 ∨ new * 10 + slack old < old * 10 := by
  unfold span at h
  split at h
  · contradiction
  · split at h
    · rename_i limit
      unfold slack at *
      omega
    · contradiction

def spans (r : Record) : Option (List (String × Option Bool)) := do
  let pairs := [("length", ← r.replacementLengthCentiIn, ← r.existingLengthCentiIn),
                ("width", ← r.replacementWidthCentiIn, ← r.existingWidthCentiIn),
                ("height", ← r.replacementHeightCentiIn, ← r.existingHeightCentiIn)]
  guard (pairs.all fun (_, new, old) => old.low > 0 && new.low > 0)
  return pairs.map fun (label, new, old) => (label, span new old)

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.rooftopReplacement) then
    return .outside "The record is not a replacement of existing rooftop mechanical equipment."
  match k with
  | .weight =>
    let old ← r.existingWeightDeciLb
    let new ← r.replacementWeightDeciLb
    guard (old.low > 0 && new.low > 0)
    match weight new old with
    | some true => return .met "The upper bound on replacement weight is within the weight allowance."
    | some false => return .failed "The replacement weight exceeds the weight allowance."
    | none => return .review "Resolve weight uncertainty at the allowance."
  | .dimensions =>
    let verdicts := (← spans r).map (·.2)
    if verdicts.contains (some false) then
      return .failed "At least one replacement dimension differs by more than the dimensional allowance."
    if verdicts.contains none then
      return .review "Resolve dimensional uncertainty at the allowance."
    return .met "Each replacement dimension is within the dimensional allowance."
  | .structure =>
    assess "The record shows no change to the supporting structure or its openings."
      [(r.structureUnmodified,"supporting structural elements"),(r.openingsUnchanged,"framing of existing openings")]
  | .location =>
    assess "The replacement occupies the position of the earlier unit." [(r.sameLocation,"unit location")]
  | .curb =>
    match ← r.curbMount with
    | "existing" =>
      if r.curbSizeChanged == some true then return .review "Reconcile the claimed existing curb with the reported change in size."
      return .met "The replacement is mounted to the existing curb."
    | "adapter" => return .failed "A curb adapter is recorded."
    | "replacement" =>
      if ← r.curbSizeChanged then return .failed "A replacement curb of a different size is recorded."
      return .review "Confirm how a replacement curb of unchanged size is treated."
    | _ => return .review "Identify how the replacement is mounted."
  | .evidence =>
    assess "The application carries the listed supporting documents."
      [(r.existingSpecsProvided,"existing unit specifications"),
       (r.replacementSpecsProvided,"replacement unit specifications"),
       (r.attachmentDetailsProvided,"curb attachment details"),
       (r.applicationDocumented,"documentation on the mechanical application")]

theorem unconfirmed (k : Check) (r : Record) (h : r.recordConfirmed = none) :
    evaluate k r = none := by
  simp [evaluate, h, guard]

private def status : Option Bool → String
  | some true => "within" | some false => "exceeds" | none => "uncertain"

def metrics (k : Check) (r : Record) : Json :=
  match k with
  | .weight => Json.mkObj [("existingWeightDeciLb",toJson r.existingWeightDeciLb),
      ("replacementWeightDeciLb",toJson r.replacementWeightDeciLb),
      ("capTimesTen",toJson (r.existingWeightDeciLb.map fun old => weightCap old.low))]
  | .dimensions =>
    Json.mkObj (((spans r).getD []).map fun (label, verdict) => (label, toJson (status verdict)))
  | .structure =>
    let issues := [(r.structureUnmodified,"supporting structural elements"),
                   (r.openingsUnchanged,"framing of existing openings")].filterMap fun (v,label) =>
      if v == some false then some label else none
    Json.mkObj [("issues",toJson issues)]
  | .location => Json.mkObj []
  | .curb =>
    let mount := r.curbMount.filter fun m => m == "existing" || m == "adapter" || m == "replacement"
    Json.mkObj [("curbMount",toJson mount),("curbSizeChanged",toJson r.curbSizeChanged)]
  | .evidence =>
    let issues := [(r.existingSpecsProvided,"existing unit specifications"),
                   (r.replacementSpecsProvided,"replacement unit specifications"),
                   (r.attachmentDetailsProvided,"curb attachment details"),
                   (r.applicationDocumented,"documentation on the mechanical application")].filterMap
      fun (v,label) => if v == some false then some label else none
    Json.mkObj [("issues",toJson issues)]

section Tests

private def tag : Option Finding → String
  | some (.met _) => "met" | some (.failed _) => "failed"
  | some (.review _) => "review" | some (.outside _) => "outside" | none => "unknown"

private def base : Record :=
  { recordRef := some "Pset_RooftopReplacement", recordConfirmed := some true,
    inventoryConfirmed := some true, rooftopReplacement := some true }

private def weighed (old new : Reading) : Record :=
  { base with existingWeightDeciLb := some old, replacementWeightDeciLb := some new }

/-- Existing unit 80 by 50 by 40 inches, with the replacement given per dimension. -/
private def sized (length width height : Reading) : Record :=
  { base with existingLengthCentiIn := some ⟨8000,0⟩, replacementLengthCentiIn := some length,
              existingWidthCentiIn := some ⟨5000,0⟩, replacementWidthCentiIn := some width,
              existingHeightCentiIn := some ⟨4000,0⟩, replacementHeightCentiIn := some height }

private def documented : Record :=
  { base with existingSpecsProvided := some true, replacementSpecsProvided := some true,
              attachmentDetailsProvided := some true, applicationDocumented := some true }

-- Weight: the fixed 100 lb governs below 1000 lb, the tenth above it.
#guard tag (evaluate .weight (weighed ⟨5000,0⟩ ⟨6000,0⟩)) == "met"
#guard tag (evaluate .weight (weighed ⟨5000,0⟩ ⟨6001,0⟩)) == "failed"
#guard tag (evaluate .weight (weighed ⟨10000,0⟩ ⟨11000,0⟩)) == "met"
#guard tag (evaluate .weight (weighed ⟨10000,0⟩ ⟨11001,0⟩)) == "failed"
#guard tag (evaluate .weight (weighed ⟨20000,0⟩ ⟨22000,0⟩)) == "met"
#guard tag (evaluate .weight (weighed ⟨20000,0⟩ ⟨22001,0⟩)) == "failed"
#guard tag (evaluate .weight (weighed ⟨20000,0⟩ ⟨15000,0⟩)) == "met"
#guard tag (evaluate .weight (weighed ⟨5000,0⟩ ⟨6000,1⟩)) == "review"
#guard tag (evaluate .weight (weighed ⟨5000,1⟩ ⟨6000,0⟩)) == "review"
#guard tag (evaluate .weight (weighed ⟨5000,1⟩ ⟨5998,1⟩)) == "met"
#guard tag (evaluate .weight (weighed ⟨5000,1⟩ ⟨6003,1⟩)) == "failed"
#guard tag (evaluate .weight (weighed ⟨20000,10⟩ ⟨21989,0⟩)) == "met"
#guard tag (evaluate .weight (weighed ⟨20000,10⟩ ⟨22000,0⟩)) == "review"
#guard tag (evaluate .weight (weighed ⟨20000,10⟩ ⟨22012,0⟩)) == "failed"
#guard tag (evaluate .weight (weighed ⟨0,0⟩ ⟨10,0⟩)) == "unknown"
#guard tag (evaluate .weight (weighed ⟨50,60⟩ ⟨10,0⟩)) == "unknown"
#guard tag (evaluate .weight { base with existingWeightDeciLb := some ⟨5000,0⟩ }) == "unknown"
#guard tag (evaluate .weight { base with replacementWeightDeciLb := some ⟨5000,0⟩ }) == "unknown"

-- Dimensions: six inches governs up to 60 inches, the tenth beyond it, in both directions.
#guard tag (evaluate .dimensions (sized ⟨8800,0⟩ ⟨5600,0⟩ ⟨4600,0⟩)) == "met"
#guard tag (evaluate .dimensions (sized ⟨7200,0⟩ ⟨4400,0⟩ ⟨3400,0⟩)) == "met"
#guard tag (evaluate .dimensions (sized ⟨8801,0⟩ ⟨5000,0⟩ ⟨4000,0⟩)) == "failed"
#guard tag (evaluate .dimensions (sized ⟨7199,0⟩ ⟨5000,0⟩ ⟨4000,0⟩)) == "failed"
#guard tag (evaluate .dimensions (sized ⟨8000,0⟩ ⟨5601,0⟩ ⟨4000,0⟩)) == "failed"
#guard tag (evaluate .dimensions (sized ⟨8000,0⟩ ⟨5000,0⟩ ⟨3399,0⟩)) == "failed"
#guard tag (evaluate .dimensions (sized ⟨8800,1⟩ ⟨5000,0⟩ ⟨4000,0⟩)) == "review"
#guard tag (evaluate .dimensions (sized ⟨7200,1⟩ ⟨5000,0⟩ ⟨4000,0⟩)) == "review"
#guard tag (evaluate .dimensions (sized ⟨8799,1⟩ ⟨5599,1⟩ ⟨3401,1⟩)) == "met"
#guard tag (evaluate .dimensions (sized ⟨8800,1⟩ ⟨5602,1⟩ ⟨4000,0⟩)) == "failed"
#guard tag (evaluate .dimensions { sized ⟨8000,0⟩ ⟨5000,0⟩ ⟨4000,0⟩ with
    existingLengthCentiIn := some ⟨8000,5⟩, replacementLengthCentiIn := some ⟨8794,0⟩ }) == "met"
#guard tag (evaluate .dimensions { sized ⟨8000,0⟩ ⟨5000,0⟩ ⟨4000,0⟩ with
    existingLengthCentiIn := some ⟨8000,5⟩, replacementLengthCentiIn := some ⟨8800,0⟩ }) == "review"
#guard tag (evaluate .dimensions { sized ⟨8000,0⟩ ⟨5000,0⟩ ⟨4000,0⟩ with
    existingLengthCentiIn := some ⟨8000,5⟩, replacementLengthCentiIn := some ⟨8806,0⟩ }) == "failed"
#guard tag (evaluate .dimensions { sized ⟨8000,0⟩ ⟨5000,0⟩ ⟨4000,0⟩ with
    existingHeightCentiIn := some ⟨0,0⟩ }) == "unknown"
#guard tag (evaluate .dimensions { sized ⟨8000,0⟩ ⟨5000,0⟩ ⟨4000,0⟩ with
    replacementWidthCentiIn := none }) == "unknown"
#guard (metrics .dimensions (sized ⟨8801,0⟩ ⟨5600,1⟩ ⟨4000,0⟩)).compress
  == "{\"height\":\"within\",\"length\":\"exceeds\",\"width\":\"uncertain\"}"
#guard (metrics .dimensions base).compress == "{}"
#guard (metrics .weight (weighed ⟨5000,1⟩ ⟨5998,1⟩)).compress
  == "{\"capTimesTen\":59990,\"existingWeightDeciLb\":{\"error\":1,\"value\":5000},\"replacementWeightDeciLb\":{\"error\":1,\"value\":5998}}"

-- Structure and location.
#guard tag (evaluate .structure { base with structureUnmodified := some true, openingsUnchanged := some true }) == "met"
#guard tag (evaluate .structure { base with structureUnmodified := some false, openingsUnchanged := some true }) == "failed"
#guard tag (evaluate .structure { base with structureUnmodified := some true, openingsUnchanged := some false }) == "failed"
#guard tag (evaluate .structure { base with structureUnmodified := some true }) == "unknown"
#guard (metrics .structure { base with structureUnmodified := some true, openingsUnchanged := some false }).compress
  == "{\"issues\":[\"framing of existing openings\"]}"
#guard tag (evaluate .location { base with sameLocation := some true }) == "met"
#guard tag (evaluate .location { base with sameLocation := some false }) == "failed"
#guard tag (evaluate .location base) == "unknown"

-- Curb.
#guard tag (evaluate .curb { base with curbMount := some "existing" }) == "met"
#guard tag (evaluate .curb { base with curbMount := some "adapter" }) == "failed"
#guard tag (evaluate .curb { base with curbMount := some "replacement", curbSizeChanged := some true }) == "failed"
#guard tag (evaluate .curb { base with curbMount := some "replacement", curbSizeChanged := some false }) == "review"
#guard tag (evaluate .curb { base with curbMount := some "replacement" }) == "unknown"
#guard tag (evaluate .curb { base with curbMount := some "rails" }) == "review"
#guard tag (evaluate .curb base) == "unknown"
#guard (metrics .curb { base with curbMount := some "rails" }).compress
  == "{\"curbMount\":null,\"curbSizeChanged\":null}"

-- Evidence.
#guard tag (evaluate .evidence documented) == "met"
#guard tag (evaluate .evidence { documented with existingSpecsProvided := some false }) == "failed"
#guard tag (evaluate .evidence { documented with replacementSpecsProvided := some false }) == "failed"
#guard tag (evaluate .evidence { documented with attachmentDetailsProvided := some false }) == "failed"
#guard tag (evaluate .evidence { documented with applicationDocumented := some false }) == "failed"
#guard tag (evaluate .evidence { documented with applicationDocumented := none }) == "unknown"
#guard (metrics .evidence
    { documented with existingSpecsProvided := some false, attachmentDetailsProvided := some false }).compress
  == "{\"issues\":[\"existing unit specifications\",\"curb attachment details\"]}"

-- Record gate and scope, for every selector.
#guard [Check.weight, .dimensions, .structure, .location, .curb, .evidence].all fun k =>
  tag (evaluate k { base with rooftopReplacement := some false }) == "outside" &&
  tag (evaluate k { base with rooftopReplacement := none }) == "unknown" &&
  tag (evaluate k { documented with recordRef := some "  " }) == "unknown" &&
  tag (evaluate k { documented with recordConfirmed := some false }) == "unknown" &&
  tag (evaluate k { documented with inventoryConfirmed := none }) == "unknown" &&
  tag (evaluate k {}) == "unknown"

end Tests

end Oregon.Building.RooftopReplacement
