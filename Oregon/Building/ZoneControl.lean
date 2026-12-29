import Oregon.Building.Equipment

/-! 2026 ORSC N1105.4.3, BCD Chapter 11 p. 15. One entire floor or a
    verified single-space zone, including all systems serving its inputs. -/
namespace Oregon.Building.ZoneControl
open Lean Equipment

inductive Check where
  | input
  deriving DecidableEq

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  inventoryConfirmed : Option Bool := none
  prescriptive : Option Bool := none
  boundaryConfirmed : Option Bool := none
  exceptionOrAlternate : Option Bool := none
  location : Option String := none
  heated : Option Bool := none
  cooled : Option Bool := none
  heatMode : Option String := none
  coolMode : Option String := none
  heatAccessible : Option Bool := none
  coolAccessible : Option Bool := none
  heatRestricted : Option Bool := none
  coolRestricted : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def service (label : String) (active : Bool) (mode : Option String)
    (access capability : Option Bool) : Option (List (Option Bool × String)) := do
  if !active then return []
  let kind ← mode
  guard (["manual", "automatic", "both", "absent"].contains kind)
  if kind == "absent" then return [(some false, label ++ " control")]
  return [(access, label ++ " control accessibility"),
          (capability, label ++ " input restriction or shutoff")]

def evaluate (_ : Check) (r : Record) : Option Finding := do
  guard (r.recordConfirmed == some true && r.inventoryConfirmed == some true &&
    r.boundaryConfirmed == some true && r.recordRef.any (fun x => !x.trimAscii.isEmpty))
  if !(← r.prescriptive) then return .review "Verify the energy compliance path."
  if ← r.exceptionOrAlternate then return .review "Review the alternate zone or floor arrangement."
  let location ← r.location
  if !["basement", "garage", "ordinary"].contains location then
    return .review "Confirm the area classification."
  let heat ← r.heated
  let cool ← r.cooled
  if (!heat && r.heatMode.any (· != "absent")) || (!cool && r.coolMode.any (· != "absent")) then
    return .review "Resolve conflicting input and control records."
  if !heat && !cool then
    if location == "ordinary" then return .review "Verify the unconditioned area and system assignments."
    return .outside "The reviewed basement or garage has no heating or cooling input."
  if location != "ordinary" && heat != cool then
    return .review "Verify applicability to a partially conditioned basement or garage."
  let heating ← service "heating" heat r.heatMode r.heatAccessible r.heatRestricted
  let cooling ← service "cooling" cool r.coolMode r.coolAccessible r.coolRestricted
  assess "Accessible control of each reviewed input is documented." (heating ++ cooling)

theorem incomplete (k : Check) (r : Record) (h : r.boundaryConfirmed ≠ some true) :
    evaluate k r = none := by simp [evaluate, guard, h]

def metrics (_ : Check) (r : Record) : Json :=
  Json.mkObj [("heated",toJson r.heated),("cooled",toJson r.cooled),
    ("heatAccessible",toJson r.heatAccessible),("coolAccessible",toJson r.coolAccessible),
    ("heatRestricted",toJson r.heatRestricted),("coolRestricted",toJson r.coolRestricted)]
end Oregon.Building.ZoneControl
