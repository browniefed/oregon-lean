import Oregon.Building.StructLean
import Oregon.Building.Checks
import Oregon.Applications
import Oregon.Assessment
import Metro.Lebanon
import Metro.FullerRoad
import Oregon.Rent
import Oregon.Authority
import Portland.Title33.Uses
import Portland.Title33.Infill

open Lean Oregon Oregon.Review

def param [FromJson α] (data : Json) (name : String) : Except String α :=
  data.getObjValAs? α name

def decideInput (j : Json) : Except String Json := do
  let action : String ← param j "action"
  match action with
  | "building" => Building.report (← param j "facts")
  | "structLean" => return Building.lineage
  | "lebanonStanding" => return Metro.Lebanon.evaluate (← param j "facts")
  | "lateFee" => return toJson (Applications.fee (← param j "facts"))
  | "nonpaymentNotice" => return toJson (Applications.notice (← param j "facts"))
  | "fullerRoad" => return Metro.FullerRoad.assess (← param j "facts")
  | "permitClock" => return Applications.permit (← param j "facts")
  | "rentControl" => return toJson (Authority.rentControl (← param j "facts"))
  | "primaryUse" => return toJson (Portland.Development.primaryUse (← param j "zone")
      (← param j "category") (← param j "groupArea"))
  | "charging" => return toJson (Portland.Development.charging (← param j "units")
      (← param j "spaces") (← param j "equipped"))
  | "division" => return toJson (Portland.Development.ordinaryDivision (← param j "zone")
      (← param j "area") (← param j "excluded") (← param j "lots") (← param j "eligible"))
  | "windows" =>
    let a : Authority.Window ← param j "a"
    let b : Authority.Window ← param j "b"
    if a.citation.trimAscii.isEmpty || b.citation.trimAscii.isEmpty then throw "Supply both citations"
    return Json.mkObj [("incompatible",toJson (Authority.certify a b).isSome),
      ("emptyFirst",toJson (decide (a.earliest > a.latest))),
      ("emptySecond",toJson (decide (b.earliest > b.latest))),
      ("theorem",toJson "Oregon.Authority.no_common_value")]
  | "dependent" =>
    let version : Authority.Version ← param j "version"
    let links : Array Authority.Link ← param j "links"
    return Json.mkObj [("result", toJson (Authority.dependent (← param j "day") version links)),
      ("citations",toJson ((links.map (·.citation)).push version.rule.citation))]
  | "authorityReview" => return (Assessment.review (← param j "day")
      (← param j "versions") (← param j "evidence"))
  | "constraintSet" => Assessment.windows (← param j "base") (← param j "exception")
  | "asOf" =>
    let versions : Array Authority.Version ← param j "versions"
    let day : Nat ← param j "day"
    return Json.mkObj [("result",toJson (Authority.asOf day versions)),
      ("evidence",toJson (versions.map fun v =>
        Json.mkObj [("version",toJson v),("status",toJson (screen day (Authority.assessed v)))]))]
  | "facilityAmendment" => return toJson (Authority.facilityAmendment (← param j "dateCode"))
  | "infill" => return (Portland.Infill.evaluate (← param j "proposal")
      (← param j "facts") (← param j "mappedConstraint"))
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
