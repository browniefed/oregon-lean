/-!
# Portland, Oregon — PCC §16.20.130 A–V

https://www.portland.gov/code/16/20/130

Input is a parking or stopping event. Each feature records one relevant
location or circumstance. Supply all applicable features, including overlaps.
-/

namespace Portland.Title16.Places

inductive Clause where
  | A | B | C | D | E | F | G | H | I | J | K
  | L | M | N | O | P | Q | R | S | T | U | V
  deriving Repr, DecidableEq

/-- Make the interpretation of “within” explicit at exact distances. -/
inductive Boundary where
  | inclusive
  | exclusive
  deriving Repr, DecidableEq

def Boundary.within (b : Boundary) (inches feet : Nat) : Bool :=
  match b with
  | .inclusive => decide (inches ≤ 12 * feet)
  | .exclusive => decide (inches < 12 * feet)

structure Taxi where
  isTaxi : Bool
  attended : Bool
  lawfullyOccupiesZone : Bool
  properlySignedZone : Bool
  deriving Repr

def Taxi.qualifies (t : Taxi) : Bool :=
  t.isTaxi && t.attended && t.lawfullyOccupiesZone && t.properlySignedZone

/-- Facts for one event. Both exceptions in the opening sentence are local
to this section. The taxi exception is narrower still. -/
structure Event where
  directedUnderTitle16 : Bool
  necessaryToAvoidConflict : Bool
  taxi : Taxi
  deriving Repr

/-- Distances and heights are exact whole inches. A Boolean is a supplied
finding of fact, including any necessary classification under other rules. -/
inductive Feature where
  /-- A. Obstruction by vehicle design, modification or load of approaching traffic,
  a traffic sign or signal, or a pedestrian in a crosswalk. -/
  | nearIntersection (distanceIn heightIn : Nat) (obscuresView outgoingOneWay : Bool)
  /-- B. Only official signs or markings can supply this allowance. -/
  | fireStationDriveway (distanceIn : Nat) (allowedBySignsOrMarkings : Bool)
  /-- C. A hydrant need not be marked. -/
  | hydrant (distanceIn : Nat)
  | inFrontOfAccessRamp
  /-- E. A rural vehicle-delivery mailbox. Use the official postal holiday calendar. -/
  | ruralMailbox (lateralDistanceIn : Nat) (minuteOfDay : Fin 1440) (sunday postalHoliday : Bool)
  /-- F. Service requires a City or City-authorized vehicle doing park or course work.
  Designation must be official and a written permit must come from Parks and Recreation. -/
  | parkOrGolfCourse (designated openToPublic authorizedService writtenParksPermit : Bool)
  /-- G. Assessed separately under the applicable area parking permit program. -/
  | areaPermitProgramViolation
  /-- H. Classify the lane or street under §16.50. -/
  | massTransitLaneOrStreet
  | plantingStripSidewalkOrPedestrianWay
  /-- J. Warnings require a person in each direction warning approaching motorists. -/
  | shoulder (adjacentLaneClear : Bool) (minVisibilityIn : Nat) (warningsBothWaysAtLeast200ft : Bool)
  | restrictedHighwayOrElevatedStructureOrApproach (permittedUnderTitle16 : Bool)
  /-- L. City-owned or operated property reserved for authorized City personnel. -/
  | cityPersonnelParking (consent visibleRestrictiveSign : Bool)
  /-- M. On, over or blocking access to a meter, valve or other appliance in use
  on a Portland Water Bureau meter connection, including on private property. -/
  | coversOrBlocksWaterConnection
  /-- N. Official signs or markings must permit both place and manner. -/
  | municipalTerminal (permittedBySignsOrMarkings : Bool)
  /-- O. A pier or dock of a municipal terminal, with loading or unloading of freight. -/
  | municipalPierOrDock (handlingFreight compliesWithSignsOrMarkings : Bool)
  | inIntersection
  | inCrosswalk
  | tunnel (designatedSpace : Bool)
  | nearRail (nearestRailIn : Nat) (crossingCenterIn : Option Nat) (designatedSpace : Bool)
  | betweenDividedRoadways
  | bicycleLanePathOrTrail
  /-- V. Any part of the entrance or exit to the public right-of-way. See §16.90.105. -/
  | inFrontOfDriveway
  deriving Repr

