import Oregon.Building.Equipment

/-! OMSC §306. The check applies to a nominated plan, straight removal
    profile or documented lighting circuit. It cannot certify the project. -/
namespace Oregon.Building.ServiceAccess
open Lean Equipment

structure Plan where
  operation : String
  feasible : Bool
  disablesRating : Bool
  removesConstruction : Bool
  removesAppliance : Bool
  removesVenting : Bool
  removesUnrelatedPipe : Bool
  removesUnrelatedDuct : Bool
  deriving FromJson, ToJson

def Plan.allowed (p : Plan) : Bool :=
  p.feasible && !p.disablesRating && !p.removesConstruction && !p.removesAppliance &&
    !p.removesVenting && !p.removesUnrelatedPipe && !p.removesUnrelatedDuct

def Plan.problems (p : Plan) : List String :=
  [if !p.feasible then some "infeasible" else none,
   if p.disablesRating then some "rating" else none,
   if p.removesConstruction then some "permanent" else none,
   if p.removesAppliance then some "appliance" else none,
   if p.removesVenting then some "venting" else none,
   if p.removesUnrelatedPipe then some "pipe" else none,
   if p.removesUnrelatedDuct then some "duct" else none].filterMap id

def operations := ["inspection", "service", "repair", "replacement"]

def unavailable (ps : List Plan) : List String :=
  operations.filter fun name => !(ps.any fun p => p.operation == name && p.allowed)

def planIssues (ps : List Plan) : List String :=
  let missing := unavailable ps
  missing ++ ((ps.filter fun p => missing.contains p.operation).flatMap Plan.problems).eraseDups

theorem each_has_plan (ps : List Plan) (ok : unavailable ps = []) :
    ∀ name ∈ operations, ∃ p ∈ ps, p.operation = name ∧ p.allowed = true := by
  intro name hn
  have h : name ∉ unavailable ps := by simp [ok]
  simpa [unavailable, hn] using h

structure Electrical where
  locationsConfirmed : Option Bool := none
  connectionsConfirmed : Option Bool := none
  electricalReview : Option Bool := none
  nearbyOutlets : Option (List Bool) := none
  nearbyLights : Option (List Bool) := none
  switchesAtOpening : Option (List Bool) := none
  /-- Zero-based light indices, one row per switch. -/
  controls : Option (List (List Nat)) := none
  deriving FromJson, ToJson, Inhabited

def controlled (switches lights : List Bool) (links : List (List Nat)) : Bool :=
  (switches.zip links).any fun (atDoor, row) =>
    atDoor && row.any fun i => lights[i]? == some true

theorem paired (ss ls : List Bool) (links : List (List Nat))
    (ok : controlled ss ls links = true) :
    ∃ pair ∈ ss.zip links, pair.1 = true ∧ ∃ i ∈ pair.2, ls[i]? = some true := by
  simpa [controlled] using ok

structure Path where
  largestConfirmed : Option Bool := none
  orientationConfirmed : Option Bool := none
  transferConfirmed : Option Bool := none
  openingHorizontal : Bool
  bodyWidthUm : Nat
  bodyDepthUm : Nat
  bodyHeightUm : Nat
  routeWidthUm : Nat
  routeHeightUm : Nat
  openingWidthUm : Nat
  openingOtherUm : Nat
  /-- Combined error of each difference, including rounding. -/
  errorUm : Nat
  serviceDepthUm : Option Nat := none
  serviceHeightUm : Option Nat := none
  accessOpen : Option Bool := none
  level : Option Bool := none
  serviceSideConfirmed : Option Bool := none
  deriving FromJson, ToJson

structure Record where
  recordRef : Option String := none
  recordConfirmed : Option Bool := none
  plans : Option (List Plan) := none
  alternativesComplete : Option Bool := none
  electrical : Option Electrical := none
  path : Option Path := none
  dwellingEligible : Option Bool := none
  deriving FromJson, ToJson, Inhabited

def continuity (r : Record) : Option Finding := do
  let ps ← r.plans
  guard (ps.all fun p => operations.contains p.operation)
  guard (operations.all fun op => ps.any fun p => p.operation == op)
  let missing := unavailable ps
  if missing.isEmpty then
    return .met "Each activity has a feasible plan that preserves the protected elements."
  if r.alternativesComplete != some true then
    return .review "Review alternative access plans before treating a disruption as unavoidable."
  return .failed ("No reviewed plan preserves the required access for " ++
    String.intercalate ", " missing ++ ".")

