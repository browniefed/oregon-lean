import Oregon.Building.Garage

/-! 2023 ORSC M2201.1–3. Individual fuel oil supply tanks. -/
namespace Oregon.Building.OilTank
open Lean Equipment

inductive Check where
  | listing | label | indoor | supports | stability | foundation
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  regulatedTank : Option Bool := none
  otherException : Option Bool := none
  location : Option String := none
  listed : Option Bool := none
  labeled : Option Bool := none
  ul80Conforming : Option Bool := none
  rigid : Option Bool := none
  noncombustible : Option Bool := none
  settlementPrevented : Option Bool := none
  shiftingPrevented : Option Bool := none
  foundationsProtected : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def evaluate (k : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.recordRef.any (fun ref => !ref.trimAscii.isEmpty))
  if !(← r.regulatedTank) then return .outside "The tank is outside the reviewed residential scope."
  if ← r.otherException then return .review "Review the alternative tank installation."
  let location ← r.location
  guard (["indoor","underground"].contains location)
  if k == .listing then return ← assess "The tank listing is verified." [(r.listed, "tank listing")]
  if k == .label then return ← assess "The tank label is verified." [(r.labeled, "tank label")]
  if k == .foundation then
    if location != "underground" then return .outside "Review excavation for underground tanks only."
    return ← assess "The excavation review confirms protection of existing foundations."
      [(r.foundationsProtected,"foundation stability during excavation")]
  if location != "indoor" then return .outside "This survey concerns indoor above-ground tanks."
  match k with
  | .indoor => assess "The product record confirms UL 80 conformity." [(r.ul80Conforming, "UL 80 conformity")]
  | .supports =>
    assess "Rigid noncombustible supports are confirmed."
      [(r.rigid,"support rigidity"),(r.noncombustible,"noncombustible construction")]
  | .stability =>
    assess "The installation resists movement and settlement."
      [(r.settlementPrevented,"settlement prevention"),(r.shiftingPrevented,"shifting prevention")]
  | _ => none

def metrics (_ : Check) (_ : Record) : Json := Json.mkObj []

theorem incomplete (k : Check) (r : Record) (h : r.inventoryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

end Oregon.Building.OilTank
