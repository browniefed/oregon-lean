import Lean
import Oregon.Building.PipeSupport
import Oregon.Building.Equipment
import Oregon.Building.Structure
import Oregon.Building.Location
import Oregon.Building.Installation
import Oregon.Building.Electrical
import Oregon.Building.Mechanical
import Oregon.Building.ServiceAccess
import Oregon.Building.Interfaces
import Oregon.Building.Repair
import Oregon.Building.EnergyHVAC
import Oregon.Building.Refrigerant
import Oregon.Building.Duct
import Oregon.Building.ResidentialFan
import Oregon.Building.Climate
import Oregon.Building.Split
import Oregon.Building.PipeInsulation
import Oregon.Building.HomeLight
import Oregon.Building.HeatMeasure
import Oregon.Building.Shower
import Oregon.Building.EnergyForms
import Oregon.Building.EnergyProject
import Oregon.Building.EnergyLighting
import Oregon.Building.EnergySystems
import Oregon.Building.Guard
import Oregon.Building.Ramp
import Oregon.Building.ElevatorPit
import Oregon.Building.AccessibleDoor
import Oregon.Building.FixtureSetting
import Oregon.Building.LiftDisconnect
import Oregon.Building.LiftPower
import Oregon.Building.EnergyRating
import Oregon.Building.Fenestration
import Oregon.Building.SupplementalHeat
import Oregon.Building.AirBarrier
import Oregon.Building.Simulation
import Oregon.Building.EnvelopeOpenings
import Oregon.Building.Insulation
import Oregon.Building.FixtureEfficiency
import Oregon.Building.RoomAccessory
import Oregon.Building.AccessibleToilet
import Oregon.Building.AccessibleBasin
import Oregon.Building.AccessibleUrinal
import Oregon.Building.AccessibleShower
import Oregon.Building.R3Expansion
import Oregon.Building.AccessScope
import Oregon.Building.StructuralErrata
import Oregon.Building.AlternativeApproval
import Oregon.Building.Tankless
import Oregon.Building.WetVent
import Oregon.Building.Vessel
import Oregon.Building.FireAlarm
import Oregon.Building.FaultCurrent
import Oregon.Building.MeasurePackage
import Oregon.Building.ZoneControl
import Oregon.Building.EnergySummary
import Oregon.Building.FireTurn
import Oregon.Building.DoorDefault
import Oregon.Building.Aerial
import Oregon.Building.ParkService
import Oregon.Building.ParkWalk
import Oregon.Building.ParkLighting
import Oregon.Building.ParkLot
import Oregon.Building.AccessTravel
import Oregon.Building.ParkPlay
import Oregon.Building.ParkExtent
import Oregon.Building.AccessAlternate
import Oregon.Building.ParkingSign
import Oregon.Building.ExhaustFan
import Oregon.Building.HouseAir
import Oregon.Building.WiringSupport
import Oregon.Building.EgressVolume
import Oregon.Building.EgressWidth
import Oregon.Building.OccupantLoad
import Oregon.Building.Occupancy
import Oregon.Building.EgressProjection
import Oregon.Building.SimpleEnergy
import Oregon.Building.SimpleHvac
import Oregon.Building.SimpleLighting
import Oregon.Building.RoomLighting
import Oregon.Building.ExteriorLighting
import Oregon.Building.DryerLouver
import Oregon.Building.StallHead
import Oregon.Building.ServiceBarrier
import Oregon.Building.CommercialAAV
import Oregon.Building.HomeAAV
import Oregon.Building.SmartStat
import Oregon.Building.GrayMark
import Oregon.Building.GrayWater
import Oregon.Building.LiftRoof
import Oregon.Building.BoilerBank
import Oregon.Building.LiftRoom
import Oregon.Building.HomeLift
import Oregon.Building.Dumbwaiter
import Oregon.Building.LiftRecall
import Oregon.Building.RecallControl
import Oregon.Building.VesselInstall
import Oregon.Building.PressureHistory
import Oregon.Building.InspectionCycle
import Oregon.Building.PipeWork
import Oregon.Building.DuctlessDisconnect
import Oregon.Building.PanelProtection
import Oregon.Building.OutletProduct
import Oregon.Building.PumpProtection
import Oregon.Building.SolarShutdown
import Oregon.Building.MotorProtection
import Oregon.Building.HazardBond
import Oregon.Building.ConduitSeal
import Oregon.Building.DryerExhaust
import Oregon.Building.ExhaustOpening
import Oregon.Building.CookingExhaust
import Oregon.Building.DuctInstallation
import Oregon.Building.BuriedDuct
import Oregon.Building.CavityAir
import Oregon.Building.ReturnAir
import Oregon.Building.CombustionAir
import Oregon.Building.VentEnclosure
import Oregon.Building.OilVent
import Oregon.Building.PoweredEquipment
import Oregon.Building.StationaryGenerator
import Oregon.Building.Kiln
import Oregon.Building.CommonVent
import Oregon.Building.Chimney
import Oregon.Building.Hydronic
import Oregon.Building.OilStorage
import Oregon.Building.OilTank
import Oregon.Building.ResidentialHeater
import Oregon.Building.SolarLoop
import Oregon.Building.SolarReady
import Oregon.Building.PvLocation
import Oregon.Building.PvPath
import Oregon.Building.PvRoof
import Oregon.Building.GasRegulator
import Oregon.Building.GasHold
import Oregon.Building.GasPipe
import Oregon.Building.GarageAppliance
import Oregon.Building.GasMakeup
import Oregon.Building.FloodService
import Oregon.Building.OutdoorSupport
import Oregon.Building.HeatPumpDrain
import Oregon.Building.RooftopReplacement
import Oregon.Building.ThermalProduct
import Oregon.Building.PlumbingSafety
import Oregon.Building.Receptacle
import Oregon.Building.LegacyWiring
import Oregon.Building.ManufacturedDuct
import Oregon.Building.Parking
import Oregon.Building.MechanicalRecord
import Oregon.Building.Hydrogen
import Oregon.Building.Passage
import Oregon.Building.Residential
import Oregon.Building.Fire

/-! Experimental, single-condition checks. See Oregon/Building/README.md for
scope, source verification and the limits of the evidence supplied by callers. -/
namespace Oregon.Building
open Lean

inductive Rule where
  | escapeOpenings
  | pdxFireGrade | yamhillFireGrade
  | pdxAccessSeparation | pdxHydrantWidth | pdxDeadEndWidth | pdxLaneSigns | pdxGateWidth | pdxGateMotion
  | loftRungWidth | loftPitchMin | loftPitchMax | loftPitchSpread | loftIncline | loftRungRating
  | loftFloorArea | loftHighArea | loftBelow | loftHeadroom | loftRoomShare
  | applianceListing | labelTesting | labelInspection
  | labelAgency | labelLab | labelStaff
  | nameplateIdentity | nameplateRatings | componentMarks
  | fuelSuitability | fuelConversion | fuelInput
  | vibrationRestraint | repairApproval | windSupport
  | floodProtection | coastalWalls | seismicSupport
  | installationTerms | garageSeparation | ignitionZone | hydrogenInstallation
  | plantProtection | combustibleGap | areaMarking
  | locationConditions | hazardLocation | fuelRoom | combustionSource | damageBarrier
  | enclosureListing | outdoorLocation | shaftIntrusion | careAppliance
  | structureSafety | assemblyProtection | woodAlteration | engineeredWood
  | trussApproval | trussLoad | coldFormedCut | steelAlteration
  | hoodSuppression | gasTestPressure | gasTestDuration | gasTestDrop
  | h2Floor | h2Output | h2Short | h2Band | h2FreeArea | h2Pair | h2Ignition | h2Engineered
  | guardPresent | guardHeight | guardEnds | guardGap
  | pitFloor | pitSides | pitControl | pitLining | pitSafeguards
  | applianceService | ignitionHeight | garageHeight | applianceGrade
  | homeOpeningShort | homeOpeningLong | homeRouteWidth | homeRouteHeight | homeRouteLength | homeAtticDeck | homeLining | homeService
  | applianceOpeningShort | applianceOpeningLong | atticFloorWidth | underfloorLining
  | hvacEnergy | gasInterface | electricalInterface | plumbingInterface | rodentEntry
  | homeRemoval | homeAtticPower | homeUnderfloorPower
  | serviceDisruption | removalFit | dwellingAccess | atticElectrical
  | applianceRouteWidth | applianceRouteHeight | applianceRouteLength
  | limitedShort | limitedLong | rearDepth
  | openPassage | largeAccess
  | dedicatedHeight | panelWidth | panelHeight | panelOpening | personnelOpening
  | personnelHardware | exitListing | exitActuator | exitForce | balancedPad | electricalLocks
  | panelControls | highVoltageControls | lightingService
  | panelLighting | highVoltageLighting
  | panelDepth | replacementDepth | applianceDepth | cleanoutWidth | parkingWidth | fireRoadWidth
  | pipeSpacing | pipeContinuous | pipeGuides | pipeLoads | pipeContact | pipeAttachment | pipeSeismic
  | nailThickness | nailExtension | shieldThickness | shieldExtension
  | cleanoutPath | cleanoutFront | cleanoutExtension
  | cleanoutHeight | fireRoadHeight | applianceWidth
  | adaRampSlope | adaRampCross | adaRampRise
  | elevatorPitMaterial | elevatorPitOpenings | elevatorPitHeight
  | adaDoorWidth | adaDoorThreshold | adaDoorHardware | adaDoorCloser | adaDoorSpring | adaDoorForce
  | fixtureSettingSide | fixtureSettingFront | fixtureSettingSpacing
  | liftDisconnectDoor | liftDisconnectGroup | liftDisconnectControl | liftDisconnectController | liftDisconnectSight | liftDisconnectRunway | liftDisconnectSwing
  | liftPowerGfci | liftPowerRemote | liftPowerOpening | liftPowerAutoClose | liftPowerRestore
  | eriScore26 | eriEnvelope26 | eriVerification26 | eriSoftware26 | eriPermit26 | eriOccupancy26
  | openingRate26 | openingTest26 | openingListing26 | openingSeal26 | openingGlass26
  | backupLockout26 | backupEvent26
  | airContinuity26 | airSealant26 | airJoints26 | airBlower26 | airDuctTest26 | airPlate26 | airGeneral26 | airCeiling26 | airAttic26 | airWalls26 | airKnee26 | airRim26 | airFloor26 | airShaft26 | airGarage26 | airLights26 | airBath26 | airBoxes26 | airBoots26
  | simAnnual26 | simEnvelope26 | simTool26 | simInputs26 | simVendor26 | simPermit26 | simOccupancy26
  | envelopeLabel26 | envelopeSolarium26 | envelopeAlteration26 | envelopeHeaders26 | envelopeBelowGrade26 | envelopeCeiling26 | envelopePerimeter26 | envelopeHydronic26
  | insulationProduct26 | insulationBatt26 | insulationExposure26 | insulationAccess26 | insulationVapor26 | insulationCover26
  | insulationAttic26 | insulationDepth26 | insulationVent26 | insulationRecess26 | insulationBaffle26 | insulationBuried26 | insulationHatch26 | insulationDam26 | insulationDoor26 | insulationStair26
  | lavatoryRate26 | urinalVolume26 | kitchenRate26
  | adaMirrorHeight | adaShelfHeight
  | adaToiletLocation | adaToiletClearance | adaToiletOverlap | adaToiletSeat | adaToiletSideBar | adaToiletRearBar | adaToiletFlush | adaToiletDispenser
  | adaCompartmentWidth | adaCompartmentDepth
  | adaBasinFloor | adaBasinAlcove | adaBasinKnee | adaBasinToe | adaBasinCabinet | adaBasinHeight | adaBasinFaucet | adaBasinMetering | adaBasinPipes
  | adaTransferSize | adaTransferEntry | adaTransferClearance
  | adaRollInSize | adaRollInEntry | adaRollInClearance
  | adaAlternateSize | adaAlternateEntry | adaShowerBars
  | adaTransferControls | adaRollInControls | adaAlternateControls
  | adaSeatHeight | adaSeatPosition | adaSeatRectangle | adaSeatLShape | adaSeatStrength
  | adaShowerSeat | adaShowerOperation | adaShowerSpray
  | adaShowerWater | adaShowerThreshold | adaShowerEnclosure
  | adaUrinalHeight | adaUrinalDepth | adaUrinalFloor | adaUrinalControls
  | r3Stories | r3Height | r3Roof | r3Dwellings
  | r3Multifamily | r3TotalArea | r3Occupancy | r3SharedArea
  | r3Partitions | r3Horizontal | r3SameLot | r3Residence
  | r3Alarms | r3Exterior | r3Escape | r3EnergyBasis
  | r3EnergyMeasure | r3Prescriptive | r3FloorLoad | r3SharedLoad
  | r3Conversion
  | accessAffected | accessElevatorRequired | accessElevatorProvided
  | osscAssemblyPrimary | osscSfrmThickness | osscErcesBackbone | osscErcesConnection
  | osscWeldInspection
  | altMechanical | altStructural | altResidential
  | tanklessDomestic | tanklessCombustion | tanklessPotableLoop | tanklessIsolatedLoop
  | tanklessBackflow
  | wetVentLastConnection
  | vesselStorage | vesselInstantaneous | vesselAssembly | vesselSmall
  | vesselFarmBoiler | vesselFarmTank | vesselLowPressure
  | vesselBeverageSmall | vesselBeverageLarge | vesselBeveragePortable
  | alarmCircuitDedicated | alarmCircuitLocation | alarmCircuitMarking | alarmCircuitLegibility
  | alarmCircuitProtection
  | serviceCurrentMarking | serviceCurrentDocumentation | serviceCurrentModification
  | dwellingMeasureCompatibility | dwellingMeasureCount | dwellingMeasureDuctless | dwellingMeasureUa
  | dwellingMeasureVentilation | dwellingMeasureRenewable
  | zoneControlInput
  | summaryPosting | summaryLocation | summaryPermit | summaryInsulation
  | summaryGlazing | summaryEquipment | summaryLeakage | summarySolar
  | summaryReady | summaryRating | summarySimulated
  | pdxTurnInside | pdxTurnOutside
  | doorDefaultLite | doorDefaultGap | doorDefaultCoating | doorDefaultBreakMaterial
  | doorDefaultRating
  | pdxAerialAccess | pdxAerialSprinkler | pdxAerialAttic | pdxAerialStairs
  | pdxAerialSlope | pdxAerialRoofAccess | pdxAerialHatch | pdxAerialSignage
  | pdxAerialStandpipe | pdxAerialException
  | parkServiceCapacity | parkServiceAccessory | parkServiceFlood | parkServiceUpgrade
  | parkWalkWidth | parkWalkRunning | parkWalkCross | parkWalkSurface
  | parkWalkObstruction | parkWalkSeparation | parkWalkRoad
  | parkLightAverage | parkLightUniformity | parkLightAutomatic | parkLightResident
  | parkLightMaintenance
  | parkLotCoverage
  | travelBasis | travelClaim | travelPriority | travelDocuments
  | travelEquivalent | travelReview
  | parkPlayDedicated | parkPlaySmallest | parkPlayAggregate
  | parkExtentStreetWidth | parkExtentSurface | parkExtentTraffic | parkExtentSpaceWidth
  | parkExtentSpaceLength
  | accessAltFloor | accessAltEquivalent | accessAltStatutes | accessAltGrounds
  | accessAltFeasible
  | stallSignMain | stallSignVisible | stallSignVan | stallSignBelow
  | stallSignChair | stallSignReflective | stallSignPost
  | homeExhaustCapacity | homeExhaustRating | homeExhaustPressure | homeExhaustSound
  | homeExhaustAutomatic | homeExhaustOutdoors | homeExhaustCirculation
  | homeAirBalance | homeAirControls | homeAirDistribution | homeAirRuntime
  | homeAirRate
  | wiringMvGap | wiringMvEnd | wiringMiGap | wiringNmGap
  | wiringNmEntry | wiringNmLength | wiringNmEdge | wiringFmcGap
  | wiringFmcEnd | wiringLfmcGap | wiringLfmcEnd | wiringEntGap
  | wiringEntEnd
  | ofcPathCeiling | ofcPathHeadroom | ofcPathReduced | ofcPathBarrier
  | ofcPathBarrierEdge | ofcPathAccessible | ofcPathSurface | ofcPathAttachment
  | ofcPathUninterrupted | ofcPathCapacity | ofcPathConveyance
  | ofcWidthComponent | ofcWidthStair | ofcWidthOther | ofcWidthContinuity
  | ofcLoadMinimum | ofcLoadIncrease | ofcLoadDiagram | ofcLoadPosting
  | ofcLoadSign
  | osscClaimTenantLoad | osscClaimRoomLoad | osscClaimRoomArea | osscClaimWorshipLoad
  | osscClaimKitchenBusiness | osscClaimLockupLoad | osscClaimEducationCount | osscClaimWorshipEducation
  | osscClaimDayCareCount | osscClaimDayCareSmall | osscClaimKitchenFactory | osscClaimBeverageModerate
  | osscClaimBeverageLow
  | ofcProjectionPost | ofcProjectionBetween | ofcProjectionHorizontal | ofcProjectionRail
  | simpleEnvelopeStories | simpleEnvelopeGross | simpleEnvelopeCurb | simpleEnvelopeWindow
  | simpleEnvelopeSky | simpleHvacStories | simpleHvacGross | simpleLightingGross
  | simpleLightingUse
  | simpleSystemZone | simpleSystemThermostat | simpleSystemHumidity | simpleSystemSetback
  | simpleSystemOptimum | simpleSystemBalance | simpleSystemInterlock | simpleSystemSupplemental
  | simpleSystemOutdoor
  | worksheetLightInterior
  | roomLightOfficeShutoff | roomLightOfficeManual | roomLightOfficeSensor | roomLightOfficeTravel
  | roomLightOfficeGarage | roomLightRetailShutoff | roomLightRetailSales | roomLightRetailSensor
  | roomLightRetailDaylight | roomLightRetailTravel | roomLightRetailGarage | roomLightSchoolShutoff
  | roomLightSchoolSensor | roomLightSchoolTravel | roomLightSchoolGarage
  | exteriorLightPower | exteriorLightDaylight | exteriorLightNonoperating | exteriorLightParkingMotion
  | dryerLouverPlacement | dryerLouverFins | dryerLouverDamper | dryerLouverSeparation
  | dryerLouverCleaning | dryerLouverScreening
  | stallHeadProjection | stallHeadClearance | stallHeadMaterial | stallHeadVan
  | stallHeadCirculation | stallHeadImpact
  | serviceBarrierRating | serviceBarrierContinuity
  | commercialAAVJustification | commercialAAVListing | commercialAAVStandards | commercialAAVInstallation
  | homeAAVWorkmanship | homeAAVGrouping | homeAAVRating | homeAAVElevation
  | homeAAVConnection | homeAAVAccess | homeAAVStack | homeAAVProhibited
  | homeAAVStandards
  | thermostat23Smart
  | grayMarkDurability | grayMarkIdentification | grayMarkInterval
  | grayWaterIsolation | grayWaterListing | grayWaterDischarge | grayWaterInstallation
  | grayWaterTesting | grayWaterAnchoring | grayWaterAccess | grayWaterSignage
  | grayWaterOverflow | grayWaterSize | grayWaterConnections | grayWaterMaterial
  | grayWaterValves
  | liftRoofWidth | liftRoofConstruction | liftRoofRailings | liftRoofIllumination
  | boilerBankPowerSide | boilerBankPowerBank | boilerBankHeatingBank | boilerBankManhole
  | liftRoomSign | liftRoomMaterials | liftRoomLighting | liftRoomEquipment
  | liftRoomSecurity
  | homeLiftClearance | homeLiftLighting | homeLiftLock | homeLiftOutsideAccess
  | homeLiftReach | homeLiftCeiling | homeLiftInterlock
  | dumbwaiterAccess | dumbwaiterAscent | dumbwaiterLadder | dumbwaiterStairs
  | liftRecallLocation | liftRecallDetector | liftRecallInstallation | liftRecallOutdoorOperation
  | recallControlOmission | recallControlPlacement | recallControlSeparate | recallControlAnnunciator
  | vesselInstallClearance | vesselInstallPlates | vesselInstallWeights | vesselInstallExpansion
  | vesselInstallVibration | vesselInstallInstallation
  | pressureHistoryScrap | pressureHistoryCycles | pressureHistoryRemote | pressureHistoryAlteration
  | pressureHistoryRerating
  | inspectionCyclePowerInternal | inspectionCyclePowerExternal | inspectionCycleCastExternal | inspectionCycleSteamInternal
  | inspectionCycleSteamExternal | inspectionCycleWaterInternal | inspectionCycleWaterExternal | inspectionCycleAmmoniaExternal
  | inspectionCycleAirInternal | inspectionCycleAirExternal | inspectionCycleBeverageInternal | inspectionCycleBeverageExternal
  | inspectionCycleExposedInternal | inspectionCycleExposedExternal | inspectionCycleResidualExternal | inspectionCycleHazardInternal
  | inspectionCycleHazardExternal | inspectionCycleAssemblyInternal | inspectionCycleAssemblyExternal
  | pipeWorkTiming | pipeWorkMaterial | pipeWorkWelding | pipeWorkBrazing
  | pipeWorkSupport | pipeWorkTests | pipeWorkProgram | pipeWorkProgramReview
  | pipeWorkRepairMaterials | pipeWorkNotice | pipeWorkProposedReview | pipeWorkCompletedInspection
  | ductlessDisconnectPower | ductlessDisconnectControl | ductlessDisconnectLocation | ductlessDisconnectLocking
  | ductlessDisconnectEligibility
  | panelProtectionIndividualLocation | panelProtectionIndividualRating | panelProtectionServiceEligibility | panelProtectionSecondBus
  | panelProtectionDualSupply | panelProtectionDualRating | panelProtectionDeviceCount | panelProtectionExistingResidential
  | outletProductDamp | outletProductWet | outletProductIdentification | outletProductTamper
  | pumpProtectionAppliance | pumpProtectionReceptacle
  | solarShutdownFunction | solarShutdownExisting | solarShutdownPresence | solarShutdownKind
  | solarShutdownInstructions | solarShutdownAccess | solarShutdownOutdoor
  | motorProtectionConverter | motorProtectionPoolDrive | motorProtectionPoolOutlet | motorProtectionLowVoltage
  | hazardBondProvided | hazardBondMethod
  | conduitSealPresence | conduitSealDistance | conduitSealAccess | conduitSealIdentification
  | conduitSealMigration | conduitSealContinuity | conduitSealThread | conduitSealFittings
  | dryerExhaustOutdoors | dryerExhaustOutlet | dryerExhaustDamper | dryerExhaustScreen
  | dryerExhaustSpacing | dryerExhaustSecured | dryerExhaustDirection | dryerExhaustTape
  | dryerExhaustProtrusion | dryerExhaustCavity | dryerExhaustSingle | dryerExhaustLength
  | dryerExhaustConcealment | dryerExhaustBlocking | dryerExhaustMakeup | dryerExhaustCloset
  | exhaustOpeningGravity | exhaustOpeningDoor | exhaustOpeningWindow | exhaustOpeningMechanical
  | cookingExhaustProvided | cookingExhaustBroilerHood | cookingExhaustMetal | cookingExhaustThickness
  | cookingExhaustWidth | cookingExhaustCoverage | cookingExhaustClearance | cookingExhaustDischarge
  | cookingExhaustSmooth | cookingExhaustAirtight | cookingExhaustBackdraft | cookingExhaustIndependent
  | cookingExhaustDuctless | cookingExhaustMakeup | cookingExhaustBalance | cookingExhaustMakeupDamper
  | ductInstallationFastening | ductInstallationSealing | ductInstallationTape | ductInstallationSpacing
  | ductInstallationStrap | ductInstallationGauge | ductInstallationWire | ductInstallationFactory
  | ductInstallationFibrous | ductInstallationWeather | ductInstallationFireblock | ductInstallationEarth
  | ductInstallationFlood | ductInstallationEnvelope | ductInstallationProtection
  | buriedDuctMaterial | buriedDuctPlasticHeat | buriedDuctCorrosion | buriedDuctInstructions
  | buriedDuctPlasticClass | buriedDuctPlasticLoading | buriedDuctDrainSlope | buriedDuctDrainAccess
  | buriedDuctSealed | buriedDuctSecured | buriedDuctTested
  | cavityAirNewUse | cavityAirGypsumHeat | cavityAirCondensation | cavityAirSupply
  | cavityAirRated | cavityAirLevels | cavityAirPenetrations | cavityAirBlocking
  | cavityAirLeakage | cavityAirCrawl
  | returnAirSizing | returnAirDwelling
  | combustionAirElevation
  | ventEnclosureEnclosed | ventEnclosureContact | ventEnclosureDamage
  | oilVentDevice | oilVentCutoff | oilVentReset | oilVentInstallation
  | poweredEquipmentListed | poweredEquipmentLabeled | poweredEquipmentInstallation
  | stationaryGeneratorLocation | stationaryGeneratorListing | stationaryGeneratorInstructions | stationaryGeneratorElectrical
  | kilnCanopy | kilnSupports | kilnHeight | kilnArea
  | kilnDuctArea | kilnVertical | kilnConstruction | kilnShield
  | kilnDuctSupports | kilnMakeup | kilnMaterial | kilnOutlet
  | kilnRise | kilnSeparation
  | commonVentFloor | commonVentOffset | commonVentPressure | commonVentMixed
  | commonVentSmaller | commonVentPilot | commonVentEntry
  | chimneySafety | chimneyExposure | chimneyCondensate | chimneyUpper
  | chimneyLower | chimneyPassage | chimneyCleanout
  | hydronicStaticLoad | hydronicDynamicLoad | hydronicBuoyancy | hydronicLoopStatic
  | hydronicLoopDynamic | hydronicLoopBuoyancy | hydronicPriorTest | hydronicPour
  | oilStorageQuantity
  | oilTankListing | oilTankLabel | oilTankIndoor | oilTankSupports
  | oilTankStability | oilTankFoundation
  | residentialHeaterFlood | residentialHeaterInstructions | residentialHeaterPlumbing | residentialHeaterAttic
  | residentialHeaterGas | residentialHeaterElectric | residentialHeaterOil | residentialHeaterSolar
  | residentialHeaterSolid | residentialHeaterPoolInstructions | residentialHeaterPoolOil | residentialHeaterPoolElectric
  | residentialHeaterHeatPump
  | solarLoopRelief | solarLoopIsolation | solarLoopIndirectValve | solarLoopPressure
  | solarLoopWinter | solarLoopFreezeStandard | solarLoopDrainBack | solarLoopFreezeValve
  | solarReadyPanelSize | solarReadyPanelMetal | solarReadyDistance | solarReadyRaceway
  | solarReadySize | solarReadyAtticAccess | solarReadyClearance | solarReadyAtticSize
  | solarReadyAtticMetal | solarReadyInsulation | solarReadyMarking | solarReadyReservation
  | solarReadyLabel
  | pvLocationZoning | pvLocationFlood | pvLocationEgress | pvLocationEscape
  | pvLocationLight | pvLocationVentilation | pvLocationFeatures | pvLocationEquipment
  | pvLocationMechanical | pvLocationDrainage | pvLocationValleySupports | pvLocationValleyHeight
  | pvPathSides | pvPathSupport | pvPathBottom | pvPathRidge
  | pvPathTraverse | pvPathIntermediate | pvPathSpacing | pvPathBlocks
  | pvPathCutouts | pvPathReach | pvPathValley | pvPathDisconnect
  | pvPathJunction | pvPathCombiner | pvPathGutters | pvPathRaceways
  | pvRoofModuleListing | pvRoofInverter | pvRoofRack | pvRoofCorrosion
  | pvRoofSnow | pvRoofExposure | pvRoofFraming | pvRoofStructure
  | pvRoofCovering | pvRoofLoad | pvRoofHeight | pvRoofInstallation
  | pvRoofDirect | pvRoofSpacing | pvRoofSeam | pvRoofClampRange
  | pvRoofClampArea | pvRoofUplift | pvRoofSteel | pvRoofPanelWidth
  | pvRoofFasteners | pvRoofSheathing | pvRoofLoadCases | pvRoofWind
  | pvRoofFire | pvRoofPenetrations
  | gasRegulatorImpact | gasRegulatorOpening | gasRegulatorHazard | gasRegulatorVentReview
  | gasRegulatorMaterial | gasRegulatorSize | gasRegulatorOutlet | gasRegulatorIndependent
  | gasRegulatorLength
  | gasHoldActivation | gasHoldVisual | gasHoldRough | gasHoldFinalStage
  | gasHoldInstrument | gasHoldIsolation | gasHoldGauge | gasHoldListing
  | gasHoldPressure | gasHoldDuration | gasHoldDrop
  | gasPipeBonding | gasPipeMarking | gasPipeStandards | gasPipeSizing
  | gasPipeSealant | gasPipeSealProperties | gasPipeConcealed | gasPipeZinc
  | gasPipeCorrosion | gasPipePlasticLocation | gasPipeFootprint | gasPipePressure
  | gasPipeSupports | gasPipeVibration
  | garageApplianceAnchorage | garageApplianceMechanicalIgnition | garageApplianceBarrier | garageApplianceDesignedVentilation
  | garageApplianceListing | garageApplianceTrussDesign | garageApplianceTrussCapacity | garageApplianceWood
  | garageApplianceDesignedAir | garageApplianceGasIgnition | garageApplianceClearance
  | gasMakeupInterference | gasMakeupDestination | gasMakeupQuantity | gasMakeupDuct
  | floodServiceElevation | floodServiceMount | floodServicePenetration | floodServiceWater
  | floodServiceLoads | floodServiceGasElevation | floodServiceTank
  | floodServiceCoastalTank | floodServicePlatform
  | homeOutdoorSupport | homeOutdoorAttachment
  | hpwhInstructions | hpwhDisposal | hpwhFreeze | hpwhOutlet | hpwhCold
  | rtuWeight | rtuDimensions | rtuSupport | rtuPosition | rtuCurb | rtuDocuments
  | thermalVolume26 | thermalSunroom26 | thermalFeature26 | thermalSkyShare26 | thermalTesting26 | thermalSkyBuild26 | thermalSkyDefault26 | thermalWindowLabel26 | thermalSkyLabel26 | thermalSunLabel26 | thermalSkyCalculated26 | thermalDistribution26
  | tankStrapMaterial | tankWashers | tankWoodPenetration | tankAnchorLength
  | tankRestraint | tankUpperStrap | tankLowerStrap | tankControlGap | tankPan | tankPanDepth | tankPanSize | tankPanDrain | reliefSize | reliefPath | reliefMaterial | reliefDestination | reliefExterior | reliefEnd | reliefProtection | standpipeHeight | standpipeTrap | standpipeAccess | standpipeRoom
  | receptacleAlcove | receptacleHallway | receptacleOutdoor | receptacleHeight | receptacleHvac
  | legacySurvey | legacyRepairs | legacyWork | legacyInsulation | legacyFlame | legacySmoke | legacyEnclosure | legacySides | legacyHeight | legacyProtection
  | mdDuctListing | mdDuctInsulation | mdDuctVapor | mdDuctBore | mdDuctGap | mdDuctSupport | mdDuctCondition
  | elevatorPath | elevatorAccess | elevatorDrains
  | boilerSides | boilerTop
  | adaCount | adaVanCount | adaWidths | adaLength | adaHeadroom | adaAisleSide | adaLayout
  | adaSignHeight | adaSignContent
  | adaSlope | adaLevel | adaFinish | adaOpenings | adaOverhang
  | parkingCount | parkingVanCount | parkingReservedCount
  | parkingAisleWidth | parkingAisleSide | parkingIntrusions
  | snowRepair | criticalRepair | gravityRetrofit | alteredCapacity
  | shaftRated | shaftWater | shaftCharge | shaftExterior | shaftTested | a2lStandard
  | ductWrap | ductOutsideLength | ductCover | ductFill | ductDepthMarkers | ductCrawlFloor | ductSeamOverlap | ductSeamSeal | ductMeasures | ductVapor
  | ductWrap26 | ductOutsideLength26 | ductCover26 | ductFill26 | ductDepthMarkers26
  | ductCrawlFloor26 | ductSeamOverlap26 | ductSeamSeal26 | ductMeasures26 | ductVapor26
  | ductTest26 | ductReport26 | ductLeakage26 | ductBlower26 | ductCooling26
  | fanEfficacy26 | fanSupply26
  | thermostat26 | temperatureLow26 | temperatureHigh26 | temperatureSequence26 | temperatureBand26 | temperatureSetback26 | temperatureReset26 | smartThermostat26 | humidistat26 | humidityUpper26 | humidityLower26
  | splitOperation26 | splitFirstStage26 | splitBackup26 | splitException26
  | mechanicalPipeR26 | waterPipeR26 | heaterPipeR26 | pipeShield26 | pipeTape26
  | homeInterior26 | homeExterior26 | homeNotice26 | homeVacancy26 | homeManual26
  | gasMeasure23 | airMeasure23 | groundMeasure23 | combustionMeasure23 | gasWaterMeasure23 | pumpWaterMeasure23 | gasMeasure26 | airMeasure26 | groundMeasure26 | combustionMeasure26 | gasWaterMeasure26 | pumpWaterMeasure26
  | showerFlow | showerReduction | showerValve | showerCurb
  | showerOpening | showerFloodDepth | showerFloodTime | showerFloodBarrier
  | showerFloodPlug | showerWatertight
  | blowerPath | blowerProvider | blowerRate | blowerRepairs
  | barrierReview | blowerRecords | creditBase | creditAdditions
  | creditTotal | creditAchievement | creditLocations | deferredCredits
  | creditSoftware
  | energyVentilationBasis | energyElectricalBasis | spaceApproval | radiantClassification
  | leakageException | leakageSubmission | compressedAirBasis | renewableBasis
  | onSiteBasis | creditAdjustmentBasis | renewableMinimum | renewableCredit
  | renewableAllocation
  | interiorLightingPower | newSpaceLighting | interiorLightingControls | exteriorLightingPower
  | exteriorSiteAllowance | exteriorLightingControls | dwellingEfficacy | lightingArea
  | energyDoorException | dataHVAC | computerPath | dedicatedPower | voltageDropBasis | outletException
  | outletControl | electricMonitoring | powerAlternative | dataPower | buildingMonitoring
  | packagedSupplemental | packagedFirstStage | packagedSelection | zoneShutoff | dwellingRecovery | sharedRecovery | radiantFootprint | radiantControls
  | garageSystems | garageDetection | garageLowFlow | garageFanPower | garageMechanical
  | officeCredits | energyCredits | roofLayerWeight | gravityLoad
  deriving FromJson, ToJson, DecidableEq, Repr

structure Spec where
  edition : String
  citation : String
  scope : String
  excluded : String
  unit : String
  limit : Nat
  maximum : Bool := false
  deriving ToJson

def inches (n : Nat) := n * 25400

/-- Each rule selects a single branch. Scope confirmation includes the entire
printed scope below. A threshold is never supplied by the geometry adapter. -/
def spec : Rule → Spec
  | .escapeOpenings => ⟨"2023 ORSC", "R310.1 (October 2024 amendment)",
    "Qualifying escape openings for one sleeping room, habitable attic or ordinary basement without sleeping rooms",
    "Other rooms, mechanical-only basements, storm shelters and independent verification of dimensions or route eligibility",
    "openings", 1, false⟩
  | .pdxFireGrade => ⟨"2026 PFC", "D103.2",
    "Portland fire access profile, absolute longitudinal grade at every surveyed segment",
    "Cross slope, transition angles, local modifications and unrecorded grade breaks",
    "steepSegments", 0, true⟩
  | .yamhillFireGrade => ⟨"2025 OFC", "D103.2, Yamhill County fire access guide p8",
    "Yamhill grade by road class and confirmed approval under the April 2026 guide",
    "Site slope, cross slope, nonstandard alternatives and sufficiency of official approvals",
    "steepSegments", 0, true⟩
  | .pdxAccessSeparation => ⟨"2026 PFC", "D104.3",
    "Straight-line separation of two required Portland fire access roads",
    "Confirm road count, served boundary, access points and any sprinkler or site exception.", "um", 0, false⟩
  | .pdxHydrantWidth => ⟨"2026 PFC", "D103.1",
    "Clear width of a Portland hydrant road excluding shoulders, US basis",
    "Official modifications, grade, turns, parking and hydrant operation", "um", 0, false⟩
  | .pdxDeadEndWidth => ⟨"2026 PFC", "D103.4 and Table D103.4",
    "Portland dead-end access road width above the length trigger, US basis",
    "Turnaround design, short roads, hydrant and aerial requirements", "um", 0, false⟩
  | .pdxLaneSigns => ⟨"2026 PFC", "D103.6.1 and D103.6.2",
    "Number of road sides with fire lane signs for the verified Portland road width",
    "Spacing, sign design, visibility and official modifications", "sides", 0, false⟩
  | .pdxGateWidth => ⟨"2026 PFC", "D103.5",
    "Clear opening of one Portland fire apparatus gate or one divided roadway gate, US basis",
    "Approach geometry, alternate bollards, gate operation, locks and listing", "um", 0, false⟩
  | .pdxGateMotion => ⟨"2026 PFC", "D103.5",
    "Horizontal swing or slide operation of a Portland fire apparatus gate",
    "Manual operation, emergency devices, approval, locking, width and listing", "motion", 1, false⟩
  | .loftRungWidth => ⟨"2023 ORSC", "R332.5.3.1",
    "Narrowest usable ladder rung on a sleeping loft exit",
    "Side rails, anchorage, landings and surrounding clearances", "um", 0, false⟩
  | .loftPitchMin => ⟨"2023 ORSC", "R332.5.3.1",
    "Shortest pitch between successive rung centers on the confirmed basis",
    "Spacing at the floor and landing and other means of egress", "um", 0, false⟩
  | .loftPitchMax => ⟨"2023 ORSC", "R332.5.3.1",
    "Longest pitch between successive rung centers on the confirmed basis",
    "Spacing at the floor and landing and other means of egress", "um", 0, true⟩
  | .loftPitchSpread => ⟨"2023 ORSC", "R332.5.3.1",
    "Difference between greatest and least rung pitch",
    "Allowable pitch range and spacing at floor and landing", "um", 0, true⟩
  | .loftIncline => ⟨"2023 ORSC", "R332.5.3.2",
    "Absolute deviation of ladder inclination from 75 degrees above horizontal",
    "Rail support, attachment and usable clearances", "millidegrees", 5000, true⟩
  | .loftRungRating => ⟨"2023 ORSC", "R332.5.3.1",
    "Lowest verified individual rung load rating",
    "Independent structural analysis, anchors, inspection and field verification", "g", 0, false⟩
  | .loftFloorArea => ⟨"2023 ORSC", "R332.2 item 1",
    "Strict floor area limit for one sleeping loft",
    "Aggregate area, sprinkler design and egress", "um2", 0, true⟩
  | .loftHighArea => ⟨"2023 ORSC", "R332.2 item 2",
    "Area under higher ceiling zones compared with half the loft floor area",
    "Slopes, minimum headroom and other lofts", "um2", 0, true⟩
  | .loftBelow => ⟨"2023 ORSC", "R332.3",
    "Lowest clear height below the sleeping loft floor assembly",
    "Space above the loft, egress route and structural design", "um", 0, false⟩
  | .loftHeadroom => ⟨"2023 ORSC", "R332.3",
    "Minimum finished floor to ceiling height across the sleeping loft",
    "Sloped ceiling exclusions and egress route", "um", 0, false⟩
  | .loftRoomShare => ⟨"2023 ORSC", "R332.4 exception",
    "Area exception for a single sleeping loft in a sprinklered unit",
    "General aggregate area under R325.3 and sprinkler design", "um2", 0, true⟩
  | .limitedShort => ⟨"2026 OESC", "110.26(A)(4)",
    "Short side of a verified ceiling or crawl opening serving equipment in a required limited-access location",
    "Long side, reach, equipment removal, working space and door opening", "um", 0, false⟩
  | .limitedLong => ⟨"2026 OESC", "110.26(A)(4)",
    "Long side of the same clear rectangle for a required limited-access installation",
    "Short side, reach, equipment removal, working space and door opening", "um", 0, false⟩
  | .rearDepth => ⟨"2026 OESC", "110.26(A)(1)(a)",
    "Horizontal clearance behind an eligible dead-front assembly for nonelectrical work",
    "Electrical work, side access, usable route and remaining working space", "um", inches 30, false⟩
  | .openPassage => ⟨"2026 OESC", "110.26",
    "Continuous passage in front of a panel with all surveyed leaves open simultaneously",
    "Other exit paths, moving sweeps, hardware and equipment-specific exceptions",
    "routes", 1, false⟩
  | .largeAccess => ⟨"2026 OESC", "110.26(C)(2)",
    "Access at both ends of one qualifying large equipment working space",
    "Grouped disconnects, single-route alternatives, hardware and onward egress",
    "routes", 2, false⟩
  | .dedicatedHeight => ⟨"2026 OESC", "110.26(E)",
    "Vertical extent free of foreign systems over the entire covered panel footprint from floor or grade",
    "Protection above the zone, sprinklers, removable ceilings, overhangs and special equipment",
    "um", 0, false⟩
  | .personnelHardware => ⟨"2026 OESC", "110.26(C)(3), Oregon Table 1-E",
    "Panic or fire exit device category on the verified personnel door",
    "Listing, installation, fire door suitability and other OSSC criteria", "determination", 1, false⟩
  | .exitListing => ⟨"2026 OESC", "OSSC 1010.2.8.3 (Table 1-E informational note)",
    "Recorded listings for the selected panic or fire exit device",
    "Independent listing verification, applicability and assembly compatibility", "determination", 1, false⟩
  | .exitActuator => ⟨"2026 OESC", "OSSC 1010.2.8.3 (Table 1-E informational note)",
    "Active release span compared with the actual leaf width",
    "Pad location, fire rating and hardware selection", "determination", 1, false⟩
  | .exitForce => ⟨"2026 OESC", "OSSC 1010.2.8.3 (Table 1-E informational note)",
    "Maximum documented unlatching force for the selected device",
    "Opening force, test method and independent field verification", "mN", 67000, true⟩
  | .balancedPad => ⟨"2026 OESC", "OSSC 1010.2.8.4 (Table 1-E informational note)",
    "Push pad type and farthest extent measured from the latch edge of a balanced leaf",
    "Actuating span, door swing and other egress hardware provisions", "determination", 1, false⟩
  | .electricalLocks => ⟨"2026 OESC", "110.31(A)(4), Oregon Table 1-E",
    "Door lock installation, secured status and qualified access under the confirmed enclosure provision",
    "Emergency release, egress safety, other doors and continuing operation", "determination", 1, false⟩
  | .panelControls => ⟨"2026 OESC", "110.26(D)",
    "Independent lighting at an indoor working space under the ordinary equipment provision",
    "Floor illumination, lighting outlets, energy controls and equipment scope", "determination", 1, false⟩
  | .highVoltageControls => ⟨"2026 OESC", "110.34(D)",
    "Independent lighting at an indoor workspace under the high voltage provision",
    "Floor illumination, outlet placement and unchanged code provisions", "determination", 1, false⟩
  | .lightingService => ⟨"2026 OESC", "110.34(D)",
    "Reviewed lighting maintenance exposure at an indoor high voltage workspace",
    "Work procedures, independent safety assessment and unchanged code provisions", "determination", 1, false⟩
  | .panelLighting => ⟨"2026 OESC", "110.26(D)",
    "Indoor working space at covered equipment, average floor illuminance",
    "Lighting controls, extra outlets, equipment classification and service access",
    "milli-fc", 10000, false⟩
  | .highVoltageLighting => ⟨"2026 OESC", "110.34(D)",
    "Indoor working space within 110.34, average floor illuminance",
    "Lighting controls, safe access for repairs and remaining 110.34 conditions",
    "milli-fc", 10000, false⟩
  | .panelOpening => ⟨"2026 OESC", "110.26(A)(2)",
    "Least available opening of all doors and hinged panels of an ordinary enclosed panel",
    "Simultaneous opening, passage, working width, limited access and special installations",
    "millidegrees", 90000, false⟩
  | .personnelOpening => ⟨"2026 OESC", "110.26(C)(3), Oregon Table 1-E",
    "Personnel door serving the working space, minimum opening toward egress",
    "Panic and fire exit hardware, other doors, egress routes and OSSC conditions",
    "millidegrees", 90000, false⟩
  | .panelWidth => ⟨"2026 OESC", "110.26(A)(2)",
    "Ordinary new enclosed panel, width of the nominated front working space",
    "Door opening angle, alternate footprints, limited access and special installations",
    "um", inches 30, false⟩
  | .panelHeight => ⟨"2026 OESC", "110.26(A)(3)",
    "Ordinary new enclosed panel, unobstructed height from the standing surface",
    "Permitted projections, meter and other exceptions, limited access and alternate footprints",
    "um", inches 78, false⟩
  | .panelDepth => ⟨"2026 OESC", "110.26(A)(1), Table 110.26(A)(1)",
    "Clear depth in front of an ordinary new enclosed panel requiring energized service",
    "Width, height, doors, dedicated space, replacements, elevators and special installations",
    "um", inches 36, false⟩
  | .replacementDepth => ⟨"2026 OESC", "230.70(A) exception (1), (2)(a)",
    "Clear depth for an in-place service panel or meter base replacement, pre-July 1978 installation",
    "Other 110.26 and 240.24 requirements, later installation dates and replacement permission",
    "um", inches 30, false⟩
  | .homeOpeningShort => ⟨"2023 ORSC", "M1305.1.2 and M1305.1.3",
    "Short side of a residential attic clear opening or underfloor rough frame",
    "New construction only. Verify removal, other service sides, structural support, electrical provisions and equipment instructions.", "um", 0, false⟩
  | .homeOpeningLong => ⟨"2023 ORSC", "M1305.1.2 and M1305.1.3",
    "Long side of a residential attic clear opening or underfloor rough frame",
    "New construction only. Verify removal, other service sides, structural support, electrical provisions and equipment instructions.", "um", 762000, false⟩
  | .homeRouteWidth => ⟨"2023 ORSC", "M1305.1.2 and M1305.1.3",
    "Clear passage width to a residential attic or underfloor appliance",
    "New construction only. Verify removal, other service sides, structural support, electrical provisions and equipment instructions.", "um", 0, false⟩
  | .homeRouteHeight => ⟨"2023 ORSC", "M1305.1.2 and M1305.1.3",
    "Clear headroom across the residential appliance passage",
    "New construction only. Verify removal, other service sides, structural support, electrical provisions and equipment instructions.", "um", 0, false⟩
  | .homeRouteLength => ⟨"2023 ORSC", "M1305.1.2 and M1305.1.3",
    "Residential appliance passage length along the full centerline",
    "New construction only. Verify removal, other service sides, structural support, electrical provisions and equipment instructions.", "um", 0, true⟩
  | .homeAtticDeck => ⟨"2023 ORSC", "M1305.1.2",
    "Continuous solid flooring along the attic access route",
    "New construction only. Verify removal, other service sides, structural support, electrical provisions and equipment instructions.", "um", 0, false⟩
  | .homeLining => ⟨"2023 ORSC", "M1305.1.3",
    "Minimum passage wall extension above adjoining grade",
    "New construction only. Verify removal, other service sides, structural support, electrical provisions and equipment instructions.", "um", 0, false⟩
  | .homeService => ⟨"2023 ORSC", "M1305.1.2 and M1305.1.3",
    "Clear square on one level service side of a residential appliance",
    "New construction only. Verify removal, other service sides, structural support, electrical provisions and equipment instructions.", "um", 762000, false⟩
  | .applianceOpeningShort => ⟨"2025 OMSC", "306.3–306.4",
    "Short side of the nominated unobstructed rectangular appliance opening",
    "Removal of the largest appliance, service access and passage", "um", 0, false⟩
  | .applianceOpeningLong => ⟨"2025 OMSC", "306.3–306.4",
    "Long side of the nominated unobstructed rectangular appliance opening",
    "Removal of the largest appliance, service access and passage", "um", 762000, false⟩
  | .atticFloorWidth => ⟨"2025 OMSC", "306.3",
    "Continuous solid flooring under a straight attic passage",
    "Load capacity, removal clearance and level service area", "um", 0, false⟩
  | .underfloorLining => ⟨"2025 OMSC", "306.4",
    "Lowest extension of passage wall lining above level adjoining grade",
    "Lining material, lateral strength, irregular grade and service access", "um", 0, false⟩
  | .hvacEnergy => ⟨"2025 OMSC", "301.2",
    "HVAC design and installation records under the energy code",
    "Independent energy modeling and verification of the selected compliance path", "determination", 1, false⟩
  | .gasInterface => ⟨"2025 OMSC", "301.6",
    "Fuel gas piping, equipment and venting review under Appendix C",
    "Independent gas design, pressure tests and combustion analysis", "determination", 1, false⟩
  | .electricalInterface => ⟨"2025 OMSC", "301.10",
    "Electrical connections, wiring and controls serving mechanical equipment",
    "Independent circuit design, protection and electrical code evaluation", "determination", 1, false⟩
  | .plumbingInterface => ⟨"2025 OMSC", "301.11",
    "Potable supply and building drainage connections serving mechanical equipment",
    "Independent plumbing design and classification of fluid services", "determination", 1, false⟩
  | .rodentEntry => ⟨"2025 OMSC", "301.17",
    "Rodent entry protection of a building and walls enclosing a qualifying space",
    "Independent building code analysis and field inspection of penetrations", "determination", 1, false⟩
  | .serviceDisruption => ⟨"2025 OMSC", "306.1",
    "Access plans for inspection, service, repair and replacement",
    "Independent confirmation of fire ratings, connections and feasible work methods", "determination", 1, false⟩
  | .removalFit => ⟨"2025 OMSC", "306.3 or 306.4",
    "Fixed orientation of the largest appliance through a straight passage and opening",
    "Alternative orientations, handling, transitions and direct access exceptions", "determination", 1, false⟩
  | .dwellingAccess => ⟨"2025 OMSC", "306.2 exception",
    "Selected dwelling access alternative with the door open",
    "Ordinary room access, general working width and alternative removal plans", "determination", 1, false⟩
  | .homeRemoval => ⟨"2023 ORSC", "M1305.1.2 and M1305.1.3",
    "Fixed orientation of the largest residential appliance through a straight passage and opening",
    "New construction with an ordinary passage. Check field access, alternative orientations and applicable electrical requirements independently.", "determination", 1, false⟩
  | .homeAtticPower => ⟨"2023 ORSC", "M1305.1.2.1",
    "Residential attic opening switch, nearby light and power outlet",
    "New construction with an ordinary passage. Check field access, alternative orientations and applicable electrical requirements independently.", "determination", 1, false⟩
  | .homeUnderfloorPower => ⟨"2023 ORSC", "M1305.1.3.3",
    "Residential underfloor opening switch, nearby light and power outlet",
    "New construction with an ordinary passage. Check field access, alternative orientations and applicable electrical requirements independently.", "determination", 1, false⟩
  | .atticElectrical => ⟨"2025 OMSC", "306.3.1",
    "Attic opening switch, controlled light, power outlet and electrical review",
    "Independent electrical compliance and interpretation of device proximity", "determination", 1, false⟩
  | .applianceRouteWidth => ⟨"2025 OMSC", "306.2–306.4",
    "Straight appliance access passage, clear width over nominated height",
    "Door, removal fit, flooring, dwelling exception and level service space", "um", 0, false⟩
  | .applianceRouteHeight => ⟨"2025 OMSC", "306.2–306.4",
    "Straight appliance access passage, headroom across nominated width",
    "Door, removal fit, dwelling exception and level service space", "um", 0, false⟩
  | .applianceRouteLength => ⟨"2025 OMSC", "306.3–306.4",
    "Attic or underfloor passage centerline from opening to appliance",
    "Removal fit, access opening, service space and other installation rules", "um", 0, true⟩
  | .applianceListing => ⟨"2025 OMSC", "301.7",
    "Listing and labeling for the installed use",
    "Refrigeration and alternate approvals", "determination", 1, false⟩
  | .labelTesting => ⟨"2025 OMSC", "301.8.1",
    "Agency testing and retained evidence",
    "Actual test performance and interpretation", "determination", 1, false⟩
  | .labelInspection => ⟨"2025 OMSC", "301.8.2",
    "Production checks against tested equipment",
    "Inspection schedule adequacy and factory access", "determination", 1, false⟩
  | .labelAgency => ⟨"2025 OMSC", "301.8.2.1",
    "Agency competence, objectivity and disclosures",
    "Formal approval and disposition of conflicts", "determination", 1, false⟩
  | .labelLab => ⟨"2025 OMSC", "301.8.2.2",
    "Instrument adequacy and periodic calibration",
    "Test protocol and calibration intervals", "determination", 1, false⟩
  | .labelStaff => ⟨"2025 OMSC", "301.8.2.3",
    "Experience and training across testing roles",
    "Independent assessment of personnel", "determination", 1, false⟩
  | .nameplateIdentity => ⟨"2025 OMSC", "301.9",
    "Identification and physical condition of the appliance plate",
    "Serial authenticity and separate certification requirements", "determination", 1, false⟩
  | .nameplateRatings => ⟨"2025 OMSC", "301.9",
    "Presence of ratings for all confirmed categories",
    "Technical accuracy of the recorded ratings", "determination", 1, false⟩
  | .componentMarks => ⟨"2025 OMSC", "301.9",
    "Electrical markings across the component inventory",
    "Alternative rating formats and suitability of component values", "determination", 1, false⟩
  | .fuelSuitability => ⟨"2025 OMSC", "301.12",
    "Appliance compatibility with fuel and site altitude",
    "Fuel piping and venting requirements", "determination", 1, false⟩
  | .fuelConversion => ⟨"2025 OMSC", "301.12",
    "Change of fuel, approval and manufacturer instructions",
    "Independent review of the conversion design", "determination", 1, false⟩
  | .fuelInput => ⟨"2025 OMSC", "301.12",
    "Observed operating input within the documented range for the site elevation",
    "Selection of manufacturer limits and field test procedure", "determination", 1, false⟩
  | .vibrationRestraint => ⟨"2025 OMSC", "301.13",
    "Supplemental restraint for vibration isolation",
    "Support calculations and seismic review", "determination", 1, false⟩
  | .repairApproval => ⟨"2025 OMSC", "301.14",
    "Defect correction and preservation of approval",
    "Diagnosis and acceptance of individual parts", "determination", 1, false⟩
  | .windSupport => ⟨"2025 OMSC", "301.15",
    "Recorded wind design and installation for exposed equipment and supports",
    "Calculation of wind pressures and load paths", "determination", 1, false⟩
  | .floodProtection => ⟨"2025 OMSC", "301.16",
    "Lowest equipment elevation or documented flood protection alternative",
    "Flood map selection and independent verification of protection design", "determination", 1, false⟩
  | .coastalWalls => ⟨"2025 OMSC", "301.16.1",
    "Equipment attachments and penetrations in designated coastal wave areas",
    "Hazard mapping and independent classification of walls", "determination", 1, false⟩
  | .seismicSupport => ⟨"2025 OMSC", "301.18",
    "Design and installation of required seismic supports and anchorage",
    "Independent structural calculations under the building code", "determination", 1, false⟩
  | .installationTerms => ⟨"2025 OMSC", "304.1",
    "Installation conditions and availability of instructions at inspection",
    "Independent validation of signed findings and source documents", "determination", 1, false⟩
  | .garageSeparation => ⟨"2025 OMSC", "304.3.1",
    "One reviewed parking garage connection to a fuel appliance room",
    "Independent verification of ignition elevation and garage exceptions", "determination", 1, false⟩
  | .ignitionZone => ⟨"2025 OMSC", "304.4",
    "Ignition source in a classified area with open hazardous operations",
    "Hazard classification and changes in material handling", "determination", 1, false⟩
  | .hydrogenInstallation => ⟨"2025 OMSC", "304.5",
    "Hydrogen installation conditions and garage ventilation path selection",
    "Ventilation performance and independent classification of connected rooms", "determination", 1, false⟩
  | .plantProtection => ⟨"2025 OMSC", "304.8",
    "Building code protection review for boiler or furnace rooms",
    "Independent rating and assembly calculations", "determination", 1, false⟩
  | .combustibleGap => ⟨"2025 OMSC", "304.9 and 304.2",
    "Uniform separation from combustible objects over their unrestricted travel",
    "Directional minima and reduced clearances requiring separate review", "um", 0, false⟩
  | .areaMarking => ⟨"2025 OMSC", "304.12",
    "Marking of an appliance serving an area beyond its installation space",
    "Approval decisions and field verification of system assignments", "determination", 1, false⟩
  | .locationConditions => ⟨"2025 OMSC", "303.1",
    "Review of placement conditions in the listing and other applicable provisions",
    "Independent review of the listing and referenced requirements", "determination", 1, false⟩
  | .hazardLocation => ⟨"2025 OMSC", "303.2",
    "Listing and approval for the specific hazardous installation",
    "Independent classification of hazards and zoning boundaries", "determination", 1, false⟩
  | .fuelRoom => ⟨"2025 OMSC", "303.3",
    "Fuel-fired appliance placement and documented combustion exceptions",
    "Air sources checked separately and independent validation of exception records", "determination", 1, false⟩
  | .combustionSource => ⟨"2025 OMSC", "303.3",
    "Room of origin for every identified combustion-air intake",
    "Airflow sizing and independent verification of routing or manufacturer directions", "determination", 1, false⟩
  | .damageBarrier => ⟨"2025 OMSC", "303.4",
    "Approved physical protection at exposed appliance locations",
    "Independent impact assessment and barrier design", "determination", 1, false⟩
  | .enclosureListing => ⟨"2025 OMSC", "303.5",
    "Listing for a furnace or boiler in a closet or alcove",
    "Other room restrictions and service clearances", "determination", 1, false⟩
  | .outdoorLocation => ⟨"2025 OMSC", "303.6",
    "Listing and label for outdoor appliance installation",
    "Site loads and protection of associated components", "determination", 1, false⟩
  | .shaftIntrusion => ⟨"2025 OMSC", "303.8",
    "Mechanical component overlap with inventoried elevator shaft volumes",
    "Unmodeled components and nonrectangular shaft geometry", "determination", 1, false⟩
  | .careAppliance => ⟨"2025 OMSC", "303.9",
    "Fuel-burning appliance or fireplace review in the applicable care occupancy",
    "Independent occupancy classification and referenced appliance design", "determination", 1, false⟩
  | .structureSafety => ⟨"2025 OMSC", "302.1",
    "Structural integrity and final condition after mechanical work",
    "Independent load-path analysis and verification of construction", "determination", 1, false⟩
  | .assemblyProtection => ⟨"2025 OMSC", "302.2",
    "Protection review of mechanical penetrations in applicable assemblies",
    "Selection and field inspection of tested protective systems", "determination", 1, false⟩
  | .woodAlteration => ⟨"2025 OMSC", "302.3",
    "Wood framing alteration review against the building code",
    "Independent calculation of permissible cuts and reinforcement", "determination", 1, false⟩
  | .engineeredWood => ⟨"2025 OMSC", "302.3.1",
    "Manufacturer or registered designer basis for an engineered wood alteration",
    "Separate wood framing checks and truss approval", "determination", 1, false⟩
  | .trussApproval => ⟨"2025 OMSC", "302.4",
    "Written concurrence and registered designer approval for altered trusses",
    "Additional loading and separate engineered wood conditions", "determination", 1, false⟩
  | .trussLoad => ⟨"2025 OMSC", "302.4",
    "Additional truss demand against verified reserve for the stated load pattern",
    "Analysis of forces and interactions outside the reviewed load pattern", "determination", 1, false⟩
  | .coldFormedCut => ⟨"2025 OMSC", "302.5",
    "Applicable cold-formed steel standard for structural or nonstructural framing",
    "Independent analysis of the applicable AISI standard", "determination", 1, false⟩
  | .steelAlteration => ⟨"2025 OMSC", "302.5.1",
    "Registered designer direction for structural steel alterations",
    "Independent member design and cold-formed steel review", "determination", 1, false⟩
  | .hoodSuppression => ⟨"2025 OMSC", "507.2.11 (errata)",
    "Documented approved automatic suppression and building code determination for a Type I hood",
    "System design, listing, coverage and independent building code review", "determination", 1, false⟩
  | .gasTestPressure => ⟨"2025 OMSC", "C406.4.1 (errata)",
    "Recorded minimum gauge pressure during the documented hold",
    "Test method, duration, leakage, safety and alternative paths", "milli-psig", 0, false⟩
  | .gasTestDuration => ⟨"2025 OMSC", "C406.4.1 (errata)",
    "Recorded continuous hold time for the tested piping",
    "Pressure, leakage, test method and safety", "seconds", 0, false⟩
  | .gasTestDrop => ⟨"2025 OMSC", "C406.4.1 (errata)",
    "Recorded observation of pressure loss in the lower service pressure branch",
    "Leak localization, test procedure, pressure, duration and safety", "drop", 0, true⟩
  | .h2Floor => ⟨"2025 OMSC", "304.5.1", "Floor area eligible for natural hydrogen ventilation",
    "Airflow, generation rate and alternative designs", "um2", 0, true⟩
  | .h2Output => ⟨"2025 OMSC", "304.5.1", "Total rated hydrogen generation for the surveyed floor area",
    "Rating verification, ventilation performance and alternative designs", "uL/s", 0, true⟩
  | .h2Short => ⟨"2025 OMSC", "304.5.1", "Smallest cross-sectional dimension across both openings",
    "Duct matching, obstructions and net free area", "um", 0, false⟩
  | .h2Band => ⟨"2025 OMSC", "304.5.1.1", "Greater of upper opening reach from ceiling and lower reach from floor",
    "Permanent communication, duct matching and net free area", "um", 0, true⟩
  | .h2FreeArea => ⟨"2025 OMSC", "304.5.1.1–304.5.1.2", "Smaller net opening area against surveyed garage volume",
    "Duct matching, permanent communication and field verification of ratings", "um2", 0, false⟩
  | .h2Pair => ⟨"2025 OMSC", "304.5.1.1–304.5.1.2", "One permanent outdoor pair on the same exterior wall with fixed-open coverings",
    "Opening dimensions, duct matching and independent verification of exterior conditions", "pair", 1, false⟩
  | .h2Ignition => ⟨"2025 OMSC", "304.5.1–304.5.2", "Highest ignition point relative to the ceiling or lowest exhaust outlet",
    "Mechanical airflow under 502.16, other ignition rules and appliance listing", "um", 0, true⟩
  | .h2Engineered => ⟨"2025 OMSC", "304.5.3", "Documented approval of the engineered ventilation alternative",
    "Design adequacy, air supply and independent approval verification", "approval", 1, false⟩
  | .guardPresent => ⟨"2025 OMSC", "304.11",
    "Guard documented at one exposed edge near a service component or roof hatch",
    "Other edges, guard dimensions, loading and independent exception verification", "guard", 1, false⟩
  | .guardHeight => ⟨"2025 OMSC", "304.11",
    "Guard top above the adjacent walking surface", "Ends, openings, loading and other edges", "um", 0, false⟩
  | .guardEnds => ⟨"2025 OMSC", "304.11",
    "Shorter of two guard extensions parallel to the edge", "Height, openings, loading and other edges", "um", inches 30, false⟩
  | .guardGap => ⟨"2025 OMSC", "304.11",
    "Largest sphere that fits through a surveyed rectangular guard opening",
    "Nonrectangular openings, height, loading, ends and other edges", "um", 0, true⟩
  | .pitFloor => ⟨"2025 OMSC", "303.7",
    "Appliance bottom above the pit floor", "Lateral gaps, flooding and support design", "um", 0, false⟩
  | .pitSides => ⟨"2025 OMSC", "303.7",
    "Least setback over four excavation faces", "Additional control-side depth, soil and lining", "um", 0, false⟩
  | .pitControl => ⟨"2025 OMSC", "303.7",
    "Horizontal excavation at the appliance controls", "Usable service footprint and removal route", "um", inches 30, false⟩
  | .pitLining => ⟨"2025 OMSC", "303.7",
    "Lowest verified pit lining top above adjoining grade for a deep excavation",
    "Independent structural verification, drainage and variable grade", "um", 0, false⟩
  | .pitSafeguards => ⟨"2025 OMSC", "303.7",
    "Documented separation from soil and approved flood protection for a pit appliance",
    "Independent verification of approval, soil and flood conditions", "safeguards", 2, false⟩
  | .ignitionHeight => ⟨"2025 OMSC", "304.3",
    "Lowest verified ignition source above the governing floor",
    "Garage separation, appliance impact and equipment suitability", "um", 0, false⟩
  | .garageHeight => ⟨"2025 OMSC", "304.6 or 304.7",
    "Appliance bottom in a verified vehicle area, with overhead traffic constraints where applicable",
    "Ignition source, impact exception, anchorage and nonvertical clearances", "um", 0, false⟩
  | .applianceGrade => ⟨"2025 OMSC", "304.10",
    "Raised support top or suspended appliance bottom above adjoining grade",
    "Structural capacity, flood elevation, drainage and equipment listing", "um", 0, false⟩
  | .applianceService => ⟨"2025 OMSC", "306.1, 306.3 or 306.4",
    "Largest clear square at the verified service point on one level working surface",
    "Other sides, passage and removal, manufacturer clearances, floor loading and ORSC installations",
    "um", inches 30, false⟩
  | .applianceDepth => ⟨"2025 OMSC", "306.1",
    "Depth of level service space at the controls of a commercial appliance outside ORSC",
    "Width, removal path, listing, manufacturer instructions and location-specific rules",
    "um", inches 30, false⟩
  | .pipeSpacing => ⟨"2025 OMSC", "305.4 and Table 305.4",
    "Largest interval between consecutive supports on a straight surveyed run",
    "End overhangs, fittings, guide locations, continuous support and alternative designs", "um", 0, true⟩
  | .pipeContinuous => ⟨"2025 OMSC", "Table 305.4",
    "Continuity of support for a horizontal lead pipe",
    "Load capacity, joints and independently designed alternative supports", "determination", 1, false⟩
  | .pipeGuides => ⟨"2025 OMSC", "Table 305.4 note c",
    "Mid-story guide observations across a vertical run",
    "Independent verification of story boundaries, guide design and spacing", "determination", 1, false⟩
  | .pipeLoads => ⟨"2025 OMSC", "305.2",
    "Support strength against documented static and applicable dynamic demands",
    "Load derivation, connection design and independent engineering analysis", "determination", 1, false⟩
  | .pipeContact => ⟨"2025 OMSC", "305.2",
    "Approved contact material, compatibility and galvanic protection",
    "Noncontact hardware and independent product evaluation", "determination", 1, false⟩
  | .pipeAttachment => ⟨"2025 OMSC", "305.3",
    "Approved structural attachment of the reviewed hanger or anchor",
    "Host capacity, load paths and independent field verification", "determination", 1, false⟩
  | .pipeSeismic => ⟨"2025 OMSC", "301.18 and Table 305.4 note a",
    "Seismic design and installation of the support and anchorage",
    "Determining seismic demand and independent building code calculations", "determination", 1, false⟩
  | .nailThickness => ⟨"2026 OPSC", "312.9",
    "Steel plate thickness at one exposed framing face for a qualifying plumbing penetration",
    "Extension, other faces, fuel gas and alternative protection", "nm", 0, false⟩
  | .nailExtension => ⟨"2026 OPSC", "312.9",
    "Lesser plate projection along framing past the two outer pipe edges",
    "Thickness, other faces, fuel gas and alternative protection", "um", 0, false⟩
  | .shieldThickness => ⟨"2025 OMSC", "305.5.1",
    "Steel shield thickness at one qualifying concealed mechanical pipe penetration",
    "Extension, other penetrations and alternative protection", "nm", 0, false⟩
  | .shieldExtension => ⟨"2025 OMSC", "305.5",
    "Steel shield projection above a sole plate or below a top plate",
    "Thickness, other edges, other penetrations and alternative protection", "um", 0, false⟩
  | .cleanoutPath => ⟨"2026 OPSC", "707.9",
    "Continuous clear route from the access point to one underfloor cleanout",
    "Other paths, front clearance, extension alternatives and location", "routes", 1, false⟩
  | .cleanoutFront => ⟨"2026 OPSC", "707.9",
    "Smaller dimension of a clear rectangle directly in front of the cleanout",
    "Approach route, orientation, other cleanouts and required extensions", "um", 0, false⟩
  | .cleanoutExtension => ⟨"2026 OPSC", "707.4 exception 4",
    "Length of a straight extension on an approved two-way cleanout under the substitution exception",
    "Approval, required locations, other exceptions and cleanout accessibility", "um", 0, true⟩
  | .cleanoutWidth => ⟨"2026 OPSC", "707.9",
    "Clear width of the access path to an underfloor cleanout",
    "Height, front clearance, extension alternatives and other cleanout requirements",
    "um", inches 30, false⟩
  | .adaRampSlope => ⟨"2010 ADA", "405.2",
    "Running slope of a straight new accessible ramp run",
    "Review existing sites, transitions and separate runs.", "determination", 1, false⟩
  | .adaRampCross => ⟨"2010 ADA", "405.3",
    "Cross slope of a straight new accessible ramp run",
    "Review drainage, surface condition and changes in level.", "determination", 1, false⟩
  | .adaRampRise => ⟨"2010 ADA", "405.6",
    "Vertical rise along a single new accessible ramp run",
    "Review landings, clear widths, handrails and edge protection.", "determination", 1, false⟩
  | .elevatorPitMaterial => ⟨"2024 Oregon Elevator Specialty Code", "Table 2-L 2.2.3.1",
    "Presence and material of the guard between adjacent elevator pits",
    "Separate walls and installations outside the adjacent pit branch", "determination", 1, false⟩
  | .elevatorPitOpenings => ⟨"2024 Oregon Elevator Specialty Code", "Table 2-L 2.2.3.1",
    "Opening and access door survey of the elevator pit guard",
    "Unverified perforations and door operation", "determination", 1, false⟩
  | .elevatorPitHeight => ⟨"2024 Oregon Elevator Specialty Code", "Table 2-L 2.2.3.1",
    "Lowest guard top relative to the higher of the adjacent pit floors",
    "Uneven floors and discontinuous guards", "determination", 1, false⟩
  | .adaDoorHardware => ⟨"2010 ADA", "404.2.7",
    "Height of an individual operable door part above the finished surface",
    "Review all other operable parts and section 309.4 independently", "determination", 1, false⟩
  | .adaDoorCloser => ⟨"2010 ADA", "404.2.8.1",
    "Elapsed time through the tested door closer arc",
    "Verify starting and ending angles and the installed device", "determination", 1, false⟩
  | .adaDoorSpring => ⟨"2010 ADA", "404.2.8.2",
    "Elapsed time from the spring hinge test position to closure",
    "Verify spring hinge selection and the full test arc", "determination", 1, false⟩
  | .adaDoorForce => ⟨"2010 ADA", "404.2.9",
    "Sustained opening force for an interior hinged door without a fire rating",
    "Exclude release and inertia. Refer fire doors and exterior openings to separate review.", "determination", 1, false⟩
  | .adaDoorWidth => ⟨"2010 ADA", "404.2.3",
    "Clear opening of one new manual swinging door on an accessible route",
    "Other leaves, projections requiring separate review and maneuvering space", "determination", 1, false⟩
  | .adaDoorThreshold => ⟨"2010 ADA", "404.2.5",
    "Threshold height and bevel of a new manual swinging door on an accessible route",
    "Alterations, existing doors, slopes and floor conditions beyond the threshold", "determination", 1, false⟩
  | .fixtureSettingSide => ⟨"2026 OPSC", "402.5",
    "Fixture center to nearest qualifying side wall, partition or obstruction",
    "Excluded accessories, alignment and accessibility review", "determination", 1, false⟩
  | .fixtureSettingFront => ⟨"2026 OPSC", "402.5",
    "Clear space from the front edge of the fixture under the selected occupancy",
    "Verify dwelling classification, excluded accessories and separate accessibility obligations", "determination", 1, false⟩
  | .fixtureSettingSpacing => ⟨"2026 OPSC", "402.5",
    "Center spacing of a pair of qualifying neighboring fixtures",
    "Mixed fixtures, accessibility and installation alignment", "determination", 1, false⟩
  | .liftDisconnectDoor => ⟨"2026 OESC", "620.51(C)",
    "Distance from the first or sole disconnect to the open side of the machine room door",
    "Confirm door side, group order and access for qualified personnel", "determination", 1, false⟩
  | .liftDisconnectGroup => ⟨"2026 OESC", "620.51(C)",
    "Adjacency of required disconnects serving a multi-car group",
    "Review grouping, adjacency and device identification on site", "determination", 1, false⟩
  | .liftDisconnectControl => ⟨"2026 OESC", "620.51(C)",
    "Location of the required disconnect in the control room or space",
    "Resolve dual rooms, equipment selection and service access separately", "determination", 1, false⟩
  | .liftDisconnectController => ⟨"2026 OESC", "620.51(C)(4)",
    "Nonresidential platform lift disconnect distance to motor controller",
    "Review endpoint ambiguity, residential exceptions and chairlifts", "determination", 1, false⟩
  | .liftDisconnectSight => ⟨"2026 OESC", "620.51(C)(4)",
    "Reviewed sight from the platform lift disconnect to the lift or controller",
    "Review actual visibility and all definition requirements independently", "determination", 1, false⟩
  | .liftDisconnectRunway => ⟨"2026 OESC", "620.51(C)(4)",
    "Exclusion of the platform lift disconnect from the runway enclosure",
    "Confirm runway boundaries, accessibility and device identification", "determination", 1, false⟩
  | .liftDisconnectSwing => ⟨"2026 OESC", "620.6",
    "Inward machine room door arc against established working spaces",
    "Confirm relief, required spaces and full arc independently", "determination", 1, false⟩
  | .liftPowerGfci => ⟨"2026 OESC", "620.7(A)",
    "Reviewed receptacle protection in a qualifying location at the specified ratings",
    "Confirm equipment, location and sump exception independently. Check unamended sections separately.", "determination", 1, false⟩
  | .liftPowerRemote => ⟨"2026 OESC", "620.51(B)",
    "Absence of unpermitted remote operating provisions at the disconnect",
    "Review sprinkler operation and independent fire alarm obligations separately", "determination", 1, false⟩
  | .liftPowerOpening => ⟨"2026 OESC", "620.51(B)",
    "Reviewed sprinkler opening sequence for the affected elevator",
    "Verify adopted fire alarm requirements, sprinkler scope and timing independently", "determination", 1, false⟩
  | .liftPowerAutoClose => ⟨"2026 OESC", "620.51(B)",
    "Absence of an automatic closing provision for the disconnect",
    "Equipment operation, sprinkler opening and fire alarm review remain separate", "determination", 1, false⟩
  | .liftPowerRestore => ⟨"2026 OESC", "620.51(B)",
    "Manual restoration of power following disconnect operation",
    "Verify all restoration paths and fire alarm requirements separately", "determination", 1, false⟩
  | .eriScore26 => ⟨"2026 ORSC", "N1109.2 and Table N1109.2",
    "Reviewed energy rating against the climate zone limit without on-site generation",
    "Verify the reference design, climate zone, and rating inputs", "determination", 1, false⟩
  | .eriEnvelope26 => ⟨"2026 ORSC", "N1109.3",
    "Design envelope conductance relative to the verified prescriptive baseline",
    "Independently verify component areas and thermal factors", "determination", 1, false⟩
  | .eriVerification26 => ⟨"2026 ORSC", "N1109.4",
    "Completion and authority of the rating verification",
    "Check agency credentials and inspection scope", "determination", 1, false⟩
  | .eriSoftware26 => ⟨"2026 ORSC", "N1109.5.1",
    "Approval status of the rating software",
    "Check approval for the version and rating method used", "determination", 1, false⟩
  | .eriPermit26 => ⟨"2026 ORSC", "N1109.5.2.1",
    "Proposed dwelling rating report content and orientation basis",
    "Verify certificate details, ambiguous table reference and filing date separately", "determination", 1, false⟩
  | .eriOccupancy26 => ⟨"2026 ORSC", "N1109.5.2.2",
    "Site-specific as-built dwelling rating report content",
    "Verify installed features, test records and submission timing separately", "determination", 1, false⟩
  | .openingRate26 => ⟨"2026 ORSC", "N1104.4.3",
    "Tested leakage interval for one window, skylight or door",
    "Confirm product classification, unit basis and any glass door interpretation", "determination", 1, false⟩
  | .openingTest26 => ⟨"2026 ORSC", "N1104.4.3",
    "Test coverage and laboratory qualifications for a manufactured opening",
    "Confirm method edition, specimen identity and accreditation scope", "determination", 1, false⟩
  | .openingListing26 => ⟨"2026 ORSC", "N1104.4.3",
    "Manufacturer listing and label for a manufactured opening",
    "Check thermal performance labeling and listing details separately", "determination", 1, false⟩
  | .openingSeal26 => ⟨"2026 ORSC", "N1104.8.2 and Table N1104.8",
    "Opening seals with the elected table or blower door evidence",
    "Review site-built exceptions, mandatory duct-route testing and other envelope components", "determination", 1, false⟩
  | .openingGlass26 => ⟨"2026 ORSC", "N1113.1",
    "Insulating glass conformance and accredited certification",
    "Verify the cited standard, certification body and installed unit identity", "determination", 1, false⟩
  | .backupLockout26 => ⟨"2026 ORSC", "N1105.4.1.3",
    "Normal-load lockout setting on a heat pump with covered backup heat",
    "Review system assignment, staging and actual operation separately", "determination", 1, false⟩
  | .backupEvent26 => ⟨"2026 ORSC", "N1105.4.1.3",
    "Reviewed supplemental heat event with at least one supported trigger",
    "Verify log provenance, timing and operation beyond this event", "determination", 1, false⟩
  | .airContinuity26 => ⟨"2026 ORSC", "N1104.8.1",
    "Continuity, alignment and placement at permeable insulation",
    "Map impermeable insulation exceptions and verify continuity on site", "determination", 1, false⟩
  | .airSealant26 => ⟨"2026 ORSC", "N1104.8.1",
    "Use of permeable insulation as a sealing material",
    "Confirm exceptions and approved material specifications", "determination", 1, false⟩
  | .airJoints26 => ⟨"2026 ORSC", "N1104.8.2",
    "Approved exterior joint and penetration sealing excluding opening frames",
    "Check each opening frame separately and verify approval", "determination", 1, false⟩
  | .airBlower26 => ⟨"2026 ORSC", "N1104.8.2",
    "Dwelling leakage on the elected blower door route",
    "Verify the test report and independent sealing duties", "determination", 1, false⟩
  | .airDuctTest26 => ⟨"2026 ORSC", "N1104.8.2",
    "Mandatory dwelling air test for qualifying exterior duct exceptions",
    "Verify exception eligibility and separate duct leakage results", "determination", 1, false⟩
  | .airPlate26 => ⟨"2026 ORSC", "N1104.8.2.1",
    "Wall covering connections at vented attic boundaries",
    "Review attic classification and material approvals", "determination", 1, false⟩
  | .airGeneral26 => ⟨"2026 ORSC", "Table N1104.8",
    "Aligned air barrier and sealed breaks",
    "Review transitions and each component row", "determination", 1, false⟩
  | .airCeiling26 => ⟨"2026 ORSC", "Table N1104.8",
    "Dropped ceiling and soffit continuity",
    "Confirm every insulated soffit and dropped ceiling was surveyed", "determination", 1, false⟩
  | .airAttic26 => ⟨"2026 ORSC", "Table N1104.8",
    "Seals and gaskets at access to unconditioned attics",
    "Confirm coverage of stairs, access panels and knee wall doors", "determination", 1, false⟩
  | .airWalls26 => ⟨"2026 ORSC", "Table N1104.8",
    "Sealing of sill and plate connections and penetrations",
    "Review any atypical framing and omitted penetrations", "determination", 1, false⟩
  | .airKnee26 => ⟨"2026 ORSC", "Table N1104.8",
    "Knee wall sealing",
    "Verify attic boundary and concealed joints", "determination", 1, false⟩
  | .airRim26 => ⟨"2026 ORSC", "Table N1104.8",
    "Thermal boundary and air barrier at rim joists",
    "Review concealed band and rim conditions", "determination", 1, false⟩
  | .airFloor26 => ⟨"2026 ORSC", "Table N1104.8",
    "Barrier at exposed floor insulation edges",
    "Include garage and cantilever conditions in the survey", "determination", 1, false⟩
  | .airShaft26 => ⟨"2026 ORSC", "Table N1104.8",
    "Shafts and penetrations to unconditioned space or outdoors",
    "Review firestopping, clearance and flue requirements independently", "determination", 1, false⟩
  | .airGarage26 => ⟨"2026 ORSC", "Table N1104.8",
    "Garage air separation from conditioned spaces",
    "Verify fire separation independently", "determination", 1, false⟩
  | .airLights26 => ⟨"2026 ORSC", "Table N1104.8",
    "Seal at recessed fixtures in the thermal envelope",
    "Verify luminaire listing and clearances separately", "determination", 1, false⟩
  | .airBath26 => ⟨"2026 ORSC", "Table N1104.8",
    "Barrier behind tubs and showers at exterior walls",
    "Review waterproofing independently", "determination", 1, false⟩
  | .airBoxes26 => ⟨"2026 ORSC", "Table N1104.8",
    "Electrical and communication box sealing or backing barrier",
    "Verify each box type and any mixed treatment", "determination", 1, false⟩
  | .airBoots26 => ⟨"2026 ORSC", "Table N1104.8",
    "Register boot seals at thermal envelope penetrations",
    "Verify both supply and return registers and separate duct testing", "determination", 1, false⟩
  | .simAnnual26 => ⟨"2026 ORSC", "N1110.2 item 3 and exceptions",
    "Proposed and reference annual cost or substituted energy over both uncertainty intervals",
    "Verify the model scope, trade-offs, annual basis, factors and price data independently", "determination", 1, false⟩
  | .simEnvelope26 => ⟨"2026 ORSC", "N1110.2 item 2",
    "Envelope conductance relative to the unscaled reference on the simulation path",
    "Verify component areas and factors and resolve trade-off references", "determination", 1, false⟩
  | .simTool26 => ⟨"2026 ORSC", "N1110.5.1 and N1110.6.1",
    "Tool approval and selected reference, sizing and hourly simulation capabilities",
    "Verify remaining software capabilities and reference model assumptions", "determination", 1, false⟩
  | .simInputs26 => ⟨"2026 ORSC", "N1110.5.3",
    "Approval of sources for supplemental simulation inputs",
    "Verify every input and assumption independently", "determination", 1, false⟩
  | .simVendor26 => ⟨"2026 ORSC", "N1110.6.2",
    "Software vendor test evidence and public disclosures for the version used",
    "Independently verify the testing method and disclosed results", "determination", 1, false⟩
  | .simPermit26 => ⟨"2026 ORSC", "N1110.4 and N1110.6.4.1",
    "Proposed simulation report and worst-case or site-specific basis",
    "Verify filing date, cross-references and underlying certificate details", "determination", 1, false⟩
  | .simOccupancy26 => ⟨"2026 ORSC", "N1110.4 and N1110.6.4.2",
    "Site-specific simulation report for the completed dwelling",
    "Verify report timing, inspection evidence and installed features", "determination", 1, false⟩
  | .envelopeLabel26 => ⟨"2026 ORSC", "N1104.4.1",
    "Required thermal labels, approval, orientation, disclosures and retention",
    "Verify exceptions, label details and certification independently", "determination", 1, false⟩
  | .envelopeSolarium26 => ⟨"2026 ORSC", "N1104.4.2",
    "Label inventory for solarium glazing",
    "Verify combined product treatment and all surface classifications", "determination", 1, false⟩
  | .envelopeAlteration26 => ⟨"2026 ORSC", "N1104.4.4",
    "Maximum alteration window U-factor on one confirmed basis",
    "Check architectural necessity, decorative exclusions and mixed window groups", "determination", 1, false⟩
  | .envelopeHeaders26 => ⟨"2026 ORSC", "N1104.5.1 and N1104.5.2",
    "Insulation in eligible header voids by depth group",
    "Verify framing credit, member layout and depth classifications separately", "determination", 1, false⟩
  | .envelopeBelowGrade26 => ⟨"2026 ORSC", "N1104.5.3",
    "Insulation extent on walls enclosing heated below-grade space",
    "Confirm insulation ratings and thermal bridge details", "determination", 1, false⟩
  | .envelopeCeiling26 => ⟨"2026 ORSC", "N1104.6",
    "Edge and field insulation for advanced ceiling framing",
    "Verify required thermal values, methods and allowed penetrations", "determination", 1, false⟩
  | .envelopePerimeter26 => ⟨"2026 ORSC", "N1104.7",
    "Slab perimeter coverage, extent and exterior insulation burial",
    "Review path geometry, slab classification, US basis and insulation ratings", "determination", 1, false⟩
  | .envelopeHydronic26 => ⟨"2026 ORSC", "N1104.7.1",
    "Underside coverage and insulation beneath a hydronically heated slab",
    "Verify slab type, insulation properties and independent perimeter requirements", "determination", 1, false⟩
  | .insulationProduct26 => ⟨"2026 ORSC", "N1104.2",
    "Insulation listing and installation instructions",
    "Verify material-specific standards and rating disclosures independently.", "determination", 1, false⟩
  | .insulationBatt26 => ⟨"2026 ORSC", "N1104.2.3",
    "Batt contact where warm-side placement is practicable",
    "Confirm practicability and the warm face for each cavity.", "determination", 1, false⟩
  | .insulationExposure26 => ⟨"2026 ORSC", "N1104.2.4",
    "Protection of exterior insulation",
    "Verify protection durability and product compatibility separately.", "determination", 1, false⟩
  | .insulationAccess26 => ⟨"2026 ORSC", "N1104.2.9.1.1",
    "Equipment access across insulated areas",
    "Check service dimensions under the applicable mechanical rules separately.", "determination", 1, false⟩
  | .insulationVapor26 => ⟨"2026 ORSC", "N1104.9.1",
    "Vapor retarder installation review",
    "Section R305 is an independent inspection input.", "determination", 1, false⟩
  | .insulationCover26 => ⟨"2026 ORSC", "N1104.9.2",
    "Crawl space ground cover during insulation work",
    "Confirm Chapter 4 installation independently for new and existing construction.", "determination", 1, false⟩
  | .insulationAttic26 => ⟨"2026 ORSC", "N1104.2.1",
    "Above-ceiling application, venting, roof slope and headroom",
    "Verify the scope of any verifiable low-slope application allowance", "determination", 1, false⟩
  | .insulationDepth26 => ⟨"2026 ORSC", "N1104.2.2",
    "Insulation depth markers or spray foam certification",
    "Check marker distribution, installation depth and certification details independently", "determination", 1, false⟩
  | .insulationVent26 => ⟨"2026 ORSC", "N1104.2.5",
    "Insulation separation and protective sleeve at a qualifying chimney or vent",
    "Check vent listing and independent fire clearance requirements", "determination", 1, false⟩
  | .insulationRecess26 => ⟨"2026 ORSC", "N1104.2.5 and N1104.2.8",
    "Contact rating and selected recessed lighting installation route",
    "Verify testing, listings, box construction and electrical requirements", "determination", 1, false⟩
  | .insulationBaffle26 => ⟨"2026 ORSC", "N1104.2.6",
    "Attic vent protection and insulation deflection",
    "Check durability and ventilation capacity independently", "determination", 1, false⟩
  | .insulationBuried26 => ⟨"2026 ORSC", "N1104.2.7",
    "Below-grade exterior insulation protection and drainage",
    "Check moisture performance and the full wall assembly", "determination", 1, false⟩
  | .insulationHatch26 => ⟨"2026 ORSC", "N1104.2.9.1 and N1104.2.9.1.1",
    "Hatch insulation relative to the verified ceiling requirement and horizontal sealing",
    "Verify the applicable ceiling value and equipment access separately", "determination", 1, false⟩
  | .insulationDam26 => ⟨"2026 ORSC", "N1104.2.9.1.1",
    "Permanent retention of loose fill at access points",
    "Review equipment access and insulation compression separately", "determination", 1, false⟩
  | .insulationDoor26 => ⟨"2026 ORSC", "N1104.2.9.2",
    "Vertical access door U-factor against the verified exterior door requirement",
    "Verify the table value, label basis and any exceptions", "determination", 1, false⟩
  | .insulationStair26 => ⟨"2026 ORSC", "N1104.2.9.3",
    "Pull-down stair thermal rating, framed area and perimeter seal",
    "Review attic access dimensions and product labeling independently", "determination", 1, false⟩
  | .lavatoryRate26 => ⟨"2026 OPSC", "407.2.1 and Table 401.3.1",
    "New-building lavatory faucet rating at the specified pressure for matching use and occupancy classifications",
    "Verify statutory exemptions, test standards, metering and separate product sale rules", "determination", 1, false⟩
  | .urinalVolume26 => ⟨"2026 OPSC", "412.1 and Table 401.3.1",
    "Average consumption and verified WaterSense status of a flushing urinal in a new building",
    "Verify applicable product standards and any statutory exceptions separately", "determination", 1, false⟩
  | .kitchenRate26 => ⟨"2026 OPSC", "420.2 and Table 401.3.1",
    "Ordinary kitchen faucet flow at the specified pressure in a new building",
    "Confirm application, statutory exemptions, temporary boost and separate product sale rules", "determination", 1, false⟩
  | .adaMirrorHeight => ⟨"2010 ADA", "603.3",
    "Reflecting edge height at an accessible mirror",
    "Review mirror selection and whether a lavatory or counter is below it.", "determination", 1, false⟩
  | .adaShelfHeight => ⟨"2010 ADA", "603.4",
    "Accessible toilet or bathing room shelf height",
    "Review coat hook reach separately under section 308.", "determination", 1, false⟩
  | .adaToiletLocation => ⟨"2010 ADA", "604.2",
    "Adult wheelchair toilet position and centerline",
    "Review ambulatory and child layouts separately.", "determination", 1, false⟩
  | .adaToiletClearance => ⟨"2010 ADA", "604.3.1",
    "Wheelchair water closet clearance footprint",
    "Check clearance overlaps separately.", "determination", 1, false⟩
  | .adaToiletOverlap => ⟨"2010 ADA", "604.3.2",
    "Reviewed overlap of the water closet clearance",
    "Review residential alternatives separately.", "determination", 1, false⟩
  | .adaToiletSeat => ⟨"2010 ADA", "604.4",
    "Wheelchair water closet seat height and return mechanism",
    "Review dwelling and private office exceptions separately.", "determination", 1, false⟩
  | .adaToiletSideBar => ⟨"2010 ADA", "604.5.1",
    "Straight side grab bar position and extent",
    "Section 609 needs a separate inspection.", "determination", 1, false⟩
  | .adaToiletRearBar => ⟨"2010 ADA", "604.5.2",
    "Continuous rear grab bar spans",
    "Review recesses, required valve conflicts and section 609 separately.", "determination", 1, false⟩
  | .adaToiletFlush => ⟨"2010 ADA", "604.6",
    "Wheelchair water closet flush control type and position",
    "Section 309 is an inspection input.", "determination", 1, false⟩
  | .adaToiletDispenser => ⟨"2010 ADA", "604.7",
    "Toilet paper dispenser position and operation",
    "Verify section 309.4 operation in the field.", "determination", 1, false⟩
  | .adaCompartmentWidth => ⟨"2010 ADA", "604.8.1.1",
    "Adult wheelchair compartment width perpendicular to the side wall",
    "Review depth, obstructions, doors and toe clearance separately.", "determination", 1, false⟩
  | .adaCompartmentDepth => ⟨"2010 ADA", "604.8.1.1",
    "Adult wheelchair compartment depth for the selected toilet mounting",
    "Review width, obstructions, doors and toe clearance separately.", "determination", 1, false⟩
  | .adaBasinFloor => ⟨"2010 ADA", "606.2",
    "Adult basin approach and available floor space",
    "Check toe and knee profiles separately under sections 305 and 306.", "determination", 1, false⟩
  | .adaBasinAlcove => ⟨"2010 ADA", "305.7",
    "Basin approach in a three-sided alcove",
    "Confirm approach eligibility and the floor area separately.", "determination", 1, false⟩
  | .adaBasinKnee => ⟨"2010 ADA", "306.3",
    "Knee width, depth and taper under a basin",
    "Confirm section 606.2 exceptions and survey the designated bowl.", "determination", 1, false⟩
  | .adaBasinToe => ⟨"2010 ADA", "306.2",
    "Usable toe space below an accessible basin",
    "Check knee space and floor approach independently.", "determination", 1, false⟩
  | .adaBasinCabinet => ⟨"2010 ADA", "606.2",
    "Removable cabinetry under a dwelling basin",
    "Verify the dwelling exception and measure clearances with the cabinet removed.", "determination", 1, false⟩
  | .adaBasinHeight => ⟨"2010 ADA", "606.3",
    "Front rim or counter height at an adult basin",
    "Review private office and dwelling kitchen exceptions.", "determination", 1, false⟩
  | .adaBasinFaucet => ⟨"2010 ADA", "606.4",
    "Faucet operation under section 309.4",
    "Verify section 309 clear floor and reach requirements separately.", "determination", 1, false⟩
  | .adaBasinMetering => ⟨"2010 ADA", "606.4",
    "Hand-operated metering faucet duration",
    "Check control operation and reach separately.", "determination", 1, false⟩
  | .adaBasinPipes => ⟨"2010 ADA", "606.5",
    "Basin supply and drain protection and exposed surfaces",
    "Inspect contact paths and sharp edges on site.", "determination", 1, false⟩
  | .adaUrinalHeight => ⟨"2010 ADA", "605.2",
    "Accessible urinal type and wall-hung rim height",
    "Verify required fixture counts and selection separately.", "determination", 1, false⟩
  | .adaUrinalDepth => ⟨"2010 ADA", "605.2",
    "Accessible urinal depth from rim to back",
    "Verify measurement endpoints and installation independently.", "determination", 1, false⟩
  | .adaUrinalFloor => ⟨"2010 ADA", "605.3",
    "Urinal forward approach and clear floor space",
    "Review knee and toe overlap separately under section 306.", "determination", 1, false⟩
  | .adaUrinalControls => ⟨"2010 ADA", "605.4",
    "Accessible urinal flush controls",
    "Review obstructed reaches and alternative approaches separately.", "determination", 1, false⟩
  | .adaTransferSize => ⟨"2010 ADA", "608.2.1",
    "Transfer shower inside dimensions",
    "Confirm center points and any field tolerance separately.", "determination", 1, false⟩
  | .adaTransferEntry => ⟨"2010 ADA", "608.2.1",
    "Transfer shower entry width and position",
    "Review the adjacent transfer area separately.", "determination", 1, false⟩
  | .adaTransferClearance => ⟨"2010 ADA", "608.2.1",
    "Transfer shower clearance from the control wall",
    "Verify fixture intrusions and the control wall datum.", "determination", 1, false⟩
  | .adaRollInSize => ⟨"2010 ADA", "608.2.2",
    "Standard roll-in shower inside dimensions",
    "Verify the opening and approach separately.", "determination", 1, false⟩
  | .adaRollInEntry => ⟨"2010 ADA", "608.2.2",
    "Standard roll-in shower entry width and position",
    "Check thresholds separately.", "determination", 1, false⟩
  | .adaRollInClearance => ⟨"2010 ADA", "608.2.2.1",
    "Standard roll-in shower adjacent clearance",
    "Refer any lavatory overlap for separate review.", "determination", 1, false⟩
  | .adaAlternateSize => ⟨"2010 ADA", "608.2.3",
    "Alternate roll-in shower inside dimensions",
    "Verify the designated long face and any field tolerance.", "determination", 1, false⟩
  | .adaAlternateEntry => ⟨"2010 ADA", "608.2.3",
    "Alternate roll-in shower entry width and position",
    "Confirm the seating arrangement independently.", "determination", 1, false⟩
  | .adaShowerBars => ⟨"2010 ADA", "608.3",
    "Inspected shower grab bars and layout",
    "Review type-specific layout and section 609 in the field.", "determination", 1, false⟩
  | .adaSeatHeight => ⟨"2010 ADA", "610.3",
    "Shower seat top above finished bathroom floor",
    "Confirm the floor datum and applicable unit basis.", "determination", 1, false⟩
  | .adaSeatPosition => ⟨"2010 ADA", "610.3",
    "Shower seat wall and reach to entry",
    "Check the start wall and mounting orientation for the layout.", "determination", 1, false⟩
  | .adaSeatRectangle => ⟨"2010 ADA", "610.3.1",
    "Rectangular shower seat edge offsets",
    "Verify the supporting and adjacent finished wall faces.", "determination", 1, false⟩
  | .adaSeatLShape => ⟨"2010 ADA", "610.3.2",
    "L-shaped shower seat edge offsets",
    "Confirm the return orientation and separate wall datums.", "determination", 1, false⟩
  | .adaSeatStrength => ⟨"2010 ADA", "610.4",
    "Shower seat assembly stress verification",
    "Obtain a qualified assessment for the complete load path in both directions.", "determination", 1, false⟩
  | .adaShowerSeat => ⟨"2010 ADA", "608.4",
    "Shower seat presence, type and inspection",
    "Apply the folding requirement in 610.3 to every provided roll-in seat. Verify exceptions and installation separately.", "determination", 1, false⟩
  | .adaShowerOperation => ⟨"2010 ADA", "608.5",
    "Operation of shower controls, faucets and spray unit",
    "Review control locations under the applicable subsection.", "determination", 1, false⟩
  | .adaTransferControls => ⟨"2010 ADA", "608.5.1",
    "Transfer shower control heights, wall and offset",
    "Verify the seat centerline, floor datum and direction of the opening.", "determination", 1, false⟩
  | .adaRollInControls => ⟨"2010 ADA", "608.5.2",
    "Standard roll-in shower control positions",
    "Verify the seat, adjacent wall, grab bar and complete set of fittings.", "determination", 1, false⟩
  | .adaAlternateControls => ⟨"2010 ADA", "608.5.3",
    "Alternate roll-in shower control positions",
    "Review mixed placements separately and confirm the seat datum.", "determination", 1, false⟩
  | .adaShowerSpray => ⟨"2010 ADA", "608.6",
    "Shower spray functions, hose and support",
    "Verify facility use and installation. A fixed head claim checks only eligibility and height.", "determination", 1, false⟩
  | .adaShowerWater => ⟨"2010 ADA", "608.6",
    "Delivered shower water temperature",
    "Verify the measurement protocol and other plumbing limits.", "determination", 1, false⟩
  | .adaShowerThreshold => ⟨"2010 ADA", "608.7",
    "Shower threshold height and profile",
    "Verify structural evidence for existing slabs and review section 303 separately.", "determination", 1, false⟩
  | .adaShowerEnclosure => ⟨"2010 ADA", "608.8",
    "Shower enclosure access and transfer",
    "Review the open and closed positions in use.", "determination", 1, false⟩
  | .r3Stories => ⟨"2025 OSSC", "SAM 26-02 scope 1",
    "R-3 stories above grade plane",
    "Applies only to this elected alternate. Verify remaining OSSC duties and eligibility independently.", "determination", 1, false⟩
  | .r3Height => ⟨"2025 OSSC", "SAM 26-02 scope 1",
    "R-3 building height",
    "Applies only to this elected alternate. Verify remaining OSSC duties and eligibility independently.", "determination", 1, false⟩
  | .r3Roof => ⟨"2025 OSSC", "SAM 26-02 scope 1",
    "R-3 occupied roof location",
    "Applies only to this elected alternate. Verify remaining OSSC duties and eligibility independently.", "determination", 1, false⟩
  | .r3Dwellings => ⟨"2025 OSSC", "SAM 26-02 scope 2",
    "R-3 dwelling count",
    "Applies only to this elected alternate. Verify remaining OSSC duties and eligibility independently.", "determination", 1, false⟩
  | .r3Multifamily => ⟨"2025 OSSC", "SAM 26-02 scope 3",
    "Four-unit multifamily accessibility review",
    "Applies only to this elected alternate. Verify remaining OSSC duties and eligibility independently.", "determination", 1, false⟩
  | .r3TotalArea => ⟨"2025 OSSC", "SAM 26-02 scope 4",
    "R-3 total building area",
    "Applies only to this elected alternate. Verify remaining OSSC duties and eligibility independently.", "determination", 1, false⟩
  | .r3Occupancy => ⟨"2025 OSSC", "SAM 26-02 scope 5",
    "R-3 mixed uses and private vehicle storage",
    "Applies only to this elected alternate. Verify remaining OSSC duties and eligibility independently.", "determination", 1, false⟩
  | .r3SharedArea => ⟨"2025 OSSC", "SAM 26-02 scope 5",
    "Aggregate shared utility and storage area",
    "Applies only to this elected alternate. Verify remaining OSSC duties and eligibility independently.", "determination", 1, false⟩
  | .r3Partitions => ⟨"2025 OSSC", "SAM 26-02 scope 6",
    "Vertical separation between dwellings and shared spaces",
    "Applies only to this elected alternate. Verify remaining OSSC duties and eligibility independently.", "determination", 1, false⟩
  | .r3Horizontal => ⟨"2025 OSSC", "SAM 26-02 scope 6",
    "Horizontal separation between dwellings and shared spaces",
    "Applies only to this elected alternate. Verify remaining OSSC duties and eligibility independently.", "determination", 1, false⟩
  | .r3SameLot => ⟨"2025 OSSC", "SAM 26-02 scope 7",
    "R-3 fire separation on a common lot",
    "Applies only to this elected alternate. Verify remaining OSSC duties and eligibility independently.", "determination", 1, false⟩
  | .r3Residence => ⟨"2025 OSSC", "SAM 26-02 scope 8",
    "Residential use of R-3 dwellings",
    "Applies only to this elected alternate. Verify remaining OSSC duties and eligibility independently.", "determination", 1, false⟩
  | .r3Alarms => ⟨"2025 OSSC", "SAM 26-02 safeguard 2",
    "R-3 local smoke and carbon monoxide alarms",
    "Applies only to this elected alternate. Verify remaining OSSC duties and eligibility independently.", "determination", 1, false⟩
  | .r3Exterior => ⟨"2025 OSSC", "SAM 26-02 safeguard 3",
    "Distance for claimed exterior wall or opening relief",
    "Applies only to this elected alternate. Verify remaining OSSC duties and eligibility independently.", "determination", 1, false⟩
  | .r3Escape => ⟨"2025 OSSC", "SAM 26-02 safeguard 4",
    "R-3 emergency escape and rescue openings",
    "Applies only to this elected alternate. Verify remaining OSSC duties and eligibility independently.", "determination", 1, false⟩
  | .r3EnergyBasis => ⟨"2025 OSSC", "SAM 26-02 energy 2",
    "Simplified R-3 energy design assumptions",
    "Applies only to this elected alternate. Verify remaining OSSC duties and eligibility independently.", "determination", 1, false⟩
  | .r3EnergyMeasure => ⟨"2025 OSSC", "SAM 26-02 energy 2 Table N1102.3(2)",
    "Qualifying energy measure in each R-3 dwelling",
    "Applies only to this elected alternate. Verify remaining OSSC duties and eligibility independently.", "determination", 1, false⟩
  | .r3Prescriptive => ⟨"2025 OSSC", "SAM 26-02 structural 1",
    "R-3 prescriptive structural design limitations",
    "Applies only to this elected alternate. Verify remaining OSSC duties and eligibility independently.", "determination", 1, false⟩
  | .r3FloorLoad => ⟨"2025 OSSC", "SAM 26-02 structural 2a",
    "R-3 design live load for residential floors",
    "Applies only to this elected alternate. Verify remaining OSSC duties and eligibility independently.", "determination", 1, false⟩
  | .r3SharedLoad => ⟨"2025 OSSC", "SAM 26-02 structural 2b",
    "R-3 design live load for circulation and shared spaces",
    "Applies only to this elected alternate. Verify remaining OSSC duties and eligibility independently.", "determination", 1, false⟩
  | .r3Conversion => ⟨"2025 OSSC", "SAM 26-02 existing buildings",
    "Method for converting a legally existing building",
    "Applies only to this elected alternate. Verify remaining OSSC duties and eligibility independently.", "determination", 1, false⟩
  | .accessAffected => ⟨"2025 ORS", "447.210(1)",
    "Oregon affected-building trigger for one reviewed use",
    "Scope and presence only. Verify each use, exemptions, elevator service and all other access requirements.", "determination", 1, false⟩
  | .accessElevatorRequired => ⟨"2025 ORS", "447.247(1)-(2)",
    "Oregon elevator requirement for the reviewed use",
    "Scope and presence only. Verify each use, exemptions, elevator service and all other access requirements.", "determination", 1, false⟩
  | .accessElevatorProvided => ⟨"2025 ORS", "447.247(1)-(2)",
    "Elevator presence where required under Oregon law",
    "Scope and presence only. Verify each use, exemptions, elevator service and all other access requirements.", "determination", 1, false⟩
  | .osscAssemblyPrimary => ⟨"2025 OSSC", "Table 1604.5 footnote c",
    "Assembly share triggering primary occupancy assignment",
    "Selected corrected conditions only. Verify remaining OSSC provisions, inspection scope and supporting evidence.", "determination", 1, false⟩
  | .osscSfrmThickness => ⟨"2025 OSSC", "1705.15.4.1",
    "Individual sprayed fireproofing thickness reading",
    "Selected corrected conditions only. Verify remaining OSSC provisions, inspection scope and supporting evidence.", "determination", 1, false⟩
  | .osscErcesBackbone => ⟨"2025 OSSC", "918.4 item 3",
    "Emergency responder communication system backbone protection",
    "Selected corrected conditions only. Verify remaining OSSC provisions, inspection scope and supporting evidence.", "determination", 1, false⟩
  | .osscErcesConnection => ⟨"2025 OSSC", "918.4 item 4",
    "Emergency responder communication system connection protection",
    "Selected corrected conditions only. Verify remaining OSSC provisions, inspection scope and supporting evidence.", "determination", 1, false⟩
  | .osscWeldInspection => ⟨"2025 OSSC", "Table 1705.2 rows 5 and 6",
    "Periodic inspection of selected fillet and deck welds",
    "Selected corrected conditions only. Verify remaining OSSC provisions, inspection scope and supporting evidence.", "determination", 1, false⟩
  | .altMechanical => ⟨"2025 OMSC", "BCD interpretation 94-05 104.2.3",
    "Local approval of a mechanical alternative",
    "One local alternative for the stated use only. Confirm all other requirements and any separate statewide ruling.", "determination", 1, false⟩
  | .altStructural => ⟨"2025 OSSC", "BCD interpretation 94-05 104.2.3",
    "Local approval of a structural alternative",
    "One local alternative for the stated use only. Confirm all other requirements and any separate statewide ruling.", "determination", 1, false⟩
  | .altResidential => ⟨"2023 ORSC", "BCD interpretation 94-05 R104.11",
    "Local approval of a residential alternative",
    "One local alternative for the stated use only. Confirm all other requirements and any separate statewide ruling.", "determination", 1, false⟩
  | .tanklessDomestic => ⟨"2026 OPSC", "BCD interpretation 14-01 domestic work, OPSC 501.1",
    "Plumbing coverage for domestic tankless water heating",
    "Domestic instantaneous equipment only. Verify all applicable trade permits, storage classification, and the actual installation.", "determination", 1, false⟩
  | .tanklessCombustion => ⟨"2026 OPSC", "BCD interpretation 14-01 gas work, OPSC 501.1",
    "Mechanical coverage for a gas tankless installation",
    "Domestic instantaneous equipment only. Verify all applicable trade permits, storage classification, and the actual installation.", "determination", 1, false⟩
  | .tanklessPotableLoop => ⟨"2026 OPSC", "BCD interpretation 14-01 combination item a, OPSC 501.1",
    "Potable heating circuit plumbing permit scope",
    "Domestic instantaneous equipment only. Verify all applicable trade permits, storage classification, and the actual installation.", "determination", 1, false⟩
  | .tanklessIsolatedLoop => ⟨"2026 OPSC", "BCD interpretation 14-01 combination item b, OPSC 501.1",
    "Mechanical coverage of the isolated loop on a gas combination heater",
    "Domestic instantaneous equipment only. Verify all applicable trade permits, storage classification, and the actual installation.", "determination", 1, false⟩
  | .tanklessBackflow => ⟨"2026 OPSC", "BCD interpretation 14-01 combination item c, OPSC 501.1",
    "Approved separation of nonpotable space heating piping",
    "Domestic instantaneous equipment only. Verify all applicable trade permits, storage classification, and the actual installation.", "determination", 1, false⟩
  | .wetVentLastConnection => ⟨"2026 OPSC", "BCD interpretation 24-01 answers 1 and 2, OPSC 908.2.4",
    "Water closet connection order on a horizontal wet vent",
    "One reviewed horizontal wet vent. Verify boundaries, fixture eligibility, sizing and vent design separately.", "determination", 1, false⟩
  | .vesselStorage => ⟨"2025 ORS", "480.525(1)(b)",
    "Domestic water heater rating and relief criteria",
    "Only the claimed exemption criteria. Verify other duties and any board action. Construction and installation duties remain under subsection (3).", "determination", 1, false⟩
  | .vesselInstantaneous => ⟨"2025 ORS", "480.525(1)(c)",
    "On-demand domestic water heater classification",
    "Only the claimed exemption criteria. Verify other duties and any board action. Construction and installation duties remain under subsection (3).", "determination", 1, false⟩
  | .vesselAssembly => ⟨"2025 ORS", "480.525(1)(g)",
    "Public assembly pressure vessel exemption criteria",
    "Only the claimed exemption criteria. Verify other duties and any board action. Construction and installation duties remain under subsection (3).", "determination", 1, false⟩
  | .vesselSmall => ⟨"2025 ORS", "480.525(1)(h)",
    "Small pressure vessel exemption criteria",
    "Only the claimed exemption criteria. Verify other duties and any board action. Construction and installation duties remain under subsection (3).", "determination", 1, false⟩
  | .vesselFarmBoiler => ⟨"2025 ORS", "480.525(3)(a)",
    "Agricultural boiler exemption criteria",
    "Only the claimed exemption criteria. Verify other duties and any board action. Construction and installation duties remain under subsection (3).", "determination", 1, false⟩
  | .vesselFarmTank => ⟨"2025 ORS", "480.525(3)(b)",
    "Agricultural air tank exemption criteria",
    "Only the claimed exemption criteria. Verify other duties and any board action. Construction and installation duties remain under subsection (3).", "determination", 1, false⟩
  | .vesselLowPressure => ⟨"2025 ORS", "480.525(3)(d)",
    "Low-pressure vessel operating and relief criteria",
    "Only the claimed exemption criteria. Verify other duties and any board action. Construction and installation duties remain under subsection (3).", "determination", 1, false⟩
  | .vesselBeverageSmall => ⟨"2025 ORS", "480.525(4)(a)",
    "Beverage service tank product volume exemption",
    "Check the specific exemption with the inspector. Larger nonportable service tanks retain installation permit and inspection duties.", "determination", 1, false⟩
  | .vesselBeverageLarge => ⟨"2025 ORS", "480.525(4)(b)",
    "Larger nonportable beverage service tank exemption",
    "Check the specific exemption with the inspector. Larger nonportable service tanks retain installation permit and inspection duties.", "determination", 1, false⟩
  | .vesselBeveragePortable => ⟨"2025 ORS", "480.525(4)(c)",
    "Portable beverage tank exemption",
    "Check the specific exemption with the inspector. Larger nonportable service tanks retain installation permit and inspection duties.", "determination", 1, false⟩
  | .alarmCircuitDedicated => ⟨"2026 OESC", "760.41(B)",
    "Dedicated fire alarm branch circuit",
    "Confirm circuit classification and the complete installation separately. Excludes 760.121.", "determination", 1, false⟩
  | .alarmCircuitLocation => ⟨"2026 OESC", "760.41(B)",
    "Protective device location at the alarm control unit",
    "Confirm circuit classification and the complete installation separately. Excludes 760.121.", "determination", 1, false⟩
  | .alarmCircuitMarking => ⟨"2026 OESC", "760.41(B)",
    "Disconnect identification color and wording",
    "Confirm circuit classification and the complete installation separately. Excludes 760.121.", "determination", 1, false⟩
  | .alarmCircuitLegibility => ⟨"2026 OESC", "760.41(B)",
    "Device condition and visibility of manufacturer markings",
    "Confirm circuit classification and the complete installation separately. Excludes 760.121.", "determination", 1, false⟩
  | .alarmCircuitProtection => ⟨"2026 OESC", "760.41(B)",
    "Fire alarm supply protection review",
    "Confirm circuit classification and the complete installation separately. Excludes 760.121.", "determination", 1, false⟩
  | .serviceCurrentMarking => ⟨"2026 OESC", "110.24(A)",
    "Service fault current marking and calculation date",
    "Review service scope and engineering determinations independently. No fault current or rating calculation is performed.", "determination", 1, false⟩
  | .serviceCurrentDocumentation => ⟨"2026 OESC", "110.24(A)",
    "Availability of the service fault current calculation",
    "Review service scope and engineering determinations independently. No fault current or rating calculation is performed.", "determination", 1, false⟩
  | .serviceCurrentModification => ⟨"2026 OESC", "110.24(B)",
    "Service equipment review after fault current changes",
    "Review service scope and engineering determinations independently. No fault current or rating calculation is performed.", "determination", 1, false⟩
  | .dwellingMeasureCompatibility => ⟨"2026 ORSC", "Table N1102.3(2) footnote c",
    "Compatibility of wall and envelope credits",
    "Confirm the prescriptive route and verify earlier credits, baseline construction and complete dwelling scope separately.", "determination", 1, false⟩
  | .dwellingMeasureCount => ⟨"2026 ORSC", "N1102.3.1 and N1102.3.2",
    "Distinct additional measures for a new dwelling",
    "Confirm the prescriptive route and verify earlier credits, baseline construction and complete dwelling scope separately.", "determination", 1, false⟩
  | .dwellingMeasureDuctless => ⟨"2026 ORSC", "Table N1102.3(2), measure 5",
    "Ductless primary heating and bedroom controls",
    "Confirm the prescriptive route and verify earlier credits, baseline construction and complete dwelling scope separately.", "determination", 1, false⟩
  | .dwellingMeasureUa => ⟨"2026 ORSC", "Table N1102.3(2), measure 6",
    "Envelope heat loss reduction against the standard reference",
    "Confirm the prescriptive route and verify earlier credits, baseline construction and complete dwelling scope separately.", "determination", 1, false⟩
  | .dwellingMeasureVentilation => ⟨"2026 ORSC", "Table N1102.3(2), measure 7",
    "Heat recovery, fan efficacy and independent air leakage test",
    "Confirm the prescriptive route and verify earlier credits, baseline construction and complete dwelling scope separately.", "determination", 1, false⟩
  | .dwellingMeasureRenewable => ⟨"2026 ORSC", "Table N1102.3(2), measure 8 and footnote d",
    "On-site renewable capacity for conditioned area",
    "Confirm the prescriptive route and verify earlier credits, baseline construction and complete dwelling scope separately.", "determination", 1, false⟩
  | .zoneControlInput => ⟨"2026 ORSC", "N1105.4.3",
    "Accessible heating and cooling restriction by zone or floor",
    "Confirm all served spaces and system inputs. Separate thermostat inventory, mixed uses and field operation require review.", "determination", 1, false⟩
  | .summaryPosting => ⟨"2026 ORSC", "R109.1.7",
    "Durable posting and authorized preparer",
    "Verify the elected energy chapter, underlying calculations and additional disclosures separately.", "determination", 1, false⟩
  | .summaryLocation => ⟨"2026 ORSC", "R109.1.7",
    "Visibility, location and unobstructed access",
    "Verify the elected energy chapter, underlying calculations and additional disclosures separately.", "determination", 1, false⟩
  | .summaryPermit => ⟨"2026 ORSC", "R109.1.7",
    "Permitted edition, energy path and applicable measures",
    "Verify the elected energy chapter, underlying calculations and additional disclosures separately.", "determination", 1, false⟩
  | .summaryInsulation => ⟨"2026 ORSC", "R109.1.7",
    "Installed envelope and exterior duct insulation disclosures",
    "Verify the elected energy chapter, underlying calculations and additional disclosures separately.", "determination", 1, false⟩
  | .summaryGlazing => ⟨"2026 ORSC", "R109.1.7",
    "Glazing performance and multiple envelope values",
    "Verify the elected energy chapter, underlying calculations and additional disclosures separately.", "determination", 1, false⟩
  | .summaryEquipment => ⟨"2026 ORSC", "R109.1.7",
    "Equipment details and special heater disclosures",
    "Verify the elected energy chapter, underlying calculations and additional disclosures separately.", "determination", 1, false⟩
  | .summaryLeakage => ⟨"2026 ORSC", "R109.1.7",
    "Final results of required leakage tests",
    "Verify the elected energy chapter, underlying calculations and additional disclosures separately.", "determination", 1, false⟩
  | .summarySolar => ⟨"2026 ORSC", "R109.1.7",
    "Installed solar system details",
    "Verify the elected energy chapter, underlying calculations and additional disclosures separately.", "determination", 1, false⟩
  | .summaryReady => ⟨"2026 ORSC", "R109.1.7",
    "Solar-ready zone details",
    "Verify the elected energy chapter, underlying calculations and additional disclosures separately.", "determination", 1, false⟩
  | .summaryRating => ⟨"2026 ORSC", "R109.1.7",
    "Energy ratings with and without generation",
    "Verify the elected energy chapter, underlying calculations and additional disclosures separately.", "determination", 1, false⟩
  | .summarySimulated => ⟨"2026 ORSC", "R109.1.7",
    "Permit and occupancy simulation disclosures",
    "Verify the elected energy chapter, underlying calculations and additional disclosures separately.", "determination", 1, false⟩
  | .pdxTurnInside => ⟨"2026 PFC", "D103.3",
    "Inside fire access turn radius",
    "Confirm the integrated text and minimum interpretation. Verify road width, approach and vehicle travel separately.", "determination", 1, false⟩
  | .pdxTurnOutside => ⟨"2026 PFC", "D103.3",
    "Outside fire access turn radius",
    "Confirm the integrated text and minimum interpretation. Verify road width, approach and vehicle travel separately.", "determination", 1, false⟩
  | .doorDefaultLite => ⟨"2026 ORSC", "Table N1114.3(2)",
    "Glazed door column selection",
    "Verify the low-volume route, product construction and underlying table entry separately.", "determination", 1, false⟩
  | .doorDefaultGap => ⟨"2026 ORSC", "Table N1114.3(2)",
    "Glazed door spacing and fill selection",
    "Verify the low-volume route, product construction and underlying table entry separately.", "determination", 1, false⟩
  | .doorDefaultCoating => ⟨"2026 ORSC", "Table N1114.3(2)",
    "Glazed door coating eligibility",
    "Verify the low-volume route, product construction and underlying table entry separately.", "determination", 1, false⟩
  | .doorDefaultBreakMaterial => ⟨"2026 ORSC", "Table N1114.3(2)",
    "Glazed door thermal break",
    "Verify the low-volume route, product construction and underlying table entry separately.", "determination", 1, false⟩
  | .doorDefaultRating => ⟨"2026 ORSC", "Table N1114.3(2)",
    "Glazed door adjusted default rating",
    "Verify the low-volume route, product construction and underlying table entry separately.", "determination", 1, false⟩
  | .pdxAerialAccess => ⟨"2026 PFC", "D105.1",
    "Aerial access approval above the roof height trigger",
    "Verify adopted text, special approvals and road layout. Exception checks address only the selected route.", "determination", 1, false⟩
  | .pdxAerialSprinkler => ⟨"2026 PFC", "D105.1",
    "Aerial exception sprinkler approval",
    "Verify adopted text, special approvals and road layout. Exception checks address only the selected route.", "determination", 1, false⟩
  | .pdxAerialAttic => ⟨"2026 PFC", "D105.1",
    "Aerial exception concealed attic condition",
    "Verify adopted text, special approvals and road layout. Exception checks address only the selected route.", "determination", 1, false⟩
  | .pdxAerialStairs => ⟨"2026 PFC", "D105.1",
    "Aerial exception exit stair enclosure ratings",
    "Verify adopted text, special approvals and road layout. Exception checks address only the selected route.", "determination", 1, false⟩
  | .pdxAerialSlope => ⟨"2026 PFC", "D105.1",
    "Aerial exception roof slope",
    "Verify adopted text, special approvals and road layout. Exception checks address only the selected route.", "determination", 1, false⟩
  | .pdxAerialRoofAccess => ⟨"2026 PFC", "D105.1",
    "Aerial exception roof access from stairs",
    "Verify adopted text, special approvals and road layout. Exception checks address only the selected route.", "determination", 1, false⟩
  | .pdxAerialHatch => ⟨"2026 PFC", "D105.1",
    "Aerial exception handrail and hatch clearances",
    "Verify adopted text, special approvals and road layout. Exception checks address only the selected route.", "determination", 1, false⟩
  | .pdxAerialSignage => ⟨"2026 PFC", "D105.1",
    "Aerial exception roof stair signage",
    "Verify adopted text, special approvals and road layout. Exception checks address only the selected route.", "determination", 1, false⟩
  | .pdxAerialStandpipe => ⟨"2026 PFC", "D105.1",
    "Aerial exception roof standpipe termination",
    "Verify adopted text, special approvals and road layout. Exception checks address only the selected route.", "determination", 1, false⟩
  | .pdxAerialException => ⟨"2026 PFC", "D105.1",
    "Combined aerial access exception conditions",
    "Verify adopted text, special approvals and road layout. Exception checks address only the selected route.", "determination", 1, false⟩
  | .parkServiceCapacity => ⟨"2002 OMD&P", "10-4.2",
    "Park lot electrical service capacity",
    "Verify Division 600 scope, amendments, existing park conditions and separate electrical permits.", "determination", 1, false⟩
  | .parkServiceAccessory => ⟨"2002 OMD&P", "10-4.2",
    "Park lot provision for additional electrical equipment",
    "Verify Division 600 scope, amendments, existing park conditions and separate electrical permits.", "determination", 1, false⟩
  | .parkServiceFlood => ⟨"2002 OMD&P", "10-4.2",
    "Park electrical connections above the base flood level",
    "Verify Division 600 scope, amendments, existing park conditions and separate electrical permits.", "determination", 1, false⟩
  | .parkServiceUpgrade => ⟨"2002 OMD&P", "10-4.2",
    "Older park service upgrade before energization",
    "Verify Division 600 scope, amendments, existing park conditions and separate electrical permits.", "determination", 1, false⟩
  | .parkWalkWidth => ⟨"2002 OMD&P", "10-5.4",
    "Park walking surface width",
    "Check amendments, route continuity, paving construction and separate accessibility requirements.", "determination", 1, false⟩
  | .parkWalkRunning => ⟨"2002 OMD&P", "10-5.4",
    "Park path running slope",
    "Check amendments, route continuity, paving construction and separate accessibility requirements.", "determination", 1, false⟩
  | .parkWalkCross => ⟨"2002 OMD&P", "10-5.4",
    "Park path cross slope",
    "Check amendments, route continuity, paving construction and separate accessibility requirements.", "determination", 1, false⟩
  | .parkWalkSurface => ⟨"2002 OMD&P", "10-5.4",
    "Park path slip resistance",
    "Check amendments, route continuity, paving construction and separate accessibility requirements.", "determination", 1, false⟩
  | .parkWalkObstruction => ⟨"2002 OMD&P", "10-5.4",
    "Park path width through obstructions",
    "Check amendments, route continuity, paving construction and separate accessibility requirements.", "determination", 1, false⟩
  | .parkWalkSeparation => ⟨"2002 OMD&P", "10-5.4",
    "Designated park walkway separation",
    "Check amendments, route continuity, paving construction and separate accessibility requirements.", "determination", 1, false⟩
  | .parkWalkRoad => ⟨"2002 OMD&P", "10-5.4",
    "Road width beside a designated park walkway",
    "Check amendments, route continuity, paving construction and separate accessibility requirements.", "determination", 1, false⟩
  | .parkLightAverage => ⟨"2002 OMD&P", "10-3.4",
    "Park maintained average illumination",
    "Confirm amendments, entire surface classification, photometric evidence and control authority separately.", "determination", 1, false⟩
  | .parkLightUniformity => ⟨"2002 OMD&P", "10-3.4",
    "Park lighting uniformity",
    "Confirm amendments, entire surface classification, photometric evidence and control authority separately.", "determination", 1, false⟩
  | .parkLightAutomatic => ⟨"2002 OMD&P", "10-3.4",
    "Park photocell controls",
    "Confirm amendments, entire surface classification, photometric evidence and control authority separately.", "determination", 1, false⟩
  | .parkLightResident => ⟨"2002 OMD&P", "10-3.4",
    "Park lighting resident control restriction",
    "Confirm amendments, entire surface classification, photometric evidence and control authority separately.", "determination", 1, false⟩
  | .parkLightMaintenance => ⟨"2002 OMD&P", "10-3.4",
    "Park lighting maintenance control restriction",
    "Confirm amendments, entire surface classification, photometric evidence and control authority separately.", "determination", 1, false⟩
  | .parkLotCoverage => ⟨"2002 OMD&P", "10-3.5",
    "Occupied share of a park lot",
    "Verify amendments, the legal lot boundary, footprint definitions and separate setbacks.", "determination", 1, false⟩
  | .travelBasis => ⟨"2025 ORS", "447.241(5)-(6)",
    "Same-path alteration cost basis",
    "One reviewed primary function area. Confirm feasibility, full route, remaining priorities, waiver and independent federal duties.", "determination", 1, false⟩
  | .travelClaim => ⟨"2025 ORS", "447.241(2)-(3)",
    "Numerical test for a disproportionate cost claim",
    "One reviewed primary function area. Confirm feasibility, full route, remaining priorities, waiver and independent federal duties.", "determination", 1, false⟩
  | .travelPriority => ⟨"2025 ORS", "447.241(4)",
    "First outstanding accessible element",
    "One reviewed primary function area. Confirm feasibility, full route, remaining priorities, waiver and independent federal duties.", "determination", 1, false⟩
  | .travelDocuments => ⟨"2025 ORS", "447.241(7)(b)",
    "Barrier removal plan documents",
    "One reviewed primary function area. Confirm feasibility, full route, remaining priorities, waiver and independent federal duties.", "determination", 1, false⟩
  | .travelEquivalent => ⟨"2025 ORS", "447.241(7)(a)",
    "Barrier removal equivalence",
    "One reviewed primary function area. Confirm feasibility, full route, remaining priorities, waiver and independent federal duties.", "determination", 1, false⟩
  | .travelReview => ⟨"2025 ORS", "447.241(7)(c)",
    "Barrier removal plan compliance review",
    "One reviewed primary function area. Confirm feasibility, full route, remaining priorities, waiver and independent federal duties.", "determination", 1, false⟩
  | .parkPlayDedicated => ⟨"2025 ORS", "446.095(3)-(4)",
    "Separate play area reserved for play",
    "Verify park and tenancy history, exclusions, actual occupancy and separate park code design requirements.", "determination", 1, false⟩
  | .parkPlaySmallest => ⟨"2025 ORS", "446.095(3)-(4)",
    "Minimum size of each separate play area",
    "Verify park and tenancy history, exclusions, actual occupancy and separate park code design requirements.", "determination", 1, false⟩
  | .parkPlayAggregate => ⟨"2025 ORS", "446.095(3)-(4)",
    "Combined play area for occupied dwellings",
    "Verify park and tenancy history, exclusions, actual occupancy and separate park code design requirements.", "determination", 1, false⟩
  | .parkExtentStreetWidth => ⟨"2025 ORS", "446.095(1)",
    "Internal park street width for the reviewed parking policy",
    "One surveyed extent. Check statutory exclusions, history, property boundaries, park design and fire access separately.", "determination", 1, false⟩
  | .parkExtentSurface => ⟨"2025 ORS", "446.095(1)",
    "Park street surface and drainage",
    "One surveyed extent. Check statutory exclusions, history, property boundaries, park design and fire access separately.", "determination", 1, false⟩
  | .parkExtentTraffic => ⟨"2025 ORS", "446.095(1)",
    "Park street availability for traffic",
    "One surveyed extent. Check statutory exclusions, history, property boundaries, park design and fire access separately.", "determination", 1, false⟩
  | .parkExtentSpaceWidth => ⟨"2025 ORS", "446.100(1)(c)",
    "Manufactured dwelling space width",
    "One surveyed extent. Check statutory exclusions, history, property boundaries, park design and fire access separately.", "determination", 1, false⟩
  | .parkExtentSpaceLength => ⟨"2025 ORS", "446.100(1)(c)",
    "Manufactured dwelling space length",
    "One surveyed extent. Check statutory exclusions, history, property boundaries, park design and fire access separately.", "determination", 1, false⟩
  | .accessAltFloor => ⟨"2025 OSSC chapter 11", "SAM 17-01 ADA baseline",
    "Accessibility alternate technical baseline",
    "SAM only. Check integrated chapters 11 and 34, independent statutory obligations, project scope and authority decisions.", "determination", 1, false⟩
  | .accessAltEquivalent => ⟨"2025 OSSC chapter 11", "SAM 17-01 equivalent facilitation",
    "Local equivalence determination",
    "SAM only. Check integrated chapters 11 and 34, independent statutory obligations, project scope and authority decisions.", "determination", 1, false⟩
  | .accessAltStatutes => ⟨"2025 OSSC chapter 11", "SAM 17-01 statutory precedence",
    "Statutory duties preserved by the alternate",
    "SAM only. Check integrated chapters 11 and 34, independent statutory obligations, project scope and authority decisions.", "determination", 1, false⟩
  | .accessAltGrounds => ⟨"2025 OSSC chapter 11", "SAM 17-01 alterations and OSSC 202",
    "Grounds for claimed technical infeasibility",
    "SAM only. Check integrated chapters 11 and 34, independent statutory obligations, project scope and authority decisions.", "determination", 1, false⟩
  | .accessAltFeasible => ⟨"2025 OSSC chapter 11", "SAM 17-01 alterations and OSSC 3403.6.7",
    "Maximum technically feasible access in the alteration",
    "SAM only. Check integrated chapters 11 and 34, independent statutory obligations, project scope and authority decisions.", "determination", 1, false⟩
  | .stallSignMain => ⟨"2025 ORS", "447.233(2)(e)-(f)",
    "Accessible stall sign and permit reservation",
    "One newly constructed or restriped stall. Verify designation, access aisle signs, mounting heights, placement, markings, ADA and ongoing maintenance separately.", "determination", 1, false⟩
  | .stallSignVisible => ⟨"2025 ORS", "447.233(2)(e)",
    "Stall sign visibility",
    "One newly constructed or restriped stall. Verify designation, access aisle signs, mounting heights, placement, markings, ADA and ongoing maintenance separately.", "determination", 1, false⟩
  | .stallSignVan => ⟨"2025 ORS", "447.233(2)(e)-(f)",
    "Van parking panel and legend",
    "One newly constructed or restriped stall. Verify designation, access aisle signs, mounting heights, placement, markings, ADA and ongoing maintenance separately.", "determination", 1, false⟩
  | .stallSignBelow => ⟨"2025 ORS", "447.233(2)(e)",
    "Van panel position below the primary sign",
    "One newly constructed or restriped stall. Verify designation, access aisle signs, mounting heights, placement, markings, ADA and ongoing maintenance separately.", "determination", 1, false⟩
  | .stallSignChair => ⟨"2025 ORS", "447.233(2)(e)-(f)",
    "Wheelchair reservation panel and legend",
    "One newly constructed or restriped stall. Verify designation, access aisle signs, mounting heights, placement, markings, ADA and ongoing maintenance separately.", "determination", 1, false⟩
  | .stallSignReflective => ⟨"2025 ORS", "447.233(2)(f)",
    "Stall sign retroreflectivity under OTC section 3",
    "One newly constructed or restriped stall. Verify designation, access aisle signs, mounting heights, placement, markings, ADA and ongoing maintenance separately.", "determination", 1, false⟩
  | .stallSignPost => ⟨"2025 ORS", "447.233(2)(f)",
    "Common post for multiple stall signs under OTC section 4",
    "One newly constructed or restriped stall. Verify designation, access aisle signs, mounting heights, placement, markings, ADA and ongoing maintenance separately.", "determination", 1, false⟩
  | .homeExhaustCapacity => ⟨"2023 ORSC", "Table M1505.5",
    "Residential local exhaust capacity",
    "One local exhaust fan. Check new residential scope, ductless and remote exceptions, termination, energy certification and whole-house duties separately.", "determination", 1, false⟩
  | .homeExhaustRating => ⟨"2023 ORSC", "M1505.5",
    "Source-specific residential exhaust rating",
    "One local exhaust fan. Check new residential scope, ductless and remote exceptions, termination, energy certification and whole-house duties separately.", "determination", 1, false⟩
  | .homeExhaustPressure => ⟨"2023 ORSC", "Table M1505.5",
    "Intermittent bath or spa rating pressure",
    "One local exhaust fan. Check new residential scope, ductless and remote exceptions, termination, energy certification and whole-house duties separately.", "determination", 1, false⟩
  | .homeExhaustSound => ⟨"2023 ORSC", "M1505.5.1.1 and M1505.5.1.2 and M1505.5.1.3",
    "Bath or spa fan sound rating",
    "One local exhaust fan. Check new residential scope, ductless and remote exceptions, termination, energy certification and whole-house duties separately.", "determination", 1, false⟩
  | .homeExhaustAutomatic => ⟨"2023 ORSC", "M1505.6",
    "Automatic sanitary exhaust controls",
    "One local exhaust fan. Check new residential scope, ductless and remote exceptions, termination, energy certification and whole-house duties separately.", "determination", 1, false⟩
  | .homeExhaustOutdoors => ⟨"2023 ORSC", "M1505.2",
    "Direct outdoor exhaust discharge",
    "One local exhaust fan. Check new residential scope, ductless and remote exceptions, termination, energy certification and whole-house duties separately.", "determination", 1, false⟩
  | .homeExhaustCirculation => ⟨"2023 ORSC", "M1505.2",
    "Sanitary exhaust isolation",
    "One local exhaust fan. Check new residential scope, ductless and remote exceptions, termination, energy certification and whole-house duties separately.", "determination", 1, false⟩
  | .homeAirBalance => ⟨"2023 ORSC", "M1505.4.1",
    "Simultaneous balanced ventilation",
    "2023 ORSC new dwelling only. Verify bedroom and area basis, measured supply, any table inputs, schedules and Chapter 11 requirements.", "determination", 1, false⟩
  | .homeAirControls => ⟨"2023 ORSC", "M1505.4.2",
    "Whole-house ventilation control access and function",
    "2023 ORSC new dwelling only. Verify bedroom and area basis, measured supply, any table inputs, schedules and Chapter 11 requirements.", "determination", 1, false⟩
  | .homeAirDistribution => ⟨"2023 ORSC", "M1505.4.3",
    "Duct coverage for claimed ventilation credit",
    "2023 ORSC new dwelling only. Verify bedroom and area basis, measured supply, any table inputs, schedules and Chapter 11 requirements.", "determination", 1, false⟩
  | .homeAirRuntime => ⟨"2023 ORSC", "M1505.4.3",
    "Intermittent ventilation minimum operating time",
    "2023 ORSC new dwelling only. Verify bedroom and area basis, measured supply, any table inputs, schedules and Chapter 11 requirements.", "determination", 1, false⟩
  | .homeAirRate => ⟨"2023 ORSC", "M1505.4.3",
    "Adjusted whole-house outdoor supply rate",
    "2023 ORSC new dwelling only. Verify bedroom and area basis, measured supply, any table inputs, schedules and Chapter 11 requirements.", "determination", 1, false⟩
  | .wiringMvGap => ⟨"2026 OESC", "315.40",
    "MV support spacing",
    "One straight run and a confirmed wiring classification. Verify base exceptions, fittings, support suitability, loading and installation damage separately.", "determination", 1, false⟩
  | .wiringMvEnd => ⟨"2026 OESC", "315.40",
    "MV termination fastening distance",
    "One straight run and a confirmed wiring classification. Verify base exceptions, fittings, support suitability, loading and installation damage separately.", "determination", 1, false⟩
  | .wiringMiGap => ⟨"2026 OESC", "332.30",
    "MI support spacing",
    "One straight run and a confirmed wiring classification. Verify base exceptions, fittings, support suitability, loading and installation damage separately.", "determination", 1, false⟩
  | .wiringNmGap => ⟨"2026 OESC", "334.30",
    "NM support spacing",
    "One straight run and a confirmed wiring classification. Verify base exceptions, fittings, support suitability, loading and installation damage separately.", "determination", 1, false⟩
  | .wiringNmEntry => ⟨"2026 OESC", "334.30",
    "NM support position at enclosure entries",
    "One straight run and a confirmed wiring classification. Verify base exceptions, fittings, support suitability, loading and installation damage separately.", "determination", 1, false⟩
  | .wiringNmLength => ⟨"2026 OESC", "334.30",
    "NM cable length from entry to nearest support",
    "One straight run and a confirmed wiring classification. Verify base exceptions, fittings, support suitability, loading and installation damage separately.", "determination", 1, false⟩
  | .wiringNmEdge => ⟨"2026 OESC", "334.30",
    "NM flat cable staple orientation",
    "One straight run and a confirmed wiring classification. Verify base exceptions, fittings, support suitability, loading and installation damage separately.", "determination", 1, false⟩
  | .wiringFmcGap => ⟨"2026 OESC", "348.30(A)",
    "FMC support spacing",
    "One straight run and a confirmed wiring classification. Verify base exceptions, fittings, support suitability, loading and installation damage separately.", "determination", 1, false⟩
  | .wiringFmcEnd => ⟨"2026 OESC", "348.30(A)",
    "FMC termination fastening distance",
    "One straight run and a confirmed wiring classification. Verify base exceptions, fittings, support suitability, loading and installation damage separately.", "determination", 1, false⟩
  | .wiringLfmcGap => ⟨"2026 OESC", "350.30(A)",
    "LFMC support spacing",
    "One straight run and a confirmed wiring classification. Verify base exceptions, fittings, support suitability, loading and installation damage separately.", "determination", 1, false⟩
  | .wiringLfmcEnd => ⟨"2026 OESC", "350.30(A)",
    "LFMC termination fastening distance",
    "One straight run and a confirmed wiring classification. Verify base exceptions, fittings, support suitability, loading and installation damage separately.", "determination", 1, false⟩
  | .wiringEntGap => ⟨"2026 OESC", "362.30(A)",
    "ENT support spacing",
    "One straight run and a confirmed wiring classification. Verify base exceptions, fittings, support suitability, loading and installation damage separately.", "determination", 1, false⟩
  | .wiringEntEnd => ⟨"2026 OESC", "362.30(A)",
    "ENT termination fastening distance",
    "One straight run and a confirmed wiring classification. Verify base exceptions, fittings, support suitability, loading and installation damage separately.", "determination", 1, false⟩
  | .ofcPathCeiling => ⟨"2025 OFC", "1003.2",
    "Egress ceiling height",
    "Verify authority and building code coordination, special locations, door hardware, barriers, horizontal and post projections and the complete egress route.", "determination", 1, false⟩
  | .ofcPathHeadroom => ⟨"2025 OFC", "1003.3.1",
    "Clearance under projections",
    "Verify authority and building code coordination, special locations, door hardware, barriers, horizontal and post projections and the complete egress route.", "determination", 1, false⟩
  | .ofcPathReduced => ⟨"2025 OFC", "1003.3.1",
    "Ceiling area under projections",
    "Verify authority and building code coordination, special locations, door hardware, barriers, horizontal and post projections and the complete egress route.", "determination", 1, false⟩
  | .ofcPathBarrier => ⟨"2025 OFC", "1003.3.1",
    "Barrier at low headroom",
    "Verify authority and building code coordination, special locations, door hardware, barriers, horizontal and post projections and the complete egress route.", "determination", 1, false⟩
  | .ofcPathBarrierEdge => ⟨"2025 OFC", "1003.3.1",
    "Low barrier leading edge",
    "Verify authority and building code coordination, special locations, door hardware, barriers, horizontal and post projections and the complete egress route.", "determination", 1, false⟩
  | .ofcPathAccessible => ⟨"2025 OFC", "1003.3.4",
    "Accessible route at projections",
    "Verify authority and building code coordination, special locations, door hardware, barriers, horizontal and post projections and the complete egress route.", "determination", 1, false⟩
  | .ofcPathSurface => ⟨"2025 OFC", "1003.4",
    "Egress slip resistance",
    "Verify authority and building code coordination, special locations, door hardware, barriers, horizontal and post projections and the complete egress route.", "determination", 1, false⟩
  | .ofcPathAttachment => ⟨"2025 OFC", "1003.4",
    "Egress surface attachment",
    "Verify authority and building code coordination, special locations, door hardware, barriers, horizontal and post projections and the complete egress route.", "determination", 1, false⟩
  | .ofcPathUninterrupted => ⟨"2025 OFC", "1003.6",
    "Uninterrupted travel",
    "Verify authority and building code coordination, special locations, door hardware, barriers, horizontal and post projections and the complete egress route.", "determination", 1, false⟩
  | .ofcPathCapacity => ⟨"2025 OFC", "1003.6",
    "Required width and capacity along the path",
    "Verify authority and building code coordination, special locations, door hardware, barriers, horizontal and post projections and the complete egress route.", "determination", 1, false⟩
  | .ofcPathConveyance => ⟨"2025 OFC", "1003.7",
    "Independent required egress",
    "Verify authority and building code coordination, special locations, door hardware, barriers, horizontal and post projections and the complete egress route.", "determination", 1, false⟩
  | .ofcWidthComponent => ⟨"2025 OFC", "1005.2",
    "Independent component width minimum",
    "Verify design load allocation, governing width basis, referenced components, assembly exceptions, protection systems, convergence and the complete path.", "determination", 1, false⟩
  | .ofcWidthStair => ⟨"2025 OFC", "1005.3.1",
    "Stairway capacity by story",
    "Verify design load allocation, governing width basis, referenced components, assembly exceptions, protection systems, convergence and the complete path.", "determination", 1, false⟩
  | .ofcWidthOther => ⟨"2025 OFC", "1005.3.2",
    "Other component capacity",
    "Verify design load allocation, governing width basis, referenced components, assembly exceptions, protection systems, convergence and the complete path.", "determination", 1, false⟩
  | .ofcWidthContinuity => ⟨"2025 OFC", "1005.4",
    "Capacity through the public way connection",
    "Verify design load allocation, governing width basis, referenced components, assembly exceptions, protection systems, convergence and the complete path.", "determination", 1, false⟩
  | .ofcLoadMinimum => ⟨"2025 OFC", "1004.5",
    "Single function occupant load floor",
    "Verify function and area basis, factor, seating, approved changes, cumulative loads, local authority and all other requirements at the proposed load.", "determination", 1, false⟩
  | .ofcLoadIncrease => ⟨"2025 OFC", "1004.5.1",
    "Increased load density",
    "Verify function and area basis, factor, seating, approved changes, cumulative loads, local authority and all other requirements at the proposed load.", "determination", 1, false⟩
  | .ofcLoadDiagram => ⟨"2025 OFC", "1004.5.1",
    "Officially required increase diagram",
    "Verify function and area basis, factor, seating, approved changes, cumulative loads, local authority and all other requirements at the proposed load.", "determination", 1, false⟩
  | .ofcLoadPosting => ⟨"2025 OFC", "1004.9",
    "Assembly load posting",
    "Verify function and area basis, factor, seating, approved changes, cumulative loads, local authority and all other requirements at the proposed load.", "determination", 1, false⟩
  | .ofcLoadSign => ⟨"2025 OFC", "1004.9",
    "Assembly load sign quality",
    "Verify function and area basis, factor, seating, approved changes, cumulative loads, local authority and all other requirements at the proposed load.", "determination", 1, false⟩
  | .osscClaimTenantLoad => ⟨"2025 OSSC", "303.1.1",
    "Small assembly tenant occupant load",
    "Verify the use, load and scope of this claim, competing classifications, alternative grounds, exceptions and special hazards separately.", "determination", 1, false⟩
  | .osscClaimRoomLoad => ⟨"2025 OSSC", "303.1.2(1)",
    "Accessory assembly room occupant load",
    "Verify the use, load and scope of this claim, competing classifications, alternative grounds, exceptions and special hazards separately.", "determination", 1, false⟩
  | .osscClaimRoomArea => ⟨"2025 OSSC", "303.1.2(2)",
    "Accessory assembly room area",
    "Verify the use, load and scope of this claim, competing classifications, alternative grounds, exceptions and special hazards separately.", "determination", 1, false⟩
  | .osscClaimWorshipLoad => ⟨"2025 OSSC", "303.1.4",
    "Accessory religious room occupant load",
    "Verify the use, load and scope of this claim, competing classifications, alternative grounds, exceptions and special hazards separately.", "determination", 1, false⟩
  | .osscClaimKitchenBusiness => ⟨"2025 OSSC", "304.1",
    "Standalone kitchen area as business",
    "Verify the use, load and scope of this claim, competing classifications, alternative grounds, exceptions and special hazards separately.", "determination", 1, false⟩
  | .osscClaimLockupLoad => ⟨"2025 OSSC", "304.5(4)",
    "Lockup holding cell combined load",
    "Verify the use, load and scope of this claim, competing classifications, alternative grounds, exceptions and special hazards separately.", "determination", 1, false⟩
  | .osscClaimEducationCount => ⟨"2025 OSSC", "305.1",
    "Educational use person count",
    "Verify the use, load and scope of this claim, competing classifications, alternative grounds, exceptions and special hazards separately.", "determination", 1, false⟩
  | .osscClaimWorshipEducation => ⟨"2025 OSSC", "305.1.1",
    "Religious educational room occupant load",
    "Verify the use, load and scope of this claim, competing classifications, alternative grounds, exceptions and special hazards separately.", "determination", 1, false⟩
  | .osscClaimDayCareCount => ⟨"2025 OSSC", "305.2",
    "Educational day care child count",
    "Verify the use, load and scope of this claim, competing classifications, alternative grounds, exceptions and special hazards separately.", "determination", 1, false⟩
  | .osscClaimDayCareSmall => ⟨"2025 OSSC", "305.2.2",
    "Small day care child count",
    "Verify the use, load and scope of this claim, competing classifications, alternative grounds, exceptions and special hazards separately.", "determination", 1, false⟩
  | .osscClaimKitchenFactory => ⟨"2025 OSSC", "306.2",
    "Standalone kitchen area as factory",
    "Verify the use, load and scope of this claim, competing classifications, alternative grounds, exceptions and special hazards separately.", "determination", 1, false⟩
  | .osscClaimBeverageModerate => ⟨"2025 OSSC", "306.2",
    "Beverage alcohol content as moderate hazard",
    "Verify the use, load and scope of this claim, competing classifications, alternative grounds, exceptions and special hazards separately.", "determination", 1, false⟩
  | .osscClaimBeverageLow => ⟨"2025 OSSC", "306.3",
    "Beverage alcohol content as low hazard",
    "Verify the use, load and scope of this claim, competing classifications, alternative grounds, exceptions and special hazards separately.", "determination", 1, false⟩
  | .ofcProjectionPost => ⟨"2025 OFC", "1003.3.2",
    "Post mounted object overhang",
    "Confirm the projection configuration, governing unit basis, lowest edge, maximum reach, applicable handrail exceptions and all accessible route conditions.", "determination", 1, false⟩
  | .ofcProjectionBetween => ⟨"2025 OFC", "1003.3.2",
    "Suspended object height between posts",
    "Confirm the projection configuration, governing unit basis, lowest edge, maximum reach, applicable handrail exceptions and all accessible route conditions.", "determination", 1, false⟩
  | .ofcProjectionHorizontal => ⟨"2025 OFC", "1003.3.3",
    "Horizontal intrusion into circulation",
    "Confirm the projection configuration, governing unit basis, lowest edge, maximum reach, applicable handrail exceptions and all accessible route conditions.", "determination", 1, false⟩
  | .ofcProjectionRail => ⟨"2025 OFC", "1003.3.3",
    "Handrail reach from a wall or guard",
    "Confirm the projection configuration, governing unit basis, lowest edge, maximum reach, applicable handrail exceptions and all accessible route conditions.", "determination", 1, false⟩
  | .simpleEnvelopeStories => ⟨"2025 OEESC", "Form simplified envelope base item 2",
    "Envelope worksheet story limit",
    "Confirm the selected method, exceptions, area definitions, all other checklist conditions, credits and the adopted standard separately.", "determination", 1, false⟩
  | .simpleEnvelopeGross => ⟨"2025 OEESC", "Form simplified envelope base item 3",
    "Envelope worksheet gross area",
    "Confirm the selected method, exceptions, area definitions, all other checklist conditions, credits and the adopted standard separately.", "determination", 1, false⟩
  | .simpleEnvelopeCurb => ⟨"2025 OEESC", "Form simplified envelope 5.5.3.1.2",
    "Minimum roof and skylight curb insulation",
    "Confirm the selected method, exceptions, area definitions, all other checklist conditions, credits and the adopted standard separately.", "determination", 1, false⟩
  | .simpleEnvelopeWindow => ⟨"2025 OEESC", "Form simplified envelope 5.5.4.2.1",
    "Vertical fenestration share",
    "Confirm the selected method, exceptions, area definitions, all other checklist conditions, credits and the adopted standard separately.", "determination", 1, false⟩
  | .simpleEnvelopeSky => ⟨"2025 OEESC", "Form simplified envelope 5.5.4.2.2 and 5.5.4.2.3",
    "Skylight area share",
    "Confirm the selected method, exceptions, area definitions, all other checklist conditions, credits and the adopted standard separately.", "determination", 1, false⟩
  | .simpleHvacStories => ⟨"2025 OEESC", "Form simplified HVAC base item 1",
    "HVAC worksheet story limit",
    "Confirm the selected method, exceptions, area definitions, all other checklist conditions, credits and the adopted standard separately.", "determination", 1, false⟩
  | .simpleHvacGross => ⟨"2025 OEESC", "Form simplified HVAC base item 2",
    "HVAC worksheet gross area",
    "Confirm the selected method, exceptions, area definitions, all other checklist conditions, credits and the adopted standard separately.", "determination", 1, false⟩
  | .simpleLightingGross => ⟨"2025 OEESC", "Form simplified lighting base item 2",
    "Lighting worksheet gross area",
    "Confirm the selected method, exceptions, area definitions, all other checklist conditions, credits and the adopted standard separately.", "determination", 1, false⟩
  | .simpleLightingUse => ⟨"2025 OEESC", "Form simplified lighting base item 1",
    "Lighting worksheet qualifying use share",
    "Confirm the selected method, exceptions, area definitions, all other checklist conditions, credits and the adopted standard separately.", "determination", 1, false⟩
  | .simpleSystemZone => ⟨"2025 OEESC", "Form simplified HVAC 6.3.2 served zones",
    "Single zone HVAC service",
    "Verify checklist eligibility, capacity ratings, applicability, control sequences, exceptions and the remaining HVAC and credit requirements.", "determination", 1, false⟩
  | .simpleSystemThermostat => ⟨"2025 OEESC", "Form simplified HVAC 6.3.2 thermostat",
    "HVAC changeover control",
    "Verify checklist eligibility, capacity ratings, applicability, control sequences, exceptions and the remaining HVAC and credit requirements.", "determination", 1, false⟩
  | .simpleSystemHumidity => ⟨"2025 OEESC", "Form simplified HVAC 6.3.2 humidity",
    "Humidity control heat source",
    "Verify checklist eligibility, capacity ratings, applicability, control sequences, exceptions and the remaining HVAC and credit requirements.", "determination", 1, false⟩
  | .simpleSystemSetback => ⟨"2025 OEESC", "Form simplified HVAC 6.3.2 nonresidential capacity",
    "Nonresidential off-hours controls",
    "Verify checklist eligibility, capacity ratings, applicability, control sequences, exceptions and the remaining HVAC and credit requirements.", "determination", 1, false⟩
  | .simpleSystemOptimum => ⟨"2025 OEESC", "Form simplified HVAC 6.3.2 supply capacity",
    "Supply airflow and optimum start",
    "Verify checklist eligibility, capacity ratings, applicability, control sequences, exceptions and the remaining HVAC and credit requirements.", "determination", 1, false⟩
  | .simpleSystemBalance => ⟨"2025 OEESC", "Form simplified HVAC 6.3.2 air balancing",
    "Ducted air balancing specification",
    "Verify checklist eligibility, capacity ratings, applicability, control sequences, exceptions and the remaining HVAC and credit requirements.", "determination", 1, false⟩
  | .simpleSystemInterlock => ⟨"2025 OEESC", "Form simplified HVAC 6.3.2 thermostat interlock",
    "Separate heating and cooling control interlock",
    "Verify checklist eligibility, capacity ratings, applicability, control sequences, exceptions and the remaining HVAC and credit requirements.", "determination", 1, false⟩
  | .simpleSystemSupplemental => ⟨"2025 OEESC", "Form simplified HVAC 6.3.2 auxiliary resistance",
    "Heat pump auxiliary lockout",
    "Verify checklist eligibility, capacity ratings, applicability, control sequences, exceptions and the remaining HVAC and credit requirements.", "determination", 1, false⟩
  | .simpleSystemOutdoor => ⟨"2025 OEESC", "Form simplified HVAC 6.3.2 multistage control",
    "Auxiliary stage and outdoor thermostat",
    "Verify checklist eligibility, capacity ratings, applicability, control sequences, exceptions and the remaining HVAC and credit requirements.", "determination", 1, false⟩
  | .worksheetLightInterior => ⟨"2025 OEESC", "Form simplified lighting Part I interior",
    "Single-use building interior lighting power density",
    "Confirm single-use floor area, complete connected power, control schedules, method eligibility, Oregon amendments and other applicable requirements.", "determination", 1, false⟩
  | .roomLightOfficeShutoff => ⟨"2025 OEESC", "Form simplified lighting Part IIA space shutoff",
    "Office building space shutoff",
    "New simplified building with reviewed lighting zones and control sequences. Verify eligibility, commissioned operation and other measures separately.", "determination", 1, false⟩
  | .roomLightOfficeManual => ⟨"2025 OEESC", "Form simplified lighting Part IIA manual control",
    "Office building manual control",
    "New simplified building with reviewed lighting zones and control sequences. Verify eligibility, commissioned operation and other measures separately.", "determination", 1, false⟩
  | .roomLightOfficeSensor => ⟨"2025 OEESC", "Form simplified lighting Part IIA occupant sensing",
    "Office building occupant sensing",
    "New simplified building with reviewed lighting zones and control sequences. Verify eligibility, commissioned operation and other measures separately.", "determination", 1, false⟩
  | .roomLightOfficeTravel => ⟨"2025 OEESC", "Form simplified lighting Part IIA circulation lighting",
    "Office building circulation lighting",
    "New simplified building with reviewed lighting zones and control sequences. Verify eligibility, commissioned operation and other measures separately.", "determination", 1, false⟩
  | .roomLightOfficeGarage => ⟨"2025 OEESC", "Form simplified lighting Part IIA covered garage controls",
    "Office building covered garage controls",
    "New simplified building with reviewed lighting zones and control sequences. Verify eligibility, commissioned operation and other measures separately.", "determination", 1, false⟩
  | .roomLightRetailShutoff => ⟨"2025 OEESC", "Form simplified lighting Part IIB space shutoff",
    "Retail building space shutoff",
    "New simplified building with reviewed lighting zones and control sequences. Verify eligibility, commissioned operation and other measures separately.", "determination", 1, false⟩
  | .roomLightRetailSales => ⟨"2025 OEESC", "Form simplified lighting Part IIB sales lighting",
    "Retail building sales lighting",
    "New simplified building with reviewed lighting zones and control sequences. Verify eligibility, commissioned operation and other measures separately.", "determination", 1, false⟩
  | .roomLightRetailSensor => ⟨"2025 OEESC", "Form simplified lighting Part IIB occupant sensing",
    "Retail building occupant sensing",
    "New simplified building with reviewed lighting zones and control sequences. Verify eligibility, commissioned operation and other measures separately.", "determination", 1, false⟩
  | .roomLightRetailDaylight => ⟨"2025 OEESC", "Form simplified lighting Part IIB retail daylight controls",
    "Retail building retail daylight controls",
    "New simplified building with reviewed lighting zones and control sequences. Verify eligibility, commissioned operation and other measures separately.", "determination", 1, false⟩
  | .roomLightRetailTravel => ⟨"2025 OEESC", "Form simplified lighting Part IIB circulation lighting",
    "Retail building circulation lighting",
    "New simplified building with reviewed lighting zones and control sequences. Verify eligibility, commissioned operation and other measures separately.", "determination", 1, false⟩
  | .roomLightRetailGarage => ⟨"2025 OEESC", "Form simplified lighting Part IIB covered garage controls",
    "Retail building covered garage controls",
    "New simplified building with reviewed lighting zones and control sequences. Verify eligibility, commissioned operation and other measures separately.", "determination", 1, false⟩
  | .roomLightSchoolShutoff => ⟨"2025 OEESC", "Form simplified lighting Part IIC space shutoff",
    "School building space shutoff",
    "New simplified building with reviewed lighting zones and control sequences. Verify eligibility, commissioned operation and other measures separately.", "determination", 1, false⟩
  | .roomLightSchoolSensor => ⟨"2025 OEESC", "Form simplified lighting Part IIC occupant sensing",
    "School building occupant sensing",
    "New simplified building with reviewed lighting zones and control sequences. Verify eligibility, commissioned operation and other measures separately.", "determination", 1, false⟩
  | .roomLightSchoolTravel => ⟨"2025 OEESC", "Form simplified lighting Part IIC circulation lighting",
    "School building circulation lighting",
    "New simplified building with reviewed lighting zones and control sequences. Verify eligibility, commissioned operation and other measures separately.", "determination", 1, false⟩
  | .roomLightSchoolGarage => ⟨"2025 OEESC", "Form simplified lighting Part IIC covered garage controls",
    "School building covered garage controls",
    "New simplified building with reviewed lighting zones and control sequences. Verify eligibility, commissioned operation and other measures separately.", "determination", 1, false⟩
  | .exteriorLightPower => ⟨"2025 OEESC", "Form simplified lighting Part IID power",
    "Exterior zone power density",
    "One reviewed exterior zone under the simplified method. Verify eligibility, base allowance, transfers and actual control operation separately.", "determination", 1, false⟩
  | .exteriorLightDaylight => ⟨"2025 OEESC", "Form simplified lighting Part IID daylight",
    "Exterior daylight shutoff",
    "One reviewed exterior zone under the simplified method. Verify eligibility, base allowance, transfers and actual control operation separately.", "determination", 1, false⟩
  | .exteriorLightNonoperating => ⟨"2025 OEESC", "Form simplified lighting Part IID nonoperating",
    "After-hours exterior lighting",
    "One reviewed exterior zone under the simplified method. Verify eligibility, base allowance, transfers and actual control operation separately.", "determination", 1, false⟩
  | .exteriorLightParkingMotion => ⟨"2025 OEESC", "Form simplified lighting Part IID parking",
    "Parking lighting inactivity controls",
    "One reviewed exterior zone under the simplified method. Verify eligibility, base allowance, transfers and actual control operation separately.", "determination", 1, false⟩
  | .dryerLouverPlacement => ⟨"2025 OMSC", "Portland BOD 19-08 A (OMSC 504)",
    "Portland dryer louver louver plane and vent recess",
    "Portland louver alternative only. Confirm this determination applies to the permit and verify other mechanical requirements and appeal decisions independently.", "determination", 1, false⟩
  | .dryerLouverFins => ⟨"2025 OMSC", "Portland BOD 19-08 B (OMSC 504)",
    "Portland dryer louver fin gap and inclination",
    "Portland louver alternative only. Confirm this determination applies to the permit and verify other mechanical requirements and appeal decisions independently.", "determination", 1, false⟩
  | .dryerLouverDamper => ⟨"2025 OMSC", "Portland BOD 19-08 C (OMSC 504)",
    "Portland dryer louver backdraft protection",
    "Portland louver alternative only. Confirm this determination applies to the permit and verify other mechanical requirements and appeal decisions independently.", "determination", 1, false⟩
  | .dryerLouverSeparation => ⟨"2025 OMSC", "Portland BOD 19-08 D (OMSC 504)",
    "Portland dryer louver adjacent vent separation",
    "Portland louver alternative only. Confirm this determination applies to the permit and verify other mechanical requirements and appeal decisions independently.", "determination", 1, false⟩
  | .dryerLouverCleaning => ⟨"2025 OMSC", "Portland BOD 19-08 E (OMSC 504)",
    "Portland dryer louver cleanout access and documentation",
    "Portland louver alternative only. Confirm this determination applies to the permit and verify other mechanical requirements and appeal decisions independently.", "determination", 1, false⟩
  | .dryerLouverScreening => ⟨"2025 OMSC", "Portland BOD 19-08 F (OMSC 504)",
    "Portland dryer louver additional outlet screening",
    "Portland louver alternative only. Confirm this determination applies to the permit and verify other mechanical requirements and appeal decisions independently.", "determination", 1, false⟩
  | .stallHeadProjection => ⟨"2025 OSSC", "Portland BOD 06-01 1",
    "Stall head projection",
    "Portland alternative only. Verify applicability to the permit, independent code requirements and any appeal or alternate design.", "determination", 1, false⟩
  | .stallHeadClearance => ⟨"2025 OSSC", "Portland BOD 06-01 2",
    "Stall head floor clearance",
    "Portland alternative only. Verify applicability to the permit, independent code requirements and any appeal or alternate design.", "determination", 1, false⟩
  | .stallHeadMaterial => ⟨"2025 OSSC", "Portland BOD 06-01 3",
    "Stall head fire protection",
    "Portland alternative only. Verify applicability to the permit, independent code requirements and any appeal or alternate design.", "determination", 1, false⟩
  | .stallHeadVan => ⟨"2025 OSSC", "Portland BOD 06-01 4",
    "Van parking exclusion",
    "Portland alternative only. Verify applicability to the permit, independent code requirements and any appeal or alternate design.", "determination", 1, false⟩
  | .stallHeadCirculation => ⟨"2025 OSSC", "Portland BOD 06-01 5",
    "Garage circulation exclusion",
    "Portland alternative only. Verify applicability to the permit, independent code requirements and any appeal or alternate design.", "determination", 1, false⟩
  | .stallHeadImpact => ⟨"2025 OSSC", "Portland BOD 06-01 6",
    "Vehicle protection for pipes and ducts",
    "Portland alternative only. Verify applicability to the permit, independent code requirements and any appeal or alternate design.", "determination", 1, false⟩
  | .serviceBarrierRating => ⟨"2026 OESC", "Portland BOD 97-01 Article 230 barrier rating",
    "Portland service separation fire rating",
    "Portland alternative only. Verify applicability to the permit, independent code requirements and any appeal or alternate design.", "determination", 1, false⟩
  | .serviceBarrierContinuity => ⟨"2026 OESC", "Portland BOD 97-01 Article 230 vertical continuity",
    "Portland service separation continuity",
    "Portland alternative only. Verify applicability to the permit, independent code requirements and any appeal or alternate design.", "determination", 1, false⟩
  | .commercialAAVJustification => ⟨"2026 OPSC", "Portland BOD 19-09 1",
    "Portland commercial vent alternative justification",
    "Portland alternative only. Verify applicability to the permit, independent code requirements and any appeal or alternate design.", "determination", 1, false⟩
  | .commercialAAVListing => ⟨"2026 OPSC", "Portland BOD 19-09 2",
    "Portland commercial valve listing",
    "Portland alternative only. Verify applicability to the permit, independent code requirements and any appeal or alternate design.", "determination", 1, false⟩
  | .commercialAAVStandards => ⟨"2026 OPSC", "Portland BOD 19-09 3 and 4",
    "Portland commercial valve standards evidence",
    "Portland alternative only. Verify applicability to the permit, independent code requirements and any appeal or alternate design.", "determination", 1, false⟩
  | .commercialAAVInstallation => ⟨"2026 OPSC", "Portland BOD 19-09 5",
    "Portland commercial valve service and location",
    "Portland alternative only. Verify applicability to the permit, independent code requirements and any appeal or alternate design.", "determination", 1, false⟩
  | .homeAAVWorkmanship => ⟨"2026 OPSC", "SAM 07-01 item 1–2",
    "Residential valve installation record",
    "Residential SAM 07-01 only. Confirm eligibility, permit scope, all other OPSC requirements and manufacturer instructions separately.", "determination", 1, false⟩
  | .homeAAVGrouping => ⟨"2026 OPSC", "SAM 07-01 item 3",
    "Residential valve fixture group",
    "Residential SAM 07-01 only. Confirm eligibility, permit scope, all other OPSC requirements and manufacturer instructions separately.", "determination", 1, false⟩
  | .homeAAVRating => ⟨"2026 OPSC", "SAM 07-01 item 4",
    "Residential valve vent sizing",
    "Residential SAM 07-01 only. Confirm eligibility, permit scope, all other OPSC requirements and manufacturer instructions separately.", "determination", 1, false⟩
  | .homeAAVElevation => ⟨"2026 OPSC", "SAM 07-01 item 5",
    "Residential valve drain clearance",
    "Residential SAM 07-01 only. Confirm eligibility, permit scope, all other OPSC requirements and manufacturer instructions separately.", "determination", 1, false⟩
  | .homeAAVConnection => ⟨"2026 OPSC", "SAM 07-01 item 6",
    "Residential valve developed length",
    "Residential SAM 07-01 only. Confirm eligibility, permit scope, all other OPSC requirements and manufacturer instructions separately.", "determination", 1, false⟩
  | .homeAAVAccess => ⟨"2026 OPSC", "SAM 07-01 item 7",
    "Residential valve service access and air entry",
    "Residential SAM 07-01 only. Confirm eligibility, permit scope, all other OPSC requirements and manufacturer instructions separately.", "determination", 1, false⟩
  | .homeAAVStack => ⟨"2026 OPSC", "SAM 07-01 item 8",
    "Residential valve system stack vent",
    "Residential SAM 07-01 only. Confirm eligibility, permit scope, all other OPSC requirements and manufacturer instructions separately.", "determination", 1, false⟩
  | .homeAAVProhibited => ⟨"2026 OPSC", "SAM 07-01 item 9",
    "Residential valve service and location",
    "Residential SAM 07-01 only. Confirm eligibility, permit scope, all other OPSC requirements and manufacturer instructions separately.", "determination", 1, false⟩
  | .homeAAVStandards => ⟨"2026 OPSC", "SAM 07-01 item 10",
    "Residential valve standards evidence",
    "Residential SAM 07-01 only. Confirm eligibility, permit scope, all other OPSC requirements and manufacturer instructions separately.", "determination", 1, false⟩
  | .thermostat23Smart => ⟨"2023 ORSC", "SAM 24-02 N1105.4.1.2",
    "Residential smart thermostat and manufacturer alternative",
    "New construction only. Confirm the section reference, permit edition, SI capacity basis and any required approval independently.", "determination", 1, false⟩
  | .grayMarkDurability => ⟨"2026 OPSC", "SAM 08-02 / 08-04 item 17",
    "Commercial graywater marking quality",
    "One marked pipe run in an eligible graywater installation. Confirm the system scope, actual identification and complete end coverage separately.", "determination", 1, false⟩
  | .grayMarkIdentification => ⟨"2026 OPSC", "SAM 08-02 / 08-04 item 18",
    "Graywater piping identification",
    "One marked pipe run in an eligible graywater installation. Confirm the system scope, actual identification and complete end coverage separately.", "determination", 1, false⟩
  | .grayMarkInterval => ⟨"2026 OPSC", "SAM 08-02 / 08-04 item 19",
    "Graywater marking interval",
    "One marked pipe run in an eligible graywater installation. Confirm the system scope, actual identification and complete end coverage separately.", "determination", 1, false⟩
  | .grayWaterIsolation => ⟨"2026 OPSC", "SAM 08-02 / 08-04 scope",
    "Graywater sources and potable separation",
    "Single graywater holding tank with reviewed system evidence. Confirm occupancy and flushing use. Alternate materials and collection or distribution systems require review.", "determination", 1, false⟩
  | .grayWaterListing => ⟨"2026 OPSC", "SAM 08-02 / 08-04 items 1–3",
    "Graywater system and component listing",
    "Single graywater holding tank with reviewed system evidence. Confirm occupancy and flushing use. Alternate materials and collection or distribution systems require review.", "determination", 1, false⟩
  | .grayWaterDischarge => ⟨"2026 OPSC", "SAM 08-02 / 08-04 item 4",
    "Graywater exterior discharge",
    "Single graywater holding tank with reviewed system evidence. Confirm occupancy and flushing use. Alternate materials and collection or distribution systems require review.", "determination", 1, false⟩
  | .grayWaterInstallation => ⟨"2026 OPSC", "SAM 08-02 / 08-04 items 5–6",
    "Graywater installation and identification",
    "Single graywater holding tank with reviewed system evidence. Confirm occupancy and flushing use. Alternate materials and collection or distribution systems require review.", "determination", 1, false⟩
  | .grayWaterTesting => ⟨"2026 OPSC", "SAM 08-02 / 08-04 item 7",
    "Graywater flow and leak testing",
    "Single graywater holding tank with reviewed system evidence. Confirm occupancy and flushing use. Alternate materials and collection or distribution systems require review.", "determination", 1, false⟩
  | .grayWaterAnchoring => ⟨"2026 OPSC", "SAM 08-02 / 08-04 item 8",
    "Holding tank restraint and inspection",
    "Single graywater holding tank with reviewed system evidence. Confirm occupancy and flushing use. Alternate materials and collection or distribution systems require review.", "determination", 1, false⟩
  | .grayWaterAccess => ⟨"2026 OPSC", "SAM 08-02 / 08-04 item 9",
    "Holding tank venting and inspection opening",
    "Single graywater holding tank with reviewed system evidence. Confirm occupancy and flushing use. Alternate materials and collection or distribution systems require review.", "determination", 1, false⟩
  | .grayWaterSignage => ⟨"2026 OPSC", "SAM 08-02 / 08-04 item 10",
    "Holding tank capacity and identification",
    "Single graywater holding tank with reviewed system evidence. Confirm occupancy and flushing use. Alternate materials and collection or distribution systems require review.", "determination", 1, false⟩
  | .grayWaterOverflow => ⟨"2026 OPSC", "SAM 08-02 / 08-04 item 11",
    "Holding tank overflow protection",
    "Single graywater holding tank with reviewed system evidence. Confirm occupancy and flushing use. Alternate materials and collection or distribution systems require review.", "determination", 1, false⟩
  | .grayWaterSize => ⟨"2026 OPSC", "SAM 08-02 / 08-04 item 12",
    "Holding tank overflow size",
    "Single graywater holding tank with reviewed system evidence. Confirm occupancy and flushing use. Alternate materials and collection or distribution systems require review.", "determination", 1, false⟩
  | .grayWaterConnections => ⟨"2026 OPSC", "SAM 08-02 / 08-04 item 12",
    "Holding tank connections and vent sizing",
    "Single graywater holding tank with reviewed system evidence. Confirm occupancy and flushing use. Alternate materials and collection or distribution systems require review.", "determination", 1, false⟩
  | .grayWaterMaterial => ⟨"2026 OPSC", "SAM 08-02 / 08-04 items 13–14",
    "Holding tank material and certification",
    "Single graywater holding tank with reviewed system evidence. Confirm occupancy and flushing use. Alternate materials and collection or distribution systems require review.", "determination", 1, false⟩
  | .grayWaterValves => ⟨"2026 OPSC", "SAM 08-02 / 08-04 item 15",
    "Graywater valve accessibility",
    "Single graywater holding tank with reviewed system evidence. Confirm occupancy and flushing use. Alternate materials and collection or distribution systems require review.", "determination", 1, false⟩
  | .liftRoofWidth => ⟨"2024 Oregon Elevator Specialty Code", "Table 2-L 2.7.3.2.2",
    "Roof walkway clear width",
    "Reviewed rooftop elevator access only. Confirm the surveyed minimum width, steepest roof profile, perimeter protection, access extent and printed unit basis.", "determination", 1, false⟩
  | .liftRoofConstruction => ⟨"2024 Oregon Elevator Specialty Code", "Table 2-L 2.7.3.2.2",
    "Roof walkway continuity and construction",
    "Reviewed rooftop elevator access only. Confirm the surveyed minimum width, steepest roof profile, perimeter protection, access extent and printed unit basis.", "determination", 1, false⟩
  | .liftRoofRailings => ⟨"2024 Oregon Elevator Specialty Code", "Table 2-L 2.7.3.2.2",
    "Roof walkway railings",
    "Reviewed rooftop elevator access only. Confirm the surveyed minimum width, steepest roof profile, perimeter protection, access extent and printed unit basis.", "determination", 1, false⟩
  | .liftRoofIllumination => ⟨"2024 Oregon Elevator Specialty Code", "Table 2-L 2.7.3.2.2",
    "Roof access lighting",
    "Reviewed rooftop elevator access only. Confirm the surveyed minimum width, steepest roof profile, perimeter protection, access extent and printed unit basis.", "determination", 1, false⟩
  | .boilerBankPowerSide => ⟨"2024 OBPVSC", "Table 2-B Part 1 2.3.3(a)",
    "Power boiler side clearance",
    "Ordinary installation only. Review the operating classification, exceptions, manufacturer options and any alternative clearances. Confirm every entry obstruction independently.", "determination", 1, false⟩
  | .boilerBankPowerBank => ⟨"2024 OBPVSC", "Table 2-B Part 1 2.3.3(a)",
    "Power boiler battery separation",
    "Ordinary installation only. Review the operating classification, exceptions, manufacturer options and any alternative clearances. Confirm every entry obstruction independently.", "determination", 1, false⟩
  | .boilerBankHeatingBank => ⟨"2024 OBPVSC", "Table 2-B Part 1 3.3.4(a)",
    "Heating boiler battery separation",
    "Ordinary installation only. Review the operating classification, exceptions, manufacturer options and any alternative clearances. Confirm every entry obstruction independently.", "determination", 1, false⟩
  | .boilerBankManhole => ⟨"2024 OBPVSC", "Table 2-B Part 1 3.3.4(a)",
    "Heating boiler manhole entry clearance",
    "Ordinary installation only. Review the operating classification, exceptions, manufacturer options and any alternative clearances. Confirm every entry obstruction independently.", "determination", 1, false⟩
  | .liftRoomSign => ⟨"2024 Oregon Elevator Specialty Code", "Table 2-L 2.7.3.4.8",
    "Elevator access door signage",
    "Reviewed elevator equipment spaces only. Verify classifications, sign placement, exact wording, lighting and any specific approvals separately. Hoistways and drainage have separate requirements.", "determination", 1, false⟩
  | .liftRoomMaterials => ⟨"2024 Oregon Elevator Specialty Code", "Table 2-L 2.7.3.4.8",
    "Elevator door sign materials",
    "Reviewed elevator equipment spaces only. Verify classifications, sign placement, exact wording, lighting and any specific approvals separately. Hoistways and drainage have separate requirements.", "determination", 1, false⟩
  | .liftRoomLighting => ⟨"2024 Oregon Elevator Specialty Code", "Table 2-L 2.7.9.1.1",
    "Elevator service floor lighting",
    "Reviewed elevator equipment spaces only. Verify classifications, sign placement, exact wording, lighting and any specific approvals separately. Hoistways and drainage have separate requirements.", "determination", 1, false⟩
  | .liftRoomEquipment => ⟨"2024 Oregon Elevator Specialty Code", "Table 2-L 2.8.1",
    "Elevator room equipment use",
    "Reviewed elevator equipment spaces only. Verify classifications, sign placement, exact wording, lighting and any specific approvals separately. Hoistways and drainage have separate requirements.", "determination", 1, false⟩
  | .liftRoomSecurity => ⟨"2024 Oregon Elevator Specialty Code", "Table 2-L 2.8.1.2",
    "Elevator room security components",
    "Reviewed elevator equipment spaces only. Verify classifications, sign placement, exact wording, lighting and any specific approvals separately. Hoistways and drainage have separate requirements.", "determination", 1, false⟩
  | .homeLiftClearance => ⟨"2024 Oregon Elevator Specialty Code", "Table 2-L 5.3.3.1(a)",
    "Residential elevator machine room electrical clearances",
    "Private residence machine rooms and hoistway equipment only. Verify the electrical review and functional tests separately. For inclined elevators confirm machine room applicability under Table 2-L 5.4.16.", "determination", 1, false⟩
  | .homeLiftLighting => ⟨"2024 Oregon Elevator Specialty Code", "Table 2-L 5.3.3.1(b)",
    "Residential elevator equipment lighting",
    "Private residence machine rooms and hoistway equipment only. Verify the electrical review and functional tests separately. For inclined elevators confirm machine room applicability under Table 2-L 5.4.16.", "determination", 1, false⟩
  | .homeLiftLock => ⟨"2024 Oregon Elevator Specialty Code", "Table 2-L 5.3.3.1(c)",
    "Residential elevator machine room lock",
    "Private residence machine rooms and hoistway equipment only. Verify the electrical review and functional tests separately. For inclined elevators confirm machine room applicability under Table 2-L 5.4.16.", "determination", 1, false⟩
  | .homeLiftOutsideAccess => ⟨"2024 Oregon Elevator Specialty Code", "Table 2-L 5.3.3.2(a)",
    "Residential hoistway service access",
    "Private residence machine rooms and hoistway equipment only. Verify the electrical review and functional tests separately. For inclined elevators confirm machine room applicability under Table 2-L 5.4.16.", "determination", 1, false⟩
  | .homeLiftReach => ⟨"2024 Oregon Elevator Specialty Code", "Table 2-L 5.3.3.2(b)",
    "Residential elevator service panel reach",
    "Private residence machine rooms and hoistway equipment only. Verify the electrical review and functional tests separately. For inclined elevators confirm machine room applicability under Table 2-L 5.4.16.", "determination", 1, false⟩
  | .homeLiftCeiling => ⟨"2024 Oregon Elevator Specialty Code", "Table 2-L 5.3.3.2(c)",
    "Residential elevator panel position",
    "Private residence machine rooms and hoistway equipment only. Verify the electrical review and functional tests separately. For inclined elevators confirm machine room applicability under Table 2-L 5.4.16.", "determination", 1, false⟩
  | .homeLiftInterlock => ⟨"2024 Oregon Elevator Specialty Code", "Table 2-L 5.3.3.2(d)",
    "Residential elevator access panel interlocks",
    "Private residence machine rooms and hoistway equipment only. Verify the electrical review and functional tests separately. For inclined elevators confirm machine room applicability under Table 2-L 5.4.16.", "determination", 1, false⟩
  | .dumbwaiterAccess => ⟨"2024 Oregon Elevator Specialty Code", "Table 2-L 7.1.7.4",
    "Dumbwaiter machinery access from outside the hoistway",
    "One reviewed dumbwaiter route. Confirm the serving landing, panel survey, permanence, applicable standards and Oregon OSHA evidence separately.", "determination", 1, false⟩
  | .dumbwaiterAscent => ⟨"2024 Oregon Elevator Specialty Code", "Table 2-L 7.1.7.4",
    "Dumbwaiter access panel height and permanent ascent",
    "One reviewed dumbwaiter route. Confirm the serving landing, panel survey, permanence, applicable standards and Oregon OSHA evidence separately.", "determination", 1, false⟩
  | .dumbwaiterLadder => ⟨"2024 Oregon Elevator Specialty Code", "Table 2-L 7.1.7.4",
    "Dumbwaiter fixed ladder verification",
    "One reviewed dumbwaiter route. Confirm the serving landing, panel survey, permanence, applicable standards and Oregon OSHA evidence separately.", "determination", 1, false⟩
  | .dumbwaiterStairs => ⟨"2024 Oregon Elevator Specialty Code", "Table 2-L 7.1.7.4",
    "Dumbwaiter stair verification",
    "One reviewed dumbwaiter route. Confirm the serving landing, panel survey, permanence, applicable standards and Oregon OSHA evidence separately.", "determination", 1, false⟩
  | .liftRecallLocation => ⟨"2024 Oregon Elevator Specialty Code", "Table 2-L 2.27.3.2.1",
    "Elevator recall detector location",
    "One reviewed Phase I recall location. Verify the complete service inventory, alarm design, NFPA 72 installation and controls independently. Review Table 2-L 2.27.3.2.8(b) through (e) separately.", "determination", 1, false⟩
  | .liftRecallDetector => ⟨"2024 Oregon Elevator Specialty Code", "Table 2-L 2.27.3.2.1",
    "Elevator recall detector selection",
    "One reviewed Phase I recall location. Verify the complete service inventory, alarm design, NFPA 72 installation and controls independently. Review Table 2-L 2.27.3.2.8(b) through (e) separately.", "determination", 1, false⟩
  | .liftRecallInstallation => ⟨"2024 Oregon Elevator Specialty Code", "Table 2-L 2.27.3.2.1",
    "Elevator recall installation review",
    "One reviewed Phase I recall location. Verify the complete service inventory, alarm design, NFPA 72 installation and controls independently. Review Table 2-L 2.27.3.2.8(b) through (e) separately.", "determination", 1, false⟩
  | .liftRecallOutdoorOperation => ⟨"2024 Oregon Elevator Specialty Code", "Table 2-L 2.27.3.2.8(a)",
    "Outdoor lobby elevator recall operation",
    "One reviewed Phase I recall location. Verify the complete service inventory, alarm design, NFPA 72 installation and controls independently. Review Table 2-L 2.27.3.2.8(b) through (e) separately.", "determination", 1, false⟩
  | .recallControlOmission => ⟨"2024 Oregon Elevator Specialty Code", "Table 2-L 2.27.3.2.8(b)",
    "Recall control unit omission claim",
    "One reviewed Phase I circuit. Verify component roles, fault tests, location and complete alarm coverage independently. A failed exception claim does not establish a general violation.", "determination", 1, false⟩
  | .recallControlPlacement => ⟨"2024 Oregon Elevator Specialty Code", "Table 2-L 2.27.3.2.8(c)",
    "Elevator fire alarm component locations",
    "One reviewed Phase I circuit. Verify component roles, fault tests, location and complete alarm coverage independently. A failed exception claim does not establish a general violation.", "determination", 1, false⟩
  | .recallControlSeparate => ⟨"2024 Oregon Elevator Specialty Code", "Table 2-L 2.27.3.2.8(d)",
    "Separate recall unit exception claim",
    "One reviewed Phase I circuit. Verify component roles, fault tests, location and complete alarm coverage independently. A failed exception claim does not establish a general violation.", "determination", 1, false⟩
  | .recallControlAnnunciator => ⟨"2024 Oregon Elevator Specialty Code", "Table 2-L 2.27.3.2.8(e)",
    "Elevator recall annunciator placement",
    "One reviewed Phase I circuit. Verify component roles, fault tests, location and complete alarm coverage independently. A failed exception claim does not establish a general violation.", "determination", 1, false⟩
  | .vesselInstallClearance => ⟨"2024 OBPVSC", "Table 2-B Part 1 4.3.2(a)",
    "Pressure vessel working space and inspection access",
    "Individual pressure vessel and direct connections only. Verify jurisdiction, clearances, load calculations, plate access and underlying standards independently.", "determination", 1, false⟩
  | .vesselInstallPlates => ⟨"2024 OBPVSC", "Table 2-B Part 1 4.3.2(a)",
    "Vessel and relief device plate availability",
    "Individual pressure vessel and direct connections only. Verify jurisdiction, clearances, load calculations, plate access and underlying standards independently.", "determination", 1, false⟩
  | .vesselInstallWeights => ⟨"2024 OBPVSC", "Table 2-B Part 1 4.3.3",
    "Nozzle loads from piping and contents",
    "Individual pressure vessel and direct connections only. Verify jurisdiction, clearances, load calculations, plate access and underlying standards independently.", "determination", 1, false⟩
  | .vesselInstallExpansion => ⟨"2024 OBPVSC", "Table 2-B Part 1 4.3.3",
    "Pressure vessel piping expansion and environmental loads",
    "Individual pressure vessel and direct connections only. Verify jurisdiction, clearances, load calculations, plate access and underlying standards independently.", "determination", 1, false⟩
  | .vesselInstallVibration => ⟨"2024 OBPVSC", "Table 2-B Part 1 4.3.3",
    "Piping vibration at vessel nozzles",
    "Individual pressure vessel and direct connections only. Verify jurisdiction, clearances, load calculations, plate access and underlying standards independently.", "determination", 1, false⟩
  | .vesselInstallInstallation => ⟨"2024 OBPVSC", "Table 2-B Part 1 4.3.3",
    "Vessel piping installation review",
    "Individual pressure vessel and direct connections only. Verify jurisdiction, clearances, load calculations, plate access and underlying standards independently.", "determination", 1, false⟩
  | .pressureHistoryScrap => ⟨"2024 OBPVSC", "Table 2-B Part 2 1.7",
    "Scrapped pressure equipment identification",
    "Reviewed boiler or vessel records only. Verify inspection scope, rating basis, current permits and the remaining NBIC provisions.", "determination", 1, false⟩
  | .pressureHistoryCycles => ⟨"2024 OBPVSC", "Table 2-B Part 2 2.3.6.11",
    "Cycle records for high pressure vessels",
    "Reviewed boiler or vessel records only. Verify inspection scope, rating basis, current permits and the remaining NBIC provisions.", "determination", 1, false⟩
  | .pressureHistoryRemote => ⟨"2024 OBPVSC", "Table 2-B Part 2 4.2.1(c)",
    "Remote visual inspection process and equipment",
    "Reviewed boiler or vessel records only. Verify inspection scope, rating basis, current permits and the remaining NBIC provisions. Items one through six of the visual examination list are excluded by Oregon.", "determination", 1, false⟩
  | .pressureHistoryAlteration => ⟨"2024 OBPVSC", "Table 2-B Part 3 3.4.1",
    "Pressure reduction alteration classification",
    "Reviewed boiler or vessel records only. Verify inspection scope, rating basis, current permits and the remaining NBIC provisions.", "determination", 1, false⟩
  | .pressureHistoryRerating => ⟨"2024 OBPVSC", "Table 2-B Part 3 3.4.1",
    "Pressure reduction conformity review",
    "Reviewed boiler or vessel records only. Verify inspection scope, rating basis, current permits and the remaining NBIC provisions.", "determination", 1, false⟩
  | .inspectionCyclePowerInternal => ⟨"2024 OBPVSC", "OAR 918-225-0570(1)(a)",
    "Power boiler internal inspection interval",
    "One accepted pair under a verified calendar basis. Review eligibility, extensions, special orders and any disputed internal duty separately.", "determination", 1, false⟩
  | .inspectionCyclePowerExternal => ⟨"2024 OBPVSC", "OAR 918-225-0570(1)(b)",
    "Power boiler external inspection interval",
    "One accepted pair under a verified calendar basis. Review eligibility, extensions, special orders and any disputed internal duty separately.", "determination", 1, false⟩
  | .inspectionCycleCastExternal => ⟨"2024 OBPVSC", "OAR 918-225-0570(2)",
    "Cast iron boiler external inspection interval",
    "One accepted pair under a verified calendar basis. Review eligibility, extensions, special orders and any disputed internal duty separately.", "determination", 1, false⟩
  | .inspectionCycleSteamInternal => ⟨"2024 OBPVSC", "OAR 918-225-0570(3)(a)",
    "Low pressure steam boiler internal inspection interval",
    "One accepted pair under a verified calendar basis. Review eligibility, extensions, special orders and any disputed internal duty separately.", "determination", 1, false⟩
  | .inspectionCycleSteamExternal => ⟨"2024 OBPVSC", "OAR 918-225-0570(3)(b)",
    "Low pressure steam boiler external inspection interval",
    "One accepted pair under a verified calendar basis. Review eligibility, extensions, special orders and any disputed internal duty separately.", "determination", 1, false⟩
  | .inspectionCycleWaterInternal => ⟨"2024 OBPVSC", "OAR 918-225-0570(4)(a)",
    "Hot water heating or supply boiler internal inspection interval",
    "One accepted pair under a verified calendar basis. Review eligibility, extensions, special orders and any disputed internal duty separately.", "determination", 1, false⟩
  | .inspectionCycleWaterExternal => ⟨"2024 OBPVSC", "OAR 918-225-0570(4)(b)",
    "Hot water heating or supply boiler external inspection interval",
    "One accepted pair under a verified calendar basis. Review eligibility, extensions, special orders and any disputed internal duty separately.", "determination", 1, false⟩
  | .inspectionCycleAmmoniaExternal => ⟨"2024 OBPVSC", "OAR 918-225-0570(5)",
    "Fertilizer ammonia vessel external inspection interval",
    "One accepted pair under a verified calendar basis. Review eligibility, extensions, special orders and any disputed internal duty separately.", "determination", 1, false⟩
  | .inspectionCycleAirInternal => ⟨"2024 OBPVSC", "OAR 918-225-0570(6)(a)",
    "Small fixed air vessel internal inspection interval",
    "One accepted pair under a verified calendar basis. Review eligibility, extensions, special orders and any disputed internal duty separately.", "determination", 1, false⟩
  | .inspectionCycleAirExternal => ⟨"2024 OBPVSC", "OAR 918-225-0570(6)(b)",
    "Small fixed air vessel external inspection interval",
    "One accepted pair under a verified calendar basis. Review eligibility, extensions, special orders and any disputed internal duty separately.", "determination", 1, false⟩
  | .inspectionCycleBeverageInternal => ⟨"2024 OBPVSC", "OAR 918-225-0570(7)(a)",
    "Small beverage vessel internal inspection interval",
    "One accepted pair under a verified calendar basis. Review eligibility, extensions, special orders and any disputed internal duty separately.", "determination", 1, false⟩
  | .inspectionCycleBeverageExternal => ⟨"2024 OBPVSC", "OAR 918-225-0570(7)(b)",
    "Small beverage vessel external inspection interval",
    "One accepted pair under a verified calendar basis. Review eligibility, extensions, special orders and any disputed internal duty separately.", "determination", 1, false⟩
  | .inspectionCycleExposedInternal => ⟨"2024 OBPVSC", "OAR 918-225-0570(8)(a)",
    "Corrosion or erosion vessel internal inspection interval",
    "One accepted pair under a verified calendar basis. Review eligibility, extensions, special orders and any disputed internal duty separately.", "determination", 1, false⟩
  | .inspectionCycleExposedExternal => ⟨"2024 OBPVSC", "OAR 918-225-0570(8)(b)",
    "Corrosion or erosion vessel external inspection interval",
    "One accepted pair under a verified calendar basis. Review eligibility, extensions, special orders and any disputed internal duty separately.", "determination", 1, false⟩
  | .inspectionCycleResidualExternal => ⟨"2024 OBPVSC", "OAR 918-225-0570(9)",
    "Other qualifying unfired vessel external inspection interval",
    "One accepted pair under a verified calendar basis. Review eligibility, extensions, special orders and any disputed internal duty separately.", "determination", 1, false⟩
  | .inspectionCycleHazardInternal => ⟨"2024 OBPVSC", "OAR 918-225-0570(10)(a)",
    "Serious exposure hazard vessel internal inspection interval",
    "One accepted pair under a verified calendar basis. Review eligibility, extensions, special orders and any disputed internal duty separately.", "determination", 1, false⟩
  | .inspectionCycleHazardExternal => ⟨"2024 OBPVSC", "OAR 918-225-0570(10)(b)",
    "Serious exposure hazard vessel external inspection interval",
    "One accepted pair under a verified calendar basis. Review eligibility, extensions, special orders and any disputed internal duty separately.", "determination", 1, false⟩
  | .inspectionCycleAssemblyInternal => ⟨"2024 OBPVSC", "OAR 918-225-0570(11)(a)",
    "Public assembly vessel internal inspection interval",
    "One accepted pair under a verified calendar basis. Review eligibility, extensions, special orders and any disputed internal duty separately.", "determination", 1, false⟩
  | .inspectionCycleAssemblyExternal => ⟨"2024 OBPVSC", "OAR 918-225-0570(11)(b)",
    "Public assembly vessel external inspection interval",
    "One accepted pair under a verified calendar basis. Review eligibility, extensions, special orders and any disputed internal duty separately.", "determination", 1, false⟩
  | .pipeWorkTiming => ⟨"2024 OBPVSC", "OAR 918-225-0570(12)",
    "Inspection during pressure piping work",
    "One pressure piping work event. Verify jurisdiction, referenced standards, other inspections, permits and licensing separately.", "determination", 1, false⟩
  | .pipeWorkMaterial => ⟨"2024 OBPVSC", "OAR 918-225-0570(12)",
    "Pressure piping material verification",
    "One pressure piping work event. Verify jurisdiction, referenced standards, other inspections, permits and licensing separately.", "determination", 1, false⟩
  | .pipeWorkWelding => ⟨"2024 OBPVSC", "OAR 918-225-0570(12)",
    "Pressure piping welding verification",
    "One pressure piping work event. Verify jurisdiction, referenced standards, other inspections, permits and licensing separately.", "determination", 1, false⟩
  | .pipeWorkBrazing => ⟨"2024 OBPVSC", "OAR 918-225-0570(12)",
    "Pressure piping brazing verification",
    "One pressure piping work event. Verify jurisdiction, referenced standards, other inspections, permits and licensing separately.", "determination", 1, false⟩
  | .pipeWorkSupport => ⟨"2024 OBPVSC", "OAR 918-225-0570(12)",
    "Pressure piping structural support verification",
    "One pressure piping work event. Verify jurisdiction, referenced standards, other inspections, permits and licensing separately.", "determination", 1, false⟩
  | .pipeWorkTests => ⟨"2024 OBPVSC", "OAR 918-225-0570(12)",
    "Additional weld testing ordered by the inspector",
    "One pressure piping work event. Verify jurisdiction, referenced standards, other inspections, permits and licensing separately.", "determination", 1, false⟩
  | .pipeWorkProgram => ⟨"2024 OBPVSC", "OAR 918-225-0720(1)",
    "Owner-user welding program",
    "One pressure piping work event. Verify jurisdiction, referenced standards, other inspections, permits and licensing separately.", "determination", 1, false⟩
  | .pipeWorkProgramReview => ⟨"2024 OBPVSC", "OAR 918-225-0720(2)",
    "Owner-user welding program review",
    "One pressure piping work event. Verify jurisdiction, referenced standards, other inspections, permits and licensing separately.", "determination", 1, false⟩
  | .pipeWorkRepairMaterials => ⟨"2024 OBPVSC", "OAR 918-225-0720(3)",
    "Owner-user code repair materials",
    "One pressure piping work event. Verify jurisdiction, referenced standards, other inspections, permits and licensing separately.", "determination", 1, false⟩
  | .pipeWorkNotice => ⟨"2024 OBPVSC", "OAR 918-225-0720(4)",
    "Owner-user advance welding notice",
    "One pressure piping work event. Verify jurisdiction, referenced standards, other inspections, permits and licensing separately.", "determination", 1, false⟩
  | .pipeWorkProposedReview => ⟨"2024 OBPVSC", "OAR 918-225-0720(4)",
    "Proposed work review by the notified inspector",
    "One pressure piping work event. Verify jurisdiction, referenced standards, other inspections, permits and licensing separately.", "determination", 1, false⟩
  | .pipeWorkCompletedInspection => ⟨"2024 OBPVSC", "OAR 918-225-0720(4)",
    "Completed work inspection by the notified inspector",
    "One pressure piping work event. Verify jurisdiction, referenced standards, other inspections, permits and licensing separately.", "determination", 1, false⟩
  | .ductlessDisconnectPower => ⟨"2026 OESC", "440.14 Exception 3",
    "Indoor power from the outdoor unit",
    "Verify the ordinary outdoor disconnect requirements independently and review other indoor disconnect options when this exception is unavailable.", "determination", 1, false⟩
  | .ductlessDisconnectControl => ⟨"2026 OESC", "440.14 Exception 3",
    "Indoor controls supplied by the outdoor unit",
    "Verify the ordinary outdoor disconnect requirements independently and review other indoor disconnect options when this exception is unavailable.", "determination", 1, false⟩
  | .ductlessDisconnectLocation => ⟨"2026 OESC", "440.14 Exception 3",
    "Shared disconnect at the outdoor unit",
    "Verify the ordinary outdoor disconnect requirements independently and review other indoor disconnect options when this exception is unavailable.", "determination", 1, false⟩
  | .ductlessDisconnectLocking => ⟨"2026 OESC", "440.14 Exception 3",
    "Lockable outdoor disconnect",
    "Verify the ordinary outdoor disconnect requirements independently and review other indoor disconnect options when this exception is unavailable.", "determination", 1, false⟩
  | .ductlessDisconnectEligibility => ⟨"2026 OESC", "440.14 Exception 3",
    "Shared disconnect for a ductless indoor unit",
    "Verify the ordinary outdoor disconnect requirements independently and review other indoor disconnect options when this exception is unavailable.", "determination", 1, false⟩
  | .panelProtectionIndividualLocation => ⟨"2026 OESC", "408.36",
    "Individual panel protection location",
    "Confirm the applicable date, panel topology, separate section 408.14 duties and alternative protection paths. Recheck the base code at the Oregon sunset.", "determination", 1, false⟩
  | .panelProtectionIndividualRating => ⟨"2026 OESC", "408.36",
    "Individual protection rating",
    "Confirm the applicable date, panel topology, separate section 408.14 duties and alternative protection paths. Recheck the base code at the Oregon sunset.", "determination", 1, false⟩
  | .panelProtectionServiceEligibility => ⟨"2026 OESC", "408.36 Exception 1",
    "Multiple service disconnect eligibility",
    "Confirm the applicable date, panel topology, separate section 408.14 duties and alternative protection paths. Recheck the base code at the Oregon sunset.", "determination", 1, false⟩
  | .panelProtectionSecondBus => ⟨"2026 OESC", "408.36 Exception 1",
    "Service panel second bus restriction",
    "Confirm the applicable date, panel topology, separate section 408.14 duties and alternative protection paths. Recheck the base code at the Oregon sunset.", "determination", 1, false⟩
  | .panelProtectionDualSupply => ⟨"2026 OESC", "408.36 Exception 2",
    "Paired supply protection",
    "Confirm the applicable date, panel topology, separate section 408.14 duties and alternative protection paths. Recheck the base code at the Oregon sunset.", "determination", 1, false⟩
  | .panelProtectionDualRating => ⟨"2026 OESC", "408.36 Exception 2",
    "Combined main rating",
    "Confirm the applicable date, panel topology, separate section 408.14 duties and alternative protection paths. Recheck the base code at the Oregon sunset.", "determination", 1, false⟩
  | .panelProtectionDeviceCount => ⟨"2026 OESC", "408.36 Exception 2",
    "Panel protective device count",
    "Confirm the applicable date, panel topology, separate section 408.14 duties and alternative protection paths. Recheck the base code at the Oregon sunset.", "determination", 1, false⟩
  | .panelProtectionExistingResidential => ⟨"2026 OESC", "408.36 Exception 3",
    "Existing residential service panel eligibility",
    "Confirm the applicable date, panel topology, separate section 408.14 duties and alternative protection paths. Recheck the base code at the Oregon sunset.", "determination", 1, false⟩
  | .outletProductDamp => ⟨"2026 OESC", "406.9(A)(1)(c)",
    "Damp location receptacle certification",
    "Verify the location scope, applicable date and exceptions. Check covers, enclosures, other occupancies and product qualifications independently.", "determination", 1, false⟩
  | .outletProductWet => ⟨"2026 OESC", "406.9(B)(1)(d)",
    "Wet location receptacle certification",
    "Verify the location scope, applicable date and exceptions. Check covers, enclosures, other occupancies and product qualifications independently.", "determination", 1, false⟩
  | .outletProductIdentification => ⟨"2026 OESC", "406.9(B)(1)(d)",
    "Wet location receptacle identification",
    "Verify the location scope, applicable date and exceptions. Check covers, enclosures, other occupancies and product qualifications independently.", "determination", 1, false⟩
  | .outletProductTamper => ⟨"2026 OESC", "406.26(10)",
    "Tamper resistance in public and common areas",
    "Verify the location scope, applicable date and exceptions. Check covers, enclosures, other occupancies and product qualifications independently.", "determination", 1, false⟩
  | .pumpProtectionAppliance => ⟨"2026 OESC", "422.5(A)(6)",
    "Class A protection for sump and sewage pumps",
    "Verify all location rules, device accessibility and the effect of any receptacle exception on separate appliance protection.", "determination", 1, false⟩
  | .pumpProtectionReceptacle => ⟨"2026 OESC", "422.5(A)(6) Exception",
    "Pump receptacle exception eligibility",
    "Verify all location rules, device accessibility and the effect of any receptacle exception on separate appliance protection.", "determination", 1, false⟩
  | .solarShutdownFunction => ⟨"2026 OESC", "690.12",
    "Rapid shutdown for new building PV circuits",
    "Verify circuit scope, performance, labeling, equipment instructions and remaining initiation provisions separately. Resolve existing system exclusions before applying device conditions.", "determination", 1, false⟩
  | .solarShutdownExisting => ⟨"2026 OESC", "690.12",
    "Existing PV shutdown when adding to a system",
    "Verify circuit scope, performance, labeling, equipment instructions and remaining initiation provisions separately. Resolve existing system exclusions before applying device conditions.", "determination", 1, false⟩
  | .solarShutdownPresence => ⟨"2026 OESC", "690.12(C)",
    "PV shutdown initiation devices",
    "Verify circuit scope, performance, labeling, equipment instructions and remaining initiation provisions separately. Resolve existing system exclusions before applying device conditions.", "determination", 1, false⟩
  | .solarShutdownKind => ⟨"2026 OESC", "690.12(C)(1)(a)",
    "PV initiation device type",
    "Verify circuit scope, performance, labeling, equipment instructions and remaining initiation provisions separately. Resolve existing system exclusions before applying device conditions.", "determination", 1, false⟩
  | .solarShutdownInstructions => ⟨"2026 OESC", "690.12(C)(1)(a)",
    "PV initiation device selection",
    "Verify circuit scope, performance, labeling, equipment instructions and remaining initiation provisions separately. Resolve existing system exclusions before applying device conditions.", "determination", 1, false⟩
  | .solarShutdownAccess => ⟨"2026 OESC", "690.12(C)(1)(a)",
    "PV initiation device access",
    "Verify circuit scope, performance, labeling, equipment instructions and remaining initiation provisions separately. Resolve existing system exclusions before applying device conditions.", "determination", 1, false⟩
  | .solarShutdownOutdoor => ⟨"2026 OESC", "690.12(C)(1)(b)",
    "Dwelling PV initiation device location",
    "Verify circuit scope, performance, labeling, equipment instructions and remaining initiation provisions separately. Resolve existing system exclusions before applying device conditions.", "determination", 1, false⟩
  | .motorProtectionConverter => ⟨"2026 OESC", "430.132",
    "Interrupters on the motor side of power conversion equipment",
    "Confirm installation scope, equipment listing, supply role and actual protective functions. Verify upstream protection and remaining motor requirements separately.", "determination", 1, false⟩
  | .motorProtectionPoolDrive => ⟨"2026 OESC", "680.21(C)(2)",
    "Variable speed pool motor drive output protection",
    "Confirm installation scope, equipment listing, supply role and actual protective functions. Verify upstream protection and remaining motor requirements separately.", "determination", 1, false⟩
  | .motorProtectionPoolOutlet => ⟨"2026 OESC", "680.21(C)(1)",
    "Pool motor outlet ground fault protection",
    "Confirm installation scope, equipment listing, supply role and actual protective functions. Verify upstream protection and remaining motor requirements separately.", "determination", 1, false⟩
  | .motorProtectionLowVoltage => ⟨"2026 OESC", "680.21(C)(1) Exception",
    "Pool motor low voltage exception",
    "Confirm installation scope, equipment listing, supply role and actual protective functions. Verify upstream protection and remaining motor requirements separately.", "determination", 1, false⟩
  | .hazardBondProvided => ⟨"2026 OESC", "506.30(A)",
    "Bonding provision at a metal raceway connection",
    "Confirm Article 506 classification, applicability of 506.19, the complete path to ground and installation evidence separately.", "determination", 1, false⟩
  | .hazardBondMethod => ⟨"2026 OESC", "506.30(A)",
    "Bonding method at a metal raceway connection",
    "Confirm Article 506 classification, applicability of 506.19, the complete path to ground and installation evidence separately.", "determination", 1, false⟩
  | .conduitSealPresence => ⟨"2026 OESC", "501.15(B)(2)",
    "Conduit seal at a Class I Division 2 exit",
    "Check classification, exceptions, the wiring permissions in 501.10(B)(1) and every other exit separately. Refer reducer claims to review.", "determination", 1, false⟩
  | .conduitSealDistance => ⟨"2026 OESC", "501.15(B)(2)",
    "Seal distance from the classified boundary",
    "Check classification, exceptions, the wiring permissions in 501.10(B)(1) and every other exit separately. Refer reducer claims to review.", "determination", 1, false⟩
  | .conduitSealAccess => ⟨"2026 OESC", "501.15(B)(2)",
    "Access to the boundary seal",
    "Check classification, exceptions, the wiring permissions in 501.10(B)(1) and every other exit separately. Refer reducer claims to review.", "determination", 1, false⟩
  | .conduitSealIdentification => ⟨"2026 OESC", "501.15(B)(2)",
    "Boundary seal identification",
    "Check classification, exceptions, the wiring permissions in 501.10(B)(1) and every other exit separately. Refer reducer claims to review.", "determination", 1, false⟩
  | .conduitSealMigration => ⟨"2026 OESC", "501.15(B)(2)",
    "Gas or vapor transfer at the boundary",
    "Check classification, exceptions, the wiring permissions in 501.10(B)(1) and every other exit separately. Refer reducer claims to review.", "determination", 1, false⟩
  | .conduitSealContinuity => ⟨"2026 OESC", "501.15(B)(2)",
    "Conduit method between the seal and the boundary",
    "Check classification, exceptions, the wiring permissions in 501.10(B)(1) and every other exit separately. Refer reducer claims to review.", "determination", 1, false⟩
  | .conduitSealThread => ⟨"2026 OESC", "501.15(B)(2)",
    "Threaded connection at the boundary seal",
    "Check classification, exceptions, the wiring permissions in 501.10(B)(1) and every other exit separately. Refer reducer claims to review.", "determination", 1, false⟩
  | .conduitSealFittings => ⟨"2026 OESC", "501.15(B)(2)",
    "Intervening fittings at a classified boundary",
    "Check classification, exceptions, the wiring permissions in 501.10(B)(1) and every other exit separately. Refer reducer claims to review.", "determination", 1, false⟩
  | .dryerExhaustOutdoors => ⟨"2023 ORSC", "M1502.3",
    "Dryer duct destination",
    "Confirm the 2023 residential edition, manufacturer conditions and opening setbacks. Verify penetrations, rating preservation and the corrected M1601 table separately.", "determination", 1, false⟩
  | .dryerExhaustOutlet => ⟨"2023 ORSC", "M1502.3",
    "Dryer outlet design",
    "Confirm the 2023 residential edition, manufacturer conditions and opening setbacks. Verify penetrations, rating preservation and the corrected M1601 table separately.", "determination", 1, false⟩
  | .dryerExhaustDamper => ⟨"2023 ORSC", "M1502.3",
    "Dryer outlet backdraft protection",
    "Confirm the 2023 residential edition, manufacturer conditions and opening setbacks. Verify penetrations, rating preservation and the corrected M1601 table separately.", "determination", 1, false⟩
  | .dryerExhaustScreen => ⟨"2023 ORSC", "M1502.3",
    "Dryer outlet screening",
    "Confirm the 2023 residential edition, manufacturer conditions and opening setbacks. Verify penetrations, rating preservation and the corrected M1601 table separately.", "determination", 1, false⟩
  | .dryerExhaustSpacing => ⟨"2023 ORSC", "M1502.4.2",
    "Dryer duct support spacing",
    "Confirm the 2023 residential edition, manufacturer conditions and opening setbacks. Verify penetrations, rating preservation and the corrected M1601 table separately.", "determination", 1, false⟩
  | .dryerExhaustSecured => ⟨"2023 ORSC", "M1502.4.2",
    "Dryer duct restraint",
    "Confirm the 2023 residential edition, manufacturer conditions and opening setbacks. Verify penetrations, rating preservation and the corrected M1601 table separately.", "determination", 1, false⟩
  | .dryerExhaustDirection => ⟨"2023 ORSC", "M1502.4.2",
    "Dryer joint direction",
    "Confirm the 2023 residential edition, manufacturer conditions and opening setbacks. Verify penetrations, rating preservation and the corrected M1601 table separately.", "determination", 1, false⟩
  | .dryerExhaustTape => ⟨"2023 ORSC", "M1502.4.2",
    "Dryer duct joint sealing",
    "Confirm the 2023 residential edition, manufacturer conditions and opening setbacks. Verify penetrations, rating preservation and the corrected M1601 table separately.", "determination", 1, false⟩
  | .dryerExhaustProtrusion => ⟨"2023 ORSC", "M1502.4.2",
    "Dryer fastener intrusion",
    "Confirm the 2023 residential edition, manufacturer conditions and opening setbacks. Verify penetrations, rating preservation and the corrected M1601 table separately.", "determination", 1, false⟩
  | .dryerExhaustCavity => ⟨"2023 ORSC", "M1502.4.2",
    "Dryer duct cavity clearance",
    "Confirm the 2023 residential edition, manufacturer conditions and opening setbacks. Verify penetrations, rating preservation and the corrected M1601 table separately.", "determination", 1, false⟩
  | .dryerExhaustSingle => ⟨"2023 ORSC", "M1502.4.3",
    "Dryer transition continuity",
    "Confirm the 2023 residential edition, manufacturer conditions and opening setbacks. Verify penetrations, rating preservation and the corrected M1601 table separately.", "determination", 1, false⟩
  | .dryerExhaustLength => ⟨"2023 ORSC", "M1502.4.3",
    "Dryer transition length",
    "Confirm the 2023 residential edition, manufacturer conditions and opening setbacks. Verify penetrations, rating preservation and the corrected M1601 table separately.", "determination", 1, false⟩
  | .dryerExhaustConcealment => ⟨"2023 ORSC", "M1502.4.3",
    "Dryer transition visibility",
    "Confirm the 2023 residential edition, manufacturer conditions and opening setbacks. Verify penetrations, rating preservation and the corrected M1601 table separately.", "determination", 1, false⟩
  | .dryerExhaustBlocking => ⟨"2023 ORSC", "M1502.6",
    "Dryer duct flow obstruction",
    "Confirm the 2023 residential edition, manufacturer conditions and opening setbacks. Verify penetrations, rating preservation and the corrected M1601 table separately.", "determination", 1, false⟩
  | .dryerExhaustMakeup => ⟨"2023 ORSC", "M1502.7",
    "Dryer makeup air",
    "Confirm the 2023 residential edition, manufacturer conditions and opening setbacks. Verify penetrations, rating preservation and the corrected M1601 table separately.", "determination", 1, false⟩
  | .dryerExhaustCloset => ⟨"2023 ORSC", "M1502.7",
    "Dryer closet opening",
    "Confirm the 2023 residential edition, manufacturer conditions and opening setbacks. Verify penetrations, rating preservation and the corrected M1601 table separately.", "determination", 1, false⟩
  | .exhaustOpeningGravity => ⟨"2023 ORSC", "M1504.3",
    "Exhaust separation from gravity intakes",
    "Confirm 2023 ORSC outlet applicability, complete neighboring openings and the R303.5.2 and R303.6 requirements. Verify the measurement convention and factory instructions separately.", "determination", 1, false⟩
  | .exhaustOpeningDoor => ⟨"2023 ORSC", "M1504.3",
    "Exhaust separation from doors",
    "Confirm 2023 ORSC outlet applicability, complete neighboring openings and the R303.5.2 and R303.6 requirements. Verify the measurement convention and factory instructions separately.", "determination", 1, false⟩
  | .exhaustOpeningWindow => ⟨"2023 ORSC", "M1504.3",
    "Exhaust separation from operable windows",
    "Confirm 2023 ORSC outlet applicability, complete neighboring openings and the R303.5.2 and R303.6 requirements. Verify the measurement convention and factory instructions separately.", "determination", 1, false⟩
  | .exhaustOpeningMechanical => ⟨"2023 ORSC", "M1504.3",
    "Exhaust separation from mechanical intakes",
    "Confirm 2023 ORSC outlet applicability, complete neighboring openings and the R303.5.2 and R303.6 requirements. Verify the measurement convention and factory instructions separately.", "determination", 1, false⟩
  | .cookingExhaustProvided => ⟨"2023 ORSC", "M1503.1",
    "Cooking exhaust provision",
    "Verify 2023 residential scope, M1503.2 equipment options, M1503.4 materials, fan sizing, damper details and other room ventilation separately. Confirm listing and manufacturer evidence.", "determination", 1, false⟩
  | .cookingExhaustBroilerHood => ⟨"2023 ORSC", "M1503.2.1",
    "Open-top broiler hood or integral alternative",
    "Verify 2023 residential scope, M1503.2 equipment options, M1503.4 materials, fan sizing, damper details and other room ventilation separately. Confirm listing and manufacturer evidence.", "determination", 1, false⟩
  | .cookingExhaustMetal => ⟨"2023 ORSC", "M1503.2.1",
    "Broiler hood material",
    "Verify 2023 residential scope, M1503.2 equipment options, M1503.4 materials, fan sizing, damper details and other room ventilation separately. Confirm listing and manufacturer evidence.", "determination", 1, false⟩
  | .cookingExhaustThickness => ⟨"2023 ORSC", "M1503.2.1",
    "Broiler hood metal thickness",
    "Verify 2023 residential scope, M1503.2 equipment options, M1503.4 materials, fan sizing, damper details and other room ventilation separately. Confirm listing and manufacturer evidence.", "determination", 1, false⟩
  | .cookingExhaustWidth => ⟨"2023 ORSC", "M1503.2.1",
    "Broiler hood width",
    "Verify 2023 residential scope, M1503.2 equipment options, M1503.4 materials, fan sizing, damper details and other room ventilation separately. Confirm listing and manufacturer evidence.", "determination", 1, false⟩
  | .cookingExhaustCoverage => ⟨"2023 ORSC", "M1503.2.1",
    "Broiler plan coverage",
    "Verify 2023 residential scope, M1503.2 equipment options, M1503.4 materials, fan sizing, damper details and other room ventilation separately. Confirm listing and manufacturer evidence.", "determination", 1, false⟩
  | .cookingExhaustClearance => ⟨"2023 ORSC", "M1503.2.1",
    "Broiler hood overhead separation",
    "Verify 2023 residential scope, M1503.2 equipment options, M1503.4 materials, fan sizing, damper details and other room ventilation separately. Confirm listing and manufacturer evidence.", "determination", 1, false⟩
  | .cookingExhaustDischarge => ⟨"2023 ORSC", "M1503.3",
    "Cooking duct destination",
    "Verify 2023 residential scope, M1503.2 equipment options, M1503.4 materials, fan sizing, damper details and other room ventilation separately. Confirm listing and manufacturer evidence.", "determination", 1, false⟩
  | .cookingExhaustSmooth => ⟨"2023 ORSC", "M1503.3",
    "Cooking exhaust duct interior",
    "Verify 2023 residential scope, M1503.2 equipment options, M1503.4 materials, fan sizing, damper details and other room ventilation separately. Confirm listing and manufacturer evidence.", "determination", 1, false⟩
  | .cookingExhaustAirtight => ⟨"2023 ORSC", "M1503.3",
    "Cooking exhaust duct tightness",
    "Verify 2023 residential scope, M1503.2 equipment options, M1503.4 materials, fan sizing, damper details and other room ventilation separately. Confirm listing and manufacturer evidence.", "determination", 1, false⟩
  | .cookingExhaustBackdraft => ⟨"2023 ORSC", "M1503.3",
    "Cooking exhaust backdraft control",
    "Verify 2023 residential scope, M1503.2 equipment options, M1503.4 materials, fan sizing, damper details and other room ventilation separately. Confirm listing and manufacturer evidence.", "determination", 1, false⟩
  | .cookingExhaustIndependent => ⟨"2023 ORSC", "M1503.3",
    "Cooking exhaust duct routing",
    "Verify 2023 residential scope, M1503.2 equipment options, M1503.4 materials, fan sizing, damper details and other room ventilation separately. Confirm listing and manufacturer evidence.", "determination", 1, false⟩
  | .cookingExhaustDuctless => ⟨"2023 ORSC", "M1503.3",
    "Ductless hood exception",
    "Verify 2023 residential scope, M1503.2 equipment options, M1503.4 materials, fan sizing, damper details and other room ventilation separately. Confirm listing and manufacturer evidence.", "determination", 1, false⟩
  | .cookingExhaustMakeup => ⟨"2023 ORSC", "M1503.6",
    "Cooking exhaust makeup air",
    "Verify 2023 residential scope, M1503.2 equipment options, M1503.4 materials, fan sizing, damper details and other room ventilation separately. Confirm listing and manufacturer evidence.", "determination", 1, false⟩
  | .cookingExhaustBalance => ⟨"2023 ORSC", "M1503.6",
    "Cooking makeup air balance",
    "Verify 2023 residential scope, M1503.2 equipment options, M1503.4 materials, fan sizing, damper details and other room ventilation separately. Confirm listing and manufacturer evidence.", "determination", 1, false⟩
  | .cookingExhaustMakeupDamper => ⟨"2023 ORSC", "M1503.6",
    "Cooking makeup air damper",
    "Verify 2023 residential scope, M1503.2 equipment options, M1503.4 materials, fan sizing, damper details and other room ventilation separately. Confirm listing and manufacturer evidence.", "determination", 1, false⟩
  | .ductInstallationFastening => ⟨"2023 ORSC", "M1601.4.1",
    "Duct joint fastening",
    "Verify all joints and hanger end conditions, reviewed crossings and the referenced standards separately.", "determination", 1, false⟩
  | .ductInstallationSealing => ⟨"2023 ORSC", "M1601.4.1",
    "Duct joint sealing",
    "Verify all joints and hanger end conditions, reviewed crossings and the referenced standards separately.", "determination", 1, false⟩
  | .ductInstallationTape => ⟨"2023 ORSC", "M1601.4.1",
    "Tape at metal duct connections",
    "Verify all joints and hanger end conditions, reviewed crossings and the referenced standards separately.", "determination", 1, false⟩
  | .ductInstallationSpacing => ⟨"2023 ORSC", "M1601.4.4",
    "Metal duct hanger intervals",
    "Verify all joints and hanger end conditions, reviewed crossings and the referenced standards separately.", "determination", 1, false⟩
  | .ductInstallationStrap => ⟨"2023 ORSC", "M1601.4.4",
    "Metal hanger strap width",
    "Verify all joints and hanger end conditions, reviewed crossings and the referenced standards separately.", "determination", 1, false⟩
  | .ductInstallationGauge => ⟨"2023 ORSC", "M1601.4.4",
    "Metal hanger strap gauge",
    "Verify all joints and hanger end conditions, reviewed crossings and the referenced standards separately.", "determination", 1, false⟩
  | .ductInstallationWire => ⟨"2023 ORSC", "M1601.4.4",
    "Metal duct support wire",
    "Verify all joints and hanger end conditions, reviewed crossings and the referenced standards separately.", "determination", 1, false⟩
  | .ductInstallationFactory => ⟨"2023 ORSC", "M1601.4.4",
    "Listed factory duct supports",
    "Verify all joints and hanger end conditions, reviewed crossings and the referenced standards separately.", "determination", 1, false⟩
  | .ductInstallationFibrous => ⟨"2023 ORSC", "M1601.4.4",
    "Fabricated fiberglass duct supports",
    "Verify all joints and hanger end conditions, reviewed crossings and the referenced standards separately.", "determination", 1, false⟩
  | .ductInstallationWeather => ⟨"2023 ORSC", "M1601.4.6",
    "Duct weather protection",
    "Verify all joints and hanger end conditions, reviewed crossings and the referenced standards separately.", "determination", 1, false⟩
  | .ductInstallationFireblock => ⟨"2023 ORSC", "M1601.4.6",
    "Duct covering at fireblocks",
    "Verify all joints and hanger end conditions, reviewed crossings and the referenced standards separately.", "determination", 1, false⟩
  | .ductInstallationEarth => ⟨"2023 ORSC", "M1601.4.8",
    "Duct clearance above earth",
    "Verify all joints and hanger end conditions, reviewed crossings and the referenced standards separately.", "determination", 1, false⟩
  | .ductInstallationFlood => ⟨"2023 ORSC", "M1601.4.10",
    "Flood protection for ducts",
    "Verify all joints and hanger end conditions, reviewed crossings and the referenced standards separately.", "determination", 1, false⟩
  | .ductInstallationEnvelope => ⟨"2023 ORSC", "M1601.4.11",
    "Duct location review",
    "Verify all joints and hanger end conditions, reviewed crossings and the referenced standards separately.", "determination", 1, false⟩
  | .ductInstallationProtection => ⟨"2023 ORSC", "M1603.1",
    "Duct penetration protection referral",
    "Verify all joints and hanger end conditions, reviewed crossings and the referenced standards separately.", "determination", 1, false⟩
  | .buriedDuctMaterial => ⟨"2023 ORSC", "M1601.1.2",
    "Underground duct material",
    "Verify material approvals, the governing ASTM editions, site conditions and test evidence before covering the duct.", "determination", 1, false⟩
  | .buriedDuctPlasticHeat => ⟨"2023 ORSC", "M1601.1.2",
    "Plastic duct design temperature",
    "Verify material approvals, the governing ASTM editions, site conditions and test evidence before covering the duct.", "determination", 1, false⟩
  | .buriedDuctCorrosion => ⟨"2023 ORSC", "M1601.1.2",
    "Buried metal duct corrosion protection",
    "Verify material approvals, the governing ASTM editions, site conditions and test evidence before covering the duct.", "determination", 1, false⟩
  | .buriedDuctInstructions => ⟨"2023 ORSC", "M1601.1.2",
    "Buried duct installation instructions",
    "Verify material approvals, the governing ASTM editions, site conditions and test evidence before covering the duct.", "determination", 1, false⟩
  | .buriedDuctPlasticClass => ⟨"2023 ORSC", "M1601.1.2",
    "Buried plastic material classification",
    "Verify material approvals, the governing ASTM editions, site conditions and test evidence before covering the duct.", "determination", 1, false⟩
  | .buriedDuctPlasticLoading => ⟨"2023 ORSC", "M1601.1.2",
    "Buried plastic load properties",
    "Verify material approvals, the governing ASTM editions, site conditions and test evidence before covering the duct.", "determination", 1, false⟩
  | .buriedDuctDrainSlope => ⟨"2023 ORSC", "M1601.1.2",
    "Underground duct fall to drain",
    "Verify material approvals, the governing ASTM editions, site conditions and test evidence before covering the duct.", "determination", 1, false⟩
  | .buriedDuctDrainAccess => ⟨"2023 ORSC", "M1601.1.2",
    "Underground duct drainage access",
    "Verify material approvals, the governing ASTM editions, site conditions and test evidence before covering the duct.", "determination", 1, false⟩
  | .buriedDuctSealed => ⟨"2023 ORSC", "M1601.1.2",
    "Underground duct sealing before cover",
    "Verify material approvals, the governing ASTM editions, site conditions and test evidence before covering the duct.", "determination", 1, false⟩
  | .buriedDuctSecured => ⟨"2023 ORSC", "M1601.1.2",
    "Underground duct fastening before cover",
    "Verify material approvals, the governing ASTM editions, site conditions and test evidence before covering the duct.", "determination", 1, false⟩
  | .buriedDuctTested => ⟨"2023 ORSC", "M1601.1.2",
    "Underground duct test before cover",
    "Verify material approvals, the governing ASTM editions, site conditions and test evidence before covering the duct.", "determination", 1, false⟩
  | .cavityAirNewUse => ⟨"2023 ORSC", "M1601.1.1.1",
    "New work cavity air paths",
    "Resolve any M1601.1.1 allowance, verify the work classification and review the entire assembly and related fire protection separately.", "determination", 1, false⟩
  | .cavityAirGypsumHeat => ⟨"2023 ORSC", "M1601.1.1.2",
    "Gypsum air temperature",
    "Resolve any M1601.1.1 allowance, verify the work classification and review the entire assembly and related fire protection separately.", "determination", 1, false⟩
  | .cavityAirCondensation => ⟨"2023 ORSC", "M1601.1.1.2",
    "Gypsum condensation exposure",
    "Resolve any M1601.1.1 allowance, verify the work classification and review the entire assembly and related fire protection separately.", "determination", 1, false⟩
  | .cavityAirSupply => ⟨"2023 ORSC", "M1601.1.1.2",
    "Stud or joist cavity air service",
    "Resolve any M1601.1.1 allowance, verify the work classification and review the entire assembly and related fire protection separately.", "determination", 1, false⟩
  | .cavityAirRated => ⟨"2023 ORSC", "M1601.1.1.2",
    "Rated assemblies and air paths",
    "Resolve any M1601.1.1 allowance, verify the work classification and review the entire assembly and related fire protection separately.", "determination", 1, false⟩
  | .cavityAirLevels => ⟨"2023 ORSC", "M1601.1.1.2",
    "Floors feeding a stud cavity",
    "Resolve any M1601.1.1 allowance, verify the work classification and review the entire assembly and related fire protection separately.", "determination", 1, false⟩
  | .cavityAirPenetrations => ⟨"2023 ORSC", "M1601.1.1.2",
    "Cavity floor penetrations",
    "Resolve any M1601.1.1 allowance, verify the work classification and review the entire assembly and related fire protection separately.", "determination", 1, false⟩
  | .cavityAirBlocking => ⟨"2023 ORSC", "M1601.1.1.2",
    "Cavity fireblocking",
    "Resolve any M1601.1.1 allowance, verify the work classification and review the entire assembly and related fire protection separately.", "determination", 1, false⟩
  | .cavityAirLeakage => ⟨"2023 ORSC", "M1601.1.1.2",
    "Air isolation of cavities",
    "Resolve any M1601.1.1 allowance, verify the work classification and review the entire assembly and related fire protection separately.", "determination", 1, false⟩
  | .cavityAirCrawl => ⟨"2023 ORSC", "M1601.5",
    "Crawlspace air plenums",
    "Resolve any M1601.1.1 allowance, verify the work classification and review the entire assembly and related fire protection separately.", "determination", 1, false⟩
  | .returnAirSizing => ⟨"2023 ORSC", "M1602.2",
    "Return and transfer opening sizing",
    "Review remaining opening restrictions, airflow, combustion sources and the connected path independently. Confirm complete dwelling assignments.", "determination", 1, false⟩
  | .returnAirDwelling => ⟨"2023 ORSC", "M1602.2",
    "Return air separation between dwellings",
    "Review remaining opening restrictions, airflow, combustion sources and the connected path independently. Confirm complete dwelling assignments.", "determination", 1, false⟩
  | .combustionAirElevation => ⟨"2023 ORSC", "M1701.2",
    "Combustion opening flood elevation",
    "Verify the governing flood route, datum and opening measurement with the floodplain administrator. Check combustion sizing separately.", "determination", 1, false⟩
  | .ventEnclosureEnclosed => ⟨"2023 ORSC", "M1801.1.1",
    "Vent enclosure in occupied and storage spaces",
    "Verify room use and all vent crossings. Check enclosure materials, clearances and penetrations separately.", "determination", 1, false⟩
  | .ventEnclosureContact => ⟨"2023 ORSC", "M1801.1.1",
    "Vent contact protection",
    "Verify room use and all vent crossings. Check enclosure materials, clearances and penetrations separately.", "determination", 1, false⟩
  | .ventEnclosureDamage => ⟨"2023 ORSC", "M1801.1.1",
    "Vent damage protection",
    "Verify room use and all vent crossings. Check enclosure materials, clearances and penetrations separately.", "determination", 1, false⟩
  | .oilVentDevice => ⟨"2023 ORSC", "M1802.4",
    "Oil appliance blocked vent protection",
    "Oil furnace survey only. Exclude state boiler jurisdiction and verify device compatibility and operating evidence with the installer.", "determination", 1, false⟩
  | .oilVentCutoff => ⟨"2023 ORSC", "M1802.4",
    "Oil burner shutdown interlock",
    "Oil furnace survey only. Exclude state boiler jurisdiction and verify device compatibility and operating evidence with the installer.", "determination", 1, false⟩
  | .oilVentReset => ⟨"2023 ORSC", "M1802.4",
    "Oil vent device manual reset",
    "Oil furnace survey only. Exclude state boiler jurisdiction and verify device compatibility and operating evidence with the installer.", "determination", 1, false⟩
  | .oilVentInstallation => ⟨"2023 ORSC", "M1802.4",
    "Blocked vent device installation",
    "Oil furnace survey only. Exclude state boiler jurisdiction and verify device compatibility and operating evidence with the installer.", "determination", 1, false⟩
  | .poweredEquipmentListed => ⟨"2023 ORSC", "M1903.1",
    "Powered equipment listing",
    "Generator subset only. Verify permanent installation, power source and product scope. Review R330.1 location approval, listing compliance, electrical and fuel provisions separately.", "determination", 1, false⟩
  | .poweredEquipmentLabeled => ⟨"2023 ORSC", "M1903.1",
    "Powered equipment label",
    "Generator subset only. Verify permanent installation, power source and product scope. Review R330.1 location approval, listing compliance, electrical and fuel provisions separately.", "determination", 1, false⟩
  | .poweredEquipmentInstallation => ⟨"2023 ORSC", "M1903.1",
    "Powered equipment installation",
    "Generator subset only. Verify permanent installation, power source and product scope. Review R330.1 location approval, listing compliance, electrical and fuel provisions separately.", "determination", 1, false⟩
  | .stationaryGeneratorLocation => ⟨"2023 ORSC", "R330.1",
    "Stationary generator location approval",
    "Stationary engine generators only. Confirm approval and conformance by inspection. Review M1903.1, fuel systems and the applicable electrical edition separately.", "determination", 1, false⟩
  | .stationaryGeneratorListing => ⟨"2023 ORSC", "R330.1",
    "Generator installation under the listing",
    "Stationary engine generators only. Confirm approval and conformance by inspection. Review M1903.1, fuel systems and the applicable electrical edition separately.", "determination", 1, false⟩
  | .stationaryGeneratorInstructions => ⟨"2023 ORSC", "R330.1",
    "Generator installation instructions",
    "Stationary engine generators only. Confirm approval and conformance by inspection. Review M1903.1, fuel systems and the applicable electrical edition separately.", "determination", 1, false⟩
  | .stationaryGeneratorElectrical => ⟨"2023 ORSC", "R330.1",
    "Generator electrical conformance review",
    "Stationary engine generators only. Confirm approval and conformance by inspection. Review M1903.1, fuel systems and the applicable electrical edition separately.", "determination", 1, false⟩
  | .kilnCanopy => ⟨"2023 ORSC", "M1904.4.2",
    "Kiln canopy placement",
    "Indoor unlisted small ceramic kilns with a conventional hood only. Review controls, electrical work, kiln clearances, outdoor installations and alternatives separately.", "determination", 1, false⟩
  | .kilnSupports => ⟨"2023 ORSC", "M1904.4.2",
    "Kiln hood supports",
    "Indoor unlisted small ceramic kilns with a conventional hood only. Review controls, electrical work, kiln clearances, outdoor installations and alternatives separately.", "determination", 1, false⟩
  | .kilnHeight => ⟨"2023 ORSC", "M1904.4.2",
    "Kiln hood opening height",
    "Indoor unlisted small ceramic kilns with a conventional hood only. Review controls, electrical work, kiln clearances, outdoor installations and alternatives separately.", "determination", 1, false⟩
  | .kilnArea => ⟨"2023 ORSC", "M1904.4.2",
    "Kiln hood opening area",
    "Indoor unlisted small ceramic kilns with a conventional hood only. Review controls, electrical work, kiln clearances, outdoor installations and alternatives separately.", "determination", 1, false⟩
  | .kilnDuctArea => ⟨"2023 ORSC", "M1904.4.3",
    "Kiln gravity duct area",
    "Indoor unlisted small ceramic kilns with a conventional hood only. Review controls, electrical work, kiln clearances, outdoor installations and alternatives separately.", "determination", 1, false⟩
  | .kilnVertical => ⟨"2023 ORSC", "M1904.4.3",
    "Kiln duct route",
    "Indoor unlisted small ceramic kilns with a conventional hood only. Review controls, electrical work, kiln clearances, outdoor installations and alternatives separately.", "determination", 1, false⟩
  | .kilnConstruction => ⟨"2023 ORSC", "M1904.4.3",
    "Kiln duct construction",
    "Indoor unlisted small ceramic kilns with a conventional hood only. Review controls, electrical work, kiln clearances, outdoor installations and alternatives separately.", "determination", 1, false⟩
  | .kilnShield => ⟨"2023 ORSC", "M1904.4.3",
    "Kiln vent rain protection",
    "Indoor unlisted small ceramic kilns with a conventional hood only. Review controls, electrical work, kiln clearances, outdoor installations and alternatives separately.", "determination", 1, false⟩
  | .kilnDuctSupports => ⟨"2023 ORSC", "M1904.4.3",
    "Kiln duct section supports",
    "Indoor unlisted small ceramic kilns with a conventional hood only. Review controls, electrical work, kiln clearances, outdoor installations and alternatives separately.", "determination", 1, false⟩
  | .kilnMakeup => ⟨"2023 ORSC", "M1904.4.4",
    "Kiln room makeup airflow",
    "Indoor unlisted small ceramic kilns with a conventional hood only. Review controls, electrical work, kiln clearances, outdoor installations and alternatives separately.", "determination", 1, false⟩
  | .kilnMaterial => ⟨"2023 ORSC", "M1904.4.2",
    "Kiln hood sheet material",
    "Indoor unlisted small ceramic kilns with a conventional hood only. Review controls, electrical work, kiln clearances, outdoor installations and alternatives separately.", "determination", 1, false⟩
  | .kilnOutlet => ⟨"2023 ORSC", "M1904.4.3",
    "Kiln duct separation from openings and property lines",
    "Indoor unlisted small ceramic kilns with a conventional hood only. Review controls, electrical work, kiln clearances, outdoor installations and alternatives separately.", "determination", 1, false⟩
  | .kilnRise => ⟨"2023 ORSC", "M1904.4.3",
    "Kiln outlet elevation above nearby construction",
    "Indoor unlisted small ceramic kilns with a conventional hood only. Review controls, electrical work, kiln clearances, outdoor installations and alternatives separately.", "determination", 1, false⟩
  | .kilnSeparation => ⟨"2023 ORSC", "M1904.4.5",
    "Fuel kiln hood and duct combustible clearance",
    "Indoor unlisted small ceramic kilns with a conventional hood only. Review controls, electrical work, kiln clearances, outdoor installations and alternatives separately.", "determination", 1, false⟩
  | .commonVentFloor => ⟨"2023 ORSC", "M1804.3.2, item 1",
    "Common vent dwelling floor",
    "Reviewed natural draft assembly only. Verify appliance eligibility, connections, headroom, clearances and fuel classifications. Also review masonry chimneys under M1804.3.2.1.", "determination", 1, false⟩
  | .commonVentOffset => ⟨"2023 ORSC", "M1804.3.2, item 2",
    "Common vent inlet offset",
    "Reviewed natural draft assembly only. Verify appliance eligibility, connections, headroom, clearances and fuel classifications. Also review masonry chimneys under M1804.3.2.1.", "determination", 1, false⟩
  | .commonVentPressure => ⟨"2023 ORSC", "M1804.3.2, item 3",
    "Natural draft connector pressure isolation",
    "Reviewed natural draft assembly only. Verify appliance eligibility, connections, headroom, clearances and fuel classifications. Also review masonry chimneys under M1804.3.2.1.", "determination", 1, false⟩
  | .commonVentMixed => ⟨"2023 ORSC", "M1804.3.2, item 4",
    "Solid fuel mixed vent listing and label",
    "Reviewed natural draft assembly only. Verify appliance eligibility, connections, headroom, clearances and fuel classifications. Also review masonry chimneys under M1804.3.2.1.", "determination", 1, false⟩
  | .commonVentSmaller => ⟨"2023 ORSC", "M1804.3.2, item 5",
    "Smaller vent connector entry",
    "Reviewed natural draft assembly only. Verify appliance eligibility, connections, headroom, clearances and fuel classifications. Also review masonry chimneys under M1804.3.2.1.", "determination", 1, false⟩
  | .commonVentPilot => ⟨"2023 ORSC", "M1804.3.2, item 6",
    "Automatic gas pilot on shared chimney",
    "Reviewed natural draft assembly only. Verify appliance eligibility, connections, headroom, clearances and fuel classifications. Also review masonry chimneys under M1804.3.2.1.", "determination", 1, false⟩
  | .commonVentEntry => ⟨"2023 ORSC", "M1804.3.2, item 6",
    "Gas and liquid fuel chimney connection",
    "Reviewed natural draft assembly only. Verify appliance eligibility, connections, headroom, clearances and fuel classifications. Also review masonry chimneys under M1804.3.2.1.", "determination", 1, false⟩
  | .chimneySafety => ⟨"2023 ORSC", "M1804.3.2.1, final paragraph",
    "Existing chimney suitability inspection",
    "Existing masonry survey only. Check fuel and draft hood eligibility, common vent conditions, liner approvals, Chapter 10 and passageway review separately.", "determination", 1, false⟩
  | .chimneyExposure => ⟨"2023 ORSC", "M1804.3.2.1, exposed sides",
    "Unlined chimney exterior exposure",
    "Existing masonry survey only. Check fuel and draft hood eligibility, common vent conditions, liner approvals, Chapter 10 and passageway review separately.", "determination", 1, false⟩
  | .chimneyCondensate => ⟨"2023 ORSC", "M1804.3.2.1, item 1",
    "Officially required condensate liner",
    "Existing masonry survey only. Check fuel and draft hood eligibility, common vent conditions, liner approvals, Chapter 10 and passageway review separately.", "determination", 1, false⟩
  | .chimneyUpper => ⟨"2023 ORSC", "M1804.3.2.1, item 2",
    "Maximum effective chimney area",
    "Existing masonry survey only. Check fuel and draft hood eligibility, common vent conditions, liner approvals, Chapter 10 and passageway review separately.", "determination", 1, false⟩
  | .chimneyLower => ⟨"2023 ORSC", "M1804.3.2.1, item 3",
    "Minimum effective chimney area",
    "Existing masonry survey only. Check fuel and draft hood eligibility, common vent conditions, liner approvals, Chapter 10 and passageway review separately.", "determination", 1, false⟩
  | .chimneyPassage => ⟨"2023 ORSC", "M1804.3.2.1, item 5",
    "Chimney passageway review",
    "Existing masonry survey only. Check fuel and draft hood eligibility, common vent conditions, liner approvals, Chapter 10 and passageway review separately.", "determination", 1, false⟩
  | .chimneyCleanout => ⟨"2023 ORSC", "M1804.3.2.1, item 6",
    "Connector height and cleanout",
    "Existing masonry survey only. Check fuel and draft hood eligibility, common vent conditions, liner approvals, Chapter 10 and passageway review separately.", "determination", 1, false⟩
  | .hydronicStaticLoad => ⟨"2023 ORSC", "M2101.29.1",
    "Hydronic piping hydrostatic resistance",
    "Review pressure piping jurisdiction, administrator determinations, design loads and the full M2103.4 test separately. The IFC system assignment establishes only the service path.", "determination", 1, false⟩
  | .hydronicDynamicLoad => ⟨"2023 ORSC", "M2101.29.1",
    "Hydronic piping hydrodynamic resistance",
    "Review pressure piping jurisdiction, administrator determinations, design loads and the full M2103.4 test separately. The IFC system assignment establishes only the service path.", "determination", 1, false⟩
  | .hydronicBuoyancy => ⟨"2023 ORSC", "M2101.29.1",
    "Hydronic piping buoyancy resistance",
    "Review pressure piping jurisdiction, administrator determinations, design loads and the full M2103.4 test separately. The IFC system assignment establishes only the service path.", "determination", 1, false⟩
  | .hydronicLoopStatic => ⟨"2023 ORSC", "M2105.22.1",
    "Ground loop hydrostatic resistance",
    "Review pressure piping jurisdiction, administrator determinations, design loads and the full M2103.4 test separately. The IFC system assignment establishes only the service path.", "determination", 1, false⟩
  | .hydronicLoopDynamic => ⟨"2023 ORSC", "M2105.22.1",
    "Ground loop hydrodynamic resistance",
    "Review pressure piping jurisdiction, administrator determinations, design loads and the full M2103.4 test separately. The IFC system assignment establishes only the service path.", "determination", 1, false⟩
  | .hydronicLoopBuoyancy => ⟨"2023 ORSC", "M2105.22.1",
    "Ground loop buoyancy resistance",
    "Review pressure piping jurisdiction, administrator determinations, design loads and the full M2103.4 test separately. The IFC system assignment establishes only the service path.", "determination", 1, false⟩
  | .hydronicPriorTest => ⟨"2023 ORSC", "M2103.5",
    "Floor heating pressure test before placement",
    "Review pressure piping jurisdiction, administrator determinations, design loads and the full M2103.4 test separately. The IFC system assignment establishes only the service path.", "determination", 1, false⟩
  | .hydronicPour => ⟨"2023 ORSC", "M2103.5",
    "Operating pressure during concrete placement",
    "Review pressure piping jurisdiction, administrator determinations, design loads and the full M2103.4 test separately. The IFC system assignment establishes only the service path.", "determination", 1, false⟩
  | .oilStorageQuantity => ⟨"2023 ORSC", "M2201.2",
    "Indoor fuel oil storage total",
    "One building and all indoor fuel oil supply tanks. Review the applicable NFPA 31 edition, other uses, fire limits and tank installation separately.", "determination", 1, false⟩
  | .oilTankListing => ⟨"2023 ORSC", "M2201.1",
    "Fuel oil supply tank listing",
    "Regulated fuel oil supply tanks only. Confirm R101.2 scope, flood requirements, storage totals and external standards separately.", "determination", 1, false⟩
  | .oilTankLabel => ⟨"2023 ORSC", "M2201.1",
    "Fuel oil supply tank label",
    "Regulated fuel oil supply tanks only. Confirm R101.2 scope, flood requirements, storage totals and external standards separately.", "determination", 1, false⟩
  | .oilTankIndoor => ⟨"2023 ORSC", "M2201.1",
    "Indoor oil tank product review",
    "Regulated fuel oil supply tanks only. Confirm R101.2 scope, flood requirements, storage totals and external standards separately.", "determination", 1, false⟩
  | .oilTankSupports => ⟨"2023 ORSC", "M2201.2",
    "Indoor fuel tank support construction",
    "Regulated fuel oil supply tanks only. Confirm R101.2 scope, flood requirements, storage totals and external standards separately.", "determination", 1, false⟩
  | .oilTankStability => ⟨"2023 ORSC", "M2201.2",
    "Indoor fuel tank stability",
    "Regulated fuel oil supply tanks only. Confirm R101.2 scope, flood requirements, storage totals and external standards separately.", "determination", 1, false⟩
  | .oilTankFoundation => ⟨"2023 ORSC", "M2201.3",
    "Buried oil tank excavation",
    "Regulated fuel oil supply tanks only. Confirm R101.2 scope, flood requirements, storage totals and external standards separately.", "determination", 1, false⟩
  | .residentialHeaterFlood => ⟨"2023 ORSC", "M2001.4",
    "Water heater and controls flood protection",
    "One reviewed installation and heating method. Confirm state boiler jurisdiction, product scope, alternative approvals and the applicable editions of all referenced standards.", "determination", 1, false⟩
  | .residentialHeaterInstructions => ⟨"2023 ORSC", "M2005.1",
    "Water heater installation instructions",
    "One reviewed installation and heating method. Confirm state boiler jurisdiction, product scope, alternative approvals and the applicable editions of all referenced standards.", "determination", 1, false⟩
  | .residentialHeaterPlumbing => ⟨"2023 ORSC", "M2005.1",
    "Water heater plumbing and residential review",
    "One reviewed installation and heating method. Confirm state boiler jurisdiction, product scope, alternative approvals and the applicable editions of all referenced standards.", "determination", 1, false⟩
  | .residentialHeaterAttic => ⟨"2023 ORSC", "M2005.1",
    "Water heater attic review",
    "One reviewed installation and heating method. Confirm state boiler jurisdiction, product scope, alternative approvals and the applicable editions of all referenced standards.", "determination", 1, false⟩
  | .residentialHeaterGas => ⟨"2023 ORSC", "M2005.1",
    "Gas water heater review",
    "One reviewed installation and heating method. Confirm state boiler jurisdiction, product scope, alternative approvals and the applicable editions of all referenced standards.", "determination", 1, false⟩
  | .residentialHeaterElectric => ⟨"2023 ORSC", "M2005.1",
    "Domestic electric water heater review",
    "One reviewed installation and heating method. Confirm state boiler jurisdiction, product scope, alternative approvals and the applicable editions of all referenced standards.", "determination", 1, false⟩
  | .residentialHeaterOil => ⟨"2023 ORSC", "M2005.1",
    "Oil water heater review",
    "One reviewed installation and heating method. Confirm state boiler jurisdiction, product scope, alternative approvals and the applicable editions of all referenced standards.", "determination", 1, false⟩
  | .residentialHeaterSolar => ⟨"2023 ORSC", "M2005.1",
    "Solar thermal water heater review",
    "One reviewed installation and heating method. Confirm state boiler jurisdiction, product scope, alternative approvals and the applicable editions of all referenced standards.", "determination", 1, false⟩
  | .residentialHeaterSolid => ⟨"2023 ORSC", "M2005.1",
    "Solid fuel water heater review",
    "One reviewed installation and heating method. Confirm state boiler jurisdiction, product scope, alternative approvals and the applicable editions of all referenced standards.", "determination", 1, false⟩
  | .residentialHeaterPoolInstructions => ⟨"2023 ORSC", "M2006.1",
    "Pool and spa heater installation instructions",
    "One reviewed installation and heating method. Confirm state boiler jurisdiction, product scope, alternative approvals and the applicable editions of all referenced standards.", "determination", 1, false⟩
  | .residentialHeaterPoolOil => ⟨"2023 ORSC", "M2006.1",
    "Oil pool heater review",
    "One reviewed installation and heating method. Confirm state boiler jurisdiction, product scope, alternative approvals and the applicable editions of all referenced standards.", "determination", 1, false⟩
  | .residentialHeaterPoolElectric => ⟨"2023 ORSC", "M2006.1",
    "Electric pool and spa heater review",
    "One reviewed installation and heating method. Confirm state boiler jurisdiction, product scope, alternative approvals and the applicable editions of all referenced standards.", "determination", 1, false⟩
  | .residentialHeaterHeatPump => ⟨"2023 ORSC", "M2006.1",
    "Pool and spa heat pump product review",
    "One reviewed installation and heating method. Confirm state boiler jurisdiction, product scope, alternative approvals and the applicable editions of all referenced standards.", "determination", 1, false⟩
  | .solarLoopRelief => ⟨"2023 ORSC", "M2301.2.3",
    "Collector relief protection",
    "One nonpotable thermal collector and one relief valve. Verify remaining components, referenced standards and installation separately.", "determination", 1, false⟩
  | .solarLoopIsolation => ⟨"2023 ORSC", "M2301.2.3",
    "Continuous relief access in the solar loop",
    "One nonpotable thermal collector and one relief valve. Verify remaining components, referenced standards and installation separately.", "determination", 1, false⟩
  | .solarLoopIndirectValve => ⟨"2023 ORSC", "M2301.2.3",
    "Indirect solar loop relief valve standard",
    "One nonpotable thermal collector and one relief valve. Verify remaining components, referenced standards and installation separately.", "determination", 1, false⟩
  | .solarLoopPressure => ⟨"2023 ORSC", "M2301.2.3",
    "Collector working pressure versus relief setting",
    "One nonpotable thermal collector and one relief valve. Verify remaining components, referenced standards and installation separately.", "determination", 1, false⟩
  | .solarLoopWinter => ⟨"2023 ORSC", "M2301.2.6",
    "Collector freeze protection at winter design conditions",
    "One nonpotable thermal collector and one relief valve. Verify remaining components, referenced standards and installation separately.", "determination", 1, false⟩
  | .solarLoopFreezeStandard => ⟨"2023 ORSC", "M2301.2.6",
    "Solar freeze protection standard",
    "One nonpotable thermal collector and one relief valve. Verify remaining components, referenced standards and installation separately.", "determination", 1, false⟩
  | .solarLoopDrainBack => ⟨"2023 ORSC", "M2301.2.6",
    "Solar drain-back review",
    "One nonpotable thermal collector and one relief valve. Verify remaining components, referenced standards and installation separately.", "determination", 1, false⟩
  | .solarLoopFreezeValve => ⟨"2023 ORSC", "M2301.2.6",
    "Solar freeze valve review",
    "One nonpotable thermal collector and one relief valve. Verify remaining components, referenced standards and installation separately.", "determination", 1, false⟩
  | .solarReadyPanelSize => ⟨"2023 ORSC", "R324.7.3",
    "Panel junction box minimum dimensions",
    "New qualifying residential construction, main panel and attic raceway survey. Review square shape, measurement basis, official exceptions and other pathways separately.", "determination", 1, false⟩
  | .solarReadyPanelMetal => ⟨"2023 ORSC", "R324.7.3",
    "Panel junction box and cover materials",
    "New qualifying residential construction, main panel and attic raceway survey. Review square shape, measurement basis, official exceptions and other pathways separately.", "determination", 1, false⟩
  | .solarReadyDistance => ⟨"2023 ORSC", "R324.7.3",
    "Panel junction box proximity",
    "New qualifying residential construction, main panel and attic raceway survey. Review square shape, measurement basis, official exceptions and other pathways separately.", "determination", 1, false⟩
  | .solarReadyRaceway => ⟨"2023 ORSC", "R324.7.3",
    "Attic raceway construction and pull string",
    "New qualifying residential construction, main panel and attic raceway survey. Review square shape, measurement basis, official exceptions and other pathways separately.", "determination", 1, false⟩
  | .solarReadySize => ⟨"2023 ORSC", "R324.7.3",
    "Solar raceway nominal size",
    "New qualifying residential construction, main panel and attic raceway survey. Review square shape, measurement basis, official exceptions and other pathways separately.", "determination", 1, false⟩
  | .solarReadyAtticAccess => ⟨"2023 ORSC", "R324.7.3",
    "Attic solar termination access",
    "New qualifying residential construction, main panel and attic raceway survey. Review square shape, measurement basis, official exceptions and other pathways separately.", "determination", 1, false⟩
  | .solarReadyClearance => ⟨"2023 ORSC", "R324.7.3",
    "Attic solar termination vertical clearance",
    "New qualifying residential construction, main panel and attic raceway survey. Review square shape, measurement basis, official exceptions and other pathways separately.", "determination", 1, false⟩
  | .solarReadyAtticSize => ⟨"2023 ORSC", "R324.7.3",
    "Attic junction box minimum dimensions",
    "New qualifying residential construction, main panel and attic raceway survey. Review square shape, measurement basis, official exceptions and other pathways separately.", "determination", 1, false⟩
  | .solarReadyAtticMetal => ⟨"2023 ORSC", "R324.7.3",
    "Covered metal attic junction box",
    "New qualifying residential construction, main panel and attic raceway survey. Review square shape, measurement basis, official exceptions and other pathways separately.", "determination", 1, false⟩
  | .solarReadyInsulation => ⟨"2023 ORSC", "R324.7.3",
    "Attic junction box clearance above insulation",
    "New qualifying residential construction, main panel and attic raceway survey. Review square shape, measurement basis, official exceptions and other pathways separately.", "determination", 1, false⟩
  | .solarReadyMarking => ⟨"2023 ORSC", "R324.7.3",
    "Attic solar box identification",
    "New qualifying residential construction, main panel and attic raceway survey. Review square shape, measurement basis, official exceptions and other pathways separately.", "determination", 1, false⟩
  | .solarReadyReservation => ⟨"2023 ORSC", "R324.7.4",
    "Future solar dual-pole breaker reservation",
    "New qualifying residential construction, main panel and attic raceway survey. Review square shape, measurement basis, official exceptions and other pathways separately.", "determination", 1, false⟩
  | .solarReadyLabel => ⟨"2023 ORSC", "R324.7.4",
    "Future solar breaker space identification",
    "New qualifying residential construction, main panel and attic raceway survey. Review square shape, measurement basis, official exceptions and other pathways separately.", "determination", 1, false⟩
  | .pvLocationZoning => ⟨"2023 ORSC", "R324.6.1",
    "Local zoning for rooftop PV",
    "One surveyed rooftop system. Verify complete footprints, municipal review, valley extension interpretation and other access rules separately.", "determination", 1, false⟩
  | .pvLocationFlood => ⟨"2023 ORSC", "R324.6.2",
    "PV flood hazard review",
    "One surveyed rooftop system. Verify complete footprints, municipal review, valley extension interpretation and other access rules separately.", "determination", 1, false⟩
  | .pvLocationEgress => ⟨"2023 ORSC", "R324.6.3",
    "PV clearance of required egress",
    "One surveyed rooftop system. Verify complete footprints, municipal review, valley extension interpretation and other access rules separately.", "determination", 1, false⟩
  | .pvLocationEscape => ⟨"2023 ORSC", "R324.6.3",
    "PV clearance at escape and rescue openings",
    "One surveyed rooftop system. Verify complete footprints, municipal review, valley extension interpretation and other access rules separately.", "determination", 1, false⟩
  | .pvLocationLight => ⟨"2023 ORSC", "R324.6.4",
    "PV effect on required light",
    "One surveyed rooftop system. Verify complete footprints, municipal review, valley extension interpretation and other access rules separately.", "determination", 1, false⟩
  | .pvLocationVentilation => ⟨"2023 ORSC", "R324.6.4",
    "PV effect on required ventilation",
    "One surveyed rooftop system. Verify complete footprints, municipal review, valley extension interpretation and other access rules separately.", "determination", 1, false⟩
  | .pvLocationFeatures => ⟨"2023 ORSC", "R324.6.5",
    "Rooftop feature function with PV",
    "One surveyed rooftop system. Verify complete footprints, municipal review, valley extension interpretation and other access rules separately.", "determination", 1, false⟩
  | .pvLocationEquipment => ⟨"2023 ORSC", "R324.6.6",
    "PV separation from serviceable mechanical equipment",
    "One surveyed rooftop system. Verify complete footprints, municipal review, valley extension interpretation and other access rules separately.", "determination", 1, false⟩
  | .pvLocationMechanical => ⟨"2023 ORSC", "R324.6.6",
    "PV mechanical requirements review",
    "One surveyed rooftop system. Verify complete footprints, municipal review, valley extension interpretation and other access rules separately.", "determination", 1, false⟩
  | .pvLocationDrainage => ⟨"2023 ORSC", "R324.6.7",
    "PV obstruction of roof drainage",
    "One surveyed rooftop system. Verify complete footprints, municipal review, valley extension interpretation and other access rules separately.", "determination", 1, false⟩
  | .pvLocationValleySupports => ⟨"2023 ORSC", "R324.6.7",
    "PV supports and penetrations near valleys",
    "One surveyed rooftop system. Verify complete footprints, municipal review, valley extension interpretation and other access rules separately.", "determination", 1, false⟩
  | .pvLocationValleyHeight => ⟨"2023 ORSC", "R324.6.7",
    "Vertical clearance under PV at a valley",
    "One surveyed rooftop system. Verify complete footprints, municipal review, valley extension interpretation and other access rules separately.", "determination", 1, false⟩
  | .pvPathSides => ⟨"2023 ORSC", "R324.6.8.1",
    "Ordinary PV perimeter pathway width on three sides",
    "One solar plane and array with a reviewed common attic. Verify all slopes, survey conventions, alternative approvals and townhouse grouping independently.", "determination", 1, false⟩
  | .pvPathSupport => ⟨"2023 ORSC", "R324.6.8.1",
    "PV firefighter pathway structural support",
    "One solar plane and array with a reviewed common attic. Verify all slopes, survey conventions, alternative approvals and townhouse grouping independently.", "determination", 1, false⟩
  | .pvPathBottom => ⟨"2023 ORSC", "R324.6.8.1",
    "Steep PV roof lower edge restriction",
    "One solar plane and array with a reviewed common attic. Verify all slopes, survey conventions, alternative approvals and townhouse grouping independently.", "determination", 1, false⟩
  | .pvPathRidge => ⟨"2023 ORSC", "R324.6.8.1",
    "Reduced PV access along both ridge sides",
    "One solar plane and array with a reviewed common attic. Verify all slopes, survey conventions, alternative approvals and townhouse grouping independently.", "determination", 1, false⟩
  | .pvPathTraverse => ⟨"2023 ORSC", "R324.6.8.1",
    "PV ridge to eave route above quarter coverage",
    "One solar plane and array with a reviewed common attic. Verify all slopes, survey conventions, alternative approvals and townhouse grouping independently.", "determination", 1, false⟩
  | .pvPathIntermediate => ⟨"2023 ORSC", "R324.6.8.2",
    "PV intermediate pathway width",
    "One solar plane and array with a reviewed common attic. Verify all slopes, survey conventions, alternative approvals and townhouse grouping independently.", "determination", 1, false⟩
  | .pvPathSpacing => ⟨"2023 ORSC", "R324.6.8.2",
    "Maximum continuous PV array span between paths",
    "One solar plane and array with a reviewed common attic. Verify all slopes, survey conventions, alternative approvals and townhouse grouping independently.", "determination", 1, false⟩
  | .pvPathBlocks => ⟨"2023 ORSC", "R324.6.8.2",
    "Maximum uninterrupted PV array area",
    "One solar plane and array with a reviewed common attic. Verify all slopes, survey conventions, alternative approvals and townhouse grouping independently.", "determination", 1, false⟩
  | .pvPathCutouts => ⟨"2023 ORSC", "R324.6.8.2.1",
    "Adjacent cutouts for PV intermediate paths",
    "One solar plane and array with a reviewed common attic. Verify all slopes, survey conventions, alternative approvals and townhouse grouping independently.", "determination", 1, false⟩
  | .pvPathReach => ⟨"2023 ORSC", "R324.6.8.2.1",
    "Maximum PV path distance to a cutout",
    "One solar plane and array with a reviewed common attic. Verify all slopes, survey conventions, alternative approvals and townhouse grouping independently.", "determination", 1, false⟩
  | .pvPathValley => ⟨"2023 ORSC", "R324.6.8.3",
    "PV pathway separation from roof valleys",
    "One solar plane and array with a reviewed common attic. Verify all slopes, survey conventions, alternative approvals and townhouse grouping independently.", "determination", 1, false⟩
  | .pvPathDisconnect => ⟨"2023 ORSC", "R324.6.8.4.1",
    "PV disconnect location outside access routes",
    "One solar plane and array with a reviewed common attic. Verify all slopes, survey conventions, alternative approvals and townhouse grouping independently.", "determination", 1, false⟩
  | .pvPathJunction => ⟨"2023 ORSC", "R324.6.8.4.1",
    "PV junction box location outside access routes",
    "One solar plane and array with a reviewed common attic. Verify all slopes, survey conventions, alternative approvals and townhouse grouping independently.", "determination", 1, false⟩
  | .pvPathCombiner => ⟨"2023 ORSC", "R324.6.8.4.1",
    "PV combiner location outside access routes",
    "One solar plane and array with a reviewed common attic. Verify all slopes, survey conventions, alternative approvals and townhouse grouping independently.", "determination", 1, false⟩
  | .pvPathGutters => ⟨"2023 ORSC", "R324.6.8.4.1",
    "PV electrical gutter location outside access routes",
    "One solar plane and array with a reviewed common attic. Verify all slopes, survey conventions, alternative approvals and townhouse grouping independently.", "determination", 1, false⟩
  | .pvPathRaceways => ⟨"2023 ORSC", "R324.6.8.4.2",
    "PV raceways on required paths",
    "One solar plane and array with a reviewed common attic. Verify all slopes, survey conventions, alternative approvals and townhouse grouping independently.", "determination", 1, false⟩
  | .pvRoofModuleListing => ⟨"2023 ORSC", "R324.3.1",
    "PV module listing and label",
    "Selected residential PV roof conditions. Prescriptive findings cover the US checklist route on an existing roof only. Verify loading, permit, mounting detail and remaining conditions independently.", "determination", 1, false⟩
  | .pvRoofInverter => ⟨"2023 ORSC", "R324.3.1",
    "PV inverter listing and label",
    "Selected residential PV roof conditions. Prescriptive findings cover the US checklist route on an existing roof only. Verify loading, permit, mounting detail and remaining conditions independently.", "determination", 1, false⟩
  | .pvRoofRack => ⟨"2023 ORSC", "R324.3.1",
    "PV racking and attachment authorization",
    "Selected residential PV roof conditions. Prescriptive findings cover the US checklist route on an existing roof only. Verify loading, permit, mounting detail and remaining conditions independently.", "determination", 1, false⟩
  | .pvRoofCorrosion => ⟨"2023 ORSC", "R324.3.1.1",
    "Weather-exposed PV components",
    "Selected residential PV roof conditions. Prescriptive findings cover the US checklist route on an existing roof only. Verify loading, permit, mounting detail and remaining conditions independently.", "determination", 1, false⟩
  | .pvRoofSnow => ⟨"2023 ORSC", "R324.4.1",
    "Prescriptive PV ground snow limit",
    "Selected residential PV roof conditions. Prescriptive findings cover the US checklist route on an existing roof only. Verify loading, permit, mounting detail and remaining conditions independently.", "determination", 1, false⟩
  | .pvRoofExposure => ⟨"2023 ORSC", "R324.4.1",
    "Prescriptive PV wind exposure",
    "Selected residential PV roof conditions. Prescriptive findings cover the US checklist route on an existing roof only. Verify loading, permit, mounting detail and remaining conditions independently.", "determination", 1, false⟩
  | .pvRoofFraming => ⟨"2023 ORSC", "R324.4.1",
    "Existing PV roof rafter spacing",
    "Selected residential PV roof conditions. Prescriptive findings cover the US checklist route on an existing roof only. Verify loading, permit, mounting detail and remaining conditions independently.", "determination", 1, false⟩
  | .pvRoofStructure => ⟨"2023 ORSC", "R324.4.1",
    "PV roof framing and bracing review",
    "Selected residential PV roof conditions. Prescriptive findings cover the US checklist route on an existing roof only. Verify loading, permit, mounting detail and remaining conditions independently.", "determination", 1, false⟩
  | .pvRoofCovering => ⟨"2023 ORSC", "R324.4.1",
    "Prescriptive PV roof covering eligibility",
    "Selected residential PV roof conditions. Prescriptive findings cover the US checklist route on an existing roof only. Verify loading, permit, mounting detail and remaining conditions independently.", "determination", 1, false⟩
  | .pvRoofLoad => ⟨"2023 ORSC", "R324.4.1",
    "Combined PV dead load on the roof",
    "Selected residential PV roof conditions. Prescriptive findings cover the US checklist route on an existing roof only. Verify loading, permit, mounting detail and remaining conditions independently.", "determination", 1, false⟩
  | .pvRoofHeight => ⟨"2023 ORSC", "R324.4.1",
    "Prescriptive PV module height",
    "Selected residential PV roof conditions. Prescriptive findings cover the US checklist route on an existing roof only. Verify loading, permit, mounting detail and remaining conditions independently.", "determination", 1, false⟩
  | .pvRoofInstallation => ⟨"2023 ORSC", "R324.4.1",
    "Reviewed prescriptive PV installation detail",
    "Selected residential PV roof conditions. Prescriptive findings cover the US checklist route on an existing roof only. Verify loading, permit, mounting detail and remaining conditions independently.", "determination", 1, false⟩
  | .pvRoofDirect => ⟨"2023 ORSC", "R324.4.1",
    "PV fastening to roof framing or blocking",
    "Selected residential PV roof conditions. Prescriptive findings cover the US checklist route on an existing roof only. Verify loading, permit, mounting detail and remaining conditions independently.", "determination", 1, false⟩
  | .pvRoofSpacing => ⟨"2023 ORSC", "R324.4.1",
    "PV direct attachment spacing under site conditions",
    "Selected residential PV roof conditions. Prescriptive findings cover the US checklist route on an existing roof only. Verify loading, permit, mounting detail and remaining conditions independently.", "determination", 1, false⟩
  | .pvRoofSeam => ⟨"2023 ORSC", "R324.4.1",
    "Standing seam PV mounting method",
    "Selected residential PV roof conditions. Prescriptive findings cover the US checklist route on an existing roof only. Verify loading, permit, mounting detail and remaining conditions independently.", "determination", 1, false⟩
  | .pvRoofClampRange => ⟨"2023 ORSC", "R324.4.1",
    "Standing seam clamp spacing range",
    "Selected residential PV roof conditions. Prescriptive findings cover the US checklist route on an existing roof only. Verify loading, permit, mounting detail and remaining conditions independently.", "determination", 1, false⟩
  | .pvRoofClampArea => ⟨"2023 ORSC", "R324.4.1",
    "Area served by a standing seam clamp",
    "Selected residential PV roof conditions. Prescriptive findings cover the US checklist route on an existing roof only. Verify loading, permit, mounting detail and remaining conditions independently.", "determination", 1, false⟩
  | .pvRoofUplift => ⟨"2023 ORSC", "R324.4.1",
    "Standing seam clamp uplift capacity",
    "Selected residential PV roof conditions. Prescriptive findings cover the US checklist route on an existing roof only. Verify loading, permit, mounting detail and remaining conditions independently.", "determination", 1, false⟩
  | .pvRoofSteel => ⟨"2023 ORSC", "R324.4.1",
    "Standing seam steel thickness",
    "Selected residential PV roof conditions. Prescriptive findings cover the US checklist route on an existing roof only. Verify loading, permit, mounting detail and remaining conditions independently.", "determination", 1, false⟩
  | .pvRoofPanelWidth => ⟨"2023 ORSC", "R324.4.1",
    "Standing seam roofing panel width",
    "Selected residential PV roof conditions. Prescriptive findings cover the US checklist route on an existing roof only. Verify loading, permit, mounting detail and remaining conditions independently.", "determination", 1, false⟩
  | .pvRoofFasteners => ⟨"2023 ORSC", "R324.4.1",
    "Standing seam panel fasteners",
    "Selected residential PV roof conditions. Prescriptive findings cover the US checklist route on an existing roof only. Verify loading, permit, mounting detail and remaining conditions independently.", "determination", 1, false⟩
  | .pvRoofSheathing => ⟨"2023 ORSC", "R324.4.1",
    "Standing seam sheathing and nailing",
    "Selected residential PV roof conditions. Prescriptive findings cover the US checklist route on an existing roof only. Verify loading, permit, mounting detail and remaining conditions independently.", "determination", 1, false⟩
  | .pvRoofLoadCases => ⟨"2023 ORSC", "R324.4.1.1",
    "Covered and uncovered roof load review",
    "Selected residential PV roof conditions. Prescriptive findings cover the US checklist route on an existing roof only. Verify loading, permit, mounting detail and remaining conditions independently.", "determination", 1, false⟩
  | .pvRoofWind => ⟨"2023 ORSC", "R324.4.1.2",
    "PV component and cladding wind review",
    "Selected residential PV roof conditions. Prescriptive findings cover the US checklist route on an existing roof only. Verify loading, permit, mounting detail and remaining conditions independently.", "determination", 1, false⟩
  | .pvRoofFire => ⟨"2023 ORSC", "R324.4.2",
    "PV fire classification",
    "Selected residential PV roof conditions. Prescriptive findings cover the US checklist route on an existing roof only. Verify loading, permit, mounting detail and remaining conditions independently.", "determination", 1, false⟩
  | .pvRoofPenetrations => ⟨"2023 ORSC", "R324.4.3",
    "PV roof penetration flashing and sealing",
    "Selected residential PV roof conditions. Prescriptive findings cover the US checklist route on an existing roof only. Verify loading, permit, mounting detail and remaining conditions independently.", "determination", 1, false⟩
  | .gasRegulatorImpact => ⟨"2023 ORSC", "G2421.3",
    "Outdoor regulator impact protection",
    "Reviewed Chapter 24 LP second-stage or two-psi regulator only. Verify NFPA classification, exclusions, other vents and manufacturer instructions separately.", "determination", 1, false⟩
  | .gasRegulatorOpening => ⟨"2023 ORSC", "G2421.3",
    "Horizontal vent clearance to lower openings",
    "Reviewed Chapter 24 LP second-stage or two-psi regulator only. Verify NFPA classification, exclusions, other vents and manufacturer instructions separately.", "determination", 1, false⟩
  | .gasRegulatorHazard => ⟨"2023 ORSC", "G2421.3",
    "Vent separation from ignition and air inlets",
    "Reviewed Chapter 24 LP second-stage or two-psi regulator only. Verify NFPA classification, exclusions, other vents and manufacturer instructions separately.", "determination", 1, false⟩
  | .gasRegulatorVentReview => ⟨"2023 ORSC", "G2421.3",
    "Referenced regulator vent review",
    "Reviewed Chapter 24 LP second-stage or two-psi regulator only. Verify NFPA classification, exclusions, other vents and manufacturer instructions separately.", "determination", 1, false⟩
  | .gasRegulatorMaterial => ⟨"2023 ORSC", "G2421.4.1",
    "Relief vent material review",
    "Reviewed Chapter 24 LP second-stage or two-psi regulator only. Verify NFPA classification, exclusions, other vents and manufacturer instructions separately.", "determination", 1, false⟩
  | .gasRegulatorSize => ⟨"2023 ORSC", "G2421.4.1",
    "Vent line size relative to the connection",
    "Reviewed Chapter 24 LP second-stage or two-psi regulator only. Verify NFPA classification, exclusions, other vents and manufacturer instructions separately.", "determination", 1, false⟩
  | .gasRegulatorOutlet => ⟨"2023 ORSC", "G2421.4.1",
    "Relief vent destination",
    "Reviewed Chapter 24 LP second-stage or two-psi regulator only. Verify NFPA classification, exclusions, other vents and manufacturer instructions separately.", "determination", 1, false⟩
  | .gasRegulatorIndependent => ⟨"2023 ORSC", "G2421.4.1",
    "Dedicated vent routing",
    "Reviewed Chapter 24 LP second-stage or two-psi regulator only. Verify NFPA classification, exclusions, other vents and manufacturer instructions separately.", "determination", 1, false⟩
  | .gasRegulatorLength => ⟨"2023 ORSC", "G2421.4.1",
    "Regulator vent length against instructions",
    "Reviewed Chapter 24 LP second-stage or two-psi regulator only. Verify NFPA classification, exclusions, other vents and manufacturer instructions separately.", "determination", 1, false⟩
  | .gasHoldActivation => ⟨"2023 ORSC", "G2401.2.1",
    "Prior approval for documented meter activation",
    "Completed permanent Chapter 24 segment records only. Verify fuel, authority, exceptions and approvals independently. No authorization to conduct testing or activate service.", "determination", 1, false⟩
  | .gasHoldVisual => ⟨"2023 ORSC", "G2417.1.1",
    "Visual examination record",
    "Completed permanent Chapter 24 segment records only. Verify fuel, authority, exceptions and approvals independently. No authorization to conduct testing or activate service.", "determination", 1, false⟩
  | .gasHoldRough => ⟨"2023 ORSC", "G2417.1.1.1",
    "Rough inspection sequence and determinations",
    "Completed permanent Chapter 24 segment records only. Verify fuel, authority, exceptions and approvals independently. No authorization to conduct testing or activate service.", "determination", 1, false⟩
  | .gasHoldFinalStage => ⟨"2023 ORSC", "G2417.1.1.2",
    "Final inspection sequence",
    "Completed permanent Chapter 24 segment records only. Verify fuel, authority, exceptions and approvals independently. No authorization to conduct testing or activate service.", "determination", 1, false⟩
  | .gasHoldInstrument => ⟨"2023 ORSC", "G2417.4",
    "Instrument suitability and calibration record",
    "Completed permanent Chapter 24 segment records only. Verify fuel, authority, exceptions and approvals independently. No authorization to conduct testing or activate service.", "determination", 1, false⟩
  | .gasHoldIsolation => ⟨"2023 ORSC", "G2417.4",
    "Source isolation record",
    "Completed permanent Chapter 24 segment records only. Verify fuel, authority, exceptions and approvals independently. No authorization to conduct testing or activate service.", "determination", 1, false⟩
  | .gasHoldGauge => ⟨"2023 ORSC", "G2417.4",
    "Upper service band mechanical gauge scale",
    "Completed permanent Chapter 24 segment records only. Verify fuel, authority, exceptions and approvals independently. No authorization to conduct testing or activate service.", "determination", 1, false⟩
  | .gasHoldListing => ⟨"2023 ORSC", "G2417.4",
    "Mechanical gauge listing review",
    "Completed permanent Chapter 24 segment records only. Verify fuel, authority, exceptions and approvals independently. No authorization to conduct testing or activate service.", "determination", 1, false⟩
  | .gasHoldPressure => ⟨"2023 ORSC", "G2417.4.1",
    "Recorded minimum pressure for the reviewed segment",
    "Completed permanent Chapter 24 segment records only. Verify fuel, authority, exceptions and approvals independently. No authorization to conduct testing or activate service.", "determination", 1, false⟩
  | .gasHoldDuration => ⟨"2023 ORSC", "G2417.4.1",
    "Recorded pressure hold duration",
    "Completed permanent Chapter 24 segment records only. Verify fuel, authority, exceptions and approvals independently. No authorization to conduct testing or activate service.", "determination", 1, false⟩
  | .gasHoldDrop => ⟨"2023 ORSC", "G2417.4.1",
    "Lower band nonwelded pressure loss observation",
    "Completed permanent Chapter 24 segment records only. Verify fuel, authority, exceptions and approvals independently. No authorization to conduct testing or activate service.", "determination", 1, false⟩
  | .gasPipeBonding => ⟨"2023 ORSC", "G2411.1",
    "Electrical bonding review for gas piping",
    "One homogeneous permanent natural gas or downstream LP segment with reviewed joint, material and exceptions. Verify unshown clauses and referenced standards separately.", "determination", 1, false⟩
  | .gasPipeMarking => ⟨"2023 ORSC", "G2412.9",
    "Manufacturer identification on a pipe length",
    "One homogeneous permanent natural gas or downstream LP segment with reviewed joint, material and exceptions. Verify unshown clauses and referenced standards separately.", "determination", 1, false⟩
  | .gasPipeStandards => ⟨"2023 ORSC", "G2412.10",
    "Piping material standards and performance",
    "One homogeneous permanent natural gas or downstream LP segment with reviewed joint, material and exceptions. Verify unshown clauses and referenced standards separately.", "determination", 1, false⟩
  | .gasPipeSizing => ⟨"2023 ORSC", "G2413.3",
    "Documented gas pipe sizing method",
    "One homogeneous permanent natural gas or downstream LP segment with reviewed joint, material and exceptions. Verify unshown clauses and referenced standards separately.", "determination", 1, false⟩
  | .gasPipeSealant => ⟨"2023 ORSC", "G2414.8.3",
    "Threaded joint sealant presence",
    "One homogeneous permanent natural gas or downstream LP segment with reviewed joint, material and exceptions. Verify unshown clauses and referenced standards separately.", "determination", 1, false⟩
  | .gasPipeSealProperties => ⟨"2023 ORSC", "G2414.8.3",
    "Threaded joint sealant compatibility",
    "One homogeneous permanent natural gas or downstream LP segment with reviewed joint, material and exceptions. Verify unshown clauses and referenced standards separately.", "determination", 1, false⟩
  | .gasPipeConcealed => ⟨"2023 ORSC", "G2415.5",
    "Concealed fitting type or listing",
    "One homogeneous permanent natural gas or downstream LP segment with reviewed joint, material and exceptions. Verify unshown clauses and referenced standards separately.", "determination", 1, false⟩
  | .gasPipeZinc => ⟨"2023 ORSC", "G2415.11.1",
    "Underground steel protection beyond zinc alone",
    "One homogeneous permanent natural gas or downstream LP segment with reviewed joint, material and exceptions. Verify unshown clauses and referenced standards separately.", "determination", 1, false⟩
  | .gasPipeCorrosion => ⟨"2023 ORSC", "G2415.11.2",
    "Underground steel corrosion protection route",
    "One homogeneous permanent natural gas or downstream LP segment with reviewed joint, material and exceptions. Verify unshown clauses and referenced standards separately.", "determination", 1, false⟩
  | .gasPipePlasticLocation => ⟨"2023 ORSC", "G2415.17.1",
    "Outdoor and underground location for plastic gas pipe",
    "One homogeneous permanent natural gas or downstream LP segment with reviewed joint, material and exceptions. Verify unshown clauses and referenced standards separately.", "determination", 1, false⟩
  | .gasPipeFootprint => ⟨"2023 ORSC", "G2415.17.1",
    "Plastic gas pipe below a building or slab",
    "One homogeneous permanent natural gas or downstream LP segment with reviewed joint, material and exceptions. Verify unshown clauses and referenced standards separately.", "determination", 1, false⟩
  | .gasPipePressure => ⟨"2023 ORSC", "G2415.17.1",
    "Plastic pipe operating pressure for the reviewed fuel",
    "One homogeneous permanent natural gas or downstream LP segment with reviewed joint, material and exceptions. Verify unshown clauses and referenced standards separately.", "determination", 1, false⟩
  | .gasPipeSupports => ⟨"2023 ORSC", "G2418.2",
    "Support selection and capacity",
    "One homogeneous permanent natural gas or downstream LP segment with reviewed joint, material and exceptions. Verify unshown clauses and referenced standards separately.", "determination", 1, false⟩
  | .gasPipeVibration => ⟨"2023 ORSC", "G2418.2",
    "Support spacing and vibration control",
    "One homogeneous permanent natural gas or downstream LP segment with reviewed joint, material and exceptions. Verify unshown clauses and referenced standards separately.", "determination", 1, false⟩
  | .garageApplianceAnchorage => ⟨"2023 ORSC", "M1307.2",
    "Fixed heating appliance anchorage",
    "Reviewed residential heating unit only. Confirm applicable chapters, exception text, actual ignition point, vehicle exposure and referenced approvals separately.", "determination", 1, false⟩
  | .garageApplianceMechanicalIgnition => ⟨"2023 ORSC", "M1307.3",
    "Mechanical garage ignition elevation",
    "Reviewed residential heating unit only. Confirm applicable chapters, exception text, actual ignition point, vehicle exposure and referenced approvals separately.", "determination", 1, false⟩
  | .garageApplianceBarrier => ⟨"2023 ORSC", "M1307.3.1",
    "Vehicle damage protection",
    "Reviewed residential heating unit only. Confirm applicable chapters, exception text, actual ignition point, vehicle exposure and referenced approvals separately.", "determination", 1, false⟩
  | .garageApplianceDesignedVentilation => ⟨"2023 ORSC", "M1307.4.3",
    "Special ventilation and dilution design",
    "Reviewed residential heating unit only. Confirm applicable chapters, exception text, actual ignition point, vehicle exposure and referenced approvals separately.", "determination", 1, false⟩
  | .garageApplianceListing => ⟨"2023 ORSC", "G2404.3",
    "Fuel gas appliance approval for the intended use",
    "Reviewed residential heating unit only. Confirm applicable chapters, exception text, actual ignition point, vehicle exposure and referenced approvals separately.", "determination", 1, false⟩
  | .garageApplianceTrussDesign => ⟨"2023 ORSC", "G2405.2",
    "Truss alteration approval",
    "Reviewed residential heating unit only. Confirm applicable chapters, exception text, actual ignition point, vehicle exposure and referenced approvals separately.", "determination", 1, false⟩
  | .garageApplianceTrussCapacity => ⟨"2023 ORSC", "G2405.2",
    "Added appliance load on trusses",
    "Reviewed residential heating unit only. Confirm applicable chapters, exception text, actual ignition point, vehicle exposure and referenced approvals separately.", "determination", 1, false⟩
  | .garageApplianceWood => ⟨"2023 ORSC", "G2405.3",
    "Engineered wood modifications for gas appliances",
    "Reviewed residential heating unit only. Confirm applicable chapters, exception text, actual ignition point, vehicle exposure and referenced approvals separately.", "determination", 1, false⟩
  | .garageApplianceDesignedAir => ⟨"2023 ORSC", "G2407.8",
    "Designed combustion air supply",
    "Reviewed residential heating unit only. Confirm applicable chapters, exception text, actual ignition point, vehicle exposure and referenced approvals separately.", "determination", 1, false⟩
  | .garageApplianceGasIgnition => ⟨"2023 ORSC", "G2408.2",
    "Fuel gas garage ignition elevation",
    "Reviewed residential heating unit only. Confirm applicable chapters, exception text, actual ignition point, vehicle exposure and referenced approvals separately.", "determination", 1, false⟩
  | .garageApplianceClearance => ⟨"2023 ORSC", "G2408.3",
    "Private garage appliance clearance",
    "Reviewed residential heating unit only. Confirm applicable chapters, exception text, actual ignition point, vehicle exposure and referenced approvals separately.", "determination", 1, false⟩
  | .gasMakeupInterference => ⟨"2023 ORSC", "G2407.4",
    "Makeup air for interfering exhaust",
    "Review combustion inventory, draft and separation, appliance interactions, simultaneous operation, alternative duct areas and mechanical exhaust provisions", "determination", 1, false⟩
  | .gasMakeupDestination => ⟨"2023 ORSC", "G2407.4.1",
    "Makeup air delivery to the ventilated area",
    "Review combustion inventory, draft and separation, appliance interactions, simultaneous operation, alternative duct areas and mechanical exhaust provisions", "determination", 1, false⟩
  | .gasMakeupQuantity => ⟨"2023 ORSC", "G2407.4.1",
    "Makeup airflow for an individual exhaust appliance",
    "Review combustion inventory, draft and separation, appliance interactions, simultaneous operation, alternative duct areas and mechanical exhaust provisions", "determination", 1, false⟩
  | .gasMakeupDuct => ⟨"2023 ORSC", "G2407.4.1",
    "Clear diameter of a round makeup air duct",
    "Review combustion inventory, draft and separation, appliance interactions, simultaneous operation, alternative duct areas and mechanical exhaust provisions", "determination", 1, false⟩
  | .floodServiceElevation => ⟨"2023 ORSC", "R322.1.6",
    "Service equipment flood elevation",
    "Verify administrator elevations, substantial improvements, ASCE 24, integrated exceptions, tank scope and coastal provisions", "determination", 1, false⟩
  | .floodServiceMount => ⟨"2023 ORSC", "R322.1.6",
    "Service mounting at breakaway walls",
    "Verify administrator elevations, substantial improvements, ASCE 24, integrated exceptions, tank scope and coastal provisions", "determination", 1, false⟩
  | .floodServicePenetration => ⟨"2023 ORSC", "R322.1.6",
    "Service penetrations at breakaway walls",
    "Verify administrator elevations, substantial improvements, ASCE 24, integrated exceptions, tank scope and coastal provisions", "determination", 1, false⟩
  | .floodServiceWater => ⟨"2023 ORSC", "R322.1.6",
    "Water protection below the flood elevation",
    "Verify administrator elevations, substantial improvements, ASCE 24, integrated exceptions, tank scope and coastal provisions", "determination", 1, false⟩
  | .floodServiceLoads => ⟨"2023 ORSC", "R322.1.6",
    "Flood load resistance below the required elevation",
    "Verify administrator elevations, substantial improvements, ASCE 24, integrated exceptions, tank scope and coastal provisions", "determination", 1, false⟩
  | .floodServiceGasElevation => ⟨"2023 ORSC", "G2404.7",
    "Fuel gas furnace flood elevation",
    "Verify administrator elevations, substantial improvements, ASCE 24, integrated exceptions, tank scope and coastal provisions", "determination", 1, false⟩
  | .floodServiceTank => ⟨"2023 ORSC", "R322.2.4",
    "Aboveground tank elevation or anchorage",
    "Verify administrator elevations, substantial improvements, ASCE 24, integrated exceptions, tank scope and coastal provisions", "determination", 1, false⟩
  | .floodServiceCoastalTank => ⟨"2023 ORSC", "R322.3.9",
    "Coastal aboveground tank elevation",
    "Verify administrator elevations, substantial improvements, ASCE 24, integrated exceptions, tank scope and coastal provisions", "determination", 1, false⟩
  | .floodServicePlatform => ⟨"2023 ORSC", "R322.3.9",
    "Coastal tank platform support",
    "Verify administrator elevations, substantial improvements, ASCE 24, integrated exceptions, tank scope and coastal provisions", "determination", 1, false⟩
  | .homeOutdoorSupport => ⟨"2023 ORSC", "BCD interpretation 25-02 answer 1",
    "Foundation or pad for independent outdoor ground-supported mechanical equipment",
    "Verify the support design, grade clearance, permit edition and structural loads separately.", "determination", 1, false⟩
  | .homeOutdoorAttachment => ⟨"2023 ORSC", "BCD interpretation 25-02 answer 1",
    "Manufacturer-required fastening of independent outdoor equipment to its support",
    "Review the exact installed model and instruction revision. This does not verify anchorage design.", "determination", 1, false⟩
  | .hpwhInstructions => ⟨"2025 OMSC", "BCD interpretation 23-02 answer 1, OMSC 304.1",
    "Heat pump water heater drain installation instructions",
    "Review manufacturer cold-climate conditions independently.", "determination", 1, false⟩
  | .hpwhDisposal => ⟨"2025 OMSC", "BCD interpretation 23-02 answer 1, OMSC 307.2.1 and 307.2.2",
    "Heat pump water heater condensate destination",
    "Review local disposal restrictions and connection details independently.", "determination", 1, false⟩
  | .hpwhFreeze => ⟨"2025 OMSC", "BCD interpretation 23-02 answer 2",
    "Heat tracing on exposed condensate runs",
    "Confirm exposure for all segments independently of outlet location.", "determination", 1, false⟩
  | .hpwhOutlet => ⟨"2025 OMSC", "BCD interpretation 23-02 answer 2",
    "Outdoor condensate outlet and penetration heat tracing",
    "Check piping before the last penetration separately.", "determination", 1, false⟩
  | .hpwhCold => ⟨"2025 OMSC", "BCD interpretation 23-02 answer 3",
    "Cold-climate installation condition for a heat pump water heater",
    "Verify the heating design data and applicable manufacturer condition independently.", "determination", 1, false⟩
  | .rtuWeight => ⟨"2025 OSSC", "BCD interpretation 16-01 condition 1, OSSC chapter 34",
    "Rooftop replacement weight allowance",
    "Review structural load paths and permit requirements separately.", "determination", 1, false⟩
  | .rtuDimensions => ⟨"2025 OSSC", "BCD interpretation 16-01 condition 2, OSSC chapter 34",
    "Length, width and height changes for rooftop replacement",
    "Review load paths, openings and curb changes separately.", "determination", 1, false⟩
  | .rtuSupport => ⟨"2025 OSSC", "BCD interpretation 16-01 condition 4, OSSC chapter 34",
    "Existing roof supports and openings for rooftop replacement",
    "Evaluate structural adequacy independently.", "determination", 1, false⟩
  | .rtuPosition => ⟨"2025 OSSC", "BCD interpretation 16-01 condition 5, OSSC chapter 34",
    "Location of the rooftop replacement unit",
    "Confirm load transfer and attachment separately.", "determination", 1, false⟩
  | .rtuCurb => ⟨"2025 OSSC", "BCD interpretation 16-01 condition 6, OSSC chapter 34",
    "Rooftop replacement mounting on an existing curb",
    "Resolve same-size replacement curbs and other mounting arrangements independently.", "determination", 1, false⟩
  | .rtuDocuments => ⟨"2025 OSSC", "BCD interpretation 16-01 conditions 3 and 7, OSSC chapter 34",
    "Application documentation for the rooftop replacement",
    "Review mechanical and other permit requirements separately.", "determination", 1, false⟩
  | .thermalVolume26 => ⟨"2026 ORSC", "N1112.1",
    "Oregon annual installation count for the selected product class",
    "Verify the manufacturer group, calendar year and complete product inventory.", "determination", 1, false⟩
  | .thermalSunroom26 => ⟨"2026 ORSC", "N1112.1",
    "Attached single-story sunroom classification and glazing share",
    "Verify the attachment, exterior walls and roof areas.", "determination", 1, false⟩
  | .thermalFeature26 => ⟨"2026 ORSC", "N1115.1 and N1104.4.1",
    "Small decorative glazing label exception",
    "Resolve feature classification, heated area and other disclosures independently.", "determination", 1, false⟩
  | .thermalSkyShare26 => ⟨"2026 ORSC", "N1114.2 item 4",
    "Residential skylight share for testing exception",
    "Confirm total glazing and check calculated labels separately.", "determination", 1, false⟩
  | .thermalTesting26 => ⟨"2026 ORSC", "N1114.1",
    "Ordinary manufactured product thermal rating and certification",
    "Resolve testing exceptions and separate disclosure obligations independently.", "determination", 1, false⟩
  | .thermalSkyBuild26 => ⟨"2026 ORSC", "N1114.2 item 5",
    "Skylight frame and glazing configuration for testing exception",
    "Check notices, area restrictions and alternate routes independently.", "determination", 1, false⟩
  | .thermalSkyDefault26 => ⟨"2026 ORSC", "N1114.2.1 item 6",
    "Assigned default rating under the skylight construction exception",
    "Verify route applicability and label requirements separately.", "determination", 1, false⟩
  | .thermalWindowLabel26 => ⟨"2026 ORSC", "N1115.2.1",
    "Low-volume product label details and retention",
    "Confirm low-volume eligibility and resolve handwriting questions independently.", "determination", 1, false⟩
  | .thermalSkyLabel26 => ⟨"2026 ORSC", "N1115.3",
    "Special skylight label content and legend height",
    "Check construction eligibility and actual area separately from label content.", "determination", 1, false⟩
  | .thermalSunLabel26 => ⟨"2026 ORSC", "N1115.4",
    "Selected sunroom label and complete surface schedule",
    "The requirements continue on page 30. Resolve route eligibility and rating tables independently.", "determination", 1, false⟩
  | .thermalSkyCalculated26 => ⟨"2026 ORSC", "N1115.5",
    "Calculated skylight label for the glazing share route",
    "Confirm the testing exception and independently verify the assigned rating.", "determination", 1, false⟩
  | .thermalDistribution26 => ⟨"2026 ORSC", "N1115.7",
    "Division label design, seller authorization and lot size",
    "Verify product type, manufacturer, sales lot and calendar year independently.", "determination", 1, false⟩
  | .tankRestraint => ⟨"2026 OPSC", "507.2",
    "Storage heater seismic restraint",
    "Verify the site category and dwelling class and review attachment capacity separately.", "determination", 1, false⟩
  | .tankUpperStrap => ⟨"2026 OPSC", "507.2",
    "Upper storage heater strap elevation",
    "Confirm the strapping method and attachment details separately.", "determination", 1, false⟩
  | .tankLowerStrap => ⟨"2026 OPSC", "507.2",
    "Lower storage heater strap elevation",
    "Review attachment and control spacing separately.", "determination", 1, false⟩
  | .tankStrapMaterial => ⟨"2026 OPSC", "BCD interpretation 15-03 (index 15-02), OPSC 507.2",
    "Storage heater strap material",
    "Only the selected strap detail. Verify the conflicting agency numbers, structural resistance, strap positions and other restraint methods.", "determination", 1, false⟩
  | .tankWashers => ⟨"2026 OPSC", "BCD interpretation 15-03 (index 15-02), OPSC 507.2",
    "Washers at storage heater strap connections",
    "Only the selected strap detail. Verify the conflicting agency numbers, structural resistance, strap positions and other restraint methods.", "determination", 1, false⟩
  | .tankWoodPenetration => ⟨"2026 OPSC", "BCD interpretation 15-03 (index 15-02), OPSC 507.2",
    "Minimum wood screw penetration at both strap ends",
    "Only the selected strap detail. Verify the conflicting agency numbers, structural resistance, strap positions and other restraint methods.", "determination", 1, false⟩
  | .tankAnchorLength => ⟨"2026 OPSC", "BCD interpretation 15-03 (index 15-02), OPSC 507.2",
    "Minimum concrete anchor length for a storage heater strap",
    "Only the selected strap detail. Verify the conflicting agency numbers, structural resistance, strap positions and other restraint methods.", "determination", 1, false⟩
  | .tankControlGap => ⟨"2026 OPSC", "507.2",
    "Lower restraint clearance to heater controls",
    "Confirm the nearest controls and appropriate measurement direction.", "determination", 1, false⟩
  | .tankPan => ⟨"2026 OPSC", "507.4",
    "Storage heater pan location and construction",
    "Verify leak damage exposure and existing pan or drain on replacements.", "determination", 1, false⟩
  | .tankPanDepth => ⟨"2026 OPSC", "507.4 item 2",
    "Storage heater pan depth",
    "Check the effective depth and replacement exception.", "determination", 1, false⟩
  | .tankPanSize => ⟨"2026 OPSC", "507.4 item 1",
    "Storage heater pan drain diameter",
    "Confirm drain sizing basis and the discharge destination.", "determination", 1, false⟩
  | .tankPanDrain => ⟨"2026 OPSC", "507.4 items 1 and 3",
    "Pan drain visibility and material approval",
    "Confirm applicable approvals and review relief piping independently.", "determination", 1, false⟩
  | .reliefSize => ⟨"2026 OPSC", "608.5 item 1",
    "Minimum discharge size through the receiving flood level",
    "Confirm comparable size designations and full coverage through the receiving point.", "determination", 1, false⟩
  | .reliefPath => ⟨"2026 OPSC", "608.5",
    "Relief discharge restrictions",
    "Verify every connected fitting and possible means of isolation.", "determination", 1, false⟩
  | .reliefMaterial => ⟨"2026 OPSC", "608.5 item 2",
    "Discharge material approval or alternative standard",
    "Confirm the operating temperature and evidence for the chosen material route.", "determination", 1, false⟩
  | .reliefDestination => ⟨"2026 OPSC", "608.5 items 3 and 7",
    "Independent gravity discharge and receptor type",
    "Confirm the air gap or garage and exterior conditions and review the route separately.", "determination", 1, false⟩
  | .reliefExterior => ⟨"2026 OPSC", "608.5 item 3",
    "Exterior relief termination height",
    "Confirm local grade, direction, visibility and hazard protection.", "determination", 1, false⟩
  | .reliefEnd => ⟨"2026 OPSC", "608.5 items 1, 6 and 8",
    "Relief outlet direction, finish and visibility",
    "Check receiving height and surrounding hazards independently.", "determination", 1, false⟩
  | .reliefProtection => ⟨"2026 OPSC", "608.5 items 4 and 5",
    "Protection from injury, damage, trapping and freezing",
    "Obtain a complete site and climate review.", "determination", 1, false⟩
  | .standpipeHeight => ⟨"2026 OPSC", "804.1",
    "Washer standpipe rise above the trap weir",
    "Confirm the weir and receptor top and check trap rough-in separately.", "determination", 1, false⟩
  | .standpipeTrap => ⟨"2026 OPSC", "804.1",
    "Washer trap rough-in height above the floor",
    "Confirm the accepted rough-in datum and verify the entire trap location separately.", "determination", 1, false⟩
  | .standpipeAccess => ⟨"2026 OPSC", "804.1",
    "Washer receptor approval, capacity and service access",
    "Review the room and enclosure independently.", "determination", 1, false⟩
  | .standpipeRoom => ⟨"2026 OPSC", "804.1",
    "Washer standpipe room and cabinet placement",
    "Resolve mixed room uses and overlapping cabinet exceptions.", "determination", 1, false⟩
  | .receptacleAlcove => ⟨"2026 OESC", "210.52(J) and Article 100 Alcoves",
    "Dwelling alcove receptacle",
    "Confirm the recess depth and length, its common wall and the adjoining circulation space.", "determination", 1, false⟩
  | .receptacleHallway => ⟨"2026 OESC", "210.52(J)",
    "Alcove outlet kept apart from the hallway count",
    "Confirm which outlets satisfy the hallway requirement on their own.", "determination", 1, false⟩
  | .receptacleOutdoor => ⟨"2026 OESC", "210.52(E)(3)",
    "Balcony, deck or porch receptacle near a dwelling unit",
    "Confirm the separation from the dwelling, the grade condition and the area or projection used for the small deck and porch exclusions.", "determination", 1, false⟩
  | .receptacleHeight => ⟨"2026 OESC", "210.52(E)(3)",
    "Outdoor receptacle height above the walking surface",
    "Confirm the walking surface datum and resolve readings between the metric and customary limits.", "determination", 1, false⟩
  | .receptacleHvac => ⟨"2026 OESC", "210.63(A) Exception No. 2",
    "Existing outlet relied on when replacing heating or cooling equipment",
    "Review the parent service outlet rule and the measurement path separately, since only the replacement allowance is screened.", "determination", 1, false⟩
  | .legacySurvey => ⟨"2026 OESC", "394.12 exception item 1",
    "Inspection of visible knob-and-tube wiring",
    "Confirm the surveyed extent and the inspector and employer credentials.", "determination", 1, false⟩
  | .legacyRepairs => ⟨"2026 OESC", "394.12 exception item 2",
    "Defect repairs before insulating",
    "Verify the complete defect log and inspection history separately.", "determination", 1, false⟩
  | .legacyWork => ⟨"2026 OESC", "394.12 exception item 3",
    "Certified inspection after electrical work",
    "Verify the scope of repairs, alterations and extensions.", "determination", 1, false⟩
  | .legacyInsulation => ⟨"2026 OESC", "394.12 exception item 4",
    "Insulation type around existing concealed wiring",
    "Verify the exact product and installation process.", "determination", 1, false⟩
  | .legacyFlame => ⟨"2026 OESC", "394.12 exception item 4",
    "Insulation flame spread rating",
    "Confirm the specified ASTM test edition and product identity.", "determination", 1, false⟩
  | .legacySmoke => ⟨"2026 OESC", "394.12 exception item 4",
    "Insulation smoke density rating",
    "Confirm the specified ASTM test edition and product identity.", "determination", 1, false⟩
  | .legacyEnclosure => ⟨"2026 OESC", "394.12 exception item 5",
    "Protection of exposed splices and connections",
    "Confirm all connections and check clearances independently.", "determination", 1, false⟩
  | .legacySides => ⟨"2026 OESC", "394.12 exception item 5",
    "Side clearance extrema at exposed connections",
    "Measure every side of every applicable enclosure.", "determination", 1, false⟩
  | .legacyHeight => ⟨"2026 OESC", "394.12 exception item 5",
    "Minimum enclosure projection above final insulation",
    "Verify the installed insulation surface and every enclosure edge.", "determination", 1, false⟩
  | .legacyProtection => ⟨"2026 OESC", "394.12 exception item 6",
    "Overcurrent device type and independent rating review",
    "Verify the referenced NEC ampacity and fuse adapter requirements separately.", "determination", 1, false⟩
  | .mdDuctListing => ⟨"2010 OMDISC", "8-5.2",
    "Underfloor HVAC duct product listing",
    "Check the exact model and listing scope independently.", "determination", 1, false⟩
  | .mdDuctInsulation => ⟨"2010 OMDISC", "8-5.2.1",
    "Insulation rating of manufactured dwelling duct material",
    "Check field continuity and insulation at fittings.", "determination", 1, false⟩
  | .mdDuctVapor => ⟨"2010 OMDISC", "8-5.2.1",
    "Permeance rating of the duct vapor retarder",
    "Review joints and field damage independently.", "determination", 1, false⟩
  | .mdDuctBore => ⟨"2010 OMDISC", "8-5.2.1",
    "Duct inside diameter compared with the largest connected plenum collar",
    "Confirm each collar measurement and the liner specification separately.", "determination", 1, false⟩
  | .mdDuctGap => ⟨"2010 OMDISC", "8-5.4",
    "Lowest duct jacket above the governing flat surface",
    "Review the support method and other underfloor clearances separately.", "determination", 1, false⟩
  | .mdDuctSupport => ⟨"2010 OMDISC", "8-5.4",
    "Support method for an underfloor duct run",
    "Check spacing, loading and manufacturer instructions independently.", "determination", 1, false⟩
  | .mdDuctCondition => ⟨"2010 OMDISC", "8-5.1",
    "Route, damage, sealing and installation review for an underfloor duct",
    "Verify liner and joint fasteners, extensions and sharp turns separately.", "determination", 1, false⟩
  | .elevatorPath => ⟨"2024 Oregon Elevator Specialty Code", "Table 2-L 2.7.2.1",
    "Clear width of the straight maintenance path to one elevator component",
    "Other components, routes with turns, headroom and service access direction", "um", inches 24, false⟩
  | .elevatorAccess => ⟨"2024 Oregon Elevator Specialty Code", "Table 2-L 2.7.2.3",
    "Available space along the required maintenance direction for one elevator component",
    "Other service faces, working space, headroom and the approach route", "um", inches 24, false⟩
  | .elevatorDrains => ⟨"2024 Oregon Elevator Specialty Code", "Table 2-L 2.8.1.1",
    "Drain inventory in a verified elevator machine room, machinery space, control room or control space",
    "Hoistways, pits, other equipment and alternate approvals", "drains", 0, true⟩
  | .boilerSides => ⟨"2024 OBPVSC", "Table 2-B Part 1 3.3.4(a)",
    "Minimum horizontal separation at the sides of a single heating boiler",
    "Battery arrangements, manholes, manufacturer alternatives and accepted departures", "um", inches 36, false⟩
  | .boilerTop => ⟨"2024 OBPVSC", "Table 2-B Part 1 3.3.4(a)",
    "Vertical clearance above a single heating boiler to overhead structure",
    "Manhole approach, service access, equipment in battery and alternate clearances", "um", inches 36, false⟩
  | .adaCount => ⟨"2010 ADA", "104.2, 208.2–208.2.3.3",
    "Sum of accessible space shortages by use within one parking facility",
    "Transfers, locations, technical eligibility, state and local requirements", "shortfall", 0, true⟩
  | .adaVanCount => ⟨"2010 ADA", "208.2.4",
    "Van spaces against the accessible minimum required for one facility",
    "Multi-facility exceptions, technical eligibility and Oregon reservations", "stalls", 0, false⟩
  | .adaWidths => ⟨"2010 ADA", "502.1–502.3.1",
    "Joint stall and access aisle width including the van alternative",
    "Markings, slope, length and other vehicle spaces", "pair", 1, false⟩
  | .adaLength => ⟨"2010 ADA", "502.3.2",
    "Aisle length needed at the measured offset to span the entire stall",
    "Width, slope and obstructions", "um", 0, false⟩
  | .adaSlope => ⟨"2010 ADA", "502.4",
    "Steepest surface gradient over surveyed stall and access aisle triangles",
    "Unsampled features, changes in level and drainage performance", "survey", 1, false⟩
  | .adaLevel => ⟨"2010 ADA", "502.4",
    "Continuity at the stall and aisle seam and verified absence of other steps",
    "Surface slope, open joints and adjacent route transitions", "survey", 1, false⟩
  | .adaFinish => ⟨"2010 ADA", "502.4 and 302.1",
    "Documented ground surface performance on the stall and access aisle",
    "Independent testing, carpet and openings", "survey", 1, false⟩
  | .adaOpenings => ⟨"2010 ADA", "502.4 and 302.3",
    "Size and direction of rectangular openings on the stall and access aisle",
    "Other opening shapes, travel direction verification and special exceptions", "survey", 1, false⟩
  | .adaOverhang => ⟨"2010 ADA", "502.7",
    "Parked vehicle projections against adjacent required accessible route strips",
    "Route width selection, vehicle fit, moving traffic and other obstacles", "survey", 1, false⟩
  | .adaHeadroom => ⟨"2010 ADA", "502.5",
    "Lowest surveyed headroom across the van space, aisle and serving vehicle routes",
    "Route adequacy, moving obstructions and independent coverage verification", "um", 0, false⟩
  | .adaAisleSide => ⟨"2010 ADA", "502.3.4",
    "Passenger-side access for an angled van space",
    "State requirements, aisle dimensions and adjacent traffic", "match", 1, false⟩
  | .adaLayout => ⟨"2010 ADA", "502.2–502.3.4",
    "Stall and aisle markings, accessible route adjacency and separation from traffic",
    "Surface condition, route width, grade and parked vehicle overhang", "layout", 1, false⟩
  | .adaSignHeight => ⟨"2010 ADA", "216.5, 502.6",
    "Bottom of identification sign above adjacent finished surface",
    "Visibility, sign content and state requirements", "um", 0, false⟩
  | .adaSignContent => ⟨"2010 ADA", "216.5, 502.6",
    "Documented identification symbol and applicable van designation",
    "Height, independent symbol verification and state requirements", "sign", 1, false⟩
  | .parkingWidth => ⟨"2025 ORS", "447.233(2)(c)",
    "Width of an accessible parking stall at an affected building",
    "Access aisle, count, signs, obstructions and federal accessibility requirements",
    "um", inches 108, false⟩
  | .parkingAisleWidth => ⟨"2025 ORS", "447.233(2)(b)–(c), ODOT 2023 §1.0",
    "Width of an adjacent access aisle serving one or two accessible stalls",
    "Markings, signs, slope, routes and federal or stricter local requirements", "um", 0, false⟩
  | .parkingAisleSide => ⟨"2025 ORS", "447.233(2)(d)",
    "Passenger side of a single accessible stall with a directly adjacent aisle",
    "Two adjacent accessible stalls sharing an aisle", "match", 1, false⟩
  | .parkingIntrusions => ⟨"2025 ORS", "447.233(3)",
    "Count of obstacles intersecting the surveyed parking or access aisle volume",
    "Curb-cut or ramp blockage by parked vehicles, unmodeled objects and maintenance",
    "objects", 0, true⟩
  | .parkingCount => ⟨"2025 ORS", "447.233(2)(a)",
    "Minimum accessible count in one affected lot, round up partial units",
    "Stall dimensions, signs, other accessibility codes and special occupancies",
    "stalls", 0, false⟩
  | .parkingVanCount => ⟨"2025 ORS", "447.233(2)(a)–(b)",
    "Van count including wheelchair reservations, based on designated accessible stalls",
    "Signs, dimensions and stricter requirements under other codes", "stalls", 0, false⟩
  | .parkingReservedCount => ⟨"2025 ORS", "447.233(2)(a)–(b)",
    "Wheelchair-only count including every van stall at five or more accessible stalls",
    "Signs, dimensions and stricter requirements under other codes", "stalls", 0, false⟩
  | .fireRoadWidth => ⟨"2025 OFC", "503.2.1, Yamhill County fire agencies inspection form",
    "Yamhill commercial fire access road width on an ordinary straight segment without hydrant or aerial requirements",
    "Local changes, gates, turns, vertical clearance and alternative approvals",
    "um", inches 240, false⟩
  | .applianceWidth => ⟨"2025 OMSC", "306.1",
    "Commercial appliance, level control-side working space outside ORSC, width only",
    "Depth, removal path, listing, manufacturer instructions and location-specific rules",
    "um", inches 30, false⟩
  | .cleanoutHeight => ⟨"2026 OPSC", "707.9",
    "Vertical clearance on the specified underfloor cleanout route, customary basis",
    "Horizontal path, front clearance and extension alternatives",
    "um", inches 18, false⟩
  | .fireRoadHeight => ⟨"2025 OFC", "503.2.1, Yamhill County fire agencies inspection form",
    "Vertical clearance over a straight Yamhill commercial fire access route, customary basis",
    "Width, local modifications, special apparatus, turns and alternative approvals",
    "um", inches 162, false⟩
  | .shaftRated => ⟨"2025 OMSC", "1109.2.5",
    "Refrigerant riser enclosure and documented structural review",
    "Independent fire rating and shaft construction verification", "determination", 1, false⟩
  | .shaftWater => ⟨"2025 OMSC", "1109.2.5 exception 1",
    "Water as the refrigerant on the selected shaft exception",
    "Other fluids and other exceptions", "determination", 1, false⟩
  | .shaftCharge => ⟨"2025 OMSC", "1109.2.5 exception 2",
    "Direct system charge against the verified limit for the smallest occupied space traversed",
    "Independent Table 1103.1 lookup and occupied volume interpretation", "determination", 1, false⟩
  | .shaftExterior => ⟨"2025 OMSC", "1109.2.5 exception 3",
    "Exterior refrigerant pipe route and outdoor venting",
    "Independent inspection of the vent discharge and exterior boundaries", "determination", 1, false⟩
  | .shaftTested => ⟨"2025 OMSC", "1109.2.5 / SAM 25-01",
    "Selected A2L alternate for a continuous tested run under ASHRAE 15-2024 Addendum a",
    "Independent interpretation of sections 9.12 and 9.13 and acceptance of the alternate", "determination", 1, false⟩
  | .a2lStandard => ⟨"2025 OMSC", "1101.1.1 / SAM 25-01",
    "Design basis for the elected Oregon A2L alternate",
    "Full design compliance and other refrigerant classes", "determination", 1, false⟩
  | .ductWrap => ⟨"2023 ORSC", "N1105.2 and N1105.3",
    "Minimum insulation rating across exterior supply or return segments",
    "Equipment and appliance placement, installation and exception scope", "determination", 1, false⟩
  | .ductOutsideLength => ⟨"2023 ORSC", "N1105.3 exception 2",
    "Aggregate exterior duct length under the short run option",
    "Fittings and validity of the selected length basis", "determination", 1, false⟩
  | .ductCover => ⟨"2023 ORSC", "N1105.3.1 or N1105.3.3",
    "Insulation between the buried duct and unconditioned space",
    "Wrap, cavity gaps and placement of insulation", "determination", 1, false⟩
  | .ductFill => ⟨"2023 ORSC", "N1105.3.1 or N1105.3.3",
    "Filled cavity between duct and ceiling or floor",
    "Insulation performance and thermal envelope continuity", "determination", 1, false⟩
  | .ductDepthMarkers => ⟨"2023 ORSC", "N1105.3.1",
    "Spacing of attic duct insulation depth flags on a documented layout",
    "Alternative approvals, marker height and visibility", "determination", 1, false⟩
  | .ductCrawlFloor => ⟨"2023 ORSC", "N1105.3.2 or N1105.3.3",
    "Floor insulation separating dwelling from crawlspace",
    "Assembly performance and installation quality", "determination", 1, false⟩
  | .ductSeamOverlap => ⟨"2023 ORSC", "N1105.3.2",
    "Smallest verified overlap of unvented crawlspace vapor barrier seams",
    "Independent vapor barrier and sealing review", "determination", 1, false⟩
  | .ductSeamSeal => ⟨"2023 ORSC", "N1105.3.2",
    "Sealed seams and documented crawlspace review",
    "Independent review of R408.3 and approval of sealing methods", "determination", 1, false⟩
  | .ductMeasures => ⟨"2023 ORSC", "N1101.1 and N1105.3, Table N1101.1(2)",
    "Count of compliant additional measures for a new building on the selected duct route",
    "Measure eligibility and full project energy compliance", "determination", 1, false⟩
  | .ductVapor => ⟨"2023 ORSC", "N1105.3.1 or N1105.3.3 exception",
    "Vapor retarder classification for the higher insulation alternative",
    "Floor insulation, wrap rating and applicability of the alternate detail", "determination", 1, false⟩
  | .ductWrap26 => ⟨"2026 ORSC", "N1105.2 and N1105.3",
    "Minimum insulation rating across exterior supply or return segments",
    "Equipment and appliance placement, installation and exception scope", "determination", 1, false⟩
  | .ductOutsideLength26 => ⟨"2026 ORSC", "N1105.3 exception 2",
    "Aggregate exterior duct length under the short run option",
    "Fittings and validity of the selected length basis", "determination", 1, false⟩
  | .ductCover26 => ⟨"2026 ORSC", "N1105.3.2 or N1105.3.4",
    "Insulation between the buried duct and unconditioned space",
    "Wrap, cavity gaps and placement of insulation", "determination", 1, false⟩
  | .ductFill26 => ⟨"2026 ORSC", "N1105.3.2 or N1105.3.4",
    "Filled cavity between duct and ceiling or floor",
    "Insulation performance and thermal envelope continuity", "determination", 1, false⟩
  | .ductDepthMarkers26 => ⟨"2026 ORSC", "N1105.3.2",
    "Spacing of attic duct insulation depth flags on a documented layout",
    "Alternative approvals, marker height and visibility", "determination", 1, false⟩
  | .ductCrawlFloor26 => ⟨"2026 ORSC", "N1105.3.3 or N1105.3.4",
    "Floor insulation separating dwelling from crawlspace",
    "Assembly performance and installation quality", "determination", 1, false⟩
  | .ductSeamOverlap26 => ⟨"2026 ORSC", "N1105.3.3",
    "Smallest verified overlap of unvented crawlspace vapor barrier seams",
    "Independent vapor barrier and sealing review", "determination", 1, false⟩
  | .ductSeamSeal26 => ⟨"2026 ORSC", "N1105.3.3",
    "Sealed seams and documented crawlspace review",
    "Independent review of R408.3 and approval of sealing methods", "determination", 1, false⟩
  | .ductMeasures26 => ⟨"2026 ORSC", "N1102.3.1 and N1102.3.2",
    "Additional measures for the new dwelling size and duct route",
    "Measure eligibility and full project energy compliance", "determination", 1, false⟩
  | .ductVapor26 => ⟨"2026 ORSC", "N1105.3.2 or N1105.3.4 exception",
    "Vapor retarder classification for the higher insulation alternative",
    "Floor insulation, wrap rating and applicability of the alternate detail", "determination", 1, false⟩
  | .ductTest26 => ⟨"2026 ORSC", "N1105.3.1",
    "Test method, differential and scope of total duct leakage measurement",
    "Independent procedure and instrumentation verification", "determination", 1, false⟩
  | .ductReport26 => ⟨"2026 ORSC", "N1105.3.1",
    "Tester signature and delivery of written leakage results to the official",
    "Report contents and review by the official", "determination", 1, false⟩
  | .ductLeakage26 => ⟨"2026 ORSC", "N1105.3.1.1",
    "Leakage to outdoors per conditioned area served by this duct system",
    "Independent test verification and total leakage report", "determination", 1, false⟩
  | .ductBlower26 => ⟨"2026 ORSC", "N1104.8.2",
    "Building air leakage test for the selected exterior duct route",
    "Test procedure interpretation and separate duct leakage test", "determination", 1, false⟩
  | .ductCooling26 => ⟨"2026 ORSC", "N1102.3.1 and N1102.3.2",
    "Compatibility of exterior duct and split system cooling exceptions",
    "Independent compliance with N1105.8", "determination", 1, false⟩
  | .fanEfficacy26 => ⟨"2026 ORSC", "N1105.6 and Table N1105.6",
    "Listed bathroom or whole-house fan efficiency at a verified operating point",
    "System classification, testing, delivered ventilation and installation", "determination", 1, false⟩
  | .fanSupply26 => ⟨"2026 ORSC", "N1105.7",
    "Source of supply air for whole-house ventilation",
    "Duct topology, required outdoor airflow and system commissioning", "determination", 1, false⟩
  | .thermostat26 => ⟨"2026 ORSC", "N1105.4.1 and N1105.4.3",
    "At least one thermostat assigned to the separate HVAC system",
    "Zone coverage, wiring and actual operation", "determination", 1, false⟩
  | .temperatureLow26 => ⟨"2026 ORSC", "N1105.4.1",
    "Lower endpoint of the selectable temperature range",
    "Continuity and accuracy across the full range", "determination", 1, false⟩
  | .temperatureHigh26 => ⟨"2026 ORSC", "N1105.4.1",
    "Upper endpoint of the selectable temperature range",
    "Continuity and accuracy across the full range", "determination", 1, false⟩
  | .temperatureSequence26 => ⟨"2026 ORSC", "N1105.4.1",
    "Sequential operation of a combined thermostat",
    "Control commissioning and actual loads", "determination", 1, false⟩
  | .temperatureBand26 => ⟨"2026 ORSC", "N1105.4.1",
    "Available interval of minimum or zero output on combined controls",
    "Actual zone response and simultaneous load exceptions", "determination", 1, false⟩
  | .temperatureSetback26 => ⟨"2026 ORSC", "N1105.4.1.1",
    "Accessible automatic energy reduction during reduced demand",
    "Exceptions and actual building savings", "determination", 1, false⟩
  | .temperatureReset26 => ⟨"2026 ORSC", "N1105.4.1.1",
    "Energy use when lowering a heating target",
    "Transient operation and commissioning", "determination", 1, false⟩
  | .smartThermostat26 => ⟨"2026 ORSC", "N1105.4.1.2",
    "New construction smart thermostat criteria and control feature",
    "Product verification and approved exceptions", "determination", 1, false⟩
  | .humidistat26 => ⟨"2026 ORSC", "N1105.4.2",
    "Humidity controller for active moisture addition",
    "Humidifier design and zone assignments", "determination", 1, false⟩
  | .humidityUpper26 => ⟨"2026 ORSC", "N1105.4.2",
    "Selectable upper humidity cutoff for moisture addition",
    "Control configuration and zone conditions", "determination", 1, false⟩
  | .humidityLower26 => ⟨"2026 ORSC", "N1105.4.2",
    "Selectable lower humidity cutoff for controlled moisture removal",
    "Control configuration and zone conditions", "determination", 1, false⟩
  | .splitOperation26 => ⟨"2026 ORSC", "N1105.8",
    "Heating and cooling capability of the matched split system",
    "Load calculations and field performance", "determination", 1, false⟩
  | .splitFirstStage26 => ⟨"2026 ORSC", "N1105.8",
    "First heating stage supplied by the split heat pump",
    "Commissioning and supplemental heat restrictions", "determination", 1, false⟩
  | .splitBackup26 => ⟨"2026 ORSC", "N1105.8",
    "Design heating source and response when initial heating is insufficient",
    "Independent load calculation, sizing and supplemental control exceptions", "determination", 1, false⟩
  | .splitException26 => ⟨"2026 ORSC", "N1102.3.1 and N1102.3.2",
    "Prescriptive exception to first-stage heat pump operation in a new dwelling",
    "Measure eligibility, envelope calculations and actual placement verification", "determination", 1, false⟩
  | .mechanicalPipeR26 => ⟨"2026 ORSC", "N1106.1",
    "Mechanical pipe insulation at the verified fluid temperature extremes",
    "Actual fluid limits and insulation installation", "determination", 1, false⟩
  | .waterPipeR26 => ⟨"2026 ORSC", "N1106.2",
    "Hot water system piping outside conditioned space or on a recirculation loop",
    "Separate heater connections and system classification", "determination", 1, false⟩
  | .heaterPipeR26 => ⟨"2026 ORSC", "N1106.2",
    "Insulation on the initial length into or out of a water heater",
    "Independent verification of the heater connection and the opposite run", "determination", 1, false⟩
  | .pipeShield26 => ⟨"2026 ORSC", "N1106.3",
    "Weather protection and solar shielding of exposed pipe insulation",
    "Durability and manufacturer installation requirements", "determination", 1, false⟩
  | .pipeTape26 => ⟨"2026 ORSC", "N1106.3",
    "Adhesive tape in a weather protection system",
    "Other joint treatments and material suitability", "determination", 1, false⟩
  | .homeInterior26 => ⟨"2026 ORSC", "N1107.2",
    "High efficiency source for a permanent interior fixture",
    "Complete dwelling inventory and final notification", "determination", 1, false⟩
  | .homeExterior26 => ⟨"2026 ORSC", "N1107.3",
    "High efficiency source on an exterior building fixture",
    "Exterior attachment and site lighting classification", "determination", 1, false⟩
  | .homeNotice26 => ⟨"2026 ORSC", "N1107.2",
    "Written lighting compliance notification to the official at final inspection",
    "Independent verification of the installed fixtures", "determination", 1, false⟩
  | .homeVacancy26 => ⟨"2026 ORSC", "N1107.4",
    "Manual dimmer or timed automatic shutoff in a designated room",
    "Occupancy sensing, actual room use and manual switching", "determination", 1, false⟩
  | .homeManual26 => ⟨"2026 ORSC", "N1107.4",
    "Manual on and off capability in a designated room",
    "Actual accessibility, operation and control sequence", "determination", 1, false⟩
  | .gasMeasure23 => ⟨"2023 ORSC", "Table N1101.1(2), measure 1",
    "Gas furnace or boiler efficiency option",
    "Selected rating option only. Verify eligibility, full appliance inventory, measure combinations and all other project conditions.", "determination", 1, false⟩
  | .airMeasure23 => ⟨"2023 ORSC", "Table N1101.1(2), measure 1",
    "Air source heat pump rating pair",
    "Selected rating option only. Verify eligibility, full appliance inventory, measure combinations and all other project conditions.", "determination", 1, false⟩
  | .groundMeasure23 => ⟨"2023 ORSC", "Table N1101.1(2), measure 1",
    "Ground source heat pump efficiency or certification",
    "Selected rating option only. Verify eligibility, full appliance inventory, measure combinations and all other project conditions.", "determination", 1, false⟩
  | .combustionMeasure23 => ⟨"2023 ORSC", "Table N1101.1(2), measure 1",
    "Combustion air for the selected heating measure",
    "Selected rating option only. Verify eligibility, full appliance inventory, measure combinations and all other project conditions.", "determination", 1, false⟩
  | .gasWaterMeasure23 => ⟨"2023 ORSC", "Table N1101.1(2), measure 2",
    "Gas water heater efficiency and drain heat recovery options",
    "Selected rating option only. Verify eligibility, full appliance inventory, measure combinations and all other project conditions.", "determination", 1, false⟩
  | .pumpWaterMeasure23 => ⟨"2023 ORSC", "Table N1101.1(2), measure 2",
    "Electric heat pump water heater efficiency option",
    "Selected rating option only. Verify eligibility, full appliance inventory, measure combinations and all other project conditions.", "determination", 1, false⟩
  | .gasMeasure26 => ⟨"2026 ORSC", "Table N1102.3(2), measure 1",
    "Gas furnace or boiler efficiency option",
    "Selected rating option only. Verify eligibility, full appliance inventory, measure combinations and all other project conditions.", "determination", 1, false⟩
  | .airMeasure26 => ⟨"2026 ORSC", "Table N1102.3(2), measure 1",
    "Air source heat pump rating pair",
    "Selected rating option only. Verify eligibility, full appliance inventory, measure combinations and all other project conditions.", "determination", 1, false⟩
  | .groundMeasure26 => ⟨"2026 ORSC", "Table N1102.3(2), measure 1",
    "Ground source heat pump efficiency or certification",
    "Selected rating option only. Verify eligibility, full appliance inventory, measure combinations and all other project conditions.", "determination", 1, false⟩
  | .combustionMeasure26 => ⟨"2026 ORSC", "Table N1102.3(2), measure 1",
    "Combustion air for the selected heating measure",
    "Selected rating option only. Verify eligibility, full appliance inventory, measure combinations and all other project conditions.", "determination", 1, false⟩
  | .gasWaterMeasure26 => ⟨"2026 ORSC", "Table N1102.3(2), measure 2",
    "Gas water heater efficiency and drain heat recovery options",
    "Selected rating option only. Verify eligibility, full appliance inventory, measure combinations and all other project conditions.", "determination", 1, false⟩
  | .pumpWaterMeasure26 => ⟨"2026 ORSC", "Table N1102.3(2), measure 2",
    "Electric heat pump water heater efficiency option",
    "Selected rating option only. Verify eligibility, full appliance inventory, measure combinations and all other project conditions.", "determination", 1, false⟩
  | .showerFlow => ⟨"2026 OPSC", "408.3",
    "Single showerhead or body spray flow at its rated test pressure",
    "Aggregate flow, field pressure and product listing", "determination", 1, false⟩
  | .showerReduction => ⟨"2026 OPSC", "408.4.3",
    "Conformity of an installed temperature-actuated flow reduction device",
    "Independent certification and other valve requirements", "determination", 1, false⟩
  | .showerValve => ⟨"2026 OPSC", "408.4.3",
    "Use of a flow reduction device as the sole shower temperature safeguard",
    "Suitability and adjustment of the separate shower valve", "determination", 1, false⟩
  | .showerCurb => ⟨"2026 OPSC", "408.6",
    "Vertical distance from drain top to finished dam or curb top",
    "Side and back heights, flanges and accessible showers", "determination", 1, false⟩
  | .showerOpening => ⟨"2026 OPSC", "408.6",
    "Clear shower door opening for exit",
    "Threshold width, accessible routes and other clearances", "determination", 1, false⟩
  | .showerFloodDepth => ⟨"2026 OPSC", "408.8.5",
    "Minimum test depth above the highest point of the shower floor",
    "Test duration and applicability to the receptor", "determination", 1, false⟩
  | .showerFloodTime => ⟨"2026 OPSC", "408.8.5",
    "Sustained water test duration",
    "Water depth and test outcome", "determination", 1, false⟩
  | .showerFloodBarrier => ⟨"2026 OPSC", "408.8.5",
    "Temporary test barrier where there is no dam or curb",
    "Barrier construction and verification of actual test water depth", "determination", 1, false⟩
  | .showerFloodPlug => ⟨"2026 OPSC", "408.8.5",
    "Test plug coverage of both subpan faces at the drain clamp",
    "Other drain joints and duration", "determination", 1, false⟩
  | .showerWatertight => ⟨"2026 OPSC", "408.8.5",
    "Observed watertightness of the tested receptor",
    "Independent verification of test setup and duration", "determination", 1, false⟩
  | .blowerPath => ⟨"2025 OEESC", "Form leakage route",
    "Eligibility of the selected air leakage review route",
    "Technical performance and separate exceptions", "determination", 1, false⟩
  | .blowerProvider => ⟨"2025 OEESC", "Form leakage provider",
    "Independence of the test provider",
    "Provider credentials and quality of the field test", "determination", 1, false⟩
  | .blowerRate => ⟨"2025 OEESC", "Form leakage Part I",
    "Reported test flow and normalized leakage under the measured route",
    "Final acceptance, exceptions and separate vestibule criterion", "determination", 1, false⟩
  | .blowerRepairs => ⟨"2025 OEESC", "Form leakage Part IB",
    "Inspection, sealing and reporting after intermediate test results",
    "Independent acceptance and underlying test procedure", "determination", 1, false⟩
  | .barrierReview => ⟨"2025 OEESC", "Form leakage Part II",
    "Design and field verification of the continuous air barrier",
    "Route eligibility and as-built performance", "determination", 1, false⟩
  | .blowerRecords => ⟨"2025 OEESC", "Form leakage certification",
    "Certification, owner delivery, retention and deferred test plan",
    "Independent validation of the test results", "determination", 1, false⟩
  | .creditBase => ⟨"2025 OEESC", "Form supplementary credits, 11.5.1",
    "Entered base credits against the weighted area and permit schedule",
    "Eligibility, special exceptions, classification and rounding permission", "determination", 1, false⟩
  | .creditAdditions => ⟨"2025 OEESC", "Form instructions, Part I line 2",
    "Additional credits for the selected Oregon exceptions",
    "Underlying exception eligibility and base credits", "determination", 1, false⟩
  | .creditTotal => ⟨"2025 OEESC", "Form credits, Part I line 3",
    "Sum of the entered base and additional credits",
    "Independent validation of the inputs and achieved measures", "determination", 1, false⟩
  | .creditAchievement => ⟨"2025 OEESC", "Form supplementary credits, total and 11.5.1",
    "Weighted eligible credit schedule against the recalculated project requirement",
    "Independent verification of measures, permits and prorating", "determination", 1, false⟩
  | .creditLocations => ⟨"2025 OEESC", "Form supplementary credits, plan locations",
    "Plan references for the selected measures",
    "Independent verification of the design and measure eligibility", "determination", 1, false⟩
  | .deferredCredits => ⟨"2025 OEESC", "Form deferred submittals",
    "Documentation of credit obligations for deferred work",
    "Eligibility and details of deferred measures", "determination", 1, false⟩
  | .creditSoftware => ⟨"2025 OEESC", "Form instructions, COMcheck-Web",
    "Oregon software settings for the renewable election",
    "Actual roof coverage, award eligibility and software calculations", "determination", 1, false⟩
  | .energyVentilationBasis => ⟨"2025 OEESC", "E301.1.1",
    "Oregon ventilation reference in the energy review",
    "Separate modifications and actual ventilation performance", "determination", 1, false⟩
  | .energyElectricalBasis => ⟨"2025 OEESC", "E301.1.2",
    "Electrical reference in the Oregon energy review",
    "Separate modifications and independent electrical compliance", "determination", 1, false⟩
  | .spaceApproval => ⟨"2025 OEESC", "E301.2(a)",
    "Official approval of a semiheated or unconditioned designation",
    "Suitability of the classification and separate heating conditions", "determination", 1, false⟩
  | .radiantClassification => ⟨"2025 OEESC", "E301.2(a)",
    "Classification of a space with verified limited radiant heating",
    "Separate approval, heating scope and field verification", "determination", 1, false⟩
  | .leakageException => ⟨"2025 OEESC", "E301.2(b)",
    "Area, air leakage and procedure for the Oregon envelope exception",
    "Underlying envelope requirements, test conduct and other exceptions", "determination", 1, false⟩
  | .leakageSubmission => ⟨"2025 OEESC", "E104.2",
    "Submission of the applicable building leakage test report",
    "Independent report validation and remaining construction documents", "determination", 1, false⟩
  | .compressedAirBasis => ⟨"2025 OEESC", "E301.6(a)",
    "Use of the omitted compressed air energy provision",
    "Independent installation and pressure vessel requirements", "determination", 1, false⟩
  | .renewableBasis => ⟨"2025 OEESC", "E301.6(c)",
    "Use of the omitted general renewable energy requirement",
    "Other mandates and optional project credits", "determination", 1, false⟩
  | .onSiteBasis => ⟨"2025 OEESC", "E301.6(d)",
    "Use of the omitted on-site generation requirement",
    "Other mandates and optional credit calculation", "determination", 1, false⟩
  | .creditAdjustmentBasis => ⟨"2025 OEESC", "E301.7(a)",
    "Use of the excluded credit adjustment option",
    "Other adjustments, use classification and eligibility", "determination", 1, false⟩
  | .renewableMinimum => ⟨"2025 OEESC", "E301.7(c)",
    "Initial on-site electrical rating for the renewable credit",
    "Thermal ratings, credit calculation and allocation cap", "determination", 1, false⟩
  | .renewableCredit => ⟨"2025 OEESC", "E301.7(c)",
    "Electrical renewable credit claim after the conditioned area deduction",
    "Independent base credit, thermal systems, rounding policy and allocation cap", "determination", 1, false⟩
  | .renewableAllocation => ⟨"2025 OEESC", "BCD training slide 26, E301.7(c) context",
    "Confirmed renewable share of the required credits under state training guidance",
    "Independent verification of the controlling cap and project credit requirement", "determination", 1, false⟩
  | .interiorLightingPower => ⟨"2025 OEESC", "E301.5(a)",
    "Input power for an altered interior lighting system",
    "Independent allowance calculation, new spaces and controls", "determination", 1, false⟩
  | .newSpaceLighting => ⟨"2025 OEESC", "E301.5(a)",
    "Review of lighting for a newly created interior space",
    "Independent design calculations and control verification", "determination", 1, false⟩
  | .interiorLightingControls => ⟨"2025 OEESC", "E301.5(a)",
    "Review of changed interior lighting controls",
    "Independent control design and commissioning tests", "determination", 1, false⟩
  | .exteriorLightingPower => ⟨"2025 OEESC", "E301.5(a)",
    "Input power for altered exterior lighting",
    "Independent allowance calculation and control functions", "determination", 1, false⟩
  | .exteriorSiteAllowance => ⟨"2025 OEESC", "E301.5(a)",
    "Basis of the exterior lighting allowance claim",
    "Independent calculation of the area allowance", "determination", 1, false⟩
  | .exteriorLightingControls => ⟨"2025 OEESC", "E301.5(a)",
    "Control functions on new and replacement exterior fixtures",
    "Field performance and independent control classification", "determination", 1, false⟩
  | .dwellingEfficacy => ⟨"2025 OEESC", "E301.5(b)",
    "Efficacy of permanent fixtures in the reviewed dwelling unit",
    "Product testing, installation verification and separate control checks", "determination", 1, false⟩
  | .lightingArea => ⟨"2025 OEESC", "E301.5(b)",
    "Dwelling area entry in the building area lighting calculation",
    "Other spaces and the complete lighting power calculation", "determination", 1, false⟩
  | .energyDoorException => ⟨"2025 OEESC", "E301.3(f)",
    "Eligibility for the added dwelling or restricted door exception",
    "Base door rule, unchanged exceptions, egress and lock safety", "determination", 1, false⟩
  | .dataHVAC => ⟨"2025 OEESC", "E301.3(g)",
    "HVAC review path for a data center or qualifying computer room",
    "Independent load study and referenced system efficiency calculations", "determination", 1, false⟩
  | .computerPath => ⟨"2025 OEESC", "E301.3(h)",
    "Reliance on the excluded computer room path",
    "General alternative methods and the remaining mechanical requirements", "determination", 1, false⟩
  | .dedicatedPower => ⟨"2025 OEESC", "E301.4(a)",
    "Exclusive data center service for the power exception",
    "Distribution efficiency, mixed load compliance and independent system review", "determination", 1, false⟩
  | .voltageDropBasis => ⟨"2025 OEESC", "E301.4(b)",
    "Use of the excluded energy provision as a mandatory voltage drop rule",
    "Oregon electrical and elevator requirements and voluntary design targets", "determination", 1, false⟩
  | .outletException => ⟨"2025 OEESC", "E301.4(c)",
    "Eligibility for a receptacle control exception",
    "Independent safety analysis, other controls and allocation of credits", "determination", 1, false⟩
  | .outletControl => ⟨"2025 OEESC", "E301.4(c)",
    "Automatic control on a reviewed in-scope receptacle without an exception",
    "Selection of required outlets, control coverage, timing and field commissioning", "determination", 1, false⟩
  | .electricMonitoring => ⟨"2025 OEESC", "E301.4(d)",
    "Credit exception for electrical energy monitoring",
    "Underlying metering requirements, other exceptions and credit eligibility", "determination", 1, false⟩
  | .powerAlternative => ⟨"2025 OEESC", "E301.4(e)",
    "Reliance on the excluded general power alternative",
    "The adopted data center provision and independent power review", "determination", 1, false⟩
  | .dataPower => ⟨"2025 OEESC", "E301.4(f)",
    "Power review for distribution serving a data center",
    "Independent distribution efficiency analysis and upstream system boundaries", "determination", 1, false⟩
  | .buildingMonitoring => ⟨"2025 OEESC", "E301.6(b)",
    "Credit exception for whole-building energy monitoring",
    "Underlying monitoring requirements, other exceptions and credit eligibility", "determination", 1, false⟩
  | .packagedSupplemental => ⟨"2025 OEESC", "E301.3(b)",
    "Supplemental electric heat rating for new packaged equipment",
    "Table eligibility, existing buildings and equipment efficiency", "determination", 1, false⟩
  | .packagedFirstStage => ⟨"2025 OEESC", "E301.3(b)",
    "First heating stage on packaged equipment with qualifying resistance heat",
    "Field performance, other stages and existing buildings", "determination", 1, false⟩
  | .packagedSelection => ⟨"2025 OEESC", "E301.3(b)",
    "Equipment selection table for qualifying resistance heating",
    "Contents of referenced tables, efficiency and existing buildings", "determination", 1, false⟩
  | .zoneShutoff => ⟨"2025 OEESC", "E301.3(c)",
    "Zone supply shutoff at a reviewed operating point",
    "Other operating conditions, control sequence coverage and applicable ventilation safeguards", "determination", 1, false⟩
  | .dwellingRecovery => ⟨"2025 OEESC", "E301.3(d)",
    "Outdoor air recovery for a single nontransient dwelling",
    "Recovery efficiency, other ventilation requirements and shared systems", "determination", 1, false⟩
  | .sharedRecovery => ⟨"2025 OEESC", "E301.3(d)",
    "Separate ventilation review of a system serving multiple dwellings",
    "Independent calculations under the referenced shared system provision", "determination", 1, false⟩
  | .radiantFootprint => ⟨"2025 OEESC", "E301.3(e)",
    "Combined occupied spot heating footprint in an enclosed unconditioned space",
    "Field heat distribution, comfort and independent occupancy classification", "determination", 1, false⟩
  | .radiantControls => ⟨"2025 OEESC", "E301.3(e)",
    "Automatic controls for overhead radiant spot heating",
    "Independent verification of the referenced automatic control options", "determination", 1, false⟩
  | .garageSystems => ⟨"2025 OEESC", "E301.3(a)",
    "Ventilation and control systems dedicated to each garage section",
    "Boundary classification, shared equipment outside the export and other mechanical requirements", "determination", 1, false⟩
  | .garageDetection => ⟨"2025 OEESC", "E301.3(a)",
    "Automatic contaminant detection and control response",
    "Sensor placement, calibration, contaminant thresholds and mechanical code calculations", "determination", 1, false⟩
  | .garageLowFlow => ⟨"2025 OEESC", "E301.3(a)",
    "Achievable and programmed airflow relative to design capacity",
    "Outdoor air requirements, safety overrides and independent verification of ventilation rates", "determination", 1, false⟩
  | .garageFanPower => ⟨"2025 OEESC", "E301.3(a)",
    "Combined motor input at half design airflow",
    "Other operating points and independent fan selection or performance testing", "determination", 1, false⟩
  | .garageMechanical => ⟨"2025 OEESC", "E301.3(a)",
    "Mechanical ventilation review for a garage section under OMSC §404",
    "Independent mechanical calculations and enforcement outside the energy provision", "determination", 1, false⟩
  | .officeCredits => ⟨"2025 OEESC", "E301.7(b), Table 11.5.1-1",
    "Whole energy credits for a single office use in climate zone 4C without adjustments",
    "Credit eligibility, adjustments, alterations, mixed uses and other energy requirements",
    "credits", 43, false⟩
  | .energyCredits => ⟨"2025 OEESC", "E301.7(b), Table 11.5.1-1",
    "Whole energy credits for one use and climate zone with applicable footnotes confirmed",
    "Credit eligibility, adjustments, alterations, mixed uses and other energy requirements",
    "credits", 0, false⟩
  | .snowRepair => ⟨"2025 OSSC (April 2026)", "3404.5.2.1.1",
    "Snow design review for lesser structural damage related to snow",
    "Substantial damage, calculated snow loads and independent engineering analysis", "determination", 1, false⟩
  | .criticalRepair => ⟨"2025 OSSC (April 2026)", "3404.5.2.1.2",
    "Critical damage triggers and repair review for lesser structural damage",
    "Damage classification, other repair triggers and independent new construction design", "determination", 1, false⟩
  | .gravityRetrofit => ⟨"2025 OSSC (April 2026)", "3404.5.2.4",
    "Retrofit of substantially damaged gravity members and capacity of identified receivers",
    "Independent load paths, combinations, lateral systems and damaged receivers", "determination", 1, false⟩
  | .alteredCapacity => ⟨"2025 OSSC (April 2026)", "3405.3.3 or 3408.5.2",
    "Remaining gravity capacity after an alteration reduces an existing member's capacity",
    "Design load increase, independent capacity calculations and other limit states", "determination", 1, false⟩
  | Rule.gravityLoad => ⟨"2025 OSSC (April 2026)", "3405.3.3, 3407.6.2 or 3408.5.2",
    "Design gravity load increase on one existing element under the selected alteration provision",
    "Reduced capacity, load combinations, snow basis, exceptions and structural adequacy",
    "N", 0, true⟩
  | .roofLayerWeight => ⟨"2025 OSSC (April 2026)", "3407.6.2 exception 2",
    "Sole increase from adding a second covering over a single layer, exception weight test only",
    "Load trigger, structural capacity, other exceptions and permission to reroof",
    "milli-lb/ft2", 3000, true⟩

/-- Nested counts from a single lot. Reserved stalls are a subset of van stalls. -/
structure LotCounts where
  total : Nat
  accessible : Nat
  van : Nat
  reserved : Nat
  deriving FromJson, ToJson

def Rule.lotCheck : Rule → Bool
  | .parkingCount | .parkingVanCount | .parkingReservedCount => true
  | _ => false

def vanMinimum (accessible : Nat) : Nat := max 1 ((accessible + 7) / 8)

def reservedMinimum (lot : LotCounts) : Nat :=
  let table := if lot.total ≤ 100 then 0 else if lot.total ≤ 400 then 1
    else if lot.total ≤ 500 then 2 else (lot.accessible + 7) / 8
  max table (if lot.accessible ≥ 5 then lot.van else 0)

theorem accessible_monotone (a b : Nat) (h : a ≤ b) :
    accessibleMinimum a ≤ accessibleMinimum b := by
  unfold accessibleMinimum
  repeat' split
  all_goals omega

theorem van_ratio (n : Nat) : n ≤ 8 * vanMinimum n ∧ 1 ≤ vanMinimum n := by
  unfold vanMinimum
  omega

theorem reserve_all_vans (lot : LotCounts) (h : lot.accessible ≥ 5) :
    lot.van ≤ reservedMinimum lot := by
  unfold reservedMinimum
  rw [ite_eq_left h]
  exact Nat.le_max_right _ _

-- Compiling the derived JSON decoder for all evidence profiles exceeds the default budget.
set_option maxRecDepth 2048 in
set_option maxHeartbeats 400000 in
structure Facts where
  rule : Rule
  subject : String
  evidenceRef : Option String := none
  edition : Option String := none
  scopeConfirmed : Option Bool := none
  exceptionsCleared : Option Bool := none
  coverageConfirmed : Option Bool := none
  unit : Option String := none
  measured : Option Nat := none
  uncertainty : Option Nat := none
  fireAccess : Option Fire.Access := none
  fireProfile : Option Fire.Profile := none
  ladder : Option Residential.Ladder := none
  escape : Option Residential.Escape := none
  loft : Option Residential.Loft := none
  amendmentConfirmed : Option Bool := none
  alterationSection : Option String := none
  existingLoadN : Option Nat := none
  existingErrorN : Option Nat := none
  loadBasisConfirmed : Option Bool := none
  pipeRun : Option PipeSupport.Run := none
  pipeSupport : Option PipeSupport.Support := none
  pipeMaterial : Option String := none
  memberKind : Option String := none
  penetrationConfirmed : Option Bool := none
  concealed : Option Bool := none
  exposedFace : Option Bool := none
  nearestEdgeConfirmed : Option Bool := none
  edgeDistanceUm : Option Nat := none
  edgeErrorUm : Option Nat := none
  steelConfirmed : Option Bool := none
  projectionConfirmed : Option Bool := none
  nominalSizeUm : Option Nat := none
  twoWayConfirmed : Option Bool := none
  straightConfirmed : Option Bool := none
  limitedLocation : Option String := none
  locationRequired : Option Bool := none
  openingConfirmed : Option Bool := none
  deadFront : Option Bool := none
  otherAccess : Option Bool := none
  rearWork : Option String := none
  routes : Option (List (List Passage.Rectangle)) := none
  singleEquipment : Option Bool := none
  equipmentWidthErrorUm : Option Nat := none
  twoEndsConfirmed : Option Bool := none
  leavesOpenConfirmed : Option Bool := none
  travelMilliDegrees : Option Nat := none
  travelErrorMilliDegrees : Option Nat := none
  installation : Option String := none
  equipmentTopUm : Option Nat := none
  structuralCeilingUm : Option Nat := none
  footprintConfirmed : Option Bool := none
  systemsClassified : Option Bool := none
  probeUm : Option Nat := none
  elevatorSpace : Option String := none
  drainInventoryConfirmed : Option Bool := none
  componentRef : Option String := none
  maintenanceConfirmed : Option Bool := none
  heatingBoiler : Option Bool := none
  boilerAboveThreshold : Option Bool := none
  boilerBattery : Option Bool := none
  boilerManhole : Option Bool := none
  boilerClearanceBasis : Option String := none
  adaFacility : Option ADA.Facility := none
  adaBay : Option ADA.Bay := none
  refrigerantReview : Option Refrigerant.Record := none
  ductReview : Option Duct.Record := none
  residentialFanReview : Option ResidentialFan.Record := none
  climateReview : Option Climate.Record := none
  splitReview : Option Split.Record := none
  pipeInsulationReview : Option PipeInsulation.Record := none
  rampReview : Option Ramp.Record := none
  elevatorPitReview : Option ElevatorPit.Record := none
  adaDoorReview : Option AccessibleDoor.Record := none
  fixtureSettingReview : Option FixtureSetting.Record := none
  liftDisconnectReview : Option LiftDisconnect.Record := none
  liftPowerReview : Option LiftPower.Record := none
  energyRatingReview : Option EnergyRating.Record := none
  fenestrationReview : Option Fenestration.Record := none
  supplementalHeatReview : Option SupplementalHeat.Record := none
  airBarrierReview : Option AirBarrier.Record := none
  simulationReview : Option Simulation.Record := none
  envelopeOpeningsReview : Option EnvelopeOpenings.Record := none
  insulationReview : Option Insulation.Record := none
  fixtureEfficiencyReview : Option FixtureEfficiency.Record := none
  roomAccessoryReview : Option RoomAccessory.Record := none
  accessibleToiletReview : Option AccessibleToilet.Record := none
  accessibleBasinReview : Option AccessibleBasin.Record := none
  accessibleShowerReview : Option AccessibleShower.Record := none
  accessibleUrinalReview : Option AccessibleUrinal.Record := none
  r3ExpansionReview : Option R3Expansion.Record := none
  accessScopeReview : Option AccessScope.Record := none
  structuralErrataReview : Option StructuralErrata.Record := none
  alternativeApprovalReview : Option AlternativeApproval.Record := none
  tanklessReview : Option Tankless.Record := none
  wetVentReview : Option WetVent.Record := none
  vesselReview : Option Vessel.Record := none
  fireAlarmReview : Option FireAlarm.Record := none
  faultCurrentReview : Option FaultCurrent.Record := none
  measurePackageReview : Option MeasurePackage.Record := none
  zoneControlReview : Option ZoneControl.Record := none
  energySummaryReview : Option EnergySummary.Record := none
  fireTurnReview : Option FireTurn.Record := none
  doorDefaultReview : Option DoorDefault.Record := none
  aerialReview : Option Aerial.Record := none
  parkServiceReview : Option ParkService.Record := none
  parkWalkReview : Option ParkWalk.Record := none
  parkLightingReview : Option ParkLighting.Record := none
  parkLotReview : Option ParkLot.Record := none
  accessTravelReview : Option AccessTravel.Record := none
  parkPlayReview : Option ParkPlay.Record := none
  parkExtentReview : Option ParkExtent.Record := none
  accessAlternateReview : Option AccessAlternate.Record := none
  parkingSignReview : Option ParkingSign.Record := none
  exhaustFanReview : Option ExhaustFan.Record := none
  houseAirReview : Option HouseAir.Record := none
  wiringSupportReview : Option WiringSupport.Record := none
  egressVolumeReview : Option EgressVolume.Record := none
  egressWidthReview : Option EgressWidth.Record := none
  occupantLoadReview : Option OccupantLoad.Record := none
  occupancyReview : Option Occupancy.Record := none
  egressProjectionReview : Option EgressProjection.Record := none
  simpleEnergyReview : Option SimpleEnergy.Record := none
  simpleHvacReview : Option SimpleHvac.Record := none
  simpleLightingReview : Option SimpleLighting.Record := none
  roomLightingReview : Option RoomLighting.Record := none
  exteriorLightingReview : Option ExteriorLighting.Record := none
  dryerLouverReview : Option DryerLouver.Record := none
  stallHeadReview : Option StallHead.Record := none
  serviceBarrierReview : Option ServiceBarrier.Record := none
  commercialAAVReview : Option CommercialAAV.Record := none
  homeAAVReview : Option HomeAAV.Record := none
  smartStatReview : Option SmartStat.Record := none
  grayMarkReview : Option GrayMark.Record := none
  grayWaterReview : Option GrayWater.Record := none
  liftRoofReview : Option LiftRoof.Record := none
  boilerBankReview : Option BoilerBank.Record := none
  liftRoomReview : Option LiftRoom.Record := none
  homeLiftReview : Option HomeLift.Record := none
  dumbwaiterReview : Option Dumbwaiter.Record := none
  liftRecallReview : Option LiftRecall.Record := none
  recallControlReview : Option RecallControl.Record := none
  vesselInstallReview : Option VesselInstall.Record := none
  pressureHistoryReview : Option PressureHistory.Record := none
  inspectionCycleReview : Option InspectionCycle.Record := none
  pipeWorkReview : Option PipeWork.Record := none
  ductlessDisconnectReview : Option DuctlessDisconnect.Record := none
  panelProtectionReview : Option PanelProtection.Record := none
  outletProductReview : Option OutletProduct.Record := none
  pumpProtectionReview : Option PumpProtection.Record := none
  solarShutdownReview : Option SolarShutdown.Record := none
  motorProtectionReview : Option MotorProtection.Record := none
  hazardBondReview : Option HazardBond.Record := none
  conduitSealReview : Option ConduitSeal.Record := none
  dryerExhaustReview : Option DryerExhaust.Record := none
  exhaustOpeningReview : Option ExhaustOpening.Record := none
  cookingExhaustReview : Option CookingExhaust.Record := none
  ductInstallationReview : Option DuctInstallation.Record := none
  buriedDuctReview : Option BuriedDuct.Record := none
  cavityAirReview : Option CavityAir.Record := none
  returnAirReview : Option ReturnAir.Record := none
  combustionAirReview : Option CombustionAir.Record := none
  ventEnclosureReview : Option VentEnclosure.Record := none
  oilVentReview : Option OilVent.Record := none
  poweredEquipmentReview : Option PoweredEquipment.Record := none
  stationaryGeneratorReview : Option StationaryGenerator.Record := none
  kilnReview : Option Kiln.Record := none
  commonVentReview : Option CommonVent.Record := none
  chimneyReview : Option Chimney.Record := none
  hydronicReview : Option Hydronic.Record := none
  oilStorageReview : Option OilStorage.Record := none
  oilTankReview : Option OilTank.Record := none
  residentialHeaterReview : Option ResidentialHeater.Record := none
  solarLoopReview : Option SolarLoop.Record := none
  solarReadyReview : Option SolarReady.Record := none
  pvLocationReview : Option PvLocation.Record := none
  pvPathReview : Option PvPath.Record := none
  pvRoofReview : Option PvRoof.Record := none
  gasRegulatorReview : Option GasRegulator.Record := none
  gasHoldReview : Option GasHold.Record := none
  gasPipeReview : Option GasPipe.Record := none
  garageApplianceReview : Option GarageAppliance.Record := none
  gasMakeupReview : Option GasMakeup.Record := none
  floodServiceReview : Option FloodService.Record := none
  outdoorSupportReview : Option OutdoorSupport.Record := none
  heatPumpDrainReview : Option HeatPumpDrain.Record := none
  rooftopReplacementReview : Option RooftopReplacement.Record := none
  thermalProductReview : Option ThermalProduct.Record := none
  plumbingSafetyReview : Option PlumbingSafety.Record := none
  receptacleReview : Option Receptacle.Record := none
  legacyWiringReview : Option LegacyWiring.Record := none
  manufacturedDuctReview : Option ManufacturedDuct.Record := none
  homeLightReview : Option HomeLight.Record := none
  heatMeasureReview : Option HeatMeasure.Record := none
  showerReview : Option Shower.Record := none
  energyFormReview : Option EnergyForms.Record := none
  energyProjectReview : Option EnergyProject.Record := none
  lightingReview : Option EnergyLighting.Record := none
  energySystemReview : Option EnergySystems.Record := none
  energyHVACReview : Option EnergyHVAC.Record := none
  garageReview : Option Garage.Record := none
  repairReview : Option Repair.Record := none
  interfaceReview : Option Interfaces.Record := none
  accessReview : Option ServiceAccess.Record := none
  installationReview : Option Installation.Record := none
  locationReview : Option Location.Record := none
  structureReview : Option Structure.Record := none
  equipmentReview : Option Equipment.Record := none
  mechanicalRecord : Option MechanicalRecord.Record := none
  hydrogen : Option Hydrogen.Survey := none
  edgeGuard : Option Guard.Survey := none
  pit : Option Access.Pit := none
  mounting : Option Access.Mounting := none
  serviceRects : Option (List Access.Footprint) := none
  serviceSideConfirmed : Option Bool := none
  levelConfirmed : Option Bool := none
  accessOpen : Option Bool := none
  newStructure : Option Bool := none
  roughFrameConfirmed : Option Bool := none
  applianceLocation : Option String := none
  directAccessException : Option Bool := none
  clearWidthUm : Option Nat := none
  clearHeightUm : Option Nat := none
  gradeDepthUm : Option Nat := none
  gradeErrorUm : Option Nat := none
  profileErrorUm : Option Nat := none
  voltsToGround : Option Nat := none
  ratedAmps : Option Nat := none
  distanceUm : Option Nat := none
  distanceErrorUm : Option Nat := none
  qualifyingDevices : Option Bool := none
  excludedDwelling : Option Bool := none
  entranceAndEgress : Option Bool := none
  doorSection : Option String := none
  designatedBatteryRoom : Option Bool := none
  transformerVault : Option Bool := none
  personnelDoor : Option Bool := none
  exitDevice : Option Electrical.Device := none
  lightReview : Option Electrical.Lighting := none
  equipmentWidthUm : Option Nat := none
  equipmentHeightUm : Option Nat := none
  surveyWidthUm : Option Nat := none
  surveyHeightUm : Option Nat := none
  surveyDepthUm : Option Nat := none
  systemVolts : Option Nat := none
  unitBasis : Option String := none
  energizedService : Option Bool := none
  facingCondition : Option Nat := none
  currentKind : Option String := none
  installedYear : Option Nat := none
  installedMonth : Option Nat := none
  conductorsAdequate : Option Bool := none
  conduitAdequate : Option Bool := none
  existingLocation : Option Bool := none
  otherRequirementsMet : Option Bool := none
  useType : Option String := none
  climateZone : Option String := none
  lot : Option LotCounts := none
  pdxLongTerm : Option Bool := none
  vanAisle : Option Bool := none
  sharedAisle : Option Bool := none
  partialHundredConfirmed : Option Bool := none
  deriving FromJson, ToJson

/-- 2025 OEESC E301.7(b). "Other" is a positive classification, never a fallback. -/
def energyCredits (useType zone : String) : Option Nat := do
  let pair ← match useType with
    | "Multifamily" => some (32, 41)
    | "HealthCare" => some (47, 47)
    | "HotelMotel" => some (42, 34)
    | "Office" => some (43, 42)
    | "Restaurant" => some (49, 49)
    | "Retail" => some (38, 36)
    | "Education" => some (41, 39)
    | "Warehouse" => some (30, 30)
    | "Other" => some (23, 23)
    | _ => none
  match zone with
  | "4C" => some pair.1
  | "5B" => some pair.2
  | _ => none

def energySelection (f : Facts) : Option Nat := do
  energyCredits (← f.useType) (← f.climateZone)

/-- 90.9 and Table 110.26(A)(1). Compare with one published basis.
The SI dimensions are not conversions of the customary dimensions. -/
def panelLimit (si : Bool) (volts cond : Nat) : Nat :=
  if volts ≤ 150 || cond == 1 then (if si then 900000 else inches 36)
  else if volts ≤ 600 && cond == 2 then (if si then 1000000 else inches 42)
  else if volts ≤ 600 || cond == 2 then (if si then 1200000 else inches 48)
  else if si then 1500000 else inches 60

theorem panelDepthBounds (si : Bool) (volts cond : Nat) :
    900000 ≤ panelLimit si volts cond ∧ panelLimit si volts cond ≤ 1524000 := by
  unfold panelLimit inches
  repeat' split
  all_goals omega

theorem lowVoltageDepth (si : Bool) (volts a b : Nat) (h : volts ≤ 150) :
    panelLimit si volts a = panelLimit si volts b := by
  simp [panelLimit, h]

def widthLimit (f : Facts) := max (inches 30) (f.equipmentWidthUm.getD 0)

def heightLimit (f : Facts) :=
  max (if f.unitBasis == some "SI" then 2000000 else inches 78) (f.equipmentHeightUm.getD 0)

def depthLimit (f : Facts) :=
  panelLimit (f.unitBasis == some "SI") (f.voltsToGround.getD 0) (f.facingCondition.getD 0)

theorem widthCoversEquipment (f : Facts) :
    inches 30 ≤ widthLimit f ∧ f.equipmentWidthUm.getD 0 ≤ widthLimit f :=
  ⟨Nat.le_max_left _ _, Nat.le_max_right _ _⟩

theorem heightCoversEquipment (f : Facts) :
    f.equipmentHeightUm.getD 0 ≤ heightLimit f := Nat.le_max_right _ _

def panelSurvey (r : Rule) := r == .panelWidth || r == .panelHeight

/-- Shared survey dimensions. Keep the edition, triggers and citations on the original rule. -/
def Rule.accessBase : Rule → Rule
  | .homeOpeningShort => .applianceOpeningShort
  | .homeOpeningLong => .applianceOpeningLong
  | .homeRouteWidth => .applianceRouteWidth
  | .homeRouteHeight => .applianceRouteHeight
  | .homeRouteLength => .applianceRouteLength
  | .homeAtticDeck => .atticFloorWidth
  | .homeLining => .underfloorLining
  | .homeService => .applianceService
  | r => r

def Rule.homeAccess (r : Rule) : Bool := r != r.accessBase

def homeCitation (f : Facts) (fallback : String) : String :=
  match f.applianceLocation with
  | some "attic" => "M1305.1.2"
  | some "underfloor" => "M1305.1.3"
  | _ => fallback

def Rule.applianceRoute : Rule → Bool
  | .applianceRouteWidth | .applianceRouteHeight | .applianceRouteLength => true
  | _ => false

def Rule.applianceOpening : Rule → Bool
  | .applianceOpeningShort | .applianceOpeningLong => true
  | _ => false

def Rule.accessCheck (r : Rule) : Bool :=
  let r := r.accessBase
  r.applianceRoute || r.applianceOpening || r == .atticFloorWidth || r == .underfloorLining

def routeClass (f : Facts) : Access.Length :=
  let classify := if f.rule.homeAccess then Access.residentialLength else Access.lengthClass
  classify (f.applianceLocation == some "attic") (f.unitBasis == some "SI")
    (f.clearWidthUm.getD 0) (f.clearHeightUm.getD 0) (f.profileErrorUm.getD 0)

def routeSpec (s : Spec) (f : Facts) : Spec :=
  let room := f.applianceLocation == some "room"
  let si := f.unitBasis == some "SI"
  let citation := if f.rule.homeAccess then homeCitation f s.citation else if room then "306.2" else if f.applianceLocation == some "attic" then "306.3" else "306.4"
  if f.rule.accessBase == .applianceOpeningShort then
    let limit := if f.applianceLocation == some "attic" then 508000 else Access.width false si
    { s with citation, limit }
  else if f.rule.accessBase == .applianceOpeningLong then { s with citation }
  else if f.rule.accessBase == .atticFloorWidth then { s with limit := if si then 610000 else 609600 }
  else if f.rule.accessBase == .underfloorLining then { s with limit := if si then 102000 else 101600 }
  else if f.rule.accessBase == .applianceRouteWidth then { s with citation, limit := Access.width room si }
  else if f.rule.accessBase == .applianceRouteHeight then { s with citation, limit := Access.height room }
  else if routeClass f == .extended then
    { s with citation := citation ++ " exception 2", limit := if si then 15250000 else 15240000 }
  else { s with citation, limit := 6096000 }

/-- The greatest whole-newton value that does not exceed a 5% increase.
    The two load bounds are independent. Use the smallest plausible baseline. -/
def gravityLimit (baseline : Nat) : Nat := 105 * baseline / 100

theorem gravity_limit_exact (b proposed : Nat) :
    proposed ≤ gravityLimit b ↔ 100 * proposed ≤ 105 * b := by
  unfold gravityLimit
  omega

theorem gravity_bound (b eb proposed ep actualBefore actualAfter : Nat)
    (hb : b ≤ actualBefore + eb) (hp : actualAfter ≤ proposed + ep)
    (h : proposed + ep ≤ gravityLimit (b - eb)) :
    100 * actualAfter ≤ 105 * actualBefore := by
  rw [gravity_limit_exact] at h
  omega

def gravitySection (f : Facts) : Option String :=
  match f.alterationSection with
  | some "3405.3.3" => some "3405.3.3"
  | some "3407.6.2" => some "3407.6.2"
  | some "3408.5.2" => some "3408.5.2"
  | _ => none

def dedicatedLimit (top : Nat) (si : Bool) (ceiling : Option Nat) : Nat :=
  let target := top + (if si then 1800000 else inches 72)
  match ceiling with
  | some c => min c target
  | none => target

theorem dedicated_ceiling_cap (top c : Nat) (si : Bool) :
    dedicatedLimit top si (some c) ≤ c ∧
    dedicatedLimit top si (some c) ≤ dedicatedLimit top si none :=
  ⟨Nat.min_le_left _ _, Nat.min_le_right _ _⟩

def Rule.limited (r : Rule) : Bool := r == .limitedShort || r == .limitedLong

def limitedSide (isLong crawl si : Bool) : Nat :=
  if isLong && crawl then inches 30 else if si then 559000 else inches 22

theorem limited_order (crawl si : Bool) :
    limitedSide false crawl si ≤ limitedSide true crawl si := by
  cases crawl <;> cases si <;> decide

def Rule.plumbingPlate (r : Rule) := r == .nailThickness || r == .nailExtension
def Rule.protection (r : Rule) := r.plumbingPlate || r == .shieldThickness || r == .shieldExtension

/-- The plumbing threshold is ambiguous at equality. The mechanical limit is strict. -/
def edgeCutoff (plumbing si : Bool) :=
  if plumbing then inches 1 else if si then 32000 else 31750

def plateLimit (r : Rule) (si : Bool) : Nat :=
  match r with
  | .shieldThickness => 1460500
  | .shieldExtension => if si then 51000 else inches 2
  | .nailThickness => if si then 1200000 else 1214120
  | .nailExtension => if si then 38000 else 38100
  | _ => 0

inductive EdgeBand where
  | inside | outside | uncertain
  deriving DecidableEq

def edgeBand (plumbing si : Bool) (gap error : Nat) : EdgeBand :=
  let cutoff := edgeCutoff plumbing si
  if gap + error < cutoff then .inside
  else if cutoff + error < gap || (!plumbing && cutoff + error == gap) then .outside
  else .uncertain

theorem inside_edge (plumbing si : Bool) (gap error : Nat) :
    edgeBand plumbing si gap error = .inside ↔ gap + error < edgeCutoff plumbing si := by
  unfold edgeBand
  dsimp
  split
  · simp_all
  · split <;> simp_all

theorem outside_edge (plumbing si : Bool) (gap error : Nat)
    (h : edgeBand plumbing si gap error = .outside) :
    edgeCutoff plumbing si + error ≤ gap ∧
      (plumbing → edgeCutoff plumbing si + error < gap) := by
  unfold edgeBand at h
  dsimp at h
  split at h
  · contradiction
  · split at h
    · cases plumbing <;> simp_all <;> omega
    · contradiction

/-- Nominal pipe designation on the chosen published basis, never measured outside diameter. -/
def cleanoutMinimum (si : Bool) (size : Nat) : Nat :=
  if si then (if size ≤ 50000 then 457000 else 610000)
  else if size ≤ inches 2 then inches 18 else inches 24

theorem cleanout_inclusive (si : Bool) (n : Nat) :
    cleanoutMinimum si n = (if si then 457000 else 457200) ↔
      n ≤ (if si then 50000 else 50800) := by
  cases si
  · by_cases h : n ≤ 50800 <;> simp [cleanoutMinimum, inches, h]
  · by_cases h : n ≤ 50000 <;> simp [cleanoutMinimum, h]

def Rule.ladderCheck : Rule → Bool
  | .loftRungWidth | .loftPitchMin | .loftPitchMax | .loftPitchSpread
  | .loftIncline | .loftRungRating => true
  | _ => false

def ladderFacts (f : Facts) (s : Residential.Ladder) : Facts :=
  match f.rule with
  | .loftRungWidth => { f with measured := s.widthsUm.min?, uncertainty := some s.widthErrorUm }
  | .loftPitchMin => { f with measured := s.pitchesUm.min?, uncertainty := some s.pitchErrorUm }
  | .loftPitchMax => { f with measured := s.pitchesUm.max?, uncertainty := some s.pitchErrorUm }
  | .loftPitchSpread => { f with
      measured := some (Residential.spread s.pitchesUm)
      uncertainty := some (if s.pitchesUm.length == 1 then 0 else 2 * s.pitchErrorUm) }
  | .loftIncline => { f with
      measured := some (Residential.deviation s.angleMilliDegrees)
      uncertainty := some s.angleErrorMilliDegrees }
  | .loftRungRating => { f with measured := s.ratings.bind List.min?, uncertainty := some 0 }
  | _ => f

def Rule.loftCheck : Rule → Bool
  | .loftFloorArea | .loftHighArea | .loftBelow | .loftHeadroom | .loftRoomShare => true
  | r => r.ladderCheck

def loftLimit (f : Facts) : Nat :=
  let si := f.unitBasis == some "SI"
  match f.rule with
  | .loftRungWidth => if si then 305000 else inches 12
  | .loftPitchMin => inches 10
  | .loftPitchMax => if si then 356000 else inches 14
  | .loftPitchSpread => if si then 9500 else 9525
  | .loftIncline => 5000
  | .loftRungRating => if si then 136000 else 300000
  | .loftFloorArea => Residential.cap si - 1
  | .loftHighArea => (f.loft.map (·.areaUm2)).getD 0 / 2
  | .loftRoomShare => 2 * (f.loft.bind (·.roomAreaUm2)).getD 0 / 3
  | .loftBelow => Residential.high si
  | .loftHeadroom => Residential.low si
  | _ => 0

def loftFacts (f : Facts) : Facts :=
  match f.loft with
  | none => f
  | some l =>
    match f.rule with
    | .loftFloorArea => { f with measured := some l.areaUm2, uncertainty := some l.areaErrorUm2 }
    | .loftHeadroom => { f with
        measured := ((l.zones.getD []).map (·.heightUm)).min?
        uncertainty := l.heightErrorUm }
    | .loftHighArea => { f with
        measured := l.zones.map (Residential.highArea (f.unitBasis == some "SI"))
        uncertainty := some (Residential.halfError l.areaErrorUm2) }
    | .loftRoomShare => { f with
        measured := some l.areaUm2
        uncertainty := l.roomErrorUm2.map (Residential.shareError l.areaErrorUm2) }
    | _ => (f.ladder.map (ladderFacts f)).getD f

def Rule.pdxFire : Rule → Bool
  | .pdxAccessSeparation | .pdxHydrantWidth | .pdxDeadEndWidth | .pdxLaneSigns | .pdxGateWidth | .pdxGateMotion => true
  | _ => false

def fireSelection (f : Facts) : Fire.Selection :=
  match f.fireAccess with
  | none => .missing
  | some a =>
    match f.rule with
    | .pdxAccessSeparation => Fire.separationCheck a
    | .pdxHydrantWidth =>
      match a.hydrantConfirmed with
      | some true => .limit (Fire.ft 26)
      | some false => .outside
      | none => .missing
    | .pdxDeadEndWidth =>
      match a.deadEndConfirmed, a.lengthUm, a.lengthErrorUm with
      | some false, _, _ => .outside
      | some true, some d, some e => Fire.deadEnd d e
      | _, _, _ => .missing
    | .pdxLaneSigns =>
      match a.roadWidthUm, a.widthErrorUm with
      | some w, some e => Fire.sides w e
      | _, _ => .missing
    | .pdxGateWidth => Fire.gateWidth a
    | .pdxGateMotion =>
      if a.motion.isNone then .missing
      else if (a.motion.bind Fire.motionValue).isNone then .review else .limit 1
    | _ => .outside

def Rule.grade (r : Rule) : Bool := r == .pdxFireGrade || r == .yamhillFireGrade

def gradeFacts (f : Facts) : Facts :=
  let count := do
    let p ← f.fireProfile
    let .limit percent := Fire.gradeLimit (f.rule == Rule.pdxFireGrade) p | none
    return Fire.failures percent (← p.segments)
  { f with measured := count, uncertainty := some 0 }

def fireFacts (f : Facts) : Facts :=
  if f.rule.grade then gradeFacts f else
  match f.rule, f.fireAccess with
  | .pdxAccessSeparation, some a =>
    { f with measured := a.separationUm, uncertainty := a.separationErrorUm }
  | .pdxGateMotion, some a =>
    { f with measured := a.motion.bind Fire.motionValue, uncertainty := some 0 }
  | .pdxLaneSigns, some a => { f with measured := a.signedSides, uncertainty := some 0 }
  | _, _ => f

def Rule.adaCountCheck (r : Rule) := r == .adaCount || r == .adaVanCount

def Rule.adaBay : Rule → Bool
  | .adaWidths | .adaLength | .adaHeadroom | .adaAisleSide | .adaLayout
  | .adaSignHeight | .adaSignContent | .adaSlope | .adaLevel | .adaFinish | .adaOpenings | .adaOverhang => true
  | _ => false

def adaSpec (s : Spec) (f : Facts) : Spec :=
  let si := f.unitBasis == some "SI"
  let b := f.adaBay.getD {}
  match f.rule with
  | .adaVanCount => { s with limit := ADA.vanCount (f.adaFacility.getD default) }
  | .adaLength => { s with limit := b.stallLengthUm.getD 0 + b.twiceOffsetUm.getD 0 }
  | .adaHeadroom => { s with limit := ADA.clearance si }
  | .adaSignHeight => { s with limit := ADA.aisle si }
  | _ => s

def adaSurvey (f : Facts) (b : ADA.Bay) : Option ADA.Survey :=
  match f.rule with
  | .adaSlope => some (b.both ADA.Surface.grade)
  | .adaLevel => some b.level
  | .adaFinish => some (b.both ADA.Surface.finish)
  | .adaOpenings => some (b.both (·.openings (f.unitBasis == some "SI")))
  | .adaOverhang => some b.overhang
  | _ => none

def adaFacts (f : Facts) : Facts :=
  if !(f.rule.adaBay || f.rule.adaCountCheck) then f else
  let b := f.adaBay.getD {}
  let n := match f.rule with
    | .adaCount => f.adaFacility.map (fun a => (ADA.shortages a).total)
    | .adaVanCount => f.adaFacility.map (·.vans)
    | .adaWidths => (ADA.widthResult b (f.unitBasis == some "SI")).bind fun w =>
      match w with
      | .met => some 1
      | .failed => some 0
      | .review => none
    | .adaLength => b.aisleLengthUm
    | .adaHeadroom => b.clearancesUm.bind List.min?
    | .adaAisleSide => b.passengerSide.map Bool.toNat
    | .adaLayout => ADA.layout b
    | .adaSignContent => ADA.signContent b
    | .adaSignHeight => b.signHeightUm
    | _ => (adaSurvey f b).bind ADA.Survey.value
  let e := match f.rule with
    | .adaLength => b.lengthErrorUm
    | .adaHeadroom => b.clearanceErrorUm
    | .adaSignHeight => b.signErrorUm
    | _ => some 0
  { f with measured := n, uncertainty := e }

def Rule.refrigerantKind : Rule → Option Refrigerant.Check
  | .shaftRated => some .rated
  | .shaftWater => some .water
  | .shaftCharge => some .charge
  | .shaftExterior => some .exterior
  | .shaftTested => some .tested
  | .a2lStandard => some .standard
  | _ => none

def refrigerantResult (f : Facts) : Option Equipment.Finding := do
  Refrigerant.evaluate (← f.rule.refrigerantKind) (← f.refrigerantReview)

def refrigerantFacts (f : Facts) : Facts :=
  if f.rule.refrigerantKind.isNone then f
  else { f with measured := (refrigerantResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.ductKind : Rule → Option Duct.Check
  | .ductWrap26 => some .wrap
  | .ductOutsideLength26 => some .length
  | .ductCover26 => some .cover
  | .ductFill26 => some .fill
  | .ductDepthMarkers26 => some .markers
  | .ductCrawlFloor26 => some .floor
  | .ductSeamOverlap26 => some .overlap
  | .ductSeamSeal26 => some .seal
  | .ductMeasures26 => some .measures
  | .ductVapor26 => some .vapor
  | .ductTest26 => some .procedure
  | .ductReport26 => some .report
  | .ductLeakage26 => some .leakage
  | .ductBlower26 => some .blower
  | .ductCooling26 => some .cooling
  | .ductWrap => some .wrap
  | .ductOutsideLength => some .length
  | .ductCover => some .cover
  | .ductFill => some .fill
  | .ductDepthMarkers => some .markers
  | .ductCrawlFloor => some .floor
  | .ductSeamOverlap => some .overlap
  | .ductSeamSeal => some .seal
  | .ductMeasures => some .measures
  | .ductVapor => some .vapor
  | _ => none

def Rule.duct2026 (rule : Rule) : Bool := (spec rule).edition == "2026 ORSC"

def ductResult (f : Facts) : Option Equipment.Finding := do
  Duct.evaluate (← f.rule.ductKind) (← f.ductReview) f.rule.duct2026

def ductFacts (f : Facts) : Facts :=
  if f.rule.ductKind.isNone then f
  else { f with measured := (ductResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.residentialFanKind : Rule → Option ResidentialFan.Check
  | .fanEfficacy26 => some .efficacy
  | .fanSupply26 => some .supply
  | _ => none

def residentialFanResult (f : Facts) : Option Equipment.Finding := do
  ResidentialFan.evaluate (← f.rule.residentialFanKind) (← f.residentialFanReview)

def residentialFanFacts (f : Facts) : Facts :=
  if f.rule.residentialFanKind.isNone then f
  else { f with measured := (residentialFanResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.climateKind : Rule → Option Climate.Check
  | .thermostat26 => some .presence
  | .temperatureLow26 => some .low
  | .temperatureHigh26 => some .high
  | .temperatureSequence26 => some .sequence
  | .temperatureBand26 => some .band
  | .temperatureSetback26 => some .setback
  | .temperatureReset26 => some .reset
  | .smartThermostat26 => some .smart
  | .humidistat26 => some .humidity
  | .humidityUpper26 => some .upper
  | .humidityLower26 => some .lower
  | _ => none

def climateResult (f : Facts) : Option Equipment.Finding := do
  Climate.evaluate (← f.rule.climateKind) (← f.climateReview)

def climateFacts (f : Facts) : Facts :=
  if f.rule.climateKind.isNone then f
  else { f with measured := (climateResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.splitKind : Rule → Option Split.Check
  | .splitOperation26 => some .operation
  | .splitFirstStage26 => some .stage
  | .splitBackup26 => some .backup
  | .splitException26 => some .exceptionPath
  | _ => none

def splitResult (f : Facts) : Option Equipment.Finding := do
  Split.evaluate (← f.rule.splitKind) (← f.splitReview)

def splitFacts (f : Facts) : Facts :=
  if f.rule.splitKind.isNone then f
  else { f with measured := (splitResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.pipeInsulationKind : Rule → Option PipeInsulation.Check
  | .mechanicalPipeR26 => some .mechanical
  | .waterPipeR26 => some .water
  | .heaterPipeR26 => some .heater
  | .pipeShield26 => some .shield
  | .pipeTape26 => some .tape
  | _ => none

def pipeInsulationResult (f : Facts) : Option Equipment.Finding := do
  PipeInsulation.evaluate (← f.rule.pipeInsulationKind) (← f.pipeInsulationReview)

def pipeInsulationFacts (f : Facts) : Facts :=
  if f.rule.pipeInsulationKind.isNone then f
  else { f with measured := (pipeInsulationResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.rampKind : Rule → Option Ramp.Check
  | .adaRampSlope => some .running
  | .adaRampCross => some .cross
  | .adaRampRise => some .rise
  | _ => none

def rampResult (f : Facts) : Option Equipment.Finding := do
  Ramp.evaluate (← f.rule.rampKind) (← f.rampReview) f.unitBasis

def rampFacts (f : Facts) : Facts :=
  if f.rule.rampKind.isNone then f
  else { f with measured := (rampResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.elevatorPitKind : Rule → Option ElevatorPit.Check
  | .elevatorPitMaterial => some .material
  | .elevatorPitOpenings => some .perforation
  | .elevatorPitHeight => some .height
  | _ => none

def elevatorPitResult (f : Facts) : Option Equipment.Finding := do
  ElevatorPit.evaluate (← f.rule.elevatorPitKind) (← f.elevatorPitReview)

def elevatorPitFacts (f : Facts) : Facts :=
  if f.rule.elevatorPitKind.isNone then f
  else { f with measured := (elevatorPitResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.adaDoorKind : Rule → Option AccessibleDoor.Check
  | .adaDoorHardware => some .hardware
  | .adaDoorCloser => some .closer
  | .adaDoorSpring => some .spring
  | .adaDoorForce => some .force
  | .adaDoorWidth => some .width
  | .adaDoorThreshold => some .threshold
  | _ => none

def adaDoorResult (f : Facts) : Option Equipment.Finding := do
  AccessibleDoor.evaluate (← f.rule.adaDoorKind) (← f.adaDoorReview)

def adaDoorFacts (f : Facts) : Facts :=
  if f.rule.adaDoorKind.isNone then f
  else { f with measured := (adaDoorResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.fixtureSettingKind : Rule → Option FixtureSetting.Check
  | .fixtureSettingSide => some .side
  | .fixtureSettingFront => some .front
  | .fixtureSettingSpacing => some .spacing
  | _ => none

def fixtureSettingResult (f : Facts) : Option Equipment.Finding := do
  FixtureSetting.evaluate (← f.rule.fixtureSettingKind) (← f.fixtureSettingReview)

def fixtureSettingFacts (f : Facts) : Facts :=
  if f.rule.fixtureSettingKind.isNone then f
  else { f with measured := (fixtureSettingResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.liftDisconnectKind : Rule → Option LiftDisconnect.Check
  | .liftDisconnectDoor => some .door
  | .liftDisconnectGroup => some .group
  | .liftDisconnectControl => some .control
  | .liftDisconnectController => some .controller
  | .liftDisconnectSight => some .sight
  | .liftDisconnectRunway => some .runway
  | .liftDisconnectSwing => some .swing
  | _ => none

def liftDisconnectResult (f : Facts) : Option Equipment.Finding := do
  LiftDisconnect.evaluate (← f.rule.liftDisconnectKind) (← f.liftDisconnectReview)

def liftDisconnectFacts (f : Facts) : Facts :=
  if f.rule.liftDisconnectKind.isNone then f
  else { f with measured := (liftDisconnectResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.liftPowerKind : Rule → Option LiftPower.Check
  | .liftPowerGfci => some .gfci
  | .liftPowerRemote => some .remote
  | .liftPowerOpening => some .opening
  | .liftPowerAutoClose => some .autoClose
  | .liftPowerRestore => some .restore
  | _ => none

def liftPowerResult (f : Facts) : Option Equipment.Finding := do
  LiftPower.evaluate (← f.rule.liftPowerKind) (← f.liftPowerReview)

def liftPowerFacts (f : Facts) : Facts :=
  if f.rule.liftPowerKind.isNone then f
  else { f with measured := (liftPowerResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.energyRatingKind : Rule → Option EnergyRating.Check
  | .eriScore26 => some .index
  | .eriEnvelope26 => some .envelope
  | .eriVerification26 => some .verifier
  | .eriSoftware26 => some .software
  | .eriPermit26 => some .proposedReport
  | .eriOccupancy26 => some .confirmedReport
  | _ => none

def energyRatingResult (f : Facts) : Option Equipment.Finding := do
  EnergyRating.evaluate (← f.rule.energyRatingKind) (← f.energyRatingReview)

def energyRatingFacts (f : Facts) : Facts :=
  if f.rule.energyRatingKind.isNone then f
  else { f with measured := (energyRatingResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.fenestrationKind : Rule → Option Fenestration.Check
  | .openingRate26 => some .rate
  | .openingTest26 => some .test
  | .openingListing26 => some .listing
  | .openingSeal26 => some .sealing
  | .openingGlass26 => some .glass
  | _ => none

def fenestrationResult (f : Facts) : Option Equipment.Finding := do
  Fenestration.evaluate (← f.rule.fenestrationKind) (← f.fenestrationReview)

def fenestrationFacts (f : Facts) : Facts :=
  if f.rule.fenestrationKind.isNone then f
  else { f with measured := (fenestrationResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.supplementalHeatKind : Rule → Option SupplementalHeat.Check
  | .backupLockout26 => some .lockout
  | .backupEvent26 => some .event
  | _ => none

def supplementalHeatResult (f : Facts) : Option Equipment.Finding := do
  SupplementalHeat.evaluate (← f.rule.supplementalHeatKind) (← f.supplementalHeatReview)

def supplementalHeatFacts (f : Facts) : Facts :=
  if f.rule.supplementalHeatKind.isNone then f
  else { f with measured := (supplementalHeatResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.airBarrierKind : Rule → Option AirBarrier.Check
  | .airContinuity26 => some .continuity
  | .airSealant26 => some .sealant
  | .airJoints26 => some .joints
  | .airBlower26 => some .leakage
  | .airDuctTest26 => some .ductTesting
  | .airPlate26 => some .topPlate
  | .airGeneral26 => some .general
  | .airCeiling26 => some .ceiling
  | .airAttic26 => some .atticAccess
  | .airWalls26 => some .walls
  | .airKnee26 => some .kneeWalls
  | .airRim26 => some .rim
  | .airFloor26 => some .floors
  | .airShaft26 => some .shafts
  | .airGarage26 => some .garage
  | .airLights26 => some .recessedLighting
  | .airBath26 => some .showerTub
  | .airBoxes26 => some .boxes
  | .airBoots26 => some .registerBoots
  | _ => none

def airBarrierResult (f : Facts) : Option Equipment.Finding := do
  AirBarrier.evaluate (← f.rule.airBarrierKind) (← f.airBarrierReview)

def airBarrierFacts (f : Facts) : Facts :=
  if f.rule.airBarrierKind.isNone then f
  else { f with measured := (airBarrierResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.simulationKind : Rule → Option Simulation.Check
  | .simAnnual26 => some .performance
  | .simEnvelope26 => some .envelope
  | .simTool26 => some .software
  | .simInputs26 => some .inputs
  | .simVendor26 => some .vendorTesting
  | .simPermit26 => some .permitReport
  | .simOccupancy26 => some .occupancyReport
  | _ => none

def simulationResult (f : Facts) : Option Equipment.Finding := do
  Simulation.evaluate (← f.rule.simulationKind) (← f.simulationReview)

def simulationFacts (f : Facts) : Facts :=
  if f.rule.simulationKind.isNone then f
  else { f with measured := (simulationResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.envelopeOpeningsKind : Rule → Option EnvelopeOpenings.Check
  | .envelopeLabel26 => some .thermalLabel
  | .envelopeSolarium26 => some .solarium
  | .envelopeAlteration26 => some .alteration
  | .envelopeHeaders26 => some .headers
  | .envelopeBelowGrade26 => some .belowGrade
  | .envelopeCeiling26 => some .ceiling
  | .envelopePerimeter26 => some .perimeter
  | .envelopeHydronic26 => some .hydronic
  | _ => none

def envelopeOpeningsResult (f : Facts) : Option Equipment.Finding := do
  EnvelopeOpenings.evaluate (← f.rule.envelopeOpeningsKind) (← f.envelopeOpeningsReview)

def envelopeOpeningsFacts (f : Facts) : Facts :=
  if f.rule.envelopeOpeningsKind.isNone then f
  else { f with measured := (envelopeOpeningsResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.insulationKind : Rule → Option Insulation.Check
  | .insulationProduct26 => some .product
  | .insulationBatt26 => some .batt
  | .insulationExposure26 => some .exposure
  | .insulationAccess26 => some .service
  | .insulationVapor26 => some .vapor
  | .insulationCover26 => some .ground
  | .insulationAttic26 => some .attic
  | .insulationDepth26 => some .thickness
  | .insulationVent26 => some .clearance
  | .insulationRecess26 => some .recessed
  | .insulationBaffle26 => some .baffles
  | .insulationBuried26 => some .belowGrade
  | .insulationHatch26 => some .hatch
  | .insulationDam26 => some .retention
  | .insulationDoor26 => some .verticalDoor
  | .insulationStair26 => some .pullDown
  | _ => none

def insulationResult (f : Facts) : Option Equipment.Finding := do
  Insulation.evaluate (← f.rule.insulationKind) (← f.insulationReview)

def insulationFacts (f : Facts) : Facts :=
  if f.rule.insulationKind.isNone then f
  else { f with measured := (insulationResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.fixtureEfficiencyKind : Rule → Option FixtureEfficiency.Check
  | .lavatoryRate26 => some .lavatory
  | .urinalVolume26 => some .urinal
  | .kitchenRate26 => some .kitchenSink
  | _ => none

def fixtureEfficiencyResult (f : Facts) : Option Equipment.Finding := do
  FixtureEfficiency.evaluate (← f.rule.fixtureEfficiencyKind) (← f.fixtureEfficiencyReview)

def fixtureEfficiencyFacts (f : Facts) : Facts :=
  if f.rule.fixtureEfficiencyKind.isNone then f
  else { f with measured := (fixtureEfficiencyResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.roomAccessoryKind : Rule → Option RoomAccessory.Check
  | .adaMirrorHeight => some .mirror
  | .adaShelfHeight => some .shelf
  | _ => none

def roomAccessoryResult (f : Facts) : Option Equipment.Finding := do
  RoomAccessory.evaluate (← f.rule.roomAccessoryKind) (← f.roomAccessoryReview)

def roomAccessoryFacts (f : Facts) : Facts :=
  if f.rule.roomAccessoryKind.isNone then f
  else { f with measured := (roomAccessoryResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.accessibleToiletKind : Rule → Option AccessibleToilet.Check
  | .adaToiletLocation => some .location
  | .adaToiletClearance => some .clearance
  | .adaToiletOverlap => some .overlap
  | .adaToiletSeat => some .seat
  | .adaToiletSideBar => some .sideBar
  | .adaToiletRearBar => some .rearBar
  | .adaToiletFlush => some .flush
  | .adaToiletDispenser => some .dispenser
  | .adaCompartmentWidth => some .compartmentWidth
  | .adaCompartmentDepth => some .compartmentDepth
  | _ => none

def accessibleToiletResult (f : Facts) : Option Equipment.Finding := do
  AccessibleToilet.evaluate (← f.rule.accessibleToiletKind) (← f.accessibleToiletReview)

def accessibleToiletFacts (f : Facts) : Facts :=
  if f.rule.accessibleToiletKind.isNone then f
  else { f with measured := (accessibleToiletResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.accessibleBasinKind : Rule → Option AccessibleBasin.Check
  | .adaBasinFloor => some .floorSpace
  | .adaBasinAlcove => some .alcove
  | .adaBasinKnee => some .knee
  | .adaBasinToe => some .toe
  | .adaBasinCabinet => some .cabinetry
  | .adaBasinHeight => some .height
  | .adaBasinFaucet => some .faucet
  | .adaBasinMetering => some .metering
  | .adaBasinPipes => some .pipes
  | _ => none

def accessibleBasinResult (f : Facts) : Option Equipment.Finding := do
  AccessibleBasin.evaluate (← f.rule.accessibleBasinKind) (← f.accessibleBasinReview)

def accessibleBasinFacts (f : Facts) : Facts :=
  if f.rule.accessibleBasinKind.isNone then f
  else { f with measured := (accessibleBasinResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.accessibleUrinalKind : Rule → Option AccessibleUrinal.Check
  | .adaUrinalHeight => some .height
  | .adaUrinalDepth => some .depth
  | .adaUrinalFloor => some .clearFloor
  | .adaUrinalControls => some .flushControls
  | _ => none

def accessibleUrinalResult (f : Facts) : Option Equipment.Finding := do
  AccessibleUrinal.evaluate (← f.rule.accessibleUrinalKind) (← f.accessibleUrinalReview)

def accessibleUrinalFacts (f : Facts) : Facts :=
  if f.rule.accessibleUrinalKind.isNone then f
  else { f with measured := (accessibleUrinalResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.accessibleShowerKind : Rule → Option AccessibleShower.Check
  | .adaTransferSize => some .transferSize
  | .adaTransferEntry => some .transferEntry
  | .adaTransferClearance => some .transferClearance
  | .adaRollInSize => some .rollInSize
  | .adaRollInEntry => some .rollInEntry
  | .adaRollInClearance => some .rollInClearance
  | .adaAlternateSize => some .alternateSize
  | .adaAlternateEntry => some .alternateEntry
  | .adaShowerBars => some .showerBars
  | .adaSeatHeight => some .seatHeight
  | .adaSeatPosition => some .seatPosition
  | .adaSeatRectangle => some .seatRectangle
  | .adaSeatLShape => some .seatLShape
  | .adaSeatStrength => some .seatStrength
  | .adaShowerSeat => some .showerSeat
  | .adaShowerOperation => some .showerOperation
  | .adaTransferControls => some .transferControls
  | .adaRollInControls => some .rollInControls
  | .adaAlternateControls => some .alternateControls
  | .adaShowerSpray => some .showerSpray
  | .adaShowerWater => some .showerWater
  | .adaShowerThreshold => some .showerThreshold
  | .adaShowerEnclosure => some .showerEnclosure
  | _ => none

def accessibleShowerResult (f : Facts) : Option Equipment.Finding := do
  AccessibleShower.evaluate (← f.rule.accessibleShowerKind) (← f.accessibleShowerReview)

def accessibleShowerFacts (f : Facts) : Facts :=
  if f.rule.accessibleShowerKind.isNone then f
  else { f with measured := (accessibleShowerResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.r3ExpansionKind : Rule → Option R3Expansion.Check
  | .r3Stories => some .stories
  | .r3Height => some .height
  | .r3Roof => some .roof
  | .r3Dwellings => some .dwellings
  | .r3Multifamily => some .multifamily
  | .r3TotalArea => some .totalArea
  | .r3Occupancy => some .occupancy
  | .r3SharedArea => some .sharedArea
  | .r3Partitions => some .partitions
  | .r3Horizontal => some .horizontal
  | .r3SameLot => some .sameLot
  | .r3Residence => some .residence
  | .r3Alarms => some .alarms
  | .r3Exterior => some .exterior
  | .r3Escape => some .escape
  | .r3EnergyBasis => some .energyBasis
  | .r3EnergyMeasure => some .energyMeasure
  | .r3Prescriptive => some .prescriptive
  | .r3FloorLoad => some .floorLoad
  | .r3SharedLoad => some .sharedLoad
  | .r3Conversion => some .conversion
  | _ => none

def Rule.accessScopeKind : Rule → Option AccessScope.Check
  | .accessAffected => some .affected
  | .accessElevatorRequired => some .elevatorRequired
  | .accessElevatorProvided => some .elevatorProvided
  | _ => none

def Rule.structuralErrataKind : Rule → Option StructuralErrata.Check
  | .osscAssemblyPrimary => some .assemblyPrimary
  | .osscSfrmThickness => some .sfrmThickness
  | .osscErcesBackbone => some .ercesBackbone
  | .osscErcesConnection => some .ercesConnection
  | .osscWeldInspection => some .weldInspection
  | _ => none

def Rule.alternativeApprovalKind : Rule → Option AlternativeApproval.Check
  | .altMechanical => some .mechanical
  | .altStructural => some .structural
  | .altResidential => some .residential
  | _ => none

def Rule.tanklessKind : Rule → Option Tankless.Check
  | .tanklessDomestic => some .domestic
  | .tanklessCombustion => some .combustion
  | .tanklessPotableLoop => some .potableLoop
  | .tanklessIsolatedLoop => some .isolatedLoop
  | .tanklessBackflow => some .backflow
  | _ => none

def Rule.wetVentKind : Rule → Option WetVent.Check
  | .wetVentLastConnection => some .lastConnection
  | _ => none

def Rule.vesselKind : Rule → Option Vessel.Check
  | .vesselStorage => some .storage
  | .vesselInstantaneous => some .instantaneous
  | .vesselAssembly => some .assembly
  | .vesselSmall => some .small
  | .vesselFarmBoiler => some .farmBoiler
  | .vesselFarmTank => some .farmTank
  | .vesselLowPressure => some .lowPressure
  | .vesselBeverageSmall => some .beverageSmall
  | .vesselBeverageLarge => some .beverageLarge
  | .vesselBeveragePortable => some .beveragePortable
  | _ => none

def Rule.fireAlarmKind : Rule → Option FireAlarm.Check
  | .alarmCircuitDedicated => some .dedicated
  | .alarmCircuitLocation => some .location
  | .alarmCircuitMarking => some .marking
  | .alarmCircuitLegibility => some .legibility
  | .alarmCircuitProtection => some .protection
  | _ => none

def Rule.faultCurrentKind : Rule → Option FaultCurrent.Check
  | .serviceCurrentMarking => some .marking
  | .serviceCurrentDocumentation => some .documentation
  | .serviceCurrentModification => some .modification
  | _ => none

def Rule.measurePackageKind : Rule → Option MeasurePackage.Check
  | .dwellingMeasureCompatibility => some .compatibility
  | .dwellingMeasureCount => some .count
  | .dwellingMeasureDuctless => some .ductless
  | .dwellingMeasureUa => some .ua
  | .dwellingMeasureVentilation => some .ventilation
  | .dwellingMeasureRenewable => some .renewable
  | _ => none

def Rule.zoneControlKind : Rule → Option ZoneControl.Check
  | .zoneControlInput => some .input
  | _ => none

def Rule.energySummaryKind : Rule → Option EnergySummary.Check
  | .summaryPosting => some .posting
  | .summaryLocation => some .location
  | .summaryPermit => some .permit
  | .summaryInsulation => some .insulation
  | .summaryGlazing => some .glazing
  | .summaryEquipment => some .equipment
  | .summaryLeakage => some .leakage
  | .summarySolar => some .solar
  | .summaryReady => some .ready
  | .summaryRating => some .rating
  | .summarySimulated => some .simulated
  | _ => none

def Rule.fireTurnKind : Rule → Option FireTurn.Check
  | .pdxTurnInside => some .inside
  | .pdxTurnOutside => some .outside
  | _ => none

def Rule.doorDefaultKind : Rule → Option DoorDefault.Check
  | .doorDefaultLite => some .lite
  | .doorDefaultGap => some .gap
  | .doorDefaultCoating => some .coating
  | .doorDefaultBreakMaterial => some .breakMaterial
  | .doorDefaultRating => some .rating
  | _ => none

def Rule.aerialKind : Rule → Option Aerial.Check
  | .pdxAerialAccess => some .access
  | .pdxAerialSprinkler => some .sprinkler
  | .pdxAerialAttic => some .attic
  | .pdxAerialStairs => some .stairs
  | .pdxAerialSlope => some .slope
  | .pdxAerialRoofAccess => some .roofAccess
  | .pdxAerialHatch => some .hatch
  | .pdxAerialSignage => some .signage
  | .pdxAerialStandpipe => some .standpipe
  | .pdxAerialException => some .exception
  | _ => none

def Rule.parkServiceKind : Rule → Option ParkService.Check
  | .parkServiceCapacity => some .capacity
  | .parkServiceAccessory => some .accessory
  | .parkServiceFlood => some .flood
  | .parkServiceUpgrade => some .upgrade
  | _ => none

def Rule.parkWalkKind : Rule → Option ParkWalk.Check
  | .parkWalkWidth => some .width
  | .parkWalkRunning => some .running
  | .parkWalkCross => some .cross
  | .parkWalkSurface => some .surface
  | .parkWalkObstruction => some .obstruction
  | .parkWalkSeparation => some .separation
  | .parkWalkRoad => some .road
  | _ => none

def Rule.parkLightingKind : Rule → Option ParkLighting.Check
  | .parkLightAverage => some .average
  | .parkLightUniformity => some .uniformity
  | .parkLightAutomatic => some .automatic
  | .parkLightResident => some .resident
  | .parkLightMaintenance => some .maintenance
  | _ => none

def Rule.parkLotKind : Rule → Option ParkLot.Check
  | .parkLotCoverage => some .coverage
  | _ => none

def Rule.accessTravelKind : Rule → Option AccessTravel.Check
  | .travelBasis => some .basis
  | .travelClaim => some .claim
  | .travelPriority => some .priority
  | .travelDocuments => some .documents
  | .travelEquivalent => some .equivalent
  | .travelReview => some .review
  | _ => none

def Rule.parkPlayKind : Rule → Option ParkPlay.Check
  | .parkPlayDedicated => some .dedicated
  | .parkPlaySmallest => some .smallest
  | .parkPlayAggregate => some .aggregate
  | _ => none

def Rule.parkExtentKind : Rule → Option ParkExtent.Check
  | .parkExtentStreetWidth => some .streetWidth
  | .parkExtentSurface => some .surface
  | .parkExtentTraffic => some .traffic
  | .parkExtentSpaceWidth => some .spaceWidth
  | .parkExtentSpaceLength => some .spaceLength
  | _ => none

def Rule.accessAlternateKind : Rule → Option AccessAlternate.Check
  | .accessAltFloor => some .floor
  | .accessAltEquivalent => some .equivalent
  | .accessAltStatutes => some .statutes
  | .accessAltGrounds => some .grounds
  | .accessAltFeasible => some .feasible
  | _ => none

def Rule.parkingSignKind : Rule → Option ParkingSign.Check
  | .stallSignMain => some .main
  | .stallSignVisible => some .visible
  | .stallSignVan => some .van
  | .stallSignBelow => some .below
  | .stallSignChair => some .chair
  | .stallSignReflective => some .reflective
  | .stallSignPost => some .post
  | _ => none

def Rule.exhaustFanKind : Rule → Option ExhaustFan.Check
  | .homeExhaustCapacity => some .capacity
  | .homeExhaustRating => some .rating
  | .homeExhaustPressure => some .pressure
  | .homeExhaustSound => some .sound
  | .homeExhaustAutomatic => some .automatic
  | .homeExhaustOutdoors => some .outdoors
  | .homeExhaustCirculation => some .circulation
  | _ => none

def Rule.houseAirKind : Rule → Option HouseAir.Check
  | .homeAirBalance => some .balance
  | .homeAirControls => some .controls
  | .homeAirDistribution => some .distribution
  | .homeAirRuntime => some .runtime
  | .homeAirRate => some .rate
  | _ => none

def Rule.wiringSupportKind : Rule → Option WiringSupport.Check
  | .wiringMvGap => some .mvGap
  | .wiringMvEnd => some .mvEnd
  | .wiringMiGap => some .miGap
  | .wiringNmGap => some .nmGap
  | .wiringNmEntry => some .nmEntry
  | .wiringNmLength => some .nmLength
  | .wiringNmEdge => some .nmEdge
  | .wiringFmcGap => some .fmcGap
  | .wiringFmcEnd => some .fmcEnd
  | .wiringLfmcGap => some .lfmcGap
  | .wiringLfmcEnd => some .lfmcEnd
  | .wiringEntGap => some .entGap
  | .wiringEntEnd => some .entEnd
  | _ => none

def Rule.egressVolumeKind : Rule → Option EgressVolume.Check
  | .ofcPathCeiling => some .ceiling
  | .ofcPathHeadroom => some .headroom
  | .ofcPathReduced => some .reduced
  | .ofcPathBarrier => some .barrier
  | .ofcPathBarrierEdge => some .barrierEdge
  | .ofcPathAccessible => some .accessible
  | .ofcPathSurface => some .surface
  | .ofcPathAttachment => some .attachment
  | .ofcPathUninterrupted => some .uninterrupted
  | .ofcPathCapacity => some .capacity
  | .ofcPathConveyance => some .conveyance
  | _ => none

def Rule.egressWidthKind : Rule → Option EgressWidth.Check
  | .ofcWidthComponent => some .component
  | .ofcWidthStair => some .stair
  | .ofcWidthOther => some .other
  | .ofcWidthContinuity => some .continuity
  | _ => none

def Rule.occupantLoadKind : Rule → Option OccupantLoad.Check
  | .ofcLoadMinimum => some .minimum
  | .ofcLoadIncrease => some .increase
  | .ofcLoadDiagram => some .diagram
  | .ofcLoadPosting => some .posting
  | .ofcLoadSign => some .sign
  | _ => none

def Rule.occupancyKind : Rule → Option Occupancy.Check
  | .osscClaimTenantLoad => some .tenantLoad
  | .osscClaimRoomLoad => some .roomLoad
  | .osscClaimRoomArea => some .roomArea
  | .osscClaimWorshipLoad => some .worshipLoad
  | .osscClaimKitchenBusiness => some .kitchenBusiness
  | .osscClaimLockupLoad => some .lockupLoad
  | .osscClaimEducationCount => some .educationCount
  | .osscClaimWorshipEducation => some .worshipEducation
  | .osscClaimDayCareCount => some .dayCareCount
  | .osscClaimDayCareSmall => some .dayCareSmall
  | .osscClaimKitchenFactory => some .kitchenFactory
  | .osscClaimBeverageModerate => some .beverageModerate
  | .osscClaimBeverageLow => some .beverageLow
  | _ => none

def Rule.egressProjectionKind : Rule → Option EgressProjection.Check
  | .ofcProjectionPost => some .post
  | .ofcProjectionBetween => some .between
  | .ofcProjectionHorizontal => some .horizontal
  | .ofcProjectionRail => some .rail
  | _ => none

def Rule.simpleEnergyKind : Rule → Option SimpleEnergy.Check
  | .simpleEnvelopeStories => some .envelopeStories
  | .simpleEnvelopeGross => some .envelopeGross
  | .simpleEnvelopeCurb => some .envelopeCurb
  | .simpleEnvelopeWindow => some .envelopeWindow
  | .simpleEnvelopeSky => some .envelopeSky
  | .simpleHvacStories => some .hvacStories
  | .simpleHvacGross => some .hvacGross
  | .simpleLightingGross => some .lightingGross
  | .simpleLightingUse => some .lightingUse
  | _ => none

def Rule.simpleHvacKind : Rule → Option SimpleHvac.Check
  | .simpleSystemZone => some .zone
  | .simpleSystemThermostat => some .thermostat
  | .simpleSystemHumidity => some .humidity
  | .simpleSystemSetback => some .setback
  | .simpleSystemOptimum => some .optimum
  | .simpleSystemBalance => some .balance
  | .simpleSystemInterlock => some .interlock
  | .simpleSystemSupplemental => some .supplemental
  | .simpleSystemOutdoor => some .outdoor
  | _ => none

def Rule.simpleLightingKind : Rule → Option SimpleLighting.Check
  | .worksheetLightInterior => some .interior
  | _ => none

def Rule.roomLightingKind : Rule → Option RoomLighting.Check
  | .roomLightOfficeShutoff => some .officeShutoff
  | .roomLightOfficeManual => some .officeManual
  | .roomLightOfficeSensor => some .officeSensor
  | .roomLightOfficeTravel => some .officeTravel
  | .roomLightOfficeGarage => some .officeGarage
  | .roomLightRetailShutoff => some .retailShutoff
  | .roomLightRetailSales => some .retailSales
  | .roomLightRetailSensor => some .retailSensor
  | .roomLightRetailDaylight => some .retailDaylight
  | .roomLightRetailTravel => some .retailTravel
  | .roomLightRetailGarage => some .retailGarage
  | .roomLightSchoolShutoff => some .schoolShutoff
  | .roomLightSchoolSensor => some .schoolSensor
  | .roomLightSchoolTravel => some .schoolTravel
  | .roomLightSchoolGarage => some .schoolGarage
  | _ => none

def Rule.exteriorLightingKind : Rule → Option ExteriorLighting.Check
  | .exteriorLightPower => some .power
  | .exteriorLightDaylight => some .daylight
  | .exteriorLightNonoperating => some .nonoperating
  | .exteriorLightParkingMotion => some .parkingMotion
  | _ => none

def Rule.dryerLouverKind : Rule → Option DryerLouver.Check
  | .dryerLouverPlacement => some .placement
  | .dryerLouverFins => some .fins
  | .dryerLouverDamper => some .damper
  | .dryerLouverSeparation => some .separation
  | .dryerLouverCleaning => some .cleaning
  | .dryerLouverScreening => some .screening
  | _ => none

def Rule.stallHeadKind : Rule → Option StallHead.Check
  | .stallHeadProjection => some .projection
  | .stallHeadClearance => some .clearance
  | .stallHeadMaterial => some .material
  | .stallHeadVan => some .van
  | .stallHeadCirculation => some .circulation
  | .stallHeadImpact => some .impact
  | _ => none

def Rule.serviceBarrierKind : Rule → Option ServiceBarrier.Check
  | .serviceBarrierRating => some .rating
  | .serviceBarrierContinuity => some .continuity
  | _ => none

def Rule.commercialAAVKind : Rule → Option CommercialAAV.Check
  | .commercialAAVJustification => some .justification
  | .commercialAAVListing => some .listing
  | .commercialAAVStandards => some .standards
  | .commercialAAVInstallation => some .installation
  | _ => none

def Rule.homeAAVKind : Rule → Option HomeAAV.Check
  | .homeAAVWorkmanship => some .workmanship
  | .homeAAVGrouping => some .grouping
  | .homeAAVRating => some .rating
  | .homeAAVElevation => some .elevation
  | .homeAAVConnection => some .connection
  | .homeAAVAccess => some .access
  | .homeAAVStack => some .stack
  | .homeAAVProhibited => some .prohibited
  | .homeAAVStandards => some .standards
  | _ => none

def Rule.smartStatKind : Rule → Option SmartStat.Check
  | .thermostat23Smart => some .smart
  | _ => none

def Rule.grayMarkKind : Rule → Option GrayMark.Check
  | .grayMarkDurability => some .durability
  | .grayMarkIdentification => some .identification
  | .grayMarkInterval => some .interval
  | _ => none

def Rule.grayWaterKind : Rule → Option GrayWater.Check
  | .grayWaterIsolation => some .isolation
  | .grayWaterListing => some .listing
  | .grayWaterDischarge => some .discharge
  | .grayWaterInstallation => some .installation
  | .grayWaterTesting => some .testing
  | .grayWaterAnchoring => some .anchoring
  | .grayWaterAccess => some .access
  | .grayWaterSignage => some .signage
  | .grayWaterOverflow => some .overflow
  | .grayWaterSize => some .size
  | .grayWaterConnections => some .connections
  | .grayWaterMaterial => some .material
  | .grayWaterValves => some .valves
  | _ => none

def Rule.liftRoofKind : Rule → Option LiftRoof.Check
  | .liftRoofWidth => some .width
  | .liftRoofConstruction => some .construction
  | .liftRoofRailings => some .railings
  | .liftRoofIllumination => some .illumination
  | _ => none

def Rule.boilerBankKind : Rule → Option BoilerBank.Check
  | .boilerBankPowerSide => some .powerSide
  | .boilerBankPowerBank => some .powerBank
  | .boilerBankHeatingBank => some .heatingBank
  | .boilerBankManhole => some .manhole
  | _ => none

def Rule.liftRoomKind : Rule → Option LiftRoom.Check
  | .liftRoomSign => some .sign
  | .liftRoomMaterials => some .materials
  | .liftRoomLighting => some .lighting
  | .liftRoomEquipment => some .equipment
  | .liftRoomSecurity => some .security
  | _ => none

def Rule.homeLiftKind : Rule → Option HomeLift.Check
  | .homeLiftClearance => some .clearance
  | .homeLiftLighting => some .lighting
  | .homeLiftLock => some .lock
  | .homeLiftOutsideAccess => some .outsideAccess
  | .homeLiftReach => some .reach
  | .homeLiftCeiling => some .ceiling
  | .homeLiftInterlock => some .interlock
  | _ => none

def Rule.dumbwaiterKind : Rule → Option Dumbwaiter.Check
  | .dumbwaiterAccess => some .access
  | .dumbwaiterAscent => some .ascent
  | .dumbwaiterLadder => some .ladder
  | .dumbwaiterStairs => some .stairs
  | _ => none

def Rule.liftRecallKind : Rule → Option LiftRecall.Check
  | .liftRecallLocation => some .location
  | .liftRecallDetector => some .detector
  | .liftRecallInstallation => some .installation
  | .liftRecallOutdoorOperation => some .outdoorOperation
  | _ => none

def Rule.recallControlKind : Rule → Option RecallControl.Check
  | .recallControlOmission => some .omission
  | .recallControlPlacement => some .placement
  | .recallControlSeparate => some .separate
  | .recallControlAnnunciator => some .annunciator
  | _ => none

def Rule.vesselInstallKind : Rule → Option VesselInstall.Check
  | .vesselInstallClearance => some .clearance
  | .vesselInstallPlates => some .plates
  | .vesselInstallWeights => some .weights
  | .vesselInstallExpansion => some .expansion
  | .vesselInstallVibration => some .vibration
  | .vesselInstallInstallation => some .installation
  | _ => none

def Rule.pressureHistoryKind : Rule → Option PressureHistory.Check
  | .pressureHistoryScrap => some .scrap
  | .pressureHistoryCycles => some .cycles
  | .pressureHistoryRemote => some .remote
  | .pressureHistoryAlteration => some .alteration
  | .pressureHistoryRerating => some .rerating
  | _ => none

def Rule.inspectionCycleKind : Rule → Option InspectionCycle.Check
  | .inspectionCyclePowerInternal => some .powerInternal
  | .inspectionCyclePowerExternal => some .powerExternal
  | .inspectionCycleCastExternal => some .castExternal
  | .inspectionCycleSteamInternal => some .steamInternal
  | .inspectionCycleSteamExternal => some .steamExternal
  | .inspectionCycleWaterInternal => some .waterInternal
  | .inspectionCycleWaterExternal => some .waterExternal
  | .inspectionCycleAmmoniaExternal => some .ammoniaExternal
  | .inspectionCycleAirInternal => some .airInternal
  | .inspectionCycleAirExternal => some .airExternal
  | .inspectionCycleBeverageInternal => some .beverageInternal
  | .inspectionCycleBeverageExternal => some .beverageExternal
  | .inspectionCycleExposedInternal => some .exposedInternal
  | .inspectionCycleExposedExternal => some .exposedExternal
  | .inspectionCycleResidualExternal => some .residualExternal
  | .inspectionCycleHazardInternal => some .hazardInternal
  | .inspectionCycleHazardExternal => some .hazardExternal
  | .inspectionCycleAssemblyInternal => some .assemblyInternal
  | .inspectionCycleAssemblyExternal => some .assemblyExternal
  | _ => none

def Rule.pipeWorkKind : Rule → Option PipeWork.Check
  | .pipeWorkTiming => some .timing
  | .pipeWorkMaterial => some .material
  | .pipeWorkWelding => some .welding
  | .pipeWorkBrazing => some .brazing
  | .pipeWorkSupport => some .support
  | .pipeWorkTests => some .tests
  | .pipeWorkProgram => some .program
  | .pipeWorkProgramReview => some .programReview
  | .pipeWorkRepairMaterials => some .repairMaterials
  | .pipeWorkNotice => some .notice
  | .pipeWorkProposedReview => some .proposedReview
  | .pipeWorkCompletedInspection => some .completedInspection
  | _ => none

def Rule.ductlessDisconnectKind : Rule → Option DuctlessDisconnect.Check
  | .ductlessDisconnectPower => some .power
  | .ductlessDisconnectControl => some .control
  | .ductlessDisconnectLocation => some .location
  | .ductlessDisconnectLocking => some .locking
  | .ductlessDisconnectEligibility => some .eligibility
  | _ => none

def Rule.panelProtectionKind : Rule → Option PanelProtection.Check
  | .panelProtectionIndividualLocation => some .individualLocation
  | .panelProtectionIndividualRating => some .individualRating
  | .panelProtectionServiceEligibility => some .serviceEligibility
  | .panelProtectionSecondBus => some .secondBus
  | .panelProtectionDualSupply => some .dualSupply
  | .panelProtectionDualRating => some .dualRating
  | .panelProtectionDeviceCount => some .deviceCount
  | .panelProtectionExistingResidential => some .existingResidential
  | _ => none

def Rule.outletProductKind : Rule → Option OutletProduct.Check
  | .outletProductDamp => some .damp
  | .outletProductWet => some .wet
  | .outletProductIdentification => some .identification
  | .outletProductTamper => some .tamper
  | _ => none

def Rule.pumpProtectionKind : Rule → Option PumpProtection.Check
  | .pumpProtectionAppliance => some .appliance
  | .pumpProtectionReceptacle => some .receptacle
  | _ => none

def Rule.solarShutdownCheck : Rule → Option SolarShutdown.Check
  | .solarShutdownFunction => some .function
  | .solarShutdownExisting => some .existing
  | .solarShutdownPresence => some .presence
  | .solarShutdownKind => some .kind
  | .solarShutdownInstructions => some .instructions
  | .solarShutdownAccess => some .access
  | .solarShutdownOutdoor => some .outdoor
  | _ => none

def Rule.motorProtectionKind : Rule → Option MotorProtection.Check
  | .motorProtectionConverter => some .converter
  | .motorProtectionPoolDrive => some .poolDrive
  | .motorProtectionPoolOutlet => some .poolOutlet
  | .motorProtectionLowVoltage => some .lowVoltage
  | _ => none

def Rule.hazardBondKind : Rule → Option HazardBond.Check
  | .hazardBondProvided => some .provided
  | .hazardBondMethod => some .method
  | _ => none

def Rule.conduitSealKind : Rule → Option ConduitSeal.Check
  | .conduitSealPresence => some .presence
  | .conduitSealDistance => some .distance
  | .conduitSealAccess => some .access
  | .conduitSealIdentification => some .identification
  | .conduitSealMigration => some .migration
  | .conduitSealContinuity => some .continuity
  | .conduitSealThread => some .thread
  | .conduitSealFittings => some .fittings
  | _ => none

def Rule.dryerExhaustKind : Rule → Option DryerExhaust.Check
  | .dryerExhaustOutdoors => some .outdoors
  | .dryerExhaustOutlet => some .outlet
  | .dryerExhaustDamper => some .damper
  | .dryerExhaustScreen => some .screen
  | .dryerExhaustSpacing => some .spacing
  | .dryerExhaustSecured => some .secured
  | .dryerExhaustDirection => some .direction
  | .dryerExhaustTape => some .tape
  | .dryerExhaustProtrusion => some .protrusion
  | .dryerExhaustCavity => some .cavity
  | .dryerExhaustSingle => some .single
  | .dryerExhaustLength => some .length
  | .dryerExhaustConcealment => some .concealment
  | .dryerExhaustBlocking => some .blocking
  | .dryerExhaustMakeup => some .makeup
  | .dryerExhaustCloset => some .closet
  | _ => none

def Rule.exhaustOpeningKind : Rule → Option ExhaustOpening.Check
  | .exhaustOpeningGravity => some .gravity
  | .exhaustOpeningDoor => some .door
  | .exhaustOpeningWindow => some .window
  | .exhaustOpeningMechanical => some .mechanical
  | _ => none

def Rule.cookingExhaustKind : Rule → Option CookingExhaust.Check
  | .cookingExhaustProvided => some .provided
  | .cookingExhaustBroilerHood => some .broilerHood
  | .cookingExhaustMetal => some .metal
  | .cookingExhaustThickness => some .thickness
  | .cookingExhaustWidth => some .width
  | .cookingExhaustCoverage => some .coverage
  | .cookingExhaustClearance => some .clearance
  | .cookingExhaustDischarge => some .discharge
  | .cookingExhaustSmooth => some .smooth
  | .cookingExhaustAirtight => some .airtight
  | .cookingExhaustBackdraft => some .backdraft
  | .cookingExhaustIndependent => some .independent
  | .cookingExhaustDuctless => some .ductless
  | .cookingExhaustMakeup => some .makeup
  | .cookingExhaustBalance => some .balance
  | .cookingExhaustMakeupDamper => some .makeupDamper
  | _ => none

def Rule.ductInstallationKind : Rule → Option DuctInstallation.Check
  | .ductInstallationFastening => some .fastening
  | .ductInstallationSealing => some .sealing
  | .ductInstallationTape => some .tape
  | .ductInstallationSpacing => some .spacing
  | .ductInstallationStrap => some .strap
  | .ductInstallationGauge => some .gauge
  | .ductInstallationWire => some .wire
  | .ductInstallationFactory => some .factory
  | .ductInstallationFibrous => some .fibrous
  | .ductInstallationWeather => some .weather
  | .ductInstallationFireblock => some .fireblock
  | .ductInstallationEarth => some .earth
  | .ductInstallationFlood => some .flood
  | .ductInstallationEnvelope => some .envelope
  | .ductInstallationProtection => some .protection
  | _ => none

def Rule.buriedDuctKind : Rule → Option BuriedDuct.Check
  | .buriedDuctMaterial => some .material
  | .buriedDuctPlasticHeat => some .plasticHeat
  | .buriedDuctCorrosion => some .corrosion
  | .buriedDuctInstructions => some .instructions
  | .buriedDuctPlasticClass => some .plasticClass
  | .buriedDuctPlasticLoading => some .plasticLoading
  | .buriedDuctDrainSlope => some .drainSlope
  | .buriedDuctDrainAccess => some .drainAccess
  | .buriedDuctSealed => some .sealed
  | .buriedDuctSecured => some .secured
  | .buriedDuctTested => some .tested
  | _ => none

def Rule.cavityAirKind : Rule → Option CavityAir.Check
  | .cavityAirNewUse => some .newUse
  | .cavityAirGypsumHeat => some .gypsumHeat
  | .cavityAirCondensation => some .condensation
  | .cavityAirSupply => some .supply
  | .cavityAirRated => some .rated
  | .cavityAirLevels => some .levels
  | .cavityAirPenetrations => some .penetrations
  | .cavityAirBlocking => some .blocking
  | .cavityAirLeakage => some .leakage
  | .cavityAirCrawl => some .crawl
  | _ => none

def Rule.returnAirKind : Rule → Option ReturnAir.Check
  | .returnAirSizing => some .sizing
  | .returnAirDwelling => some .dwelling
  | _ => none

def Rule.combustionAirKind : Rule → Option CombustionAir.Check
  | .combustionAirElevation => some .elevation
  | _ => none

def Rule.ventEnclosureKind : Rule → Option VentEnclosure.Check
  | .ventEnclosureEnclosed => some .enclosed
  | .ventEnclosureContact => some .contact
  | .ventEnclosureDamage => some .damage
  | _ => none

def Rule.oilVentKind : Rule → Option OilVent.Check
  | .oilVentDevice => some .device
  | .oilVentCutoff => some .cutoff
  | .oilVentReset => some .reset
  | .oilVentInstallation => some .installation
  | _ => none

def Rule.poweredEquipmentKind : Rule → Option PoweredEquipment.Check
  | .poweredEquipmentListed => some .listed
  | .poweredEquipmentLabeled => some .labeled
  | .poweredEquipmentInstallation => some .installation
  | _ => none

def Rule.stationaryGeneratorKind : Rule → Option StationaryGenerator.Check
  | .stationaryGeneratorLocation => some .location
  | .stationaryGeneratorListing => some .listing
  | .stationaryGeneratorInstructions => some .instructions
  | .stationaryGeneratorElectrical => some .electrical
  | _ => none

def Rule.kilnKind : Rule → Option Kiln.Check
  | .kilnCanopy => some .canopy
  | .kilnSupports => some .supports
  | .kilnHeight => some .height
  | .kilnArea => some .area
  | .kilnDuctArea => some .ductArea
  | .kilnVertical => some .vertical
  | .kilnConstruction => some .construction
  | .kilnShield => some .shield
  | .kilnDuctSupports => some .ductSupports
  | .kilnMakeup => some .makeup
  | .kilnMaterial => some .material
  | .kilnOutlet => some .outlet
  | .kilnRise => some .rise
  | .kilnSeparation => some .separation
  | _ => none

def Rule.commonVentKind : Rule → Option CommonVent.Check
  | .commonVentFloor => some .floor
  | .commonVentOffset => some .offset
  | .commonVentPressure => some .pressure
  | .commonVentMixed => some .mixed
  | .commonVentSmaller => some .smaller
  | .commonVentPilot => some .pilot
  | .commonVentEntry => some .entry
  | _ => none

def Rule.chimneyKind : Rule → Option Chimney.Check
  | .chimneySafety => some .safety
  | .chimneyExposure => some .exposure
  | .chimneyCondensate => some .condensate
  | .chimneyUpper => some .upper
  | .chimneyLower => some .lower
  | .chimneyPassage => some .passage
  | .chimneyCleanout => some .cleanout
  | _ => none

def Rule.hydronicKind : Rule → Option Hydronic.Check
  | .hydronicStaticLoad => some .staticLoad
  | .hydronicDynamicLoad => some .dynamicLoad
  | .hydronicBuoyancy => some .buoyancy
  | .hydronicLoopStatic => some .loopStatic
  | .hydronicLoopDynamic => some .loopDynamic
  | .hydronicLoopBuoyancy => some .loopBuoyancy
  | .hydronicPriorTest => some .priorTest
  | .hydronicPour => some .pour
  | _ => none

def Rule.oilStorageKind : Rule → Option OilStorage.Check
  | .oilStorageQuantity => some .quantity
  | _ => none

def Rule.oilTankKind : Rule → Option OilTank.Check
  | .oilTankListing => some .listing
  | .oilTankLabel => some .label
  | .oilTankIndoor => some .indoor
  | .oilTankSupports => some .supports
  | .oilTankStability => some .stability
  | .oilTankFoundation => some .foundation
  | _ => none

def Rule.residentialHeaterKind : Rule → Option ResidentialHeater.Check
  | .residentialHeaterFlood => some .flood
  | .residentialHeaterInstructions => some .instructions
  | .residentialHeaterPlumbing => some .plumbing
  | .residentialHeaterAttic => some .attic
  | .residentialHeaterGas => some .gas
  | .residentialHeaterElectric => some .electric
  | .residentialHeaterOil => some .oil
  | .residentialHeaterSolar => some .solar
  | .residentialHeaterSolid => some .solid
  | .residentialHeaterPoolInstructions => some .poolInstructions
  | .residentialHeaterPoolOil => some .poolOil
  | .residentialHeaterPoolElectric => some .poolElectric
  | .residentialHeaterHeatPump => some .heatPump
  | _ => none

def Rule.solarLoopKind : Rule → Option SolarLoop.Check
  | .solarLoopRelief => some .relief
  | .solarLoopIsolation => some .isolation
  | .solarLoopIndirectValve => some .indirectValve
  | .solarLoopPressure => some .pressure
  | .solarLoopWinter => some .winter
  | .solarLoopFreezeStandard => some .freezeStandard
  | .solarLoopDrainBack => some .drainBack
  | .solarLoopFreezeValve => some .freezeValve
  | _ => none

def Rule.solarReadyKind : Rule → Option SolarReady.Check
  | .solarReadyPanelSize => some .panelSize
  | .solarReadyPanelMetal => some .panelMetal
  | .solarReadyDistance => some .distance
  | .solarReadyRaceway => some .raceway
  | .solarReadySize => some .size
  | .solarReadyAtticAccess => some .atticAccess
  | .solarReadyClearance => some .clearance
  | .solarReadyAtticSize => some .atticSize
  | .solarReadyAtticMetal => some .atticMetal
  | .solarReadyInsulation => some .insulation
  | .solarReadyMarking => some .marking
  | .solarReadyReservation => some .reservation
  | .solarReadyLabel => some .label
  | _ => none

def Rule.pvLocationKind : Rule → Option PvLocation.Check
  | .pvLocationZoning => some .zoning
  | .pvLocationFlood => some .flood
  | .pvLocationEgress => some .egress
  | .pvLocationEscape => some .escape
  | .pvLocationLight => some .light
  | .pvLocationVentilation => some .ventilation
  | .pvLocationFeatures => some .features
  | .pvLocationEquipment => some .equipment
  | .pvLocationMechanical => some .mechanical
  | .pvLocationDrainage => some .drainage
  | .pvLocationValleySupports => some .valleySupports
  | .pvLocationValleyHeight => some .valleyHeight
  | _ => none

def Rule.pvPathKind : Rule → Option PvPath.Check
  | .pvPathSides => some .sides
  | .pvPathSupport => some .support
  | .pvPathBottom => some .bottom
  | .pvPathRidge => some .ridge
  | .pvPathTraverse => some .traverse
  | .pvPathIntermediate => some .intermediate
  | .pvPathSpacing => some .spacing
  | .pvPathBlocks => some .blocks
  | .pvPathCutouts => some .cutouts
  | .pvPathReach => some .reach
  | .pvPathValley => some .valley
  | .pvPathDisconnect => some .disconnect
  | .pvPathJunction => some .junction
  | .pvPathCombiner => some .combiner
  | .pvPathGutters => some .gutters
  | .pvPathRaceways => some .raceways
  | _ => none

def Rule.pvRoofKind : Rule → Option PvRoof.Check
  | .pvRoofModuleListing => some .moduleListing
  | .pvRoofInverter => some .inverter
  | .pvRoofRack => some .rack
  | .pvRoofCorrosion => some .corrosion
  | .pvRoofSnow => some .snow
  | .pvRoofExposure => some .exposure
  | .pvRoofFraming => some .framing
  | .pvRoofStructure => some .structure
  | .pvRoofCovering => some .covering
  | .pvRoofLoad => some .load
  | .pvRoofHeight => some .height
  | .pvRoofInstallation => some .installation
  | .pvRoofDirect => some .direct
  | .pvRoofSpacing => some .spacing
  | .pvRoofSeam => some .seam
  | .pvRoofClampRange => some .clampRange
  | .pvRoofClampArea => some .clampArea
  | .pvRoofUplift => some .uplift
  | .pvRoofSteel => some .steel
  | .pvRoofPanelWidth => some .panelWidth
  | .pvRoofFasteners => some .fasteners
  | .pvRoofSheathing => some .sheathing
  | .pvRoofLoadCases => some .roofLoad
  | .pvRoofWind => some .wind
  | .pvRoofFire => some .fire
  | .pvRoofPenetrations => some .penetrations
  | _ => none

def Rule.gasRegulatorKind : Rule → Option GasRegulator.Check
  | .gasRegulatorImpact => some .impact
  | .gasRegulatorOpening => some .opening
  | .gasRegulatorHazard => some .hazard
  | .gasRegulatorVentReview => some .ventReview
  | .gasRegulatorMaterial => some .material
  | .gasRegulatorSize => some .size
  | .gasRegulatorOutlet => some .outlet
  | .gasRegulatorIndependent => some .independent
  | .gasRegulatorLength => some .length
  | _ => none

def Rule.gasHoldKind : Rule → Option GasHold.Check
  | .gasHoldActivation => some .activation
  | .gasHoldVisual => some .visual
  | .gasHoldRough => some .rough
  | .gasHoldFinalStage => some .finalStage
  | .gasHoldInstrument => some .instrument
  | .gasHoldIsolation => some .isolation
  | .gasHoldGauge => some .gauge
  | .gasHoldListing => some .listing
  | .gasHoldPressure => some .pressure
  | .gasHoldDuration => some .duration
  | .gasHoldDrop => some .drop
  | _ => none

def Rule.gasPipeKind : Rule → Option GasPipe.Check
  | .gasPipeBonding => some .bonding
  | .gasPipeMarking => some .marking
  | .gasPipeStandards => some .standards
  | .gasPipeSizing => some .sizing
  | .gasPipeSealant => some .sealant
  | .gasPipeSealProperties => some .sealProperties
  | .gasPipeConcealed => some .concealed
  | .gasPipeZinc => some .zinc
  | .gasPipeCorrosion => some .corrosion
  | .gasPipePlasticLocation => some .plasticLocation
  | .gasPipeFootprint => some .footprint
  | .gasPipePressure => some .pressure
  | .gasPipeSupports => some .supports
  | .gasPipeVibration => some .vibration
  | _ => none

def Rule.garageApplianceKind : Rule → Option GarageAppliance.Check
  | .garageApplianceAnchorage => some .anchorage
  | .garageApplianceMechanicalIgnition => some .mechanicalIgnition
  | .garageApplianceBarrier => some .barrier
  | .garageApplianceDesignedVentilation => some .designedVentilation
  | .garageApplianceListing => some .listing
  | .garageApplianceTrussDesign => some .trussDesign
  | .garageApplianceTrussCapacity => some .trussCapacity
  | .garageApplianceWood => some .wood
  | .garageApplianceDesignedAir => some .designedAir
  | .garageApplianceGasIgnition => some .gasIgnition
  | .garageApplianceClearance => some .clearance
  | _ => none

def Rule.gasMakeupKind : Rule → Option GasMakeup.Check
  | .gasMakeupInterference => some .interference
  | .gasMakeupDestination => some .destination
  | .gasMakeupQuantity => some .quantity
  | .gasMakeupDuct => some .duct
  | _ => none

def Rule.floodServiceKind : Rule → Option FloodService.Check
  | .floodServiceElevation => some .elevation
  | .floodServiceMount => some .mount
  | .floodServicePenetration => some .penetration
  | .floodServiceWater => some .water
  | .floodServiceLoads => some .loads
  | .floodServiceGasElevation => some .gasElevation
  | .floodServiceTank => some .tank
  | .floodServiceCoastalTank => some .coastalTank
  | .floodServicePlatform => some .platform
  | _ => none

def Rule.outdoorSupportKind : Rule → Option OutdoorSupport.Check
  | .homeOutdoorSupport => some .support
  | .homeOutdoorAttachment => some .attachment
  | _ => none

def Rule.heatPumpDrainKind : Rule → Option HeatPumpDrain.Check
  | .hpwhInstructions => some .instructions
  | .hpwhDisposal => some .disposal
  | .hpwhFreeze => some .freezeRisk
  | .hpwhOutlet => some .outdoorTermination
  | .hpwhCold => some .coldClimate
  | _ => none

def r3ExpansionResult (f : Facts) : Option Equipment.Finding := do
  R3Expansion.evaluate (← f.rule.r3ExpansionKind) (← f.r3ExpansionReview)

def accessScopeResult (f : Facts) : Option Equipment.Finding := do
  AccessScope.evaluate (← f.rule.accessScopeKind) (← f.accessScopeReview)

def structuralErrataResult (f : Facts) : Option Equipment.Finding := do
  StructuralErrata.evaluate (← f.rule.structuralErrataKind) (← f.structuralErrataReview)

def alternativeApprovalResult (f : Facts) : Option Equipment.Finding := do
  AlternativeApproval.evaluate (← f.rule.alternativeApprovalKind) (← f.alternativeApprovalReview)

def tanklessResult (f : Facts) : Option Equipment.Finding := do
  Tankless.evaluate (← f.rule.tanklessKind) (← f.tanklessReview)

def wetVentResult (f : Facts) : Option Equipment.Finding := do
  WetVent.evaluate (← f.rule.wetVentKind) (← f.wetVentReview)

def vesselResult (f : Facts) : Option Equipment.Finding := do
  Vessel.evaluate (← f.rule.vesselKind) (← f.vesselReview)

def fireAlarmResult (f : Facts) : Option Equipment.Finding := do
  FireAlarm.evaluate (← f.rule.fireAlarmKind) (← f.fireAlarmReview)

def faultCurrentResult (f : Facts) : Option Equipment.Finding := do
  FaultCurrent.evaluate (← f.rule.faultCurrentKind) (← f.faultCurrentReview)

def measurePackageResult (f : Facts) : Option Equipment.Finding := do
  MeasurePackage.evaluate (← f.rule.measurePackageKind) (← f.measurePackageReview)

def zoneControlResult (f : Facts) : Option Equipment.Finding := do
  ZoneControl.evaluate (← f.rule.zoneControlKind) (← f.zoneControlReview)

def energySummaryResult (f : Facts) : Option Equipment.Finding := do
  EnergySummary.evaluate (← f.rule.energySummaryKind) (← f.energySummaryReview)

def fireTurnResult (f : Facts) : Option Equipment.Finding := do
  FireTurn.evaluate (← f.rule.fireTurnKind) (← f.fireTurnReview)

def doorDefaultResult (f : Facts) : Option Equipment.Finding := do
  DoorDefault.evaluate (← f.rule.doorDefaultKind) (← f.doorDefaultReview)

def aerialResult (f : Facts) : Option Equipment.Finding := do
  Aerial.evaluate (← f.rule.aerialKind) (← f.aerialReview)

def parkServiceResult (f : Facts) : Option Equipment.Finding := do
  ParkService.evaluate (← f.rule.parkServiceKind) (← f.parkServiceReview)

def parkWalkResult (f : Facts) : Option Equipment.Finding := do
  ParkWalk.evaluate (← f.rule.parkWalkKind) (← f.parkWalkReview)

def parkLightingResult (f : Facts) : Option Equipment.Finding := do
  ParkLighting.evaluate (← f.rule.parkLightingKind) (← f.parkLightingReview)

def parkLotResult (f : Facts) : Option Equipment.Finding := do
  ParkLot.evaluate (← f.rule.parkLotKind) (← f.parkLotReview)

def accessTravelResult (f : Facts) : Option Equipment.Finding := do
  AccessTravel.evaluate (← f.rule.accessTravelKind) (← f.accessTravelReview)

def parkPlayResult (f : Facts) : Option Equipment.Finding := do
  ParkPlay.evaluate (← f.rule.parkPlayKind) (← f.parkPlayReview)

def parkExtentResult (f : Facts) : Option Equipment.Finding := do
  ParkExtent.evaluate (← f.rule.parkExtentKind) (← f.parkExtentReview)

def accessAlternateResult (f : Facts) : Option Equipment.Finding := do
  AccessAlternate.evaluate (← f.rule.accessAlternateKind) (← f.accessAlternateReview)

def parkingSignResult (f : Facts) : Option Equipment.Finding := do
  ParkingSign.evaluate (← f.rule.parkingSignKind) (← f.parkingSignReview)

def exhaustFanResult (f : Facts) : Option Equipment.Finding := do
  ExhaustFan.evaluate (← f.rule.exhaustFanKind) (← f.exhaustFanReview)

def houseAirResult (f : Facts) : Option Equipment.Finding := do
  HouseAir.evaluate (← f.rule.houseAirKind) (← f.houseAirReview)

def wiringSupportResult (f : Facts) : Option Equipment.Finding := do
  WiringSupport.evaluate (← f.rule.wiringSupportKind) (← f.wiringSupportReview)

def egressVolumeResult (f : Facts) : Option Equipment.Finding := do
  EgressVolume.evaluate (← f.rule.egressVolumeKind) (← f.egressVolumeReview)

def egressWidthResult (f : Facts) : Option Equipment.Finding := do
  EgressWidth.evaluate (← f.rule.egressWidthKind) (← f.egressWidthReview)

def occupantLoadResult (f : Facts) : Option Equipment.Finding := do
  OccupantLoad.evaluate (← f.rule.occupantLoadKind) (← f.occupantLoadReview)

def occupancyResult (f : Facts) : Option Equipment.Finding := do
  Occupancy.evaluate (← f.rule.occupancyKind) (← f.occupancyReview)

def egressProjectionResult (f : Facts) : Option Equipment.Finding := do
  EgressProjection.evaluate (← f.rule.egressProjectionKind) (← f.egressProjectionReview)

def simpleEnergyResult (f : Facts) : Option Equipment.Finding := do
  SimpleEnergy.evaluate (← f.rule.simpleEnergyKind) (← f.simpleEnergyReview)

def simpleHvacResult (f : Facts) : Option Equipment.Finding := do
  SimpleHvac.evaluate (← f.rule.simpleHvacKind) (← f.simpleHvacReview)

def simpleLightingResult (f : Facts) : Option Equipment.Finding := do
  SimpleLighting.evaluate (← f.rule.simpleLightingKind) (← f.simpleLightingReview)

def roomLightingResult (f : Facts) : Option Equipment.Finding := do
  RoomLighting.evaluate (← f.rule.roomLightingKind) (← f.roomLightingReview)

def exteriorLightingResult (f : Facts) : Option Equipment.Finding := do
  ExteriorLighting.evaluate (← f.rule.exteriorLightingKind) (← f.exteriorLightingReview)

def dryerLouverResult (f : Facts) : Option Equipment.Finding := do
  DryerLouver.evaluate (← f.rule.dryerLouverKind) (← f.dryerLouverReview)

def stallHeadResult (f : Facts) : Option Equipment.Finding := do
  StallHead.evaluate (← f.rule.stallHeadKind) (← f.stallHeadReview)

def serviceBarrierResult (f : Facts) : Option Equipment.Finding := do
  ServiceBarrier.evaluate (← f.rule.serviceBarrierKind) (← f.serviceBarrierReview)

def commercialAAVResult (f : Facts) : Option Equipment.Finding := do
  CommercialAAV.evaluate (← f.rule.commercialAAVKind) (← f.commercialAAVReview)

def homeAAVResult (f : Facts) : Option Equipment.Finding := do
  HomeAAV.evaluate (← f.rule.homeAAVKind) (← f.homeAAVReview)

def smartStatResult (f : Facts) : Option Equipment.Finding := do
  SmartStat.evaluate (← f.rule.smartStatKind) (← f.smartStatReview)

def grayMarkResult (f : Facts) : Option Equipment.Finding := do
  GrayMark.evaluate (← f.rule.grayMarkKind) (← f.grayMarkReview)

def grayWaterResult (f : Facts) : Option Equipment.Finding := do
  GrayWater.evaluate (← f.rule.grayWaterKind) (← f.grayWaterReview)

def liftRoofResult (f : Facts) : Option Equipment.Finding := do
  LiftRoof.evaluate (← f.rule.liftRoofKind) (← f.liftRoofReview)

def boilerBankResult (f : Facts) : Option Equipment.Finding := do
  BoilerBank.evaluate (← f.rule.boilerBankKind) (← f.boilerBankReview)

def liftRoomResult (f : Facts) : Option Equipment.Finding := do
  LiftRoom.evaluate (← f.rule.liftRoomKind) (← f.liftRoomReview)

def homeLiftResult (f : Facts) : Option Equipment.Finding := do
  HomeLift.evaluate (← f.rule.homeLiftKind) (← f.homeLiftReview)

def dumbwaiterResult (f : Facts) : Option Equipment.Finding := do
  Dumbwaiter.evaluate (← f.rule.dumbwaiterKind) (← f.dumbwaiterReview)

def liftRecallResult (f : Facts) : Option Equipment.Finding := do
  LiftRecall.evaluate (← f.rule.liftRecallKind) (← f.liftRecallReview)

def recallControlResult (f : Facts) : Option Equipment.Finding := do
  RecallControl.evaluate (← f.rule.recallControlKind) (← f.recallControlReview)

def vesselInstallResult (f : Facts) : Option Equipment.Finding := do
  VesselInstall.evaluate (← f.rule.vesselInstallKind) (← f.vesselInstallReview)

def pressureHistoryResult (f : Facts) : Option Equipment.Finding := do
  PressureHistory.evaluate (← f.rule.pressureHistoryKind) (← f.pressureHistoryReview)

def inspectionCycleResult (f : Facts) : Option Equipment.Finding := do
  InspectionCycle.evaluate (← f.rule.inspectionCycleKind) (← f.inspectionCycleReview)

def pipeWorkResult (f : Facts) : Option Equipment.Finding := do
  PipeWork.evaluate (← f.rule.pipeWorkKind) (← f.pipeWorkReview)

def ductlessDisconnectResult (f : Facts) : Option Equipment.Finding := do
  DuctlessDisconnect.evaluate (← f.rule.ductlessDisconnectKind) (← f.ductlessDisconnectReview)

def panelProtectionResult (f : Facts) : Option Equipment.Finding := do
  PanelProtection.evaluate (← f.rule.panelProtectionKind) (← f.panelProtectionReview)

def outletProductResult (f : Facts) : Option Equipment.Finding := do
  OutletProduct.evaluate (← f.rule.outletProductKind) (← f.outletProductReview)

def pumpProtectionResult (f : Facts) : Option Equipment.Finding := do
  PumpProtection.evaluate (← f.rule.pumpProtectionKind) (← f.pumpProtectionReview)

def solarShutdownResult (f : Facts) : Option Equipment.Finding := do
  SolarShutdown.evaluate (← f.rule.solarShutdownCheck) (← f.solarShutdownReview)

def motorProtectionResult (f : Facts) : Option Equipment.Finding := do
  MotorProtection.evaluate (← f.rule.motorProtectionKind) (← f.motorProtectionReview)

def hazardBondResult (f : Facts) : Option Equipment.Finding := do
  HazardBond.evaluate (← f.rule.hazardBondKind) (← f.hazardBondReview)

def conduitSealResult (f : Facts) : Option Equipment.Finding := do
  ConduitSeal.evaluate (← f.rule.conduitSealKind) (← f.conduitSealReview)

def dryerExhaustResult (f : Facts) : Option Equipment.Finding := do
  DryerExhaust.evaluate (← f.rule.dryerExhaustKind) (← f.dryerExhaustReview)

def exhaustOpeningResult (f : Facts) : Option Equipment.Finding := do
  ExhaustOpening.evaluate (← f.rule.exhaustOpeningKind) (← f.exhaustOpeningReview)

def cookingExhaustResult (f : Facts) : Option Equipment.Finding := do
  CookingExhaust.evaluate (← f.rule.cookingExhaustKind) (← f.cookingExhaustReview)

def ductInstallationResult (f : Facts) : Option Equipment.Finding := do
  DuctInstallation.evaluate (← f.rule.ductInstallationKind) (← f.ductInstallationReview)

def buriedDuctResult (f : Facts) : Option Equipment.Finding := do
  BuriedDuct.evaluate (← f.rule.buriedDuctKind) (← f.buriedDuctReview)

def cavityAirResult (f : Facts) : Option Equipment.Finding := do
  CavityAir.evaluate (← f.rule.cavityAirKind) (← f.cavityAirReview)

def returnAirResult (f : Facts) : Option Equipment.Finding := do
  ReturnAir.evaluate (← f.rule.returnAirKind) (← f.returnAirReview)

def combustionAirResult (f : Facts) : Option Equipment.Finding := do
  CombustionAir.evaluate (← f.rule.combustionAirKind) (← f.combustionAirReview)

def ventEnclosureResult (f : Facts) : Option Equipment.Finding := do
  VentEnclosure.evaluate (← f.rule.ventEnclosureKind) (← f.ventEnclosureReview)

def oilVentResult (f : Facts) : Option Equipment.Finding := do
  OilVent.evaluate (← f.rule.oilVentKind) (← f.oilVentReview)

def poweredEquipmentResult (f : Facts) : Option Equipment.Finding := do
  PoweredEquipment.evaluate (← f.rule.poweredEquipmentKind) (← f.poweredEquipmentReview)

def stationaryGeneratorResult (f : Facts) : Option Equipment.Finding := do
  StationaryGenerator.evaluate (← f.rule.stationaryGeneratorKind) (← f.stationaryGeneratorReview)

def kilnResult (f : Facts) : Option Equipment.Finding := do
  Kiln.evaluate (← f.rule.kilnKind) (← f.kilnReview)

def commonVentResult (f : Facts) : Option Equipment.Finding := do
  CommonVent.evaluate (← f.rule.commonVentKind) (← f.commonVentReview)

def chimneyResult (f : Facts) : Option Equipment.Finding := do
  Chimney.evaluate (← f.rule.chimneyKind) (← f.chimneyReview)

def hydronicResult (f : Facts) : Option Equipment.Finding := do
  Hydronic.evaluate (← f.rule.hydronicKind) (← f.hydronicReview)

def oilStorageResult (f : Facts) : Option Equipment.Finding := do
  OilStorage.evaluate (← f.rule.oilStorageKind) (← f.oilStorageReview)

def oilTankResult (f : Facts) : Option Equipment.Finding := do
  OilTank.evaluate (← f.rule.oilTankKind) (← f.oilTankReview)

def residentialHeaterResult (f : Facts) : Option Equipment.Finding := do
  ResidentialHeater.evaluate (← f.rule.residentialHeaterKind) (← f.residentialHeaterReview)

def solarLoopResult (f : Facts) : Option Equipment.Finding := do
  SolarLoop.evaluate (← f.rule.solarLoopKind) (← f.solarLoopReview)

def solarReadyResult (f : Facts) : Option Equipment.Finding := do
  SolarReady.evaluate (← f.rule.solarReadyKind) (← f.solarReadyReview)

def pvLocationResult (f : Facts) : Option Equipment.Finding := do
  PvLocation.evaluate (← f.rule.pvLocationKind) (← f.pvLocationReview)

def pvPathResult (f : Facts) : Option Equipment.Finding := do
  PvPath.evaluate (← f.rule.pvPathKind) (← f.pvPathReview)

def pvRoofResult (f : Facts) : Option Equipment.Finding := do
  PvRoof.evaluate (← f.rule.pvRoofKind) (← f.pvRoofReview)

def gasRegulatorResult (f : Facts) : Option Equipment.Finding := do
  GasRegulator.evaluate (← f.rule.gasRegulatorKind) (← f.gasRegulatorReview)

def gasHoldResult (f : Facts) : Option Equipment.Finding := do
  GasHold.evaluate (← f.rule.gasHoldKind) (← f.gasHoldReview)

def gasPipeResult (f : Facts) : Option Equipment.Finding := do
  GasPipe.evaluate (← f.rule.gasPipeKind) (← f.gasPipeReview)

def garageApplianceResult (f : Facts) : Option Equipment.Finding := do
  GarageAppliance.evaluate (← f.rule.garageApplianceKind) (← f.garageApplianceReview)

def gasMakeupResult (f : Facts) : Option Equipment.Finding := do
  GasMakeup.evaluate (← f.rule.gasMakeupKind) (← f.gasMakeupReview)

def floodServiceResult (f : Facts) : Option Equipment.Finding := do
  FloodService.evaluate (← f.rule.floodServiceKind) (← f.floodServiceReview)

def outdoorSupportResult (f : Facts) : Option Equipment.Finding := do
  OutdoorSupport.evaluate (← f.rule.outdoorSupportKind) (← f.outdoorSupportReview)

def r3ExpansionFacts (f : Facts) : Facts :=
  if f.rule.r3ExpansionKind.isNone then f
  else { f with measured := (r3ExpansionResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def accessScopeFacts (f : Facts) : Facts :=
  if f.rule.accessScopeKind.isNone then f
  else { f with measured := (accessScopeResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def structuralErrataFacts (f : Facts) : Facts :=
  if f.rule.structuralErrataKind.isNone then f
  else { f with measured := (structuralErrataResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def alternativeApprovalFacts (f : Facts) : Facts :=
  if f.rule.alternativeApprovalKind.isNone then f
  else { f with measured := (alternativeApprovalResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def tanklessFacts (f : Facts) : Facts :=
  if f.rule.tanklessKind.isNone then f
  else { f with measured := (tanklessResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def wetVentFacts (f : Facts) : Facts :=
  if f.rule.wetVentKind.isNone then f
  else { f with measured := (wetVentResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def vesselFacts (f : Facts) : Facts :=
  if f.rule.vesselKind.isNone then f
  else { f with measured := (vesselResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def fireAlarmFacts (f : Facts) : Facts :=
  if f.rule.fireAlarmKind.isNone then f
  else { f with measured := (fireAlarmResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def faultCurrentFacts (f : Facts) : Facts :=
  if f.rule.faultCurrentKind.isNone then f
  else { f with measured := (faultCurrentResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def measurePackageFacts (f : Facts) : Facts :=
  if f.rule.measurePackageKind.isNone then f
  else { f with measured := (measurePackageResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def zoneControlFacts (f : Facts) : Facts :=
  if f.rule.zoneControlKind.isNone then f
  else { f with measured := (zoneControlResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def energySummaryFacts (f : Facts) : Facts :=
  if f.rule.energySummaryKind.isNone then f
  else { f with measured := (energySummaryResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def fireTurnFacts (f : Facts) : Facts :=
  if f.rule.fireTurnKind.isNone then f
  else { f with measured := (fireTurnResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def doorDefaultFacts (f : Facts) : Facts :=
  if f.rule.doorDefaultKind.isNone then f
  else { f with measured := (doorDefaultResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def aerialFacts (f : Facts) : Facts :=
  if f.rule.aerialKind.isNone then f
  else { f with measured := (aerialResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def parkServiceFacts (f : Facts) : Facts :=
  if f.rule.parkServiceKind.isNone then f
  else { f with measured := (parkServiceResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def parkWalkFacts (f : Facts) : Facts :=
  if f.rule.parkWalkKind.isNone then f
  else { f with measured := (parkWalkResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def parkLightingFacts (f : Facts) : Facts :=
  if f.rule.parkLightingKind.isNone then f
  else { f with measured := (parkLightingResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def parkLotFacts (f : Facts) : Facts :=
  if f.rule.parkLotKind.isNone then f
  else { f with measured := (parkLotResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def accessTravelFacts (f : Facts) : Facts :=
  if f.rule.accessTravelKind.isNone then f
  else { f with measured := (accessTravelResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def parkPlayFacts (f : Facts) : Facts :=
  if f.rule.parkPlayKind.isNone then f
  else { f with measured := (parkPlayResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def parkExtentFacts (f : Facts) : Facts :=
  if f.rule.parkExtentKind.isNone then f
  else { f with measured := (parkExtentResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def accessAlternateFacts (f : Facts) : Facts :=
  if f.rule.accessAlternateKind.isNone then f
  else { f with measured := (accessAlternateResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def parkingSignFacts (f : Facts) : Facts :=
  if f.rule.parkingSignKind.isNone then f
  else { f with measured := (parkingSignResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def exhaustFanFacts (f : Facts) : Facts :=
  if f.rule.exhaustFanKind.isNone then f
  else { f with measured := (exhaustFanResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def houseAirFacts (f : Facts) : Facts :=
  if f.rule.houseAirKind.isNone then f
  else { f with measured := (houseAirResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def wiringSupportFacts (f : Facts) : Facts :=
  if f.rule.wiringSupportKind.isNone then f
  else { f with measured := (wiringSupportResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def egressVolumeFacts (f : Facts) : Facts :=
  if f.rule.egressVolumeKind.isNone then f
  else { f with measured := (egressVolumeResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def egressWidthFacts (f : Facts) : Facts :=
  if f.rule.egressWidthKind.isNone then f
  else { f with measured := (egressWidthResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def occupantLoadFacts (f : Facts) : Facts :=
  if f.rule.occupantLoadKind.isNone then f
  else { f with measured := (occupantLoadResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def occupancyFacts (f : Facts) : Facts :=
  if f.rule.occupancyKind.isNone then f
  else { f with measured := (occupancyResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def egressProjectionFacts (f : Facts) : Facts :=
  if f.rule.egressProjectionKind.isNone then f
  else { f with measured := (egressProjectionResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def simpleEnergyFacts (f : Facts) : Facts :=
  if f.rule.simpleEnergyKind.isNone then f
  else { f with measured := (simpleEnergyResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def simpleHvacFacts (f : Facts) : Facts :=
  if f.rule.simpleHvacKind.isNone then f
  else { f with measured := (simpleHvacResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def simpleLightingFacts (f : Facts) : Facts :=
  if f.rule.simpleLightingKind.isNone then f
  else { f with measured := (simpleLightingResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def roomLightingFacts (f : Facts) : Facts :=
  if f.rule.roomLightingKind.isNone then f
  else { f with measured := (roomLightingResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def exteriorLightingFacts (f : Facts) : Facts :=
  if f.rule.exteriorLightingKind.isNone then f
  else { f with measured := (exteriorLightingResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def dryerLouverFacts (f : Facts) : Facts :=
  if f.rule.dryerLouverKind.isNone then f
  else { f with measured := (dryerLouverResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def stallHeadFacts (f : Facts) : Facts :=
  if f.rule.stallHeadKind.isNone then f
  else { f with measured := (stallHeadResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def serviceBarrierFacts (f : Facts) : Facts :=
  if f.rule.serviceBarrierKind.isNone then f
  else { f with measured := (serviceBarrierResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def commercialAAVFacts (f : Facts) : Facts :=
  if f.rule.commercialAAVKind.isNone then f
  else { f with measured := (commercialAAVResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def homeAAVFacts (f : Facts) : Facts :=
  if f.rule.homeAAVKind.isNone then f
  else { f with measured := (homeAAVResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def smartStatFacts (f : Facts) : Facts :=
  if f.rule.smartStatKind.isNone then f
  else { f with measured := (smartStatResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def grayMarkFacts (f : Facts) : Facts :=
  if f.rule.grayMarkKind.isNone then f
  else { f with measured := (grayMarkResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def grayWaterFacts (f : Facts) : Facts :=
  if f.rule.grayWaterKind.isNone then f
  else { f with measured := (grayWaterResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def liftRoofFacts (f : Facts) : Facts :=
  if f.rule.liftRoofKind.isNone then f
  else { f with measured := (liftRoofResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def boilerBankFacts (f : Facts) : Facts :=
  if f.rule.boilerBankKind.isNone then f
  else { f with measured := (boilerBankResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def liftRoomFacts (f : Facts) : Facts :=
  if f.rule.liftRoomKind.isNone then f
  else { f with measured := (liftRoomResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def homeLiftFacts (f : Facts) : Facts :=
  if f.rule.homeLiftKind.isNone then f
  else { f with measured := (homeLiftResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def dumbwaiterFacts (f : Facts) : Facts :=
  if f.rule.dumbwaiterKind.isNone then f
  else { f with measured := (dumbwaiterResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def liftRecallFacts (f : Facts) : Facts :=
  if f.rule.liftRecallKind.isNone then f
  else { f with measured := (liftRecallResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def recallControlFacts (f : Facts) : Facts :=
  if f.rule.recallControlKind.isNone then f
  else { f with measured := (recallControlResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def vesselInstallFacts (f : Facts) : Facts :=
  if f.rule.vesselInstallKind.isNone then f
  else { f with measured := (vesselInstallResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def pressureHistoryFacts (f : Facts) : Facts :=
  if f.rule.pressureHistoryKind.isNone then f
  else { f with measured := (pressureHistoryResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def inspectionCycleFacts (f : Facts) : Facts :=
  if f.rule.inspectionCycleKind.isNone then f
  else { f with measured := (inspectionCycleResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def pipeWorkFacts (f : Facts) : Facts :=
  if f.rule.pipeWorkKind.isNone then f
  else { f with measured := (pipeWorkResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def ductlessDisconnectFacts (f : Facts) : Facts :=
  if f.rule.ductlessDisconnectKind.isNone then f
  else { f with measured := (ductlessDisconnectResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def panelProtectionFacts (f : Facts) : Facts :=
  if f.rule.panelProtectionKind.isNone then f
  else { f with measured := (panelProtectionResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def outletProductFacts (f : Facts) : Facts :=
  if f.rule.outletProductKind.isNone then f
  else { f with measured := (outletProductResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def pumpProtectionFacts (f : Facts) : Facts :=
  if f.rule.pumpProtectionKind.isNone then f
  else { f with measured := (pumpProtectionResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def solarShutdownFacts (f : Facts) : Facts :=
  if f.rule.solarShutdownCheck.isNone then f
  else { f with measured := (solarShutdownResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def motorProtectionFacts (f : Facts) : Facts :=
  if f.rule.motorProtectionKind.isNone then f
  else { f with measured := (motorProtectionResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def hazardBondFacts (f : Facts) : Facts :=
  if f.rule.hazardBondKind.isNone then f
  else { f with measured := (hazardBondResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def conduitSealFacts (f : Facts) : Facts :=
  if f.rule.conduitSealKind.isNone then f
  else { f with measured := (conduitSealResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def dryerExhaustFacts (f : Facts) : Facts :=
  if f.rule.dryerExhaustKind.isNone then f
  else { f with measured := (dryerExhaustResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def exhaustOpeningFacts (f : Facts) : Facts :=
  if f.rule.exhaustOpeningKind.isNone then f
  else { f with measured := (exhaustOpeningResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def cookingExhaustFacts (f : Facts) : Facts :=
  if f.rule.cookingExhaustKind.isNone then f
  else { f with measured := (cookingExhaustResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def ductInstallationFacts (f : Facts) : Facts :=
  if f.rule.ductInstallationKind.isNone then f
  else { f with measured := (ductInstallationResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def buriedDuctFacts (f : Facts) : Facts :=
  if f.rule.buriedDuctKind.isNone then f
  else { f with measured := (buriedDuctResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def cavityAirFacts (f : Facts) : Facts :=
  if f.rule.cavityAirKind.isNone then f
  else { f with measured := (cavityAirResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def returnAirFacts (f : Facts) : Facts :=
  if f.rule.returnAirKind.isNone then f
  else { f with measured := (returnAirResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def combustionAirFacts (f : Facts) : Facts :=
  if f.rule.combustionAirKind.isNone then f
  else { f with measured := (combustionAirResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def ventEnclosureFacts (f : Facts) : Facts :=
  if f.rule.ventEnclosureKind.isNone then f
  else { f with measured := (ventEnclosureResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def oilVentFacts (f : Facts) : Facts :=
  if f.rule.oilVentKind.isNone then f
  else { f with measured := (oilVentResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def poweredEquipmentFacts (f : Facts) : Facts :=
  if f.rule.poweredEquipmentKind.isNone then f
  else { f with measured := (poweredEquipmentResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def stationaryGeneratorFacts (f : Facts) : Facts :=
  if f.rule.stationaryGeneratorKind.isNone then f
  else { f with measured := (stationaryGeneratorResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def kilnFacts (f : Facts) : Facts :=
  if f.rule.kilnKind.isNone then f
  else { f with measured := (kilnResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def commonVentFacts (f : Facts) : Facts :=
  if f.rule.commonVentKind.isNone then f
  else { f with measured := (commonVentResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def chimneyFacts (f : Facts) : Facts :=
  if f.rule.chimneyKind.isNone then f
  else { f with measured := (chimneyResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def hydronicFacts (f : Facts) : Facts :=
  if f.rule.hydronicKind.isNone then f
  else { f with measured := (hydronicResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def oilStorageFacts (f : Facts) : Facts :=
  if f.rule.oilStorageKind.isNone then f
  else { f with measured := (oilStorageResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def oilTankFacts (f : Facts) : Facts :=
  if f.rule.oilTankKind.isNone then f
  else { f with measured := (oilTankResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def residentialHeaterFacts (f : Facts) : Facts :=
  if f.rule.residentialHeaterKind.isNone then f
  else { f with measured := (residentialHeaterResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def solarLoopFacts (f : Facts) : Facts :=
  if f.rule.solarLoopKind.isNone then f
  else { f with measured := (solarLoopResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def solarReadyFacts (f : Facts) : Facts :=
  if f.rule.solarReadyKind.isNone then f
  else { f with measured := (solarReadyResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def pvLocationFacts (f : Facts) : Facts :=
  if f.rule.pvLocationKind.isNone then f
  else { f with measured := (pvLocationResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def pvPathFacts (f : Facts) : Facts :=
  if f.rule.pvPathKind.isNone then f
  else { f with measured := (pvPathResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def pvRoofFacts (f : Facts) : Facts :=
  if f.rule.pvRoofKind.isNone then f
  else { f with measured := (pvRoofResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def gasRegulatorFacts (f : Facts) : Facts :=
  if f.rule.gasRegulatorKind.isNone then f
  else { f with measured := (gasRegulatorResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def gasHoldFacts (f : Facts) : Facts :=
  if f.rule.gasHoldKind.isNone then f
  else { f with measured := (gasHoldResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def gasPipeFacts (f : Facts) : Facts :=
  if f.rule.gasPipeKind.isNone then f
  else { f with measured := (gasPipeResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def garageApplianceFacts (f : Facts) : Facts :=
  if f.rule.garageApplianceKind.isNone then f
  else { f with measured := (garageApplianceResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def gasMakeupFacts (f : Facts) : Facts :=
  if f.rule.gasMakeupKind.isNone then f
  else { f with measured := (gasMakeupResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def floodServiceFacts (f : Facts) : Facts :=
  if f.rule.floodServiceKind.isNone then f
  else { f with measured := (floodServiceResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def outdoorSupportFacts (f : Facts) : Facts :=
  if f.rule.outdoorSupportKind.isNone then f
  else { f with measured := (outdoorSupportResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def heatPumpDrainResult (f : Facts) : Option Equipment.Finding := do
  HeatPumpDrain.evaluate (← f.rule.heatPumpDrainKind) (← f.heatPumpDrainReview)

def heatPumpDrainFacts (f : Facts) : Facts :=
  if f.rule.heatPumpDrainKind.isNone then f
  else { f with measured := (heatPumpDrainResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.rooftopReplacementKind : Rule → Option RooftopReplacement.Check
  | .rtuWeight => some .weight
  | .rtuDimensions => some .dimensions
  | .rtuSupport => some .structure
  | .rtuPosition => some .location
  | .rtuCurb => some .curb
  | .rtuDocuments => some .evidence
  | _ => none

def rooftopReplacementResult (f : Facts) : Option Equipment.Finding := do
  RooftopReplacement.evaluate (← f.rule.rooftopReplacementKind) (← f.rooftopReplacementReview)

def rooftopReplacementFacts (f : Facts) : Facts :=
  if f.rule.rooftopReplacementKind.isNone then f
  else { f with measured := (rooftopReplacementResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.thermalProductKind : Rule → Option ThermalProduct.Check
  | .thermalVolume26 => some .volume
  | .thermalSunroom26 => some .sunroom
  | .thermalFeature26 => some .smallArea
  | .thermalSkyShare26 => some .skyShare
  | .thermalTesting26 => some .tested
  | .thermalSkyBuild26 => some .skyBuild
  | .thermalSkyDefault26 => some .skyDefault
  | .thermalWindowLabel26 => some .windowLabel
  | .thermalSkyLabel26 => some .skyLabel
  | .thermalSunLabel26 => some .sunLabel
  | .thermalSkyCalculated26 => some .calculatedLabel
  | .thermalDistribution26 => some .distribution
  | _ => none

def thermalProductResult (f : Facts) : Option Equipment.Finding := do
  ThermalProduct.evaluate (← f.rule.thermalProductKind) (← f.thermalProductReview)

def thermalProductFacts (f : Facts) : Facts :=
  if f.rule.thermalProductKind.isNone then f
  else { f with measured := (thermalProductResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.plumbingSafetyKind : Rule → Option PlumbingSafety.Check
  | .tankRestraint => some .restraint
  | .tankUpperStrap => some .upper
  | .tankLowerStrap => some .lower
  | .tankStrapMaterial => some .strapMaterial
  | .tankWashers => some .washers
  | .tankWoodPenetration => some .woodPenetration
  | .tankAnchorLength => some .anchorLength
  | .tankControlGap => some .controls
  | .tankPan => some .basin
  | .tankPanDepth => some .depth
  | .tankPanSize => some .diameter
  | .tankPanDrain => some .drain
  | .reliefSize => some .bore
  | .reliefPath => some .unobstructed
  | .reliefMaterial => some .material
  | .reliefDestination => some .receiving
  | .reliefExterior => some .termination
  | .reliefEnd => some .endPoint
  | .reliefProtection => some .hazards
  | .standpipeHeight => some .standpipe
  | .standpipeTrap => some .trap
  | .standpipeAccess => some .access
  | .standpipeRoom => some .room
  | _ => none

def plumbingSafetyResult (f : Facts) : Option Equipment.Finding := do
  PlumbingSafety.evaluate (← f.rule.plumbingSafetyKind) (← f.plumbingSafetyReview)

def plumbingSafetyFacts (f : Facts) : Facts :=
  if f.rule.plumbingSafetyKind.isNone then f
  else { f with measured := (plumbingSafetyResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.receptacleKind : Rule → Option Receptacle.Check
  | .receptacleAlcove => some .alcove
  | .receptacleHallway => some .hallway
  | .receptacleOutdoor => some .outdoor
  | .receptacleHeight => some .height
  | .receptacleHvac => some .hvac
  | _ => none

def receptacleResult (f : Facts) : Option Equipment.Finding := do
  Receptacle.evaluate (← f.rule.receptacleKind) (← f.receptacleReview)

def receptacleFacts (f : Facts) : Facts :=
  if f.rule.receptacleKind.isNone then f
  else { f with measured := (receptacleResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.legacyWiringKind : Rule → Option LegacyWiring.Check
  | .legacySurvey => some .survey
  | .legacyRepairs => some .repairs
  | .legacyWork => some .electricalWork
  | .legacyInsulation => some .material
  | .legacyFlame => some .flame
  | .legacySmoke => some .smoke
  | .legacyEnclosure => some .enclosure
  | .legacySides => some .sides
  | .legacyHeight => some .vertical
  | .legacyProtection => some .protection
  | _ => none

def legacyWiringResult (f : Facts) : Option Equipment.Finding := do
  LegacyWiring.evaluate (← f.rule.legacyWiringKind) (← f.legacyWiringReview)

def legacyWiringFacts (f : Facts) : Facts :=
  if f.rule.legacyWiringKind.isNone then f
  else { f with measured := (legacyWiringResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.manufacturedDuctKind : Rule → Option ManufacturedDuct.Check
  | .mdDuctListing => some .listed
  | .mdDuctInsulation => some .insulation
  | .mdDuctVapor => some .vapor
  | .mdDuctBore => some .diameter
  | .mdDuctGap => some .clearance
  | .mdDuctSupport => some .support
  | .mdDuctCondition => some .condition
  | _ => none

def manufacturedDuctResult (f : Facts) : Option Equipment.Finding := do
  ManufacturedDuct.evaluate (← f.rule.manufacturedDuctKind) (← f.manufacturedDuctReview)

def manufacturedDuctFacts (f : Facts) : Facts :=
  if f.rule.manufacturedDuctKind.isNone then f
  else { f with measured := (manufacturedDuctResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.homeLightKind : Rule → Option HomeLight.Check
  | .homeInterior26 => some .interior
  | .homeExterior26 => some .exterior
  | .homeNotice26 => some .notice
  | .homeVacancy26 => some .vacancy
  | .homeManual26 => some .manual
  | _ => none

def homeLightResult (f : Facts) : Option Equipment.Finding := do
  HomeLight.evaluate (← f.rule.homeLightKind) (← f.homeLightReview)

def homeLightFacts (f : Facts) : Facts :=
  if f.rule.homeLightKind.isNone then f
  else { f with measured := (homeLightResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.heatMeasureKind : Rule → Option HeatMeasure.Check
  | .gasMeasure23 => some ⟨.gas, false⟩
  | .airMeasure23 => some ⟨.air, false⟩
  | .groundMeasure23 => some ⟨.ground, false⟩
  | .combustionMeasure23 => some ⟨.combustion, false⟩
  | .gasWaterMeasure23 => some ⟨.gasWater, false⟩
  | .pumpWaterMeasure23 => some ⟨.pumpWater, false⟩
  | .gasMeasure26 => some ⟨.gas, true⟩
  | .airMeasure26 => some ⟨.air, true⟩
  | .groundMeasure26 => some ⟨.ground, true⟩
  | .combustionMeasure26 => some ⟨.combustion, true⟩
  | .gasWaterMeasure26 => some ⟨.gasWater, true⟩
  | .pumpWaterMeasure26 => some ⟨.pumpWater, true⟩
  | _ => none

def heatMeasureResult (f : Facts) : Option Equipment.Finding := do
  HeatMeasure.evaluate (← f.rule.heatMeasureKind) (← f.heatMeasureReview)

def heatMeasureFacts (f : Facts) : Facts :=
  if f.rule.heatMeasureKind.isNone then f
  else { f with measured := (heatMeasureResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.showerKind : Rule → Option Shower.Check
  | .showerFlow => some .flow
  | .showerReduction => some .device
  | .showerValve => some .valve
  | .showerCurb => some .curb
  | .showerOpening => some .door
  | .showerFloodDepth => some .depth
  | .showerFloodTime => some .time
  | .showerFloodBarrier => some .barrier
  | .showerFloodPlug => some .plug
  | .showerWatertight => some .tight
  | _ => none

def showerResult (f : Facts) : Option Equipment.Finding := do
  Shower.evaluate (← f.rule.showerKind) (← f.showerReview)

def showerFacts (f : Facts) : Facts :=
  if f.rule.showerKind.isNone then f
  else { f with measured := (showerResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.energyFormKind : Rule → Option EnergyForms.Check
  | .blowerPath => some .path
  | .blowerProvider => some .provider
  | .blowerRate => some .rate
  | .blowerRepairs => some .repairs
  | .barrierReview => some .barrier
  | .blowerRecords => some .records
  | .creditBase => some .base
  | .creditAdditions => some .extra
  | .creditTotal => some .total
  | .creditAchievement => some .earned
  | .creditLocations => some .entries
  | .deferredCredits => some .deferred
  | .creditSoftware => some .software
  | _ => none

def energyFormResult (f : Facts) : Option Equipment.Finding := do
  EnergyForms.evaluate energyCredits (← f.rule.energyFormKind) (← f.energyFormReview)

def energyFormFacts (f : Facts) : Facts :=
  if f.rule.energyFormKind.isNone then f
  else { f with measured := (energyFormResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.energyProjectKind : Rule → Option EnergyProject.Check
  | .energyVentilationBasis => some .ventilation
  | .energyElectricalBasis => some .electrical
  | .spaceApproval => some .designation
  | .radiantClassification => some .radiant
  | .leakageException => some .leakage
  | .leakageSubmission => some .report
  | .compressedAirBasis => some .compressed
  | .renewableBasis => some .renewables
  | .onSiteBasis => some .onSite
  | .creditAdjustmentBasis => some .adjustment
  | .renewableMinimum => some .minimum
  | .renewableCredit => some .formula
  | .renewableAllocation => some .cap
  | _ => none

def energyProjectResult (f : Facts) : Option Equipment.Finding := do
  EnergyProject.evaluate (← f.rule.energyProjectKind) (← f.energyProjectReview)

def energyProjectFacts (f : Facts) : Facts :=
  if f.rule.energyProjectKind.isNone then f
  else { f with measured := (energyProjectResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.lightingKind : Rule → Option EnergyLighting.Check
  | .interiorLightingPower => some .interiorPower
  | .newSpaceLighting => some .newSpace
  | .interiorLightingControls => some .interiorControls
  | .exteriorLightingPower => some .exteriorPower
  | .exteriorSiteAllowance => some .siteAllowance
  | .exteriorLightingControls => some .exteriorControls
  | .dwellingEfficacy => some .efficacy
  | .lightingArea => some .dwellingArea
  | _ => none

def lightingResult (f : Facts) : Option Equipment.Finding := do
  EnergyLighting.evaluate (← f.rule.lightingKind) (← f.lightingReview)

def lightingFacts (f : Facts) : Facts :=
  if f.rule.lightingKind.isNone then f
  else { f with measured := (lightingResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.energySystemKind : Rule → Option EnergySystems.Check
  | .energyDoorException => some .door
  | .dataHVAC => some .cooling
  | .computerPath => some .computerPath
  | .dedicatedPower => some .dedicatedPower
  | .voltageDropBasis => some .voltageBasis
  | .outletException => some .outletException
  | .outletControl => some .outletControl
  | .electricMonitoring => some .electricalMonitoring
  | .powerAlternative => some .powerPath
  | .dataPower => some .powerReview
  | .buildingMonitoring => some .buildingMonitoring
  | _ => none

def energySystemResult (f : Facts) : Option Equipment.Finding := do
  EnergySystems.evaluate energyCredits (← f.rule.energySystemKind) (← f.energySystemReview)

def energySystemFacts (f : Facts) : Facts :=
  if f.rule.energySystemKind.isNone then f
  else { f with measured := (energySystemResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.energyHVACKind : Rule → Option EnergyHVAC.Check
  | .packagedSupplemental => some .supplemental
  | .packagedFirstStage => some .firstStage
  | .packagedSelection => some .selection
  | .zoneShutoff => some .shutoff
  | .dwellingRecovery => some .recovery
  | .sharedRecovery => some .shared
  | .radiantFootprint => some .spotArea
  | .radiantControls => some .spotControl
  | _ => none

def energyHVACResult (f : Facts) : Option Equipment.Finding := do
  EnergyHVAC.evaluate (← f.rule.energyHVACKind) (← f.energyHVACReview)

def energyHVACFacts (f : Facts) : Facts :=
  if f.rule.energyHVACKind.isNone then f
  else { f with measured := (energyHVACResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.garageKind : Rule → Option Garage.Check
  | .garageSystems => some .separation
  | .garageDetection => some .detection
  | .garageLowFlow => some .airflow
  | .garageFanPower => some .power
  | .garageMechanical => some .mechanical
  | _ => none

def garageResult (f : Facts) : Option Equipment.Finding := do
  Garage.evaluate (← f.rule.garageKind) (← f.garageReview)

def garageFacts (f : Facts) : Facts :=
  if f.rule.garageKind.isNone then f
  else { f with measured := (garageResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.repairCheck : Rule → Bool
  | .snowRepair | .criticalRepair | .gravityRetrofit | .alteredCapacity => true
  | _ => false

def repairResult (f : Facts) : Option Equipment.Finding := do
  let r ← f.repairReview
  match f.rule with
  | .snowRepair => Repair.snow r
  | .criticalRepair => Repair.critical r
  | .gravityRetrofit => Repair.gravityRetrofit r
  | .alteredCapacity => Repair.altered r f.alterationSection
  | _ => none

def repairFacts (f : Facts) : Facts :=
  if !f.rule.repairCheck then f
  else { f with measured := (repairResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.interfaceKind : Rule → Option Interfaces.Kind
  | .hvacEnergy => some .energy
  | .gasInterface => some .gas
  | .electricalInterface => some .electrical
  | .plumbingInterface => some .plumbing
  | .rodentEntry => some .enclosure
  | _ => none

def interfaceResult (f : Facts) : Option Equipment.Finding := do
  Interfaces.evaluate (← f.rule.interfaceKind) (← f.interfaceReview)

def interfaceFacts (f : Facts) : Facts :=
  if f.rule.interfaceKind.isNone then f
  else { f with measured := (interfaceResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.serviceAccess : Rule → Bool
  | .homeRemoval | .homeAtticPower | .homeUnderfloorPower => true
  | .serviceDisruption | .removalFit | .dwellingAccess | .atticElectrical => true
  | _ => false

def accessResult (f : Facts) : Option Equipment.Finding := do
  let r ← f.accessReview
  match f.rule with
  | .serviceDisruption => ServiceAccess.continuity r
  | .homeAtticPower => ServiceAccess.lighting r f.applianceLocation
  | .homeUnderfloorPower => ServiceAccess.lighting r f.applianceLocation "underfloor"
  | .atticElectrical => ServiceAccess.lighting r f.applianceLocation
  | .homeRemoval | .removalFit | .dwellingAccess =>
    ServiceAccess.pathCheck r f.applianceLocation f.unitBasis (f.rule == Rule.dwellingAccess)
  | _ => none

def accessFacts (f : Facts) : Facts :=
  if !f.rule.serviceAccess then f
  else { f with measured := (accessResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.installationCheck : Rule → Bool
  | .installationTerms | .garageSeparation | .ignitionZone | .hydrogenInstallation
  | .plantProtection | .combustibleGap | .areaMarking => true
  | _ => false

def installationResult (f : Facts) : Option Equipment.Finding := do
  let r ← f.installationReview
  match f.rule with
  | .installationTerms => Installation.terms r
  | .garageSeparation => Installation.separation r
  | .ignitionZone => Installation.zone r
  | .hydrogenInstallation => Installation.hydrogenTerms r
  | .plantProtection => Installation.plant r
  | .areaMarking => Installation.marking r
  | _ => none

def installationFacts (f : Facts) : Facts :=
  if !f.rule.installationCheck then f
  else if f.rule == .combustibleGap then
    let c := (f.installationReview.bind Installation.Record.clearance).getD {}
    let d := do Installation.selectGap (← c.gaps) (← c.minimum) (← c.errorUm)
    { f with measured := d, uncertainty := c.errorUm }
  else { f with measured := (installationResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.locationCheck : Rule → Bool
  | .locationConditions | .hazardLocation | .fuelRoom | .combustionSource | .damageBarrier
  | .enclosureListing | .outdoorLocation | .shaftIntrusion | .careAppliance => true
  | _ => false

def locationResult (f : Facts) : Option Equipment.Finding := do
  let r ← f.locationReview
  let rooms ← r.rooms
  let e ← r.errorUm
  guard (!rooms.isEmpty && rooms.all (fun s => s.body.isSome && s.roomUse.isSome))
  if !rooms.all Location.Room.known then return .review "Resolve unrecognized room uses."
  if rooms.any (fun s => s.body.any (fun p => p.marginUm ≥ p.overlapUm)) then
    return .review "Resolve inconsistent component margins."
  if f.rule == .shaftIntrusion then return ← r.shaft
  let kind ← r.kind
  if kind == "component" then return .outside "Check this system component separately from appliances."
  if !["boiler", "furnace", "fireplace", "appliance"].contains kind then
    return .review "Verify the appliance classification."
  let some host := Location.locate rooms e Location.Room.body |
    return .review "Verify a unique containing room within the stated uncertainty."
  match f.rule with
  | .locationConditions => Location.general r host
  | .hazardLocation => Location.hazard r host
  | .fuelRoom | .combustionSource => r.combustion host (f.rule == .combustionSource)
  | .damageBarrier => Location.damage r host
  | .enclosureListing => Location.enclosure r host
  | .outdoorLocation => Location.outdoor r host
  | .careAppliance => Location.care r host
  | _ => none

def locationFacts (f : Facts) : Facts :=
  if !f.rule.locationCheck then f else
    { f with measured := (locationResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.structureCheck : Rule → Bool
  | .structureSafety | .assemblyProtection | .woodAlteration | .engineeredWood
  | .trussApproval | .trussLoad | .coldFormedCut | .steelAlteration => true
  | _ => false

def structureResult (f : Facts) : Option Equipment.Finding := do
  let r ← f.structureReview
  match f.rule with
  | .structureSafety => r.safety
  | .assemblyProtection => r.penetrations
  | .woodAlteration => r.woodReview
  | .engineeredWood => r.engineered
  | .trussApproval => r.approval
  | .trussLoad => r.load
  | .coldFormedCut => r.cold
  | .steelAlteration => r.steel
  | _ => none

def structureFacts (f : Facts) : Facts :=
  if !f.rule.structureCheck then f else
    { f with measured := (structureResult f).bind Equipment.Finding.value, uncertainty := some 0 }

def Rule.equipmentCheck : Rule → Bool
  | .applianceListing | .labelTesting | .labelInspection => true
  | .labelAgency | .labelLab | .labelStaff => true
  | .nameplateIdentity | .nameplateRatings | .componentMarks => true
  | .fuelSuitability | .fuelConversion | .fuelInput => true
  | .vibrationRestraint | .repairApproval | .windSupport => true
  | .floodProtection | .coastalWalls | .seismicSupport => true
  | _ => false

def equipmentResult (f : Facts) : Option Equipment.Finding := do
  let r ← f.equipmentReview
  match f.rule with
  | .applianceListing => r.program.bind Equipment.Program.listing
  | .labelTesting => r.program.bind Equipment.Program.testing
  | .labelInspection => r.program.bind Equipment.Program.inspection
  | .labelAgency => r.program.bind Equipment.Program.independence
  | .labelLab => r.program.bind Equipment.Program.lab
  | .labelStaff => r.program.bind Equipment.Program.staff
  | .nameplateIdentity => r.plate.bind Equipment.Plate.identity
  | .nameplateRatings => r.plate.bind Equipment.Plate.ratings
  | .componentMarks => r.plate.bind Equipment.Plate.componentMarks
  | .fuelSuitability => r.fuel.bind Equipment.Fuel.suitability
  | .fuelConversion => r.fuel.bind Equipment.Fuel.conversion
  | .fuelInput => r.fuel.bind Equipment.Fuel.rate
  | .vibrationRestraint => r.site.bind Equipment.Site.restraint
  | .repairApproval => r.site.bind Equipment.Site.repair
  | .windSupport => r.site.bind Equipment.Site.wind
  | .floodProtection => r.site.bind Equipment.Site.flood
  | .coastalWalls => r.site.bind Equipment.Site.coastal
  | .seismicSupport => r.site.bind Equipment.Site.seismic
  | _ => none

def equipmentFacts (f : Facts) : Facts :=
  if f.rule.equipmentCheck then
    { f with measured := (equipmentResult f).bind Equipment.Finding.value, uncertainty := some 0 }
  else f

def Rule.recordCheck : Rule → Bool
  | .hoodSuppression | .gasTestPressure | .gasTestDuration | .gasTestDrop => true
  | _ => false

def recordSpec (s : Spec) (f : Facts) : Spec :=
  let r := f.mechanicalRecord.getD {}
  match f.rule with
  | .gasTestPressure => { s with limit := MechanicalRecord.pressure r }
  | .gasTestDuration => { s with limit := MechanicalRecord.duration r }
  | _ => s

def recordFacts (f : Facts) : Facts :=
  let r := f.mechanicalRecord.getD {}
  match f.rule with
  | .hoodSuppression => { f with measured := MechanicalRecord.suppression r, uncertainty := some 0 }
  | .gasTestPressure => { f with measured := r.minimumMilliPsig, uncertainty := r.pressureErrorMilliPsi }
  | .gasTestDuration => { f with measured := r.heldSeconds, uncertainty := r.timeErrorSeconds }
  | .gasTestDrop => { f with measured := r.perceptibleDrop.map Bool.toNat, uncertainty := some 0 }
  | _ => f

def Rule.hydrogenCheck : Rule → Bool
  | .h2Floor | .h2Output | .h2Short | .h2Band | .h2FreeArea | .h2Pair
  | .h2Ignition | .h2Engineered => true
  | _ => false

def hydrogenSpec (s : Spec) (f : Facts) : Spec :=
  let si := f.unitBasis == some "SI"
  let h := f.hydrogen.getD {}
  match f.rule with
  | .h2Floor => { s with limit := Hydrogen.maxFloor si }
  | .h2Output => { s with
    limit := Hydrogen.output si (h.floorUm2.getD 0)
    unit := if si then "uL/s" else "micro-scfm" }
  | .h2Short => { s with limit := Hydrogen.shortest si }
  | .h2Band => { s with limit := Hydrogen.band si }
  | .h2FreeArea => { s with limit := Hydrogen.required si (h.volumeUm3.getD 0) }
  | .h2Ignition => { s with
    limit := Hydrogen.ignitionLimit h si
    citation := if h.method == some "mechanical" then "304.5.2" else "304.5.1" }
  | _ => s

def hydrogenFacts (f : Facts) : Facts :=
  if !f.rule.hydrogenCheck then f else
  let h := f.hydrogen.getD {}
  let si := f.unitBasis == some "SI"
  let value : Option Nat := match f.rule with
    | .h2Floor => h.floorUm2
    | .h2Output => h.ratings.map List.sum
    | .h2Short => do return min (← (← h.high).shortUm) (← (← h.low).shortUm)
    | .h2Band => do return max (← (← h.high).extentUm) (← (← h.low).extentUm)
    | .h2FreeArea => Hydrogen.limitingArea h
    | .h2Pair => Hydrogen.pair h
    | .h2Ignition => h.ignitionTopsUm.bind List.max?
    | _ => h.approved.map Bool.toNat
  let error := match f.rule with
    | .h2Floor => h.floorErrorUm2
    | .h2Output => do
      return (← h.outputError) + Hydrogen.spread (Hydrogen.output si) (← h.floorUm2) (← h.floorErrorUm2)
    | .h2Short | .h2Band => h.dimensionErrorUm
    | .h2FreeArea => do
      let rounding := max (Hydrogen.fractional (← h.high)) (Hydrogen.fractional (← h.low))
      return (← h.areaErrorUm2) + rounding +
        Hydrogen.spread (Hydrogen.required si) (← h.volumeUm3) (← h.volumeErrorUm3)
    | .h2Ignition => h.ignitionErrorUm
    | _ => some 0
  { f with measured := value, uncertainty := error }

def Rule.guardCheck : Rule → Bool
  | .guardPresent | .guardHeight | .guardEnds | .guardGap => true
  | _ => false

def guardSpec (s : Spec) (f : Facts) : Spec :=
  let si := f.unitBasis == some "SI"
  match f.rule with
  | .guardHeight => { s with limit := if si then 1067000 else inches 42 }
  | .guardGap => { s with limit := Guard.sphere si - 1 }
  | _ => s

def guardFacts (f : Facts) : Facts :=
  if !f.rule.guardCheck then f else
  let g := f.edgeGuard.getD {}
  let value := match f.rule with
    | .guardPresent => g.present.map Bool.toNat
    | .guardHeight => g.heightUm
    | .guardEnds => g.endsUm.bind List.min?
    | _ => g.openingsUm.bind List.max?
  let error := if f.rule == Rule.guardPresent then some 0 else g.errorUm
  { f with measured := value, uncertainty := error }

def Rule.pitCheck : Rule → Bool
  | .pitFloor | .pitSides | .pitControl | .pitLining | .pitSafeguards => true
  | _ => false

def pitSpec (s : Spec) (f : Facts) : Spec :=
  let si := f.unitBasis == some "SI"
  let limit := match f.rule with
    | .pitFloor => if si then 76000 else inches 3
    | .pitSides => if si then 305000 else inches 12
    | .pitLining => if si then 102000 else inches 4
    | _ => s.limit
  { s with limit }

def pitFacts (f : Facts) : Facts :=
  if !f.rule.pitCheck then f else
  let p := f.pit.getD {}
  let value := match f.rule with
    | .pitFloor => p.floorGapUm
    | .pitSides => p.perimeterUm.bind List.min?
    | .pitControl => p.control
    | .pitLining => p.rimUm.bind List.min?
    | _ => p.protections
  let error := match f.rule with
    | .pitSafeguards => some 0
    | .pitLining => do return (← p.errorUm) + (← p.gradeErrorUm)
    | _ => p.errorUm
  { f with measured := value, uncertainty := error }

def Rule.elevation : Rule → Bool
  | .applianceGrade | .ignitionHeight | .garageHeight => true
  | _ => false

def vehicleOverhead (f : Facts) (m : Access.Mounting) : Bool :=
  f.rule == Rule.garageHeight && m.kind == some "public" && m.vehicleBelow == some true

def elevationSpec (s : Spec) (f : Facts) : Spec := Id.run do
  let si := f.unitBasis == some "SI"
  let some m := f.mounting | return s
  return match f.rule with
  | .ignitionHeight => { s with limit := if si then 457000 else inches 18 }
  | .garageHeight =>
    if m.kind == some "private" then
      { s with citation := "304.7", limit := if si then 1829000 else inches 72 }
    else if m.kind == some "public" then
      let limit := if vehicleOverhead f m then
        Access.overhead si (m.manufacturerMinimumUm.getD 0) (m.doorHeightsUm.getD [])
        else Access.garageBase si
      { s with citation := "304.6", limit }
    else s
  | .applianceGrade =>
    if m.kind == some "pad" then { s with limit := if si then 76000 else inches 3 }
    else { s with limit := if si then 152000 else inches 6 }
  | _ => s

def elevationFacts (f : Facts) : Facts :=
  if !f.rule.elevation then f else
  let error := do
    let m ← f.mounting
    let e ← m.gapErrorUm
    if vehicleOverhead f m then return e + (← m.doorErrorUm)
    return e
  { f with measured := f.mounting.bind (·.gapUm), uncertainty := error }

def Rule.exitDevice : Rule → Bool
  | .personnelHardware | .exitListing | .exitActuator | .exitForce | .balancedPad | .electricalLocks => true
  | _ => false

def Rule.lightRecord : Rule → Bool
  | .panelControls | .highVoltageControls | .lightingService => true
  | _ => false

def doorSpec (s : Spec) (f : Facts) : Spec :=
  if f.rule == .exitForce && f.exitDevice.bind (·.forceBasis) == some "US" then
    { s with limit := 15000, unit := "milli-lbf" }
  else if f.doorSection == some "450.43(C)" &&
      (f.rule == .personnelOpening || f.rule == .personnelHardware || f.rule == .electricalLocks) then
    let scope := match f.rule with
      | .personnelHardware => "Fire exit device category on a transformer vault personnel door"
      | .personnelOpening => "Travel toward egress on a transformer vault personnel door"
      | _ => "Lock installation, secured status and qualified access on a transformer vault door"
    { s with citation := "450.43(C), Oregon Table 1-E", scope := scope }
  else if f.rule == .personnelOpening || f.rule == .personnelHardware then
    match f.doorSection with
    | some "480.10(E)" =>
      let scope := if f.rule == .personnelOpening then "Travel toward egress on a designated battery room personnel door"
          else "Panic or fire exit device category on a designated battery room personnel door"
      { s with citation := "480.10(E), Oregon Table 1-E", scope := scope }
    | some "110.31(A)(4)" => { s with citation := "110.31(A)(4), Oregon Table 1-E" }
    | some "110.33(A)(3)" => { s with citation := "110.33(A)(3), Oregon Table 1-E" }
    | some "110.26(C)(3)" | none => s
    | _ => { s with citation := "Oregon Table 1-E, door provision unresolved" }
  else s

def electricalFacts (f : Facts) : Facts :=
  let d := f.exitDevice.getD {}
  let l := f.lightReview.getD {}
  if f.rule == .exitForce then { f with measured := d.peakMilli, uncertainty := d.forceErrorMilli }
  else if !(f.rule.exitDevice || f.rule.lightRecord) then f
  else
    let ok := match f.rule with
      | .personnelHardware => d.forSection f.doorSection
      | .exitListing => d.listing
      | .exitActuator => d.span false
      | .balancedPad => d.span true
      | .electricalLocks => d.access
      | .lightingService => l.maintenanceSafe
      | _ => l.control
    { f with measured := ok.map Bool.toNat, uncertainty := some 0 }

def Rule.pipeRunCheck : Rule → Bool
  | .pipeSpacing | .pipeContinuous | .pipeGuides => true
  | _ => false

def Rule.pipeCheck : Rule → Bool
  | .pipeLoads | .pipeContact | .pipeAttachment | .pipeSeismic => true
  | r => r.pipeRunCheck

def supportIssues (f : Facts) : Option (List PipeSupport.Issue) :=
  let s := f.pipeSupport.getD {}
  match f.rule with
  | .pipeLoads => s.loads
  | .pipeContact => s.contact
  | .pipeSeismic => s.seismic
  | _ => none

def pipeFacts (f : Facts) : Facts :=
  let r := f.pipeRun.getD {}
  let s := f.pipeSupport.getD {}
  if f.rule == .pipeSpacing then
    { f with measured := r.worst, uncertainty := r.stationErrorUm.map (2 * ·) }
  else if !f.rule.pipeCheck then f
  else
    let ok := match f.rule with
      | .pipeContinuous => r.continuous
      | .pipeGuides => r.guided
      | .pipeAttachment => s.attachmentApproved
      | _ => (supportIssues f).map List.isEmpty
    { f with measured := ok.map Bool.toNat, uncertainty := some 0 }

def Rule.boilerCheck (r : Rule) := r == .boilerSides || r == .boilerTop

def selectedSpec (f : Facts) : Spec :=
  let s := spec f.rule
  if f.rule == Rule.homeRemoval then { s with citation := homeCitation f s.citation }
  else if f.rule == Rule.removalFit && f.applianceLocation == some "attic" then { s with citation := "306.3" }
  else if f.rule == Rule.removalFit && f.applianceLocation == some "underfloor" then { s with citation := "306.4" }
  else if f.rule == Rule.combustibleGap then
    let c := f.installationReview.bind Installation.Record.clearance
    { s with limit := (c.bind Installation.Clearance.minimum).getD 0 }
  else if f.rule == Rule.alteredCapacity then
    match gravitySection f with
    | some "3405.3.3" => { s with citation := "3405.3.3" }
    | some "3408.5.2" => { s with citation := "3408.5.2" }
    | _ => s
  else if f.rule == Rule.gravityLoad then
    { s with
      citation := (gravitySection f).getD s.citation
      limit := gravityLimit (f.existingLoadN.getD 0 - f.existingErrorN.getD 0) }
  else if f.rule.ductKind.isSome then
    match f.rule.ductKind, f.ductReview with
    | some k, some r => { s with citation := Duct.citation k r s.citation f.rule.duct2026 }
    | _, _ => s
  else if f.rule.pdxFire then
    match fireSelection f with
    | .limit n => { s with limit := n }
    | _ => s
  else if f.rule == .loftRungRating then
    { s with limit := loftLimit f, unit := if f.unitBasis == some "US" then "milli-lb" else "g" }
  else if f.rule.loftCheck then { s with limit := loftLimit f }
  else if f.rule == .pipeSpacing then { s with limit := (f.pipeRun.getD {}).maximum }
  else if f.rule.protection then
    { s with limit := plateLimit f.rule (f.unitBasis == some "SI") }
  else if f.rule == .cleanoutFront then
    { s with limit := cleanoutMinimum (f.unitBasis == some "SI") (f.nominalSizeUm.getD 0) }
  else if f.rule == .cleanoutExtension then
    { s with limit := if f.unitBasis == some "SI" then 914000 else inches 36 }
  else if f.rule.limited then
    { s with
      limit := limitedSide (f.rule == .limitedLong) (f.limitedLocation == some "crawl") (f.unitBasis == some "SI") }
  else if f.rule == .dedicatedHeight then
    { s with
      limit := dedicatedLimit (f.equipmentTopUm.getD 0) (f.unitBasis == some "SI")
        f.structuralCeilingUm }
  else if f.rule == .homeService then { s with citation := homeCitation f s.citation }
  else if f.rule == .applianceService then
    match f.applianceLocation with
    | some "control" => { s with citation := "306.1" }
    | some "attic" => { s with citation := "306.3" }
    | some "underfloor" => { s with citation := "306.4" }
    | _ => s
  else if f.rule.exitDevice || f.rule == .personnelOpening then doorSpec s f
  else if f.rule == Rule.elevatorPath || f.rule == Rule.elevatorAccess then
    { s with limit := if f.unitBasis == some "SI" then 600000 else inches 24 }
  else if f.rule.boilerCheck then { s with limit := if f.unitBasis == some "SI" then 914000 else inches 36 }
  else if f.rule.adaBay || f.rule.adaCountCheck then adaSpec s f
  else if f.rule.recordCheck then recordSpec s f
  else if f.rule.hydrogenCheck then hydrogenSpec s f
  else if f.rule.guardCheck then guardSpec s f
  else if f.rule.pitCheck then pitSpec s f
  else if f.rule.elevation then elevationSpec s f
  else if f.rule.accessCheck then routeSpec s f
  else if f.rule == .panelDepth then { s with limit := depthLimit f }
  else if f.rule == .panelWidth then { s with limit := widthLimit f }
  else if f.rule == .panelHeight then { s with limit := heightLimit f }
  else if f.rule == .parkingAisleWidth then
    { s with limit := inches (if f.vanAisle == some true then 96 else 72) }
  else if f.rule.lotCheck then
    let limit := match f.rule, f.lot with
      | .parkingCount, some l => accessibleMinimum l.total
      | .parkingVanCount, some l => vanMinimum l.accessible
      | .parkingReservedCount, some l => reservedMinimum l
      | _, _ => 0
    { s with limit }
  else if f.rule == Rule.energyCredits then
    { s with limit := (energySelection f).getD 0 }
  else s

inductive Status where
  | conditionMet | conditionFailed | missingEvidence | inapplicable | requiresReview
  deriving ToJson, DecidableEq, Repr

open Status

/-- Compare the entire closed interval, avoiding truncated subtraction. -/
def compareInterval (maximum : Bool) (limit value error : Nat) : Status :=
  if maximum then
    if value + error ≤ limit then conditionMet
    else if limit + error < value then conditionFailed else requiresReview
  else
    if limit + error ≤ value then conditionMet
    else if value + error < limit then conditionFailed else requiresReview

def needsProbe (r : Rule) := r.boilerCheck || r == .rearDepth || r == .dedicatedHeight || r == .panelDepth || r == .replacementDepth || r == .applianceDepth ||
  r == .cleanoutHeight || r == .fireRoadHeight

inductive Stop where
  | missing | outside | review

def Stop.status : Stop → Status
  | .missing => missingEvidence
  | .outside => inapplicable
  | .review => requiresReview

def parkingStop (f : Facts) : Option (Stop × String) :=
  if !(f.rule.lotCheck || f.rule == .parkingWidth || f.rule == .parkingAisleWidth ||
       f.rule == .parkingAisleSide || f.rule == .parkingIntrusions) then none
  else if f.pdxLongTerm.isNone then some (.missing, "Confirm Portland airport long-term status.")
  else if f.pdxLongTerm == some true then some (.outside, "ORS 447.233(6) exclusion.")
  else if f.rule == .parkingAisleWidth && f.vanAisle.isNone then
    some (.missing, "Identify all served stalls and any van or wheelchair-only designation.")
  else if f.rule == .parkingAisleSide && f.sharedAisle.isNone then
    some (.missing, "Verify the number and placement of adjacent accessible stalls.")
  else if f.rule == .parkingAisleSide && f.sharedAisle == some true &&
      f.coverageConfirmed == some true && f.exceptionsCleared == some true then
    some (.outside, "Shared by two adjacent accessible stalls under ORS 447.233(2)(d).")
  else if f.rule == .parkingAisleSide && f.measured.any (· > 1) then
    some (.review, "Side match must be zero or one.")
  else if (f.rule == .parkingAisleSide || f.rule == .parkingIntrusions) &&
      f.uncertainty.any (· != 0) then
    some (.review, "Confirm exact placement or overlap before classifying.")
  else if !f.rule.lotCheck then none
  else match f.lot with
  | none => some (.missing, "Supply counts for one complete parking lot.")
  | some l =>
    let n := match f.rule with
      | .parkingCount => l.accessible
      | .parkingVanCount => l.van
      | _ => l.reserved
    if l.total == 0 || l.accessible > l.total || l.van > l.accessible || l.reserved > l.van ||
        f.measured.any (· != n) || f.uncertainty.any (· != 0) then
      some (.review, "Check lot scope and exact nested stall counts.")
    else if f.rule == .parkingCount && l.total > 1000 && l.total % 100 != 0 &&
        f.partialHundredConfirmed != some true then
      some (.review, "Verify rounding up partial hundreds above 1,000.")
    else none

def supplyStop (f : Facts) : Option (Stop × String) :=
  if f.unitBasis.isNone || f.systemVolts.isNone || f.currentKind.isNone then
    some (.missing, "Document published unit basis, nominal system voltage and AC/DC.")
  else if !f.unitBasis.any (fun b => b == "SI" || b == "US") then
    some (.review, "Select SI or US published dimensions.")
  else if !f.currentKind.any (fun k => k == "AC" || k == "DC") ||
      !f.systemVolts.any (fun v => 1 ≤ v && v ≤ (if f.currentKind == some "AC" then 1000 else 1500)) then
    some (.review, "Unsupported current classification or system voltage.")
  else none

def equipmentStop (f : Facts) : Option (Stop × String) :=
  if f.unitBasis.isNone || f.systemVolts.isNone || f.currentKind.isNone ||
      f.energizedService.isNone then
    some (.missing, "Document published unit basis, nominal system voltage, AC/DC and energized work.")
  else if f.energizedService == some false then
    some (.outside, "Energized servicing criterion does not apply.")
  else supplyStop f

/-- The dedicated zone starts at the floor or grade, including below a wall-mounted panel.
    It does not depend on the energized servicing trigger in paragraph (A). -/
def dedicatedStop (f : Facts) : Option (Stop × String) :=
  if f.rule != .dedicatedHeight then none
  else if (supplyStop f).isSome then supplyStop f
  else if f.footprintConfirmed != some true || f.systemsClassified != some true ||
      f.equipmentTopUm.isNone || f.installation.isNone then
    some (.missing, "Confirm footprint, equipment top, setting and classification of all intersecting systems.")
  else if f.equipmentTopUm == some 0 then some (.review, "Verify equipment top above floor or grade.")
  else if f.installation == some "indoor" then
    match f.structuralCeilingUm with
    | none => some (.missing, "Identify the structural ceiling above the full footprint.")
    | some c => if c < f.equipmentTopUm.getD 0 then
                  some (.review, "Ceiling conflicts with equipment top.") else none
  else if f.installation != some "outdoor" || f.structuralCeilingUm.isSome then
    some (.review, "Verify installation setting. An outdoor zone has no structural ceiling cap.")
  else none

def specialSpaceStop (f : Facts) : Option (Stop × String) :=
  if !f.rule.limited && f.rule != .rearDepth then none
  else if (equipmentStop f).isSome then equipmentStop f
  else if f.rule.limited then
    if f.locationRequired.isNone || f.limitedLocation.isNone then
      some (.missing, "Document the required equipment location and type of opening.")
    else if f.locationRequired != some true then
      some (.outside, "Check ordinary working space and installation requirements instead.")
    else if !f.limitedLocation.any (fun l => l == "ceiling" || l == "crawl") then
      some (.review, "Unsupported limited-access location.")
    else if f.openingConfirmed != some true then
      some (.missing, "Verify one usable opening, including orientation and clear thickness.")
    else none
  else if f.deadFront.isNone || f.otherAccess.isNone || f.rearWork.isNone then
    some (.missing, "Establish assembly type, component access and the work performed at the rear.")
  else if f.deadFront != some true || f.otherAccess != some true ||
      f.rearWork != some "nonelectrical" then
    some (.review, "Determine applicable rear working space without assuming reduced clearance.")
  else if f.footprintConfirmed != some true then
    some (.missing, "Verify the full rear service strip.")
  else none

def escapeFacts (f : Facts) : Facts :=
  if f.rule != .escapeOpenings then f else
  let count := do
    let room ← f.escape
    let cs ← room.candidates
    return (cs.filter Residential.Candidate.qualifies).length
  { f with measured := count, uncertainty := some 0 }

def escapeStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule != .escapeOpenings then return none
  let some r := f.escape | return some (.missing, "Document the room and its openings.")
  if f.amendmentConfirmed != some true then
    return some (.missing, "Verify the October 2024 R310.1 amendment applies.")
  let some k := r.kind | return some (.missing, "Identify the room use and basement status.")
  if !["sleeping", "basementSleeping", "habitableAttic", "ordinaryBasement"].contains k then
    return some (.review, "Review special occupancy, basement use and exceptions separately.")
  if r.scheduleConfirmed != some true || f.coverageConfirmed != some true then
    return some (.missing, "Reconcile all room boundaries with a complete opening schedule.")
  if k == "basementSleeping" then
    let some sprinkler := r.dwelling13D | return some (.missing, "Verify NFPA 13D protection.")
    if sprinkler then
      let some n := r.r311Routes | return some (.missing, "Verify the number of distinct R311 basement routes.")
      if n == 1 && r.basementOpening.isNone then
        return some (.missing, "Check for a qualifying opening anywhere in the basement.")
      if Residential.alternative sprinkler n (r.basementOpening.getD false) then
        return some (.outside, "The documented basement alternative removes this individual room check.")
  let some cs := r.candidates | return some (.missing, "Supply the opening schedule.")
  if !cs.all Residential.Candidate.complete then
    return some (.missing, "Verify operability, outdoor destination and eligibility for each opening.")
  if k == "basementSleeping" && r.basementOpening == some false && cs.any Residential.Candidate.qualifies then
    return some (.review, "Resolve inconsistent room and basement opening evidence.")
  if f.measured != (escapeFacts f).measured || f.uncertainty != some 0 then
    return some (.review, "Use the count computed from the verified schedule.")
  return none

def gradeStop (f : Facts) : Option (Stop × String) := Id.run do
  let some p := f.fireProfile | return some (.missing, "Supply the fire access grade profile.")
  if p.roadStandardsCleared == some false then
    return some (.review, "Resolve superseding county or city road standards under ORS 368.039.")
  match Fire.gradeLimit (f.rule == Rule.pdxFireGrade) p with
  | .missing => return some (.missing, "Confirm jurisdiction, controlling road standards, adoption, road type and grade approvals.")
  | .outside => return some (.outside, "The survey is outside the selected fire jurisdiction.")
  | .review => return some (.review, "Resolve local adoption, road classification and any special grade approval.")
  | .limit percent =>
    let some xs := p.segments | return some (.missing, "Supply all grade breaks.")
    if p.profileConfirmed != some true || xs.isEmpty then
      return some (.missing, "Verify a complete longitudinal survey with every change of grade.")
    if xs.any (fun s => s.runUm ≤ s.runErrorUm) then
      return some (.review, "Each segment needs a positive horizontal run throughout its uncertainty interval.")
    if f.coverageConfirmed != some true then
      return some (.missing, "Confirm coverage of the full profile.")
    if f.measured != some (Fire.failures percent xs) || f.uncertainty != some 0 then
      return some (.review, "Use the violation count computed from the profile.")
    if Fire.failures percent xs == 0 && Fire.unresolved percent xs then
      let n := xs.findIdx (Fire.Segment.uncertain percent) + 1
      return some (.review, s!"The survey uncertainty for segment {n} straddles the {percent}% grade limit.")
    return none

def fireStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.grade then return gradeStop f
  if !f.rule.pdxFire then return none
  let some a := f.fireAccess | return some (.missing, "Supply local fire access evidence.")
  if a.city.isNone || a.adoptionConfirmed.isNone || a.modification.isNone || f.unitBasis.isNone then
    return some (.missing, "Verify jurisdiction, Appendix D adoption, project modifications and unit basis.")
  if a.city != some "Portland, OR" then
    return some (.outside, "These local amendments apply only in Portland, Oregon.")
  if a.adoptionConfirmed != some true || f.unitBasis != some "US" || a.modification != some "none" then
    return some (.review, "Resolve the adopted Portland text, US basis and any fire official modification.")
  match fireSelection f with
  | .missing =>
    if f.rule == .pdxAccessSeparation then
      return some (.missing, "Confirm the development, required roads, exception status, access points and diagonal survey.")
    return some (.missing, "Supply road classification and measurements or verified gate type and approaches.")
  | .outside => return some (.outside, "Outside this Portland access branch. Check other road requirements.")
  | .review =>
    if f.rule == .pdxAccessSeparation then
      return some (.review, "Review any exception and resolve the separation and diagonal measurement bounds.")
    if f.rule == .pdxLaneSigns then
      return some (.review, "Resolve road width, including the gap at exactly 26 feet, with the fire official.")
    if f.rule == .pdxDeadEndWidth then
      return some (.review, "Resolve the length band or special approval before selecting a dead-end width.")
    return some (.review, "Review conflicting or unsupported gate evidence with the fire official.")
  | .limit _ => pure ()
  if f.rule == .pdxLaneSigns then
    if a.signsConfirmed != some true || a.signedSides.isNone then
      return some (.missing, "Survey the fire lane signs along both sides of this road.")
    if a.signedSides.getD 0 > 2 then return some (.review, "Count distinct signed sides.")
  if f.rule == .pdxAccessSeparation && f.footprintConfirmed != some true then
    return some (.missing, "Verify the complete served-area boundary.")
  if f.rule != .pdxLaneSigns && f.rule != .pdxGateMotion && f.footprintConfirmed != some true then
    return some (.missing, "Verify the full clear opening or drivable width and surveyed height.")
  let computed := fireFacts f
  if f.measured != computed.measured || f.uncertainty != computed.uncertainty then
    return some (.review, "Use the result computed from the fire access evidence.")
  return none

def loftStop (f : Facts) : Option (Stop × String) := Id.run do
  if !f.rule.loftCheck then return none
  if f.amendmentConfirmed.isNone || f.unitBasis.isNone || f.loft.isNone then
    return some (.missing, "Confirm the January 2026 amendment, unit basis and loft survey.")
  if f.amendmentConfirmed != some true || !f.unitBasis.any (fun b => b == "US" || b == "SI") then
    return some (.review, "Verify the elected residential edition, amendment and dimensional basis.")
  let some l := f.loft | return some (.missing, "Identify the sleeping loft.")
  let si := f.unitBasis == some "SI"
  if l.areaUm2 == 0 || l.depthUm == 0 then
    return some (.review, "Verify positive floor area and depth.")
  match Residential.classify si l with
  | .outside => return some (.outside, "Depth, area or permanent egress excludes this sleeping-loft branch.")
  | .uncertain => return some (.review, "Uncertainty crosses the loft classification boundary.")
  | .applies => pure ()
  if f.rule.ladderCheck then
    let some s := f.ladder | return some (.missing, "Supply a complete ladder survey.")
    if !s.valid then
      return some (.review, "Verify rung sequence, usable widths, pitch basis and inclination.")
    if f.rule == .loftRungRating then
      if s.ratingsConfirmed != some true || s.ratings.isNone || s.ratingUnit.isNone then
        return some (.missing, "Verify individual rung ratings against the installation and supporting records.")
      if s.ratingUnit != some (selectedSpec f).unit ||
          !s.ratings.any (fun rs => rs.length == s.widthsUm.length && rs.all (· > 0)) then
        return some (.review, "Match one positive load rating per rung on the selected published basis.")
  if f.rule == .loftHeadroom || f.rule == .loftHighArea then
    let some zones := l.zones | return some (.missing, "Supply the ceiling survey.")
    let some e := l.heightErrorUm | return some (.missing, "Bound the ceiling height uncertainty.")
    if !Residential.valid l zones then
      return some (.review, "Reconcile the ceiling zones with the full loft footprint.")
    if f.rule == .loftHighArea && Residential.ambiguous si e zones then
      return some (.review, "Height uncertainty may change the area above the ceiling threshold.")
  if f.rule == .loftRoomShare then
    if l.singleLoft.isNone || l.dwelling13D.isNone then
      return some (.missing, "Confirm other lofts and mezzanines and the unit sprinkler system.")
    if l.singleLoft != some true || l.dwelling13D != some true then
      return some (.outside, "Review aggregate area under R325.3 without this exception.")
    if l.roomAreaUm2.isNone || l.roomErrorUm2.isNone then
      return some (.missing, "Supply room area and its uncertainty.")
    if l.roomAreaUm2.getD 0 < l.areaUm2 || l.roomAreaUm2.getD 0 ≤ l.roomErrorUm2.getD 0 then
      return some (.review, "Reconcile the loft and room footprints.")
  let computed := loftFacts f
  if f.measured != computed.measured || f.uncertainty != computed.uncertainty then
    return some (.review, "Use dimensions computed from the loft survey.")
  return none

def pipeStop (f : Facts) : Option (Stop × String) := Id.run do
  if !f.rule.pipeCheck then return none
  if f.coverageConfirmed != some true then return some (.missing, "Verify coverage of the pipe and its supports.")
  if f.rule.pipeRunCheck then
    let some r := f.pipeRun | return some (.missing, "Supply a pipe run survey.")
    if r.recordConfirmed != some true || r.method.isNone then
      return some (.missing, "Confirm the complete run and support design basis.")
    if r.method != some "table" then
      return some (.review, "Review the selected design independently, including any ANSI/MSS SP-58 path.")
    match r.selection with
    | .missing => return some (.missing, "Confirm material, orientation and any size or cast-iron length classification.")
    | .review => return some (.review, "Resolve the material or nominal size with the designer.")
    | .continuous =>
      if f.rule != .pipeContinuous then return some (.outside, "Check continuous support on the horizontal lead run.")
    | .spacing _ =>
      if f.rule == .pipeContinuous then return some (.outside, "This run uses an interval limit.")
      if f.rule == .pipeGuides then
        if r.vertical != some true || !r.material.any PipeSupport.needsGuides then
          return some (.outside, "The selected interval has no mid-story guide note.")
      else
        let some len := r.lengthUm | return some (.missing, "Survey the full run length.")
        let some xs := r.stationsUm | return some (.missing, "Survey all support locations.")
        let some e := r.stationErrorUm | return some (.missing, "Bound each support location error.")
        if len == 0 || xs.length < 2 || xs.head? != some 0 || xs.getLast? != some len then
          return some (.missing, "Bound the run with verified supports at both ends.")
        if (PipeSupport.gaps xs).any (· ≤ 2 * e) then
          return some (.review, "Verify distinct support stations in unambiguous order.")
  else
    let some s := f.pipeSupport | return some (.missing, "Supply a hanger or support inspection.")
    if s.recordConfirmed != some true then return some (.missing, "Verify the support record and its engineering basis.")
    if f.rule == .pipeLoads then
      if s.staticDemandN == some 0 || s.staticCapacityN == some 0 then
        return some (.review, "Confirm positive static demand and rating.")
      if s.dynamicRequired == some false && (s.dynamicDemandN.any (· > 0) || s.combinationsOK == some false) then
        return some (.review, "Resolve contradictory dynamic loading information.")
      if s.dynamicRequired == some true && (s.dynamicDemandN == some 0 || s.dynamicCapacityN == some 0) then
        return some (.review, "Verify specified dynamic demand and rating.")
    else
      let trigger := match f.rule with
        | .pipeContact => s.directContact
        | .pipeAttachment => s.hangerOrAnchor
        | _ => s.seismicRequired
      if trigger.isNone then return some (.missing, "Classify the support for the selected check.")
      if trigger == some false then return some (.outside, "Outside this support requirement.")
  let actual := pipeFacts f
  if actual.measured.isNone || actual.uncertainty.isNone then
    return some (.missing, "Complete the support survey and applicable observations.")
  if actual.measured != f.measured || actual.uncertainty != f.uncertainty then
    return some (.review, "Use the result derived from the pipe evidence.")
  return none

def plateStop (f : Facts) : Option (Stop × String) := Id.run do
  if !f.rule.protection then return none
  let plumbing := f.rule.plumbingPlate
  if f.penetrationConfirmed != some true || f.pipeMaterial.isNone then
    return some (.missing, "Identify the pipe material and verify the framing penetration.")
  if !plumbing && f.concealed.isNone then
    return some (.missing, "Establish whether the mechanical pipe is concealed.")
  let material := f.pipeMaterial.getD ""
  if (!plumbing && f.concealed == some false) || ["steel", "castIron"].contains material then
    return some (.outside, "The confirmed material or location falls outside this protection check.")
  if !["plastic", "copper", "copperAlloy"].contains material then
    return some (.review, "Classify the pipe material before assessing plate protection.")
  if f.unitBasis.isNone || f.edgeDistanceUm.isNone || f.edgeErrorUm.isNone then
    return some (.missing, "Provide the unit basis, pipe edge gap and its uncertainty.")
  if !f.unitBasis.any (fun b => b == "US" || b == "SI") then
    return some (.review, "Verify the published dimensional basis.")
  if plumbing && f.exposedFace != some true then
    return some (.missing, "Identify an exposed framing face.")
  if !plumbing && f.nearestEdgeConfirmed != some true then
    return some (.missing, "Verify the nearest framing edge.")
  match edgeBand plumbing (f.unitBasis == some "SI") (f.edgeDistanceUm.getD 0) (f.edgeErrorUm.getD 0) with
  | .outside => return some (.outside, "The pipe is outside the selected edge-distance trigger.")
  | .uncertain => return some (.review, "Resolve the edge-distance boundary before sizing the plate.")
  | .inside => pure ()
  if f.rule == .shieldExtension && !f.memberKind.any (fun m => m == "sole" || m == "top") then
    return some (.missing, "Identify a sole or top plate and the direction of projection.")
  if f.steelConfirmed != some true || f.projectionConfirmed != some true then
    return some (.missing, "Verify steel material, plate location and coverage of the penetration.")
  return none

def cleanoutStop (f : Facts) : Option (Stop × String) :=
  if f.rule != .cleanoutFront && f.rule != .cleanoutPath && f.rule != .cleanoutExtension then none
  else if f.unitBasis.isNone then some (.missing, "Document the published plumbing unit basis.")
  else if !f.unitBasis.any (fun b => b == "US" || b == "SI") then
    some (.review, "Verify the plumbing dimensions on the selected basis.")
  else if f.rule == .cleanoutExtension then
    if f.twoWayConfirmed.isNone || f.straightConfirmed.isNone then
      some (.missing, "Confirm fitting approval, location and straight extension geometry.")
    else if f.twoWayConfirmed != some true || f.straightConfirmed != some true then
      some (.review, "Resolve the substitution conditions and any offset or direction change.")
    else if f.measured == some 0 then some (.review, "Confirm the installed extension length.")
    else none
  else if f.footprintConfirmed != some true then
    some (.missing, "Confirm the cleanout, clear footprint and access orientation.")
  else if f.rule == .cleanoutFront && f.nominalSizeUm.isNone then
    some (.missing, "Supply the nominal pipe designation on the selected basis.")
  else if f.rule == .cleanoutFront && f.nominalSizeUm == some 0 then
    some (.review, "Verify positive nominal pipe size.")
  else none

def Rule.passage : Rule → Bool
  | .openPassage | .largeAccess | .cleanoutPath => true
  | _ => false

def passageRequired (f : Facts) : Passage.Rectangle :=
  let si := f.unitBasis == some "SI"
  -- OPSC p. 43 deletes the rounded metric route height. The front survey retains it.
  if f.rule == .cleanoutPath then ⟨inches 30, inches 18⟩
  else ⟨Passage.width si, Passage.height si⟩

def passageCount (f : Facts) (optimistic : Bool) : Nat :=
  let test := if optimistic then Passage.possible else Passage.fits
  Passage.count (test (passageRequired f) (f.profileErrorUm.getD 0)) (f.routes.getD [])

/-- Count qualifying routes only from paired dimensions, never an asserted total. -/
def passageFacts (f : Facts) : Facts :=
  if f.rule.passage && f.routes.isSome && f.profileErrorUm.isSome then
    { f with
      measured := some (passageCount f false)
      uncertainty := some 0 }
  else f

def accessTrigger (f : Facts) : Option (Stop × String) :=
  if f.rule == Rule.openPassage then
    if f.leavesOpenConfirmed != some true || f.travelMilliDegrees.isNone ||
        f.travelErrorMilliDegrees.isNone then
      some (.missing, "Verify simultaneous open positions and travel for every leaf.")
    else if f.travelMilliDegrees.getD 0 > 360000 ||
        f.travelMilliDegrees.getD 0 < 90000 + f.travelErrorMilliDegrees.getD 0 then
      some (.review, "Resolve travel through 90 degrees before using the open-leaf survey.")
    else none
  else if f.singleEquipment.isNone || f.qualifyingDevices.isNone || f.ratedAmps.isNone ||
      f.equipmentWidthUm.isNone || f.equipmentWidthErrorUm.isNone then
    some (.missing, "Confirm equipment grouping, devices, rating, width and width uncertainty.")
  else if f.singleEquipment != some true then
    some (.review, "Evaluate grouped disconnects and combined ratings and widths separately.")
  else if f.ratedAmps == some 0 || f.equipmentWidthUm.getD 0 ≤ f.equipmentWidthErrorUm.getD 0 then
    some (.review, "Confirm positive rating and width.")
  else if f.qualifyingDevices == some false then some (.outside, "Device criterion outside this branch.")
  else match Passage.largeEquipment (f.unitBasis == some "SI") (f.ratedAmps.getD 0)
      (f.equipmentWidthUm.getD 0) (f.equipmentWidthErrorUm.getD 0) with
    | .outside => some (.outside, "Outside the large-equipment rating and width branch.")
    | .review => some (.review, "Equipment width uncertainty crosses the strict cutoff.")
    | .large => if f.twoEndsConfirmed == some true then none
                else some (.missing, "Confirm two distinct end surveys and resolve single-route exceptions.")

def passageStop (f : Facts) : Option (Stop × String) :=
  if !f.rule.passage then none
  else if f.rule != .cleanoutPath && (supplyStop f).isSome then supplyStop f
  else if f.rule != .cleanoutPath && (accessTrigger f).isSome then accessTrigger f
  else if f.footprintConfirmed != some true || f.profileErrorUm.isNone ||
      !(f.routes.any fun rs => rs.length == (spec f.rule).limit && rs.all (!·.isEmpty)) then
    some (.missing, "Supply complete straight route profiles, floor confirmation and uncertainty.")
  else if f.measured != some (passageCount f false) || f.uncertainty != some 0 then
    some (.review, "Use the route count computed from the joint survey.")
  else if passageCount f false != passageCount f true then
    some (.review, "Survey uncertainty changes which routes fit the required rectangle.")
  else none

def surveyStop (f : Facts) : Option (Stop × String) :=
  if !panelSurvey f.rule then none
  else if !f.equipmentWidthUm.any (· > 0) || !f.equipmentHeightUm.any (· > 0) ||
      !f.surveyWidthUm.any (· > 0) || !f.surveyHeightUm.any (· > 0) ||
      !f.surveyDepthUm.any (· ≥ depthLimit f) then
    some (.missing, "Supply panel dimensions and survey through the full table depth.")
  else if !f.surveyWidthUm.any (· ≥ f.equipmentWidthUm.getD 0) ||
      !f.surveyHeightUm.any (· ≥ f.equipmentHeightUm.getD 0) then
    some (.review, "Survey must include the full panel face.")
  else if (f.rule == .panelWidth && !f.surveyHeightUm.any (· ≥ heightLimit f)) ||
      (f.rule == .panelHeight && !f.surveyWidthUm.any (· ≥ widthLimit f)) then
    some (.missing, "Confirm the required transverse extent of the survey.")
  else if f.measured.any (fun m => m > (if f.rule == .panelWidth then
      f.surveyWidthUm.getD 0 else f.surveyHeightUm.getD 0)) then
    some (.review, "Clear extent exceeds the survey.")
  else none

def panelStop (f : Facts) : Option (Stop × String) :=
  if !panelSurvey f.rule && f.rule != .panelDepth && f.rule != .replacementDepth then none
  else if f.voltsToGround.isNone then some (.missing, "Supply nominal voltage to ground.")
  else if f.currentKind.any (fun k => k != "AC" && k != "DC") then
    some (.review, "Unknown current classification.")
  else if f.facingCondition.any (fun c => c < 1 || c > 3) then
    some (.review, "Confirm table condition 1, 2 or 3.")
  else
    let v := f.voltsToGround.getD 0
    if f.rule == .replacementDepth then
      if v > 150 || f.existingLocation == some false then
        some (.outside, "Outside the retained-location low-voltage branch.")
      else if f.installedYear.isNone || f.installedMonth.isNone || f.existingLocation.isNone then
        some (.missing, "Establish original installation year, month and retained location.")
      else if f.installedYear == some 0 || !f.installedMonth.any (fun m => 1 ≤ m && m ≤ 12) then
        some (.review, "Invalid original installation date.")
      else if (f.installedYear.getD 0) * 100 + (f.installedMonth.getD 0) ≥ 197807 then
        some (.outside, "Original installation is not before July 1978.")
      else if f.conductorsAdequate == some false && f.conduitAdequate == some false ||
          f.otherRequirementsMet == some false then
        some (.review, "Replacement exception prerequisites unresolved.")
      else if (f.conductorsAdequate != some true && f.conduitAdequate != some true) ||
          f.otherRequirementsMet.isNone then
        some (.missing, "Confirm conductor ampacity or conduit capacity and remaining obligations.")
      else none
    else if (equipmentStop f).isSome then equipmentStop f
    else if v == 0 || v > f.systemVolts.getD 0 then
      some (.review, "Outside the supported energized panel voltage range.")
    else if v > 150 && f.facingCondition.isNone then
      some (.missing, "Supply the facing condition from Table 110.26(A)(1).")
    else surveyStop f

/-- Proximity is strict, with an inclusive lower bound for the outside case. -/
def doorDistanceStop (limit d err : Nat) : Option (Stop × String) :=
  if limit + err ≤ d then some (.outside, "Personnel door outside the distance trigger.")
  else if d + err < limit then none
  else some (.review, "Survey uncertainty crosses the strict distance trigger.")

theorem door_in_range (limit d err : Nat) (h : doorDistanceStop limit d err = none) :
    d + err < limit := by
  unfold doorDistanceStop at h
  split at h
  · contradiction
  · split at h
    · assumption
    · contradiction

def proximityStop (f : Facts) : Option (Stop × String) :=
  match f.unitBasis, f.distanceUm, f.distanceErrorUm with
  | some basis, some d, some e =>
    if basis == "US" then doorDistanceStop (inches 300) d e
    else if basis == "SI" then doorDistanceStop 7600000 d e
    else some (.review, "Confirm published proximity basis.")
  | _, _, _ => some (.missing, "Supply unit basis, nearest distance and distance error.")

def personnelStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.doorSection.isNone && f.rule != .personnelOpening then
    return some (.missing, "Identify the applicable Oregon door provision.")
  if f.rule == .electricalLocks && f.doorSection != some "110.31(A)(4)" &&
      f.doorSection != some "450.43(C)" then
    return some (.review, "Verify enclosure scope under the door lock provision.")
  match f.doorSection.getD "110.26(C)(3)" with
  | "480.10(E)" =>
    let some designated := f.designatedBatteryRoom | return some (.missing, "Confirm battery room designation.")
    if !designated then return some (.outside, "This room is not designated as a battery room.")
    let some personnel := f.personnelDoor | return some (.missing, "Confirm personnel door use.")
    if !personnel then return some (.outside, "Outside the battery room personnel door check.")
    let some both := f.entranceAndEgress | return some (.missing, "Confirm entrance and egress use.")
    if !both then return some (.outside, "Outside the entrance and egress branch.")
    return none
  | "110.31(A)(4)" | "450.43(C)" =>
    if f.doorSection == some "450.43(C)" then
      let some vault := f.transformerVault | return some (.missing, "Confirm transformer vault scope.")
      if !vault then return some (.outside, "Outside the transformer vault door provision.")
    if f.rule == .electricalLocks then return none
    if f.personnelDoor.isNone then return some (.missing, "Confirm personnel door use.")
    if f.personnelDoor == some false then return some (.outside, "Not a personnel door under the enclosure provision.")
    return none
  | "110.33(A)(3)" =>
    if f.entranceAndEgress.isNone then return some (.missing, "Confirm door function for the working space.")
    if f.entranceAndEgress == some false then return some (.outside, "Outside the working-space door branch.")
    return proximityStop f
  | "110.26(C)(3)" =>
    if f.ratedAmps.isNone || f.qualifyingDevices.isNone ||
        f.excludedDwelling.isNone || f.entranceAndEgress.isNone then
      return some (.missing, "Confirm equipment rating, devices, occupancy and door function.")
    if f.ratedAmps == some 0 then return some (.review, "Verify equipment rating.")
    if f.ratedAmps.any (· < 800) || f.qualifyingDevices == some false ||
        f.excludedDwelling == some true || f.entranceAndEgress == some false then
      return some (.outside, "Outside the Oregon personnel-door branch.")
    return proximityStop f
  | _ => return some (.review, "Verify the selected Oregon door provision.")

def electricalStop (f : Facts) : Option (Stop × String) := Id.run do
  if !(f.rule.exitDevice || f.rule.lightRecord) then return none
  if f.coverageConfirmed != some true then return some (.missing, "Confirm coverage of the electrical survey.")
  if f.rule.exitDevice then
    if let some stop := personnelStop f then return some stop
    let some d := f.exitDevice | return some (.missing, "Provide the door inspection record.")
    if d.recordConfirmed != some true then return some (.missing, "Verify the door inspection record.")
    if f.rule == .electricalLocks then
      if d.lockInstalled == some false && d.keptLocked == some true then
        return some (.review, "Resolve conflicting lock observations.")
    else
      if d.singleLeaf.isNone then return some (.missing, "Verify which leaf the hardware record covers.")
      if d.singleLeaf != some true then return some (.review, "Review multi-leaf assemblies separately.")
      if d.kind.isNone then return some (.missing, "Verify the installed exit hardware category.")
      if d.hardware.isNone then return some (.review, "Unsupported device category.")
      if f.rule != .personnelHardware then
        if d.forSection f.doorSection == some false then return some (.outside, "Resolve the device category before checking the installation.")
        if d.osscVerified.isNone then return some (.missing, "Independently verify the controlling OSSC installation rule.")
        if d.osscVerified != some true then return some (.review, "Confirm the applicable OSSC edition, scope and exceptions.")
      if f.rule == .exitForce then
        if d.forceBasis.isNone then return some (.missing, "Select the documented force basis.")
        if !d.forceBasis.any (["US", "SI"].contains ·) then return some (.review, "Verify force units.")
      if f.rule == .balancedPad then
        if d.balanced == some false || d.panicRequired == some false then
          return some (.outside, "Outside the balanced door panic provision.")
        if d.balanced.isNone || d.panicRequired.isNone || d.pushPad.isNone then
          return some (.missing, "Verify balanced operation, panic requirement and pad type.")
      if f.rule == .exitActuator || f.rule == .balancedPad then
        let some w := d.leafUm | return some (.missing, "Measure the door leaf.")
        let some ew := d.leafErrorUm | return some (.missing, "Bound leaf width uncertainty.")
        if w ≤ ew then return some (.review, "Verify a positive leaf width.")
        let pad := f.rule == .balancedPad
        if !pad || d.pushPad == some true then
          let some x := (if pad then d.reachUm else d.actuatorUm) | return some (.missing, "Measure the active span or pad reach.")
          let some ex := (if pad then d.reachErrorUm else d.actuatorErrorUm) | return some (.missing, "Bound device measurement uncertainty.")
          if x > w + ew + ex || x == 0 then return some (.review, "Reconcile device and leaf dimensions.")
          if (d.span pad).isNone then return some (.review, "Measurement uncertainty crosses the leaf proportion limit.")
  else if !(f.lightReview.any (·.reviewConfirmed == some true)) then
    return some (.missing, "Verify the lighting control or maintenance assessment.")
  let actual := electricalFacts f
  if actual.measured.isNone || actual.uncertainty.isNone then
    return some (.missing, "Complete the electrical record and its measurement bounds.")
  if f.measured != actual.measured || f.uncertainty != actual.uncertainty then
    return some (.review, "Use the result derived from the electrical record.")
  return none

def openingStop (f : Facts) : Option (Stop × String) :=
  if f.rule != .panelOpening && f.rule != .personnelOpening then none
  else if f.measured.any (· > 360000) then some (.review, "Invalid opening angle.")
  else if f.rule == .panelOpening then equipmentStop f
  else personnelStop f

def serviceFacts (f : Facts) : Facts :=
  if f.rule.accessBase != .applianceService then f else
  { f with measured := f.serviceRects.map Access.square, uncertainty := f.profileErrorUm }

def adaStop (f : Facts) : Option (Stop × String) := Id.run do
  if !(f.rule.adaBay || f.rule.adaCountCheck) then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Confirm the federal parking survey and facility scope.")
  if f.rule.adaCountCheck then
    let some a := f.adaFacility | return some (.missing, "Supply one complete federal parking allocation.")
    if a.inventoryConfirmed != some true || a.distributionConfirmed != some true then
      return some (.missing, "Verify inventory, allocation by use and distribution of accessible spaces.")
    if !a.valid then return some (.review, "Reconcile the stall, dwelling, mobility and van counts.")
  else
    let some b := f.adaBay | return some (.missing, "Supply a stall and its adjoining aisle survey.")
    if b.van.isNone then return some (.missing, "Classify the space as car or van.")
    if f.rule == .adaSignContent || f.rule == .adaSignHeight then
      let some n := b.siteTotal | return some (.missing, "Count all parking on the site across facilities.")
      if n == 0 then return some (.review, "Reconcile this stall with a zero site count.")
      if n ≤ 4 || b.assignedResidential == some true then
        return some (.outside, "A federal sign exception applies. Verify state and local signs separately.")
      if b.assignedResidential.isNone then return some (.missing, "Verify the residential assignment exception.")
      if f.rule == .adaSignHeight && b.signPresent != some true then
        return some (.missing, "Check sign presence before measuring its bottom edge.")
    if f.rule == .adaAisleSide then
      if b.van == some false || b.angled == some false then
        return some (.outside, "The federal passenger-side rule covers angled van parking.")
      if b.angled.isNone then return some (.missing, "Confirm whether the van parking is angled.")
    if f.rule == .adaHeadroom && b.van == some false then
      return some (.outside, "The federal vertical clearance check covers van parking.")
    if f.rule == .adaWidths || f.rule == .adaHeadroom || f.rule == .adaSignHeight || f.rule == .adaOpenings then
      if f.unitBasis.isNone then return some (.missing, "Select a federal dimensional basis.")
      if !f.unitBasis.any (["US", "SI"].contains ·) then
        return some (.review, "Verify US or SI published dimensions.")
    if adaSurvey f b == some .review then
      return some (.review, "Resolve the survey uncertainty or the unsupported finish before deciding this condition.")
    if f.rule == .adaWidths && ADA.widthResult b (f.unitBasis == some "SI") == some .review then
      return some (.review, "The width intervals do not settle whether a paired layout works.")
    if f.rule == .adaLength && (b.stallLengthUm.isNone || b.twiceOffsetUm.isNone) then
      return some (.missing, "Measure the stall length and offset of the two midpoints.")
    if f.rule == .adaHeadroom then
      let some p := b.probeUm | return some (.missing, "Bound the surveyed overhead volume.")
      if b.routesConfirmed != some true || !b.clearancesUm.any (fun xs => xs.length ≥ 3) ||
          p < ADA.clearance (f.unitBasis == some "SI") then
        return some (.missing, "Survey the van stall, aisle and all serving vehicle routes to sufficient height.")
      if (b.clearancesUm.bind List.min?).any (· > p) then
        return some (.review, "The minimum reported clearance exceeds the shallowest verified probe.")
  if f.measured.isNone || f.uncertainty.isNone then
    return some (.missing, "Verify the complete measurements and determinations for this federal check.")
  let actual := adaFacts f
  if f.measured != actual.measured || f.uncertainty != actual.uncertainty then
    return some (.review, "Use values derived from the federal survey.")
  return none

def refrigerantStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.refrigerantKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete refrigerant inventory.")
  match refrigerantResult f with
  | none => return some (.missing, "Complete the refrigerant piping record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the refrigerant evidence.")
    return none

def ductStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.ductKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete duct inventory.")
  match ductResult f with
  | none => return some (.missing, "Complete the duct record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the duct evidence.")
    return none

def residentialFanStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.residentialFanKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete residential fan inventory.")
  match residentialFanResult f with
  | none => return some (.missing, "Complete the residential fan record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the residential fan evidence.")
    return none

def climateStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.climateKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete climate inventory.")
  match climateResult f with
  | none => return some (.missing, "Complete the climate control record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the climate evidence.")
    return none

def splitStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.splitKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete split system inventory.")
  match splitResult f with
  | none => return some (.missing, "Complete the split system record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the split system evidence.")
    return none

def pipeInsulationStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.pipeInsulationKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete pipe insulation inventory.")
  match pipeInsulationResult f with
  | none => return some (.missing, "Complete the pipe insulation record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the pipe insulation evidence.")
    return none

def rampStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.rampKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete ramp run survey.")
  match rampResult f with
  | none => return some (.missing, "Complete the ramp record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the ramp evidence.")
    return none

def elevatorPitStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.elevatorPitKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete pit guard survey.")
  match elevatorPitResult f with
  | none => return some (.missing, "Complete the pit guard record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the pit guard evidence.")
    return none

def adaDoorStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.adaDoorKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete accessible door survey.")
  match adaDoorResult f with
  | none => return some (.missing, "Complete the accessible door record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the accessible door evidence.")
    return none

def fixtureSettingStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.fixtureSettingKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete fixture setting survey.")
  match fixtureSettingResult f with
  | none => return some (.missing, "Complete the fixture setting record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the fixture setting evidence.")
    return none

def liftDisconnectStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.liftDisconnectKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete lift disconnect survey.")
  match liftDisconnectResult f with
  | none => return some (.missing, "Complete the lift disconnect record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the lift disconnect evidence.")
    return none

def liftPowerStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.liftPowerKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete lift power survey.")
  match liftPowerResult f with
  | none => return some (.missing, "Complete the lift power record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the lift power evidence.")
    return none

def energyRatingStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.energyRatingKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete energy rating survey.")
  match energyRatingResult f with
  | none => return some (.missing, "Complete the energy rating record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the energy rating evidence.")
    return none

def fenestrationStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.fenestrationKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete opening product survey.")
  match fenestrationResult f with
  | none => return some (.missing, "Complete the opening product record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the opening product evidence.")
    return none

def supplementalHeatStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.supplementalHeatKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete heat pump survey.")
  match supplementalHeatResult f with
  | none => return some (.missing, "Complete the heat pump record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the heat pump evidence.")
    return none

def airBarrierStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.airBarrierKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete air barrier survey.")
  match airBarrierResult f with
  | none => return some (.missing, "Complete the air barrier record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the air barrier evidence.")
    return none

def simulationStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.simulationKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete simulation survey.")
  match simulationResult f with
  | none => return some (.missing, "Complete the simulation record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the simulation evidence.")
    return none

def envelopeOpeningsStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.envelopeOpeningsKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete building envelope survey.")
  match envelopeOpeningsResult f with
  | none => return some (.missing, "Complete the building envelope record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the building envelope evidence.")
    return none

def insulationStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.insulationKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete insulation survey.")
  match insulationResult f with
  | none => return some (.missing, "Complete the insulation record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the insulation evidence.")
    return none

def fixtureEfficiencyStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.fixtureEfficiencyKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete fixture efficiency survey.")
  match fixtureEfficiencyResult f with
  | none => return some (.missing, "Complete the fixture efficiency record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the fixture efficiency evidence.")
    return none

def roomAccessoryStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.roomAccessoryKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete room accessory survey.")
  match roomAccessoryResult f with
  | none => return some (.missing, "Complete the room accessory record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the room accessory evidence.")
    return none

def accessibleToiletStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.accessibleToiletKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete water closet survey.")
  match accessibleToiletResult f with
  | none => return some (.missing, "Complete the water closet record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the water closet evidence.")
    return none

def accessibleBasinStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.accessibleBasinKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete lavatory or sink survey.")
  match accessibleBasinResult f with
  | none => return some (.missing, "Complete the lavatory or sink record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the lavatory or sink evidence.")
    return none

def accessibleUrinalStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.accessibleUrinalKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete urinal survey.")
  match accessibleUrinalResult f with
  | none => return some (.missing, "Complete the urinal record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the urinal evidence.")
    return none

def accessibleShowerStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.accessibleShowerKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete accessible shower survey.")
  match accessibleShowerResult f with
  | none => return some (.missing, "Complete the accessible shower record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the accessible shower evidence.")
    return none

def r3ExpansionStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.r3ExpansionKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete r3 expansion survey.")
  match r3ExpansionResult f with
  | none => return some (.missing, "Complete the r3 expansion record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the r3 expansion evidence.")
    return none

def accessScopeStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.accessScopeKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete access scope survey.")
  match accessScopeResult f with
  | none => return some (.missing, "Complete the access scope record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the access scope evidence.")
    return none

def structuralErrataStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.structuralErrataKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete structural errata survey.")
  match structuralErrataResult f with
  | none => return some (.missing, "Complete the structural errata record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the structural errata evidence.")
    return none

def alternativeApprovalStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.alternativeApprovalKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete alternative approval survey.")
  match alternativeApprovalResult f with
  | none => return some (.missing, "Complete the alternative approval record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the alternative approval evidence.")
    return none

def tanklessStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.tanklessKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete tankless survey.")
  match tanklessResult f with
  | none => return some (.missing, "Complete the tankless record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the tankless evidence.")
    return none

def wetVentStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.wetVentKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete wet vent survey.")
  match wetVentResult f with
  | none => return some (.missing, "Complete the wet vent record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the wet vent evidence.")
    return none

def vesselStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.vesselKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete vessel survey.")
  match vesselResult f with
  | none => return some (.missing, "Complete the vessel record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the vessel evidence.")
    return none

def fireAlarmStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.fireAlarmKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete fire alarm survey.")
  match fireAlarmResult f with
  | none => return some (.missing, "Complete the fire alarm record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the fire alarm evidence.")
    return none

def faultCurrentStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.faultCurrentKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete fault current survey.")
  match faultCurrentResult f with
  | none => return some (.missing, "Complete the fault current record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the fault current evidence.")
    return none

def measurePackageStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.measurePackageKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete measure package survey.")
  match measurePackageResult f with
  | none => return some (.missing, "Complete the measure package record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the measure package evidence.")
    return none

def zoneControlStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.zoneControlKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete zone control survey.")
  match zoneControlResult f with
  | none => return some (.missing, "Complete the zone control record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the zone control evidence.")
    return none

def energySummaryStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.energySummaryKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete energy summary survey.")
  match energySummaryResult f with
  | none => return some (.missing, "Complete the energy summary record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the energy summary evidence.")
    return none

def fireTurnStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.fireTurnKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete fire turn survey.")
  match fireTurnResult f with
  | none => return some (.missing, "Complete the fire turn record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the fire turn evidence.")
    return none

def doorDefaultStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.doorDefaultKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete door default survey.")
  match doorDefaultResult f with
  | none => return some (.missing, "Complete the door default record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the door default evidence.")
    return none

def aerialStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.aerialKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete aerial survey.")
  match aerialResult f with
  | none => return some (.missing, "Complete the aerial record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the aerial evidence.")
    return none

def parkServiceStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.parkServiceKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete park service survey.")
  match parkServiceResult f with
  | none => return some (.missing, "Complete the park service record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the park service evidence.")
    return none

def parkWalkStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.parkWalkKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete park walk survey.")
  match parkWalkResult f with
  | none => return some (.missing, "Complete the park walk record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the park walk evidence.")
    return none

def parkLightingStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.parkLightingKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete park lighting survey.")
  match parkLightingResult f with
  | none => return some (.missing, "Complete the park lighting record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the park lighting evidence.")
    return none

def parkLotStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.parkLotKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete park lot survey.")
  match parkLotResult f with
  | none => return some (.missing, "Complete the park lot record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the park lot evidence.")
    return none

def accessTravelStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.accessTravelKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete access travel survey.")
  match accessTravelResult f with
  | none => return some (.missing, "Complete the access travel record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the access travel evidence.")
    return none

def parkPlayStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.parkPlayKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete park play survey.")
  match parkPlayResult f with
  | none => return some (.missing, "Complete the park play record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the park play evidence.")
    return none

def parkExtentStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.parkExtentKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete park extent survey.")
  match parkExtentResult f with
  | none => return some (.missing, "Complete the park extent record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the park extent evidence.")
    return none

def accessAlternateStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.accessAlternateKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete access alternate survey.")
  match accessAlternateResult f with
  | none => return some (.missing, "Complete the access alternate record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the access alternate evidence.")
    return none

def parkingSignStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.parkingSignKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete parking sign survey.")
  match parkingSignResult f with
  | none => return some (.missing, "Complete the parking sign record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the parking sign evidence.")
    return none

def exhaustFanStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.exhaustFanKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete exhaust fan survey.")
  match exhaustFanResult f with
  | none => return some (.missing, "Complete the exhaust fan record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the exhaust fan evidence.")
    return none

def houseAirStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.houseAirKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete house air survey.")
  match houseAirResult f with
  | none => return some (.missing, "Complete the house air record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the house air evidence.")
    return none

def wiringSupportStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.wiringSupportKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete wiring support survey.")
  match wiringSupportResult f with
  | none => return some (.missing, "Complete the wiring support record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the wiring support evidence.")
    return none

def egressVolumeStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.egressVolumeKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete egress volume survey.")
  match egressVolumeResult f with
  | none => return some (.missing, "Complete the egress volume record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the egress volume evidence.")
    return none

def egressWidthStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.egressWidthKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete egress width survey.")
  match egressWidthResult f with
  | none => return some (.missing, "Complete the egress width record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the egress width evidence.")
    return none

def occupantLoadStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.occupantLoadKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete occupant load survey.")
  match occupantLoadResult f with
  | none => return some (.missing, "Complete the occupant load record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the occupant load evidence.")
    return none

def occupancyStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.occupancyKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete occupancy survey.")
  match occupancyResult f with
  | none => return some (.missing, "Complete the occupancy record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the occupancy evidence.")
    return none

def egressProjectionStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.egressProjectionKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete egress projection survey.")
  match egressProjectionResult f with
  | none => return some (.missing, "Complete the egress projection record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the egress projection evidence.")
    return none

def simpleEnergyStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.simpleEnergyKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete simple energy survey.")
  match simpleEnergyResult f with
  | none => return some (.missing, "Complete the simple energy record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the simple energy evidence.")
    return none

def simpleHvacStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.simpleHvacKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete simple hvac survey.")
  match simpleHvacResult f with
  | none => return some (.missing, "Complete the simple hvac record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the simple hvac evidence.")
    return none

def simpleLightingStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.simpleLightingKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete simple lighting survey.")
  match simpleLightingResult f with
  | none => return some (.missing, "Complete the simple lighting record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the simple lighting evidence.")
    return none

def roomLightingStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.roomLightingKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete room lighting survey.")
  match roomLightingResult f with
  | none => return some (.missing, "Complete the room lighting record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the room lighting evidence.")
    return none

def exteriorLightingStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.exteriorLightingKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete exterior lighting survey.")
  match exteriorLightingResult f with
  | none => return some (.missing, "Complete the exterior lighting record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the exterior lighting evidence.")
    return none

def dryerLouverStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.dryerLouverKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete dryer louver survey.")
  match dryerLouverResult f with
  | none => return some (.missing, "Complete the dryer louver record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the dryer louver evidence.")
    return none

def stallHeadStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.stallHeadKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete stall head survey.")
  match stallHeadResult f with
  | none => return some (.missing, "Complete the stall head record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the stall head evidence.")
    return none

def serviceBarrierStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.serviceBarrierKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete service barrier survey.")
  match serviceBarrierResult f with
  | none => return some (.missing, "Complete the service barrier record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the service barrier evidence.")
    return none

def commercialAAVStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.commercialAAVKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete commercial a a v survey.")
  match commercialAAVResult f with
  | none => return some (.missing, "Complete the commercial a a v record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the commercial a a v evidence.")
    return none

def homeAAVStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.homeAAVKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete home a a v survey.")
  match homeAAVResult f with
  | none => return some (.missing, "Complete the home a a v record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the home a a v evidence.")
    return none

def smartStatStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.smartStatKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete smart stat survey.")
  match smartStatResult f with
  | none => return some (.missing, "Complete the smart stat record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the smart stat evidence.")
    return none

def grayMarkStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.grayMarkKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete gray mark survey.")
  match grayMarkResult f with
  | none => return some (.missing, "Complete the gray mark record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the gray mark evidence.")
    return none

def grayWaterStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.grayWaterKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete gray water survey.")
  match grayWaterResult f with
  | none => return some (.missing, "Complete the gray water record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the gray water evidence.")
    return none

def liftRoofStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.liftRoofKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete lift roof survey.")
  match liftRoofResult f with
  | none => return some (.missing, "Complete the lift roof record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the lift roof evidence.")
    return none

def boilerBankStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.boilerBankKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete boiler bank survey.")
  match boilerBankResult f with
  | none => return some (.missing, "Complete the boiler bank record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the boiler bank evidence.")
    return none

def liftRoomStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.liftRoomKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete lift room survey.")
  match liftRoomResult f with
  | none => return some (.missing, "Complete the lift room record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the lift room evidence.")
    return none

def homeLiftStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.homeLiftKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete home lift survey.")
  match homeLiftResult f with
  | none => return some (.missing, "Complete the home lift record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the home lift evidence.")
    return none

def dumbwaiterStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.dumbwaiterKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete dumbwaiter survey.")
  match dumbwaiterResult f with
  | none => return some (.missing, "Complete the dumbwaiter record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the dumbwaiter evidence.")
    return none

def liftRecallStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.liftRecallKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete lift recall survey.")
  match liftRecallResult f with
  | none => return some (.missing, "Complete the lift recall record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the lift recall evidence.")
    return none

def recallControlStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.recallControlKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete recall control survey.")
  match recallControlResult f with
  | none => return some (.missing, "Complete the recall control record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the recall control evidence.")
    return none

def vesselInstallStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.vesselInstallKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete vessel install survey.")
  match vesselInstallResult f with
  | none => return some (.missing, "Complete the vessel install record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the vessel install evidence.")
    return none

def pressureHistoryStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.pressureHistoryKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete pressure history survey.")
  match pressureHistoryResult f with
  | none => return some (.missing, "Complete the pressure history record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the pressure history evidence.")
    return none

def inspectionCycleStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.inspectionCycleKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete inspection cycle survey.")
  match inspectionCycleResult f with
  | none => return some (.missing, "Complete the inspection cycle record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the inspection cycle evidence.")
    return none

def pipeWorkStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.pipeWorkKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete pipe work survey.")
  match pipeWorkResult f with
  | none => return some (.missing, "Complete the pipe work record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the pipe work evidence.")
    return none

def ductlessDisconnectStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.ductlessDisconnectKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete ductless disconnect survey.")
  match ductlessDisconnectResult f with
  | none => return some (.missing, "Complete the ductless disconnect record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the ductless disconnect evidence.")
    return none

def panelProtectionStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.panelProtectionKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete panel protection survey.")
  match panelProtectionResult f with
  | none => return some (.missing, "Complete the panel protection record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the panel protection evidence.")
    return none

def outletProductStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.outletProductKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete outlet product survey.")
  match outletProductResult f with
  | none => return some (.missing, "Complete the outlet product record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the outlet product evidence.")
    return none

def pumpProtectionStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.pumpProtectionKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete pump protection survey.")
  match pumpProtectionResult f with
  | none => return some (.missing, "Complete the pump protection record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the pump protection evidence.")
    return none

def solarShutdownStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.solarShutdownCheck.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete solar shutdown survey.")
  match solarShutdownResult f with
  | none => return some (.missing, "Complete the solar shutdown record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the solar shutdown evidence.")
    return none

def motorProtectionStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.motorProtectionKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete motor protection survey.")
  match motorProtectionResult f with
  | none => return some (.missing, "Complete the motor protection record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the motor protection evidence.")
    return none

def hazardBondStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.hazardBondKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete hazard bond survey.")
  match hazardBondResult f with
  | none => return some (.missing, "Complete the hazard bond record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the hazard bond evidence.")
    return none

def conduitSealStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.conduitSealKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete conduit seal survey.")
  match conduitSealResult f with
  | none => return some (.missing, "Complete the conduit seal record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the conduit seal evidence.")
    return none

def dryerExhaustStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.dryerExhaustKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete dryer exhaust survey.")
  match dryerExhaustResult f with
  | none => return some (.missing, "Complete the dryer exhaust record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the dryer exhaust evidence.")
    return none

def exhaustOpeningStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.exhaustOpeningKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete exhaust opening survey.")
  match exhaustOpeningResult f with
  | none => return some (.missing, "Complete the exhaust opening record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the exhaust opening evidence.")
    return none

def cookingExhaustStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.cookingExhaustKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete cooking exhaust survey.")
  match cookingExhaustResult f with
  | none => return some (.missing, "Complete the cooking exhaust record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the cooking exhaust evidence.")
    return none

def ductInstallationStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.ductInstallationKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete duct installation survey.")
  match ductInstallationResult f with
  | none => return some (.missing, "Complete the duct installation record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the duct installation evidence.")
    return none

def buriedDuctStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.buriedDuctKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete buried duct survey.")
  match buriedDuctResult f with
  | none => return some (.missing, "Complete the buried duct record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the buried duct evidence.")
    return none

def cavityAirStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.cavityAirKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete cavity air survey.")
  match cavityAirResult f with
  | none => return some (.missing, "Complete the cavity air record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the cavity air evidence.")
    return none

def returnAirStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.returnAirKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete return air survey.")
  match returnAirResult f with
  | none => return some (.missing, "Complete the return air record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the return air evidence.")
    return none

def combustionAirStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.combustionAirKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete combustion air survey.")
  match combustionAirResult f with
  | none => return some (.missing, "Complete the combustion air record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the combustion air evidence.")
    return none

def ventEnclosureStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.ventEnclosureKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete vent enclosure survey.")
  match ventEnclosureResult f with
  | none => return some (.missing, "Complete the vent enclosure record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the vent enclosure evidence.")
    return none

def oilVentStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.oilVentKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete oil vent survey.")
  match oilVentResult f with
  | none => return some (.missing, "Complete the oil vent record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the oil vent evidence.")
    return none

def poweredEquipmentStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.poweredEquipmentKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete powered equipment survey.")
  match poweredEquipmentResult f with
  | none => return some (.missing, "Complete the powered equipment record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the powered equipment evidence.")
    return none

def stationaryGeneratorStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.stationaryGeneratorKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete stationary generator survey.")
  match stationaryGeneratorResult f with
  | none => return some (.missing, "Complete the stationary generator record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the stationary generator evidence.")
    return none

def kilnStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.kilnKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete kiln survey.")
  match kilnResult f with
  | none => return some (.missing, "Complete the kiln record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the kiln evidence.")
    return none

def commonVentStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.commonVentKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete common vent survey.")
  match commonVentResult f with
  | none => return some (.missing, "Complete the common vent record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the common vent evidence.")
    return none

def chimneyStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.chimneyKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete chimney survey.")
  match chimneyResult f with
  | none => return some (.missing, "Complete the chimney record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the chimney evidence.")
    return none

def hydronicStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.hydronicKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete hydronic survey.")
  match hydronicResult f with
  | none => return some (.missing, "Complete the hydronic record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the hydronic evidence.")
    return none

def oilStorageStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.oilStorageKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete oil storage survey.")
  match oilStorageResult f with
  | none => return some (.missing, "Complete the oil storage record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the oil storage evidence.")
    return none

def oilTankStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.oilTankKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete oil tank survey.")
  match oilTankResult f with
  | none => return some (.missing, "Complete the oil tank record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the oil tank evidence.")
    return none

def residentialHeaterStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.residentialHeaterKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete residential heater survey.")
  match residentialHeaterResult f with
  | none => return some (.missing, "Complete the residential heater record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the residential heater evidence.")
    return none

def solarLoopStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.solarLoopKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete solar loop survey.")
  match solarLoopResult f with
  | none => return some (.missing, "Complete the solar loop record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the solar loop evidence.")
    return none

def solarReadyStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.solarReadyKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete solar ready survey.")
  match solarReadyResult f with
  | none => return some (.missing, "Complete the solar ready record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the solar ready evidence.")
    return none

def pvLocationStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.pvLocationKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete pv location survey.")
  match pvLocationResult f with
  | none => return some (.missing, "Complete the pv location record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the pv location evidence.")
    return none

def pvPathStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.pvPathKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete pv path survey.")
  match pvPathResult f with
  | none => return some (.missing, "Complete the pv path record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the pv path evidence.")
    return none

def pvRoofStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.pvRoofKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete pv roof survey.")
  match pvRoofResult f with
  | none => return some (.missing, "Complete the pv roof record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the pv roof evidence.")
    return none

def gasRegulatorStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.gasRegulatorKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete gas regulator survey.")
  match gasRegulatorResult f with
  | none => return some (.missing, "Complete the gas regulator record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the gas regulator evidence.")
    return none

def gasHoldStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.gasHoldKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete gas hold survey.")
  match gasHoldResult f with
  | none => return some (.missing, "Complete the gas hold record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the gas hold evidence.")
    return none

def gasPipeStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.gasPipeKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete gas pipe survey.")
  match gasPipeResult f with
  | none => return some (.missing, "Complete the gas pipe record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the gas pipe evidence.")
    return none

def garageApplianceStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.garageApplianceKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete garage appliance survey.")
  match garageApplianceResult f with
  | none => return some (.missing, "Complete the garage appliance record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the garage appliance evidence.")
    return none

def gasMakeupStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.gasMakeupKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete gas makeup survey.")
  match gasMakeupResult f with
  | none => return some (.missing, "Complete the gas makeup record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the gas makeup evidence.")
    return none

def floodServiceStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.floodServiceKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete flood service survey.")
  match floodServiceResult f with
  | none => return some (.missing, "Complete the flood service record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the flood service evidence.")
    return none

def outdoorSupportStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.outdoorSupportKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete outdoor support survey.")
  match outdoorSupportResult f with
  | none => return some (.missing, "Complete the outdoor support record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the outdoor support evidence.")
    return none

def heatPumpDrainStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.heatPumpDrainKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete heat pump water heater drain survey.")
  match heatPumpDrainResult f with
  | none => return some (.missing, "Complete the heat pump water heater drain record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the heat pump water heater drain evidence.")
    return none

def rooftopReplacementStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.rooftopReplacementKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete rooftop replacement survey.")
  match rooftopReplacementResult f with
  | none => return some (.missing, "Complete the rooftop replacement record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the rooftop replacement evidence.")
    return none

def thermalProductStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.thermalProductKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete fenestration product survey.")
  match thermalProductResult f with
  | none => return some (.missing, "Complete the fenestration product record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the fenestration product evidence.")
    return none

def plumbingSafetyStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.plumbingSafetyKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete plumbing installation survey.")
  match plumbingSafetyResult f with
  | none => return some (.missing, "Complete the plumbing installation record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the plumbing installation evidence.")
    return none

def receptacleStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.receptacleKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete receptacle survey.")
  match receptacleResult f with
  | none => return some (.missing, "Complete the receptacle record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the receptacle evidence.")
    return none

def legacyWiringStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.legacyWiringKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete wiring survey.")
  match legacyWiringResult f with
  | none => return some (.missing, "Complete the wiring record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the wiring evidence.")
    return none

def manufacturedDuctStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.manufacturedDuctKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete underfloor duct survey.")
  match manufacturedDuctResult f with
  | none => return some (.missing, "Complete the underfloor duct record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the underfloor duct evidence.")
    return none

def homeLightStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.homeLightKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete residential lighting inventory.")
  match homeLightResult f with
  | none => return some (.missing, "Complete the home lighting record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the residential lighting evidence.")
    return none

def heatMeasureStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.heatMeasureKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete equipment inventory.")
  match heatMeasureResult f with
  | none => return some (.missing, "Complete the equipment efficiency record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the equipment rating evidence.")
    return none

def showerStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.showerKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete shower inventory.")
  match showerResult f with
  | none => return some (.missing, "Complete the fitting or receptor record for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the shower evidence.")
    return none

def energyFormStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.energyFormKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete energy form inventory.")
  match energyFormResult f with
  | none => return some (.missing, "Complete the equipment, system and review evidence for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the energy form evidence.")
    return none

def energyProjectStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.energyProjectKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete energy project inventory.")
  match energyProjectResult f with
  | none => return some (.missing, "Complete the equipment, system and review evidence for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the energy project evidence.")
    return none

def lightingStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.lightingKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete lighting inventory.")
  match lightingResult f with
  | none => return some (.missing, "Complete the equipment, system and review evidence for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the lighting evidence.")
    return none

def energySystemStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.energySystemKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete energy system inventory.")
  match energySystemResult f with
  | none => return some (.missing, "Complete the equipment, system and review evidence for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the energy system evidence.")
    return none

def energyHVACStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.energyHVACKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete HVAC inventory.")
  match energyHVACResult f with
  | none => return some (.missing, "Complete the equipment, system and review evidence for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the HVAC evidence.")
    return none

def garageStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.garageKind.isNone then return none
  if f.coverageConfirmed != some true then
    return some (.missing, "Verify the complete garage section inventory.")
  match garageResult f with
  | none => return some (.missing, "Complete the section, fan, control and test evidence for this check.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the ventilation evidence.")
    return none

def repairStop (f : Facts) : Option (Stop × String) := Id.run do
  if !f.rule.repairCheck then return none
  let some r := f.repairReview | return some (.missing, "Identify the structural review.")
  if f.coverageConfirmed != some true || r.recordConfirmed != some true ||
      r.basisConfirmed != some true || !r.recordRef.any (fun s => !s.trimAscii.isEmpty) then
    return some (.missing, "Verify the engineer's record, scope and load basis.")
  match repairResult f with
  | none => return some (.missing, "Complete the damage, force, snow and load path evidence for this branch.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the structural evidence.")
    return none

def interfaceStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.interfaceKind.isNone then return none
  let some r := f.interfaceReview | return some (.missing, "Identify the specialty review.")
  if f.coverageConfirmed != some true || r.recordConfirmed != some true ||
      !r.recordRef.any (fun s => !s.trimAscii.isEmpty) then
    return some (.missing, "Verify the specialty evidence and complete inventory.")
  match interfaceResult f with
  | none => return some (.missing, "Complete the scope, edition and applicable specialty evidence.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the specialty evidence.")
    return none

def accessReviewStop (f : Facts) : Option (Stop × String) := Id.run do
  if !f.rule.serviceAccess then return none
  if f.rule == .homeRemoval || f.rule == .homeAtticPower || f.rule == .homeUnderfloorPower then
    if f.newStructure.isNone || f.directAccessException.isNone || f.applianceLocation.isNone then
      return some (.missing, "Verify construction status, appliance location and direct service eligibility.")
    if f.newStructure != some true || f.directAccessException != some false then
      return some (.review, "Review existing construction or direct service through the opening separately.")
    if (f.rule == .homeAtticPower && f.applianceLocation != some "attic") ||
        (f.rule == .homeUnderfloorPower && f.applianceLocation != some "underfloor") then
      return some (.review, "Match the appliance location to the residential electrical check.")
  let some r := f.accessReview | return some (.missing, "Supply the service access record.")
  if f.coverageConfirmed != some true || r.recordConfirmed != some true ||
      !r.recordRef.any (fun s => !s.trimAscii.isEmpty) then
    return some (.missing, "Confirm the access record and complete evidence inventory.")
  match accessResult f with
  | none => return some (.missing, "Complete the applicable access plans, route survey or device inventory.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the access determination derived from the record.")
    return none

def installationStop (f : Facts) : Option (Stop × String) := Id.run do
  if !f.rule.installationCheck then return none
  let some r := f.installationReview | return some (.missing, "Supply the installation review.")
  if f.coverageConfirmed != some true || r.recordConfirmed != some true ||
      !r.recordRef.any (fun s => !s.trimAscii.isEmpty) then
    return some (.missing, "Verify the installation record and survey coverage.")
  if f.rule == .combustibleGap then
    if r.heatProducing == some false then return some (.outside, "No heat source in this installation.")
    let some c := r.clearance | return some (.missing, "Supply the combustible object survey.")
    if r.heatProducing.isNone || c.reduction.isNone || c.sameBasis.isNone ||
        c.unrestrictedMotion != some true || c.inventoryConfirmed != some true then
      return some (.missing, "Verify heat production, all projections, full motion and the clearance basis.")
    if c.reduction == some true || c.sameBasis != some true then
      return some (.review, "Review reductions and noncomparable requirements separately.")
    if c.minimum.isNone || c.errorUm.isNone || !c.gaps.any (fun gs => !gs.isEmpty) then
      return some (.missing, "Document all applicable minima, measured distances and error.")
    if (installationFacts f).measured.isNone then
      return some (.review, "Resolve measurement uncertainty or establish the reachable extent of moving objects.")
  else
    match installationResult f with
    | none => return some (.missing, "Complete the applicable installation and exception records.")
    | some (.outside reason) => return some (.outside, reason)
    | some (.review reason) => return some (.review, reason)
    | some _ => pure ()
  let derived := installationFacts f
  if derived.measured != f.measured || derived.uncertainty != f.uncertainty then
    return some (.review, "Use the comparison derived from the installation record.")
  return none

def locationStop (f : Facts) : Option (Stop × String) := Id.run do
  if !f.rule.locationCheck then return none
  let some r := f.locationReview | return some (.missing, "Supply the mechanical location review.")
  if f.coverageConfirmed != some true || r.recordConfirmed != some true ||
      !r.recordRef.any (fun s => !s.trimAscii.isEmpty) then
    return some (.missing, "Confirm the record and complete inventory of locations.")
  match locationResult f with
  | none => return some (.missing, "Complete the room survey and applicable location or exception evidence.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the location result derived from the survey.")
    return none

def structureStop (f : Facts) : Option (Stop × String) := Id.run do
  if !f.rule.structureCheck then return none
  let some r := f.structureReview | return some (.missing, "Supply a structural review.")
  if f.coverageConfirmed != some true || r.recordConfirmed != some true ||
      !r.recordRef.any (fun s => !s.trimAscii.isEmpty) then
    return some (.missing, "Confirm the member, record and complete inventory.")
  let some op := r.operation | return some (.missing, "Classify the mechanical alteration.")
  let some framing := r.framing | return some (.missing, "Classify the host.")
  let some truss := r.truss | return some (.missing, "Confirm whether this is a truss member or component.")
  if !["cut", "notch", "bore", "splice", "other", "replacement", "none"].contains op ||
     !["assembly", "wood", "composite", "glulam", "iJoist", "coldStructural",
       "coldNonstructural", "steel", "other"].contains framing then
    return some (.review, "Review the framing and alteration classification.")
  if (truss && ["assembly", "coldNonstructural"].contains framing) ||
      (framing == "other" && r.cutting) ||
      (!r.cutting && r.openings.any (fun os => !os.isEmpty)) then
    return some (.review, "Resolve an unsupported or inconsistent structural classification.")
  match structureResult f with
  | none => return some (.missing, "Complete the applicable structural evidence and engineering review.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the recorded structural determination.")
    return none

def equipmentReviewStop (f : Facts) : Option (Stop × String) := Id.run do
  if !f.rule.equipmentCheck then return none
  let some r := f.equipmentReview | return some (.missing, "Supply the equipment review.")
  if f.coverageConfirmed != some true || r.recordConfirmed != some true ||
      !r.recordRef.any (fun ref => !ref.trimAscii.isEmpty) then
    return some (.missing, "Verify the scope, coverage and reference of the equipment record.")
  match equipmentResult f with
  | none => return some (.missing, "Supply the required inspection findings, classifications or measurements.")
  | some (.outside reason) => return some (.outside, reason)
  | some (.review reason) => return some (.review, reason)
  | some result =>
    if result.value != f.measured || f.uncertainty != some 0 then
      return some (.review, "Use the determination derived from the equipment record.")
    return none

def recordStop (f : Facts) : Option (Stop × String) := Id.run do
  if !f.rule.recordCheck then return none
  let some r := f.mechanicalRecord | return some (.missing, "Supply a verified installation or test record.")
  if f.coverageConfirmed != some true || r.correctionConfirmed != some true ||
      !r.recordRef.any (fun ref => !ref.trimAscii.isEmpty) then
    return some (.missing, "Verify record coverage, the Oregon correction and the private record reference.")
  if f.rule == .hoodSuppression then
    if r.typeI.isNone then return some (.missing, "Verify the hood classification.")
    if r.typeI != some true then return some (.outside, "This check covers only Type I hoods.")
    if r.installed == some false && (r.automatic == some true || r.approved == some true ||
        r.buildingCodeVerified == some true) then
      return some (.review, "Resolve inconsistent evidence about the missing system.")
  else
    if r.lpGas.isNone then return some (.missing, "Identify the fuel in the verified record.")
    match MechanicalRecord.authority r with
    | .missing => return some (.missing, "Confirm the first-stage regulator and the LP-gas segment covered by this record.")
    | .fire => return some (.outside, "Refer this segment through the first-stage regulator to the fire authority under BCD 93-79.")
    | .unresolved => return some (.review, "Reconcile the fuel and delivery boundary. Separate mixed segments for jurisdiction review.")
    | .mechanical => pure ()
    if r.nfpa54.isNone then
      return some (.missing, "Identify whether the alternative testing path was used.")
    if r.nfpa54 == some true then
      if r.lpGas == some true then
        return some (.outside, "Verify the documented LP-gas NFPA 54 alternative independently.")
      return some (.review, "The identified alternative is outside this fuel classification.")
    if f.unitBasis.isNone || r.welded.isNone then
      return some (.missing, "Identify the recorded pressure basis and welded construction.")
    if f.unitBasis != some "US" then
      return some (.review, "Only the customary gauge-pressure basis has been modeled.")
    let some band := MechanicalRecord.service r | return some (.missing, "Verify service pressure and its uncertainty.")
    if band == .unresolved then
      return some (.review, "The service pressure interval includes the unresolved 14 inch water column boundary.")
    if f.rule == .gasTestDrop && band != .low then
      return some (.outside, "This separate observation check covers the lower service pressure clause only.")
  if f.measured.isNone || f.uncertainty.isNone then
    return some (.missing, "Supply the complete verified determination or recorded measurement and error.")
  let actual := recordFacts f
  if f.measured != actual.measured || f.uncertainty != actual.uncertainty then
    return some (.review, "Resolve the conflict with the verified record.")
  return none

def hydrogenStop (f : Facts) : Option (Stop × String) := Id.run do
  if !f.rule.hydrogenCheck then return none
  let some h := f.hydrogen | return some (.missing, "Supply the hydrogen installation survey.")
  if f.coverageConfirmed != some true || h.method.isNone || h.operation.isNone || h.facility.isNone then
    return some (.missing, "Confirm the complete installation, facility, operation and ventilation method.")
  if !h.facility.any (["public", "private", "repair", "fuel", "parking", "communicating"].contains ·) ||
      !h.operation.any (["generation", "refueling", "both"].contains ·) ||
      !h.method.any (["natural", "mechanical", "engineered"].contains ·) then
    return some (.review, "Resolve the facility, hydrogen operation and ventilation branch.")
  if f.rule == .h2Engineered then
    if h.method != some "engineered" then return some (.outside, "A different ventilation method was selected.")
    if !Hydrogen.documented h.approvalRef then
      return some (.missing, "Identify the engineered system approval determination.")
  else
    if h.method == some "engineered" || (h.method == some "mechanical" && f.rule != .h2Ignition) then
      return some (.outside, "Review the selected ventilation alternative separately.")
    if f.unitBasis.isNone then return some (.missing, "Select the published measurement basis.")
    if f.unitBasis != some "SI" && f.unitBasis != some "US" then
      return some (.review, "Resolve the published measurement basis.")
  if f.rule == .h2Output && h.operation == some "refueling" then
    return some (.outside, "The survey identifies no hydrogen generation.")
  if f.rule == .h2Floor || f.rule == .h2Output then
    if !h.floorUm2.any (fun a => a > h.floorErrorUm2.getD a) then
      return some (.missing, "Establish a positive floor area and bound its uncertainty.")
  if f.rule == .h2Output && (!Hydrogen.documented h.ratingsRef ||
      !h.ratings.any (fun xs => !xs.isEmpty && xs.all (· > 0))) then
    return some (.missing, "Document every generator nameplate rating in the selected units.")
  if f.rule == .h2FreeArea && !h.volumeUm3.any (fun v => v > h.volumeErrorUm3.getD v) then
    return some (.missing, "Establish the full positive garage volume and its uncertainty.")
  if f.rule == .h2Ignition then
    let some datum := Hydrogen.ignitionDatum h | return some (.missing, "Verify ceiling or outlet elevations.")
    let setback := if h.method == some "natural" then Hydrogen.band (f.unitBasis == some "SI") else 0
    if datum ≤ setback then return some (.review, "Review the available elevation and reference datum.")
    if h.method == some "natural" then
      if let some m := h.ignitionTopsUm.bind List.max? then
        if let some e := h.ignitionErrorUm then
          if m + e + setback ≥ datum && m + setback ≤ datum + e then
            return some (.review, "Resolve the ceiling separation boundary before evaluating ignition sources.")
  if f.measured.isNone || f.uncertainty.isNone then
    return some (.missing, "Supply the complete measurements, classifications and error bounds for this check.")
  let actual := hydrogenFacts f
  if f.measured != actual.measured || f.uncertainty != actual.uncertainty then
    return some (.review, "Use the values derived from the hydrogen survey.")
  return none

def guardStop (f : Facts) : Option (Stop × String) := Id.run do
  if !f.rule.guardCheck then return none
  let some g := f.edgeGuard | return some (.missing, "Supply an edge and guard survey.")
  if g.kind.isNone || g.work.isNone || g.anchorage.isNone then
    return some (.missing, "Classify the subject, work and fall protection.")
  if !g.kind.any (["hatch", "service"].contains ·) then
    return some (.review, "Resolve the roof hatch or service component classification.")
  if g.work != some "ordinary" && !(g.kind == some "service" && g.work == some "lawfulExisting") then
    return some (.review, "Resolve the work type and prior lawful installation.")
  if g.anchorage == some true || g.work == some "lawfulExisting" then
    if !g.exceptionRef.any (fun r => !r.trimAscii.isEmpty) then
      return some (.missing, "Document the anchorage or lawful existing equipment exception.")
    return some (.outside, "A documented anchorage or existing equipment exception excludes this guard branch.")
  if g.edgeConfirmed != some true || f.coverageConfirmed != some true then
    return some (.missing, "Verify the open edge, adjacent walking surface and drop survey.")
  match g.distanceUm, g.distanceErrorUm, g.dropUm, g.dropErrorUm with
  | some x, some dx, some z, some dz =>
    match Guard.trigger x dx z dz with
    | .outside => return some (.outside, "The surveyed distance or drop is outside the guard trigger.")
    | .review => return some (.review, "Resolve the proximity boundary or drop uncertainty.")
    | .applies => pure ()
  | _, _, _, _ => return some (.missing, "Measure the setback and drop with separate error bounds.")
  if g.guardConfirmed != some true || g.present.isNone then
    return some (.missing, "Verify guard presence and continuity against a complete survey.")
  if f.rule != .guardPresent then
    if g.present != some true then
      return some (.missing, "No guard is documented at this edge. Review the presence finding first.")
    if f.unitBasis.isNone || g.errorUm.isNone then
      return some (.missing, "Supply the measurement basis and guard uncertainty.")
    if f.unitBasis != some "SI" && f.unitBasis != some "US" then
      return some (.review, "Resolve guard measurement units.")
    if f.rule == .guardEnds && !g.endsUm.any (fun xs => xs.length == 2) then
      return some (.missing, "Measure beyond both ends of the component parallel to this edge.")
    if f.rule == .guardGap && !(g.openingsUm.any (fun xs => !xs.isEmpty)) then
      return some (.missing, "Verify all clear apertures including the opening below the first rail.")
  if f.measured.isNone || f.uncertainty.isNone then
    return some (.missing, "Supply dimensions for the verified guard.")
  let computed := guardFacts f
  if f.measured != computed.measured || f.uncertainty != computed.uncertainty then
    return some (.review, "Use the dimensions derived from the edge survey.")
  return none

def pitStop (f : Facts) : Option (Stop × String) := Id.run do
  if !f.rule.pitCheck then return none
  let some p := f.pit | return some (.missing, "Supply a documented appliance pit survey.")
  if f.coverageConfirmed != some true then
    return some (.missing, "Confirm the pit extent and survey coverage.")
  if f.rule == .pitSafeguards then
    if p.protections.isNone || (p.floodApproved == some true &&
        !p.approvalRef.any (fun r => !r.trimAscii.isEmpty)) then
      return some (.missing, "Verify soil separation and flood protection including the approval reference.")
  else
    if f.unitBasis.isNone || p.errorUm.isNone then
      return some (.missing, "Supply the unit basis and uncertainty for the pit measurements.")
    if f.unitBasis != some "SI" && f.unitBasis != some "US" then
      return some (.review, "Resolve the pit measurement basis.")
    if f.rule == .pitSides || f.rule == .pitControl then
      if !p.perimeterUm.any (fun xs => xs.length == 4) then
        return some (.missing, "Measure all four sides of the rectangular excavation.")
      if f.rule == .pitControl && p.control.isNone then
        return some (.missing, "Identify the verified appliance control face.")
    if f.rule == .pitLining then
      let some d := p.depthUm | return some (.missing, "Verify pit depth below adjoining grade.")
      let some e := p.gradeErrorUm | return some (.missing, "Verify the grade and floor datum uncertainty.")
      match Access.lining (f.unitBasis == some "SI") d e with
      | .outside => return some (.outside, "Pit depth does not exceed the lining trigger.")
      | .review => return some (.review, "Pit depth uncertainty crosses the lining trigger.")
      | .required =>
        if !p.rimUm.any (fun xs => xs.length == 4) || p.liningVerified != some true then
          return some (.missing, "Verify all four lining tops, concrete or masonry and lateral capacity.")
  let derived := pitFacts f
  if f.measured.isNone || f.uncertainty.isNone then
    return some (.missing, "Supply the complete pit measurement.")
  if f.measured != derived.measured || f.uncertainty != derived.uncertainty then
    return some (.review, "Use the values derived from the pit survey.")
  return none

def elevationStop (f : Facts) : Option (Stop × String) := Id.run do
  if !f.rule.elevation then return none
  let some m := f.mounting | return some (.missing, "Supply the installation survey.")
  if f.unitBasis.isNone || m.kind.isNone then
    return some (.missing, "Confirm installation type and unit basis.")
  if f.unitBasis != some "US" && f.unitBasis != some "SI" then
    return some (.review, "Review the selected unit system.")
  if f.rule == .ignitionHeight then
    if !m.kind.any (["hazardous", "public", "private", "repair", "fuel", "parking", "communicating"].contains ·) then
      return some (.review, "Classify the hazard or garage connection and dwelling boundaries.")
    if m.vaporResistantListing.isNone then
      return some (.missing, "Verify the appliance listing for ignition resistance.")
    if m.vaporResistantListing == some true then
      return some (.outside, "Documented vapor-resistant listing excludes this ignition elevation check.")
    if m.sourcesConfirmed != some true then
      return some (.missing, "Identify the lowest point across all ignition sources.")
  else if f.rule == .garageHeight then
    if !m.kind.any (["public", "private"].contains ·) then
      return some (.review, "Confirm which garage or vehicle-area branch applies.")
    if m.impactException.isNone then
      return some (.missing, "Resolve any impact protection exception.")
    if m.impactException == some true then
      return some (.review, "Verify impact protection, ignition compliance and Figure 304.6 together.")
    if m.kind == some "public" && m.vehicleBelow.isNone then
      return some (.missing, "Determine whether vehicles can pass under this appliance.")
    if vehicleOverhead f m then
      if m.doorsConfirmed != some true || m.doorErrorUm.isNone ||
          !m.doorHeightsUm.any (fun ds => !ds.isEmpty && ds.all (· > 0)) then
        return some (.missing, "Verify every vehicle opening height and the survey error.")
      if m.instructionsConfirmed != some true || m.manufacturerMinimumUm.isNone then
        return some (.missing, "Verify manufacturer clearance relative to the floor.")
  else
    if !m.kind.any (["pad", "suspended"].contains ·) then
      return some (.review, "Determine whether the appliance is supported or suspended at grade.")
    if m.supportConfirmed != some true || m.instructionsConfirmed != some true then
      return some (.missing, "Verify the support arrangement against the installation instructions.")
    if m.kind == some "pad" && (f.levelConfirmed != some true || m.materialConfirmed != some true) then
      return some (.missing, "Verify a level pad and concrete or other approved material.")
  if m.datumConfirmed != some true || f.coverageConfirmed != some true ||
      m.gapUm.isNone || m.gapErrorUm.isNone then
    return some (.missing, "Verify the entire installation and the floor or adjoining grade datum.")
  let computed := elevationFacts f
  if f.measured != computed.measured || f.uncertainty != computed.uncertainty then
    return some (.review, "Use the clearance and combined uncertainty from the survey.")
  return none

def homeAccessStop (f : Facts) : Option (Stop × String) := Id.run do
  if !f.rule.homeAccess then return none
  if f.applianceLocation.isNone || f.newStructure.isNone then
    return some (.missing, "Establish residential location and new construction status.")
  if f.newStructure != some true then
    return some (.review, "Review the existing structure opening exception and replacement path.")
  if !f.applianceLocation.any (fun loc => loc == "attic" || loc == "underfloor") then
    return some (.review, "Only attic and underfloor access are covered.")
  if f.rule.accessBase.applianceOpening && f.applianceLocation == some "underfloor" &&
      f.roughFrameConfirmed != some true then
    return some (.missing, "Verify the rough frame dimensions separately from the finished opening.")
  if f.directAccessException == some true && f.applianceLocation == some "underfloor" &&
      !f.rule.accessBase.applianceOpening && f.accessOpen != some true then
    return some (.missing, "Confirm level service space with the access open.")
  return none

def serviceStop (f : Facts) : Option (Stop × String) := Id.run do
  if f.rule.accessBase != .applianceService then return none
  let some loc := f.applianceLocation | return some (.missing, "Identify the control, attic or underfloor survey.")
  if !["control", "attic", "underfloor"].contains loc then
    return some (.review, "Identify the applicable service-space branch.")
  if loc != "control" && f.directAccessException.isNone then
    return some (.missing, "Verify service and removal through the access opening.")
  if f.directAccessException == some true then
    if loc == "attic" then
      return some (.outside, "Attic service-through-opening exception established. Check general access separately.")
    if loc == "control" then
      return some (.review, "Resolve the general control-side obligation separately from any passage exception.")
    if f.accessOpen != some true then
      return some (.missing, "Verify the service footprint with underfloor access open.")
  if f.levelConfirmed != some true || f.serviceSideConfirmed != some true ||
      f.footprintConfirmed != some true || f.coverageConfirmed != some true then
    return some (.missing, "Verify the level floor, service point and complete working volume.")
  if !(f.serviceRects.any (fun rs => !rs.isEmpty)) || f.profileErrorUm.isNone then
    return some (.missing, "Supply paired clear widths and depths with their common uncertainty bound.")
  if f.measured != (serviceFacts f).measured || f.uncertainty != f.profileErrorUm then
    return some (.review, "Use the common footprint derived from paired measurements.")
  return none

def routeStop (f : Facts) : Option (Stop × String) :=
  if !f.rule.accessCheck then none
  else if f.applianceLocation.isNone || f.unitBasis.isNone then
    some (.missing, "Identify room, attic or underfloor location and the published unit basis.")
  else if !f.applianceLocation.any (fun x => x == "room" || x == "attic" || x == "underfloor") ||
      !f.unitBasis.any (fun u => u == "US" || u == "SI") then
    some (.review, "Unsupported appliance location or unit basis.")
  else
    let room := f.applianceLocation == some "room"
    if f.rule.accessBase.applianceOpening then
      if room then some (.review, "Use the separate appliance room door requirements.") else none
    else if (f.rule.accessBase == .atticFloorWidth && f.applianceLocation != some "attic") ||
        (f.rule.accessBase == .underfloorLining && f.applianceLocation != some "underfloor") then
      some (.review, "Confirm location for this floor or lining check.")
    else if !room && f.directAccessException.isNone then
      some (.missing, "Resolve the service-through-opening exception, including the underfloor service space.")
    else if f.directAccessException == some true then
      if room then some (.review, "Check the separate dwelling-unit exception.")
      else some (.outside, "Passage exception established. Check the opening and remaining service obligations.")
    else if f.coverageConfirmed != some true then
      some (.missing, "Confirm the entire access route and its end points.")
    else if f.rule.accessBase == .underfloorLining then
      match f.gradeDepthUm, f.gradeErrorUm with
      | some d, some e =>
        match Access.lining (f.unitBasis == some "SI") d e with
        | .required => none
        | .outside => some (.outside, "Neither passage nor service space exceeds the grade trigger.")
        | .review => some (.review, "Grade uncertainty crosses the lining trigger.")
      | _, _ => some (.missing, "Verify adjoining grade and maximum depth of passage and service space.")
    else if f.rule.accessBase == .applianceRouteLength then
      if room then some (.outside, "This passage length rule does not cover appliance rooms.")
      else if f.clearWidthUm.isNone || f.clearHeightUm.isNone || f.profileErrorUm.isNone then
        some (.missing, "Provide the clear passage profile and its uncertainty.")
      else match routeClass f with
        | .unlimited => some (.outside, "Underfloor exception 2 removes the length cap only.")
        | .review =>
          if f.measured.getD 0 + f.uncertainty.getD 0 ≤ 6096000 then none
          else if f.rule.homeAccess then some (.review, "Resolve the full passage width and height for the longer route.")
          else some (.review, "Resolve the tall-passage exception, including conflicting underfloor height units.")
        | _ => none
    else if f.rule.accessBase == .applianceRouteWidth && !f.surveyHeightUm.any (· ≥ Access.height room) then
      some (.missing, "Verify the full passage height in the width survey.")
    else if f.rule.accessBase == .applianceRouteHeight &&
        !f.surveyWidthUm.any (· ≥ Access.width room (f.unitBasis == some "SI")) then
      some (.missing, "Verify the full passage width in the height survey.")
    else none

/-- Exceeding the trigger requires engineering review. It does not show
    that a strengthened element is inadequate. -/
def gravityStop (f : Facts) : Option (Stop × String) :=
  if f.rule != Rule.gravityLoad then none
  else if f.alterationSection.isNone || f.loadBasisConfirmed != some true then
    some (.missing, "Confirm the alteration provision and comparable design load calculations.")
  else if (gravitySection f).isNone then some (.review, "Unsupported alteration provision.")
  else match f.existingLoadN, f.existingErrorN, f.measured, f.uncertainty with
    | some b, some eb, some p, some ep =>
      if b ≤ eb || p ≤ ep then some (.review, "Confirm positive gravity loads throughout both intervals.")
      else if p + ep ≤ gravityLimit (b - eb) then none
      else if gravityLimit (b + eb) + ep < p then
        some (.review, "The increase exceeds 5% throughout both load intervals. Verify the design for the applicable new-structure loads.")
      else some (.review, "The load intervals straddle the 5% trigger. Resolve both load estimates.")
    | _, _, _, _ => some (.missing, "Supply both gravity loads and their uncertainties in newtons.")

def elevatorStop (f : Facts) : Option (Stop × String) :=
  if f.rule == Rule.elevatorDrains then
    if f.elevatorSpace.isNone || f.drainInventoryConfirmed != some true || f.footprintConfirmed != some true then
      some (.missing, "Verify the equipment space boundaries, use and complete drain inventory.")
    else if !f.elevatorSpace.any (["machineRoom", "machinerySpace", "controlRoom", "controlSpace"].contains ·) then
      some (.review, "Check the drainage rules for this space separately.")
    else if f.uncertainty != some 0 then some (.missing, "Resolve the drain count before comparison.")
    else none
  else if f.rule == Rule.elevatorPath || f.rule == Rule.elevatorAccess then
    if f.unitBasis.isNone || !f.componentRef.any (fun ref => !ref.trimAscii.isEmpty) ||
        f.maintenanceConfirmed != some true || f.footprintConfirmed != some true then
      some (.missing, "Verify the component, path or access direction, full surveyed extent and units.")
    else if !f.unitBasis.any (["US", "SI"].contains ·) then some (.review, "Verify the selected units.")
    else none
  else none

def boilerStop (f : Facts) : Option (Stop × String) :=
  if !f.rule.boilerCheck then none
  else if f.heatingBoiler == some false then some (.outside, "Verify the separate equipment classification.")
  else if f.heatingBoiler.isNone || f.boilerAboveThreshold.isNone || f.boilerBattery.isNone || f.boilerManhole.isNone ||
      f.boilerClearanceBasis.isNone || f.unitBasis.isNone then
    some (.missing, "Confirm the heating boiler rating, battery, manholes and applicable clearance basis.")
  else if f.boilerBattery == some true || f.boilerManhole == some true then
    some (.review, "Review battery spacing and manhole access under the applicable branch.")
  else if f.boilerAboveThreshold != some true || f.boilerClearanceBasis != some "standard" then
    some (.review, "Verify the manufacturer option, rating and any jurisdictional acceptance.")
  else if !f.unitBasis.any (["US","SI"].contains ·) then
    some (.review, "Confirm the published unit basis.")
  else if f.systemsClassified != some true || f.footprintConfirmed != some true then
    some (.missing, "Verify the boiler envelope and classify surrounding structures and equipment.")
  else none

/-- Preserve first-stop priority while evaluating each discipline guard only once. -/
private def disciplineGuards : List (Facts → Option (Stop × String)) := [
  elevatorStop, boilerStop, adaStop, refrigerantStop,
  ductStop, residentialFanStop, climateStop, splitStop,
  pipeInsulationStop, rampStop, elevatorPitStop, adaDoorStop,
  fixtureSettingStop, liftDisconnectStop, liftPowerStop, energyRatingStop,
  fenestrationStop, supplementalHeatStop, airBarrierStop, simulationStop,
  envelopeOpeningsStop, insulationStop, fixtureEfficiencyStop, roomAccessoryStop,
  accessibleToiletStop, accessibleBasinStop, accessibleUrinalStop, accessibleShowerStop,
  r3ExpansionStop, accessScopeStop, structuralErrataStop, alternativeApprovalStop,
  tanklessStop, wetVentStop, vesselStop, fireAlarmStop,
  faultCurrentStop, measurePackageStop, zoneControlStop, energySummaryStop,
  fireTurnStop, doorDefaultStop, aerialStop, parkServiceStop,
  parkWalkStop, parkLightingStop, parkLotStop, accessTravelStop,
  parkPlayStop, parkExtentStop, accessAlternateStop, parkingSignStop,
  exhaustFanStop, houseAirStop, wiringSupportStop, egressVolumeStop,
  egressWidthStop, occupantLoadStop, occupancyStop, egressProjectionStop,
  simpleEnergyStop, simpleHvacStop, simpleLightingStop, roomLightingStop,
  exteriorLightingStop, dryerLouverStop, stallHeadStop, serviceBarrierStop, commercialAAVStop, homeAAVStop, smartStatStop, grayMarkStop, grayWaterStop, liftRoofStop, boilerBankStop, liftRoomStop, homeLiftStop, dumbwaiterStop, liftRecallStop, recallControlStop, vesselInstallStop, pressureHistoryStop, inspectionCycleStop, pipeWorkStop, ductlessDisconnectStop, panelProtectionStop, outletProductStop, pumpProtectionStop, solarShutdownStop, motorProtectionStop, hazardBondStop, conduitSealStop, dryerExhaustStop, exhaustOpeningStop, cookingExhaustStop, ductInstallationStop, buriedDuctStop, cavityAirStop, returnAirStop, combustionAirStop, ventEnclosureStop, oilVentStop, poweredEquipmentStop, stationaryGeneratorStop, kilnStop, commonVentStop, chimneyStop, hydronicStop, oilStorageStop, oilTankStop, residentialHeaterStop, solarLoopStop, solarReadyStop, pvLocationStop, pvPathStop, pvRoofStop, gasRegulatorStop, gasHoldStop, gasPipeStop, garageApplianceStop, gasMakeupStop, floodServiceStop, outdoorSupportStop, heatPumpDrainStop,
  rooftopReplacementStop, thermalProductStop, plumbingSafetyStop, receptacleStop,
  legacyWiringStop, manufacturedDuctStop, homeLightStop, heatMeasureStop,
  showerStop, energyFormStop, energyProjectStop, lightingStop,
  energySystemStop, energyHVACStop, garageStop, repairStop,
  interfaceStop, accessReviewStop, installationStop, locationStop,
  structureStop, equipmentReviewStop, recordStop, hydrogenStop,
  guardStop, pitStop, elevationStop, homeAccessStop,
  serviceStop, routeStop, specialSpaceStop, escapeStop,
  fireStop, loftStop, pipeStop, plateStop,
  cleanoutStop, passageStop, dedicatedStop, panelStop,
  electricalStop, openingStop
]

def preflight (f : Facts) : Option (Stop × String) :=
  let s := selectedSpec f
  if f.subject.trimAscii.isEmpty || !f.evidenceRef.any (fun e => !e.trimAscii.isEmpty) then
    some (.missing, "Identify the subject and evidence source.")
  else if f.edition.isNone || f.scopeConfirmed.isNone then
    some (.missing, "Establish the applicable edition and listed scope.")
  else if f.edition != some s.edition then
    some (.review, "Edition outside the supported branch.")
  else if f.scopeConfirmed == some false then
    some (.outside, "Confirmed outside this branch.")
  else if (parkingStop f).isSome then parkingStop f
  else if f.exceptionsCleared.isNone then
    some (.missing, "Check exceptions and alternate methods.")
  else if f.exceptionsCleared != some true then
    some (.review, "Possible exception or alternate method.")
  else if let some stop := disciplineGuards.findSome? (fun check => check f) then some stop
  else if f.rule == Rule.energyCredits && (f.useType.isNone || f.climateZone.isNone) then
    some (.missing, "Supply the building use and climate zone.")
  else if f.rule == Rule.energyCredits && (energySelection f).isNone then
    some (.review, "Unknown building use or climate zone.")
  else if f.rule == .officeCredits &&
      (f.useType.any (· != "Office") || f.climateZone.any (· != "4C")) then
    some (.review, "Conflicting office branch classification.")
  else if f.coverageConfirmed != some true || f.unit.isNone then
    some (.missing, "Confirm evidence coverage and units.")
  else if f.unit != some s.unit then some (.review, "Unexpected units.")
  else if needsProbe f.rule && !f.probeUm.any (fun p => s.limit ≤ p) then
    some (.missing, "Probe does not establish the required clearance.")
  else if needsProbe f.rule && f.measured.any (fun m => m > f.probeUm.getD 0) then
    some (.review, "Measurement exceeds probe.")
  else none

def gate (f : Facts) : Option (Stop × String) :=
  match preflight f with
  | some stop => some stop
  | none => gravityStop f

def evaluate (f : Facts) : Status × String :=
  match gate f with
  | some (stop, reason) => (stop.status, reason)
  | none =>
    match f.measured, f.uncertainty with
    | some m, some e =>
      let s := selectedSpec f
      let result := compareInterval s.maximum s.limit m e
      (result, if result == requiresReview then "Uncertainty spans the threshold."
               else "Only the listed numerical condition was compared.")
    | _, _ => (missingEvidence, "Supply measurement and uncertainty.")

theorem met_requires_evidence (f : Facts) (h : (evaluate f).1 = conditionMet) :
    gate f = none ∧ ∃ m e, f.measured = some m ∧ f.uncertainty = some e ∧
      (if (selectedSpec f).maximum then m + e ≤ (selectedSpec f).limit
       else (selectedSpec f).limit + e ≤ m) := by
  unfold evaluate at h
  split at h
  · rename_i stop reason _
    cases stop <;> contradiction
  · rename_i hg
    refine ⟨hg, ?_⟩
    split at h
    · rename_i m e hm he
      refine ⟨m, e, hm, he, ?_⟩
      simp only [compareInterval] at h
      split at h <;> simp_all
      all_goals split at h <;> simp_all
    · contradiction

theorem failure_outside_interval (f : Facts) (h : (evaluate f).1 = conditionFailed) :
    gate f = none ∧ ∃ m e, f.measured = some m ∧ f.uncertainty = some e ∧
      (if (selectedSpec f).maximum then (selectedSpec f).limit + e < m
       else m + e < (selectedSpec f).limit) := by
  unfold evaluate at h
  split at h
  · rename_i stop reason _
    cases stop <;> contradiction
  · rename_i hg
    refine ⟨hg, ?_⟩
    split at h
    · rename_i m e hm he
      refine ⟨m, e, hm, he, ?_⟩
      simp only [compareInterval] at h
      split at h <;> simp_all
      all_goals split at h <;> simp_all
      all_goals split at h <;> simp_all
    · contradiction

theorem elevator_drain_pass_empty (f : Facts) (hr : f.rule = .elevatorDrains)
    (h : (evaluate f).1 = conditionMet) : f.measured = some 0 := by
  obtain ⟨_, count, e, hm, _, bound⟩ := met_requires_evidence f h
  unfold selectedSpec at bound
  rw [hr] at bound
  change count + e ≤ 0 at bound
  rw [hm, show count = 0 by omega]

/-- A trigger cannot by itself establish a structural violation. -/
theorem gravity_never_failed (f : Facts) (hr : f.rule = Rule.gravityLoad) :
    (evaluate f).1 ≠ conditionFailed := by
  intro failed
  obtain ⟨hg, p, ep, hp, he, h⟩ := failure_outside_interval f failed
  have hs : gravityStop f = none := by
    unfold gate at hg
    split at hg
    · contradiction
    · exact hg
  simp [gravityStop, hr, hp, he] at hs
  -- Specialize first so simplification does not expand the whole registry.
  unfold selectedSpec at h
  rw [hr] at h
  change gravityLimit (f.existingLoadN.getD 0 - f.existingErrorN.getD 0) + ep < p at h
  cases hb : f.existingLoadN <;> cases heb : f.existingErrorN <;>
    simp [hb, heb] at hs h
  all_goals repeat' split at hs
  all_goals first | contradiction | omega

theorem minimum_monotone (limit a b e : Nat) (hab : a ≤ b)
    (h : compareInterval false limit a e = conditionMet) :
    compareInterval false limit b e = conditionMet := by
  simp only [compareInterval, Bool.false_eq_true, ↓reduceIte] at *
  split at h
  · rw [ite_eq_left (by omega)]
  · split at h <;> contradiction

def escapeReason (cs : List Residential.Candidate) : String :=
  if cs.isEmpty then "The verified schedule contains no openings for this space."
  else if !cs.any (·.operable == some true) then "None of the scheduled openings can be operated."
  else if !cs.any (fun c => c.operable == some true && c.destination != some "other") then
    "No operable opening leads directly to an eligible outdoor destination."
  else "The operable openings with eligible destinations failed the separate opening criteria review."

def report (facts : Array Facts) : Except String Json := do
  if facts.isEmpty then throw "Supply at least one building check"
  let findings := facts.map fun f =>
    let f := serviceFacts (escapeFacts (fireFacts (loftFacts (passageFacts f))))
    let f := pipeFacts (equipmentFacts (electricalFacts (adaFacts (recordFacts f))))
    let f := interfaceFacts (accessFacts (installationFacts (locationFacts (structureFacts f))))
    let f := garageFacts (repairFacts (hydrogenFacts (guardFacts (pitFacts (elevationFacts f)))))
    let f := energyHVACFacts f
    let f := refrigerantFacts f
    let f := ductFacts f
    let f := residentialFanFacts f
    let f := climateFacts f
    let f := splitFacts f
    let f := pipeInsulationFacts f
    let f := rampFacts f
    let f := elevatorPitFacts f
    let f := adaDoorFacts f
    let f := fixtureSettingFacts f
    let f := liftDisconnectFacts f
    let f := liftPowerFacts f
    let f := energyRatingFacts f
    let f := fenestrationFacts f
    let f := supplementalHeatFacts f
    let f := airBarrierFacts f
    let f := simulationFacts f
    let f := envelopeOpeningsFacts f
    let f := insulationFacts f
    let f := fixtureEfficiencyFacts f
    let f := roomAccessoryFacts f
    let f := accessibleToiletFacts f
    let f := accessibleBasinFacts f
    let f := accessibleUrinalFacts f
    let f := accessibleShowerFacts f
    let f := r3ExpansionFacts f
    let f := accessScopeFacts f
    let f := structuralErrataFacts f
    let f := alternativeApprovalFacts f
    let f := tanklessFacts f
    let f := wetVentFacts f
    let f := vesselFacts f
    let f := fireAlarmFacts f
    let f := faultCurrentFacts f
    let f := measurePackageFacts f
    let f := zoneControlFacts f
    let f := energySummaryFacts f
    let f := fireTurnFacts f
    let f := doorDefaultFacts f
    let f := aerialFacts f
    let f := parkServiceFacts f
    let f := parkWalkFacts f
    let f := parkLightingFacts f
    let f := parkLotFacts f
    let f := accessTravelFacts f
    let f := parkPlayFacts f
    let f := parkExtentFacts f
    let f := accessAlternateFacts f
    let f := parkingSignFacts f
    let f := exhaustFanFacts f
    let f := houseAirFacts f
    let f := wiringSupportFacts f
    let f := egressVolumeFacts f
    let f := egressWidthFacts f
    let f := occupantLoadFacts f
    let f := occupancyFacts f
    let f := egressProjectionFacts f
    let f := simpleEnergyFacts f
    let f := simpleHvacFacts f
    let f := simpleLightingFacts f
    let f := roomLightingFacts f
    let f := exteriorLightingFacts f
    let f := dryerLouverFacts f
    let f := stallHeadFacts f
    let f := serviceBarrierFacts f
    let f := commercialAAVFacts f
    let f := homeAAVFacts f
    let f := smartStatFacts f
    let f := grayMarkFacts f
    let f := grayWaterFacts f
    let f := liftRoofFacts f
    let f := boilerBankFacts f
    let f := liftRoomFacts f
    let f := homeLiftFacts f
    let f := dumbwaiterFacts f
    let f := liftRecallFacts f
    let f := recallControlFacts f
    let f := vesselInstallFacts f
    let f := pressureHistoryFacts f
    let f := inspectionCycleFacts f
    let f := pipeWorkFacts f
    let f := ductlessDisconnectFacts f
    let f := panelProtectionFacts f
    let f := outletProductFacts f
    let f := pumpProtectionFacts f
    let f := solarShutdownFacts f
    let f := motorProtectionFacts f
    let f := hazardBondFacts f
    let f := conduitSealFacts f
    let f := dryerExhaustFacts f
    let f := exhaustOpeningFacts f
    let f := cookingExhaustFacts f
    let f := ductInstallationFacts f
    let f := buriedDuctFacts f
    let f := cavityAirFacts f
    let f := returnAirFacts f
    let f := combustionAirFacts f
    let f := ventEnclosureFacts f
    let f := oilVentFacts f
    let f := poweredEquipmentFacts f
    let f := stationaryGeneratorFacts f
    let f := kilnFacts f
    let f := commonVentFacts f
    let f := chimneyFacts f
    let f := hydronicFacts f
    let f := oilStorageFacts f
    let f := oilTankFacts f
    let f := residentialHeaterFacts f
    let f := solarLoopFacts f
    let f := solarReadyFacts f
    let f := pvLocationFacts f
    let f := pvPathFacts f
    let f := pvRoofFacts f
    let f := gasRegulatorFacts f
    let f := gasHoldFacts f
    let f := gasPipeFacts f
    let f := garageApplianceFacts f
    let f := gasMakeupFacts f
    let f := floodServiceFacts f
    let f := outdoorSupportFacts f
    let f := heatPumpDrainFacts f
    let f := rooftopReplacementFacts f
    let f := thermalProductFacts f
    let f := plumbingSafetyFacts f
    let f := receptacleFacts f
    let f := legacyWiringFacts f
    let f := manufacturedDuctFacts f
    let f := homeLightFacts f
    let f := heatMeasureFacts f
    let f := showerFacts f
    let f := energyFormFacts f
    let f := energyProjectFacts f
    let f := lightingFacts f
    let f := energySystemFacts f
    let (status, reason) := evaluate f
    let reason := if f.rule.energySystemKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((energySystemResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.refrigerantKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((refrigerantResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.ductKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((ductResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.residentialFanKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((residentialFanResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.climateKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((climateResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.splitKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((splitResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.pipeInsulationKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((pipeInsulationResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.rampKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((rampResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.elevatorPitKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((elevatorPitResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.adaDoorKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((adaDoorResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.fixtureSettingKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((fixtureSettingResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.liftDisconnectKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((liftDisconnectResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.liftPowerKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((liftPowerResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.energyRatingKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((energyRatingResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.fenestrationKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((fenestrationResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.supplementalHeatKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((supplementalHeatResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.airBarrierKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((airBarrierResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.simulationKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((simulationResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.envelopeOpeningsKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((envelopeOpeningsResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.insulationKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((insulationResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.fixtureEfficiencyKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((fixtureEfficiencyResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.roomAccessoryKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((roomAccessoryResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.accessibleToiletKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((accessibleToiletResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.accessibleBasinKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((accessibleBasinResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.accessibleUrinalKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((accessibleUrinalResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.accessibleShowerKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((accessibleShowerResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.r3ExpansionKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((r3ExpansionResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.accessScopeKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((accessScopeResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.structuralErrataKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((structuralErrataResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.alternativeApprovalKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((alternativeApprovalResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.tanklessKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((tanklessResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.wetVentKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((wetVentResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.vesselKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((vesselResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.fireAlarmKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((fireAlarmResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.faultCurrentKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((faultCurrentResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.measurePackageKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((measurePackageResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.zoneControlKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((zoneControlResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.energySummaryKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((energySummaryResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.fireTurnKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((fireTurnResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.doorDefaultKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((doorDefaultResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.aerialKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((aerialResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.parkServiceKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((parkServiceResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.parkWalkKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((parkWalkResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.parkLightingKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((parkLightingResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.parkLotKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((parkLotResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.accessTravelKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((accessTravelResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.parkPlayKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((parkPlayResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.parkExtentKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((parkExtentResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.accessAlternateKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((accessAlternateResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.parkingSignKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((parkingSignResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.exhaustFanKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((exhaustFanResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.houseAirKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((houseAirResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.wiringSupportKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((wiringSupportResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.egressVolumeKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((egressVolumeResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.egressWidthKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((egressWidthResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.occupantLoadKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((occupantLoadResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.occupancyKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((occupancyResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.egressProjectionKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((egressProjectionResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.simpleEnergyKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((simpleEnergyResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.simpleHvacKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((simpleHvacResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.simpleLightingKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((simpleLightingResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.roomLightingKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((roomLightingResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.exteriorLightingKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((exteriorLightingResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.dryerLouverKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((dryerLouverResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.stallHeadKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((stallHeadResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.serviceBarrierKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((serviceBarrierResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.commercialAAVKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((commercialAAVResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.homeAAVKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((homeAAVResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.smartStatKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((smartStatResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.grayMarkKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((grayMarkResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.grayWaterKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((grayWaterResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.liftRoofKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((liftRoofResult f).map Equipment.Finding.reason).getD reason
    else reason
    let reason := if f.rule.boilerBankKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((boilerBankResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.liftRoomKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((liftRoomResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.homeLiftKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((homeLiftResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.dumbwaiterKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((dumbwaiterResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.liftRecallKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((liftRecallResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.recallControlKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((recallControlResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.vesselInstallKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((vesselInstallResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.pressureHistoryKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((pressureHistoryResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.inspectionCycleKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((inspectionCycleResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.pipeWorkKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((pipeWorkResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.ductlessDisconnectKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((ductlessDisconnectResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.panelProtectionKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((panelProtectionResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.outletProductKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((outletProductResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.pumpProtectionKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((pumpProtectionResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.solarShutdownCheck.isSome && (status == conditionMet || status == conditionFailed) then
      ((solarShutdownResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.motorProtectionKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((motorProtectionResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.hazardBondKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((hazardBondResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.conduitSealKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((conduitSealResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.dryerExhaustKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((dryerExhaustResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.exhaustOpeningKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((exhaustOpeningResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.cookingExhaustKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((cookingExhaustResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.ductInstallationKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((ductInstallationResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.buriedDuctKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((buriedDuctResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.cavityAirKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((cavityAirResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.returnAirKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((returnAirResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.combustionAirKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((combustionAirResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.ventEnclosureKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((ventEnclosureResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.oilVentKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((oilVentResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.poweredEquipmentKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((poweredEquipmentResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.stationaryGeneratorKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((stationaryGeneratorResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.kilnKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((kilnResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.commonVentKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((commonVentResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.chimneyKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((chimneyResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.hydronicKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((hydronicResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.oilStorageKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((oilStorageResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.oilTankKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((oilTankResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.residentialHeaterKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((residentialHeaterResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.solarLoopKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((solarLoopResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.solarReadyKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((solarReadyResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.pvLocationKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((pvLocationResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.pvPathKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((pvPathResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.pvRoofKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((pvRoofResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.gasRegulatorKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((gasRegulatorResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.gasHoldKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((gasHoldResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.gasPipeKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((gasPipeResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.garageApplianceKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((garageApplianceResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.gasMakeupKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((gasMakeupResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.floodServiceKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((floodServiceResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.outdoorSupportKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((outdoorSupportResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.heatPumpDrainKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((heatPumpDrainResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.rooftopReplacementKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((rooftopReplacementResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.thermalProductKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((thermalProductResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.plumbingSafetyKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((plumbingSafetyResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.receptacleKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((receptacleResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.legacyWiringKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((legacyWiringResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.manufacturedDuctKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((manufacturedDuctResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.homeLightKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((homeLightResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.heatMeasureKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((heatMeasureResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.showerKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((showerResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.energyFormKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((energyFormResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.energyProjectKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((energyProjectResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.lightingKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((lightingResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.energyHVACKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((energyHVACResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.garageKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((garageResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.repairCheck && (status == conditionMet || status == conditionFailed) then
      ((repairResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.interfaceKind.isSome && (status == conditionMet || status == conditionFailed) then
      ((interfaceResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.serviceAccess && (status == conditionMet || status == conditionFailed) then
      ((accessResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.installationCheck && (status == conditionMet || status == conditionFailed) then
      ((installationResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.locationCheck && (status == conditionMet || status == conditionFailed) then
      ((locationResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.structureCheck && (status == conditionMet || status == conditionFailed) then
      ((structureResult f).map Equipment.Finding.reason).getD reason
    else if f.rule.equipmentCheck && (status == conditionMet || status == conditionFailed) then
      ((equipmentResult f).map Equipment.Finding.reason).getD reason
    else if f.rule == Rule.escapeOpenings && status == conditionFailed then
      escapeReason ((f.escape.bind (·.candidates)).getD []) else reason
    let metadata := if f.rule.accessCheck && ((homeAccessStop f).isSome || (routeStop f).isSome) then
      let base := spec f.rule
      if f.rule.homeAccess then toJson { base with citation := homeCitation f base.citation }
      else toJson base
    else toJson (selectedSpec f)
    let hideSurvey := (f.rule.boilerCheck || f.rule == Rule.elevatorPath || f.rule == Rule.elevatorAccess ||
      f.rule == Rule.elevatorDrains || f.rule.pipeCheck || f.rule.accessBase == Rule.applianceService || f.rule.elevation ||
      f.rule.pitCheck || f.rule.guardCheck || f.rule.hydrogenCheck || f.rule.recordCheck ||
      f.rule.refrigerantKind.isSome || f.rule.ductKind.isSome || f.rule.residentialFanKind.isSome || f.rule.climateKind.isSome || f.rule.splitKind.isSome || f.rule.pipeInsulationKind.isSome || f.rule.rampKind.isSome || f.rule.elevatorPitKind.isSome || f.rule.adaDoorKind.isSome || f.rule.fixtureSettingKind.isSome || f.rule.liftDisconnectKind.isSome || f.rule.liftPowerKind.isSome || f.rule.energyRatingKind.isSome || f.rule.fenestrationKind.isSome || f.rule.supplementalHeatKind.isSome || f.rule.airBarrierKind.isSome || f.rule.simulationKind.isSome || f.rule.envelopeOpeningsKind.isSome || f.rule.insulationKind.isSome || f.rule.fixtureEfficiencyKind.isSome || f.rule.roomAccessoryKind.isSome || f.rule.accessibleToiletKind.isSome || f.rule.accessibleBasinKind.isSome || f.rule.accessibleUrinalKind.isSome || f.rule.accessibleShowerKind.isSome || f.rule.r3ExpansionKind.isSome || f.rule.accessScopeKind.isSome || f.rule.structuralErrataKind.isSome || f.rule.alternativeApprovalKind.isSome || f.rule.tanklessKind.isSome || f.rule.wetVentKind.isSome || f.rule.vesselKind.isSome || f.rule.fireAlarmKind.isSome || f.rule.faultCurrentKind.isSome || f.rule.measurePackageKind.isSome || f.rule.zoneControlKind.isSome || f.rule.energySummaryKind.isSome || f.rule.fireTurnKind.isSome || f.rule.doorDefaultKind.isSome || f.rule.aerialKind.isSome || f.rule.parkServiceKind.isSome || f.rule.parkWalkKind.isSome || f.rule.parkLightingKind.isSome || f.rule.parkLotKind.isSome || f.rule.accessTravelKind.isSome || f.rule.parkPlayKind.isSome || f.rule.parkExtentKind.isSome || f.rule.accessAlternateKind.isSome || f.rule.parkingSignKind.isSome || f.rule.exhaustFanKind.isSome || f.rule.houseAirKind.isSome || f.rule.wiringSupportKind.isSome || f.rule.egressVolumeKind.isSome || f.rule.egressWidthKind.isSome || f.rule.occupantLoadKind.isSome || f.rule.occupancyKind.isSome || f.rule.egressProjectionKind.isSome || f.rule.simpleEnergyKind.isSome || f.rule.simpleHvacKind.isSome || f.rule.simpleLightingKind.isSome || f.rule.roomLightingKind.isSome || f.rule.exteriorLightingKind.isSome || f.rule.dryerLouverKind.isSome || f.rule.stallHeadKind.isSome || f.rule.serviceBarrierKind.isSome || f.rule.commercialAAVKind.isSome || f.rule.homeAAVKind.isSome || f.rule.smartStatKind.isSome || f.rule.grayMarkKind.isSome || f.rule.grayWaterKind.isSome || f.rule.liftRoofKind.isSome || f.rule.boilerBankKind.isSome || f.rule.liftRoomKind.isSome || f.rule.homeLiftKind.isSome || f.rule.dumbwaiterKind.isSome || f.rule.liftRecallKind.isSome || f.rule.recallControlKind.isSome || f.rule.vesselInstallKind.isSome || f.rule.pressureHistoryKind.isSome || f.rule.inspectionCycleKind.isSome || f.rule.pipeWorkKind.isSome || f.rule.ductlessDisconnectKind.isSome || f.rule.panelProtectionKind.isSome || f.rule.outletProductKind.isSome || f.rule.pumpProtectionKind.isSome || f.rule.solarShutdownCheck.isSome || f.rule.motorProtectionKind.isSome || f.rule.hazardBondKind.isSome || f.rule.conduitSealKind.isSome || f.rule.dryerExhaustKind.isSome || f.rule.exhaustOpeningKind.isSome || f.rule.cookingExhaustKind.isSome || f.rule.ductInstallationKind.isSome || f.rule.buriedDuctKind.isSome || f.rule.cavityAirKind.isSome || f.rule.returnAirKind.isSome || f.rule.combustionAirKind.isSome || f.rule.ventEnclosureKind.isSome || f.rule.oilVentKind.isSome || f.rule.poweredEquipmentKind.isSome || f.rule.stationaryGeneratorKind.isSome || f.rule.kilnKind.isSome || f.rule.commonVentKind.isSome || f.rule.chimneyKind.isSome || f.rule.hydronicKind.isSome || f.rule.oilStorageKind.isSome || f.rule.oilTankKind.isSome || f.rule.residentialHeaterKind.isSome || f.rule.solarLoopKind.isSome || f.rule.solarReadyKind.isSome || f.rule.pvLocationKind.isSome || f.rule.pvPathKind.isSome || f.rule.pvRoofKind.isSome || f.rule.gasRegulatorKind.isSome || f.rule.gasHoldKind.isSome || f.rule.gasPipeKind.isSome || f.rule.garageApplianceKind.isSome || f.rule.gasMakeupKind.isSome || f.rule.floodServiceKind.isSome || f.rule.outdoorSupportKind.isSome || f.rule.heatPumpDrainKind.isSome || f.rule.rooftopReplacementKind.isSome || f.rule.thermalProductKind.isSome || f.rule.plumbingSafetyKind.isSome || f.rule.receptacleKind.isSome || f.rule.legacyWiringKind.isSome || f.rule.manufacturedDuctKind.isSome || f.rule.homeLightKind.isSome || f.rule.heatMeasureKind.isSome || f.rule.showerKind.isSome || f.rule.energyFormKind.isSome || f.rule.energyProjectKind.isSome || f.rule.lightingKind.isSome || f.rule.energySystemKind.isSome || f.rule.energyHVACKind.isSome || f.rule.garageKind.isSome || f.rule.repairCheck || f.rule.interfaceKind.isSome || f.rule.serviceAccess || f.rule.installationCheck || f.rule.locationCheck || f.rule.structureCheck || f.rule.equipmentCheck || f.rule.exitDevice || f.rule.lightRecord || f.rule.adaBay || f.rule.adaCountCheck) && (gate f).isSome
    let metadata := if hideSurvey || ((f.rule.protection || f.rule.loftCheck || f.rule.pdxFire || f.rule.grade || f.rule == Rule.escapeOpenings) && (gate f).isSome) ||
        (cleanoutStop f).isSome || (f.rule.limited && (specialSpaceStop f).isSome) ||
        (f.rule == Rule.dedicatedHeight && (dedicatedStop f).isSome) ||
        (f.rule == Rule.gravityLoad && (gate f).isSome) ||
        (homeAccessStop f).isSome || (f.rule.accessCheck && (routeStop f).isSome) ||
        (f.rule == Rule.energyCredits && (energySelection f).isNone) ||
        ((f.rule == Rule.panelDepth || panelSurvey f.rule) && (panelStop f).isSome) ||
        (f.rule == Rule.parkingAisleWidth && f.vanAisle.isNone) ||
        (f.rule.lotCheck && (f.lot.isNone || (parkingStop f).isSome)) then
      metadata.setObjVal! "limit" Json.null else metadata
    let metadata := if (f.rule == Rule.gasTestPressure || f.rule == Rule.gasTestDuration || f.rule == Rule.gasTestDrop) &&
        f.mechanicalRecord.any (fun (r : MechanicalRecord.Record) => r.lpGas == some true) then
        metadata.setObjVal! "lpScope" (toJson true)
      else metadata
    let metadata := match f.rule.r3ExpansionKind, f.r3ExpansionReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "r3Expansion" (R3Expansion.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.accessScopeKind, f.accessScopeReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "accessScope" (AccessScope.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.structuralErrataKind, f.structuralErrataReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "structuralErrata" (StructuralErrata.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.alternativeApprovalKind, f.alternativeApprovalReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "alternativeApproval" (AlternativeApproval.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.tanklessKind, f.tanklessReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "tankless" (Tankless.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.wetVentKind, f.wetVentReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "wetVent" (WetVent.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.vesselKind, f.vesselReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "vessel" (Vessel.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.fireAlarmKind, f.fireAlarmReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "fireAlarm" (FireAlarm.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.faultCurrentKind, f.faultCurrentReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "faultCurrent" (FaultCurrent.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.measurePackageKind, f.measurePackageReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "measurePackage" (MeasurePackage.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.zoneControlKind, f.zoneControlReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "zoneControl" (ZoneControl.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.energySummaryKind, f.energySummaryReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "energySummary" (EnergySummary.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.fireTurnKind, f.fireTurnReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "fireTurn" (FireTurn.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.doorDefaultKind, f.doorDefaultReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "doorDefault" (DoorDefault.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.aerialKind, f.aerialReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "aerial" (Aerial.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.parkServiceKind, f.parkServiceReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "parkService" (ParkService.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.parkWalkKind, f.parkWalkReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "parkWalk" (ParkWalk.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.parkLightingKind, f.parkLightingReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "parkLighting" (ParkLighting.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.parkLotKind, f.parkLotReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "parkLot" (ParkLot.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.accessTravelKind, f.accessTravelReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "accessTravel" (AccessTravel.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.parkPlayKind, f.parkPlayReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "parkPlay" (ParkPlay.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.parkExtentKind, f.parkExtentReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "parkExtent" (ParkExtent.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.accessAlternateKind, f.accessAlternateReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "accessAlternate" (AccessAlternate.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.parkingSignKind, f.parkingSignReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "parkingSign" (ParkingSign.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.exhaustFanKind, f.exhaustFanReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "exhaustFan" (ExhaustFan.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.houseAirKind, f.houseAirReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "houseAir" (HouseAir.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.wiringSupportKind, f.wiringSupportReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "wiringSupport" (WiringSupport.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.egressVolumeKind, f.egressVolumeReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "egressVolume" (EgressVolume.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.egressWidthKind, f.egressWidthReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "egressWidth" (EgressWidth.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.occupantLoadKind, f.occupantLoadReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "occupantLoad" (OccupantLoad.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.occupancyKind, f.occupancyReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "occupancy" (Occupancy.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.egressProjectionKind, f.egressProjectionReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "egressProjection" (EgressProjection.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.simpleEnergyKind, f.simpleEnergyReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "simpleEnergy" (SimpleEnergy.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.simpleHvacKind, f.simpleHvacReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "simpleHvac" (SimpleHvac.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.simpleLightingKind, f.simpleLightingReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "simpleLighting" (SimpleLighting.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.roomLightingKind, f.roomLightingReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "roomLighting" (RoomLighting.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.exteriorLightingKind, f.exteriorLightingReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "exteriorLighting" (ExteriorLighting.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.dryerLouverKind, f.dryerLouverReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "dryerLouver" (DryerLouver.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.stallHeadKind, f.stallHeadReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "stallHead" (StallHead.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.serviceBarrierKind, f.serviceBarrierReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "serviceBarrier" (ServiceBarrier.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.commercialAAVKind, f.commercialAAVReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "commercialAAV" (CommercialAAV.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.homeAAVKind, f.homeAAVReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "homeAAV" (HomeAAV.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.smartStatKind, f.smartStatReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "smartStat" (SmartStat.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.grayMarkKind, f.grayMarkReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "grayMark" (GrayMark.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.grayWaterKind, f.grayWaterReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "grayWater" (GrayWater.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.liftRoofKind, f.liftRoofReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "liftRoof" (LiftRoof.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.boilerBankKind, f.boilerBankReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "boilerBank" (BoilerBank.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.liftRoomKind, f.liftRoomReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "liftRoom" (LiftRoom.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.homeLiftKind, f.homeLiftReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "homeLift" (HomeLift.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.dumbwaiterKind, f.dumbwaiterReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "dumbwaiter" (Dumbwaiter.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.liftRecallKind, f.liftRecallReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "liftRecall" (LiftRecall.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.recallControlKind, f.recallControlReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "recallControl" (RecallControl.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.vesselInstallKind, f.vesselInstallReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "vesselInstall" (VesselInstall.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.pressureHistoryKind, f.pressureHistoryReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "pressureHistory" (PressureHistory.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.inspectionCycleKind, f.inspectionCycleReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "inspectionCycle" (InspectionCycle.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.pipeWorkKind, f.pipeWorkReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "pipeWork" (PipeWork.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.ductlessDisconnectKind, f.ductlessDisconnectReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "ductlessDisconnect" (DuctlessDisconnect.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.panelProtectionKind, f.panelProtectionReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "panelProtection" (PanelProtection.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.outletProductKind, f.outletProductReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "outletProduct" (OutletProduct.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.pumpProtectionKind, f.pumpProtectionReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "pumpProtection" (PumpProtection.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.solarShutdownCheck, f.solarShutdownReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "solarShutdown" (SolarShutdown.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.motorProtectionKind, f.motorProtectionReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "motorProtection" (MotorProtection.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.hazardBondKind, f.hazardBondReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "hazardBond" (HazardBond.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.conduitSealKind, f.conduitSealReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "conduitSeal" (ConduitSeal.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.dryerExhaustKind, f.dryerExhaustReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "dryerExhaust" (DryerExhaust.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.exhaustOpeningKind, f.exhaustOpeningReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "exhaustOpening" (ExhaustOpening.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.cookingExhaustKind, f.cookingExhaustReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "cookingExhaust" (CookingExhaust.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.ductInstallationKind, f.ductInstallationReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "ductInstallation" (DuctInstallation.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.buriedDuctKind, f.buriedDuctReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "buriedDuct" (BuriedDuct.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.cavityAirKind, f.cavityAirReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "cavityAir" (CavityAir.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.returnAirKind, f.returnAirReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "returnAir" (ReturnAir.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.combustionAirKind, f.combustionAirReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "combustionAir" (CombustionAir.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.ventEnclosureKind, f.ventEnclosureReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "ventEnclosure" (VentEnclosure.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.oilVentKind, f.oilVentReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "oilVent" (OilVent.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.poweredEquipmentKind, f.poweredEquipmentReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "poweredEquipment" (PoweredEquipment.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.stationaryGeneratorKind, f.stationaryGeneratorReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "stationaryGenerator" (StationaryGenerator.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.kilnKind, f.kilnReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "kiln" (Kiln.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.commonVentKind, f.commonVentReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "commonVent" (CommonVent.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.chimneyKind, f.chimneyReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "chimney" (Chimney.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.hydronicKind, f.hydronicReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "hydronic" (Hydronic.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.oilStorageKind, f.oilStorageReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "oilStorage" (OilStorage.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.oilTankKind, f.oilTankReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "oilTank" (OilTank.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.residentialHeaterKind, f.residentialHeaterReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "residentialHeater" (ResidentialHeater.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.solarLoopKind, f.solarLoopReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "solarLoop" (SolarLoop.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.solarReadyKind, f.solarReadyReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "solarReady" (SolarReady.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.pvLocationKind, f.pvLocationReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "pvLocation" (PvLocation.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.pvPathKind, f.pvPathReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "pvPath" (PvPath.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.pvRoofKind, f.pvRoofReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "pvRoof" (PvRoof.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.gasRegulatorKind, f.gasRegulatorReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "gasRegulator" (GasRegulator.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.gasHoldKind, f.gasHoldReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          let holdMetadata := metadata.setObjVal! "gasHold" (GasHold.metrics k r)
          if r.lpGas == some true then holdMetadata.setObjVal! "lpScope" (toJson true) else holdMetadata
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.gasPipeKind, f.gasPipeReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          let pipeMetadata := metadata.setObjVal! "gasPipe" (GasPipe.metrics k r)
          if r.fuel == some "lp" then pipeMetadata.setObjVal! "lpScope" (toJson true) else pipeMetadata
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.garageApplianceKind, f.garageApplianceReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "garageAppliance" (GarageAppliance.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.gasMakeupKind, f.gasMakeupReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "gasMakeup" (GasMakeup.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.floodServiceKind, f.floodServiceReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "floodService" (FloodService.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.refrigerantKind, f.refrigerantReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "refrigerant" (Refrigerant.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.ductKind, f.ductReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "duct" (Duct.metrics k r f.rule.duct2026)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.residentialFanKind, f.residentialFanReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "residentialFan" (ResidentialFan.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.climateKind, f.climateReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "climate" (Climate.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.splitKind, f.splitReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "split" (Split.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.pipeInsulationKind, f.pipeInsulationReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "pipeInsulation" (PipeInsulation.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.rampKind, f.rampReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "ramp" (Ramp.metrics k r f.unitBasis)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.elevatorPitKind, f.elevatorPitReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "elevatorPit" (ElevatorPit.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.adaDoorKind, f.adaDoorReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "adaDoor" (AccessibleDoor.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.fixtureSettingKind, f.fixtureSettingReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "fixtureSetting" (FixtureSetting.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.liftDisconnectKind, f.liftDisconnectReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "liftDisconnect" (LiftDisconnect.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.liftPowerKind, f.liftPowerReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "liftPower" (LiftPower.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.energyRatingKind, f.energyRatingReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "energyRating" (EnergyRating.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.fenestrationKind, f.fenestrationReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "fenestration" (Fenestration.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.supplementalHeatKind, f.supplementalHeatReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "supplementalHeat" (SupplementalHeat.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.airBarrierKind, f.airBarrierReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "airBarrier" (AirBarrier.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.simulationKind, f.simulationReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "simulation" (Simulation.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.envelopeOpeningsKind, f.envelopeOpeningsReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "envelopeOpenings" (EnvelopeOpenings.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.insulationKind, f.insulationReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "insulation" (Insulation.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.fixtureEfficiencyKind, f.fixtureEfficiencyReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "fixtureEfficiency" (FixtureEfficiency.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.roomAccessoryKind, f.roomAccessoryReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "roomAccessory" (RoomAccessory.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.accessibleToiletKind, f.accessibleToiletReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "accessibleToilet" (AccessibleToilet.metrics k r)
        else if status == requiresReview && reason == AccessibleToilet.mountingConflict then
          metadata.setObjVal! "mountingConflict" (toJson true)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.accessibleBasinKind, f.accessibleBasinReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "accessibleBasin" (AccessibleBasin.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.accessibleUrinalKind, f.accessibleUrinalReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "accessibleUrinal" (AccessibleUrinal.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.accessibleShowerKind, f.accessibleShowerReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "accessibleShower" (AccessibleShower.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.heatPumpDrainKind, f.heatPumpDrainReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "heatPumpDrain" (HeatPumpDrain.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.rooftopReplacementKind, f.rooftopReplacementReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "rooftopReplacement" (RooftopReplacement.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.thermalProductKind, f.thermalProductReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "thermalProduct" (ThermalProduct.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.plumbingSafetyKind, f.plumbingSafetyReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "plumbingSafety" (PlumbingSafety.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.receptacleKind, f.receptacleReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "receptacle" (Receptacle.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.legacyWiringKind, f.legacyWiringReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "legacyWiring" (LegacyWiring.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.manufacturedDuctKind, f.manufacturedDuctReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "manufacturedDuct" (ManufacturedDuct.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.homeLightKind, f.homeLightReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "homeLight" (HomeLight.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.heatMeasureKind, f.heatMeasureReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "heatMeasure" (HeatMeasure.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.showerKind, f.showerReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "shower" (Shower.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.energyFormKind, f.energyFormReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "energyForm" (EnergyForms.metrics energyCredits k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.energyProjectKind, f.energyProjectReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "energyProject" (EnergyProject.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.lightingKind, f.lightingReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          metadata.setObjVal! "lighting" (EnergyLighting.metrics k r)
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.energySystemKind, f.energySystemReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          match k with
          | .electricalMonitoring | .buildingMonitoring | .outletException =>
            if k == EnergySystems.Check.outletException && (r.designatedContinuous == some true ||
                r.controlHazard == some true || r.creditClaim != some true) then metadata
            else metadata.setObjVal! "requiredCredits" (toJson (EnergySystems.creditTarget energyCredits k r))
          | .cooling | .dedicatedPower | .powerReview =>
            let rooms := r.rooms.getD []
            let metadata := if k == EnergySystems.Check.dedicatedPower then metadata else
              let path := EnergySystems.reviewPath k (r.otherLoads == some true)
              (metadata.setObjVal! "expectedPath" (toJson path)).setObjVal!
                "pathMismatch" (toJson (r.reviewedPath != some path))
            (metadata.setObjVal! "itLoadW" (toJson (EnergySystems.load rooms))).setObjVal!
              "conditionedUm2" (toJson (EnergySystems.area rooms))
          | _ => metadata
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.energyHVACKind, f.energyHVACReview with
      | some k, some r =>
        if status == conditionMet || status == conditionFailed then
          match k with
          | .spotArea => metadata.setObjVal! "maximumUpperUm2"
              (toJson (r.floorUm2.map fun (x : Garage.Reading) => EnergyHVAC.spotLimit x.low))
          | .supplemental => metadata.setObjVal! "maximumUpperHeat"
              (toJson (r.heatBasis.bind EnergyHVAC.heatLimit))
          | _ => metadata
        else metadata
      | _, _ => metadata
    let metadata := match f.rule.garageKind, f.garageReview with
      | some k, some r =>
        let metadata := if status == conditionMet || status == conditionFailed then
          match Garage.maximumHigh k r with
          | some cap => metadata.setObjVal! "maximumHigh" (toJson cap)
          | none => metadata
        else metadata
        if status == conditionFailed then
          metadata.setObjVal! "garageIssues" (toJson (Garage.issues k r))
        else metadata
      | _, _ => metadata
    let metadata := if f.rule == Rule.gravityRetrofit && status == conditionFailed then
      let r := f.repairReview.getD {}
      let issue := if r.retrofit == some false then "absent"
        else if (do Repair.exceeds (← r.demand) (← r.proposed) 10) == some true then "member"
        else "receiver"
      metadata.setObjVal! "retrofitIssue" (toJson issue)
    else metadata
    let metadata := match f.rule.interfaceKind, f.interfaceReview with
      | some k, some r =>
        if status == conditionFailed then
          metadata.setObjVal! "interfaceIssues" (toJson (Interfaces.issues k r))
        else metadata
      | _, _ => metadata
    let metadata := if f.rule.serviceAccess && status == conditionFailed then
      let r := f.accessReview.getD {}
      let issues := match f.rule with
        | .serviceDisruption => ServiceAccess.planIssues (r.plans.getD [])
        | .homeAtticPower | .homeUnderfloorPower | .atticElectrical =>
          let e := r.electrical.getD {}
          let linked := ServiceAccess.controlled (e.switchesAtOpening.getD [])
            (e.nearbyLights.getD []) (e.controls.getD [])
          [if !linked then some "light" else none,
           if !(e.nearbyOutlets.getD []).contains true then some "outlet" else none,
           if e.electricalReview == some false then some "electrical" else none].filterMap id
        | _ => []
      if f.rule == Rule.homeRemoval || f.rule == Rule.removalFit || f.rule == Rule.dwellingAccess then
        match r.path with
        | none => metadata
        | some p =>
          let extra := if f.rule == Rule.dwellingAccess then
              (ServiceAccess.dwellingDimensions p (f.unitBasis == some "SI")).getD [] else []
          let gaps := ServiceAccess.deficits (ServiceAccess.dimensions p ++ extra) p.errorUm
          let labels := if f.rule == Rule.dwellingAccess && p.level == some false then ["level"] else []
          ((metadata.setObjVal! "accessIssues" (toJson (labels ++ gaps.map ServiceAccess.Dimension.title))).setObjVal!
            "deficits" (toJson gaps)).setObjVal! "errorUm" (toJson p.errorUm)
      else metadata.setObjVal! "accessIssues" (toJson issues)
    else metadata
    let metadata := if f.rule.installationCheck && status == conditionFailed then
      let r := f.installationReview.getD {}
      let checks : List (String × Option Bool) := match f.rule with
        | .installationTerms => [("approval", r.approvalTerms), ("listing", r.listingTerms),
            ("manual", r.manualTerms), ("code", r.otherCodeTerms), ("site", r.manualOnSite)]
        | .areaMarking => [("durability", r.permanentMark), ("method", r.markingApproved),
            ("asset", r.uniqueAsset), ("areas", r.identifiesAreas)]
        | .hydrogenInstallation => [("listing", r.listingTerms), ("manual", r.manualTerms),
            ("ventilation", some (!(r.garageScope == some true && r.ventilationPath == some "absent")))]
        | _ => []
      let failed := checks.filterMap fun (pair : String × Option Bool) =>
        if pair.2 == some false then some pair.1 else none
      if failed.isEmpty then metadata else metadata.setObjVal! "installationIssues" (toJson failed)
    else metadata
    let metadata := if f.rule == Rule.combustionSource && status == conditionFailed then
      let sources := (f.locationReview.bind Location.Record.sources).getD []
      let failed := sources.zipIdx.filterMap fun (s : Location.Room × Nat) =>
        if s.1.roomUse.any Location.restricted then some (s.2 + 1) else none
      metadata.setObjVal! "failedIntakes" (toJson failed)
    else metadata
    let metadata := if f.rule == Rule.trussLoad && (gate f).isNone then
      let r := f.structureReview.getD {}
      metadata.setObjVal! "demandN" (toJson (r.addedLoadsN.getD []).sum)
    else if f.rule == Rule.assemblyProtection && status == conditionFailed then
      let openings := (f.structureReview.getD {}).openings.getD []
      let failed := openings.zipIdx.filterMap fun (oi : Structure.Opening × Nat) =>
        if oi.1.penetration == some true && oi.1.chapter7Protected == some false then some (oi.2 + 1) else none
      metadata.setObjVal! "failedOpenings" (toJson failed)
    else metadata
    let metadata := if f.rule == Rule.pipeSpacing && status == conditionFailed then
      let r := f.pipeRun.getD {}
      let spans := PipeSupport.gaps (r.stationsUm.getD [])
      let failed := spans.zipIdx.filterMap fun (d, i) =>
        if compareInterval true r.maximum d (f.uncertainty.getD 0) == conditionFailed
        then some (i + 1) else none
      metadata.setObjVal! "failedSpans" (toJson failed)
    else if f.rule == Rule.pipeGuides && status == conditionFailed then
      let guides := (f.pipeRun.getD {}).guides.getD []
      let failed := guides.zipIdx.filterMap fun (ok, i) => if ok == true then none else some (i + 1)
      metadata.setObjVal! "failedStories" (toJson failed)
    else if f.rule.pipeCheck && status == conditionFailed then
      match supportIssues f with
      | some issues => metadata.setObjVal! "supportIssues" (toJson issues)
      | none => metadata
    else metadata
    let metadata := if f.rule.adaCountCheck && (gate f).isNone then
      let a := f.adaFacility.getD default
      let m := metadata.setObjVal! "requiredByUse" (toJson (ADA.requirements a))
      (m.setObjVal! "requiredTotal" (toJson (ADA.requirements a).total)).setObjVal!
        "shortages" (toJson (ADA.shortages a))
      else metadata
    let metadata := if f.rule == Rule.adaSlope && (gate f).isNone then
      let b := f.adaBay.getD {}
      let failed := fun (s : ADA.Surface) =>
        let indexed : List (ADA.Facet × Nat) := (s.facets.getD []).zipIdx
        (indexed.filter fun (fe : ADA.Facet × Nat) =>
          fe.1.grade (s.riseErrorUm.getD 0) == ADA.Survey.failed).map
            (fun (fe : ADA.Facet × Nat) => fe.2 + 1)
      let m := metadata.setObjVal! "stallFailures" (toJson (failed (b.stallSurface.getD {})))
      m.setObjVal! "aisleFailures" (toJson (failed (b.aisleSurface.getD {})))
      else metadata
    let metadata := if f.rule == Rule.adaWidths && (gate f).isNone then
      let si := f.unitBasis == some "SI"
      let car := ADA.ordinary si
      let options := if (f.adaBay.getD {}).van == some true then
        [[ADA.wide si, ADA.aisle si], [car, car]] else [[car, ADA.aisle si]]
      metadata.setObjVal! "widthOptionsUm" (toJson options)
      else metadata
    let metadata := if f.rule == Rule.h2FreeArea && (gate f).isNone then
      let survey := f.hydrogen.getD {}
      metadata.setObjVal! "netAreasUm2" (toJson [survey.high.bind Hydrogen.net, survey.low.bind Hydrogen.net])
      else metadata
    let metadata := if f.rule == Rule.garageHeight && (gate f).isNone then
      let someMount := f.mounting.getD {}
      if vehicleOverhead f someMount then
        let door := (someMount.doorHeightsUm.getD []).max?.getD 0
        let si := f.unitBasis == some "SI"
        let limit := (selectedSpec f).limit
        let basis := if limit == door + Access.doorMargin si then "opening"
          else if limit == Access.garageBase si then "floor" else "manufacturer"
        metadata.setObjVal! "overhead" (Json.mkObj [
          ("basis", toJson basis), ("gapErrorUm", toJson someMount.gapErrorUm),
          ("doorErrorUm", toJson someMount.doorErrorUm)])
      else metadata
      else metadata
    let metadata := if f.rule.passage && (gate f).isNone then
      let required := passageRequired f
      (metadata.setObjVal! "widthUm" (toJson required.widthUm)).setObjVal!
        "heightUm" (toJson required.heightUm)
      else metadata
    let metadata := if f.rule.grade && (gate f).isNone then
      let p := f.fireProfile.getD {}
      let xs := p.segments.getD []
      match Fire.gradeLimit (f.rule == Rule.pdxFireGrade) p with
      | .limit percent =>
        let indices := fun test => xs.zipIdx.filterMap fun (s, i) =>
          if (test : Fire.Segment → Bool) s then some (i+1) else none
        metadata.setObjVal! "grade" (Json.mkObj [
          ("maxPercent", toJson percent), ("segmentCount", toJson xs.length),
          ("firstFailure", Fire.firstFailure percent xs),
          ("failed", toJson (indices (Fire.Segment.steep percent))),
          ("uncertain", toJson (indices (Fire.Segment.uncertain percent)))])
      | _ => metadata
      else metadata
    let countHidden := hideSurvey || (f.rule.passage || f.rule.grade || f.rule == Rule.escapeOpenings) && (gate f).isSome
    Json.mkObj [("subject", toJson f.subject), ("rule", toJson f.rule),
      ("spec", metadata), ("status", toJson status), ("reason", toJson reason),
      ("measured", if countHidden then Json.null else toJson f.measured),
      ("uncertainty", if countHidden then Json.null else toJson f.uncertainty),
      ("evidenceRef", toJson f.evidenceRef)]
  return Json.mkObj [("findings", toJson findings), ("warning", toJson
    "Experimental. Caller verifies scope and evidence. No certification or permit decision.")]

end Oregon.Building