private def flagIf (test : Bool) (clause : Clause) : Option Clause :=
  if test then some clause else none

/-- Check the location-specific elements and exceptions of a single clause.
For A use the greater height of the vehicle and any view-obstructing attachment.
For E use zero directly in front. For J take the lesser of the two sight distances.
For S supply a center distance only at a rail or light rail crossing. -/
def reason (b : Boundary) (t : Taxi) : Feature → Option Clause
  | .nearIntersection d height obscures outgoing =>
      flagIf (b.within d 50 && (decide (72 < height) || obscures) && !outgoing) .A
  | .fireStationDriveway d allowed => flagIf (b.within d 15 && !allowed) .B
  | .hydrant d => flagIf (b.within d 10 && !t.qualifies) .C
  | .inFrontOfAccessRamp => some .D
  | .ruralMailbox d minute sunday holiday =>
      flagIf (decide (d ≤ 120 ∧ 480 ≤ minute.val ∧ minute.val < 1080) && !sunday && !holiday) .E
  | .parkOrGolfCourse designated isOpen service permit =>
      flagIf (!((designated && isOpen) || service || permit)) .F
  | .areaPermitProgramViolation => some .G
  | .massTransitLaneOrStreet => some .H
  | .plantingStripSidewalkOrPedestrianWay => some .I
  | .shoulder clear visibility warned =>
      flagIf (!(clear && (decide (2400 ≤ visibility) || warned))) .J
  | .restrictedHighwayOrElevatedStructureOrApproach permitted => flagIf (!permitted) .K
  | .cityPersonnelParking consent sign => flagIf (sign && !consent) .L
  | .coversOrBlocksWaterConnection => some .M
  | .municipalTerminal permitted => flagIf (!permitted) .N
  | .municipalPierOrDock freight complies => flagIf (!(freight && complies)) .O
  | .inIntersection => some .P
  | .inCrosswalk => some .Q
  | .tunnel designated => flagIf (!designated) .R
  | .nearRail rail center designated =>
      let nearCrossing := center.any fun d => b.within d 25
      flagIf ((b.within rail 7 || nearCrossing) && !designated) .S
  | .betweenDividedRoadways => some .T
  | .bicycleLanePathOrTrail => some .U
  | .inFrontOfDriveway => some .V

/-- Preserve one reason per matching feature, in input order. -/
def findings (b : Boundary) (e : Event) (features : List Feature) : List Clause :=
  if e.directedUnderTitle16 || e.necessaryToAvoidConflict then []
  else features.filterMap (reason b e.taxi)

/-- Neither section-wide exception depends on the locations supplied. -/
theorem exception_clears_section (b : Boundary) (e : Event) (fs : List Feature)
    (h : e.directedUnderTitle16 = true ∨ e.necessaryToAvoidConflict = true) :
    findings b e fs = [] := by
  simp [findings, h]

/-- A taxi exception for a hydrant cannot erase a separate crosswalk finding. -/
theorem crosswalk_survives (b : Boundary) (e : Event) (fs : List Feature)
    (hd : e.directedUnderTitle16 = false) (hn : e.necessaryToAvoidConflict = false)
    (hq : Feature.inCrosswalk ∈ fs) : Clause.Q ∈ findings b e fs := by
  simp only [findings, hd, hn, Bool.false_or, Bool.false_eq_true, ↓reduceIte]
  exact List.mem_filterMap.mpr ⟨.inCrosswalk, hq, rfl⟩

/-- On every input, the two hydrant readings differ only at exactly ten
feet, and then only when the taxi exception does not apply. -/
theorem hydrant_boundary_iff (t : Taxi) (d : Nat) :
    reason .inclusive t (.hydrant d) ≠ reason .exclusive t (.hydrant d) ↔
      d = 120 ∧ t.qualifies = false := by
  cases ht : t.qualifies
  · simp [reason, flagIf, Boundary.within, ht]
    split <;> split <;> simp_all <;> omega
  · simp [reason, flagIf, ht]

end Portland.Title16.Places
