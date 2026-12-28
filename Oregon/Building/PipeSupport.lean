import Lean

/-! Straight mechanical pipe runs and their support records.
    OMSC §§301.18, 305.2–305.4. Distances are integer micrometres. -/
namespace Oregon.Building.PipeSupport
open Lean

structure Run where
  recordConfirmed : Option Bool := none
  method : Option String := none
  material : Option String := none
  nominalMilliInch : Option Nat := none
  tenFootLengths : Option Bool := none
  vertical : Option Bool := none
  lengthUm : Option Nat := none
  stationsUm : Option (List Nat) := none
  stationErrorUm : Option Nat := none
  continuous : Option Bool := none
  storyInventoryConfirmed : Option Bool := none
  guides : Option (List Bool) := none
  deriving FromJson, ToJson, Inhabited

structure Support where
  recordConfirmed : Option Bool := none
  staticDemandN : Option Nat := none
  staticCapacityN : Option Nat := none
  dynamicRequired : Option Bool := none
  dynamicDemandN : Option Nat := none
  dynamicCapacityN : Option Nat := none
  combinationsOK : Option Bool := none
  directContact : Option Bool := none
  materialApproved : Option Bool := none
  compatible : Option Bool := none
  galvanicSafe : Option Bool := none
  hangerOrAnchor : Option Bool := none
  attachmentApproved : Option Bool := none
  seismicRequired : Option Bool := none
  seismicDesign : Option Bool := none
  seismicInstalled : Option Bool := none
  deriving FromJson, ToJson, Inhabited

/-- Closed vocabulary for explanations. No evidence strings or quantities. -/
inductive Issue where
  | staticLoad | dynamicLoad | combination
  | approval | compatibility | galvanic
  | seismicDesign | seismicInstallation
  deriving ToJson, DecidableEq

private def issueIf (failed : Bool) (issue : Issue) : List Issue :=
  if failed then [issue] else []

def Support.loads (s : Support) : Option (List Issue) := do
  let load ← s.staticDemandN
  let capacity ← s.staticCapacityN
  let issues := issueIf (load > capacity) .staticLoad
  if !(← s.dynamicRequired) then return issues
  let demand ← s.dynamicDemandN
  let rating ← s.dynamicCapacityN
  let combined ← s.combinationsOK
  return issues ++ issueIf (demand > rating) .dynamicLoad ++ issueIf (!combined) .combination

def Support.contact (s : Support) : Option (List Issue) := do
  let approved ← s.materialApproved
  let compatible ← s.compatible
  let safe ← s.galvanicSafe
  return issueIf (!approved) .approval ++ issueIf (!compatible) .compatibility ++
    issueIf (!safe) .galvanic

def Support.seismic (s : Support) : Option (List Issue) := do
  let design ← s.seismicDesign
  let installed ← s.seismicInstalled
  return issueIf (!design) .seismicDesign ++ issueIf (!installed) .seismicInstallation

def sized (m : String) := ["cpvc", "peRt", "pex", "pp"].contains m
def needsGuides (m : String) := sized m || m == "abs" || m == "pvc"

inductive Selection where
  | spacing (limitUm : Nat)
  | continuous
  | missing
  | review
  deriving DecidableEq, Repr

/-- Oregon's conversion factors are exact here. Keep nominal designations
    distinct from measured outside diameters. -/
def choose (material : String) (vertical : Bool) (size : Option Nat)
    (longCast : Option Bool) : Selection := Id.run do
  let feet := fun n : Nat => Selection.spacing (n * 304800)
  if sized material then
    let some n := size | return .missing
    if n == 0 || (1000 < n && n < 1250) then return .review
    if vertical then return feet 10
    if n ≥ 1250 then return feet 4
    if material == "cpvc" then return feet 3
    return .spacing (32 * 25400)
  match material with
  | "steelPipe" => return feet (if vertical then 15 else 12)
  | "copperPipe" => return feet (if vertical then 10 else 12)
  | "copperTube" | "steelTube" => return feet (if vertical then 10 else 8)
  | "aluminum" => return feet (if vertical then 15 else 10)
  | "abs" | "pvc" => return feet (if vertical then 10 else 4)
  | "castIron" =>
    if vertical then return feet 15
    let some long := longCast | return .missing
    return feet (if long then 10 else 5)
  | "lead" => return if vertical then feet 4 else .continuous
  | _ => return .review

def Run.selection (r : Run) : Selection :=
  match r.material, r.vertical with
  | some m, some v => choose m v r.nominalMilliInch r.tenFootLengths
  | _, _ => .missing

def Run.maximum (r : Run) : Nat :=
  match r.selection with
  | .spacing n => n
  | _ => 0

/-- Adjacent physical supports only. Do not fabricate a support at a joint. -/
def gaps : List Nat → List Nat
  | a :: b :: rest => (b - a) :: gaps (b :: rest)
  | _ => []

def Run.worst (r : Run) : Option Nat := do
  let stations ← r.stationsUm
  (gaps stations).max?

def Run.guided (r : Run) : Option Bool :=
  match r.storyInventoryConfirmed, r.guides with
  | some true, some (x :: xs) => some ((x :: xs).all id)
  | _, _ => none

theorem worst_covers_each (xs : List Nat) (worst limit error gap : Nat)
    (measured : (gaps xs).max? = some worst)
    (pass : worst + 2 * error ≤ limit) (member : gap ∈ gaps xs) :
    gap + 2 * error ≤ limit := by
  have h : gap ≤ (gaps xs).max?.getD 0 := List.le_max?_getD_of_mem member
  simp [measured] at h
  omega

theorem span_sound (a b actualA actualB error limit : Nat)
    (aLo : a ≤ actualA + error) (aHi : actualA ≤ a + error)
    (bLo : b ≤ actualB + error) (bHi : actualB ≤ b + error) :
    (b - a + 2 * error ≤ limit → actualB - actualA ≤ limit) ∧
    (limit + 2 * error < b - a → limit < actualB - actualA) := by
  omega

theorem guided_all (r : Run) (hs : r.guided = some true) :
    ∃ xs, r.guides = some xs ∧ xs ≠ [] ∧ ∀ b ∈ xs, b = true := by
  unfold Run.guided at hs
  split at hs
  · rename_i x xs _ hg
    exact ⟨x :: xs, hg, by simp, by simpa using hs⟩
  · contradiction

end Oregon.Building.PipeSupport
