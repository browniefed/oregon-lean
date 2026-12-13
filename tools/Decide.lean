import Oregon.Rent
import Portland.Title33.Development

open Lean Oregon.Review

def param [FromJson α] (data : Json) (name : String) : Except String α :=
  data.getObjValAs? α name

def decideInput (j : Json) : Except String Json := do
  let action : String ← param j "action"
  match action with
  | "portland" =>
    let p : Portland.Development.Proposal ← param j "proposal"
    return Json.mkObj [("standard", toJson (Portland.Development.standard p.zone)),
      ("coverageFortiethsSqFt", if (Portland.Development.standard p.zone).isSome then
        toJson (Portland.Development.coverage40 p.lotSqFt) else .null),
      ("checks", toJson (Portland.Development.evaluate p))]
  | "density" => return toJson (Portland.Development.density (← param j "zone")
      (← param j "siteSqFt") (← param j "units") (← param j "newDevelopment")
      (← param j "constrained"))
  | "fairHousing" =>
    return Json.mkObj [("citation", toJson "42 USC 3615"),
      ("displacedForThisAction", toJson (housingDisplacement
        (← param j "requiresOrPermits") (← param j "discriminatory")))]
  | "adu" => return toJson (adu (← param j "city") (← param j "population")
      (← param j "insideGrowthBoundary") (← param j "detachedZone") (← param j "vacation"))
  | "rentCap" =>
    let p : Oregon.Rent.Increase ← param j "increase"
    return Json.mkObj [("basisPoints", toJson (Oregon.Rent.published p.year none)),
      ("check", toJson (Oregon.Rent.check p))]
  | "rent" => return toJson (rentTiming (← param j "weekly") (← param j "firstYear")
      (← param j "earlierIncrease") (← param j "written") (← param j "days"))
  | "resolve" =>
    let rules : Array Rule ← param j "rules"
    let day : Nat ← param j "day"
    return Json.mkObj [("result", toJson (resolve day rules)),
      ("evidence", toJson (rules.map fun r =>
        Json.mkObj [("rule",toJson r),("status",toJson (screen day r))]))]
  | "bounds" =>
    let lo : Nat ← param j "minimum"
    let hi : Nat ← param j "maximum"
    return Json.mkObj [("incompatible",toJson (incompatible lo hi))]
  | _ => throw "Unknown check"

def main : IO Unit := do
  let line ← (← IO.getStdin).getLine
  let result ← IO.ofExcept (Json.parse line >>= decideInput)
  IO.println result.compress
