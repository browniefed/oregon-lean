import Portland.Title33.Development

/-! Ordinary household triplexes and fourplexes under PCC 33.110.265 E.
Use the December 11, 2026 single-dwelling and October 1, 2024 constrained
sites snapshots. Map evidence and independently verified facts stay separate. -/

namespace Portland.Infill
open Lean Oregon.Review Portland.Development

/-- One entrance and its connected spaces, all in the same dwelling.
Use the steepest route segment and the narrowest required opening. -/
structure Dwelling where
  stepFreeFromStreetOrParking : Bool
  riseIn : Nat
  runIn : Nat
  accessibleSinkAndToilet : Bool
  clearCircleIn : Nat
  qualifyingRectangles : Bool
  accessibleLivingSqFt : Nat
  narrowestDoorIn : Nat
  deriving FromJson, Repr

def visitable (d : Dwelling) : Bool :=
  d.stepFreeFromStreetOrParking && d.runIn > 0 && 8 * d.riseIn ≤ d.runIn &&
  d.accessibleSinkAndToilet && (d.clearCircleIn ≥ 60 || d.qualifyingRectangles) &&
  d.accessibleLivingSqFt ≥ 200 && d.narrowestDoorIn ≥ 34

structure Facts where
  /-- Independently confirmed for any portion of the legal lot. -/
  constrained : Option Bool := none
  /-- Total counted floor area across all buildings after applicable exclusions. -/
  floorAreaSqFt : Option Nat := none
  averageSlopeBps : Option Nat := none
  frontRiseIn : Option Nat := none
  residentialConversion : Option Bool := none
  dwellings : List Dwelling := []
  deriving FromJson, Repr

def overlay (confirmed : Option Bool) (mapped : Bool) : Check :=
  let key := "PCC 33.418.040 B"
  match confirmed with
  | some true => ⟨key, .prohibited,
      "The 33.110.265 E option is unavailable on a lot partly or wholly in the Constrained Sites overlay."⟩
  | _ => if mapped then ⟨key, .requiresLegalReview,
      "Map shows z. Resolve the overlay on the legal lot before using 33.110.265 E."⟩
    else if confirmed.isNone then ⟨key, .insufficientInformation,
      "Verify whether any part of the legal lot has the Constrained Sites overlay."⟩
    else test key "Caller confirms the legal lot is outside the Constrained Sites overlay." true

theorem confirmed_constraint (mapped : Bool) :
    (overlay (some true) mapped).result = .prohibited := by rfl

theorem mapped_constraint (confirmed : Option Bool) :
    (overlay confirmed true).result ≠ .conditionallyPermitted := by
  cases confirmed with
  | none => decide
  | some b => cases b <;> decide

/-- Table 110-4, ordinary 3 or 4 total dwelling units. No bonus assumed. -/
def farTenths (p : Proposal) : Option Nat :=
  if p.lotSqFt == 0 || (p.units != 3 && p.units != 4) then none
  else match p.zone with
  | "R20" | "R10" => if p.lotSqFt < 10000 then some (p.units + 3) else none
  | "R7" => some (p.units + 3)
  | "R5" => some (p.units + 4)
  | "R2.5" => some (p.units + 6)
  | _ => none

def floorArea (p : Proposal) (area : Option Nat) : Check :=
  let key := "PCC 33.110.210 B, Table 110-4"
  match farTenths p with
  | none => ⟨key, .requiresLegalReview,
      "No base ratio computed. The R10 and R20 cap applies only below 10,000 square feet."⟩
  | some ratio => match area with
    | none | some 0 => ⟨key, .insufficientInformation, "Supply total counted floor area."⟩
    | some a => test key "Check floor area exclusions and bonus eligibility separately."
        (10 * a ≤ ratio * p.lotSqFt)

def exempt (f : Facts) : Bool :=
  f.averageSlopeBps.any (· ≥ 2000) || f.frontRiseIn.any (· > 36) ||
    f.residentialConversion == some true

def visitability (units : Nat) (f : Facts) : Check :=
  let key := "PCC 33.110.265 E.3"
  if exempt f then
    ⟨key, .conditionallyPermitted, "A supplied visitability exemption applies. Verify its basis."⟩
  else if f.dwellings.length > units then
    ⟨key, .requiresLegalReview, "More dwelling records than proposed units."⟩
  else if f.dwellings.any visitable then
    test key "At least one dwelling meets all four visitability standards." true
  else if f.dwellings.length < units || f.averageSlopeBps.isNone || f.frontRiseIn.isNone ||
      f.residentialConversion.isNone then
    ⟨key, .insufficientInformation, "Verify remaining dwellings and possible exemptions."⟩
  else test key "No dwelling meets all four visitability standards." false

/-- Passing the non-exempt unit check requires one witness for every feature. -/
theorem same_dwelling (units : Nat) (f : Facts) (hn : exempt f = false)
    (h : (visitability units f).result = .conditionallyPermitted) :
    ∃ d ∈ f.dwellings, visitable d = true := by
  simp [visitability, hn, test] at h
  split at h
  · contradiction
  split at h
  · assumption
  split at h <;> contradiction

def evaluate (p : Proposal) (f : Facts) (mapped : Bool) : Json :=
  let supported := (standard p.zone).isSome && (p.units == 3 || p.units == 4) &&
    p.lotSqFt > 0 && p.footprintSqFt > 0 && p.heightIn > 0
  let ratio := if supported then farTenths p else none
  let checks : Array Check := if supported then
    #[overlay f.constrained mapped, floorArea p f.floorAreaSqFt, visitability p.units f]
    else #[⟨"PCC 33.110.265 E", .insufficientInformation,
      "Supply an R20 through R2.5 triplex or fourplex with positive areas and height."⟩]
  Json.mkObj [("status", toJson Outcome.requiresLegalReview),
    ("checks", toJson checks), ("baseFarTenths", toJson ratio),
    ("maxFloorAreaTenthsSqFt", toJson (ratio.map (· * p.lotSqFt))),
    ("baseChecks", toJson (Development.evaluate p))]

end Portland.Infill
