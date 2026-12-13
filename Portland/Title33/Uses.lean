import Portland.Title33.Development

namespace Portland.Development
open Lean Oregon.Review

/-- Table 110-1 and PCC 33.110.100. Use classification and sitewide group living
area are supplied by the reviewer. Base permissions remain subject to other standards. -/
def primaryUse (zone category : String) (groupArea : Option Nat) : Check :=
  let key := "PCC 33.110.100, Table 110-1"
  if zone != "RF" && (standard zone).isNone then
    ⟨key, .requiresLegalReview, "Outside these single-dwelling zones."⟩
  else match category with
  | "household" => ⟨key, .conditionallyPermitted, "Allowed base use. Check development and overlay standards."⟩
  | "group" => match groupArea with
    | none => ⟨key, .insufficientInformation, "Supply total net group living area on site."⟩
    | some n => if n > 3500 then ⟨key, .requiresLegalReview, "Conditional use review required."⟩
                else ⟨key, .conditionallyPermitted, "Within the limited-use area threshold."⟩
  | "retailPlantNursery" => ⟨key, .requiresLegalReview, "Conditional use review required."⟩
  | "office" | "otherRetail" | "commercialParking" | "selfStorage" | "vehicleRepair" =>
    ⟨key, .prohibited, "Prohibited as this primary use under the base table. Check other applicable rules."⟩
  | _ => ⟨key, .requiresLegalReview, "Unmodeled use category."⟩

/-- Residential conduit standard only. A half-space calls for independent rounding review. -/
def charging (units spaces equipped : Nat) : Check :=
  let key := "PCC 33.266.110 C.2"
  if units < 5 || spaces == 0 || equipped > spaces then
    ⟨key, .requiresLegalReview, "Check building unit count and dwelling parking supply."⟩
  else if spaces > 12 && spaces % 2 == 1 && 2 * equipped + 1 == spaces then
    ⟨key, .requiresLegalReview, "Fractional result. Verify the applicable rounding rule."⟩
  else test key "Check adjacent conduit supporting Level 2 installation."
      (if spaces ≤ 6 then equipped == spaces else equipped ≥ 6 && equipped * 2 ≥ spaces)

/-- Table 610-1, column C, single base zone and no new street.
Caller establishes applicability of C and supplies the union of all exclusions. -/
def ordinaryDivision (zone : String) (area excluded lots : Nat) (eligible : Option Bool) : Check :=
  let key := "PCC 33.610.100 B, C, E and Table 610-1"
  let divisor := match zone with
    | "RF" => 87120 | "R20" => 20000 | "R10" => 10000 | "R7" => 7000
    | "R5" => 5000 | "R2.5" => 2500 | _ => 0
  if divisor == 0 || area == 0 || excluded > area || lots == 0 || eligible != some true then
    ⟨key, .requiresLegalReview, "Verify a no-street, single-zone, column C division and excluded areas."⟩
  else if area % divisor != 0 || (4 * (area - excluded)) % (5 * divisor) != 0 then
    ⟨key, .requiresLegalReview, "A density formula is fractional. Verify rounding and exceptions."⟩
  else
    let hi := area / divisor
    let lo := min (hi - 1) (4 * (area - excluded) / (5 * divisor))
    test key s!"Density range {lo} through {hi}. Check lot dimensions and remaining standards."
      (lo ≤ lots && lots ≤ hi)

#guard (primaryUse "R5" "group" (some 3500)).result == .conditionallyPermitted
#guard (primaryUse "R5" "group" (some 3501)).result == .requiresLegalReview
#guard (charging 5 7 6).result == .conditionallyPermitted
#guard (charging 5 6 5).result == .requiresLegalReview
#guard (ordinaryDivision "R5" 25000 0 4 (some true)).result == .conditionallyPermitted
#guard (ordinaryDivision "R5" 25000 0 6 (some true)).result == .requiresLegalReview
end Portland.Development