def lighting (r : Record) (location : Option String) (requiredLocation : String := "attic") : Option Finding := do
  let loc ← location
  if loc != requiredLocation then
    if ["room", "underfloor"].contains loc then return .outside "This check applies to attic access."
    return .review "Identify the location of the appliance."
  let e ← r.electrical
  guard (e.locationsConfirmed == some true && e.connectionsConfirmed == some true)
  let switches ← e.switchesAtOpening
  let lights ← e.nearbyLights
  let outlets ← e.nearbyOutlets
  let links ← e.controls
  guard (links.length == switches.length && links.all fun row => row.all (· < lights.length))
  assess "A switch at the opening controls a nearby light and the outlet and electrical checks are affirmative."
    [(some (controlled switches lights links), "switch control of a nearby light from the opening"),
     (some (outlets.contains true), "nearby power outlet"), (e.electricalReview, "electrical review")]

structure Dimension where
  title : String
  actual : Nat
  required : Nat
  deriving ToJson

def dimensions (p : Path) : List Dimension :=
  [⟨"passage width", p.routeWidthUm, p.bodyWidthUm⟩,
   ⟨"passage height", p.routeHeightUm, p.bodyHeightUm⟩,
   ⟨"opening width", p.openingWidthUm, p.bodyWidthUm⟩,
   if p.openingHorizontal then ⟨"hatch depth", p.openingOtherUm, p.bodyDepthUm⟩
   else ⟨"opening height", p.openingOtherUm, p.bodyHeightUm⟩]

def dwellingDimensions (p : Path) (si : Bool) : Option (List Dimension) := do
  let depth ← p.serviceDepthUm
  let height ← p.serviceHeightUm
  let width := if si then 610000 else 609600
  return [⟨"dwelling passage width", p.routeWidthUm, width⟩,
    ⟨"dwelling opening width", p.openingWidthUm, width⟩,
    ⟨"open-door working depth", depth, 762000⟩,
    ⟨"open-door working height", height, max 762000 p.bodyHeightUm⟩]

def deficits (ds : List Dimension) (error : Nat) : List Dimension :=
  ds.filter fun d => d.actual + error < d.required

def sufficient (ds : List Dimension) (e : Nat) :=
  ds.all fun d => d.required + e ≤ d.actual

theorem path_clears_both (p : Path) (ok : sufficient (dimensions p) p.errorUm = true) :
    p.bodyWidthUm + p.errorUm ≤ p.routeWidthUm ∧ p.bodyHeightUm + p.errorUm ≤ p.routeHeightUm ∧
    p.bodyWidthUm + p.errorUm ≤ p.openingWidthUm ∧
    (if p.openingHorizontal then p.bodyDepthUm else p.bodyHeightUm) + p.errorUm ≤ p.openingOtherUm := by
  cases h : p.openingHorizontal <;> simp_all [sufficient, dimensions]

def pathCheck (r : Record) (location basis : Option String) (dwelling : Bool) : Option Finding := do
  let loc ← location
  if dwelling then
    if loc != "room" then return .review "Confirm the dwelling room or compartment classification."
    if !(← r.dwellingEligible) then return .outside "Use the ordinary room access check."
  else if !["attic", "underfloor"].contains loc then
    return .review "Confirm the attic or underfloor removal route."
  let p ← r.path
  guard (p.largestConfirmed == some true && p.orientationConfirmed == some true &&
    p.transferConfirmed == some true)
  guard ([p.bodyWidthUm, p.bodyDepthUm, p.bodyHeightUm, p.routeWidthUm,
    p.routeHeightUm, p.openingWidthUm, p.openingOtherUm].all (· > 0))
  let extra ← if dwelling then do
      guard (p.accessOpen == some true && p.serviceSideConfirmed == some true)
      let units ← basis
      guard (units == "US" || units == "SI")
      dwellingDimensions p (units == "SI")
    else pure []
  if dwelling && p.level.isNone then none
  else if dwelling && p.level == some false then
    return .failed "The working surface does not qualify for the dwelling exception."
  else
    let ds := dimensions p ++ extra
    let issues := (deficits ds p.errorUm).map Dimension.title
    if !issues.isEmpty then
      return .failed ("The selected access plan falls short in " ++ String.intercalate ", " issues ++ ".")
    if sufficient ds p.errorUm then
      return .met "The surveyed opening and passage fit the nominated removal profile and applicable working dimensions."
    return .review "Uncertainty spans a required dimension. Verify the opening and route together."

end Oregon.Building.ServiceAccess
