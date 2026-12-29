import Oregon.Building.Equipment

/-! ORS 447.233(2)(e)–(f), ODOT accessible parking standards §§3–4.
    One reviewed stall in new construction or restriping. -/
namespace Oregon.Building.ParkingSign
open Lean Equipment

inductive Check where
  | main | visible | van | below | chair | reflective | post
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  affectedBuilding : Option Bool := none
  pdxLongTerm : Option Bool := none
  newOrRestriped : Option Bool := none
  alternateOrException : Option Bool := none
  designation : Option String := none
  basePanel : Option Bool := none
  vanPanel : Option Bool := none
  chairPanel : Option Bool := none
  accessSymbol : Option Bool := none
  permitReservation : Option Bool := none
  visibleToDriver : Option Bool := none
  vanLegend : Option Bool := none
  chairLegend : Option Bool := none
  baseBottomUm : Option Nat := none
  vanTopUm : Option Nat := none
  signErrorUm : Option Nat := none
  retroreflective : Option Bool := none
  postMounted : Option Bool := none
  commonPost : Option Bool := none
  deriving FromJson, ToJson, Inhabited

/-- Compare the whole van panel against the lower edge of the main sign. -/
def below (top bottom error : Nat) : Finding :=
  if top + 2 * error ≤ bottom then .met "The van panel is below the main sign."
  else if bottom + 2 * error < top then .failed "The van panel extends above the lower edge of the main sign."
  else .review "Resolve vertical survey uncertainty between sign panels."

theorem below_sound (t b e top bottom : Nat)
    (ht : t ≤ top + e ∧ top ≤ t + e) (hb : b ≤ bottom + e ∧ bottom ≤ b + e) :
    ((below t b e).value = some 1 → top ≤ bottom) ∧
    ((below t b e).value = some 0 → bottom < top) := by
  unfold below
  repeat' split
  all_goals simp_all [Finding.value] <;> omega

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun x => !x.trimAscii.isEmpty))
  if ← r.pdxLongTerm then return .outside "The verified airport long-term exception applies."
  if !(← r.affectedBuilding) then return .outside "Outside the affected building screen."
  if !(← r.newOrRestriped) then return .review "Verify existing sign and maintenance obligations."
  if ← r.alternateOrException then return .review "Resolve the separate exception or decision."
  let d ← r.designation
  if !["accessible","van","wheelchair"].contains d then return .review "Verify the designated stall class."
  if [Check.van,.below,.post].contains k && d == "accessible" then
    return .outside "This screen concerns a van stall."
  if k == .chair && d != "wheelchair" then return .outside "No wheelchair-only reservation was specified."
  match k with
  | .main =>
    if !(← r.basePanel) then return .failed "The primary sign is absent."
    assess "The main sign identifies access and permit reservation."
      [(r.accessSymbol,"access symbol"), (r.permitReservation,"permit reservation")]
  | .van =>
    if !(← r.vanPanel) then return .failed "The additional van panel is absent."
    assess "The van designation was verified." [(r.vanLegend,"van legend")]
  | .chair =>
    if !(← r.chairPanel) then return .failed "The wheelchair reservation panel is absent."
    assess "The reservation legend was verified." [(r.chairLegend,"wheelchair reservation")]
  | .below | .post =>
    guard (r.basePanel == some true && r.vanPanel == some true)
    if k == .below then return below (← r.vanTopUm) (← r.baseBottomUm) (← r.signErrorUm)
    if !(← r.postMounted) then return .outside "Check mounting on other supports separately."
    assess "The stall signs share a post." [(r.commonPost,"common post")]
  | .visible | .reflective =>
    guard (r.basePanel == some true)
    if k == .visible then
      assess "The parking driver can see the main sign." [(r.visibleToDriver,"driver visibility")]
    else
      assess "The surveyed sign faces are retroreflective." [(r.retroreflective,"retroreflectivity")]

theorem incomplete (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

def metrics (_ : Check) (_ : Record) : Json := Json.mkObj []

end Oregon.Building.ParkingSign
