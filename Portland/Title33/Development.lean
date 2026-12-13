import Oregon.Review

/-! Base standards from the December 11, 2026 Chapter 33.110 snapshot.
These are separate checks. A pass never certifies an application or adjusts a site.
Use measured whole square feet and inches. Fractions require separate review. -/
namespace Portland.Development
open Oregon.Review Lean

structure Standard where
  triplexOrFourplexMinSqFt : Nat
  heightIn : Nat
  frontIn : Nat
  sideIn : Nat
  rearIn : Nat
  garageIn : Nat
  deriving Repr, ToJson

def standard : String → Option Standard
  | "R20" => some ⟨12000,360,240,120,120,216⟩
  | "R10" => some ⟨6000,360,240,120,120,216⟩
  | "R7" => some ⟨4200,360,180,60,60,216⟩
  | "R5" => some ⟨3000,360,120,60,60,216⟩
  | "R2.5" => some ⟨1500,420,120,60,60,216⟩
  | _ => none

/-- Table 110-5 expressed in fortieths of a square foot to avoid rounding. -/
def coverage40 (lot : Nat) : Nat :=
  if lot < 3000 then 20 * lot
  else if lot < 5000 then 60000 + 15 * (lot - 3000)
  else if lot < 20000 then 90000 + 6 * (lot - 5000)
  else 180000 + 3 * (lot - 20000)

theorem coverage_monotone (a b : Nat) (h : a ≤ b) : coverage40 a ≤ coverage40 b := by
  unfold coverage40
  repeat' first | omega | split

structure Proposal where
  zone : String
  lotSqFt : Nat
  units : Nat
  footprintSqFt : Nat
  heightIn : Nat
  frontIn : Nat
  sideIn : Nat
  rearIn : Nat
  /-- None means no applicable garage entrance. -/
  garageIn : Option Nat
  /-- Includes qualifying private street or pedestrian connections. -/
  qualifyingFrontage : Option Bool
  deriving FromJson, ToJson, Repr

def test (source message : String) (ok : Bool) : Check :=
  ⟨source, if ok then .conditionallyPermitted else .requiresLegalReview,
   (if ok then "Meets base test. " else "Outside base test. ") ++ message⟩

def evaluate (p : Proposal) : Array Check :=
  match standard p.zone with
  | none => #[⟨"PCC 33.110", .requiresLegalReview, "Unsupported base zone."⟩]
  | some s =>
    if p.lotSqFt == 0 || p.footprintSqFt == 0 || p.heightIn == 0 ||
        (p.units != 3 && p.units != 4) then
      #[⟨"PCC 33.110.265 E", .insufficientInformation, "Supply a triplex or fourplex proposal with positive areas and height."⟩]
    else #[
      test "PCC 33.110.265 E, Table 110-7" "Review any authorized adjustments."
        (p.lotSqFt ≥ s.triplexOrFourplexMinSqFt),
      test "PCC 33.110.225, Table 110-5" "Review exceptions to building coverage."
        (40*p.footprintSqFt ≤ coverage40 p.lotSqFt),
      test "PCC 33.110.215, Table 110-4" "Review height exceptions and measurement."
        (p.heightIn ≤ s.heightIn),
      test "PCC 33.110.220, Table 110-4" "Review lot lines and setback exceptions."
        (p.frontIn ≥ s.frontIn && p.sideIn ≥ s.sideIn && p.rearIn ≥ s.rearIn &&
         p.garageIn.all (· ≥ s.garageIn)),
      match p.qualifyingFrontage with
      | none => ⟨"PCC 33.110.265 E", .insufficientInformation, "Frontage needs verification."⟩
      | some b => test "PCC 33.110.265 E" "Check frontage and connection criteria." b,
      ⟨"PCC 33.110", .requiresLegalReview,
       "Verify FAR, visitability, overlays, plan district, exceptions, land division, utilities and other applicable rules."⟩
    ]

#guard coverage40 3000 == 60000
#guard coverage40 5000 == 90000
#guard coverage40 20000 == 180000
/-- PCC 33.110.205 B–C. Total site area, which can differ from tax lot area. -/
def density (zone : String) (siteSqFt units : Nat) (newDevelopment : Bool)
    (constrained : Option Bool) : Check :=
  let threshold := match zone with
    | "R7" => 14000 | "R5" => 10000 | "R2.5" => 5000 | _ => 0
  let key := "PCC 33.110.205"
  if siteSqFt == 0 then ⟨key, .insufficientInformation, "Verify total site area."⟩
  else if threshold == 0 || !newDevelopment || units == 0 || siteSqFt < threshold ||
      constrained == some true then
    ⟨key, .requiresLegalReview, "No two-unit minimum established by this test."⟩
  else if constrained.isNone then
    ⟨key, .insufficientInformation, "Check the Constrained Sites overlay."⟩
  else test key "Minimum two units for this site." (units ≥ 2)

#guard (density "R5" 10000 1 true (some false)).result == .requiresLegalReview
#guard (density "R5" 10000 2 true (some false)).result == .conditionallyPermitted
#guard (density "R5" 10000 2 true none).result == .insufficientInformation
#guard (density "R7" 14000 2 true (some true)).result == .requiresLegalReview
end Portland.Development
