import Oregon.Building.Garage

/-! ORS 446.095(1) and 446.100(1)(c). One reviewed internal street segment or
    dwelling space. Compare explicit width and length axes in micrometres. -/
namespace Oregon.Building.ParkExtent
open Lean Equipment
open Garage (Reading)

inductive Check where
  | streetWidth | surface | traffic | spaceWidth | spaceLength
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  parkScope : Option Bool := none
  alternateOrException : Option Bool := none
  kind : Option String := none
  constructionCovered : Option Bool := none
  parkingPermitted : Option Bool := none
  adequateDrainage : Option Bool := none
  hardSurface : Option Bool := none
  unobstructed : Option Bool := none
  openToTraffic : Option Bool := none
  widthUm : Option Reading := none
  lengthUm : Option Reading := none
  deriving FromJson, ToJson, Inhabited

def limit (k : Check) (r : Record) : Option Nat := do
  match k with
  | .streetWidth => return if ← r.parkingPermitted then 9144000 else 6096000
  | .spaceWidth => return 9144000
  | .spaceLength => return 12192000
  | _ => none

def size (x : Reading) (required : Nat) : Finding :=
  if x.low ≥ required then .met "The measured extent meets the statutory minimum."
  else if x.high < required then .failed "The surveyed extent falls short even allowing for uncertainty."
  else .review "Resolve dimensional uncertainty at the statutory minimum."

theorem size_sound (x : Reading) (n d : Nat) (h : x.low ≤ d ∧ d ≤ x.high) :
    ((size x n).value = some 1 → d ≥ n) ∧
    ((size x n).value = some 0 → d < n) := by
  unfold size
  repeat' split
  all_goals simp_all [Finding.value] <;> omega

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun x => !x.trimAscii.isEmpty))
  if !(← r.parkScope) then return .outside "Outside the covered park types."
  let kind ← r.kind
  if !["street","space"].contains kind then return .review "Verify the surveyed facility type."
  if (kind == "space") != [Check.spaceWidth,.spaceLength].contains k then
    return .outside "This check concerns another type of park facility."
  if ← r.alternateOrException then return .review "Resolve alternate decisions, history and exemptions."
  if !(← r.constructionCovered) then return .outside "The reviewed work is outside this construction requirement."
  match k with
  | .surface =>
    assess "The surveyed street surface and drainage were verified."
      [(r.adequateDrainage,"drainage"),(r.hardSurface,"hard surface")]
  | .traffic =>
    assess "The surveyed street is clear and open for traffic."
      [(r.unobstructed,"clear travel"),(r.openToTraffic,"traffic access")]
  | _ =>
    let x ← if k == .spaceLength then r.lengthUm else r.widthUm
    guard (x.value > 0)
    return size x (← limit k r)

theorem unknown_parking (r : Record) (h : r.parkingPermitted = none) (msg : String) :
    evaluate .streetWidth r ≠ some (.met msg) := by
  cases he : r.alternateOrException <;> cases hc : r.constructionCovered <;>
    simp [evaluate, limit, guard, h, he, hc, Option.bind_eq_some_iff] <;> grind

def metrics (k : Check) (r : Record) : Json :=
  match limit k r with
  | none => Json.mkObj []
  | some minimum =>
    let value := if k == .spaceLength then r.lengthUm else r.widthUm
    Json.mkObj [("surveyUm",toJson value),("minimumUm",toJson minimum)]

end Oregon.Building.ParkExtent
