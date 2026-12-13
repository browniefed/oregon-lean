import Portland

/-! Executable regression cases. All examples are hypothetical. -/

namespace Examples.Housing

open Portland.Title30.Relocation

def exactTen : Increase := { baseCents := 150_000, newCents := 165_000 }

#guard !reachesThreshold { exactTen with newCents := 164_999 }
#guard reachesThreshold exactTen
#guard reachesThreshold { exactTen with newCents := 165_001 }
#guard !reachesThreshold { baseCents := 150_001, newCents := 165_001 }
#guard scheduledPayment exactTen (some 45) .oneBedroom == some 3300
#guard scheduledPayment exactTen (some 45) .singleRoomLease == some 2900
#guard scheduledPayment exactTen (some 46) .twoBedrooms == none
#guard scheduledPayment exactTen none .studioOrSRO == none
#guard scheduledPayment exactTen (some 1) .threeOrMore == some 4500
#guard scheduledPayment exactTen (some 0) .twoBedrooms == some 4200
#guard paymentOnTime 31
#guard !paymentOnTime 32
#guard !paymentOnTime 45

end Examples.Housing

open Portland.Title16 Portland.Title16.Places

namespace Examples

def ordinary : Event where
  directedUnderTitle16 := false
  necessaryToAvoidConflict := false
  taxi := { isTaxi := false, attended := true, lawfullyOccupiesZone := false,
            properlySignedZone := false }

def cab : Event :=
  { ordinary with taxi := { isTaxi := true, attended := true, lawfullyOccupiesZone := true,
                            properlySignedZone := true } }

-- Both distance readings agree at nine feet. A local exception affects only C.
def overlap : List Feature := [.hydrant 108, .inCrosswalk]
#guard findings .inclusive ordinary overlap == [.C, .Q]
#guard findings .inclusive cab overlap == [.Q]
#guard findings .inclusive { cab with taxi.attended := false } overlap == [.C, .Q]
#guard findings .inclusive { cab with taxi.properlySignedZone := false } overlap == [.C, .Q]
#guard findings .inclusive { cab with taxi.lawfullyOccupiesZone := false } overlap == [.C, .Q]
#guard findings .inclusive { cab with taxi.isTaxi := false } overlap == [.C, .Q]
#guard findings .inclusive { ordinary with directedUnderTitle16 := true } overlap == []
#guard findings .exclusive { ordinary with necessaryToAvoidConflict := true } overlap == []

-- At exactly ten feet, the choice of reading matters.
#guard findings .inclusive ordinary [.hydrant 120] == [.C]
#guard findings .exclusive ordinary [.hydrant 120] == []
#guard findings .inclusive ordinary [.hydrant 121] == []

-- These are independent test inputs, not a claim that one site has every feature.
def sampleFeatures : List Feature := [
  .nearIntersection 500 73 false false, .fireStationDriveway 179 false, .hydrant 119,
  .inFrontOfAccessRamp, .ruralMailbox 120 480 false false, .parkOrGolfCourse true false false false,
  .areaPermitProgramViolation, .massTransitLaneOrStreet, .plantingStripSidewalkOrPedestrianWay,
  .shoulder true 2399 false, .restrictedHighwayOrElevatedStructureOrApproach false,
  .cityPersonnelParking false true, .coversOrBlocksWaterConnection, .municipalTerminal false,
  .municipalPierOrDock true false, .inIntersection, .inCrosswalk, .tunnel false,
  .nearRail 100 (some 299) false, .betweenDividedRoadways, .bicycleLanePathOrTrail,
  .inFrontOfDriveway]

#guard findings .exclusive ordinary sampleFeatures ==
  [.A, .B, .C, .D, .E, .F, .G, .H, .I, .J, .K, .L, .M, .N, .O, .P, .Q, .R, .S, .T, .U, .V]

#guard findings .inclusive ordinary [
  .nearIntersection 500 72 false false, .nearIntersection 601 73 true false,
  .nearIntersection 500 73 true true, .fireStationDriveway 10 true,
  .ruralMailbox 0 479 false false, .ruralMailbox 0 1080 false false,
  .ruralMailbox 0 600 true false, .ruralMailbox 0 600 false true,
  .parkOrGolfCourse true true false false, .parkOrGolfCourse false false true false,
  .parkOrGolfCourse false false false true, .shoulder true 2400 false, .shoulder true 0 true,
  .restrictedHighwayOrElevatedStructureOrApproach true, .cityPersonnelParking true true,
  .cityPersonnelParking false false, .municipalTerminal true, .municipalPierOrDock true true,
  .tunnel true, .nearRail 85 none false, .nearRail 1 (some 10) true] == []

#guard findings .exclusive ordinary [
  .nearIntersection 500 72 true false, .shoulder false 2400 true, .nearRail 83 none false] ==
  [.A, .J, .S]

-- §16.20.210. Each pair lists independent-ban then specific-allowance results.
def compareReadings (h : Halt) : Bool × Bool :=
  (noParkingZone .independentBan h, noParkingZone .specificAllowance h)

#guard compareReadings (.passengerTransfer 29_999) == (false, false)
#guard compareReadings (.passengerTransfer 30_000) == (true, false)
#guard compareReadings (.passengerTransfer 30_001) == (true, true)
#guard compareReadings .otherVoluntary == (true, true)
#guard compareReadings .obeyPoliceOrTrafficControl == (false, false)
#guard noStoppingZone (.passengerTransfer 1)
#guard !noStoppingZone .obeyPoliceOrTrafficControl

end Examples

namespace Examples.Deposits
open Oregon.Deposits

#guard deadline (.ordinary (some 10) (some 12)) == some 43
#guard deadline (.ordinary (some 12) (some 10)) == some 43
#guard deadline (.ordinary (some 10) none) == none
#guard deadline (.abandoned (some 20) (some 12) none (some 19)) == some 43
#guard deadline (.abandoned none none none none) == none

example : Portland.Structure.Code.T29.«s29.60.070».has "B/2" = true := by decide
end Examples.Deposits
