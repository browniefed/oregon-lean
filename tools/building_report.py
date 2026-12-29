"""Findings-only export from Lean results. Never serialize arbitrary caller strings."""

import csv
from pathlib import Path

ADVICE = {
    "legacySurvey": "Document inspection by a qualified reviewer and verify the employment condition where applicable.",
    "legacyRepairs": "Have a qualified electrician address the defects and verify the sequence of work.",
    "legacyWork": "Obtain the electrical inspection and resolve any remaining defects.",
    "legacyInsulation": "Review an eligible loose or rolled product and verify its ratings separately.",
    "legacyFlame": "Select a qualifying product and verify the matching test report.",
    "legacySmoke": "Review the tested smoke rating before selecting a replacement product.",
    "legacyEnclosure": "Provide suitable open-top protective enclosures and verify construction materials.",
    "legacySides": "Review the closest and farthest side clearances and adjust the protective enclosure.",
    "legacyHeight": "Review final insulation depth and increase the effective enclosure projection.",
    "legacyProtection": "Have the electrical reviewer verify all protective devices and applicable adapter limits.",
    "receptacleAlcove": "Install a receptacle within the alcove and recheck the hallway outlet count separately.",
    "receptacleHallway": "Provide the required hallway outlets without relying on the alcove outlet.",
    "receptacleOutdoor": "Provide a receptacle accessible from the space or document the exclusion that applies.",
    "receptacleHeight": "Lower the receptacle or add one within the permitted height.",
    "receptacleHvac": "Add a service receptacle near the replaced equipment or identify a qualifying existing outlet on the same level.",
    "tankRestraint": "Provide a suitable restraint and verify its attachment with the design professional.",
    "tankUpperStrap": "Check the base datum and relocate the upper strap into the required zone.",
    "tankLowerStrap": "Relocate the lower strap within its zone while maintaining control clearance.",
    "tankStrapMaterial": "Use metal strapping or document equivalence for the proposed material.",
    "tankWashers": "Have the installer address pull-through protection at every strap connection.",
    "tankWoodPenetration": "Verify screw designation and actual penetration into framing at both ends of each strap.",
    "tankAnchorLength": "Verify the anchor designation and specified length with the designer and installer.",
    "tankControlGap": "Increase separation from the controls and recheck the lower restraint zone.",
    "tankPan": "Provide a watertight corrosion-resistant pan beneath the heater.",
    "tankPanDepth": "Provide adequate pan depth and verify the drain and discharge point separately.",
    "tankPanSize": "Increase the pan drain size and check the approved destination.",
    "tankPanDrain": "Provide a visible approved discharge point and verify material compatibility and rating.",
    "reliefSize": "Check all fittings and pipe segments and maintain full outlet size throughout.",
    "reliefPath": "Have a qualified installer provide a clear discharge path without isolation.",
    "reliefMaterial": "Verify operating temperature and approval or provide evidence of the specified material standard.",
    "reliefDestination": "Provide an independent gravity route to an allowed destination away from the heater pan.",
    "reliefExterior": "Check grade at the discharge point and adjust the termination elevation.",
    "reliefEnd": "Provide a visible downward discharge with an unthreaded end.",
    "reliefProtection": "Review drainage, freeze exposure and safe separation from people and structures.",
    "standpipeHeight": "Adjust the receptor top relative to the confirmed trap weir.",
    "standpipeTrap": "Verify the floor reference and adjust the rough-in elevation.",
    "standpipeAccess": "Verify approval and capacity and provide access for inspection and cleaning.",
    "standpipeRoom": "Review washer location and provide a suitable accessible receptor location.",
    "thermalVolume26": "Reconcile affiliate counts or use a different testing and labeling route.",
    "thermalSunroom26": "Check the attachment, story count and exterior glazing areas before choosing the compliance path.",
    "thermalFeature26": "Check the heated floor and feature glazing totals or provide the applicable labels.",
    "thermalSkyShare26": "Verify the glazing schedule or document another rating route.",
    "thermalTesting26": "Obtain the applicable product rating, certification and label for the installed assembly.",
    "thermalSkyBuild26": "Verify frame construction, pane spacing and glazing material or select a different rating path.",
    "thermalSkyDefault26": "Correct the default rating in the energy schedule and reconcile the product label.",
    "thermalWindowLabel26": "Verify components, rating, production number and certification and keep the label in place through inspection.",
    "thermalSkyLabel26": "Correct the notices, date, legend size and product identification on the special label.",
    "thermalSunLabel26": "Provide a single complete label with the surface descriptions, ratings, certification and production number.",
    "thermalSkyCalculated26": "Verify the components, calculated rating designation and production number before inspection.",
    "thermalDistribution26": "Verify the division label design and agency-authorized seller and reconcile the lot quantity.",
    "rtuWeight": "Verify the operating weights and select lighter equipment or submit a structural review.",
    "rtuDimensions": "Compare each reported axis and select a closer match or submit the change for structural review.",
    "rtuSupport": "Document the framing changes and seek structural review before relying on the replacement exception.",
    "rtuPosition": "Retain the existing location or submit the relocated installation for structural review.",
    "rtuCurb": "Check direct mounting compatibility or submit the changed support arrangement for structural review.",
    "rtuDocuments": "Attach specifications for both units, document attachment to the curb and record the replacement conditions on the application.",
    "r3Stories": "Recheck the legal story count and revise the building massing or design path.",
    "r3Height": "Confirm the grade plane and reduce the building height or change design paths.",
    "r3Roof": "Relocate the occupied roof or use a different design path.",
    "r3Dwellings": "Reconcile the unit schedule and revise the dwelling count or occupancy path.",
    "r3Multifamily": "Document the covered dwelling analysis and Type B design under OSSC 1108.6.3.2 and 1108.7.",
    "r3TotalArea": "Reconcile all floor areas and reduce total area or use another design path.",
    "r3Occupancy": "Separate excluded uses from the proposed building or change its design path.",
    "r3SharedArea": "Reduce the combined utility and storage footprint or change design paths.",
    "r3Partitions": "Review one-hour partition assemblies and continuity under OSSC 708.",
    "r3Horizontal": "Review rated floor and ceiling assemblies under OSSC 711.",
    "r3SameLot": "Document fire separation between independently evaluated buildings on the lot.",
    "r3Residence": "Resolve transient and public uses with the authority before selecting an occupancy.",
    "r3Alarms": "Check each dwelling against OSSC Chapter 9 or the allowed ORSC R310 and R311 path.",
    "r3Exterior": "Increase the controlling separation or review ordinary Chapter 7 protection.",
    "r3Escape": "Verify each required emergency opening against OSSC Chapter 10.",
    "r3EnergyBasis": "Review each dwelling separately, confirm split heat pumps and keep conditioned-air ducts inside the envelope.",
    "r3EnergyMeasure": "Check each selected system and rating under measure 1, 2 or 5 of the 2026 ORSC table. Verify associated installation conditions.",
    "r3Prescriptive": "Verify all 2026 ORSC design limitations or obtain an engineered design.",
    "r3FloorLoad": "Have the designer verify floor loads and revise the design for the required capacity.",
    "r3SharedLoad": "Recheck the controlling corridor, stair and shared-space loads with the structural designer.",
    "r3Conversion": "Document the Chapter 34 prescriptive conversion analysis.",
    "accessAffected": "Verify the facility classification, floor inventory and applicable accessibility standards.",
    "accessElevatorRequired": "Resolve any exception with the authority and document the elevator design.",
    "accessElevatorProvided": "Provide elevator service or document a specific applicable state exception with the authority.",
    "osscAssemblyPrimary": "Confirm the building totals and resolve the primary occupancy before assigning risk category.",
    "osscSfrmThickness": "Review the approved design and sampling record, repair deficient protection and repeat inspection.",
    "osscErcesBackbone": "Review the rated enclosure, listed cable or approved alternative with the authority.",
    "osscErcesConnection": "Correct the connection protection and verify its rating or obtain an approved equivalent.",
    "osscWeldInspection": "Arrange the applicable special inspection and resolve missing inspection evidence with the authority.",
    "altMechanical": "Check the prohibition and decision record. Use a prescribed design or obtain a valid local determination for a revised proposal.",
    "altStructural": "Check the prohibition and decision record. Use a prescribed design or obtain a valid local determination for a revised proposal.",
    "altResidential": "Check the prohibition and decision record. Use a prescribed design or obtain a valid local determination for a revised proposal.",
    "tanklessDomestic": "Verify the plumbing permit includes the domestic piping and any combination heater installation.",
    "tanklessCombustion": "Verify mechanical permit coverage for the gas piping, combustion air and vent work.",
    "tanklessPotableLoop": "Check that plumbing permit documents include the potable heating loop.",
    "tanklessIsolatedLoop": "Verify that the mechanical permit includes the isolated heating circuit.",
    "tanklessBackflow": "Review the isolation design and document an approved backflow device or other approved method.",
    "wetVentLastConnection": "Recheck the wet vent boundary and route the closet to its final fixture junction. Switching inlets alone does not resolve downstream connections.",
    "vesselStorage": "Verify the nameplate, potable service and approved relief device. Review ordinary requirements if these criteria are unmet.",
    "vesselInstantaneous": "Confirm the heating and storage design independently of the trade permit requirements.",
    "vesselAssembly": "Confirm the certified volume, settings, approval and any specific inspection order with the board.",
    "vesselSmall": "Check the certified volume, operating pressure, valve, approval and setting against the selected exemption.",
    "vesselFarmBoiler": "Confirm location, use and operating records. Refer greenhouse service and ordinary inspection duties for review.",
    "vesselFarmTank": "Document the farm location and exclusive agricultural use or review the ordinary inspection duties.",
    "vesselLowPressure": "Have the responsible inspector verify the operating record, relief setting and working pressure. Preserve installation permit review.",
    "vesselBeverageSmall": "Verify the certified product volume and review any alternative exemption with the inspector.",
    "vesselBeverageLarge": "Review tank classification and product volume. Confirm the installation permit and inspection for a qualifying larger tank.",
    "vesselBeveragePortable": "Document portability and beverage service or review the applicable stationary tank duties.",
    "alarmCircuitDedicated": "Have the electrical designer separate any unrelated loads and verify the complete schedule.",
    "alarmCircuitLocation": "Provide a permanent location reference for the protective device at the alarm control unit.",
    "alarmCircuitMarking": "Have the disconnect marked in the required color and verify the wording against the cited provision.",
    "alarmCircuitLegibility": "Have a qualified installer correct the identification and check device integrity and legibility.",
    "alarmCircuitProtection": "Refer the protection scheme to the electrical designer for a compliant supply design.",
    "serviceCurrentMarking": "Have the electrical designer verify the calculated value and provide a legible dated field marking.",
    "serviceCurrentDocumentation": "Document the verified calculation and make it available to authorized project and operations staff.",
    "serviceCurrentModification": "Have a qualified designer verify the revised fault current, check equipment ratings and update the marking.",
    "dwellingMeasureCompatibility": "Choose a compatible set of envelope measures and document the revised schedule.",
    "dwellingMeasureCount": "Reconcile the route and dwelling area and select enough distinct qualifying measures.",
    "dwellingMeasureDuctless": "Verify all-electric heat, primary-zone replacement, heating efficiency and programmable bedroom controls.",
    "dwellingMeasureUa": "Review heat loss calculations and improve the proposed envelope or choose another measure.",
    "dwellingMeasureVentilation": "Review the recovery unit and combined fans, address leakage and obtain independent test results.",
    "dwellingMeasureRenewable": "Confirm the conditioned area and installed capacity or select another measure.",
    "zoneControlInput": "Provide accessible manual or automatic control of each affected input and confirm its ability to reduce or stop delivery.",
    "summaryPosting": "Post a durable summary completed by the builder or another approved preparer.",
    "summaryLocation": "Place the summary visibly near the furnace or primary service panel while keeping labels, controls and disconnects clear.",
    "summaryPermit": "Show the permitted edition and energy path and reconcile the selected measures with the approved schedule.",
    "summaryInsulation": "Add the predominant installed insulation values for all applicable assemblies and exterior ducts.",
    "summaryGlazing": "Include glazing performance and the representative and available weighted values for mixed components.",
    "summaryEquipment": "List equipment types and sizes, applicable efficiencies and the number and location of special heaters.",
    "summaryLeakage": "Transfer the final required leakage results from the verified test records.",
    "summarySolar": "Show installed solar locations, array capacity, inverter efficiency, tilt and orientation.",
    "summaryReady": "Record the location and dimensions of the designated solar-ready area.",
    "summaryRating": "Report the confirmed energy ratings with and without on-site generation.",
    "summarySimulated": "Include the verified information from both stages of the performance compliance reports.",
    "pdxTurnInside": "Revise the inside edge to meet the confirmed turn radius and recheck the outside edge.",
    "pdxTurnOutside": "Extend the outside edge from the confirmed center and verify the vehicle path.",
    "doorDefaultLite": "Select the door column that matches the verified fraction of glazing.",
    "doorDefaultGap": "Match the default row to the minimum pane spacing and documented gas fill.",
    "doorDefaultCoating": "Verify the coating rating or use a supported emissivity category.",
    "doorDefaultBreakMaterial": "Verify both conductivity and thickness before claiming the break.",
    "doorDefaultRating": "Recalculate from the verified row including all applicable spacer, divider and break adjustments.",
    "pdxAerialAccess": "Obtain approval for the proposed aerial access roads or document an applicable exception.",
    "pdxAerialSprinkler": "Confirm approved automatic sprinkler protection or provide approved aerial access.",
    "pdxAerialAttic": "Resolve combustible concealed attic spaces or use the aerial access route.",
    "pdxAerialStairs": "Verify each exit enclosure rating and correct any shortfall or provide approved aerial access.",
    "pdxAerialSlope": "Reconcile the steepest roof slope with the exception or provide approved aerial access.",
    "pdxAerialRoofAccess": "Obtain approval for roof access from every stairway or use the aerial access route.",
    "pdxAerialHatch": "Verify clear dimensions with the authority and revise the opening or access route.",
    "pdxAerialSignage": "Document and correct the required signs at every stair serving the roof.",
    "pdxAerialStandpipe": "Verify a roof termination when standpipes are required or use the aerial access route.",
    "pdxAerialException": "Resolve each failed exception condition or obtain approval for aerial access.",
    "parkServiceCapacity": "Have the electrical designer verify and correct the lot service rating.",
    "parkServiceAccessory": "Provide and document a suitable means of connecting additional equipment at the lot.",
    "parkServiceFlood": "Confirm the flood datum and have the lowest connections raised to the approved elevation.",
    "parkServiceUpgrade": "Refer the service and energization history to the electrical authority and verify the necessary upgrade.",
    "parkWalkWidth": "Widen the path to the confirmed clear width and check for local obstructions.",
    "parkWalkRunning": "Revise the longitudinal profile and verify any ramps under the applicable structural code.",
    "parkWalkCross": "Reduce the transverse slope and recheck surface drainage.",
    "parkWalkSurface": "Provide a slip-resistant finish and confirm the installed condition.",
    "parkWalkObstruction": "Relocate obstructions or reroute the path to retain the full width.",
    "parkWalkSeparation": "Mark the pedestrian area or separate it from traffic and parking with a protective barrier.",
    "parkWalkRoad": "Reconfigure the walkway to retain the required street or alley width.",
    "parkLightAverage": "Review the lighting design and verify maintained illumination over the entire surface.",
    "parkLightUniformity": "Address dark areas and recheck the maintained distribution using a consistent survey.",
    "parkLightAutomatic": "Verify the photocell and correct dusk and dawn operation.",
    "parkLightResident": "Remove individual resident control of park lighting.",
    "parkLightMaintenance": "Restrict overrides to maintenance by the park owner, operator or contracting utility.",
    "parkLotCoverage": "Review the lot and footprint boundaries and reduce the total occupied area to the allowed share.",
    "travelBasis": "Reconcile the primary function scope and applicable prior alterations in the reviewed period.",
    "travelClaim": "Recheck the full accessible route estimate and cost basis. Resolve the accessible work with the authority.",
    "travelPriority": "Review the unresolved barriers and prioritize the first feasible element providing greatest access.",
    "travelDocuments": "Complete the owner participation record, survey, scheduled improvements and implementation agreement.",
    "travelEquivalent": "Revise the plan to provide at least equivalent barrier removal and obtain a new assessment.",
    "travelReview": "Arrange the due review with the authority and record the outcome.",
    "parkPlayDedicated": "Provide a separate play area and remove incompatible uses.",
    "parkPlaySmallest": "Enlarge each undersized area and verify the revised boundaries.",
    "parkPlayAggregate": "Verify the qualifying dwelling count and expand the total dedicated area.",
    "parkExtentStreetWidth": "Check whether street parking is permitted and widen the affected segment as required.",
    "parkExtentSurface": "Correct drainage and hard surfacing deficiencies along the surveyed segment.",
    "parkExtentTraffic": "Resolve obstructions and restore traffic access.",
    "parkExtentSpaceWidth": "Revise the surveyed space width and check the new layout against setbacks.",
    "parkExtentSpaceLength": "Increase the usable space length and verify the revised layout.",
    "accessAltFloor": "Review the applicable ADA criteria and revise every shortfall before requesting a determination.",
    "accessAltEquivalent": "Resolve the official's findings and request a revised equivalent facilitation determination.",
    "accessAltStatutes": "Restore the affected statutory protections and have the revised proposal reviewed.",
    "accessAltGrounds": "Review full compliance and document any qualifying structural or site constraint with the designer.",
    "accessAltFeasible": "Revise the design to include all technically feasible access and recheck independent duties.",
    "stallSignMain": "Provide the required main sign with the access symbol and permit reservation.",
    "stallSignVisible": "Relocate the sign or remove obstructions to the parking driver's view.",
    "stallSignVan": "Provide the van designation panel with the verified legend.",
    "stallSignBelow": "Mount the full van panel below the primary sign and remeasure both edges.",
    "stallSignChair": "Provide the designated wheelchair user reservation panel and verify its wording.",
    "stallSignReflective": "Provide retroreflective faces for the surveyed parking signs.",
    "stallSignPost": "Mount the required stall panels on the same post and verify aisle signs separately.",
    "homeExhaustCapacity": "Verify the rating point and specify sufficient exhaust capacity for the room and operating mode.",
    "homeExhaustRating": "Document a source-specific exhaust rating under a recognized residential ventilation standard.",
    "homeExhaustPressure": "Verify the fan rating at the specified static pressure and update the submitted airflow.",
    "homeExhaustSound": "Select a quieter fan and verify the applicable rated airflow and mounting exception.",
    "homeExhaustAutomatic": "Provide a timer or another approved automatic control.",
    "homeExhaustOutdoors": "Route the exhaust directly outdoors and check termination location.",
    "homeExhaustCirculation": "Separate sanitary exhaust from return air and neighboring dwelling systems.",
    "homeAirBalance": "Coordinate simultaneous operation and rebalance measured outdoor supply and exhaust.",
    "homeAirControls": "Provide accessible labeled controls with an occupant override.",
    "homeAirDistribution": "Serve each required room directly or revise the design and recalculate the outdoor air rate.",
    "homeAirRuntime": "Adjust control programming and verify the minimum runtime in every required window.",
    "homeAirRate": "Increase outdoor supply and rebalance the system after verifying the selected rate and adjustments.",
    "wiringMvGap": "Add or reposition approved supports and recheck every interval.",
    "wiringMvEnd": "Verify the termination points and secure each end within the allowed distance.",
    "wiringMiGap": "Add or reposition approved supports and recheck every interval.",
    "wiringNmGap": "Add or reposition approved supports and recheck every interval.",
    "wiringNmEntry": "Provide a support closer to each affected enclosure entry.",
    "wiringNmLength": "Shorten the unsupported cable path at the affected entry.",
    "wiringNmEdge": "Correct staple orientation and inspect the cable for damage.",
    "wiringFmcGap": "Add or reposition approved supports and recheck every interval.",
    "wiringFmcEnd": "Verify the termination points and secure each end within the allowed distance.",
    "wiringLfmcGap": "Add or reposition approved supports and recheck every interval.",
    "wiringLfmcEnd": "Verify the termination points and secure each end within the allowed distance.",
    "wiringEntGap": "Add or reposition approved supports and recheck every interval.",
    "wiringEntEnd": "Verify the termination points and secure each end within the allowed distance.",
    "ofcPathCeiling": "Increase finished floor to ceiling clearance and verify the route.",
    "ofcPathHeadroom": "Raise the obstruction or relocate the path and review any required barrier.",
    "ofcPathReduced": "Reduce the combined overhead footprint and resurvey the ceiling.",
    "ofcPathBarrier": "Guard the low area and verify a clear route around it.",
    "ofcPathBarrierEdge": "Lower the barrier edge and confirm its height above the walking surface.",
    "ofcPathAccessible": "Move the obstruction clear of the required accessible width.",
    "ofcPathSurface": "Specify a slip resistant walking surface and verify it in place.",
    "ofcPathAttachment": "Secure the walking surface and reinspect the attachment.",
    "ofcPathUninterrupted": "Remove the interruption or provide a permitted path component.",
    "ofcPathCapacity": "Restore the required width and capacity along the route.",
    "ofcPathConveyance": "Provide independent egress and verify any accessible elevator exception.",
    "ofcWidthComponent": "Verify the referenced minimum and widen the clear span.",
    "ofcWidthStair": "Increase available stair width or review the assigned story load and qualifying systems.",
    "ofcWidthOther": "Increase the clear span or review the assigned load and qualifying systems.",
    "ofcWidthContinuity": "Restore the required capacity and width along the route to the public way.",
    "ofcLoadMinimum": "Recheck the published factor and floor area and increase the design load or document approval.",
    "ofcLoadIncrease": "Reduce the proposed increase or provide more occupiable space and renew the review.",
    "ofcLoadDiagram": "Obtain approval and complete the required diagram submission or posting.",
    "ofcLoadPosting": "Provide visible load information for each intended layout near the designated doorway.",
    "ofcLoadSign": "Install and maintain a permanent legible sign with an approved design.",
    "osscClaimTenantLoad": "Verify the building or tenant load and review assembly classification.",
    "osscClaimRoomLoad": "Check the accessory room area alternative and verify the load.",
    "osscClaimRoomArea": "Check the accessory room load alternative and verify the area.",
    "osscClaimWorshipLoad": "Verify the room load and review separate occupancy treatment.",
    "osscClaimKitchenBusiness": "Recheck the kitchen boundary and evaluate factory classification.",
    "osscClaimLockupLoad": "Verify the combined holding cell load and review the lockup arrangement.",
    "osscClaimEducationCount": "Verify simultaneous attendance and review the appropriate use group.",
    "osscClaimWorshipEducation": "Review the load and classification of the religious education space.",
    "osscClaimDayCareCount": "Check ages, schedule and enrollment and review the small facility provision.",
    "osscClaimDayCareSmall": "Verify the child count and review educational occupancy requirements.",
    "osscClaimKitchenFactory": "Recheck the kitchen boundary and evaluate business classification.",
    "osscClaimBeverageModerate": "Verify alcohol content and review low hazard classification.",
    "osscClaimBeverageLow": "Verify alcohol content and review moderate hazard classification.",
    "ofcProjectionPost": "Reduce the overhang from the post and verify the lowest edge location.",
    "ofcProjectionBetween": "Relocate the suspended edge outside the restricted band or review the post layout.",
    "ofcProjectionHorizontal": "Reduce horizontal reach or move the obstruction away from the circulation path.",
    "ofcProjectionRail": "Reduce the rail projection and verify graspability and clear width.",
    "simpleEnvelopeStories": "Verify the counted stories and select another envelope path if needed.",
    "simpleEnvelopeGross": "Verify gross area and use another envelope path if needed.",
    "simpleEnvelopeCurb": "Increase curb insulation or document an applicable exception.",
    "simpleEnvelopeWindow": "Review the wall schedule and reduce glazing or select another method.",
    "simpleEnvelopeSky": "Reduce skylight area or review an alternative path.",
    "simpleHvacStories": "Verify the story count and review another HVAC path.",
    "simpleHvacGross": "Verify gross area and review another HVAC path.",
    "simpleLightingGross": "Verify gross area and select another lighting path if needed.",
    "simpleLightingUse": "Confirm the use boundaries and review another lighting path.",
    "simpleSystemZone": "Separate the zones or review another HVAC compliance method.",
    "simpleSystemThermostat": "Specify a qualifying changeover or dual setpoint control.",
    "simpleSystemHumidity": "Prevent simultaneous conditioning or document a qualifying heat source.",
    "simpleSystemSetback": "Review the rated capacities and provide the applicable automatic off-hours controls.",
    "simpleSystemOptimum": "Verify design supply flow and provide optimum start control.",
    "simpleSystemBalance": "Add air balancing procedures to the construction documents.",
    "simpleSystemInterlock": "Interlock the thermostats that control equipment serving the same zone.",
    "simpleSystemSupplemental": "Block unnecessary backup operation during steady demand and recovery and verify defrost behavior.",
    "simpleSystemOutdoor": "Restrict auxiliary heat to the last stage below the outdoor cutoff.",
    "worksheetLightInterior": "Reduce total fixture input power below the allowed density or verify another method.",
    "roomLightOfficeShutoff": "Provide automatic vacancy or schedule control or document the low lighting load.",
    "roomLightOfficeManual": "Provide local power reduction and full shutoff.",
    "roomLightOfficeSensor": "Provide occupant sensing with the start mode required for this room.",
    "roomLightOfficeTravel": "Verify occupant sensing, inactivity setback and building vacancy shutoff.",
    "roomLightOfficeGarage": "Review the entire device area, occupant sensing and timed power reduction.",
    "roomLightRetailShutoff": "Provide automatic vacancy or schedule control or document the low lighting load.",
    "roomLightRetailSales": "Program the after-hours reduction and shut off other sales lighting.",
    "roomLightRetailSensor": "Provide occupant sensing with the start mode required for this room.",
    "roomLightRetailDaylight": "Provide continuous daylight dimming in the toplit room.",
    "roomLightRetailTravel": "Verify occupant sensing, inactivity setback and building vacancy shutoff.",
    "roomLightRetailGarage": "Review the entire device area, occupant sensing and timed power reduction.",
    "roomLightSchoolShutoff": "Provide automatic vacancy or schedule control or document the low lighting load.",
    "roomLightSchoolSensor": "Provide occupant sensing with the start mode required for this room.",
    "roomLightSchoolTravel": "Verify occupant sensing, inactivity setback and building vacancy shutoff.",
    "roomLightSchoolGarage": "Review the entire device area, occupant sensing and timed power reduction.",
    "exteriorLightPower": "Confirm the measured lighting area and reduce connected input or review other allowed allocations.",
    "exteriorLightDaylight": "Verify automatic daylight shutoff across the entire zone.",
    "exteriorLightNonoperating": "Program shutoff or sufficient power reduction throughout nonoperating hours.",
    "exteriorLightParkingMotion": "Check mounting heights, sensor coverage, power reduction and the inactivity timer.",
    "dryerLouverPlacement": "Align the louver with the exterior face and adjust the vent setback.",
    "dryerLouverFins": "Increase fin clearance or reduce inclination and verify the worst opening.",
    "dryerLouverDamper": "Provide and verify a backdraft damper at the termination.",
    "dryerLouverSeparation": "Continue matching material and gauge partitions from each vent end to the louver.",
    "dryerLouverCleaning": "Provide cleaning access and show its location and use on the plans.",
    "dryerLouverScreening": "Remove additional screening or obtain a separate determination.",
    "stallHeadProjection": "Move the obstruction back toward the stall head and verify the farthest point.",
    "stallHeadClearance": "Raise the underside and check the finished floor reference.",
    "stallHeadMaterial": "Verify noncombustibility or sprinkler protection accepted by the fire authority.",
    "stallHeadVan": "Keep the obstruction clear of van spaces and associated aisles.",
    "stallHeadCirculation": "Remove conflicts with pedestrian paths, driving and maneuvering areas.",
    "stallHeadImpact": "Provide approved protection against vehicle damage.",
    "serviceBarrierRating": "Verify the rated assembly and applicable structural fire barrier details.",
    "serviceBarrierContinuity": "Complete the vertical separation from the approved base to roof sheathing and verify both joints.",
    "commercialAAVJustification": "Document why the structure or fixture isolation prevents conventional venting.",
    "commercialAAVListing": "Verify the product listing and confirm the listing agency.",
    "commercialAAVStandards": "Verify material, performance and testing evidence with the applicable editions.",
    "commercialAAVInstallation": "Check the waste service and relocate the valve outside any supply or return plenum.",
    "homeAAVWorkmanship": "Verify workmanship, installation instructions, applicable standards and the other plumbing requirements.",
    "homeAAVGrouping": "Recheck the served fixture count and keep multiple fixtures in one group on one level.",
    "homeAAVRating": "Verify the valve rating against the connected vent size.",
    "homeAAVElevation": "Raise the valve relative to the highest served fixture drain and verify both elevation datums.",
    "homeAAVConnection": "Verify the allowable developed length for the connection and shorten the run if necessary.",
    "homeAAVAccess": "Restore access for inspection, maintenance and removal and provide a ventilated location.",
    "homeAAVStack": "Document a compliant stack vent open to outdoor air for every affected plumbing system.",
    "homeAAVProhibited": "Review the waste source and relocate the valve outside supply and return plenums.",
    "homeAAVStandards": "Verify the material standard and qualifying performance listing for this application.",
    "thermostat23Smart": "Verify the qualifying control feature and product criteria or document the required manufacturer control and approval.",
    "grayMarkDurability": "Renew indistinct or temporary markings so they remain recognizable.",
    "grayMarkIdentification": "Verify pipe color, continuous tape, paint, the prescribed legend or an equivalent international symbol.",
    "grayMarkInterval": "Add markings along the run and verify the longest remaining gap.",
    "grayWaterIsolation": "Trace each collection source and isolate the potable system.",
    "grayWaterListing": "Reconcile the system certification and each component approval with the permit record.",
    "grayWaterDischarge": "Keep the discharge inside the served structure or document environmental approval.",
    "grayWaterInstallation": "Identify each manufacturer and reconcile equipment and installation with its listing.",
    "grayWaterTesting": "Verify delivery at the point of use, correct leakage and repeat the flow test.",
    "grayWaterAnchoring": "Verify restraint, installation details, tank fill and joint exposure for a leak inspection.",
    "grayWaterAccess": "Verify venting and a secure access opening suitable for inspection and cleaning.",
    "grayWaterSignage": "Verify permanent capacity information and the required nonpotable identification.",
    "grayWaterOverflow": "Check gravity routing, drainage connection, backflow protection and valve arrangement.",
    "grayWaterSize": "Compare the nominal sizes and resize an undersized overflow.",
    "grayWaterConnections": "Verify the fixture unit calculation and disconnect fittings at every tank connection.",
    "grayWaterMaterial": "Verify durability, water tightness, protection and certification or obtain review of alternate material.",
    "grayWaterValves": "Restore access to every valve and confirm the complete inventory.",
    "liftRoofWidth": "Widen the clear route and verify the narrowest passage.",
    "liftRoofConstruction": "Provide a permanent unobstructed route between the reviewed exit and access point.",
    "liftRoofRailings": "Review both railings against the referenced railing provisions and correct deficiencies.",
    "liftRoofIllumination": "Provide lighting that clearly identifies the elevator access route.",
    "boilerBankPowerSide": "Clear obstructions around the boiler and survey the narrowest side again.",
    "boilerBankPowerBank": "Increase spacing to the closest boiler in this battery or review the applicable installation instructions.",
    "boilerBankHeatingBank": "Increase the separation between the affected heating boilers.",
    "boilerBankManhole": "Clear the entry path above the opening or document the accepted alternate arrangement.",
    "liftRoomSign": "Post and verify the prescribed sign on the outside of every applicable access door.",
    "liftRoomMaterials": "Review the sign, frame and any window insert for durable nonbreakable construction.",
    "liftRoomLighting": "Revise illumination so it covers all floor areas needed for equipment access.",
    "liftRoomEquipment": "Relocate unrelated equipment or document the specific division approval.",
    "liftRoomSecurity": "Relocate unrelated security equipment and verify that retained interfaces and relays serve elevator control exclusively.",
    "homeLiftClearance": "Adjust the enclosure and working space and document the applicable electrical code review.",
    "homeLiftLighting": "Install permanent electric lighting and confirm visibility at every item of equipment.",
    "homeLiftLock": "Provide a lockable entrance and verify it can secure the vacant machine room.",
    "homeLiftOutsideAccess": "Provide a service route from outside the shaft and verify maintenance access.",
    "homeLiftReach": "Resize or relocate the openings and demonstrate service without full entry into the shaft.",
    "homeLiftCeiling": "Relocate the access panel away from the shaft ceiling and recheck service reach.",
    "homeLiftInterlock": "Provide electrical contacts and test each panel open and closed but unlocked before returning the lift to service.",
    "dumbwaiterAccess": "Provide a route for elevator personnel to reach the machinery space from outside the shaft.",
    "dumbwaiterAscent": "Provide a permanent stair or ladder to the high access panel and review the corresponding installation requirements.",
    "dumbwaiterLadder": "Correct the fixed ladder design or installation and document a new Oregon OSHA review.",
    "dumbwaiterStairs": "Correct the stair installation against the referenced elevator stair provision and repeat the inspection.",
    "liftRecallLocation": "Provide a suitable initiating device at this location and confirm its connection to the recall system.",
    "liftRecallDetector": "Use smoke detection or document why local conditions call for a different automatic detector.",
    "liftRecallInstallation": "Correct the installation findings and repeat the applicable fire alarm standard review.",
    "liftRecallOutdoorOperation": "Correct the controls and repeat the recall test for the outdoor lobby devices.",
    "recallControlOmission": "Recheck eligibility, witness both fault responses and review a control unit design if the exception is unavailable.",
    "recallControlPlacement": "Relocate restricted alarm equipment and wiring or obtain review of the specific division approval.",
    "recallControlSeparate": "Verify the existing system limitations and isolate the eligible devices or review a different supervision design.",
    "recallControlAnnunciator": "Relocate the affected annunciator and verify visibility and audibility at its new location.",
    "vesselInstallClearance": "Reconfigure the surrounding space and verify operating, maintenance and internal and external inspection access.",
    "vesselInstallPlates": "Restore access to the affected plates and verify each after installation or insulation work.",
    "vesselInstallWeights": "Update the nozzle load review to include pipe and contents weights.",
    "vesselInstallExpansion": "Document both expansion effects and the wind and seismic assessment at the connected nozzles.",
    "vesselInstallVibration": "Include vibration effects at each connected nozzle in the engineering review.",
    "vesselInstallInstallation": "Resolve the independent piping inspection findings and document the new determination.",
    "pressureHistoryScrap": "Confirm the scrapping disposition and preserve the marked identification in place for inspection.",
    "pressureHistoryCycles": "Complete the cycle history and document inspector verification of record keeping.",
    "pressureHistoryRemote": "Address the rejected equipment results with the inspector and repeat the affected examination.",
    "pressureHistoryAlteration": "Process the reduction as an alteration and verify the applicable records and approvals.",
    "pressureHistoryRerating": "Resolve the findings under the referenced alteration standard and document independent verification.",
    "inspectionCyclePowerInternal": "Reconcile the internal history with the inspector, document any authorized departure and arrange any outstanding inspection.",
    "inspectionCyclePowerExternal": "Reconcile the external history with the inspector, document any authorized departure and arrange any outstanding inspection.",
    "inspectionCycleCastExternal": "Reconcile the external history with the inspector, document any authorized departure and arrange any outstanding inspection.",
    "inspectionCycleSteamInternal": "Reconcile the internal history with the inspector, document any authorized departure and arrange any outstanding inspection.",
    "inspectionCycleSteamExternal": "Reconcile the external history with the inspector, document any authorized departure and arrange any outstanding inspection.",
    "inspectionCycleWaterInternal": "Reconcile the internal history with the inspector, document any authorized departure and arrange any outstanding inspection.",
    "inspectionCycleWaterExternal": "Reconcile the external history with the inspector, document any authorized departure and arrange any outstanding inspection.",
    "inspectionCycleAmmoniaExternal": "Reconcile the external history with the inspector, document any authorized departure and arrange any outstanding inspection.",
    "inspectionCycleAirInternal": "Reconcile the internal history with the inspector, document any authorized departure and arrange any outstanding inspection.",
    "inspectionCycleAirExternal": "Reconcile the external history with the inspector, document any authorized departure and arrange any outstanding inspection.",
    "inspectionCycleBeverageInternal": "Reconcile the internal history with the inspector, document any authorized departure and arrange any outstanding inspection.",
    "inspectionCycleBeverageExternal": "Reconcile the external history with the inspector, document any authorized departure and arrange any outstanding inspection.",
    "inspectionCycleExposedInternal": "Reconcile the internal history with the inspector, document any authorized departure and arrange any outstanding inspection.",
    "inspectionCycleExposedExternal": "Reconcile the external history with the inspector, document any authorized departure and arrange any outstanding inspection.",
    "inspectionCycleResidualExternal": "Reconcile the external history with the inspector, document any authorized departure and arrange any outstanding inspection.",
    "inspectionCycleHazardInternal": "Reconcile the internal history with the inspector, document any authorized departure and arrange any outstanding inspection.",
    "inspectionCycleHazardExternal": "Reconcile the external history with the inspector, document any authorized departure and arrange any outstanding inspection.",
    "inspectionCycleAssemblyInternal": "Reconcile the internal history with the inspector, document any authorized departure and arrange any outstanding inspection.",
    "inspectionCycleAssemblyExternal": "Reconcile the external history with the inspector, document any authorized departure and arrange any outstanding inspection.",
    "pipeWorkTiming": "Reconcile the work and inspection logs with the inspector and obtain directions for any missed examination.",
    "pipeWorkMaterial": "Trace each material to the approved specification and resolve deficiencies with the inspector.",
    "pipeWorkWelding": "Resolve weld discrepancies with the inspector and record the required examinations.",
    "pipeWorkBrazing": "Resolve brazed joint discrepancies and document the inspector's verification.",
    "pipeWorkSupport": "Review support details with the responsible designer and document the inspector's verification.",
    "pipeWorkTests": "Complete the inspector-directed tests and document the results.",
    "pipeWorkProgram": "Document development, certification, maintenance and technical review of the owner-user welding program.",
    "pipeWorkProgramReview": "Obtain and document the program review by the authorized welding inspector.",
    "pipeWorkRepairMaterials": "Resolve material discrepancies with the responsible inspector and retain the repair records.",
    "pipeWorkNotice": "Contact the appropriate inspector about missed notice and confirm the required disposition before proceeding.",
    "pipeWorkProposedReview": "Reconcile the proposal and notice records and obtain direction from the notified inspector.",
    "pipeWorkCompletedInspection": "Arrange the completion inspection with the notified inspector and retain the inspection record.",
    "ductlessDisconnectPower": "Check the indoor power source against the wiring diagram or provide independent disconnection.",
    "ductlessDisconnectControl": "Trace the control circuit to the outdoor unit or review a separate indoor disconnect.",
    "ductlessDisconnectLocation": "Provide an appropriately located outdoor disconnect or use a separate indoor solution.",
    "ductlessDisconnectLocking": "Specify a suitable locking provision for the outdoor disconnect.",
    "ductlessDisconnectEligibility": "Resolve each failed supply and disconnect condition or review an independent indoor disconnect.",
    "panelProtectionIndividualLocation": "Verify individual protection inside the panelboard or on its supply side.",
    "panelProtectionIndividualRating": "Coordinate the protective device rating with the panelboard rating and the served loads.",
    "panelProtectionServiceEligibility": "Verify the service configuration and disconnect grouping or provide individual protection.",
    "panelProtectionSecondBus": "Review the bus arrangement and separate the second bus from the grouped mains.",
    "panelProtectionDualSupply": "Check the two supply devices and their types or select another protection path.",
    "panelProtectionDualRating": "Reconcile the sum of the two main ratings with the panel rating.",
    "panelProtectionDeviceCount": "Review the pole count and redistribute protected circuits or use another protection arrangement.",
    "panelProtectionExistingResidential": "Document existing equipment serving an individual residential occupancy or provide another protection path.",
    "outletProductDamp": "Select a receptacle certified for weather resistance and verify its product documentation.",
    "outletProductWet": "Verify certification for weather resistance or select a suitably certified device.",
    "outletProductIdentification": "Check weather resistance identification on the installed product and replace an unsuitable device.",
    "outletProductTamper": "Confirm the tamper resistance certification or select a certified tamper-resistant device.",
    "pumpProtectionAppliance": "Verify a suitable Class A protection arrangement for the pump and document where it is provided.",
    "pumpProtectionReceptacle": "Check the single receptacle and its warning label or use the ordinary protection path.",
    "solarShutdownFunction": "Provide shutdown for the affected building circuits and verify its operation.",
    "solarShutdownExisting": "Document shutdown for each affected existing system and verify the narrower Oregon scope.",
    "solarShutdownPresence": "Identify at least one qualifying initiation device for this system.",
    "solarShutdownKind": "Verify the disconnect role or provide a suitably certified switch.",
    "solarShutdownInstructions": "Reconcile every initiation device with the equipment instructions.",
    "solarShutdownAccess": "Provide a readily accessible location for each initiation device.",
    "solarShutdownOutdoor": "Locate each required dwelling initiation device outdoors and verify access.",
    "motorProtectionConverter": "Have the electrical designer coordinate required protection outside the output path and verify compatibility.",
    "motorProtectionPoolDrive": "Coordinate protection upstream of the drive and verify the pool motor outlet requirements.",
    "motorProtectionPoolOutlet": "Verify the applicable personnel protection method and its location for the pool motor circuit.",
    "motorProtectionLowVoltage": "Document the motor and supply certifications, contact limit and grounding criteria or provide ordinary protection.",
    "hazardBondProvided": "Have the electrical designer identify and document a bonding means at the reviewed connection.",
    "hazardBondMethod": "Verify connection tightness, hub or device listing and the selected bonding method at this point.",
    "conduitSealPresence": "Review the classified boundary with the electrical designer and provide the required seal.",
    "conduitSealDistance": "Have the electrical designer locate the seal within the selected distance limit and confirm the revised survey.",
    "conduitSealAccess": "Restore access to the seal and confirm the revised installation.",
    "conduitSealIdentification": "Confirm the seal identification covers normal gas passage control or specify a suitable fitting.",
    "conduitSealMigration": "Review the seal design and installation with a qualified designer to minimize migration across the exit.",
    "conduitSealContinuity": "Verify an authorized conduit method over the entire surveyed interval.",
    "conduitSealThread": "Specify and verify a threaded seal connection for the reviewed conduit type.",
    "conduitSealFittings": "Review the run layout and remove intervening fittings or document a qualifying reducer at the seal.",
    "dryerExhaustOutdoors": "Route the discharge outdoors and verify the outlet location.",
    "dryerExhaustOutlet": "Provide a full opening or verify an installation allowed by the manufacturer.",
    "dryerExhaustDamper": "Provide backdraft protection at the termination and check operation.",
    "dryerExhaustScreen": "Specify an unscreened termination and confirm free movement of the damper.",
    "dryerExhaustSpacing": "Add supports and remeasure the longest interval.",
    "dryerExhaustSecured": "Secure the duct and reinspect the installation.",
    "dryerExhaustDirection": "Reorient the insert and verify each joint along the airflow path.",
    "dryerExhaustTape": "Verify the tape listing and seal the affected joints.",
    "dryerExhaustProtrusion": "Use a connection that leaves the duct interior free of fastener projections.",
    "dryerExhaustCavity": "Adjust the cavity or routing to preserve the duct shape.",
    "dryerExhaustSingle": "Provide a single transition length and verify its connections.",
    "dryerExhaustLength": "Shorten the transition or relocate the fixed duct connection and remeasure.",
    "dryerExhaustConcealment": "Move the transition out of concealed construction.",
    "dryerExhaustBlocking": "Coordinate a compliant penetration detail with the fire protection designer and verify unrestricted exhaust.",
    "dryerExhaustMakeup": "Provide and verify a makeup air path sized for the installation.",
    "dryerExhaustCloset": "Size the enclosure opening for the required area and verify the installed dimensions.",
    "exhaustOpeningGravity": "Separate the outlet and intake and remeasure the closest edges.",
    "exhaustOpeningDoor": "Relocate the outlet and verify the closest door opening.",
    "exhaustOpeningWindow": "Relocate the outlet and verify all operable window clearances.",
    "exhaustOpeningMechanical": "Increase the separation or elevation, or verify eligibility for a factory combination fitting.",
    "cookingExhaustProvided": "Provide a qualifying cooking exhaust system and document the equipment selection.",
    "cookingExhaustBroilerHood": "Provide a hood or verify the integral unit listing and label for use without one.",
    "cookingExhaustMetal": "Specify a suitable metal hood and verify sheet thickness.",
    "cookingExhaustThickness": "Select a thicker metal hood and verify the material specification.",
    "cookingExhaustWidth": "Provide a hood at least as wide as the cooking unit and confirm plan coverage.",
    "cookingExhaustCoverage": "Resize or reposition the hood above the full broiler footprint.",
    "cookingExhaustClearance": "Increase separation from the applicable overhead surfaces and remeasure.",
    "cookingExhaustDischarge": "Provide an outdoor duct termination and confirm the route.",
    "cookingExhaustSmooth": "Specify a smooth interior and inspect joints and transitions.",
    "cookingExhaustAirtight": "Correct leakage paths and verify duct tightness.",
    "cookingExhaustBackdraft": "Provide backdraft protection and verify damper operation.",
    "cookingExhaustIndependent": "Provide a separate cooking exhaust route and verify its connections.",
    "cookingExhaustDuctless": "Verify the listing, label, installation instructions, continuous room exhaust and unexcepted natural ventilation or provide ducted discharge.",
    "cookingExhaustMakeup": "Design and document a makeup air path for the system capacity.",
    "cookingExhaustBalance": "Reconcile the design flows and verify the installed balance.",
    "cookingExhaustMakeupDamper": "Document a damper meeting M1503.6.2 and verify the installation.",
    "ductInstallationFastening": "Secure each connection using the applicable construction standard and reinspect.",
    "ductInstallationSealing": "Seal the affected joints and seams with a compatible permitted system.",
    "ductInstallationTape": "Use a permitted seal at metal joints and verify the replacement connection exception separately.",
    "ductInstallationSpacing": "Reduce the unsupported interval or obtain review of an alternative support method.",
    "ductInstallationStrap": "Provide wider qualifying metal straps and confirm the narrowest bearing width.",
    "ductInstallationGauge": "Verify 18-gauge metal straps or document an approved alternative.",
    "ductInstallationWire": "Provide galvanized 12-gauge support wire or an approved alternative.",
    "ductInstallationFactory": "Match supports to the UL 181 listed duct instructions and record the installation.",
    "ductInstallationFibrous": "Reconcile supports with the applicable SMACNA or NAIMA fiberglass construction standard.",
    "ductInstallationWeather": "Protect outdoor ductwork against exposure and verify the installed system.",
    "ductInstallationFireblock": "Revise the covering detail at the wall or floor and recheck fireblocking.",
    "ductInstallationEarth": "Increase the clear gap and verify whether approved groundcover qualifies for the reduced limit.",
    "ductInstallationFlood": "Coordinate the duct elevation or protection with the administrator and recheck R322.1.6.",
    "ductInstallationEnvelope": "Move the duct inside the envelope or verify a qualifying N1105.3 exception.",
    "ductInstallationProtection": "Review the penetration under OMSC 607 where R302.4 does not govern and revise the detail.",
    "buriedDuctMaterial": "Specify an approved underground duct material and document its acceptance.",
    "buriedDuctPlasticHeat": "Reduce the design temperature or select another approved system.",
    "buriedDuctCorrosion": "Obtain approval for corrosion protection or provide full concrete encasement with adequate cover.",
    "buriedDuctInstructions": "Reconcile construction with the applicable duct or coating instructions and reinspect.",
    "buriedDuctPlasticClass": "Verify cell class 12454-B under the specified ASTM route and replace unsuitable material.",
    "buriedDuctPlasticLoading": "Review ASTM D2412 evidence and provide a suitable product.",
    "buriedDuctDrainSlope": "Correct the slope and verify drainage along the run.",
    "buriedDuctDrainAccess": "Provide access to the drainage point and document its location.",
    "buriedDuctSealed": "Arrange inspection of the concealed work and verify sealing before cover.",
    "buriedDuctSecured": "Review the buried work with the inspector and verify fastening before cover.",
    "buriedDuctTested": "Coordinate remedial testing with the inspector and document the sequence.",
    "cavityAirNewUse": "Provide an independent duct or plenum or document a specific M1601.1.1 allowance.",
    "cavityAirGypsumHeat": "Reduce design temperature or provide a suitable non-gypsum air path.",
    "cavityAirCondensation": "Eliminate condensation exposure or revise the air path material.",
    "cavityAirSupply": "Use a separate supply duct and isolate the cavity from supply airflow.",
    "cavityAirRated": "Move the air path outside the rated cavity and verify assembly integrity.",
    "cavityAirLevels": "Separate the paths by floor or use an independent duct.",
    "cavityAirPenetrations": "Review the affected floor penetrations and restore required protection.",
    "cavityAirBlocking": "Fit fireblocking at adjacent concealed spaces and verify R302.11.",
    "cavityAirLeakage": "Seal unintended paths into the cavity and verify the isolation.",
    "cavityAirCrawl": "Provide a separate supply or return path and discontinue crawlspace plenum use.",
    "returnAirSizing": "Resize the opening to the applicable manufacturer instructions, Manual D or an approved design.",
    "returnAirDwelling": "Isolate return and discharge paths by dwelling and verify all served spaces.",
    "combustionAirElevation": "Raise the opening to the verified R322 elevation and recheck datum alignment and ventilation.",
    "ventEnclosureEnclosed": "Enclose the affected vent sections and verify continuity through each occupied or storage area.",
    "ventEnclosureContact": "Revise the enclosure to prevent personal contact and verify access conditions.",
    "ventEnclosureDamage": "Provide protective enclosure details suited to the room use and confirm coverage.",
    "oilVentDevice": "Have a qualified installer provide compatible blocked vent protection and document the device assignment.",
    "oilVentCutoff": "Have the qualified installer correct the safety interlock and document its operation.",
    "oilVentReset": "Specify a compatible device with manual reset and document the approved configuration.",
    "oilVentInstallation": "Have the installer reconcile the device installation with the manufacturer instructions.",
    "poweredEquipmentListed": "Select equipment listed for the intended application and verify the listing record.",
    "poweredEquipmentLabeled": "Obtain correctly labeled equipment and confirm the marking covers the intended application.",
    "poweredEquipmentInstallation": "Reconcile the permanent equipment installation with the manufacturer instructions and reinspect.",
    "stationaryGeneratorLocation": "Obtain approval for the proposed location or relocate the generator to an approved site.",
    "stationaryGeneratorListing": "Reconcile the installation with the applicable listing and document the corrected arrangement.",
    "stationaryGeneratorInstructions": "Have the installer correct the documented discrepancies and confirm the applicable instructions.",
    "stationaryGeneratorElectrical": "Resolve the electrical findings with the responsible electrical professional and record the follow-up inspection.",
    "kilnCanopy": "Have the installer verify direct overhead placement or document an applicable alternative.",
    "kilnSupports": "Specify noncombustible supports and verify the complete support assembly.",
    "kilnHeight": "Adjust the hood height and remeasure from the kiln top to the opening.",
    "kilnArea": "Increase the clear opening area and verify its placement above the kiln.",
    "kilnDuctArea": "Increase the minimum duct area for the measured opening and verify the full run.",
    "kilnVertical": "Correct the gravity duct route and inspect the outdoor termination.",
    "kilnConstruction": "Reconcile duct construction with the approved hood assembly.",
    "kilnShield": "Provide rain protection that preserves the full outlet area.",
    "kilnDuctSupports": "Inspect each section and provide the missing noncombustible support.",
    "kilnMakeup": "Have the ventilation designer balance the room supply and exhaust at the same operating point.",
    "kilnMaterial": "Review the specified sheet thickness with the installer or document an approved equivalent.",
    "kilnOutlet": "Review the nearest opening and property line and adjust the outlet position.",
    "kilnRise": "Recheck the surveyed building portions near the outlet and revise the termination elevation.",
    "kilnSeparation": "Increase clearance to the nearest combustible surface or submit the reduction details for review.",
    "commonVentFloor": "Reconfigure the venting by dwelling floor or document the engineered system exception.",
    "commonVentOffset": "Revise inlet placement and verify the offset across the entire openings.",
    "commonVentPressure": "Have the vent designer separate the incompatible draft paths and verify operating pressures.",
    "commonVentMixed": "Separate the fuel paths or document product authorization for this arrangement.",
    "commonVentSmaller": "Review available headroom and combustible clearances and revise the entry order.",
    "commonVentPilot": "Have the responsible installer verify compatible pilot protection or redesign the shared arrangement.",
    "commonVentEntry": "Review gas and liquid entry elevations or provide a suitable joining fitting at the chimney.",
    "chimneySafety": "Refer the chimney to a qualified professional for Chapter 10 reconstruction or approved factory-built replacement and reinspect.",
    "chimneyExposure": "Have the installer and building official resolve liner requirements for the exposed chimney.",
    "chimneyCondensate": "Provide the approved liner and obtain installation verification.",
    "chimneyUpper": "Review effective liner sizing and connector areas together with the vent designer.",
    "chimneyLower": "Have the designer check the largest connector and the combined area and resize the vent system.",
    "chimneyPassage": "Resolve the passageway findings with the responsible reviewer and document the corrected condition.",
    "chimneyCleanout": "Check the entry elevation and cleanout or verify the constrained installation and adjacent capped tee.",
    "hydronicStaticLoad": "Have the designer check hydrostatic effects through the verified flood elevation.",
    "hydronicDynamicLoad": "Review flood flow forces and revise the piping restraint design.",
    "hydronicBuoyancy": "Verify uplift and revise the piping restraint design.",
    "hydronicLoopStatic": "Verify the ground loop design against the administrator-confirmed flood elevation.",
    "hydronicLoopDynamic": "Have the engineer review flood flow effects on the loop and revise the design.",
    "hydronicLoopBuoyancy": "Review buoyancy effects on the loop and revise the anchorage.",
    "hydronicPriorTest": "Verify the pre-pour test sequence with the inspector and resolve any missed inspection before relying on the installation.",
    "hydronicPour": "Review the full pour log with the installer and inspect the circuit for damage before acceptance.",
    "oilStorageQuantity": "Reconcile the indoor inventory and reduce storage or document a conforming space or water heating installation.",
    "oilTankListing": "Verify the tank identification and select a listed product for the intended use.",
    "oilTankLabel": "Obtain the required product identification from the listing organization or replace the tank.",
    "oilTankIndoor": "Resolve the indoor tank product standard with the responsible reviewer.",
    "oilTankSupports": "Have the designer provide rigid noncombustible support and inspect the installed assembly.",
    "oilTankStability": "Have the designer address movement and settlement for the loaded tank.",
    "oilTankFoundation": "Obtain a foundation protection or revised excavation design from the responsible engineer.",
    "residentialHeaterFlood": "Review heater and control locations with the floodplain administrator and resolve the protection findings.",
    "residentialHeaterInstructions": "Have the installer reconcile the installation with the applicable instructions.",
    "residentialHeaterPlumbing": "Resolve the referenced plumbing and residential findings with the responsible reviewers.",
    "residentialHeaterAttic": "Verify the attic access and service provisions and correct the documented deficiencies.",
    "residentialHeaterGas": "Resolve the fuel gas review for this heater with the qualified installer.",
    "residentialHeaterElectric": "Verify the domestic electric product certification and resolve the discrepancy.",
    "residentialHeaterOil": "Verify the oil heater product certification and resolve the discrepancy.",
    "residentialHeaterSolar": "Resolve both the solar thermal installation and product findings.",
    "residentialHeaterSolid": "Verify the solid fuel heater product certification and resolve the discrepancy.",
    "residentialHeaterPoolInstructions": "Reconcile the installation with the applicable manufacturer instructions.",
    "residentialHeaterPoolOil": "Verify the oil pool heater certification for this use.",
    "residentialHeaterPoolElectric": "Verify the electrical heater certification for the intended application.",
    "residentialHeaterHeatPump": "Provide a compatible heat pump with a verified product standard for this service.",
    "solarLoopRelief": "Provide suitable relief protection and have the installation reviewed.",
    "solarLoopIsolation": "Revise the piping arrangement and verify relief access in every valve configuration.",
    "solarLoopIndirectValve": "Select a conforming relief valve and document the independent standards review.",
    "solarLoopPressure": "Have the designer coordinate the collector rating and valve setting and verify both records.",
    "solarLoopWinter": "Provide freeze protection for the local design temperature and verify performance.",
    "solarLoopFreezeStandard": "Correct the freeze protection design and renew the independent standards review.",
    "solarLoopDrainBack": "Correct the drain-back installation and verify the referenced subsection.",
    "solarLoopFreezeValve": "Correct the freeze protection valve arrangement and document its installation review.",
    "solarReadyPanelSize": "Provide a square metal junction box meeting both dimensions and confirm its size.",
    "solarReadyPanelMetal": "Provide the required metal box and metal cover.",
    "solarReadyDistance": "Relocate the box within the allowed horizontal or vertical separation.",
    "solarReadyRaceway": "Provide a continuous nonflexible metal route with a pull string.",
    "solarReadySize": "Select a raceway with an adequate nominal size.",
    "solarReadyAtticAccess": "Provide access to the attic termination and verify the approach.",
    "solarReadyClearance": "Move the termination to a location with sufficient vertical clearance.",
    "solarReadyAtticSize": "Provide an attic box meeting both minimum dimensions.",
    "solarReadyAtticMetal": "Provide a metal box with a suitable cover at the attic endpoint.",
    "solarReadyInsulation": "Raise the attic junction box above the finished insulation by the required distance.",
    "solarReadyMarking": "Apply the prescribed attic solar marking and verify it on site.",
    "solarReadyReservation": "Reserve sufficient space for a future dual-pole solar breaker.",
    "solarReadyLabel": "Apply the corrected future solar label to the reserved breaker space.",
    "pvLocationZoning": "Resolve the siting conflict with the municipality and document the revised layout.",
    "pvLocationFlood": "Correct the installation against the reviewed flood criteria and verify the result.",
    "pvLocationEgress": "Relocate the PV components and verify the entire egress route.",
    "pvLocationEscape": "Clear the affected opening and verify access for escape and rescue.",
    "pvLocationLight": "Revise the layout and verify lighting for the affected space.",
    "pvLocationVentilation": "Clear the affected openings and verify ventilation performance.",
    "pvLocationFeatures": "Clear the affected vent, skylight, drain or other feature and verify operation.",
    "pvLocationEquipment": "Reposition the array or equipment and remeasure the full service perimeter.",
    "pvLocationMechanical": "Correct the mechanical installation and document the follow-up review.",
    "pvLocationDrainage": "Restore drainage paths and verify runoff across the roof.",
    "pvLocationValleySupports": "Move supports and penetrations beyond the restricted strip on both sides of the valley.",
    "pvLocationValleyHeight": "Raise or relocate the affected module or rack and recheck the permitted extension.",
    "pvPathSides": "Provide sufficient unobstructed width on three eligible sides or verify an applicable exception.",
    "pvPathSupport": "Relocate the path over verified support or obtain an approved structural revision.",
    "pvPathBottom": "Relocate the path away from the lower edge and recheck the available sides.",
    "pvPathRidge": "Move the array to preserve clear access along both sides of each horizontal ridge.",
    "pvPathTraverse": "Provide a supported clear route from ridge to eave and verify its minimum width.",
    "pvPathIntermediate": "Separate the array sections with adequately wide intermediate paths.",
    "pvPathSpacing": "Add intermediate routes to break up long runs including offset modules.",
    "pvPathBlocks": "Divide the oversized section with an additional intermediate route.",
    "pvPathCutouts": "Provide a cutout beside each intermediate path and verify coverage.",
    "pvPathReach": "Add or redistribute adjacent cutouts to cover the full route.",
    "pvPathValley": "Relocate the affected path clear of the valley low point.",
    "pvPathDisconnect": "Move the disconnect clear of the required route and verify electrical access.",
    "pvPathJunction": "Relocate the junction box outside the reviewed routes.",
    "pvPathCombiner": "Relocate the combiner box clear of all required paths.",
    "pvPathGutters": "Reroute the electrical gutter outside the required paths.",
    "pvPathRaceways": "Reroute raceways outside required paths or verify appropriate bridges on a flat roof.",
    "pvRoofModuleListing": "Verify the approved module listing and labeling combination or select a conforming product.",
    "pvRoofInverter": "Select a listed and labeled inverter and retain the product record.",
    "pvRoofRack": "Document a recognized certification and installation, professional design, approved field evaluation or official approval.",
    "pvRoofCorrosion": "Specify approved corrosion-resistant components for exposed locations.",
    "pvRoofSnow": "Obtain a site-specific structural design review.",
    "pvRoofExposure": "Confirm the site exposure and use the engineered route where necessary.",
    "pvRoofFraming": "Verify the framing layout and obtain a structural review if the spacing exceeds the prescriptive limit.",
    "pvRoofStructure": "Review light framing, spans, bracing, hips, valleys and material assumptions with the structural designer.",
    "pvRoofCovering": "Verify the covering and layers or obtain a site-specific design.",
    "pvRoofLoad": "Confirm the complete installed weight and obtain a structural design for the proposed load.",
    "pvRoofHeight": "Review module standoff and support geometry with the designer.",
    "pvRoofInstallation": "Verify the applicable mounting detail and attachment design or submit an engineered alternative.",
    "pvRoofDirect": "Coordinate the attachment layout with verified framing or blocking.",
    "pvRoofSpacing": "Recheck edge zones, snow and wind, then revise the attachment layout or obtain a structural design.",
    "pvRoofSeam": "Verify the seam and clamp arrangement with the roof designer.",
    "pvRoofClampRange": "Revise the clamp layout and check the spacing along each seam.",
    "pvRoofClampArea": "Reduce the spacing in the controlling clamp bay and recheck uplift capacity.",
    "pvRoofUplift": "Check the allowable uplift rating at the proposed spacing and select an adequate clamp.",
    "pvRoofSteel": "Verify the roof panel material and minimum steel thickness.",
    "pvRoofPanelWidth": "Verify panel width and the structural attachment design.",
    "pvRoofFasteners": "Check the roof panel screw size and spacing against the applicable detail.",
    "pvRoofSheathing": "Verify nominal sheathing thickness and edge and field fastening.",
    "pvRoofLoadCases": "Verify dead, snow and applicable live loads for the affected roof portions.",
    "pvRoofWind": "Recheck the site conditions and wind resistance of the modules and supports.",
    "pvRoofFire": "Verify the required roof classification and select an appropriate PV assembly.",
    "pvRoofPenetrations": "Correct the flashing and sealing and verify each penetration.",
    "gasRegulatorImpact": "Have the installer provide approved impact protection and document the inspection.",
    "gasRegulatorOpening": "Revise the discharge location and resurvey all lower openings against the selected unit basis.",
    "gasRegulatorHazard": "Have the installer relocate the termination and verify separation in every direction from each affected receptor.",
    "gasRegulatorVentReview": "Resolve the documented findings under G2421.4 and G2421.4.1 with the reviewer.",
    "gasRegulatorMaterial": "Select a permitted material and document the G2414 review.",
    "gasRegulatorSize": "Have the installer check the connection schedule and resize undersized sections.",
    "gasRegulatorOutlet": "Route the vent to an approved exterior location and recheck its clearances.",
    "gasRegulatorIndependent": "Provide a dedicated independent route and verify the entire run.",
    "gasRegulatorLength": "Revise the route to satisfy the applicable instructions and verify its length again.",
    "gasHoldActivation": "Refer the service record and approval history to the utility and building official.",
    "gasHoldVisual": "Refer the inspection record to the building official for resolution.",
    "gasHoldRough": "Resolve the recorded timing, sizing, materials or installation deficiency with the inspector.",
    "gasHoldFinalStage": "Reconcile concealment and attachment milestones with the final inspection record.",
    "gasHoldInstrument": "Refer the instrument and calibration documentation to the responsible inspector.",
    "gasHoldIsolation": "Refer the validity of this record to the responsible inspector.",
    "gasHoldGauge": "Have the inspector reconcile the instrument identification and service classification.",
    "gasHoldListing": "Resolve the instrument listing or labeling discrepancy with the reviewer.",
    "gasHoldPressure": "Refer the recorded minimum, service classification and welded status to the inspector.",
    "gasHoldDuration": "Refer the actual hold timestamps and test record to the inspector.",
    "gasHoldDrop": "Refer the pressure loss observation and supporting record to the responsible official.",
    "gasPipeBonding": "Resolve the documented finding with the electrical reviewer under the applicable electrical edition.",
    "gasPipeMarking": "Verify the identification exception or obtain an accepted identification record for the pipe length.",
    "gasPipeStandards": "Reconcile the product certification and performance record against G2414 with the reviewer.",
    "gasPipeSizing": "Provide the applicable sizing calculation, listed system instructions or approved sizing method.",
    "gasPipeSealant": "Refer the joint detail to the installer and obtain a verified correction.",
    "gasPipeSealProperties": "Check the product data for hardening, gas resistance and compatibility with both joined materials.",
    "gasPipeConcealed": "Obtain the fitting listing or have the installer revise the concealed fitting detail.",
    "gasPipeZinc": "Refer the corrosion protection design to the reviewer for an independent qualifying method.",
    "gasPipeCorrosion": "Review material suitability, coating details or the monitored cathodic protection program with the designer.",
    "gasPipePlasticLocation": "Reconcile the segment location and exception review with the responsible designer.",
    "gasPipeFootprint": "Check the exception record and have the designer resolve the conflicting route.",
    "gasPipePressure": "Reconcile the service record and material selection with the responsible designer.",
    "gasPipeSupports": "Have the designer verify the support selection and capacity for this pipe.",
    "gasPipeVibration": "Obtain a corrected support layout and verify vibration control with the reviewer.",
    "garageApplianceAnchorage": "Have the installer reconcile the fastening detail and approval with the reviewer.",
    "garageApplianceMechanicalIgnition": "Confirm the applicable exception or have the installer revise the ignition source elevation.",
    "garageApplianceBarrier": "Verify vehicle paths and obtain an approved protection design for this location.",
    "garageApplianceDesignedVentilation": "Reconcile the approved design and documented air provision with the mechanical reviewer.",
    "garageApplianceListing": "Verify product listing and labeling for this application or document the alternative approval and evaluation.",
    "garageApplianceTrussDesign": "Refer the alteration to the structural designer and obtain approval of the nonprescriptive design.",
    "garageApplianceTrussCapacity": "Have the structural designer verify capacity for the revised load.",
    "garageApplianceWood": "Obtain the applicable manufacturer recommendation or a design addressing the specific alteration.",
    "garageApplianceDesignedAir": "Review the approved method and documented combustion, ventilation and dilution air with the designer.",
    "garageApplianceGasIgnition": "Verify the fuel gas exception and revised ignition elevation with the installer.",
    "garageApplianceClearance": "Review the measured appliance height and vehicle impact protection options with the building official.",
    "gasMakeupInterference": "Provide makeup air and verify appliance operation under the reviewed exhaust conditions.",
    "gasMakeupDestination": "Route makeup air to the affected area and confirm delivery.",
    "gasMakeupQuantity": "Increase the available supply and verify the two flows under matching conditions.",
    "gasMakeupDuct": "Increase the clear duct diameter or document an equivalent area for separate review.",
    "floodServiceElevation": "Raise the equipment or have the protected installation reviewed under the applicable exception.",
    "floodServiceMount": "Move the mounting to a suitable independent support and confirm the revised load path.",
    "floodServicePenetration": "Reroute the service away from breakaway walls and verify routing on site.",
    "floodServiceWater": "Prevent both water entry and accumulation throughout the design flood or elevate the item.",
    "floodServiceLoads": "Review static and moving water loads and uplift with the designer or elevate the item.",
    "floodServiceGasElevation": "Raise the furnace or submit the applicable gas and flood provisions for exception review.",
    "floodServiceCoastalTank": "Raise the tank to the verified coastal elevation and review its support.",
    "floodServicePlatform": "Document a cantilever, knee bracing to the building or a qualifying foundation.",
    "floodServiceTank": "Raise the tank or verify anchorage against flotation, collapse and sideways displacement.",
    "homeOutdoorSupport": "Provide a suitable foundation or pad. Verify grade clearance, support capacity and installation instructions.",
    "homeOutdoorAttachment": "Check the installed model and revision, then correct the support and fastening to match its installation instructions.",
    "hpwhInstructions": "Correct the drain installation against the instructions for the installed water heater.",
    "hpwhDisposal": "Reroute the drain to an appropriate endpoint or obtain approval for the proposed destination.",
    "hpwhFreeze": "Protect the full exposed run and verify trace coverage against the installation instructions.",
    "hpwhOutlet": "Extend the heat tracing from the inside face of the penetration through the exterior termination.",
    "hpwhCold": "Apply the cold-climate instructions for the unit and recheck the termination location.",
    "adaTransferSize": "Verify both finished wall dimensions and adjust the layout to the specified size.",
    "adaTransferEntry": "Reposition the opening on the shower face and increase its unobstructed width if necessary.",
    "adaTransferClearance": "Clear the floor area and measure from the control wall along the opening.",
    "adaRollInSize": "Increase the deficient clear span between finished faces and verify both centerline measurements.",
    "adaRollInEntry": "Restore the clear opening on the long face and remove encroaching fittings.",
    "adaRollInClearance": "Provide unobstructed floor space along the open face and verify both dimensions.",
    "adaAlternateSize": "Verify the fixed distance inward and extend the long span if needed.",
    "adaAlternateEntry": "Provide the clear opening at an end of the long side.",
    "adaShowerBars": "Review mounting, wall coverage, seat conflicts and alignment for this shower type.",
    "adaSeatHeight": "Adjust the seat top elevation relative to the finished bathroom floor.",
    "adaSeatPosition": "Verify the mounting wall and extend the seat toward the compartment entry.",
    "adaSeatRectangle": "Check the seat projection and both wall gaps against the finished faces.",
    "adaSeatLShape": "Correct the seat projection or return and remeasure from each finished wall.",
    "adaSeatStrength": "Have the designer review the seat, fixings and support under both required load cases.",
    "adaShowerSeat": "Provide the required seat type and verify its support and geometry against section 610.",
    "adaShowerOperation": "Correct the control operation and repeat the section 309.4 inspection.",
    "adaTransferControls": "Move all fittings onto the wall opposite the seat and verify heights and reach toward the opening.",
    "adaRollInControls": "Locate controls above the bar and check height and any required reach from the seat wall.",
    "adaAlternateControls": "Recheck the wall choice, grab bar clearance and reach from the seat or entry.",
    "adaShowerSpray": "Verify hose reach, both spray modes, shutoff behavior and unobstructed bar use.",
    "adaShowerWater": "Have the delivery temperature setting and limiting device checked and retest at the outlet.",
    "adaShowerThreshold": "Lower the transition if needed and verify its finished profile for the selected layout.",
    "adaShowerEnclosure": "Reposition the enclosure to preserve control access and the transfer path.",
    "adaUrinalHeight": "Check the fixture configuration and lower a high wall-hung rim or replace the fixture.",
    "adaUrinalDepth": "Select a deeper fixture and verify the installed projection.",
    "adaUrinalFloor": "Provide an unobstructed forward approach, correct the floor surface and check any additional recess width.",
    "adaUrinalControls": "Confirm an accessible manual control with suitable reach and activating force or use an automatic flush.",
    "insulationProduct26": "Match the installed assembly to its listing and correct deviations from the installation instructions.",
    "insulationBatt26": "Refit the batt against the verified warm face without gaps.",
    "insulationExposure26": "Provide compatible protection against physical damage and solar exposure.",
    "insulationAccess26": "Reroute access or provide a supported path that preserves insulation.",
    "insulationVapor26": "Resolve the installation deficiency identified during the vapor retarder inspection.",
    "insulationCover26": "Provide ground cover throughout the affected crawl space and recheck the installation.",
    "adaBasinFloor": "Check the approach direction, adjoining route and unobstructed floor area. Count only usable space beneath the fixture.",
    "adaBasinAlcove": "Widen the recess or reduce its depth and resurvey the clear approach.",
    "adaBasinKnee": "Move the apron, bowl or obstructions to clear the required knee profile.",
    "adaBasinToe": "Clear the toe area and check its depth against the knee profile.",
    "adaBasinCabinet": "Make the cabinet removable independently and finish the floor and wall behind it.",
    "adaBasinHeight": "Check the higher front edge, adjust the mount and verify any required plumbing connections.",
    "adaBasinFaucet": "Adjust or replace the control for low-force one-handed use without tight grasping, pinching or twisting.",
    "adaBasinMetering": "Adjust the valve timing or replace the metering mechanism and retest.",
    "adaBasinPipes": "Insulate or reposition exposed piping and eliminate sharp or abrasive surfaces.",
    "adaToiletLocation": "Check the approach side and move the fixture centerline or partition into the reported range.",
    "adaCompartmentWidth": "Move the side partition to provide the required clear width and verify the door and toe clearances.",
    "adaCompartmentDepth": "Confirm the toilet mounting and move the front partition to provide the required depth from the rear wall.",
    "adaToiletClearance": "Move partitions or obstructions to provide the reported width and depth.",
    "adaToiletOverlap": "Relocate the conflicting element and verify the remaining overlaps.",
    "adaToiletSeat": "Adjust the installed seat height and use a seat without automatic spring return.",
    "adaToiletSideBar": "Verify the mounting and extend or reposition the side bar relative to the rear wall.",
    "adaToiletRearBar": "Check both spans from the fixture centerline and adjust the bar and mounting.",
    "adaToiletFlush": "Provide a suitable flush control on the open side and verify any manual operation.",
    "adaToiletDispenser": "Check the centerline from the fixture front, outlet height, grab bar clearance and continuous feed.",
    "adaMirrorHeight": "Lower the reflecting edge or install a taller mirror and remeasure from the finished floor.",
    "adaShelfHeight": "Move the shelf surface into the reported range and recheck the floor datum.",
    "lavatoryRate26": "Choose a faucet with a lower verified flow at the required test pressure and confirm product eligibility.",
    "urinalVolume26": "Verify the matching fixture and flush device and select a qualifying water-efficient combination.",
    "kitchenRate26": "Select a qualifying lower-flow fitting and verify the rating under the required test conditions.",
    "insulationAttic26": "Review the application method and attic geometry and document a qualifying installation.",
    "insulationDepth26": "Correct the marker layout and lettering or obtain the required installed foam certification.",
    "insulationVent26": "Have a qualified installer restore the clearance and permanent noncombustible sleeve.",
    "insulationRecess26": "Confirm the contact rating and correct the selected fixture or enclosure detail.",
    "insulationBaffle26": "Provide durable rigid baffles and clear the ventilation paths.",
    "insulationBuried26": "Review the wall assembly and correct the affected protection or drainage detail.",
    "insulationHatch26": "Match the verified ceiling insulation requirement and complete horizontal hatch seals.",
    "insulationDam26": "Install a permanent retainer to prevent spillage and preserve insulation depth.",
    "insulationDoor26": "Select a door meeting the applicable exterior door rating.",
    "insulationStair26": "Recheck the opening and use a suitably rated stair with a continuous perimeter seal.",
    "envelopeLabel26": "Provide the verified product label in the required position through inspection.",
    "envelopeSolarium26": "Obtain a consolidated label identifying every glazed surface.",
    "envelopeAlteration26": "Select lower transmittance units or document an applicable architectural exception for review.",
    "envelopeHeaders26": "Increase insulation within the affected header group and verify the actual assembly.",
    "envelopeBelowGrade26": "Extend the insulation across the full required wall height and check transitions.",
    "envelopeCeiling26": "Revise the edge framing and restore insulation across the ceiling and its interruptions.",
    "envelopePerimeter26": "Restore continuous perimeter insulation and verify the run and burial along every edge.",
    "envelopeHydronic26": "Complete the underside layer and verify its lowest thermal resistance.",
    "simAnnual26": "Reduce modeled heating, cooling or water heating demand and rerun both designs on the same basis.",
    "simEnvelope26": "Improve the envelope and recheck both totals against the prescriptive baseline.",
    "simTool26": "Document the required capabilities and obtain approval for this use before rerunning the model.",
    "simInputs26": "Replace the affected inputs with approved data and rerun both designs.",
    "simVendor26": "Verify the software version and obtain its public testing and disclosure evidence.",
    "simPermit26": "Complete the proposed report and document site-specific or worst-case assumptions.",
    "simOccupancy26": "Reconcile installed features against the inspection and complete the final analysis.",
    "airContinuity26": "Trace the thermal boundary and restore barrier continuity and correct placement at insulation.",
    "airSealant26": "Replace the sealing treatment with an approved air seal and reinspect.",
    "airJoints26": "Repair the affected joints or penetrations and verify approval of the sealing method.",
    "airBlower26": "Find the leakage paths, repair them and repeat the dwelling test.",
    "airDuctTest26": "Correct envelope leaks and repeat the required test before relying on this exception.",
    "airPlate26": "Complete the junction with an approved sealing material and verify continuity.",
    "airGeneral26": "Align the barrier with the envelope and close the gaps at seams and transitions.",
    "airCeiling26": "Align the soffit barrier with the insulation and close the gaps.",
    "airAttic26": "Fit continuous gaskets and seal the access assembly.",
    "airWalls26": "Locate and seal the affected plate connections or penetrations.",
    "airKnee26": "Restore the air seal along the knee wall.",
    "airRim26": "Include the rim assembly in the envelope and continue the barrier across it.",
    "airFloor26": "Extend the air barrier across exposed edges and check the transitions.",
    "airShaft26": "Detail a compatible approved seal and verify fire and flue clearances.",
    "airGarage26": "Seal the separation and confirm that required fire protection remains intact.",
    "airLights26": "Use a compatible listed detail to seal the fixture to the finish.",
    "airBath26": "Install the barrier between the fixture and exterior wall and verify continuity.",
    "airBoxes26": "Provide the backing barrier or a compatible sealed box and recheck the installation.",
    "airBoots26": "Seal each affected boot to the penetrated surface and check the joint.",
    "backupLockout26": "Have the controls specialist correct the lockout sequence and verify it under normal load.",
    "backupEvent26": "Review staging, controller faults and utility signals, then retest the corrected sequence.",
    "openingRate26": "Select a product with a verified lower leakage rating and confirm the test basis.",
    "openingTest26": "Obtain a matching independent accredited test report using an accepted method.",
    "openingListing26": "Verify the product identity and obtain matching manufacturer listing and label evidence.",
    "openingSeal26": "Verify frame seals and approval, then address the chosen inspection or dwelling test result.",
    "openingGlass26": "Specify a conforming unit certified under an accredited program and verify the installed product.",
    "eriScore26": "Improve the design and rerun the rating without on-site generation.",
    "eriEnvelope26": "Reduce envelope heat transfer and recalculate both designs on the same basis.",
    "eriVerification26": "Arrange verification through the building official or an approved inspection agency.",
    "eriSoftware26": "Document approval or recalculate with an approved rating tool.",
    "eriPermit26": "Complete the permit report and document the site or worst-case design basis.",
    "eriOccupancy26": "Reconcile site records and complete the as-built report before occupancy review.",
    "adaDoorHardware": "Reposition the operable part within the height limits and check the hardware again.",
    "adaDoorCloser": "Adjust the closer and repeat the timed test.",
    "adaDoorSpring": "Adjust the spring hinge and retest closure.",
    "adaDoorForce": "Adjust the hardware and measure the sustained force again.",
    "liftPowerGfci": "Verify the location and sump exception, then provide a listed receptacle of the required protection class.",
    "liftPowerRemote": "Have a qualified designer remove the conflicting control and verify local operation.",
    "liftPowerOpening": "Verify the elevator, sprinkler locations, timing and fire alarm review before relying on the sequence.",
    "liftPowerAutoClose": "Remove automatic closing from the design and document the verified operating sequence.",
    "liftPowerRestore": "Require a manual restoration step and verify the sequence for all supply paths.",
    "liftDisconnectDoor": "Relocate the first or only disconnect closer to the open side and verify access.",
    "liftDisconnectGroup": "Place the disconnects together and recheck the first device at the door.",
    "liftDisconnectControl": "Locate the disconnect in the reviewed control area and verify access.",
    "liftDisconnectController": "Move the disconnect closer to its controller and verify the full span.",
    "liftDisconnectSight": "Reposition the disconnect for verified sight of the controller or lift.",
    "liftDisconnectRunway": "Relocate it outside the runway and recheck distance and visibility.",
    "liftDisconnectSwing": "Adjust the swing or layout to preserve all required working spaces.",
    "fixtureSettingSide": "Move the fixture or obstruction and check both sides and adjacent fixture spacing.",
    "fixtureSettingFront": "Move the facing obstruction or adjust the fixture position and remeasure from its front edge.",
    "fixtureSettingSpacing": "Separate the fixture centers and recheck the side walls and adjacent fixtures.",
    "adaDoorWidth": "Increase the clear opening and recheck the depth and hardware projections.",
    "adaDoorThreshold": "Lower or remove the threshold or provide the required bevel where eligible.",
    "elevatorPitMaterial": "Provide a continuous metal guard and check the separation and opening details.",
    "elevatorPitOpenings": "Review the largest opening and restore the self-closing action of any access door.",
    "elevatorPitHeight": "Raise the lowest guard top and recheck it against the higher pit floor.",
    "elevatorPath": "Widen the clear path to the component and verify the route after relocation.",
    "elevatorAccess": "Move the obstruction or component and recheck the full service envelope.",
    "elevatorDrains": "Coordinate a drainage redesign outside the restricted space and verify the revised layout.",
    "boilerSides": "Increase separation from the closest wall, structure or adjacent equipment. Recheck all sides.",
    "boilerTop": "Lower the boiler or raise the overhead obstruction with the design team. Recheck service access.",
    "mdDuctListing": "Select a listed duct system and verify the supplied product against its listing.",
    "mdDuctInsulation": "Specify adequately insulated duct material and recheck connections.",
    "mdDuctVapor": "Choose a lower permeance retarder and verify its ratings and seams.",
    "mdDuctBore": "Increase the duct bore to accommodate every connected collar and recheck the outside envelope.",
    "mdDuctGap": "Raise the run with suitable supports and remeasure the lowest jacket point.",
    "mdDuctSupport": "Install approved supports that maintain clearance and avoid compression.",
    "mdDuctCondition": "Review the listed defects, remove airflow restrictions, repair damage and verify sealing and connections.",
    "adaRampSlope": "Extend the horizontal run or reduce the rise. Recheck landing locations.",
    "adaRampCross": "Reduce the elevation difference between the sides and recheck drainage.",
    "adaRampRise": "Reduce the rise per run or divide the route with a compliant intermediate landing.",
    "gasMeasure23": "Verify the certified annual fuel utilization efficiency and select qualifying equipment or another measure.",
    "airMeasure23": "Verify matched heating and cooling ratings from the same test generation or select another measure.",
    "groundMeasure23": "Verify the coefficient of performance or qualifying certification and revise the equipment selection.",
    "combustionMeasure23": "Provide sealed direct outdoor combustion air and verify all affected appliances.",
    "gasWaterMeasure23": "Verify the water heater rating and eligible shower drain heat recovery or select a qualifying heater.",
    "pumpWaterMeasure23": "Verify the uniform energy factor and revise the water heater selection.",
    "gasMeasure26": "Verify the certified annual fuel utilization efficiency and select qualifying equipment or another measure.",
    "airMeasure26": "Verify matched heating and cooling ratings from the same test generation or select another measure.",
    "groundMeasure26": "Verify the coefficient of performance or qualifying certification and revise the equipment selection.",
    "combustionMeasure26": "Provide sealed direct outdoor combustion air and verify all affected appliances.",
    "gasWaterMeasure26": "Verify the water heater rating and eligible shower drain heat recovery or select a qualifying heater.",
    "pumpWaterMeasure26": "Verify the uniform energy factor and revise the water heater selection.",
    "homeInterior26": "Select qualifying lamps or a qualifying luminaire and verify the installed ratings.",
    "homeExterior26": "Specify qualifying sources or replace the fixture and verify the exterior installation.",
    "homeNotice26": "Provide written confirmation of fixture compliance to the building official and document delivery.",
    "homeVacancy26": "Provide manual dimming or configure and test automatic shutoff after everyone leaves.",
    "homeManual26": "Provide an occupant-operated control that can turn the luminaire on and off.",
    "mechanicalPipeR26": "Increase the insulation rating and verify the full exposed run against its design temperature limits.",
    "waterPipeR26": "Upgrade the insulation along the affected section and verify continuous coverage.",
    "heaterPipeR26": "Insulate the affected length from the heater and inspect both inlet and outlet runs.",
    "pipeShield26": "Provide a durable protective jacket and check shielding against moisture, wind, sunlight and maintenance damage.",
    "pipeTape26": "Replace the tape with a suitable weather protection system and inspect all seams.",
    "splitOperation26": "Specify a matched heat pump pair supporting both operating modes and verify its listing.",
    "splitFirstStage26": "Correct the control sequence and verify the first call for heating.",
    "splitBackup26": "Verify design load sizing and commission the response to an unmet space temperature requirement.",
    "splitException26": "Review envelope compliance, all new duct and equipment locations and additional measures or provide first-stage heat pump operation.",
    "thermostat26": "Provide a thermostat for this system and document its control assignment.",
    "temperatureLow26": "Verify configured limits or select a thermostat with a lower available setpoint.",
    "temperatureHigh26": "Verify configured limits or select a thermostat with a higher available setpoint.",
    "temperatureSequence26": "Configure and verify sequential operation for both modes.",
    "temperatureBand26": "Expand the control deadband or select controls supporting the required range.",
    "temperatureSetback26": "Provide accessible automatic setback or document an applicable exception.",
    "temperatureReset26": "Revise the sequence so lowering the heating target does not call for active cooling.",
    "smartThermostat26": "Verify product qualifications and enable occupancy sensing, geofencing or an approved equivalent.",
    "humidistat26": "Assign and commission a humidistat for controlled moisture addition.",
    "humidityUpper26": "Adjust the upper cutoff or specify a humidistat with a suitable control range.",
    "humidityLower26": "Raise the selectable lower cutoff or specify a suitable humidity controller.",
    "fanEfficacy26": "Select a listed unit with adequate airflow per watt and confirm the test method and complete fan input power.",
    "fanSupply26": "Provide a separate suitable ventilation supply and verify the revised air distribution design.",
    "ductWrap26": "Select a suitable insulation system for the chosen route and check every segment.",
    "ductOutsideLength26": "Shorten the exterior run, relocate it inside the thermal envelope or substantiate another exception.",
    "ductCover26": "Increase insulation above the attic duct or below the vented crawlspace duct and verify coverage.",
    "ductFill26": "Fill the gaps toward the ceiling or floor and inspect the full run.",
    "ductDepthMarkers26": "Add markers along the duct or obtain approval for the alternate layout.",
    "ductCrawlFloor26": "Improve floor insulation and verify the assembly above the crawlspace.",
    "ductSeamOverlap26": "Increase the lap at deficient seams and inspect the complete barrier.",
    "ductSeamSeal26": "Verify R408.3 and seal every joint with tape or an approved method.",
    "ductMeasures26": "Document additional qualifying measures in the project energy schedule.",
    "ductVapor26": "Confirm an eligible vapor retarder and the higher insulation rating or reassess the route.",
    "ductTest26": "Verify the system boundary and repeat the test using an accepted procedure.",
    "ductReport26": "Have the tester sign the report and document delivery to the building official.",
    "ductLeakage26": "Inspect duct seals and connections, correct leaks and repeat the test.",
    "ductBlower26": "Locate and seal envelope leaks and retest under the confirmed procedure.",
    "ductCooling26": "Review the cooling system specification or move the system inside the thermal envelope and reassess the exception.",
    "ductWrap": "Select a suitable insulation system for the chosen route and check every segment.",
    "ductOutsideLength": "Shorten the exterior run, relocate it inside the thermal envelope or substantiate another exception.",
    "ductCover": "Increase insulation above the attic duct or below the vented crawlspace duct and verify coverage.",
    "ductFill": "Fill the gaps toward the ceiling or floor and inspect the full run.",
    "ductDepthMarkers": "Add markers along the duct or obtain approval for the alternate layout.",
    "ductCrawlFloor": "Improve floor insulation and verify the assembly above the crawlspace.",
    "ductSeamOverlap": "Increase the lap at deficient seams and inspect the complete barrier.",
    "ductSeamSeal": "Verify R408.3 and seal every joint with tape or an approved method.",
    "ductMeasures": "Document additional qualifying measures in the project energy schedule.",
    "ductVapor": "Confirm an eligible vapor retarder and the higher insulation rating or reassess the route.",
    "shaftRated": "Provide an appropriate enclosure and verify its construction under OSSC Section 713, or document an applicable exception.",
    "shaftWater": "Check the fluid designation and choose a supported shaft route.",
    "shaftCharge": "Confirm the direct system classification, recalculate for the smallest room and review charge or shaft protection with the designer.",
    "shaftExterior": "Verify exterior routing and vent discharge or document another shaft route.",
    "shaftTested": "Confirm the alternate design basis, exclude appurtenances and document the prescribed testing of all joints or use another route.",
    "a2lStandard": "Reconcile the design record with ASHRAE 15-2024 including Addendum a or reassess the chosen method.",
    "showerFlow": "Select a lower-flow fitting and verify its rating at the required pressure.",
    "showerReduction": "Verify compliance with ASSE 1062 or replace the device.",
    "showerValve": "Provide a compliant independent shower valve and verify the installation.",
    "showerCurb": "Reconcile the finished curb and drain elevations and verify accessibility.",
    "showerOpening": "Adjust the door or adjacent obstructions and measure the open passage again.",
    "showerFloodDepth": "Repeat the test with adequate depth across the entire receptor.",
    "showerFloodTime": "Repeat the test for the full required interval and record the start and end.",
    "showerFloodBarrier": "Install the required temporary barrier before repeating the test.",
    "showerFloodPlug": "Reposition the plug so both faces at the clamp are tested and repeat the test.",
    "showerWatertight": "Repair the leak and repeat the receptor test before accepting the work.",
    "blowerPath": "Arrange the required leakage testing and document the results.",
    "blowerProvider": "Engage a qualified independent provider and confirm the test scope.",
    "blowerRate": "Investigate leakage paths with the test provider, seal them and obtain a new test.",
    "blowerRepairs": "Verify pressurized leak detection and visual inspection, complete sealing and send the correction report to both recipients.",
    "barrierReview": "Document the plan location, design review and periodic inspections while repairs remain possible.",
    "blowerRecords": "Complete the signed test record, deliver and retain results and include any required completion plan.",
    "creditBase": "Reconcile use classifications, gross areas and permit stages and update the base entry.",
    "creditAdditions": "Recalculate the outlet and monitoring additions and count shared monitoring credits once.",
    "creditTotal": "Correct the addition and reconcile the total with the supplementary schedule.",
    "creditAchievement": "Review the eligible measures and prior permit exclusions, then document enough additional credits.",
    "creditLocations": "Identify the relevant drawings and specifications for each selected measure.",
    "deferredCredits": "Show the required credits on the plans or attach a locally approved form.",
    "creditSoftware": "Apply the Oregon form instructions for the project’s renewable election and regenerate the report.",
    "energyVentilationBasis": "Use the Oregon mechanical code or obtain approval for the alternate standard.",
    "energyElectricalBasis": "Revise the electrical reference to include the applicable Oregon amendments.",
    "spaceApproval": "Obtain the building official’s determination and update the space schedule.",
    "radiantClassification": "Reconcile the design with the unconditioned designation and request official review.",
    "leakageException": "Recheck the area and leakage report or use another applicable compliance path.",
    "leakageSubmission": "Submit the verified leakage test report to the building official.",
    "compressedAirBasis": "Remove that reliance and check the applicable installation requirements.",
    "renewableBasis": "Correct the compliance basis and identify any separate renewable mandates.",
    "onSiteBasis": "Correct the basis and review optional credits independently.",
    "creditAdjustmentBasis": "Remove the excluded adjustment and recalculate the required credits.",
    "renewableMinimum": "Increase qualifying rated output or choose other efficiency measures.",
    "renewableCredit": "Reduce the claim or increase qualifying generation and recheck the floor schedule.",
    "renewableAllocation": "Reduce the renewable allocation and obtain remaining credits from eligible measures.",
    "interiorLightingPower": "Reduce connected lighting power or document a qualifying allowance for the altered space.",
    "newSpaceLighting": "Resolve the new space review findings and obtain a revised determination.",
    "interiorLightingControls": "Correct the control sequence for the altered space and repeat the controls review.",
    "exteriorLightingPower": "Reduce fixture input or document a qualifying area allowance without a general site amount.",
    "exteriorSiteAllowance": "Remove the general site amount and recalculate the allowance for the altered area.",
    "exteriorLightingControls": "Restore the missing functions on each affected fixture and retest the controls.",
    "dwellingEfficacy": "Select a more efficient fixture or upgrade its lamps and verify the product ratings.",
    "lightingArea": "Exclude the dwelling entry and recalculate the lighting allowance.",
    "energyDoorException": "Check the underlying door requirements and other exceptions with the reviewer. Preserve safe egress.",
    "dataHVAC": "Reconcile the rooms and shared loads, then verify the applicable HVAC path with the mechanical engineer.",
    "computerPath": "Revise the mechanical basis using the corrected Oregon adoption and repeat the system review.",
    "dedicatedPower": "Review the shared distribution scope and apply the appropriate requirements without assuming the exception.",
    "voltageDropBasis": "Correct the energy basis and review voltage drop under the applicable electrical and elevator rules.",
    "outletException": "Check the control requirement and supporting schedule. Avoid interrupting safety or continuous loads.",
    "outletControl": "Have the electrical designer verify the circuit and critical loads before providing and testing the required control.",
    "electricMonitoring": "Verify the credit schedule or provide the required electrical monitoring and review other applicable exceptions.",
    "powerAlternative": "Revise the compliance basis and evaluate the applicable data center requirements separately.",
    "dataPower": "Verify the data center power delivery review and resolve the recorded deficiencies with the electrical engineer.",
    "buildingMonitoring": "Verify the credit schedule or provide the required whole-building monitoring and review other applicable exceptions.",
    "packagedSupplemental": "Have the designer review the supplemental heat rating and equipment selection against the design load.",
    "packagedFirstStage": "Review heat pump selection and controls with the engineer and retest the first stage.",
    "packagedSelection": "Reselect the unit under the applicable heat pump table and verify the performance schedule.",
    "zoneShutoff": "Have the controls engineer reconcile ventilation safeguards and correct the control sequence, then retest every supply outlet.",
    "dwellingRecovery": "Review the outdoor air path and specify a suitable recovery system with the mechanical engineer.",
    "sharedRecovery": "Resolve the shared system findings and repeat the ventilation review for all served units.",
    "radiantFootprint": "Reduce or reposition the heated zones and verify their combined footprint against the room survey.",
    "radiantControls": "Verify automatic control, correct the selected sequence and have the controls engineer repeat the functional test.",
    "garageSystems": "Separate the affected systems and verify the section assignments and control wiring.",
    "garageDetection": "Have the controls engineer correct the detection and response sequence and repeat functional testing.",
    "garageLowFlow": "Verify fan turndown and control settings with the mechanical engineer. Preserve required ventilation and safety overrides during testing.",
    "garageFanPower": "Review fan selection, drives and staging, then retest combined power at the specified airflow.",
    "garageMechanical": "Resolve the mechanical ventilation findings and verify the revised design with the mechanical reviewer.",
    "snowRepair": "Have the structural engineer revise the repair for snow effects and verify the revised design.",
    "criticalRepair": "Revise the repair to meet the applicable new construction criteria and have the engineer verify it.",
    "gravityRetrofit": "Have the engineer verify the retrofit and strengthen affected members and foundations as needed.",
    "alteredCapacity": "Have the engineer restore capacity or revise the load path and recheck the governing demand.",
    "hvacEnergy": "Reconcile the design and installed system with the applicable energy review.",
    "gasInterface": "Have the gas designer resolve each recorded issue and verify approval and installation under the applicable appendix.",
    "electricalInterface": "Have the electrician resolve each recorded deficiency and verify the affected circuits and controls.",
    "plumbingInterface": "Have the plumbing designer correct the affected interface and verify the revised connection.",
    "rodentEntry": "Have the designer address entry paths and verify protection at the building and room boundaries.",
    "serviceDisruption": "Revise the access method or equipment location to preserve rated assemblies, permanent work and unrelated systems.",
    "removalFit": "Enlarge the limiting clear dimension or verify an alternative removal plan for the largest unit.",
    "dwellingAccess": "Revise the open-door work area and removal route or check the ordinary room requirements.",
    "atticElectrical": "Verify an opening switch controls a light near the appliance, provide a nearby power outlet and resolve the electrical findings.",
    "installationTerms": "Resolve the flagged installation conditions and make the current instructions available to the inspector.",
    "garageSeparation": "Have the designer review the vestibule layout or verify ignition elevation for the single-door option.",
    "ignitionZone": "Relocate the ignition source outside the affected area and verify the new location with the hazard reviewer.",
    "hydrogenInstallation": "Reconcile the equipment location with the listing and instructions and document the applicable ventilation design.",
    "plantProtection": "Resolve the protection deficiency with the building designer and obtain a revised room review.",
    "combustibleGap": "Increase separation over the full range of movement and recheck all nearby objects without relying on travel stops.",
    "areaMarking": "Provide an approved permanent identifier for the appliance and clearly identify all areas it serves.",
    "locationConditions": "Have the designer reconcile the proposed position with the listing and outstanding location requirements.",
    "hazardLocation": "Review the hazard classification and select a suitable approved installation or relocate the appliance.",
    "fuelRoom": "Have the designer relocate the appliance or verify a permitted installation with all exception conditions.",
    "combustionSource": "Have the mechanical designer reroute the intake to an allowed source and verify the entire air supply.",
    "damageBarrier": "Relocate the appliance away from the exposure or have the designer specify approved protection.",
    "enclosureListing": "Select equipment listed for the enclosure or move it to a suitable location.",
    "outdoorLocation": "Verify the outdoor rating and label with the supplier or select an appliance intended for this exposure.",
    "shaftIntrusion": "Coordinate a route outside the shaft and recheck all affected components.",
    "careAppliance": "Have the designer review the appliance and fireplace requirements for this occupancy and correct the installation.",
    "structureSafety": "Have a structural engineer assess the affected work and design any necessary reinforcement or repairs.",
    "assemblyProtection": "Have the designer identify a suitable protection system for the assembly and verify its installation.",
    "woodAlteration": "Review the cut with the structural designer and revise the routing or framing detail.",
    "engineeredWood": "Relocate the opening or obtain a member design addressing this alteration and check truss approvals separately.",
    "trussApproval": "Have the registered designer review the alteration and document concurrence and approval before proceeding.",
    "trussLoad": "Have the structural designer verify all added loads together and revise the support scheme as needed.",
    "coldFormedCut": "Check the member classification and revise the opening or reinforcement with the designer.",
    "steelAlteration": "Obtain a registered designer's detail and reconcile the opening with it.",
    "pipeSpacing": "Have the designer add or reposition supports and recheck all neighboring spans.",
    "pipeContinuous": "Have the designer restore continuous support and verify the full run.",
    "pipeGuides": "Review guide placement at each affected story and recheck the riser.",
    "pipeLoads": "Have the engineer verify the loads and revise the support or load distribution.",
    "pipeContact": "Select an approved compatible contact assembly and have the designer verify galvanic protection.",
    "pipeAttachment": "Have the designer detail an approved connection to the building and verify installation.",
    "pipeSeismic": "Have the structural engineer review the support and anchorage and resolve the seismic deficiency.",
    "applianceListing": "Check the exact application with the supplier and resolve the approval path before installation.",
    "labelTesting": "Obtain the complete agency test file and have the representative sample and standards reviewed.",
    "labelInspection": "Have the agency verify production consistency and complete any required factory inspection.",
    "labelAgency": "Resolve conflicts and verify the agency qualifications with the approving authority.",
    "labelLab": "Request instrument and calibration records and have affected results reassessed.",
    "labelStaff": "Verify the qualifications of staff performing, supervising and evaluating tests.",
    "nameplateIdentity": "Ask the manufacturer to resolve the plate deficiency and verify identification on the installed unit.",
    "nameplateRatings": "Compare the label with each applicable category and request corrected markings from the manufacturer.",
    "componentMarks": "Reconcile the full component schedule with the manufacturer and correct the marking deficiency.",
    "fuelSuitability": "Have the manufacturer confirm a compatible model for the proposed fuel and site.",
    "fuelConversion": "Refer the conversion to a qualified installer and the approving authority for resolution.",
    "fuelInput": "Have a qualified installer verify the appliance rating and resolve the input discrepancy with the manufacturer.",
    "vibrationRestraint": "Have the designer specify and verify a compatible approved restraint.",
    "repairApproval": "Obtain an approved repair or replacement and verify continued listing or approval.",
    "windSupport": "Have the engineer verify wind exposure and correct the support design or installation.",
    "floodProtection": "Review relocation above the designated utility level or an engineered protection solution with the floodplain administrator.",
    "coastalWalls": "Coordinate a support or service route independent of the breakaway wall and recheck the flood design.",
    "seismicSupport": "Have the structural engineer verify the required forces and correct the support or anchorage details.",
    "personnelHardware": "Have the door designer select compatible panic or fire exit hardware and verify safe egress.",
    "exitListing": "Verify the listing against the exact assembly and select a compatible listed device if necessary.",
    "exitActuator": "Select a compatible device with a longer active span and remeasure the installed leaf.",
    "exitForce": "Have a qualified technician service or replace the device and retest the unlatching force.",
    "balancedPad": "Review the push pad selection and placement from the latch edge. Recheck release span and operation.",
    "electricalLocks": "Have the electrical and life safety reviewers coordinate access control while preserving safe egress.",
    "panelControls": "Provide lighting that can operate independently of automatic controls and verify it in the workspace.",
    "highVoltageControls": "Revise the control scheme so lighting remains available independently of automatic controls. Test the result.",
    "lightingService": "Have a qualified designer revise the lighting location or service access and reassess maintenance hazards.",
    "adaSlope": "Review the spot elevations and regrade the affected surface. Recheck drainage, the seam and the diagonal slope.",
    "adaLevel": "Bring adjoining finishes flush, remove abrupt transitions and resurvey the entire joint.",
    "adaFinish": "Review the paving and surface treatment with the designer and verify the installed finish.",
    "adaOpenings": "Review narrower openings and orient elongated slots across the verified direction of travel.",
    "adaOverhang": "Review wheel stops or revise the parking layout. Recheck the full accessible route with the parked vehicles.",
    "adaCount": "Review the allocation within each deficient use and recheck the facility van count.",
    "adaVanCount": "Verify qualifying van spaces, associated aisles, vehicle routes and signage.",
    "adaWidths": "Choose a paired layout and recheck the shared aisle, adjacent stalls and Oregon dimensions.",
    "adaLength": "Extend or realign the aisle to cover both ends of the stall. The target assumes unchanged midpoint offset.",
    "adaAisleSide": "Reorient the angled van stall or relocate its aisle to the passenger side.",
    "adaHeadroom": "Resolve the lowest obstruction in the private survey and recheck the full vehicle route.",
    "adaLayout": "Review both markings, accessible route adjacency and separation from traffic.",
    "adaSignHeight": "Raise the bottom of the sign above the local finished surface and recheck visibility.",
    "adaSignContent": "Provide a compliant symbol and any required van identification. Verify Oregon signage separately.",
    "hoodSuppression": "Have the fire protection designer resolve the suppression deficiency and document approval for the hood.",
    "gasTestPressure": "Refer the record to a qualified gas piping professional for disposition and verified test documentation.",
    "gasTestDuration": "Obtain a verified record of the required uninterrupted hold from a qualified gas piping professional.",
    "gasTestDrop": "Refer the recorded loss to a qualified gas piping professional for investigation and documented resolution.",
    "h2Floor": "Review the extent of the ventilated space or evaluate a different approved ventilation method.",
    "h2Output": "Review generator selection against the total rated capacity or evaluate another ventilation method.",
    "h2Short": "Increase the narrow dimension of each deficient air opening and recheck free area.",
    "h2Band": "Review moving the upper opening toward the ceiling or the lower one toward the floor. Keep both openings fully inside their zones.",
    "h2FreeArea": "Review larger openings or higher free-area coverings. Verify actual ratings and recheck the opening dimensions.",
    "h2Pair": "Review a permanent outdoor pair in one exterior wall and secure all coverings open.",
    "h2Ignition": "Review relocating the ignition sources with the equipment designer and verify the ventilation layout.",
    "h2Engineered": "Resolve the approval decision with the designer and authority before using this alternative.",
    "guardPresent": "Review adding a guard along the exposed edge and verify its anchorage and loading.",
    "guardHeight": "Review raising the guard top and recheck the openings and structural loads.",
    "guardEnds": "Extend each deficient end along the edge and verify the revised supports.",
    "guardGap": "Review reducing every oversized opening with additional rails or infill and check loading.",
    "pitFloor": "Review raising the appliance support above the pit floor and check stability and drainage.",
    "pitSides": "Review widening the excavation or relocating the appliance. Recheck every side and the control clearance.",
    "pitControl": "Review extending the excavation at the controls. Verify clear service access separately.",
    "pitLining": "Review raising the low lining tops and confirm lateral capacity with the structural designer.",
    "pitSafeguards": "Review soil isolation and an approved flood protection design with the responsible authority.",
    "escapeOpenings": "Review adding or adapting one operable opening. Verify its clear dimensions, sill and direct connection to a public way or a yard or court opening to one.",
    "pdxFireGrade": "Review regrading the affected segments or lengthening the horizontal run. Verify transitions and any sprinkler-based approval with Portland Fire & Rescue.",
    "yamhillFireGrade": "Review a shallower route or longer run with the local fire official before construction.",
    "pdxAccessSeparation": "Review access locations with the fire official. Increase straight-line separation and verify the served boundary again.",
    "pdxHydrantWidth": "Widen the clear drivable strip near the hydrant, keeping shoulders separate. Confirm the layout with the fire official.",
    "pdxDeadEndWidth": "Widen the narrowest clear section. Recheck the turnaround and other access requirements.",
    "pdxGateWidth": "Move posts or adjust gate travel to restore the clear opening. Recheck the turning path from both directions.",
    "pdxGateMotion": "Review a horizontally swinging or sliding gate with the fire official and verify emergency operation.",
    "pdxLaneSigns": "Add fire lane signs on the unsigned side or sides and verify placement with the fire official.",
    "loftRungWidth": "Provide more usable width on the narrowest rung. Recheck all rail attachments.",
    "loftPitchMin": "Review the closest rung pair and redistribute the rungs within the permitted spacing range.",
    "loftPitchMax": "Reduce the largest gap between rungs and check uniformity over the full run.",
    "loftPitchSpread": "Review the tightest and widest gaps together and make the rung spacing more uniform.",
    "loftIncline": "Review the attachment points to bring the ladder within the inclination range. Recheck access at each end.",
    "loftRungRating": "Have the designer specify and verify a ladder with adequate capacity at every rung.",
    "loftFloorArea": "Review a smaller sleeping platform or classify the level under the general residential requirements.",
    "loftHighArea": "Review the ceiling profile and classification. Preserve headroom over the loft and its exit.",
    "loftHeadroom": "Review the ceiling or floor elevation and recheck clearances on both levels.",
    "loftBelow": "Review the floor assembly elevation or reroute the limiting obstruction. Recheck upper headroom.",
    "loftRoomShare": "This area exception is unavailable. Review aggregate area under R325.3 with the designer.",
    "shieldThickness": "Select a thicker steel shield and recheck its installed coverage.",
    "shieldExtension": "Extend the shield above the sole plate or below the top plate and recheck the protected area.",
    "nailThickness": "Select a thicker steel nail plate and verify the installed thickness.",
    "nailExtension": "Check both margins along the framing. Lengthen or reposition the plate so each margin meets the target.",
    "cleanoutFront": "Restore both clear dimensions in front of the fitting or review a more accessible location.",
    "cleanoutPath": "Clear the full access strip or evaluate extending the cleanout above the floor or outside.",
    "cleanoutExtension": "Review a shorter straight extension or an alternative cleanout arrangement with the plumbing designer.",
    "rearDepth": "Review the rear obstruction or equipment placement and confirm all electrical work is accessible elsewhere.",
    "limitedShort": "Increase the shorter clear side of the access opening. Verify framing and the longer side.",
    "limitedLong": "Enlarge the longer clear side. Confirm orientation and the full access path.",
    "openPassage": "Inspect the open leaves and overhead obstructions. Restore one continuous clear strip with all leaves open.",
    "largeAccess": "Review each end with the designer. Clear the constrained entrance or evaluate a documented single-route exception.",
    "dedicatedHeight": "Reroute the foreign system outside the panel footprint. Review protection above the zone and recheck front clearance.",
    "gravityLoad": "Have the structural engineer review the load comparison, applicable exceptions and element capacity.",
    "panelDepth": "Relocate the obstruction or revise the panel location. Recheck the full working volume.",
    "replacementDepth": "Increase clear depth or evaluate another location. Verify the replacement exception separately.",
    "panelWidth": "Widen or shift the clear strip while keeping the entire panel front inside it.",
    "panelHeight": "Review the obstruction above the standing surface and any permitted projection before rerouting it.",
    "panelOpening": "Have the designer resolve the limiting leaf or stop. Verify all leaves and the remaining passage.",
    "personnelOpening": "Review the swing direction, stops and obstructions with the door designer. Recheck exit hardware.",
    "panelLighting": "Review the lighting layout and verify a new measured floor average.",
    "highVoltageLighting": "Review lighting coverage and safe maintenance access. Verify the floor average again.",
    "applianceOpeningShort": "Increase the smaller clear opening dimension and check the complete removal path.",
    "applianceOpeningLong": "Increase the larger clear opening dimension and verify removal fit.",
    "garageHeight": "Review a higher mounting position or a different vehicle path. Recheck the tallest opening, impact protection and manufacturer requirements.",
    "ignitionHeight": "Review raising or relocating the appliance. Verify the lowest ignition source and the equipment listing.",
    "applianceGrade": "Review raising the approved support or suspension. Recheck drainage, anchorage and installation instructions.",
    "applianceService": "Clear or extend the same level footprint in both directions at the service point. Verify the usable floor and recheck the working volume.",
    "atticFloorWidth": "Review the continuous deck width and its support along the attic passage.",
    "underfloorLining": "Review both wall tops against adjoining grade and verify lateral support with the designer.",
    "applianceRouteWidth": "Widen the clear appliance route or reroute the intrusion. Confirm removal fit separately.",
    "applianceRouteHeight": "Restore headroom across the passage or review a different route.",
    "applianceRouteLength": "Shorten the access path or verify an eligible taller passage along its entire length.",
    "applianceDepth": "Reposition the unit or conflicting element and recheck manufacturer service clearances.",
    "applianceWidth": "Widen the unobstructed strip at the control side and verify service access.",
    "cleanoutWidth": "Widen the narrowest portion of the access route or review an alternate cleanout location.",
    "cleanoutHeight": "Restore headroom along the nominated route or review an accessible extension.",
    "fireRoadWidth": "Review route width and obstructions with the local fire authority.",
    "fireRoadHeight": "Review overhead obstructions and the apparatus route with the local fire authority.",
    "parkingWidth": "Revise stall boundaries and recheck the adjacent aisle.",
    "parkingCount": "Review additional accessible stall locations and recalculate van and reserved counts.",
    "parkingVanCount": "Add or redesignate qualifying van stalls and recheck aisle dimensions and signage.",
    "parkingReservedCount": "Review wheelchair-only designations on qualifying van stalls and update signage.",
    "parkingAisleWidth": "Widen the shared clear area and verify each adjacent stall.",
    "parkingAisleSide": "Review stall orientation and move the aisle to the passenger side where required.",
    "parkingIntrusions": "Review the intersecting objects and clear the nominated stall or aisle.",
    "officeCredits": "Review eligible office efficiency measures and update the documented credit schedule.",
    "energyCredits": "Review additional eligible measures and recheck the credit schedule for this use and zone.",
    "roofLayerWeight": "Review a lighter covering or a separate structural assessment. This checks one exception only.",
}

# Written for a recipient who can consult the cited edition separately.
# No interpolation of measurements, private reasons, limits or source excerpts.
ISSUE = {
    "legacySurvey": "The visible wiring inspection or inspector qualification is deficient.",
    "legacyRepairs": "Identified wiring defects were not corrected before insulation.",
    "legacyWork": "The electrical work lacks the required certified inspection.",
    "legacyInsulation": "The insulation type falls outside the selected exception.",
    "legacyFlame": "The documented flame spread rating exceeds the limit.",
    "legacySmoke": "The documented smoke rating exceeds the limit.",
    "legacyEnclosure": "Some connections lack the specified enclosure protection.",
    "legacySides": "A connection side clearance is outside the permitted range.",
    "legacyHeight": "Enclosure height above the insulation is insufficient.",
    "legacyProtection": "The device type, rating or fuse adapter review identified a deficiency.",
    "receptacleAlcove": "The defined alcove has no receptacle of its own.",
    "receptacleHallway": "The alcove outlet is also counted toward the required hallway outlets.",
    "receptacleOutdoor": "No receptacle is accessible from the balcony, deck or porch.",
    "receptacleHeight": "The receptacle is too high above the walking surface.",
    "receptacleHvac": "The existing outlet relied on is missing, on another level or too far from the equipment.",
    "tankRestraint": "The selected equipment lacks a verified restraint against horizontal movement.",
    "tankUpperStrap": "The upper restraint falls outside the upper third of the heater.",
    "tankLowerStrap": "The lower restraint falls outside the lower third of the heater.",
    "tankStrapMaterial": "The reviewed strap material does not qualify for this detail.",
    "tankWashers": "The strap connector inventory lacks required washers.",
    "tankWoodPenetration": "The shallowest wood screw penetration is insufficient.",
    "tankAnchorLength": "The shortest concrete anchor is too short for this detail.",
    "tankControlGap": "The lower strap is too close to the controls.",
    "tankPan": "The pan placement or protective construction is deficient.",
    "tankPanDepth": "The installed pan is too shallow.",
    "tankPanSize": "The pan drain diameter falls below the minimum.",
    "tankPanDrain": "The pan drain has a destination, visibility or material deficiency.",
    "reliefSize": "The relief path narrows below the valve outlet size.",
    "reliefPath": "The relief path contains an obstruction, valve or isolation means.",
    "reliefMaterial": "Neither material route is satisfied.",
    "reliefDestination": "The discharge destination or gravity routing is deficient.",
    "reliefExterior": "The exterior outlet is outside the permitted height range.",
    "reliefEnd": "The discharge outlet has a direction, finish or visibility deficiency.",
    "reliefProtection": "A discharge hazard remains unresolved in the survey.",
    "standpipeHeight": "The standpipe rise is outside the permitted range.",
    "standpipeTrap": "The trap rough-in falls outside the permitted height range.",
    "standpipeAccess": "The receptor survey identifies an approval, capacity or access deficiency.",
    "standpipeRoom": "The reviewed room or cabinet does not meet the selected placement conditions.",
    "thermalVolume26": "The installation count exceeds the low-volume definition for the selected class.",
    "thermalSunroom26": "The structure or glazing share falls outside the sunroom definition.",
    "thermalFeature26": "The feature glazing exceeds the area allowance for this exception.",
    "thermalSkyShare26": "Skylights account for too much of the glazing for this testing exception.",
    "thermalTesting26": "The ordinary rating method, certification or label was deficient.",
    "thermalSkyBuild26": "The frame or glazing configuration falls outside this testing exception.",
    "thermalSkyDefault26": "The assigned rating differs from the default for this construction route.",
    "thermalWindowLabel26": "The recorded product label or production number does not meet the selected conditions.",
    "thermalSkyLabel26": "The special skylight label has a deficient field, production number or legend height.",
    "thermalSunLabel26": "The label or its coverage of the glazed surfaces is deficient.",
    "thermalSkyCalculated26": "The calculated label lacks a required detail or has an invalid production number.",
    "thermalDistribution26": "The label source, authorization or lot quantity does not meet the distribution conditions.",
    "rtuWeight": "The weight increase exceeds the replacement allowance.",
    "rtuDimensions": "A replacement dimension changes too much for this exception.",
    "rtuSupport": "The supporting structure or framing of an opening changes.",
    "rtuPosition": "The replacement has moved from its prior location.",
    "rtuCurb": "The replacement uses a curb adapter or a differently sized curb.",
    "rtuDocuments": "The application lacks required supporting documentation.",
    "r3Stories": "The alternate allows fewer above-grade stories than the survey records.",
    "r3Height": "The building exceeds the height limit for this alternate.",
    "r3Roof": "The occupied roof is too high for this design path.",
    "r3Dwellings": "There are too many dwellings for the alternate.",
    "r3Multifamily": "The design omits the required multifamily accessibility review.",
    "r3TotalArea": "Total building area exceeds the limit for the alternate.",
    "r3Occupancy": "The building includes an excluded occupancy, private garage or carport.",
    "r3SharedArea": "Shared storage and utility areas together exceed the allowance.",
    "r3Partitions": "The vertical separation review identified a fire partition deficiency.",
    "r3Horizontal": "The horizontal separation review identified an assembly deficiency.",
    "r3SameLot": "The independent fire separation analysis for buildings on this lot is deficient.",
    "r3Residence": "The intended use is incompatible with the residential alternate.",
    "r3Alarms": "The dwelling alarm review identified a deficiency.",
    "r3Exterior": "The distance is insufficient for the claimed wall or opening relief.",
    "r3Escape": "The emergency escape and rescue opening review identified a deficiency.",
    "r3EnergyBasis": "The simplified energy design assumptions are unmet.",
    "r3EnergyMeasure": "At least one dwelling lacks a qualifying selected energy measure.",
    "r3Prescriptive": "The design falls outside the prescriptive structural limits.",
    "r3FloorLoad": "The residential floor design load falls below the required load.",
    "r3SharedLoad": "The design load for circulation or shared areas falls below the required load.",
    "r3Conversion": "The recorded conversion method is incompatible with the alternate.",
    "accessAffected": "The affected-building classification requires further review.",
    "accessElevatorRequired": "The elevator requirement requires further review.",
    "accessElevatorProvided": "The verified building inventory lacks a required elevator.",
    "osscAssemblyPrimary": "The primary occupancy classification needs review.",
    "osscSfrmThickness": "The sampled fireproofing is thinner than permitted for the reviewed design.",
    "osscErcesBackbone": "The backbone protection rating is insufficient.",
    "osscErcesConnection": "The connection protection rating is insufficient.",
    "osscWeldInspection": "The reviewed weld lacks the required periodic inspection.",
    "altMechanical": "The mechanical alternative is prohibited or has been declined.",
    "altStructural": "The structural alternative is prohibited or has been declined.",
    "altResidential": "The residential alternative is prohibited or has been declined.",
    "tanklessDomestic": "The plumbing permit inventory does not cover the domestic work.",
    "tanklessCombustion": "The mechanical permit inventory does not cover the gas installation.",
    "tanklessPotableLoop": "Plumbing coverage for the potable space heating loop is missing.",
    "tanklessIsolatedLoop": "Mechanical coverage for the isolated space heating circuit is missing.",
    "tanklessBackflow": "The nonpotable circuit lacks approved isolation.",
    "wetVentLastConnection": "The closet is followed by another fixture connection on the reviewed wet vent.",
    "vesselStorage": "The reviewed heater falls outside the claimed domestic heater criteria.",
    "vesselInstantaneous": "The heating or storage design falls outside the on-demand exemption.",
    "vesselAssembly": "The reviewed vessel falls outside the claimed public assembly exemption.",
    "vesselSmall": "The reviewed vessel falls outside the claimed small vessel exemption.",
    "vesselFarmBoiler": "The boiler fails a criterion of the agricultural exemption.",
    "vesselFarmTank": "The air tank fails a criterion of the agricultural exemption.",
    "vesselLowPressure": "The pressure or relief conditions fall outside this exemption.",
    "vesselBeverageSmall": "The beverage service classification or product volume falls outside the claimed exemption.",
    "vesselBeverageLarge": "The classification, portability or product volume does not support the claimed partial exemption.",
    "vesselBeveragePortable": "The portable beverage tank claim lacks the required classification.",
    "alarmCircuitDedicated": "The branch circuit serves an unrelated load.",
    "alarmCircuitLocation": "The control unit lacks a verified permanent protective device location.",
    "alarmCircuitMarking": "The disconnect color or wording failed inspection.",
    "alarmCircuitLegibility": "Identification damaged the device or obscured the manufacturer markings.",
    "alarmCircuitProtection": "The reviewed supply has an excluded protective arrangement.",
    "serviceCurrentMarking": "The field marking is missing or failed the identification and date review.",
    "serviceCurrentDocumentation": "The calculation is undocumented or unavailable to authorized personnel.",
    "serviceCurrentModification": "The post-modification current, rating or marking review identified a deficiency.",
    "dwellingMeasureCompatibility": "The selected heat loss and envelope credits cannot be combined.",
    "dwellingMeasureCount": "The selection is insufficient or combines incompatible measures or routes.",
    "dwellingMeasureDuctless": "The ductless heating arrangement or rating does not qualify.",
    "dwellingMeasureUa": "The proposed envelope heat loss is too high relative to the reference.",
    "dwellingMeasureVentilation": "The ventilation or independent leakage evidence fails the selected performance criteria.",
    "dwellingMeasureRenewable": "The installed on-site renewable generation does not satisfy the capacity criterion.",
    "zoneControlInput": "A heating or cooling input lacks an accessible means of restriction or shutoff.",
    "summaryPosting": "The summary is absent, not durable or lacks an authorized preparer.",
    "summaryLocation": "The posting is misplaced, hard to see or obstructs another element.",
    "summaryPermit": "A required permit or energy selection disclosure is missing.",
    "summaryInsulation": "An installed insulation value is missing.",
    "summaryGlazing": "A glazing or multi-value disclosure is incomplete.",
    "summaryEquipment": "The equipment or heater listing omits required information.",
    "summaryLeakage": "A required final leakage result is missing.",
    "summarySolar": "The installed solar system description is incomplete.",
    "summaryReady": "The solar-ready area description is incomplete.",
    "summaryRating": "The energy rating comparison is incomplete.",
    "summarySimulated": "The simulation information is incomplete for a required stage.",
    "pdxTurnInside": "The inside edge falls short of the confirmed turn radius.",
    "pdxTurnOutside": "The outside edge falls short of the confirmed turn radius.",
    "doorDefaultLite": "The selected column conflicts with the door glazing fraction.",
    "doorDefaultGap": "The selected row does not match the pane spacing and gas fill.",
    "doorDefaultCoating": "The coating exceeds the emissivity limit for the selected category.",
    "doorDefaultBreakMaterial": "The thermal break does not meet both material requirements.",
    "doorDefaultRating": "The assigned rating does not reconcile with the verified default and adjustments.",
    "pdxAerialAccess": "The reviewed aerial access route lacks approval.",
    "pdxAerialSprinkler": "The selected exception lacks an approved automatic sprinkler system.",
    "pdxAerialAttic": "A combustible concealed attic conflicts with the selected exception.",
    "pdxAerialStairs": "An exit stair enclosure falls short of the exception rating.",
    "pdxAerialSlope": "The roof slope exceeds the exception limit.",
    "pdxAerialRoofAccess": "Approved roof access from every stairway was not established.",
    "pdxAerialHatch": "A handrail or hatch clearance is below the applicable minimum for the exception.",
    "pdxAerialSignage": "The required roof stair signage is incomplete.",
    "pdxAerialStandpipe": "A required standpipe does not reach the roof and no qualifying termination was identified.",
    "pdxAerialException": "At least one condition of the selected aerial access exception failed.",
    "parkServiceCapacity": "The verified service capacity falls below the lot minimum.",
    "parkServiceAccessory": "The required provision for connecting additional equipment is absent.",
    "parkServiceFlood": "The lowest surveyed connection falls short under both printed units.",
    "parkServiceUpgrade": "The replacement dwelling was energized before the necessary service upgrade.",
    "parkWalkWidth": "The surveyed walking surface is too narrow under both printed unit systems.",
    "parkWalkRunning": "The path is too steep in the direction of travel.",
    "parkWalkCross": "The slope across the path exceeds the limit.",
    "parkWalkSurface": "The surveyed path lacks a slip-resistant surface.",
    "parkWalkObstruction": "An obstruction reduces the usable path width.",
    "parkWalkSeparation": "The street walkway lacks both marking and physical separation.",
    "parkWalkRoad": "The walkway reduces the street or alley below its required width.",
    "parkLightAverage": "The maintained lighting average is too low for the surveyed area.",
    "parkLightUniformity": "The lighting distribution exceeds the permitted variation.",
    "parkLightAutomatic": "The automatic photocell controls fail the operating requirements.",
    "parkLightResident": "An individual resident can control the park lights.",
    "parkLightMaintenance": "An override is available for an unauthorized purpose or operator.",
    "parkLotCoverage": "The dwelling and accessory footprints together exceed the allowed share of the lot.",
    "travelBasis": "The stated basis differs from the reviewed primary function total.",
    "travelClaim": "The estimate does not exceed the statutory share of the verified basis.",
    "travelPriority": "The first selection does not satisfy the reviewed priority.",
    "travelDocuments": "The barrier removal plan lacks a required document.",
    "travelEquivalent": "The plan falls short of equivalent barrier removal.",
    "travelReview": "A due compliance review is undocumented.",
    "parkPlayDedicated": "The reviewed site lacks a separate area reserved for play.",
    "parkPlaySmallest": "At least one separate play area is too small.",
    "parkPlayAggregate": "The combined play area falls short for the reviewed occupancy.",
    "parkExtentStreetWidth": "The street is too narrow for the reviewed parking policy.",
    "parkExtentSurface": "The inspected surface or drainage is inadequate.",
    "parkExtentTraffic": "The surveyed street is obstructed or closed to traffic.",
    "parkExtentSpaceWidth": "The dwelling space is too narrow.",
    "parkExtentSpaceLength": "The dwelling space is too short.",
    "accessAltFloor": "The proposal falls below the verified federal accessibility baseline.",
    "accessAltEquivalent": "The local determination does not establish equivalent facilitation.",
    "accessAltStatutes": "The reviewed proposal would displace a statutory accessibility duty.",
    "accessAltGrounds": "The reviewed conditions do not support technical infeasibility.",
    "accessAltFeasible": "The proposed alteration leaves technically feasible accessibility work undone.",
    "stallSignMain": "The primary parking sign or required content is missing.",
    "stallSignVisible": "The parking driver lacks a clear view of the sign.",
    "stallSignVan": "The van panel or its required legend is missing.",
    "stallSignBelow": "The van panel extends above the bottom of the primary sign.",
    "stallSignChair": "The wheelchair reservation panel or legend is missing.",
    "stallSignReflective": "The inspected stall signs lack required retroreflectivity.",
    "stallSignPost": "The required stall panels do not share one post.",
    "homeExhaustCapacity": "The rated airflow falls below the minimum for this service.",
    "homeExhaustRating": "The reviewed airflow rating lacks the required basis.",
    "homeExhaustPressure": "The intermittent fan lacks a rating at the required pressure.",
    "homeExhaustSound": "The fan exceeds the applicable noise limit.",
    "homeExhaustAutomatic": "The sanitary exhaust lacks an accepted automatic control.",
    "homeExhaustOutdoors": "The exhaust does not discharge directly outdoors.",
    "homeExhaustCirculation": "The sanitary exhaust can recirculate or reach another dwelling.",
    "homeAirBalance": "The supply and exhaust do not meet the balance conditions.",
    "homeAirControls": "The controls lack required accessibility, identification or override.",
    "homeAirDistribution": "The ducted supply does not reach the rooms required for the credit.",
    "homeAirRuntime": "An intermittent operating window falls short.",
    "homeAirRate": "The measured outdoor supply falls short of the adjusted requirement.",
    "wiringMvGap": "The longest measured support interval exceeds the limit.",
    "wiringMvEnd": "A termination is too far from its nearest fastening.",
    "wiringMiGap": "The longest measured support interval exceeds the limit.",
    "wiringNmGap": "The longest measured support interval exceeds the limit.",
    "wiringNmEntry": "An enclosure entry lacks a sufficiently close support.",
    "wiringNmLength": "The cable path from an entry to the nearest support is too long.",
    "wiringNmEdge": "The inspected flat cable was stapled on edge.",
    "wiringFmcGap": "The longest measured support interval exceeds the limit.",
    "wiringFmcEnd": "A termination is too far from its nearest fastening.",
    "wiringLfmcGap": "The longest measured support interval exceeds the limit.",
    "wiringLfmcEnd": "A termination is too far from its nearest fastening.",
    "wiringEntGap": "The longest measured support interval exceeds the limit.",
    "wiringEntEnd": "A termination is too far from its nearest fastening.",
    "ofcPathCeiling": "The ceiling leaves too little vertical clearance.",
    "ofcPathHeadroom": "The lowest projection leaves insufficient headroom.",
    "ofcPathReduced": "The projections lower too much of the ceiling.",
    "ofcPathBarrier": "A low obstruction lacks a barrier.",
    "ofcPathBarrierEdge": "The barrier edge is too high.",
    "ofcPathAccessible": "A projection narrows the accessible route.",
    "ofcPathSurface": "The walking surface lacks slip resistance.",
    "ofcPathAttachment": "The walking surface is loose.",
    "ofcPathUninterrupted": "A building element interrupts travel.",
    "ofcPathCapacity": "The route loses required width or capacity.",
    "ofcPathConveyance": "The required route relies on a mechanical conveyance.",
    "ofcWidthComponent": "The clear span falls below the confirmed component minimum.",
    "ofcWidthStair": "The stair width falls short for the assigned story load.",
    "ofcWidthOther": "The clear span is too narrow for the assigned load.",
    "ofcWidthContinuity": "The route loses required width or capacity before reaching the public way.",
    "ofcLoadMinimum": "The design load falls short for the reviewed area and factor.",
    "ofcLoadIncrease": "The proposed increase exceeds the occupiable area allowance.",
    "ofcLoadDiagram": "An official diagram condition remains unmet.",
    "ofcLoadPosting": "The assembly space lacks adequate load posting.",
    "ofcLoadSign": "A load sign design or maintenance condition failed.",
    "osscClaimTenantLoad": "The occupant load is too high for the claimed small assembly building or tenant space classification.",
    "osscClaimRoomLoad": "The accessory room exceeds the load limit for this ground.",
    "osscClaimRoomArea": "The accessory room exceeds the area limit for this ground.",
    "osscClaimWorshipLoad": "The occupant load is too high to treat the accessory religious room as part of the place of worship.",
    "osscClaimKitchenBusiness": "The food processing or kitchen area is too large for the claimed business classification.",
    "osscClaimLockupLoad": "The combined holding cell occupant load is too high for a lockup in a business building.",
    "osscClaimEducationCount": "Too few persons use the space at one time to support the claimed educational classification.",
    "osscClaimWorshipEducation": "The occupant load is too high for the claimed assembly classification of the religious educational room.",
    "osscClaimDayCareCount": "Too few children receive care to support the claimed educational day care classification.",
    "osscClaimDayCareSmall": "Too many children receive care to treat the facility as part of the primary occupancy.",
    "osscClaimKitchenFactory": "The food processing or kitchen area is too small for the claimed moderate hazard factory classification.",
    "osscClaimBeverageModerate": "The beverage alcohol content is too low for the claimed moderate hazard factory classification.",
    "osscClaimBeverageLow": "The beverage alcohol content is too high for the claimed low hazard factory classification.",
    "ofcProjectionPost": "An object extends too far beyond its supporting post.",
    "ofcProjectionBetween": "The suspended edge lies within the restricted band between widely spaced posts.",
    "ofcProjectionHorizontal": "The object projects too far into the path.",
    "ofcProjectionRail": "The handrail extends too far from the wall or guard.",
    "simpleEnvelopeStories": "The building exceeds the envelope worksheet story limit.",
    "simpleEnvelopeGross": "The gross area reaches or exceeds the envelope worksheet limit.",
    "simpleEnvelopeCurb": "A curb lacks the required insulation.",
    "simpleEnvelopeWindow": "The vertical fenestration share exceeds the worksheet limit.",
    "simpleEnvelopeSky": "The skylight share exceeds the worksheet limit.",
    "simpleHvacStories": "The building exceeds the HVAC worksheet story limit.",
    "simpleHvacGross": "The gross area reaches or exceeds the HVAC worksheet limit.",
    "simpleLightingGross": "The gross area reaches or exceeds the lighting worksheet limit.",
    "simpleLightingUse": "The selected use has insufficient floor area for the lighting worksheet.",
    "simpleSystemZone": "The selected system serves multiple zones.",
    "simpleSystemThermostat": "Neither qualifying thermostat arrangement is present.",
    "simpleSystemHumidity": "The humidity sequence permits unqualified simultaneous conditioning.",
    "simpleSystemSetback": "The required off-hours controls are missing.",
    "simpleSystemOptimum": "The qualifying supply system lacks optimum start.",
    "simpleSystemBalance": "The ducted system documents omit air balancing.",
    "simpleSystemInterlock": "The separate thermostats lack an interlock.",
    "simpleSystemSupplemental": "The heat pump can energize unnecessary backup heat.",
    "simpleSystemOutdoor": "The auxiliary heat staging or outdoor lockout is inadequate.",
    "worksheetLightInterior": "The proposed interior lighting power reaches or exceeds the worksheet limit.",
    "roomLightOfficeShutoff": "The space lacks shutoff above the low-load allowance.",
    "roomLightOfficeManual": "Manual control cannot provide both reduction and shutoff.",
    "roomLightOfficeSensor": "The sensor or its start mode does not suit the room.",
    "roomLightOfficeTravel": "The circulation controls miss a required sensing, setback or shutoff condition.",
    "roomLightOfficeGarage": "Device coverage or occupancy setback falls outside the garage requirements.",
    "roomLightRetailShutoff": "The space lacks shutoff above the low-load allowance.",
    "roomLightRetailSales": "The after-hours lighting sequence misses the required reduction or shutoff.",
    "roomLightRetailSensor": "The sensor or its start mode does not suit the room.",
    "roomLightRetailDaylight": "The toplit room lacks continuous daylight dimming.",
    "roomLightRetailTravel": "The circulation controls miss a required sensing, setback or shutoff condition.",
    "roomLightRetailGarage": "Device coverage or occupancy setback falls outside the garage requirements.",
    "roomLightSchoolShutoff": "The space lacks shutoff above the low-load allowance.",
    "roomLightSchoolSensor": "The sensor or its start mode does not suit the room.",
    "roomLightSchoolTravel": "The circulation controls miss a required sensing, setback or shutoff condition.",
    "roomLightSchoolGarage": "Device coverage or occupancy setback falls outside the garage requirements.",
    "exteriorLightPower": "Zone power exceeds the selected stand-alone area allowance.",
    "exteriorLightDaylight": "The exterior zone lacks automatic daylight shutoff.",
    "exteriorLightNonoperating": "The after-hours control sequence leaves too much exterior power on.",
    "exteriorLightParkingMotion": "The parking control fails its occupancy response or timing requirement.",
    "dryerLouverPlacement": "The louver face or duct recess falls outside the Portland alternative.",
    "dryerLouverFins": "Fin clearance or inclination misses the alternative.",
    "dryerLouverDamper": "The reviewed outlet lacks backdraft protection.",
    "dryerLouverSeparation": "The adjacent vents lack continuous matching separation.",
    "dryerLouverCleaning": "Access or cleaning details are incomplete.",
    "dryerLouverScreening": "The outlet includes another screen.",
    "stallHeadProjection": "The obstruction projects too far into the parking stall.",
    "stallHeadClearance": "The obstruction is too low above the parking floor.",
    "stallHeadMaterial": "Required material or sprinkler protection is absent.",
    "stallHeadVan": "The projection enters protected van parking.",
    "stallHeadCirculation": "The projection conflicts with a circulation area.",
    "stallHeadImpact": "The projected service lacks approved impact protection.",
    "serviceBarrierRating": "The selected service barrier lacks the required rating.",
    "serviceBarrierContinuity": "The service barrier is interrupted or fails to reach an interface.",
    "commercialAAVJustification": "The stated conditions do not preclude a conventional vent.",
    "commercialAAVListing": "The product lacks a confirmed listing by a recognized agency.",
    "commercialAAVStandards": "The valve evidence fails a required standard or test.",
    "commercialAAVInstallation": "The installation uses an excluded service or plenum.",
    "homeAAVWorkmanship": "The valve installation record identifies a workmanship or code issue.",
    "homeAAVGrouping": "The reviewed set exceeds the fixture limit or fails the grouping criteria.",
    "homeAAVRating": "The valve rating does not match the connected vent.",
    "homeAAVElevation": "The valve is too low relative to a served drain.",
    "homeAAVConnection": "The vent connection exceeds its reviewed length limit.",
    "homeAAVAccess": "Service access or air entry is inadequate.",
    "homeAAVStack": "The plumbing system lacks the required outdoor stack vent.",
    "homeAAVProhibited": "The valve serves excluded waste or is located in a plenum.",
    "homeAAVStandards": "The valve record fails the applicable material or performance requirement.",
    "thermostat23Smart": "The reviewed control lacks a qualifying smart thermostat feature or product qualification and no selected alternative meets the conditions.",
    "grayMarkDurability": "The inspected pipe markings lack durability or clarity.",
    "grayMarkIdentification": "The pipe lacks a qualifying identification method.",
    "grayMarkInterval": "A measured gap between markings exceeds the limit.",
    "grayWaterIsolation": "The survey identifies an excluded source or a direct potable connection.",
    "grayWaterListing": "The system or component records identify a listing or code deficiency.",
    "grayWaterDischarge": "The exterior discharge lacks the required environmental approval.",
    "grayWaterInstallation": "The installed components cannot be reconciled with identification or installation requirements.",
    "grayWaterTesting": "The reviewed system lacks the required flow test or leaks.",
    "grayWaterAnchoring": "Tank installation, restraint or inspection conditions are deficient.",
    "grayWaterAccess": "Venting or service access is inadequate.",
    "grayWaterSignage": "The tank lacks a required permanent marking.",
    "grayWaterOverflow": "The overflow path or its protection is deficient.",
    "grayWaterSize": "The overflow is smaller than the inlet.",
    "grayWaterConnections": "The vent sizing or connection fittings are deficient.",
    "grayWaterMaterial": "The tank material or certification record identifies a deficiency.",
    "grayWaterValves": "At least one valve is inaccessible.",
    "liftRoofWidth": "The roof walkway is narrower than the selected minimum.",
    "liftRoofConstruction": "The walkway fails a reviewed construction or continuity condition.",
    "liftRoofRailings": "A railing lacks the required protection.",
    "liftRoofIllumination": "The route to the elevator space is inadequately lit.",
    "boilerBankPowerSide": "An obstruction reduces power boiler side clearance below the required minimum.",
    "boilerBankPowerBank": "Power boilers in the same battery are too close together.",
    "boilerBankHeatingBank": "Heating boilers in the same battery are too close together.",
    "boilerBankManhole": "An obstruction limits entry at the heating boiler manhole.",
    "liftRoomSign": "An access door lacks the required exterior sign or wording.",
    "liftRoomMaterials": "The inspected sign assembly lacks durability or resistance to breakage.",
    "liftRoomLighting": "Lighting does not adequately cover the equipment access floor.",
    "liftRoomEquipment": "Unrelated equipment occupies the room without approval.",
    "liftRoomSecurity": "The security installation includes equipment outside the elevator control exception.",
    "homeLiftClearance": "The machine room electrical review identifies insufficient clearance.",
    "homeLiftLighting": "The lighting arrangement leaves a deficiency in the machine room.",
    "homeLiftLock": "The surveyed machine room lacks a lockable entrance.",
    "homeLiftOutsideAccess": "The hoistway equipment lacks external service access.",
    "homeLiftReach": "The access panels do not allow service from a safe reach position.",
    "homeLiftCeiling": "The hoistway ceiling contains a service panel.",
    "homeLiftInterlock": "The panel contact or the operation inhibit test is deficient.",
    "dumbwaiterAccess": "The reviewed machinery space lacks outside access for elevator personnel.",
    "dumbwaiterAscent": "The panel height triggers permanent access and neither route is confirmed permanent.",
    "dumbwaiterLadder": "The fixed ladder review identifies a design or installation deficiency.",
    "dumbwaiterStairs": "The provided stair fails the referenced stair review.",
    "liftRecallLocation": "The reviewed location lacks a required recall detector.",
    "liftRecallDetector": "The environment does not justify the alternative detector selection.",
    "liftRecallInstallation": "The installation review identifies a recall detector deficiency.",
    "liftRecallOutdoorOperation": "The installed outdoor lobby detector failed the recall operation check.",
    "recallControlOmission": "The control unit omission claim fails a location, building panel or fault response criterion.",
    "recallControlPlacement": "The reviewed machine room or control space contains restricted alarm equipment or wiring.",
    "recallControlSeparate": "The claim for a separate unit does not meet the existing system criteria.",
    "recallControlAnnunciator": "Visibility or audibility is inadequate at a reviewed annunciator.",
    "vesselInstallClearance": "The vessel review identifies a deficiency in working space or inspection access.",
    "vesselInstallPlates": "The vessel or a relief device has an inaccessible plate.",
    "vesselInstallWeights": "The nozzle load review omits a weight contribution.",
    "vesselInstallExpansion": "The nozzle review omits an expansion or environmental load consideration.",
    "vesselInstallVibration": "The review omits vibration effects on vessel connections.",
    "vesselInstallInstallation": "The independent piping review records a deficiency under the Oregon specialty code.",
    "pressureHistoryScrap": "The scrapping record identifies a marking or retention deficiency.",
    "pressureHistoryCycles": "Required cycle records or inspector verification are deficient.",
    "pressureHistoryRemote": "The inspector did not accept all remote visual equipment results.",
    "pressureHistoryAlteration": "The pressure rating decrease was not treated as an alteration.",
    "pressureHistoryRerating": "The alteration review identifies a deficiency in the pressure rating reduction.",
    "inspectionCyclePowerInternal": "The internal inspection gap exceeds the interval for this equipment class.",
    "inspectionCyclePowerExternal": "The external inspection gap exceeds the interval for this equipment class.",
    "inspectionCycleCastExternal": "The external inspection gap exceeds the interval for this equipment class.",
    "inspectionCycleSteamInternal": "The internal inspection gap exceeds the interval for this equipment class.",
    "inspectionCycleSteamExternal": "The external inspection gap exceeds the interval for this equipment class.",
    "inspectionCycleWaterInternal": "The internal inspection gap exceeds the interval for this equipment class.",
    "inspectionCycleWaterExternal": "The external inspection gap exceeds the interval for this equipment class.",
    "inspectionCycleAmmoniaExternal": "The external inspection gap exceeds the interval for this equipment class.",
    "inspectionCycleAirInternal": "The internal inspection gap exceeds the interval for this equipment class.",
    "inspectionCycleAirExternal": "The external inspection gap exceeds the interval for this equipment class.",
    "inspectionCycleBeverageInternal": "The internal inspection gap exceeds the interval for this equipment class.",
    "inspectionCycleBeverageExternal": "The external inspection gap exceeds the interval for this equipment class.",
    "inspectionCycleExposedInternal": "The internal inspection gap exceeds the interval for this equipment class.",
    "inspectionCycleExposedExternal": "The external inspection gap exceeds the interval for this equipment class.",
    "inspectionCycleResidualExternal": "The external inspection gap exceeds the interval for this equipment class.",
    "inspectionCycleHazardInternal": "The internal inspection gap exceeds the interval for this equipment class.",
    "inspectionCycleHazardExternal": "The external inspection gap exceeds the interval for this equipment class.",
    "inspectionCycleAssemblyInternal": "The internal inspection gap exceeds the interval for this equipment class.",
    "inspectionCycleAssemblyExternal": "The external inspection gap exceeds the interval for this equipment class.",
    "pipeWorkTiming": "The complete record lacks an inspection during the work.",
    "pipeWorkMaterial": "The inspector's material verification is deficient.",
    "pipeWorkWelding": "Welding verification is deficient.",
    "pipeWorkBrazing": "Brazing verification is deficient.",
    "pipeWorkSupport": "The inspection record identifies deficient support verification.",
    "pipeWorkTests": "The ordered weld testing remains unverified.",
    "pipeWorkProgram": "The welding program lacks required safeguards.",
    "pipeWorkProgramReview": "The welding program review does not meet the inspector requirements.",
    "pipeWorkRepairMaterials": "The code repair used unsuitable materials.",
    "pipeWorkNotice": "Advance notice to a qualifying inspector is deficient.",
    "pipeWorkProposedReview": "The proposed work lacks review by the notified inspector.",
    "pipeWorkCompletedInspection": "The notified inspector did not verify the completed work.",
    "ductlessDisconnectPower": "The indoor unit draws power from a different source.",
    "ductlessDisconnectControl": "The indoor control feed originates outside the outdoor unit.",
    "ductlessDisconnectLocation": "The shared disconnect is away from the outdoor unit.",
    "ductlessDisconnectLocking": "The shared disconnect lacks a locking provision.",
    "ductlessDisconnectEligibility": "The shared disconnect arrangement fails a wiring, location or locking condition.",
    "panelProtectionIndividualLocation": "The individual protective device is absent or in the wrong location.",
    "panelProtectionIndividualRating": "The individual protective device exceeds the panel rating.",
    "panelProtectionServiceEligibility": "The service configuration fails a condition for the multiple disconnect exception.",
    "panelProtectionSecondBus": "The grouped mains feed a second bus in this panel assembly.",
    "panelProtectionDualSupply": "The supply arrangement lacks a qualifying pair of protective devices.",
    "panelProtectionDualRating": "The combined rating of the mains exceeds the panel rating.",
    "panelProtectionDeviceCount": "The panel contains too many protective devices for this exception.",
    "panelProtectionExistingResidential": "The installation fails an existing residential service panel condition.",
    "outletProductDamp": "The damp location receptacle lacks weather resistance certification.",
    "outletProductWet": "The wet location receptacle lacks weather resistance certification.",
    "outletProductIdentification": "The wet location receptacle lacks weather resistance identification.",
    "outletProductTamper": "The selected receptacle lacks tamper resistance certification.",
    "pumpProtectionAppliance": "The pump lacks Class A personnel protection and no exception is claimed.",
    "pumpProtectionReceptacle": "The claimed pump exception lacks a qualifying single receptacle or the required warning.",
    "solarShutdownFunction": "The new building circuits lack a shutdown function.",
    "solarShutdownExisting": "An affected existing photovoltaic system lacks a shutdown function.",
    "solarShutdownPresence": "The reviewed system has no shutdown initiation device.",
    "solarShutdownKind": "A device lacks a qualifying disconnect role or switch certification.",
    "solarShutdownInstructions": "The instructions do not support every initiation device.",
    "solarShutdownAccess": "An initiation device lacks ready access.",
    "solarShutdownOutdoor": "A dwelling initiation device is indoors.",
    "motorProtectionConverter": "An interrupter is installed between the converter output and the motor.",
    "motorProtectionPoolDrive": "The pool motor has ground fault protection on the drive output path.",
    "motorProtectionPoolOutlet": "The pool motor outlet lacks the reviewed protection and no exception was claimed.",
    "motorProtectionLowVoltage": "The low voltage motor or its supply fails an exception condition.",
    "hazardBondProvided": "The reviewed connection lacks a bonding means.",
    "hazardBondMethod": "No listed or mechanically secured means qualifies at this bonding point.",
    "conduitSealPresence": "No seal was identified for this conduit exit.",
    "conduitSealDistance": "The seal is too far from the boundary under the selected unit basis, even allowing for survey error.",
    "conduitSealAccess": "The seal cannot be accessed.",
    "conduitSealIdentification": "The identification does not cover the required gas passage control.",
    "conduitSealMigration": "The design or installation does not adequately limit gas or vapor transfer.",
    "conduitSealContinuity": "The reviewed conduit method changes before it reaches the boundary.",
    "conduitSealThread": "The seal connection lacks the required threading.",
    "conduitSealFittings": "The survey identifies an intervening fitting without a claimed reducer allowance.",
    "dryerExhaustOutdoors": "The dryer duct discharges inside the building.",
    "dryerExhaustOutlet": "The outlet neither opens fully nor follows the termination instructions.",
    "dryerExhaustDamper": "The outlet lacks a backdraft damper.",
    "dryerExhaustScreen": "A screen covers the dryer outlet.",
    "dryerExhaustSpacing": "The largest surveyed support gap exceeds the selected limit.",
    "dryerExhaustSecured": "The exhaust duct is unsecured.",
    "dryerExhaustDirection": "A duct insert faces against the airflow.",
    "dryerExhaustTape": "The joints lack the required listed tape seal.",
    "dryerExhaustProtrusion": "A joining fastener protrudes into the duct.",
    "dryerExhaustCavity": "The cavity cannot accommodate the duct without distortion.",
    "dryerExhaustSingle": "The transition consists of multiple pieces.",
    "dryerExhaustLength": "The surveyed transition exceeds the selected length limit.",
    "dryerExhaustConcealment": "The transition is concealed within construction.",
    "dryerExhaustBlocking": "The duct contains a flow-blocking device.",
    "dryerExhaustMakeup": "The exhaust rate triggers makeup air and none was provided.",
    "dryerExhaustCloset": "No surveyed closet opening meets the required area.",
    "exhaustOpeningGravity": "A gravity intake lies too close to the exhaust.",
    "exhaustOpeningDoor": "A door lies too close to the outlet.",
    "exhaustOpeningWindow": "An operable window lies too close to the outlet.",
    "exhaustOpeningMechanical": "An intake fails the distance and elevation alternatives without a qualifying combination fitting.",
    "cookingExhaustProvided": "The cooking appliance lacks exhaust equipment.",
    "cookingExhaustBroilerHood": "The broiler lacks a hood or the integral alternative fails a qualification.",
    "cookingExhaustMetal": "The broiler hood is not metal.",
    "cookingExhaustThickness": "The hood metal falls short of the selected minimum.",
    "cookingExhaustWidth": "The hood is narrower than the broiler.",
    "cookingExhaustCoverage": "The hood misses part of the cooking footprint or is misplaced.",
    "cookingExhaustClearance": "An overhead surface is too close to the hood.",
    "cookingExhaustDischarge": "The cooking exhaust lacks ducted discharge to the exterior.",
    "cookingExhaustSmooth": "The duct interior is unsuitable for smooth flow.",
    "cookingExhaustAirtight": "The duct is not airtight.",
    "cookingExhaustBackdraft": "The exhaust lacks a backdraft damper.",
    "cookingExhaustIndependent": "The exhaust shares ductwork with another system.",
    "cookingExhaustDuctless": "The ductless installation fails at least one exception condition.",
    "cookingExhaustMakeup": "The system exceeds the makeup air trigger and lacks a supply.",
    "cookingExhaustBalance": "The reviewed makeup air rate does not approximately balance the exhaust.",
    "cookingExhaustMakeupDamper": "The makeup system lacks a qualifying damper.",
    "ductInstallationFastening": "Duct joint fastening is deficient.",
    "ductInstallationSealing": "A duct connection lacks an adequate seal.",
    "ductInstallationTape": "A metal duct connection relies on restricted tape use.",
    "ductInstallationSpacing": "Surveyed metal duct supports are too far apart.",
    "ductInstallationStrap": "A support strap is too narrow.",
    "ductInstallationGauge": "A support strap misses the required gauge.",
    "ductInstallationWire": "The support wire specification is deficient.",
    "ductInstallationFactory": "A listed factory duct has incorrect support.",
    "ductInstallationFibrous": "Fiberglass duct supports miss the reviewed standard.",
    "ductInstallationWeather": "Outdoor duct protection is deficient.",
    "ductInstallationFireblock": "A duct covering crosses a fireblocked assembly.",
    "ductInstallationEarth": "The surveyed duct is too close to earth.",
    "ductInstallationFlood": "The flood protection review identified a deficiency.",
    "ductInstallationEnvelope": "A supply or return run fails the location review.",
    "ductInstallationProtection": "Protection at a rated assembly fails the referenced review.",
    "buriedDuctMaterial": "The underground duct lacks a qualifying approved material.",
    "buriedDuctPlasticHeat": "The design temperature exceeds the plastic system limit.",
    "buriedDuctCorrosion": "The buried metal lacks qualifying corrosion protection.",
    "buriedDuctInstructions": "The surveyed installation conflicts with the product instructions.",
    "buriedDuctPlasticClass": "Plastic material classification is deficient.",
    "buriedDuctPlasticLoading": "Required external loading properties are deficient.",
    "buriedDuctDrainSlope": "The duct lacks fall to drainage.",
    "buriedDuctDrainAccess": "The drainage point lacks access.",
    "buriedDuctSealed": "The duct lacked a seal before cover.",
    "buriedDuctSecured": "The duct was unsecured before cover.",
    "buriedDuctTested": "The required test did not precede cover.",
    "cavityAirNewUse": "New work uses an unqualified cavity as an air path.",
    "cavityAirGypsumHeat": "The air is too hot for this gypsum installation.",
    "cavityAirCondensation": "The gypsum is subject to condensation.",
    "cavityAirSupply": "A stud or solid floor joist cavity conveys supply air.",
    "cavityAirRated": "The air path occupies a required rated assembly.",
    "cavityAirLevels": "A stud cavity receives air from more than one floor.",
    "cavityAirPenetrations": "Floor penetration protection is deficient.",
    "cavityAirBlocking": "The air path lacks qualifying fireblocking.",
    "cavityAirLeakage": "Air can enter from other spaces.",
    "cavityAirCrawl": "The crawlspace itself serves as a plenum.",
    "returnAirSizing": "No qualifying sizing method was confirmed.",
    "returnAirDwelling": "The return air path crosses dwelling units.",
    "combustionAirElevation": "The combustion air opening is too low.",
    "ventEnclosureEnclosed": "A surveyed vent crossing lacks continuous enclosure.",
    "ventEnclosureContact": "The enclosure allows contact with the vent.",
    "ventEnclosureDamage": "The enclosure leaves the vent vulnerable to damage.",
    "oilVentDevice": "The verified oil furnace inventory lacks a blocked vent device.",
    "oilVentCutoff": "Burner shutdown on obstruction is deficient.",
    "oilVentReset": "The device lacks a qualifying manual reset.",
    "oilVentInstallation": "The device installation conflicts with its instructions.",
    "poweredEquipmentListed": "The powered equipment lacks the applicable listing.",
    "poweredEquipmentLabeled": "The powered equipment label is deficient.",
    "poweredEquipmentInstallation": "The installation conflicts with product instructions.",
    "stationaryGeneratorLocation": "The surveyed generator location lacks approval.",
    "stationaryGeneratorListing": "The installation conflicts with the generator listing.",
    "stationaryGeneratorInstructions": "The installation departs from the generator instructions.",
    "stationaryGeneratorElectrical": "The electrical review identified a discrepancy in the installation.",
    "kilnCanopy": "The inspected canopy is missing or displaced from the kiln.",
    "kilnSupports": "The hood support assembly lacks the required noncombustible support.",
    "kilnHeight": "The hood opening lies outside the allowable height range.",
    "kilnArea": "The hood opening area is smaller than the kiln top.",
    "kilnDuctArea": "The gravity duct is undersized for the hood opening.",
    "kilnVertical": "The hood lacks a verified vertical exhaust path to the exterior.",
    "kilnConstruction": "The duct and hood construction do not match.",
    "kilnShield": "The outlet lacks rain protection or its shield restricts the opening.",
    "kilnDuctSupports": "A duct section lacks noncombustible support.",
    "kilnMakeup": "The room receives less makeup air than the hood removes.",
    "kilnMaterial": "The surveyed hood sheet is too thin for the chosen galvanized steel route.",
    "kilnOutlet": "The outlet is too close to a surveyed opening or adjacent property line.",
    "kilnRise": "The outlet is too low above nearby construction.",
    "kilnSeparation": "The hood or duct lies too close to combustible construction.",
    "commonVentFloor": "The common vent serves appliances on different floors.",
    "commonVentOffset": "Inlet openings overlap across the vent.",
    "commonVentPressure": "A natural draft connector joins a positive pressure mechanical draft section.",
    "commonVentMixed": "The shared solid fuel installation lacks the specific listing or label for the connection.",
    "commonVentSmaller": "A smaller connector enters below the highest feasible position.",
    "commonVentPilot": "An automatically controlled gas appliance lacks automatic pilot protection.",
    "commonVentEntry": "The connection lacks the required separation or suitable fitting at the chimney.",
    "chimneySafety": "The inspection found the chimney unsafe for its intended service.",
    "chimneyExposure": "The exposed chimney lacks an approved liner or documented alternative approval.",
    "chimneyCondensate": "The approved liner required for condensate is missing.",
    "chimneyUpper": "The effective passage is too large for the surveyed connector areas.",
    "chimneyLower": "The effective passage is undersized for the connector assembly.",
    "chimneyPassage": "The passageway review identified a discrepancy.",
    "chimneyCleanout": "The inspected entry height or cleanout arrangement fails the selected route.",
    "hydronicStaticLoad": "The piping design review found inadequate hydrostatic resistance.",
    "hydronicDynamicLoad": "The piping design review found inadequate hydrodynamic resistance.",
    "hydronicBuoyancy": "The piping design does not adequately resist buoyancy.",
    "hydronicLoopStatic": "The ground loop lacks adequate hydrostatic resistance.",
    "hydronicLoopDynamic": "The ground loop lacks adequate hydrodynamic resistance.",
    "hydronicLoopBuoyancy": "The ground loop design does not adequately resist buoyancy.",
    "hydronicPriorTest": "The floor circuit lacks a conforming pressure test before concrete placement.",
    "hydronicPour": "The floor circuit pressure departed from the proposed operating pressure.",
    "oilStorageQuantity": "Indoor fuel oil exceeds the ordinary storage limit without a qualifying heating arrangement.",
    "oilTankListing": "The supply tank lacks a qualifying listing.",
    "oilTankLabel": "The supply tank lacks a qualifying label.",
    "oilTankIndoor": "The indoor tank product review identified a discrepancy.",
    "oilTankSupports": "The tank supports lack rigidity or noncombustible construction.",
    "oilTankStability": "The tank support arrangement permits settlement or shifting.",
    "oilTankFoundation": "The excavation threatens an existing foundation.",
    "residentialHeaterFlood": "The heater or its controls lack verified flood protection.",
    "residentialHeaterInstructions": "The installation conflicts with the water heater instructions.",
    "residentialHeaterPlumbing": "The plumbing or residential review identified a discrepancy.",
    "residentialHeaterAttic": "The attic installation review identified a discrepancy.",
    "residentialHeaterGas": "The gas installation review identified a discrepancy.",
    "residentialHeaterElectric": "The domestic electric heater failed the product review.",
    "residentialHeaterOil": "The oil water heater failed the product review.",
    "residentialHeaterSolar": "The solar installation or product has a review discrepancy.",
    "residentialHeaterSolid": "The solid fuel water heater failed the product review.",
    "residentialHeaterPoolInstructions": "The installation conflicts with the pool or spa heater instructions.",
    "residentialHeaterPoolOil": "The oil pool heater failed the product review.",
    "residentialHeaterPoolElectric": "The electric pool or spa heater failed the product review.",
    "residentialHeaterHeatPump": "The heat pump equipment failed both product review routes.",
    "solarLoopRelief": "The reviewed collector lacks effective pressure relief.",
    "solarLoopIsolation": "A section can be isolated from relief protection.",
    "solarLoopIndirectValve": "The indirect loop valve failed its standards review.",
    "solarLoopPressure": "The collector working pressure rating falls below the relief setting.",
    "solarLoopWinter": "The collector lacks adequate protection at the verified winter design temperature.",
    "solarLoopFreezeStandard": "The freeze protection design failed its standards review.",
    "solarLoopDrainBack": "The drain-back installation failed its separate review.",
    "solarLoopFreezeValve": "The freeze protection valve installation failed its separate review.",
    "solarReadyPanelSize": "The panel-side box is too small on at least one axis.",
    "solarReadyPanelMetal": "The panel-side box or cover fails the material review.",
    "solarReadyDistance": "The verified box separation exceeds the panel limit.",
    "solarReadyRaceway": "The attic raceway fails a construction or continuity check.",
    "solarReadySize": "The raceway trade size falls below the selected minimum.",
    "solarReadyAtticAccess": "The attic termination failed its access review.",
    "solarReadyClearance": "The attic termination lacks vertical clearance.",
    "solarReadyAtticSize": "The attic box is too small on at least one axis.",
    "solarReadyAtticMetal": "The attic box fails the material or cover review.",
    "solarReadyInsulation": "The box is too close to the insulation.",
    "solarReadyMarking": "The attic box lacks the required solar identification.",
    "solarReadyReservation": "The main panel lacks the required breaker reservation.",
    "solarReadyLabel": "The reserved solar breaker space lacks the required identification.",
    "pvLocationZoning": "The zoning review found a conflict at this location.",
    "pvLocationFlood": "The applicable flood review found a deficiency.",
    "pvLocationEgress": "A required egress route is restricted.",
    "pvLocationEscape": "The PV system restricts an emergency opening.",
    "pvLocationLight": "The installation compromises required light.",
    "pvLocationVentilation": "The installation compromises required ventilation.",
    "pvLocationFeatures": "A rooftop feature cannot function as required.",
    "pvLocationEquipment": "The closest equipment lacks service clearance from the PV system.",
    "pvLocationMechanical": "The independent mechanical review found a deficiency.",
    "pvLocationDrainage": "The PV installation obstructs drainage.",
    "pvLocationValleySupports": "A vertical support or penetration enters the valley exclusion zone.",
    "pvLocationValleyHeight": "The verified valley extension lacks clearance above the roof.",
    "pvPathSides": "Fewer than three eligible sides provide the required width.",
    "pvPathSupport": "A required pathway lacks structural support.",
    "pvPathBottom": "A steep roof uses its lower edge as a pathway.",
    "pvPathRidge": "A ridge side lacks the required clear width.",
    "pvPathTraverse": "The selected reduced layout lacks sufficient ridge to eave access.",
    "pvPathIntermediate": "An intermediate route lacks clear width.",
    "pvPathSpacing": "An uninterrupted array run exceeds the spacing limit.",
    "pvPathBlocks": "A continuous array section exceeds the area limit.",
    "pvPathCutouts": "An intermediate path has no adjacent cutout.",
    "pvPathReach": "Part of an intermediate path is too far from a cutout.",
    "pvPathValley": "A pathway enters the restricted valley strip.",
    "pvPathDisconnect": "A disconnect occupies a required access route.",
    "pvPathJunction": "A junction box occupies a required route.",
    "pvPathCombiner": "A combiner box occupies a required route.",
    "pvPathGutters": "An electrical gutter occupies a required route.",
    "pvPathRaceways": "A raceway crossing conflicts with the reviewed roof condition.",
    "pvRoofModuleListing": "The module listing and label review found no qualifying route.",
    "pvRoofInverter": "The inverter lacks a verified listing or label.",
    "pvRoofRack": "The reviewed rack lacks an accepted approval route.",
    "pvRoofCorrosion": "A weather-exposed component lacks approved corrosion resistance.",
    "pvRoofSnow": "Snow loading exceeds the prescriptive roof limit.",
    "pvRoofExposure": "Wind exposure is outside the prescriptive categories.",
    "pvRoofFraming": "A measured rafter interval exceeds the corrected prescriptive maximum.",
    "pvRoofStructure": "The existing framing review found a deficiency.",
    "pvRoofCovering": "The roof material or layer count falls outside the prescriptive route.",
    "pvRoofLoad": "The panel and rack weight exceeds the prescriptive limit.",
    "pvRoofHeight": "The top of the module exceeds the prescriptive height limit.",
    "pvRoofInstallation": "The reviewed mounting detail does not match an accepted prescriptive arrangement.",
    "pvRoofDirect": "The direct fastening review found an unsupported attachment.",
    "pvRoofSpacing": "The measured attachment spacing exceeds the applicable limit.",
    "pvRoofSeam": "The reviewed clamps do not attach directly to a qualifying standing seam system.",
    "pvRoofClampRange": "The along-seam clamp spacing falls outside the prescriptive range.",
    "pvRoofClampArea": "The product of the two clamp spacings exceeds the allowed area.",
    "pvRoofUplift": "The clamp rating is insufficient for its spacing.",
    "pvRoofSteel": "The reviewed metal panel fails the steel thickness requirement.",
    "pvRoofPanelWidth": "A metal roofing panel exceeds the prescriptive width limit.",
    "pvRoofFasteners": "The panel fastener review found a deficiency.",
    "pvRoofSheathing": "The wood panel or nailing review found a deficiency.",
    "pvRoofLoadCases": "A required roof load case failed its structural review.",
    "pvRoofWind": "The wind design review found a deficiency.",
    "pvRoofFire": "The installation fails the applicable roof fire classification review.",
    "pvRoofPenetrations": "An affected penetration lacks compliant weather protection.",
    "gasRegulatorImpact": "The outdoor regulator lacks verified protection from vehicle impact.",
    "gasRegulatorOpening": "The discharge is too close horizontally to a lower opening.",
    "gasRegulatorHazard": "The discharge is too close to a reviewed ignition source or inlet.",
    "gasRegulatorVentReview": "The separate vent review identified an unmet requirement.",
    "gasRegulatorMaterial": "The selected vent material failed the piping material review.",
    "gasRegulatorSize": "The smallest vent line size falls below the device connection size.",
    "gasRegulatorOutlet": "The surveyed vent does not discharge outdoors.",
    "gasRegulatorIndependent": "The vent route is shared or serves multiple devices.",
    "gasRegulatorLength": "The run exceeds the documented manufacturer limit.",
    "gasHoldActivation": "The activation record does not establish the required prior approval.",
    "gasHoldVisual": "The inspection record identifies a missing visual examination.",
    "gasHoldRough": "The rough inspection record shows a timing or installation deficiency.",
    "gasHoldFinalStage": "The recorded final inspection was out of sequence.",
    "gasHoldInstrument": "The instrument record identifies a suitability or calibration deficiency.",
    "gasHoldIsolation": "The record identifies a source isolation deficiency.",
    "gasHoldGauge": "The recorded mechanical gauge scale does not match the upper service band.",
    "gasHoldListing": "The documented use conflicts with the gauge listing.",
    "gasHoldPressure": "The documented minimum pressure falls short for the assigned branch.",
    "gasHoldDuration": "The completed hold interval was too short for the assigned branch.",
    "gasHoldDrop": "The completed record reports a perceptible pressure drop.",
    "gasPipeBonding": "The electrical review identified a bonding deficiency.",
    "gasPipeMarking": "The reviewed pipe length lacks manufacturer identification.",
    "gasPipeStandards": "The material review found a standards deficiency.",
    "gasPipeSizing": "No reviewed sizing route qualifies.",
    "gasPipeSealant": "The reviewed threaded joint lacks sealing material.",
    "gasPipeSealProperties": "A sealant property failed the compatibility review.",
    "gasPipeConcealed": "The concealed fitting has no qualifying method or listing.",
    "gasPipeZinc": "The recorded protection relies on zinc alone.",
    "gasPipeCorrosion": "The underground steel protection has no verified qualifying route.",
    "gasPipePlasticLocation": "The reviewed plastic segment fails an outdoor or burial condition.",
    "gasPipeFootprint": "The surveyed pipe overlaps a building or slab footprint from below.",
    "gasPipePressure": "The operating pressure interval exceeds the applicable plastic pipe limit.",
    "gasPipeSupports": "The reviewed supports failed a suitability, strength or quality check.",
    "gasPipeVibration": "The support spacing review identifies excessive vibration.",
    "garageApplianceAnchorage": "The appliance fastening lacks the required approval.",
    "garageApplianceMechanicalIgnition": "The lowest reviewed ignition source falls below the mechanical minimum.",
    "garageApplianceBarrier": "The exposed appliance lacks an approved barrier.",
    "garageApplianceDesignedVentilation": "The special ventilation review found a design or air supply deficiency.",
    "garageApplianceListing": "The product record fails the listing or alternative approval check.",
    "garageApplianceTrussDesign": "The reviewed alteration lacks design approval.",
    "garageApplianceTrussCapacity": "The reviewed truss has no verified capacity for the added load.",
    "garageApplianceWood": "Neither the manufacturer nor the design supports the modification.",
    "garageApplianceDesignedAir": "The combustion air review found a method or supply deficiency.",
    "garageApplianceGasIgnition": "The reviewed ignition source falls below the fuel gas minimum.",
    "garageApplianceClearance": "The unprotected appliance has insufficient clearance above the floor.",
    "gasMakeupInterference": "The interfering exhaust lacks makeup air.",
    "gasMakeupDestination": "The required makeup air does not reach the ventilated area.",
    "gasMakeupQuantity": "The available makeup airflow falls short of exhaust demand.",
    "gasMakeupDuct": "The round makeup air duct has too little clear diameter.",
    "floodServiceElevation": "The service item is below its verified flood elevation.",
    "floodServiceMount": "The service item is mounted on a breakaway wall.",
    "floodServicePenetration": "The service item penetrates a breakaway wall.",
    "floodServiceWater": "The low installation lacks the reviewed water protection.",
    "floodServiceLoads": "The reviewed low installation lacks flood load resistance.",
    "floodServiceGasElevation": "The gas furnace is below its verified flood elevation.",
    "floodServiceCoastalTank": "The tank falls below the coastal elevation.",
    "floodServicePlatform": "The tank platform lacks a qualifying support arrangement.",
    "floodServiceTank": "The low tank lacks adequate anchorage for the base flood.",
    "homeOutdoorSupport": "The inspected outdoor equipment lacks a supporting foundation or pad.",
    "homeOutdoorAttachment": "The inspected installation lacks the required support or fastening.",
    "hpwhInstructions": "The general condensate installation differs from the reviewed instructions.",
    "hpwhDisposal": "The alternate drain destination lacks approval.",
    "hpwhFreeze": "The exposed portion of the drain lacks complete heat tracing.",
    "hpwhOutlet": "The outdoor termination or its penetration lacks required trace coverage.",
    "hpwhCold": "The applicable cold-climate installation condition was not met.",
    "adaTransferSize": "The transfer compartment misses a fixed inside dimension.",
    "adaTransferEntry": "The entry is too narrow or incorrectly located.",
    "adaTransferClearance": "The adjacent transfer area has insufficient clearance or is misplaced.",
    "adaRollInSize": "The standard roll-in compartment is too small.",
    "adaRollInEntry": "The standard roll-in entry is too narrow or misplaced.",
    "adaRollInClearance": "The adjacent clear area falls short or is misplaced.",
    "adaAlternateSize": "The long span or fixed short span is unsuitable.",
    "adaAlternateEntry": "The entry is too narrow or incorrectly placed on the long side.",
    "adaShowerBars": "The bar inspection or configuration check failed.",
    "adaSeatHeight": "The seat top is outside the permitted height range.",
    "adaSeatPosition": "The seat ends too far from the opening or has the wrong wall arrangement.",
    "adaSeatRectangle": "A rectangular seat edge is outside its allowed range.",
    "adaSeatLShape": "An edge of the main seat or return misses its allowed range.",
    "adaSeatStrength": "The stress review identified an inadequate seat assembly.",
    "adaShowerSeat": "A seat is missing, unsuitable or failed inspection.",
    "adaShowerOperation": "The operable parts failed the inspection.",
    "adaTransferControls": "The surveyed control or fitting placement fails the selected location check.",
    "adaRollInControls": "The surveyed control or fitting placement fails the selected location check.",
    "adaAlternateControls": "The surveyed control or fitting placement fails the selected location check.",
    "adaShowerSpray": "The hose, spray functions, shutoff or bar access is unsuitable.",
    "adaShowerWater": "The measured delivery temperature exceeds the selected maximum.",
    "adaShowerThreshold": "The threshold height or transition profile failed the check.",
    "adaShowerEnclosure": "The enclosure obstructs operation or transfer.",
    "adaUrinalHeight": "The fixture type or wall-hung rim height is unsuitable.",
    "adaUrinalDepth": "The fixture is too shallow from the outer rim to the back.",
    "adaUrinalFloor": "The approach, clear dimensions or surface failed the floor check.",
    "adaUrinalControls": "The flush type, operating conditions or location failed the control check.",
    "insulationProduct26": "The installation conflicts with its listing or instructions.",
    "insulationBatt26": "A practicable warm-side contact was missed.",
    "insulationExposure26": "The survey identifies inadequate impact or sunlight protection.",
    "insulationAccess26": "The access route damages or compresses insulation.",
    "insulationVapor26": "The recorded vapor retarder inspection found a departure.",
    "insulationCover26": "The required ground cover is absent or failed installation review.",
    "adaBasinFloor": "The approach or usable level floor space falls short.",
    "adaBasinAlcove": "The recessed approach is too narrow for its depth.",
    "adaBasinKnee": "The usable knee space is too small or the taper is unsuitable.",
    "adaBasinToe": "The usable toe space is too small after accounting for knee depth.",
    "adaBasinCabinet": "The cabinetry or concealed finishes do not meet the removal conditions.",
    "adaBasinHeight": "The installed surface or adjustment arrangement falls outside the applicable limits.",
    "adaBasinFaucet": "The faucet requires excessive force or an unsuitable hand motion.",
    "adaBasinMetering": "The tested faucet shuts off too quickly.",
    "adaBasinPipes": "Exposed piping or a rough surface presents a contact hazard.",
    "adaToiletLocation": "The side or rear boundary, approach or centerline is unsuitable.",
    "adaCompartmentWidth": "The compartment is too narrow perpendicular to its side wall.",
    "adaCompartmentDepth": "The compartment is too shallow for the identified mounting.",
    "adaToiletClearance": "The clearance footprint falls short along at least one axis.",
    "adaToiletOverlap": "The recorded overlap intrudes on reserved transfer space.",
    "adaToiletSeat": "The seat height or spring mechanism conflicts with the selected arrangement.",
    "adaToiletSideBar": "The side bar is absent, has an unsuitable span or failed inspection.",
    "adaToiletRearBar": "The rear bar is absent, falls short or failed inspection.",
    "adaToiletFlush": "The flush control type, position or operation failed the inspection.",
    "adaToiletDispenser": "The dispenser is absent or its location or delivery failed the check.",
    "adaMirrorHeight": "The bottom of the reflecting surface is too high for the selected location.",
    "adaShelfHeight": "The shelf surface is outside the permitted height range.",
    "lavatoryRate26": "The lavatory flow interval exceeds the limit for the confirmed use and occupancy.",
    "urinalVolume26": "Average flush volume exceeds the limit or the flushing urinal fails the required efficiency specification.",
    "kitchenRate26": "The kitchen faucet rating exceeds the ordinary flow limit.",
    "insulationAttic26": "The attic survey identifies a venting, slope or headroom deficiency.",
    "insulationDepth26": "The depth markers or foam certification fail a checked requirement.",
    "insulationVent26": "The clearance or sleeve at an unlisted vent is inadequate.",
    "insulationRecess26": "The fixture fails a rating, sealing or installation check.",
    "insulationBaffle26": "A baffle or ventilation opening fails the inspection.",
    "insulationBuried26": "Below-grade insulation has a material, extent, protection or drainage defect.",
    "insulationHatch26": "The hatch insulation or weather stripping is inadequate.",
    "insulationDam26": "A permanent loose-fill retainer is missing or inadequate.",
    "insulationDoor26": "The access door transmittance exceeds the verified maximum.",
    "insulationStair26": "The stair fails a thermal, opening area or weather stripping requirement.",
    "envelopeLabel26": "A required label is missing or fails a placement, content or retention check.",
    "envelopeSolarium26": "A solarium lacks a single complete glazing description.",
    "envelopeAlteration26": "The highest alteration window transmittance exceeds the confirmed limit.",
    "envelopeHeaders26": "At least one header group has insufficient insulation.",
    "envelopeBelowGrade26": "Below-grade insulation stops short or is discontinuous.",
    "envelopeCeiling26": "The ceiling detail lacks an accepted edge method or full thermal coverage.",
    "envelopePerimeter26": "Perimeter insulation coverage, run or burial falls short.",
    "envelopeHydronic26": "The heated slab lacks full underside coverage or adequate insulation.",
    "simAnnual26": "The proposed annual result exceeds its reference allowance.",
    "simEnvelope26": "The proposed envelope conductance exceeds the simulation allowance.",
    "simTool26": "The selected tool lacks approval or a checked simulation capability.",
    "simInputs26": "A supplemental input source lacks approval.",
    "simVendor26": "The vendor record identifies a test or publication deficiency.",
    "simPermit26": "The proposed simulation report lacks required evidence.",
    "simOccupancy26": "The final simulation report lacks required confirmation or site evidence.",
    "airContinuity26": "The barrier record identifies a coverage, alignment or warm-side placement defect.",
    "airSealant26": "The record identifies permeable insulation used to seal leaks.",
    "airJoints26": "The exterior seal survey identifies a defect or missing approval.",
    "airBlower26": "The dwelling test exceeds the selected leakage limit.",
    "airDuctTest26": "The dwelling leakage test for the duct exception exceeds the limit.",
    "airPlate26": "The wall covering lacks an approved seal at the plate.",
    "airGeneral26": "The barrier survey identifies discontinuity, misalignment or unsealed breaks.",
    "airCeiling26": "The ceiling barrier is misaligned or has gaps.",
    "airAttic26": "An attic opening lacks a gasket or seal.",
    "airWalls26": "A wall connection or plate penetration remains unsealed.",
    "airKnee26": "The survey found an unsealed knee wall.",
    "airRim26": "A rim joist is outside the thermal boundary or lacks a continuous barrier.",
    "airFloor26": "A floor insulation edge lacks a barrier.",
    "airShaft26": "A shaft or penetration has an unsealed opening.",
    "airGarage26": "An air path remains between the garage and conditioned space.",
    "airLights26": "A recessed fixture is unsealed at the finish.",
    "airBath26": "An exterior bathing wall lacks a separating barrier.",
    "airBoxes26": "Neither sealing option is documented as effective at the affected boxes.",
    "airBoots26": "A register boot is unsealed where it crosses the thermal boundary.",
    "backupLockout26": "The configuration allows backup heat during adequate normal compressor operation.",
    "backupEvent26": "The event record rules out every identified trigger for supplemental operation.",
    "openingRate26": "The leakage interval exceeds the applicable product limit.",
    "openingTest26": "Product test coverage or laboratory credentials are deficient.",
    "openingListing26": "The manufacturer listing or product label is absent.",
    "openingSeal26": "The opening inspection or elected air sealing route records a deficiency.",
    "openingGlass26": "The glass record identifies a conformance or certification deficiency.",
    "eriScore26": "The dwelling index exceeds the ceiling for the stated climate zone.",
    "eriEnvelope26": "Design envelope conductance exceeds the allowance.",
    "eriVerification26": "Verification is incomplete or the named agency lacks approval.",
    "eriSoftware26": "The rating tool lacks the required approval.",
    "eriPermit26": "The proposed rating report lacks required content or a supported orientation basis.",
    "eriOccupancy26": "The final rating report lacks required content or a site-specific basis.",
    "adaDoorHardware": "The surveyed operating point lies outside the accessible height band.",
    "adaDoorCloser": "The closer moves through the measured arc too quickly.",
    "adaDoorSpring": "The spring hinge closes too quickly.",
    "adaDoorForce": "The sustained opening force exceeds the applicable limit.",
    "liftPowerGfci": "The receptacle record does not establish the required listed ground fault protection.",
    "liftPowerRemote": "A remote control provision is recorded outside the sprinkler sequence.",
    "liftPowerOpening": "The sprinkler sequence needs a separate fire alarm determination.",
    "liftPowerAutoClose": "An automatic closing provision is recorded.",
    "liftPowerRestore": "The reviewed sequence allows power to return without manual intervention.",
    "liftDisconnectDoor": "The disconnect edge is too far from the verified door opening.",
    "liftDisconnectGroup": "The reviewed group has separated disconnects.",
    "liftDisconnectControl": "The disconnect lies outside the designated control area.",
    "liftDisconnectController": "Even the nearest points exceed the controller distance limit.",
    "liftDisconnectSight": "Neither the lift nor its controller satisfies the sight requirement.",
    "liftDisconnectRunway": "The disconnect is inside the runway enclosure.",
    "liftDisconnectSwing": "The door swings into a required working space.",
    "fixtureSettingSide": "The verified side distance is too short for this fixture.",
    "fixtureSettingFront": "The space in front of the fixture is too shallow.",
    "fixtureSettingSpacing": "The centers of these fixtures are too close together.",
    "adaDoorWidth": "The open leaf and opposite stop leave too little clear width.",
    "adaDoorThreshold": "The threshold rise or edge profile falls outside the allowed range.",
    "elevatorPitMaterial": "A qualifying metal guard was not established between the pits.",
    "elevatorPitOpenings": "The guard fails the opening or self-closing door check.",
    "elevatorPitHeight": "The pit guard ends too low above the higher floor.",
    "elevatorPath": "The surveyed maintenance path is too narrow.",
    "elevatorAccess": "The service direction has insufficient clearance.",
    "elevatorDrains": "The surveyed elevator equipment space contains a drain.",
    "boilerSides": "The nearest side obstruction is too close to the heating boiler.",
    "boilerTop": "An overhead structure is too close to the top of the heating boiler.",
    "mdDuctListing": "The product review found the required listing absent.",
    "mdDuctInsulation": "The duct insulation rating falls below the minimum.",
    "mdDuctVapor": "The vapor retarder allows too much moisture transmission.",
    "mdDuctBore": "The duct bore is smaller than a connected plenum collar.",
    "mdDuctGap": "The outside of the duct sits too close to the supporting surface.",
    "mdDuctSupport": "The installation review found the duct unsupported.",
    "mdDuctCondition": "The inspection found a problem with the route, condition, seals or installation.",
    "adaRampSlope": "The ramp is too steep along the direction of travel.",
    "adaRampCross": "The ramp slopes too steeply across its travel path.",
    "adaRampRise": "This ramp run rises too far between landings.",
    "gasMeasure23": "The selected furnace or boiler falls below the gas heating option.",
    "airMeasure23": "No complete rating pair meets the claimed air source heat pump option.",
    "groundMeasure23": "The selected ground source unit lacks qualifying performance or certification.",
    "combustionMeasure23": "Indoor combustion appliances lack verified sealed outdoor air delivery.",
    "gasWaterMeasure23": "The gas water heater and documented recovery arrangement fall short of the selected option.",
    "pumpWaterMeasure23": "The electric heat pump water heater falls below the selected efficiency option.",
    "gasMeasure26": "The selected furnace or boiler falls below the gas heating option.",
    "airMeasure26": "No complete rating pair meets the claimed air source heat pump option.",
    "groundMeasure26": "The selected ground source unit lacks qualifying performance or certification.",
    "combustionMeasure26": "Indoor combustion appliances lack verified sealed outdoor air delivery.",
    "gasWaterMeasure26": "The gas water heater and documented recovery arrangement fall short of the selected option.",
    "pumpWaterMeasure26": "The electric heat pump water heater falls below the selected efficiency option.",
    "homeInterior26": "Neither the installed sources nor the fixture qualify for the interior lighting requirement.",
    "homeExterior26": "The building-mounted exterior fixture and its sources fall short.",
    "homeNotice26": "The final inspection record lacks the required written lighting notification.",
    "homeVacancy26": "The fixture lacks a qualifying dimmer or timely automatic shutoff.",
    "homeManual26": "The room control does not provide manual switching of this fixture.",
    "mechanicalPipeR26": "The insulation rating falls short for the mechanical pipe temperature range.",
    "waterPipeR26": "The insulation rating falls short on a recirculating or unconditioned section.",
    "heaterPipeR26": "The initial section at the water heater lacks adequate insulation.",
    "pipeShield26": "Weather protection or solar shielding is inadequate.",
    "pipeTape26": "The weather protection system uses adhesive tape.",
    "splitOperation26": "The condenser and coil combination lacks verified reversible operation.",
    "splitFirstStage26": "The heat pump is not configured as the initial heating stage.",
    "splitBackup26": "The heating source or changeover sequence cannot cover a shortfall in first-stage heating.",
    "splitException26": "The claimed exception lacks sufficient measures or fails its envelope conditions.",
    "thermostat26": "The reviewed HVAC system has no assigned thermostat.",
    "temperatureLow26": "The thermostat cannot reach the required low setting.",
    "temperatureHigh26": "The thermostat cannot reach the required high setting.",
    "temperatureSequence26": "Combined heating and cooling cannot operate in sequence.",
    "temperatureBand26": "The available low-output interval is too narrow.",
    "temperatureSetback26": "Automatic setback is unavailable or inaccessible.",
    "temperatureReset26": "The system expends energy to reach the reduced heating setting.",
    "smartThermostat26": "The thermostat lacks the required performance or occupancy control capability.",
    "humidistat26": "No humidistat serves the reviewed moisture addition system.",
    "humidityUpper26": "The humidification energy cutoff cannot be set sufficiently low.",
    "humidityLower26": "The dehumidification energy cutoff cannot be set sufficiently high.",
    "fanEfficacy26": "Every listed fan rating falls short for its airflow and system type.",
    "fanSupply26": "Whole-house ventilation relies on a central furnace or air handler for supply.",
    "ductWrap26": "The lowest verified segment insulation falls short for this route.",
    "ductOutsideLength26": "The combined exterior length exceeds the selected exception.",
    "ductCover26": "Insulation on the unconditioned side falls below the selected minimum.",
    "ductFill26": "The inspection found voids next to the buried duct.",
    "ductDepthMarkers26": "The largest surveyed marker interval is too long.",
    "ductCrawlFloor26": "The verified floor insulation is below the crawlspace route minimum.",
    "ductSeamOverlap26": "The minimum inspected overlap is too short.",
    "ductSeamSeal26": "The seam closure or crawlspace review identified a deficiency.",
    "ductMeasures26": "The project has too few verified efficiency measures.",
    "ductVapor26": "The selected retarder class does not support the insulation exception.",
    "ductTest26": "The test omitted required components or the total leakage measurement.",
    "ductReport26": "The test report lacks the tester signature or delivery to the official.",
    "ductLeakage26": "The outdoor leakage exceeds the allowance for the area served.",
    "ductBlower26": "The dwelling air leakage result exceeds the limit for this route.",
    "ductCooling26": "The selected cooling exception conflicts with the exterior duct route.",
    "ductWrap": "The lowest verified segment insulation falls short for this route.",
    "ductOutsideLength": "The combined exterior length exceeds the selected exception.",
    "ductCover": "Insulation on the unconditioned side falls below the selected minimum.",
    "ductFill": "The inspection found voids next to the buried duct.",
    "ductDepthMarkers": "The largest surveyed marker interval is too long.",
    "ductCrawlFloor": "The verified floor insulation is below the crawlspace route minimum.",
    "ductSeamOverlap": "The minimum inspected overlap is too short.",
    "ductSeamSeal": "The seam closure or crawlspace review identified a deficiency.",
    "ductMeasures": "The project has too few verified efficiency measures.",
    "ductVapor": "The selected retarder class does not support the insulation exception.",
    "shaftRated": "The selected enclosure is missing or the shaft review found a deficiency.",
    "shaftWater": "The refrigerant identity does not support the water exception.",
    "shaftCharge": "The system type, controlling room or charge fails the selected exception.",
    "shaftExterior": "The route lacks exterior placement or outdoor venting.",
    "shaftTested": "The selected alternate has a design, continuity, component or testing deficiency.",
    "a2lStandard": "The reviewed design uses a different standard from the elected alternate.",
    "showerFlow": "The fitting exceeds the flow limit at the selected rating pressure.",
    "showerReduction": "The installed flow reducer does not meet the required device standard.",
    "showerValve": "Flow reduction alone replaces the required shower valve.",
    "showerCurb": "The finished dam or curb depth is outside the permitted range.",
    "showerOpening": "The shower door leaves too little space to exit.",
    "showerFloodDepth": "The test water was too shallow at the highest point.",
    "showerFloodTime": "The test interval was too short.",
    "showerFloodBarrier": "The required temporary test barrier was absent or inadequate.",
    "showerFloodPlug": "The test did not cover both faces at the clamp.",
    "showerWatertight": "The test recorded water leakage.",
    "blowerPath": "The conditioned floor area is too small for the selected verification route.",
    "blowerProvider": "The testing provider lacks independence.",
    "blowerRate": "A test exceeds the upper end of the listed corrective range.",
    "blowerRepairs": "The corrective work or its reporting is incomplete.",
    "barrierReview": "The design or field verification record is deficient.",
    "blowerRecords": "The testing documentation or handover is incomplete.",
    "creditBase": "The entered base differs from the weighted schedule.",
    "creditAdditions": "The exception subtotal disagrees with the selections.",
    "creditTotal": "The entered total differs from the sum of its components.",
    "creditAchievement": "The weighted measures fall short of the recalculated requirement.",
    "creditLocations": "The credit schedule lacks a verified plan reference.",
    "deferredCredits": "The deferred credit obligations lack the required documentation.",
    "creditSoftware": "The selected software settings conflict with the renewable election.",
    "energyVentilationBasis": "The alternate ventilation reference lacks approval.",
    "energyElectricalBasis": "The electrical reference omits Oregon amendments.",
    "spaceApproval": "The proposed space designation lacks official approval.",
    "radiantClassification": "The classification conflicts with the qualifying limited radiant heating arrangement.",
    "leakageException": "The reviewed evidence rules out this leakage exception.",
    "leakageSubmission": "The required leakage report was not submitted.",
    "compressedAirBasis": "The review relies on an omitted compressed air provision.",
    "renewableBasis": "The review treats an omitted renewable provision as an Oregon requirement.",
    "onSiteBasis": "The review relies on an omitted on-site generation requirement.",
    "creditAdjustmentBasis": "The credit calculation uses the excluded adjustment option.",
    "renewableMinimum": "The on-site rating is too low for the project area.",
    "renewableCredit": "The on-site rating after the conditioned area deduction cannot support the credit claim.",
    "renewableAllocation": "The claim exceeds the confirmed renewable credit share.",
    "interiorLightingPower": "The altered interior system draws more power than the supported limit allows.",
    "newSpaceLighting": "The new space lighting review found a deficiency.",
    "interiorLightingControls": "The interior controls review found a deficiency.",
    "exteriorLightingPower": "The altered exterior system draws more power than the supported limit allows.",
    "exteriorSiteAllowance": "The exterior calculation includes a general site allowance.",
    "exteriorLightingControls": "A changed exterior fixture lacks a previous control function.",
    "dwellingEfficacy": "A permanent fixture fails both efficacy routes.",
    "lightingArea": "The lighting calculation counts dwelling floor area.",
    "energyDoorException": "Neither added door exception applies to the reviewed opening.",
    "dataHVAC": "The mechanical review used the wrong path or found a system deficiency.",
    "computerPath": "The submission relies on an excluded computer room path.",
    "dedicatedPower": "The power system also serves loads outside the data center.",
    "voltageDropBasis": "The energy submission treats an excluded voltage drop provision as mandatory.",
    "outletException": "The evidence establishes no qualifying receptacle exception.",
    "outletControl": "The reviewed receptacle lacks automatic operation and has no established exception.",
    "electricMonitoring": "The credit margin is insufficient for the electrical monitoring exception.",
    "powerAlternative": "The submission relies on an excluded general power alternative.",
    "dataPower": "The power review used the wrong path or recorded a deficiency.",
    "buildingMonitoring": "The credit margin is insufficient for the whole-building monitoring exception.",
    "packagedSupplemental": "Supplemental electric heat exceeds the allowed rating.",
    "packagedFirstStage": "The first heating stage lacks heat pump operation.",
    "packagedSelection": "The recorded selection uses an incompatible equipment table.",
    "zoneShutoff": "Supply air still flows within the reviewed temperature band.",
    "dwellingRecovery": "The reviewed dwelling lacks qualifying outdoor air energy recovery.",
    "sharedRecovery": "The shared ventilation system failed its separate review.",
    "radiantFootprint": "The heated footprint exceeds the area allowance.",
    "radiantControls": "Automatic control is absent or the selected control path failed review.",
    "garageSystems": "The garage section shares ventilation or controls with another section.",
    "garageDetection": "The garage lacks verified automatic detection or response.",
    "garageLowFlow": "The minimum achievable or programmed airflow is too high.",
    "garageFanPower": "Combined fan motor demand is too high at the reviewed operating point.",
    "garageMechanical": "The mechanical review identified a garage ventilation deficiency.",
    "snowRepair": "The repair failed review against the current snow design requirements.",
    "criticalRepair": "The repair triggered a new construction review and failed that review.",
    "gravityRetrofit": "The required gravity retrofit or receiving capacity is deficient.",
    "alteredCapacity": "The reduced capacity cannot carry the reviewed gravity demand.",
    "hvacEnergy": "The energy review found an HVAC design or installation deficiency.",
    "gasInterface": "The fuel gas review found a deficiency in the proposed work.",
    "electricalInterface": "The electrical review found a deficiency at this equipment.",
    "plumbingInterface": "The plumbing review found a connection deficiency.",
    "rodentEntry": "The protection review found an entry risk at the building or room enclosure.",
    "serviceDisruption": "A required maintenance activity lacks an acceptable access plan.",
    "removalFit": "The chosen removal profile cannot fit through the surveyed access path.",
    "dwellingAccess": "The proposed arrangement misses a condition of the dwelling exception.",
    "atticElectrical": "The reviewed attic lighting, outlet or electrical arrangement is deficient.",
    "installationTerms": "The installation review found an unmet condition or missing site instructions.",
    "garageSeparation": "The garage connection lacks a verified separation arrangement.",
    "ignitionZone": "The equipment introduces an ignition source into a restricted operation.",
    "hydrogenInstallation": "The hydrogen installation record identifies a deficiency in installation or ventilation selection.",
    "plantProtection": "The room protection review records a deficiency.",
    "combustibleGap": "A combustible object can approach the heat source too closely.",
    "areaMarking": "The service marking fails a recorded identification or durability condition.",
    "locationConditions": "The selected location fails a recorded placement condition.",
    "hazardLocation": "The hazardous installation lacks the necessary listing or approval.",
    "fuelRoom": "A fuel-fired appliance occupies a restricted room without a qualifying exception.",
    "combustionSource": "A combustion-air intake draws from a restricted room without a qualifying exception.",
    "damageBarrier": "The exposed appliance lacks approved protection against mechanical damage.",
    "enclosureListing": "The listing does not cover this closet or alcove installation.",
    "outdoorLocation": "The outdoor installation lacks the required listing or labeling.",
    "shaftIntrusion": "A mechanical component intrudes into an elevator shaft.",
    "careAppliance": "The care occupancy appliance review identified a deficiency.",
    "structureSafety": "The installation weakens the structure or leaves it in an unsafe condition.",
    "assemblyProtection": "A mechanical penetration lacks the required assembly protection.",
    "woodAlteration": "The wood framing alteration failed the building code review.",
    "engineeredWood": "The alteration lacks support from either the manufacturer or the member design.",
    "trussApproval": "The truss alteration lacks the necessary documented authorization.",
    "trussLoad": "Capacity for the added truss loading has not been established.",
    "coldFormedCut": "The opening failed the applicable cold-formed framing review.",
    "steelAlteration": "The steel alteration lacks the necessary registered designer direction.",
    "pipeSpacing": "A span between supports exceeds the applicable limit.",
    "pipeContinuous": "The reviewed run has an interruption in continuous support.",
    "pipeGuides": "A required mid-story guide is missing or misplaced.",
    "pipeLoads": "The support fails a load capacity or combined loading check.",
    "pipeContact": "The contact material fails an approval, compatibility or galvanic protection check.",
    "pipeAttachment": "The hanger or anchor lacks an approved structural attachment.",
    "pipeSeismic": "The support or anchorage has a seismic design or installation deficiency.",
    "applianceListing": "The appliance lacks a listing or label for this use.",
    "labelTesting": "The test program has a documented deficiency.",
    "labelInspection": "Production inspection or product correspondence is deficient.",
    "labelAgency": "The agency review found a qualification or disclosure issue.",
    "labelLab": "The laboratory equipment or calibration program is deficient.",
    "labelStaff": "The personnel record identifies an experience or training gap.",
    "nameplateIdentity": "The appliance plate has a physical or identification defect.",
    "nameplateRatings": "The label omits information for an applicable appliance category.",
    "componentMarks": "An electrical component lacks required rating information.",
    "fuelSuitability": "The appliance does not suit the fuel or elevation.",
    "fuelConversion": "The conversion lacks approval or departs from the manufacturer instructions.",
    "fuelInput": "The operating input lies outside the verified range for the site altitude.",
    "vibrationRestraint": "The isolated installation lacks approved supplemental restraint.",
    "repairApproval": "The repair record leaves a defect or an approval issue unresolved.",
    "windSupport": "The wind design or installed resistance is deficient.",
    "floodProtection": "The equipment is too low and the protection review identifies a deficiency.",
    "coastalWalls": "The installation uses a breakaway wall for mounting or penetration.",
    "seismicSupport": "The seismic support design or installation is deficient.",
    "personnelHardware": "The door lacks a qualifying exit device.",
    "exitListing": "The recorded device lacks a required listing.",
    "exitActuator": "The active release span is too short for this leaf.",
    "exitForce": "The device takes too much force to unlatch.",
    "balancedPad": "The release device has the wrong type or reaches too far across the balanced door.",
    "electricalLocks": "The recorded lock or access arrangements leave the enclosure insufficiently secured.",
    "panelControls": "Automatic controls can shut off all reviewed workspace lighting.",
    "highVoltageControls": "Automatic controls can shut off all reviewed workspace lighting.",
    "lightingService": "The review identified hazards during lighting maintenance.",
    "adaSlope": "Part of the stall or access aisle is too steep in the direction of greatest slope.",
    "adaLevel": "The surveyed surfaces have a change in level.",
    "adaFinish": "The surface review reports a stability, firmness or slip resistance deficiency.",
    "adaOpenings": "A surface opening is too large or runs in the wrong direction for travel.",
    "adaOverhang": "A parked vehicle intrudes into the required accessible route width.",
    "adaCount": "A parking use has too few accessible spaces even if other uses have more than required.",
    "adaVanCount": "The facility has too few van spaces for its required accessible count.",
    "adaWidths": "The stall and aisle widths do not work together under any applicable layout.",
    "adaLength": "The aisle stops short of an end of the stall.",
    "adaAisleSide": "The angled van space lacks a passenger-side aisle.",
    "adaHeadroom": "Overhead clearance is insufficient somewhere on the van route, stall or aisle.",
    "adaLayout": "The survey flags a marking, accessible route or traffic conflict.",
    "adaSignHeight": "The bottom of the sign sits too close to the finished surface.",
    "adaSignContent": "The sign survey found missing or deficient identification.",
    "hoodSuppression": "The hood record fails a suppression or approval check.",
    "gasTestPressure": "The recorded pressure fell below the required test pressure.",
    "gasTestDuration": "The recorded pressure hold was too short.",
    "gasTestDrop": "The test record shows a perceptible pressure loss.",
    "h2Floor": "The floor area is too large for this natural ventilation option.",
    "h2Output": "The rated generation exceeds what this floor area supports under the selected option.",
    "h2Short": "A ventilation opening is too narrow.",
    "h2Band": "A ventilation opening extends outside its permitted zone.",
    "h2FreeArea": "An opening provides too little net free area for the garage volume.",
    "h2Pair": "The openings fail the location, outdoor connection or permanence check.",
    "h2Ignition": "An ignition source sits too high for this ventilation arrangement.",
    "h2Engineered": "The recorded decision denies approval for this alternative.",
    "guardPresent": "The survey found an exposed edge without the required guard.",
    "guardHeight": "The guard is too low above the walking surface.",
    "guardEnds": "The guard ends too close to the protected area.",
    "guardGap": "A guard opening is too large.",
    "pitFloor": "The appliance sits too close to the pit floor.",
    "pitSides": "The pit wall leaves too little space beside the appliance.",
    "pitControl": "The excavation leaves too little room at the controls.",
    "pitLining": "The pit lining ends too low relative to adjoining grade.",
    "pitSafeguards": "The installation fails the soil separation or flood protection check.",
    "escapeOpenings": "The survey found no qualifying escape opening for this space.",
    "pdxFireGrade": "A segment of the fire access route is too steep.",
    "yamhillFireGrade": "A segment is too steep for the selected fire road classification.",
    "pdxAccessSeparation": "The two required access roads are too close together for the surveyed site.",
    "pdxHydrantWidth": "The hydrant road has insufficient usable width.",
    "pdxDeadEndWidth": "The dead-end road is too narrow for its length.",
    "pdxGateWidth": "The gate leaves too little clear width for fire access.",
    "pdxGateMotion": "The gate movement falls outside the allowed operating modes.",
    "pdxLaneSigns": "A required side of the fire lane lacks signs.",
    "loftRungWidth": "A ladder rung has too little usable width.",
    "loftPitchMin": "Adjacent ladder rungs are too close together.",
    "loftPitchMax": "Adjacent ladder rungs are too far apart.",
    "loftPitchSpread": "Rung spacing varies too much along the ladder.",
    "loftIncline": "The ladder angle falls outside the permitted range.",
    "loftRungRating": "A rung has an insufficient load rating.",
    "loftFloorArea": "The platform is too large for the selected sleeping loft classification.",
    "loftHighArea": "Too much loft area lies under the higher ceiling zones.",
    "loftHeadroom": "The sleeping loft lacks headroom.",
    "loftBelow": "There is too little headroom below the loft.",
    "loftRoomShare": "The loft occupies too much of the room to use this exception.",
    "shieldThickness": "The mechanical pipe shield is too thin.",
    "shieldExtension": "The shield ends too close to the framing edge.",
    "nailThickness": "The protective steel plate is too thin.",
    "nailExtension": "The plate extends too little beyond the pipe.",
    "cleanoutFront": "The front clearance is too small for the cleanout.",
    "cleanoutPath": "The surveyed path lacks a continuous clear approach to the cleanout.",
    "cleanoutExtension": "The extension is too long for this substitution exception.",
    "rearDepth": "The rear service gap is too shallow.",
    "limitedShort": "The shorter side of the equipment access opening is too small.",
    "limitedLong": "The longer side of the equipment access opening is too small.",
    "openPassage": "The open equipment leaves do not preserve a continuous passage.",
    "largeAccess": "The surveyed entrances fall short of the required access at the ends of the equipment.",
    "dedicatedHeight": "A foreign system intrudes into the dedicated electrical space.",
    "gravityLoad": "The load increase exceeds the screening limit. Structural capacity still needs review.",
    "panelDepth": "The clear working space in front of the panel is too shallow.",
    "replacementDepth": "The available depth is insufficient even under the replacement exception.",
    "panelWidth": "The surveyed working space in front of the panel is too narrow.",
    "panelHeight": "The working space above the standing surface lacks headroom.",
    "panelOpening": "A door or hinged panel cannot open far enough.",
    "personnelOpening": "The door does not open far enough in the exit direction.",
    "panelLighting": "Average illumination at the working surface is too low.",
    "highVoltageLighting": "Average floor illumination is too low in the equipment work area.",
    "applianceOpeningShort": "The shorter side of the appliance access opening is too small.",
    "applianceOpeningLong": "The longer side of the appliance access opening is too small.",
    "garageHeight": "The appliance sits too low over the vehicle area.",
    "ignitionHeight": "The ignition source sits too close to the floor.",
    "applianceGrade": "The installation is too low relative to adjoining grade.",
    "applianceService": "The clear area at the service point cannot accommodate the required working space.",
    "atticFloorWidth": "The continuous attic walkway is too narrow.",
    "underfloorLining": "The passage lining ends too low relative to grade.",
    "applianceRouteWidth": "The appliance access passage is too narrow.",
    "applianceRouteHeight": "The appliance access passage lacks headroom.",
    "applianceRouteLength": "The travel distance to the appliance is too long for this access arrangement.",
    "applianceDepth": "The level work area at the appliance controls is too shallow.",
    "applianceWidth": "The level work area at the appliance controls is too narrow.",
    "cleanoutWidth": "The approach to the cleanout is too narrow.",
    "cleanoutHeight": "The approach to the cleanout lacks headroom.",
    "fireRoadWidth": "The fire access road is too narrow.",
    "fireRoadHeight": "The fire access road lacks overhead clearance.",
    "parkingWidth": "The accessible stall is too narrow.",
    "parkingCount": "The lot has too few accessible spaces.",
    "parkingVanCount": "Too few designated accessible stalls qualify as van spaces.",
    "parkingReservedCount": "Too few van stalls are reserved for wheelchair users.",
    "parkingAisleWidth": "The parking access aisle is too narrow.",
    "parkingAisleSide": "The aisle is on the wrong side for passenger access.",
    "parkingIntrusions": "An obstruction intersects the parking or aisle clearance.",
    "officeCredits": "The proposed office measures provide too few energy credits.",
    "energyCredits": "The proposed measures provide too few credits for this use and climate zone.",
    "roofLayerWeight": "The new covering is too heavy for this exception. Roof capacity still needs review.",
}

HOME_ACCESS = {
    "homeOpeningShort": "applianceOpeningShort",
    "homeOpeningLong": "applianceOpeningLong",
    "homeRouteWidth": "applianceRouteWidth",
    "homeRouteHeight": "applianceRouteHeight",
    "homeRouteLength": "applianceRouteLength",
    "homeAtticDeck": "atticFloorWidth",
    "homeLining": "underfloorLining",
    "homeService": "applianceService",
}
for residential, dimension in HOME_ACCESS.items():
    ISSUE[residential] = ISSUE[dimension]
    ADVICE[residential] = ADVICE[dimension]


ADVICE["homeRemoval"] = ADVICE["removalFit"]
ISSUE["homeRemoval"] = ISSUE["removalFit"]
for power in ("homeAtticPower", "homeUnderfloorPower"):
    ADVICE[power] = ADVICE["atticElectrical"]
    ISSUE[power] = (
        "The residential appliance lighting, outlet or electrical review falls short."
    )

NOTICE_SCOPE = {
    "garageFanPower": "Combined garage fan demand at the reviewed operating point",
    "loftIncline": "Inclination of the sleeping loft ladder",
    "loftHighArea": "Share of the sleeping loft beneath higher ceilings",
    "replacementDepth": "Working depth for a qualifying in-place service replacement",
    "parkingReservedCount": "Wheelchair reservations among van stalls",
}

NOTICE_STATUS = {
    "conditionMet": (
        "The supplied evidence meets this individual condition.",
        "Check the remaining requirements separately.",
    ),
    "requiresReview": (
        "The evidence does not settle this condition.",
        "Resolve applicability and uncertainty in the private review.",
    ),
    "missingEvidence": (
        "The evidence is incomplete.",
        "Check the private record for missing information.",
    ),
    "inapplicable": (
        "This check falls outside the confirmed scope.",
        "Check whether another provision applies.",
    ),
}


DISPLAY = {
    "milli-HSPF2": "HSPF2",
    "milli-fraction": "fraction",
    "milli-cfm/W": "cfm/W",
    "milli-ACH50": "ACH50",
    "milliF": "°F",
    "milliC": "°C",
    "milli-lbf": "lbf",
    "mN": "N",
    "milli-psig": "psig",
    "g": "kg",
    "milli-lb": "lb",
    "um": "mm",
    "millidegrees": "°",
    "milli-fc": "fc",
    "milli-lb/ft2": "lb/ft²",
}


def quantity(n, unit):
    if n < 0:
        return "-" + quantity(-n, unit)
    if unit in ("uL/s", "micro-scfm"):
        whole, fraction = divmod(n, 10**6)
        label = "L/s" if unit == "uL/s" else "scfm"
        return f"{whole}.{fraction:06d}".rstrip("0").rstrip(".") + " " + label
    if unit == "um2":
        whole, fraction = divmod(n, 10**12)
        return f"{whole}.{fraction:012d}".rstrip("0").rstrip(".") + " m²"
    if unit == "nm":
        whole, fraction = divmod(n, 1000000)
        return f"{whole}.{fraction:06d}".rstrip("0").rstrip(".") + " mm"
    if unit not in DISPLAY:
        return f"{n} {unit}"
    whole, fraction = divmod(n, 1000)
    number = f"{whole}.{fraction:03d}".rstrip("0").rstrip(".")
    if unit == "millidegrees":
        return f"{number}°"
    return f"{number} {DISPLAY[unit]}"


def fixed_head_check(rule, spec):
    spans = spec.get("accessibleShower", {}).get("comparisons", {})
    return rule == "adaShowerSpray" and "fixedHeadHeightUm" in spans


def header(finding, item, sources):
    spec = finding["spec"]
    rule, status = finding["rule"], finding["status"]
    result = {
        "item": item,
        "rule": rule,
        "status": status,
        "edition": spec["edition"],
        "citation": spec["citation"],
        # These descriptions are fixed by the rule author. Never merge the
        # private input, evidence, or entire decision into this export.
        "checkScope": spec["scope"],
        "outsideCheck": spec["excluded"],
        "source": sources[rule],
    }
    if rule == "garageApplianceAnchorage" and "garageAppliance" in spec:
        result["relatedCitation"] = "Oregon BCD interpretation 25-02, answer 1"
        result["relatedSource"] = (
            "https://www.oregon.gov/bcd/codes-stand/Documents/"
            "interp-25-02-outdoor-mech-equip.pdf#page=1"
        )
    if rule == "pvRoofFraming" and "pvRoof" in spec:
        result["relatedCitation"] = "R324.4.1 Exception 1.3, 2023 ORSC issued errata"
        result["relatedSource"] = (
            "https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-errata.pdf#page=1"
        )
    if rule in ("solarReadyReservation", "solarReadyLabel") and "solarReady" in spec:
        result["relatedCitation"] = "R324.7.4, 2023 ORSC issued errata"
        result["relatedSource"] = (
            "https://www.oregon.gov/bcd/codes-stand/Documents/23orsc-errata.pdf#page=1"
        )
    if rule in ("commonVentPilot", "commonVentEntry") and "commonVent" in spec:
        result["relatedCitation"] = "M1804.3.2.1, item 4"
        result["relatedSource"] = sources[rule].split("#")[0] + "#page=175"
    if rule == "chimneyPassage" and "chimney" in spec:
        result["relatedCitation"] = "M1801.3.2"
    if rule == "adaShowerSeat" and "accessibleShower" in spec:
        result["relatedCitation"] = "610.3"
        result["relatedSource"] = sources[rule].split("#")[0] + "#page=187"
    if fixed_head_check(rule, spec):
        result["checkScope"] = "Eligibility and installed height under the fixed shower head exception"
    if spec.get("lpScope") is True or "gasRegulator" in spec:
        residential = any(key in spec for key in ("gasRegulator", "gasHold", "gasPipe"))
        provision = "ORSC G2403" if residential else "OMSC C202"
        result["scopeCitation"] = f"Oregon BCD interpretation 93-79, {provision}"
        result["scopeSource"] = (
            "https://www.oregon.gov/bcd/codes-stand/Documents/"
            "interp-93-79-lppermitsinspection.pdf#page=1"
        )
    if rule in ("personnelOpening", "personnelHardware") and spec[
        "citation"
    ].startswith("110.33(A)(3)"):
        result["source"] = sources[rule].split("#")[0] + "#page=4"
    if rule in ("personnelOpening", "personnelHardware", "electricalLocks") and spec[
        "citation"
    ].startswith(("480.10(E)", "450.43(C)")):
        result["source"] = sources[rule].split("#")[0] + "#page=15"
    if rule in DUCT_RULES:
        section = spec["citation"].split()[0]
        pages = {"N1105.3.1": 6, "N1105.3.2": 8, "N1105.3.3": 7}
        if spec["edition"] == "2026 ORSC":
            pages = {"N1105.3.2": 14, "N1105.3.3": 14, "N1105.3.4": 15}
        if section in pages:
            result["source"] = sources[rule].split("#")[0] + f"#page={pages[section]}"
    if rule == "h2Ignition" and spec["citation"] == "304.5.2":
        result["source"] = sources[rule].split("#")[0] + "#page=4"
    return result


SUPPORT_CAUSES = {
    "staticLoad": "Static demand exceeds the support rating.",
    "dynamicLoad": "Dynamic demand exceeds the support rating.",
    "combination": "The engineer identified an unacceptable load combination.",
    "approval": "The contact material lacks approval.",
    "compatibility": "The support material is incompatible with the pipe.",
    "galvanic": "The contact assembly lacks adequate protection against galvanic corrosion.",
    "seismicDesign": "The seismic design review found a deficiency.",
    "seismicInstallation": "The installed seismic restraint failed inspection.",
}


INTERFACE_CAUSES = {
    "power connection": "The electrical review flags a power connection.",
    "control connection": "The electrical review flags a control connection.",
    "wiring": "The wiring review identifies a deficiency.",
    "controls": "The equipment controls failed review.",
    "potable supply": "The potable supply connection failed review.",
    "building drainage": "A building drain connection failed review.",
    "fuel gas connection": "A fuel gas connection failed review.",
    "gas approval": "The gas work lacks the required approval.",
    "gas installation": "The gas installation failed review.",
    "energy design": "The HVAC design fails the energy review.",
    "energy installation": "The installed HVAC system fails the energy review.",
    "building protection": "Rodent protection at the building enclosure failed review.",
    "enclosing walls": "Rodent protection failed review at a room wall.",
}

INTERFACE_FIXES = {
    "power connection": "Have the electrician correct the flagged power termination and verify the circuit.",
    "control connection": "Have the electrician match the control connection to the approved diagram and retest operation.",
    "wiring": "Reconcile the wiring with the reviewed circuit schedule and reinspect the work.",
    "controls": "Have the controls specialist correct the flagged controls and repeat functional testing.",
    "potable supply": "Have the plumber correct the supply connection and verify potable water protection.",
    "building drainage": "Have the plumber trace the discharge route, correct the flagged drain connection and retest it.",
    "fuel gas connection": "Have a qualified installer correct the flagged gas connection and arrange verification.",
    "gas approval": "Obtain the required gas approval and document its scope.",
    "gas installation": "Resolve the installation findings with a qualified gas installer and arrange reinspection.",
    "energy design": "Revise the HVAC design and rerun the applicable energy analysis.",
    "energy installation": "Reconcile installed equipment and settings with the reviewed energy design.",
    "building protection": "Inspect the building perimeter and address the documented entry paths.",
    "enclosing walls": "Inspect the affected wall joints and penetrations and detail a compatible protective closure.",
}

INTERFACE_RULES = {
    "hvacEnergy",
    "gasInterface",
    "electricalInterface",
    "plumbingInterface",
    "rodentEntry",
}


ACCESS_CAUSES = {
    "infeasible": "A proposed method is impractical.",
    "rating": "A proposed method compromises fire resistance.",
    "permanent": "A proposed method removes permanent construction.",
    "appliance": "A proposed method removes another appliance.",
    "venting": "A proposed method removes venting.",
    "pipe": "A proposed method removes unrelated piping.",
    "duct": "A proposed method removes unrelated ductwork.",
    "passage width": "The unit is too wide for the passage.",
    "passage height": "The unit is too tall for the passage.",
    "opening width": "The unit is too wide for the opening.",
    "opening height": "The unit is too tall for the opening.",
    "hatch depth": "The unit is too deep for the hatch.",
    "dwelling passage width": "The dwelling passage is too narrow.",
    "dwelling opening width": "The dwelling opening is too narrow.",
    "open-door working depth": "The open-door working area is too shallow.",
    "open-door working height": "The open-door working area lacks headroom.",
    "level": "The working surface is not level.",
    "inspection": "The inspector cannot reach the equipment under the reviewed plans.",
    "service": "The reviewed plans do not allow routine service without disruption.",
    "repair": "The reviewed plans do not allow repair without disruption.",
    "replacement": "The reviewed plans do not allow replacement without disruption.",
    "light": "No verified switch at the opening controls a nearby light.",
    "outlet": "There is no qualifying power outlet near the appliance.",
    "electrical": "The electrical reviewer recorded a deficiency.",
}


INSTALLATION_CAUSES = {
    "approval": "The installation conflicts with its approval.",
    "listing": "The installation conflicts with the equipment listing.",
    "manual": "The installation conflicts with the manufacturer’s directions.",
    "code": "The inspector recorded another unmet installation requirement.",
    "site": "The installation instructions were unavailable at inspection.",
    "durability": "The appliance marking is temporary.",
    "method": "The marking method lacks approval.",
    "asset": "The marking does not uniquely identify the appliance.",
    "areas": "The marking does not identify all areas served.",
    "ventilation": "The garage has no documented ventilation path.",
}


REFRIGERANT_RULES = {
    "shaftRated",
    "shaftWater",
    "shaftCharge",
    "shaftExterior",
    "shaftTested",
    "a2lStandard",
}

DUCT_RULES = {
    "ductWrap26",
    "ductOutsideLength26",
    "ductCover26",
    "ductFill26",
    "ductDepthMarkers26",
    "ductCrawlFloor26",
    "ductSeamOverlap26",
    "ductSeamSeal26",
    "ductMeasures26",
    "ductVapor26",
    "ductTest26",
    "ductReport26",
    "ductLeakage26",
    "ductBlower26",
    "ductCooling26",
    "ductWrap",
    "ductOutsideLength",
    "ductCover",
    "ductFill",
    "ductDepthMarkers",
    "ductCrawlFloor",
    "ductSeamOverlap",
    "ductSeamSeal",
    "ductMeasures",
    "ductVapor",
}

RESIDENTIAL_FAN_RULES = {"fanEfficacy26", "fanSupply26"}

CLIMATE_RULES = {
    "thermostat26",
    "temperatureLow26",
    "temperatureHigh26",
    "temperatureSequence26",
    "temperatureBand26",
    "temperatureSetback26",
    "temperatureReset26",
    "smartThermostat26",
    "humidistat26",
    "humidityUpper26",
    "humidityLower26",
}

SPLIT_RULES = {
    "splitOperation26",
    "splitFirstStage26",
    "splitBackup26",
    "splitException26",
}

PIPE_INSULATION_RULES = {
    "mechanicalPipeR26",
    "waterPipeR26",
    "heaterPipeR26",
    "pipeShield26",
    "pipeTape26",
}

HOME_LIGHT_RULES = {
    "homeInterior26",
    "homeExterior26",
    "homeNotice26",
    "homeVacancy26",
    "homeManual26",
}

HEAT_MEASURE_RULES = {
    "gasMeasure23",
    "airMeasure23",
    "groundMeasure23",
    "combustionMeasure23",
    "gasWaterMeasure23",
    "pumpWaterMeasure23",
    "gasMeasure26",
    "airMeasure26",
    "groundMeasure26",
    "combustionMeasure26",
    "gasWaterMeasure26",
    "pumpWaterMeasure26",
}

SHOWER_RULES = {
    "showerFlow",
    "showerReduction",
    "showerValve",
    "showerCurb",
    "showerOpening",
    "showerFloodDepth",
    "showerFloodTime",
    "showerFloodBarrier",
    "showerFloodPlug",
    "showerWatertight",
}
ENERGY_FORM_RULES = {
    "blowerPath",
    "blowerProvider",
    "blowerRate",
    "blowerRepairs",
    "barrierReview",
    "blowerRecords",
    "creditBase",
    "creditAdditions",
    "creditTotal",
    "creditAchievement",
    "creditLocations",
    "deferredCredits",
    "creditSoftware",
}
PROJECT_ENERGY_RULES = {
    "energyVentilationBasis",
    "energyElectricalBasis",
    "spaceApproval",
    "radiantClassification",
    "leakageException",
    "leakageSubmission",
    "compressedAirBasis",
    "renewableBasis",
    "onSiteBasis",
    "creditAdjustmentBasis",
    "renewableMinimum",
    "renewableCredit",
    "renewableAllocation",
}
LIGHTING_RULES = {
    "interiorLightingPower",
    "newSpaceLighting",
    "interiorLightingControls",
    "exteriorLightingPower",
    "exteriorSiteAllowance",
    "exteriorLightingControls",
    "dwellingEfficacy",
    "lightingArea",
}
ENERGY_SYSTEM_RULES = {
    "energyDoorException",
    "dataHVAC",
    "computerPath",
    "dedicatedPower",
    "voltageDropBasis",
    "outletException",
    "outletControl",
    "electricMonitoring",
    "powerAlternative",
    "dataPower",
    "buildingMonitoring",
}
ENERGY_HVAC_RULES = {
    "packagedSupplemental",
    "packagedFirstStage",
    "packagedSelection",
    "zoneShutoff",
    "dwellingRecovery",
    "sharedRecovery",
    "radiantFootprint",
    "radiantControls",
}
GARAGE_RULES = {
    "garageSystems",
    "garageDetection",
    "garageLowFlow",
    "garageFanPower",
    "garageMechanical",
}
GARAGE_CAUSES = {
    "ventilation": "The same ventilation system serves multiple garage sections.",
    "controls": "The same control system serves multiple garage sections.",
    "detection": "Contaminant detection is not automatic.",
    "response": "The controls do not automatically respond to contaminants.",
    "minimum": "The fan system cannot reach a low enough airflow.",
    "setting": "The programmed airflow setting is too high.",
}


FORM_CAUSES = {
    "leak detection": "The record lacks both approved leak detection methods.",
    "pressurization": "Leak detection took place without pressurization.",
    "visual inspection": "The visual inspection is incomplete.",
    "sealing": "Identified leaks remain unsealed.",
    "protection of existing work": "The sealing work damaged existing components.",
    "official submission": "The official has not received the correction report.",
    "owner submission": "The owner has not received the correction report.",
    "design review": "The air barrier design review is incomplete.",
    "plan reference": "The record lacks a plan location.",
    "periodic inspections": "Periodic inspections are incomplete.",
    "inspection timing": "The barrier was inaccessible during inspection.",
    "certification": "The record lacks a dated certification.",
    "results": "Test documentation is incomplete.",
    "owner delivery": "The owner has not received the results.",
    "record retention": "The project record is missing the results.",
    "deferred test plan": "The completion plan is missing.",
}


def failure_reason(rule, spec):
    if fixed_head_check(rule, spec):
        return "The fixed shower head is too high for the selected exception."
    # Never echo unknown codes or free-form review notes.
    if rule == "mdDuctCondition":
        issues = spec.get("manufacturedDuct", {}).get("issues", [])
        reasons = {
            "damage": "The duct is damaged or compressed.",
            "sealing": "The inspection found an unsealed opening.",
            "support or connection instructions": "Support or connection details conflict with installation instructions.",
            "airflow restrictions": "The duct routing restricts airflow.",
        }
        if issues and all(k in reasons for k in issues):
            return " ".join(reasons[k] for k in issues)
    if rule == "splitException26":
        issues = spec.get("split", {}).get("issues", [])
        reasons = {
            "envelope": "The dwelling envelope fails the prescriptive requirement.",
            "ducts": "New ductwork is outside the thermal envelope.",
            "equipment": "Air-handling equipment or appliances are outside the thermal envelope.",
            "conflict": "An exterior duct exception conflicts with this election.",
            "measures": "Too few qualifying efficiency measures are documented for this dwelling size.",
        }
        if issues and all(k in reasons for k in issues):
            return " ".join(reasons[k] for k in issues)
    if rule in ("blowerRepairs", "blowerRecords", "barrierReview"):
        issues = spec.get("energyForm", {}).get("issues", [])
        if issues and all(key in FORM_CAUSES for key in issues):
            return " ".join(FORM_CAUSES[key] for key in issues)
    if rule == "leakageException":
        return {
            "area": "The conditioned area is too large for the leakage exception.",
            "test": "The test did not meet the required procedure.",
            "rate": "Air leakage exceeds the allowance for this exception.",
        }.get(spec.get("energyProject", {}).get("leakageIssue"), ISSUE[rule])
    if rule in ("dataPower", "dataHVAC"):
        if spec.get("pathMismatch") is True:
            return "The review follows the wrong path for the loads this system serves."
        if spec.get("pathMismatch") is False:
            return "The applicable system review identified a deficiency."
    if rule == "outletException" and spec.get("requiredCredits") is not None:
        return "The credit margin is insufficient and neither the continuous use nor safety exception applies."
    if rule in GARAGE_RULES:
        issues = spec.get("garageIssues", [])
        if issues and all(issue in GARAGE_CAUSES for issue in issues):
            return " ".join(GARAGE_CAUSES[issue] for issue in issues)
    if rule == "gravityRetrofit":
        return {
            "absent": "The review records no retrofit for the damaged gravity member.",
            "member": "The retrofitted member cannot carry its reviewed gravity demand.",
            "receiver": "A receiving member or foundation cannot carry its reviewed gravity demand.",
        }.get(spec.get("retrofitIssue"), ISSUE[rule])
    if rule in INTERFACE_RULES:
        issues = spec.get("interfaceIssues", [])
        if issues and all(issue in INTERFACE_CAUSES for issue in issues):
            return " ".join(INTERFACE_CAUSES[issue] for issue in issues)
    if rule in (
        "serviceDisruption",
        "atticElectrical",
        "removalFit",
        "dwellingAccess",
        "homeRemoval",
        "homeAtticPower",
        "homeUnderfloorPower",
    ):
        issues = spec.get("accessIssues", [])
        if issues and all(issue in ACCESS_CAUSES for issue in issues):
            return " ".join(ACCESS_CAUSES[issue] for issue in issues)
    if rule in ("installationTerms", "areaMarking", "hydrogenInstallation"):
        issues = spec.get("installationIssues", [])
        if issues and all(issue in INSTALLATION_CAUSES for issue in issues):
            return " ".join(INSTALLATION_CAUSES[issue] for issue in issues)
    if rule in ("pipeLoads", "pipeContact", "pipeSeismic"):
        issues = spec.get("supportIssues", [])
        if issues and all(issue in SUPPORT_CAUSES for issue in issues):
            return " ".join(SUPPORT_CAUSES[issue] for issue in issues)
    return ISSUE[rule]


def failure_advice(rule, spec):
    if fixed_head_check(rule, spec):
        return "Review the fixed head mounting height or select a qualifying handheld unit."
    if rule == "personnelHardware" and spec["citation"].startswith("450.43(C)"):
        return "Have the door designer specify compatible fire exit hardware and verify egress."
    if rule == "leakageException":
        return {
            "area": "Review the underlying envelope requirements or another applicable exception.",
            "test": "Correct the test procedure and obtain a verified result.",
            "rate": "Locate and seal leakage paths, then repeat the test or use another compliance path.",
        }.get(spec.get("energyProject", {}).get("leakageIssue"), ADVICE[rule])
    if rule in INTERFACE_RULES:
        issues = spec.get("interfaceIssues", [])
        if issues and all(issue in INTERFACE_FIXES for issue in issues):
            return " ".join(INTERFACE_FIXES[issue] for issue in issues)
    if rule in ("atticElectrical", "homeAtticPower", "homeUnderfloorPower"):
        fixes = {
            "light": "Have the electrician connect the opening switch to a nearby light and verify operation.",
            "outlet": "Have the electrician provide a qualifying power outlet near the appliance.",
            "electrical": "Resolve the documented electrical deficiency and repeat the electrical review.",
        }
        issues = spec.get("accessIssues", [])
        if issues and all(issue in fixes for issue in issues):
            return " ".join(fixes[issue] for issue in issues)
    return ADVICE[rule]


def mounting_review(result, spec):
    if (
        result["rule"] in ("adaToiletSideBar", "adaToiletRearBar")
        and result["status"] == "requiresReview"
        and spec.get("mountingConflict") is True
    ):
        result["why"] = "The model cannot confirm the inspected grab bar height or wall gap."
        result["nextStep"] = (
            "Measure from the finished floor to the top of the grip and from its nearest "
            "surface to the finished wall. Reconcile the model and inspection before rerunning."
        )
        result["relatedCitation"] = "609.3–609.4"
        result["relatedSource"] = result["source"].split("#")[0] + "#page=185"
    return result


def notice(finding, item, sources):
    """Build a fresh notice without touching the raw facts or quantitative report."""
    result = header(finding, item, sources)
    rule, status = result["rule"], result["status"]
    if rule in NOTICE_SCOPE:
        result["checkScope"] = NOTICE_SCOPE[rule]
    if status == "conditionFailed":
        result["why"] = failure_reason(rule, finding["spec"])
        result["nextStep"] = failure_advice(rule, finding["spec"])
        if rule == "adaLength":
            result["nextStep"] = (
                "Extend or realign the aisle to cover both ends of the stall."
            )
    else:
        result["why"], result["nextStep"] = NOTICE_STATUS[status]
    return mounting_review(result, finding["spec"])


def fixture_target(result, reading, limit, *, maximum=False):
    """Change in the survey midpoint, at the same absolute error."""
    target = limit - reading["error"] if maximum else limit + reading["error"]
    if maximum and target <= reading["error"]:
        result["change"] = "Reduce survey uncertainty before selecting a positive height."
        return
    result["target"] = quantity(target, "um")
    direction = "Decrease" if maximum else "Increase"
    result["change"] = direction + " by " + quantity(abs(target - reading["value"]), "um")


def interval_changes(comparisons):
    """Suggest midpoint changes only for intervals wholly outside a Lean bound."""
    changes = {}
    for key, span in comparisons.items():
        value, error = span["reading"]["value"], span["reading"]["error"]
        low, high, unit = span["minimum"], span["maximum"], span["unit"]
        if value + error < low:
            target = low + error
        elif high is not None and value - error > high:
            target = high - error
        else:
            continue
        if high is not None and (
            (low > 0 and high - low < 2 * error)
            or target < 0
            or (key == "waterMilliDegrees" and target <= error)
        ):
            changes[key] = {"change": "Reduce measurement uncertainty and recheck."}
            continue
        direction = "Increase" if target > value else "Decrease"
        changes[key] = {
            "measured": quantity(value, unit),
            "target": quantity(target, unit),
            "change": direction + " by " + quantity(abs(target - value), unit),
        }
    return changes


def kiln_adjustments(rule, survey):
    """Hold error bounds and the reference measurement fixed for this one change."""
    if "minimumUm" in survey:
        key = "hoodGapUm" if "hoodGapUm" in survey else "distanceUm"
        lower, unit = survey["minimumUm"], "um"
    elif "minimumNm" in survey:
        key, lower, unit = "sheetThicknessNm", survey["minimumNm"], "nm"
    else:
        pair = {
            "kilnArea": ("hoodAreaMm2", "kilnAreaMm2", "mm²"),
            "kilnDuctArea": ("ductAreaMm2", "hoodAreaMm2", "mm²"),
            "kilnMakeup": ("makeupFlowMlS", "exhaustFlowMlS", "mL/s"),
        }.get(rule)
        if not pair:
            return {}
        key, reference, unit = pair
        high = survey[reference]["value"] + survey[reference]["error"]
        factor = survey.get("ductAreaMultiplier", 1)
        lower = (high + factor - 1) // factor
    return interval_changes({key: {
        "reading": survey[key], "minimum": lower,
        "maximum": survey.get("maximumUm"), "unit": unit,
    }})


def explain(finding, item, sources, facts):
    result = header(finding, item, sources)
    spec = finding["spec"]
    rule, status = finding["rule"], finding["status"]
    if status not in ("conditionMet", "conditionFailed"):
        result["why"] = finding["reason"]
        result["nextStep"] = {
            "missingEvidence": "Supply the missing evidence and rerun this check.",
            "requiresReview": "Resolve the uncertainty or scope question before drawing a conclusion.",
            "inapplicable": "Determine whether a different provision applies.",
        }[status]
        if rule == "gravityLoad" and status == "requiresReview":
            result["nextStep"] = ADVICE[rule]
        return mounting_review(result, spec)
    if (
        rule
        in (
            "panelDepth",
            "panelHeight",
            "dedicatedHeight",
            "boilerSides",
            "boilerTop",
            "elevatorPath",
            "elevatorAccess",
        )
        or (
            rule in ("personnelOpening", "personnelHardware")
            and facts.get("doorSection") not in ("110.31(A)(4)", "480.10(E)", "450.43(C)")
        )
        or rule
        in ("openPassage", "largeAccess", "limitedShort", "limitedLong", "rearDepth")
        or rule
        in ("nailThickness", "nailExtension", "shieldThickness", "shieldExtension")
        or rule in ("cleanoutPath", "cleanoutFront", "cleanoutExtension")
        or rule
        in (
            "pdxAccessSeparation",
            "pdxHydrantWidth",
            "pdxDeadEndWidth",
            "pdxLaneSigns",
            "pdxGateWidth",
            "pdxGateMotion",
        )
        or rule.startswith(("loft", "applianceRoute", "applianceOpening"))
        or (rule in HOME_ACCESS and rule != "homeService")
        or rule
        in (
            "adaOpenings",
            "adaWidths",
            "adaHeadroom",
            "adaSignHeight",
            "gasTestPressure",
            "gasTestDuration",
            "gasTestDrop",
            "h2Floor",
            "h2Output",
            "h2Short",
            "h2Band",
            "h2FreeArea",
            "h2Ignition",
            "guardHeight",
            "guardEnds",
            "guardGap",
            "pitFloor",
            "pitSides",
            "pitControl",
            "pitLining",
            "atticFloorWidth",
            "underfloorLining",
            "ignitionHeight",
            "applianceGrade",
            "garageHeight",
        )
    ):
        result["basis"] = {"US": "US customary", "SI": "SI"}[facts["unitBasis"]]
    value, error = finding["measured"], finding["uncertainty"]
    unit, limit, maximum = spec["unit"], spec["limit"], spec["maximum"]
    failed = status == "conditionFailed"
    if rule == "gravityLoad" and status == "conditionMet":
        result["why"] = (
            f"The proposed load of {value} ± {error} N stays within the 5% increase "
            "even at the lowest supported existing load. Capacity needs a separate check."
        )
    elif rule in REFRIGERANT_RULES:
        result["why"] = finding["reason"]
        result.update(spec["refrigerant"])
    elif rule in DUCT_RULES:
        result["why"] = failure_reason(rule, spec) if failed else finding["reason"]
        result.update(spec["duct"])
    elif rule in RESIDENTIAL_FAN_RULES:
        result["why"] = failure_reason(rule, spec) if failed else finding["reason"]
        result.update(spec["residentialFan"])
    elif rule in CLIMATE_RULES:
        result["why"] = failure_reason(rule, spec) if failed else finding["reason"]
        result.update(spec["climate"])
    elif rule in SPLIT_RULES:
        result["why"] = failure_reason(rule, spec) if failed else finding["reason"]
        result.update(spec["split"])
    elif rule in PIPE_INSULATION_RULES:
        result["why"] = failure_reason(rule, spec) if failed else finding["reason"]
        result.update(spec["pipeInsulation"])
    elif rule in ("adaRampSlope", "adaRampCross", "adaRampRise"):
        result["why"] = failure_reason(rule, spec) if failed else finding["reason"]
        result.update(spec["ramp"])
    elif rule in ("elevatorPitMaterial", "elevatorPitOpenings", "elevatorPitHeight"):
        result["why"] = failure_reason(rule, spec) if failed else finding["reason"]
        result.update(spec["elevatorPit"])
    elif rule in (
        "adaDoorWidth",
        "adaDoorThreshold",
        "adaDoorHardware",
        "adaDoorCloser",
        "adaDoorSpring",
        "adaDoorForce",
    ):
        result["why"] = failure_reason(rule, spec) if failed else finding["reason"]
        result.update(spec["adaDoor"])
    elif rule in ("fixtureSettingSide", "fixtureSettingFront", "fixtureSettingSpacing"):
        result["why"] = failure_reason(rule, spec) if failed else finding["reason"]
        result.update(spec["fixtureSetting"])
    elif rule in (
        "liftDisconnectDoor",
        "liftDisconnectGroup",
        "liftDisconnectControl",
        "liftDisconnectController",
        "liftDisconnectSight",
        "liftDisconnectRunway",
        "liftDisconnectSwing",
    ):
        result["why"] = failure_reason(rule, spec) if failed else finding["reason"]
        result.update(spec["liftDisconnect"])
    elif rule in (
        "liftPowerGfci",
        "liftPowerRemote",
        "liftPowerOpening",
        "liftPowerAutoClose",
        "liftPowerRestore",
    ):
        result["why"] = failure_reason(rule, spec) if failed else finding["reason"]
        result.update(spec["liftPower"])
    elif rule in (
        "eriScore26",
        "eriEnvelope26",
        "eriVerification26",
        "eriSoftware26",
        "eriPermit26",
        "eriOccupancy26",
    ):
        result["why"] = failure_reason(rule, spec) if failed else finding["reason"]
        result.update(spec["energyRating"])
    elif rule in (
        "openingRate26",
        "openingTest26",
        "openingListing26",
        "openingSeal26",
        "openingGlass26",
    ):
        result["why"] = failure_reason(rule, spec) if failed else finding["reason"]
        result.update(spec["fenestration"])
    elif rule in ("backupLockout26", "backupEvent26"):
        result["why"] = failure_reason(rule, spec) if failed else finding["reason"]
        result.update(spec["supplementalHeat"])
    elif rule in (
        "airContinuity26",
        "airSealant26",
        "airJoints26",
        "airBlower26",
        "airDuctTest26",
        "airPlate26",
        "airGeneral26",
        "airCeiling26",
        "airAttic26",
        "airWalls26",
        "airKnee26",
        "airRim26",
        "airFloor26",
        "airShaft26",
        "airGarage26",
        "airLights26",
        "airBath26",
        "airBoxes26",
        "airBoots26",
    ):
        result["why"] = failure_reason(rule, spec) if failed else finding["reason"]
        result.update(spec["airBarrier"])
    elif rule in (
        "simAnnual26",
        "simEnvelope26",
        "simTool26",
        "simInputs26",
        "simVendor26",
        "simPermit26",
        "simOccupancy26",
    ):
        result["why"] = failure_reason(rule, spec) if failed else finding["reason"]
        result.update(spec["simulation"])
    elif rule in (
        "envelopeLabel26",
        "envelopeSolarium26",
        "envelopeAlteration26",
        "envelopeHeaders26",
        "envelopeBelowGrade26",
        "envelopeCeiling26",
        "envelopePerimeter26",
        "envelopeHydronic26",
    ):
        result["why"] = failure_reason(rule, spec) if failed else finding["reason"]
        result.update(spec["envelopeOpenings"])
    elif rule in (
        "insulationAttic26",
        "insulationDepth26",
        "insulationVent26",
        "insulationRecess26",
        "insulationBaffle26",
        "insulationBuried26",
        "insulationHatch26",
        "insulationDam26",
        "insulationDoor26",
        "insulationProduct26",
        "insulationBatt26",
        "insulationExposure26",
        "insulationAccess26",
        "insulationVapor26",
        "insulationCover26",
        "insulationStair26",
    ):
        result["why"] = failure_reason(rule, spec) if failed else finding["reason"]
        result.update(spec["insulation"])
    elif rule in ("lavatoryRate26", "urinalVolume26", "kitchenRate26"):
        result["why"] = failure_reason(rule, spec) if failed else finding["reason"]
        result.update(spec["fixtureEfficiency"])
    elif rule in ("adaMirrorHeight", "adaShelfHeight"):
        result["why"] = failure_reason(rule, spec) if failed else finding["reason"]
        result.update(spec["roomAccessory"])
    elif rule in (
        "adaToiletLocation",
        "adaToiletClearance",
        "adaToiletOverlap",
        "adaToiletSeat",
        "adaToiletSideBar",
        "adaToiletRearBar",
        "adaToiletFlush",
        "adaToiletDispenser",
        "adaCompartmentWidth",
        "adaCompartmentDepth",
    ):
        result["why"] = failure_reason(rule, spec) if failed else finding["reason"]
        result.update(spec["accessibleToilet"])
        if failed and rule in ("adaCompartmentWidth", "adaCompartmentDepth"):
            (comparison,) = result["comparisons"].values()
            fixture_target(result, comparison["reading"], comparison["minimum"])
    elif rule in (
        "adaBasinFloor",
        "adaBasinAlcove",
        "adaBasinKnee",
        "adaBasinToe",
        "adaBasinCabinet",
        "adaBasinHeight",
        "adaBasinFaucet",
        "adaBasinMetering",
        "adaBasinPipes",
    ):
        result["why"] = failure_reason(rule, spec) if failed else finding["reason"]
        result.update(spec["accessibleBasin"])
        if failed and rule == "adaBasinHeight" and result["adjustable"] is False:
            fixture_target(result, result["rimHeightUm"], result["maximumRimUm"], maximum=True)
    elif "accessibleShower" in spec:
        result["why"] = finding["reason"]
        result.update(spec["accessibleShower"])
        if failed:
            changes = interval_changes(result["comparisons"])
            if changes:
                result["adjustments"] = changes
    elif rule in (
        "adaUrinalHeight",
        "adaUrinalDepth",
        "adaUrinalFloor",
        "adaUrinalControls",
    ):
        result["why"] = failure_reason(rule, spec) if failed else finding["reason"]
        result.update(spec["accessibleUrinal"])
        if failed and rule == "adaUrinalDepth":
            fixture_target(result, result["fixtureDepthUm"], result["minimumDepthUm"])
        if failed and rule == "adaUrinalHeight" and result["urinalType"] == "wallHung":
            fixture_target(result, result["rimHeightUm"], result["maximumRimHeightUm"], maximum=True)
    elif "r3Expansion" in spec:
        result["why"] = finding["reason"]
        result.update(spec["r3Expansion"])
        if failed and result.get("comparison"):
            result["adjustments"] = interval_changes({rule: result["comparison"]})
    elif "accessScope" in spec:
        result["why"] = finding["reason"]
        result.update(spec["accessScope"])
    elif "structuralErrata" in spec:
        result["why"] = finding["reason"]
        result.update(spec["structuralErrata"])
    elif "alternativeApproval" in spec:
        result["why"] = finding["reason"]
        result.update(spec["alternativeApproval"])
    elif "tankless" in spec:
        result["why"] = finding["reason"]
        result.update(spec["tankless"])
    elif "wetVent" in spec:
        result["why"] = finding["reason"]
        result.update(spec["wetVent"])
    elif "vessel" in spec:
        result["why"] = finding["reason"]
        result.update(spec["vessel"])
    elif "fireAlarm" in spec:
        result["why"] = finding["reason"]
        result.update(spec["fireAlarm"])
    elif "faultCurrent" in spec:
        result["why"] = finding["reason"]
        result.update(spec["faultCurrent"])
    elif "measurePackage" in spec:
        result["why"] = finding["reason"]
        result.update(spec["measurePackage"])
        if failed and result.get("comparisons"):
            changes = interval_changes(result["comparisons"])
            if changes:
                result["adjustments"] = changes
    elif "zoneControl" in spec:
        result["why"] = finding["reason"]
        result.update(spec["zoneControl"])
    elif "energySummary" in spec:
        result["why"] = finding["reason"]
        result.update(spec["energySummary"])
    elif "fireTurn" in spec:
        result["why"] = finding["reason"]
        result.update(spec["fireTurn"])
    elif "doorDefault" in spec:
        result["why"] = finding["reason"]
        result.update(spec["doorDefault"])
    elif "aerial" in spec:
        result["why"] = finding["reason"]
        result.update(spec["aerial"])
    elif "parkService" in spec:
        result["why"] = finding["reason"]
        result.update(spec["parkService"])
    elif "parkWalk" in spec:
        result["why"] = finding["reason"]
        result.update(spec["parkWalk"])
    elif "parkLighting" in spec:
        result["why"] = finding["reason"]
        result.update(spec["parkLighting"])
    elif "parkLot" in spec:
        result["why"] = finding["reason"]
        result.update(spec["parkLot"])
    elif "accessTravel" in spec:
        result["why"] = finding["reason"]
        result.update(spec["accessTravel"])
    elif "parkPlay" in spec:
        result["why"] = finding["reason"]
        result.update(spec["parkPlay"])
    elif "parkExtent" in spec:
        result["why"] = finding["reason"]
        result.update(spec["parkExtent"])
    elif "accessAlternate" in spec:
        result["why"] = finding["reason"]
        result.update(spec["accessAlternate"])
    elif "parkingSign" in spec:
        result["why"] = finding["reason"]
        result.update(spec["parkingSign"])
    elif "exhaustFan" in spec:
        result["why"] = finding["reason"]
        result.update(spec["exhaustFan"])
    elif "houseAir" in spec:
        result["why"] = finding["reason"]
        result.update(spec["houseAir"])
    elif "wiringSupport" in spec:
        result["why"] = finding["reason"]
        result.update(spec["wiringSupport"])
    elif "egressVolume" in spec:
        result["why"] = finding["reason"]
        result.update(spec["egressVolume"])
    elif "egressWidth" in spec:
        result["why"] = finding["reason"]
        result.update(spec["egressWidth"])
    elif "occupantLoad" in spec:
        result["why"] = finding["reason"]
        result.update(spec["occupantLoad"])
    elif "occupancy" in spec:
        result["why"] = finding["reason"]
        result.update(spec["occupancy"])
    elif "egressProjection" in spec:
        result["why"] = finding["reason"]
        result.update(spec["egressProjection"])
    elif "simpleEnergy" in spec:
        result["why"] = finding["reason"]
        result.update(spec["simpleEnergy"])
    elif "simpleHvac" in spec:
        result["why"] = finding["reason"]
        result.update(spec["simpleHvac"])
    elif "simpleLighting" in spec:
        result["why"] = finding["reason"]
        result.update(spec["simpleLighting"])
    elif "roomLighting" in spec:
        result["why"] = finding["reason"]
        result.update(spec["roomLighting"])
    elif "exteriorLighting" in spec:
        result["why"] = finding["reason"]
        result.update(spec["exteriorLighting"])
    elif "dryerLouver" in spec:
        result["why"] = finding["reason"]
        result.update(spec["dryerLouver"])
    elif "stallHead" in spec:
        result["why"] = finding["reason"]
        result.update(spec["stallHead"])
    elif "serviceBarrier" in spec:
        result["why"] = finding["reason"]
        result.update(spec["serviceBarrier"])
    elif "commercialAAV" in spec:
        result["why"] = finding["reason"]
        result.update(spec["commercialAAV"])
    elif "homeAAV" in spec:
        result["why"] = finding["reason"]
        result.update(spec["homeAAV"])
    elif "smartStat" in spec:
        result["why"] = finding["reason"]
        result.update(spec["smartStat"])
    elif "grayMark" in spec:
        result["why"] = finding["reason"]
        result.update(spec["grayMark"])
    elif "grayWater" in spec:
        result["why"] = finding["reason"]
        result.update(spec["grayWater"])
    elif "liftRoof" in spec:
        result["why"] = finding["reason"]
        result.update(spec["liftRoof"])
    elif "boilerBank" in spec:
        result["why"] = finding["reason"]
        result.update(spec["boilerBank"])
    elif "liftRoom" in spec:
        result["why"] = finding["reason"]
        result.update(spec["liftRoom"])
    elif "homeLift" in spec:
        result["why"] = finding["reason"]
        result.update(spec["homeLift"])
    elif "dumbwaiter" in spec:
        result["why"] = finding["reason"]
        result.update(spec["dumbwaiter"])
    elif "liftRecall" in spec:
        result["why"] = finding["reason"]
        result.update(spec["liftRecall"])
    elif "recallControl" in spec:
        result["why"] = finding["reason"]
        result.update(spec["recallControl"])
    elif "vesselInstall" in spec:
        result["why"] = finding["reason"]
        result.update(spec["vesselInstall"])
    elif "pressureHistory" in spec:
        result["why"] = finding["reason"]
        result.update(spec["pressureHistory"])
    elif "inspectionCycle" in spec:
        result["why"] = finding["reason"]
        result.update(spec["inspectionCycle"])
    elif "pipeWork" in spec:
        result["why"] = finding["reason"]
        result.update(spec["pipeWork"])
    elif "ductlessDisconnect" in spec:
        result["why"] = finding["reason"]
        result.update(spec["ductlessDisconnect"])
    elif "panelProtection" in spec:
        result["why"] = finding["reason"]
        result.update(spec["panelProtection"])
    elif "outletProduct" in spec:
        result["why"] = finding["reason"]
        result.update(spec["outletProduct"])
    elif "pumpProtection" in spec:
        result["why"] = finding["reason"]
        result.update(spec["pumpProtection"])
    elif "solarShutdown" in spec:
        result["why"] = finding["reason"]
        result.update(spec["solarShutdown"])
    elif "motorProtection" in spec:
        result["why"] = finding["reason"]
        result.update(spec["motorProtection"])
    elif "hazardBond" in spec:
        result["why"] = finding["reason"]
        result.update(spec["hazardBond"])
    elif "conduitSeal" in spec:
        result["why"] = finding["reason"]
        result.update(spec["conduitSeal"])
    elif "dryerExhaust" in spec:
        result["why"] = finding["reason"]
        result.update(spec["dryerExhaust"])
    elif "exhaustOpening" in spec:
        result["why"] = finding["reason"]
        result.update(spec["exhaustOpening"])
    elif "cookingExhaust" in spec:
        result["why"] = finding["reason"]
        result.update(spec["cookingExhaust"])
    elif "ductInstallation" in spec:
        result["why"] = finding["reason"]
        result.update(spec["ductInstallation"])
    elif "buriedDuct" in spec:
        result["why"] = finding["reason"]
        result.update(spec["buriedDuct"])
    elif "cavityAir" in spec:
        result["why"] = finding["reason"]
        result.update(spec["cavityAir"])
    elif "returnAir" in spec:
        result["why"] = finding["reason"]
        result.update(spec["returnAir"])
    elif "combustionAir" in spec:
        result["why"] = finding["reason"]
        result.update(spec["combustionAir"])
        if failed:
            rise = result["verticalErrorUm"] - result["elevationMarginUm"]
            result["change"] = "Raise the opening by at least " + quantity(rise, "um") + " at the same uncertainty."
    elif "ventEnclosure" in spec:
        result["why"] = finding["reason"]
        result.update(spec["ventEnclosure"])
    elif "oilVent" in spec:
        result["why"] = finding["reason"]
        result.update(spec["oilVent"])
    elif "poweredEquipment" in spec:
        result["why"] = finding["reason"]
        result.update(spec["poweredEquipment"])
    elif "stationaryGenerator" in spec:
        result["why"] = finding["reason"]
        result.update(spec["stationaryGenerator"])
    elif "kiln" in spec:
        result["why"] = finding["reason"]
        result.update(spec["kiln"])
        if failed:
            changes = kiln_adjustments(rule, spec["kiln"])
            if changes:
                result["adjustments"] = changes
    elif "commonVent" in spec:
        result["why"] = finding["reason"]
        result.update(spec["commonVent"])
    elif "chimney" in spec:
        result["why"] = finding["reason"]
        result.update(spec["chimney"])
    elif "hydronic" in spec:
        result["why"] = finding["reason"]
        result.update(spec["hydronic"])
    elif "oilStorage" in spec:
        result["why"] = finding["reason"]
        result.update(spec["oilStorage"])
    elif "oilTank" in spec:
        result["why"] = finding["reason"]
        result.update(spec["oilTank"])
    elif "residentialHeater" in spec:
        result["why"] = finding["reason"]
        result.update(spec["residentialHeater"])
    elif "solarLoop" in spec:
        result["why"] = finding["reason"]
        result.update(spec["solarLoop"])
    elif "solarReady" in spec:
        result["why"] = finding["reason"]
        result.update(spec["solarReady"])
    elif "pvLocation" in spec:
        result["why"] = finding["reason"]
        result.update(spec["pvLocation"])
    elif "pvPath" in spec:
        result["why"] = finding["reason"]
        result.update(spec["pvPath"])
    elif "pvRoof" in spec:
        result["why"] = finding["reason"]
        result.update(spec["pvRoof"])
    elif "gasRegulator" in spec:
        result["why"] = finding["reason"]
        result.update(spec["gasRegulator"])
    elif "gasHold" in spec:
        result["why"] = finding["reason"]
        result.update(spec["gasHold"])
    elif "gasPipe" in spec:
        result["why"] = finding["reason"]
        result.update(spec["gasPipe"])
    elif "garageAppliance" in spec:
        result["why"] = finding["reason"]
        result.update(spec["garageAppliance"])
    elif "gasMakeup" in spec:
        result["why"] = finding["reason"]
        result.update(spec["gasMakeup"])
    elif "floodService" in spec:
        result["why"] = finding["reason"]
        result.update(spec["floodService"])
    elif rule in ("homeOutdoorSupport", "homeOutdoorAttachment"):
        result["why"] = finding["reason"]
    elif rule in (
        "hpwhInstructions",
        "hpwhDisposal",
        "hpwhFreeze",
        "hpwhOutlet",
        "hpwhCold",
    ):
        result["why"] = failure_reason(rule, spec) if failed else finding["reason"]
        result.update(spec["heatPumpDrain"])
    elif rule in (
        "rtuWeight",
        "rtuDimensions",
        "rtuSupport",
        "rtuPosition",
        "rtuCurb",
        "rtuDocuments",
    ):
        result["why"] = failure_reason(rule, spec) if failed else finding["reason"]
        result.update(spec["rooftopReplacement"])
    elif rule in (
        "thermalVolume26",
        "thermalSunroom26",
        "thermalFeature26",
        "thermalSkyShare26",
        "thermalTesting26",
        "thermalSkyBuild26",
        "thermalSkyDefault26",
        "thermalWindowLabel26",
        "thermalSkyLabel26",
        "thermalSunLabel26",
        "thermalSkyCalculated26",
        "thermalDistribution26",
    ):
        result["why"] = failure_reason(rule, spec) if failed else finding["reason"]
        result.update(spec["thermalProduct"])
    elif rule in (
        "tankRestraint",
        "tankUpperStrap",
        "tankLowerStrap",
        "tankStrapMaterial",
        "tankWashers",
        "tankWoodPenetration",
        "tankAnchorLength",
        "tankControlGap",
        "tankPan",
        "tankPanDepth",
        "tankPanSize",
        "tankPanDrain",
        "reliefSize",
        "reliefPath",
        "reliefMaterial",
        "reliefDestination",
        "reliefExterior",
        "reliefEnd",
        "reliefProtection",
        "standpipeHeight",
        "standpipeTrap",
        "standpipeAccess",
        "standpipeRoom",
    ):
        result["why"] = failure_reason(rule, spec) if failed else finding["reason"]
        result.update(spec["plumbingSafety"])
        if failed and result.get("comparison"):
            result["adjustments"] = interval_changes({rule: result["comparison"]})
    elif rule in (
        "receptacleAlcove",
        "receptacleHallway",
        "receptacleOutdoor",
        "receptacleHeight",
        "receptacleHvac",
    ):
        result["why"] = failure_reason(rule, spec) if failed else finding["reason"]
        result.update(spec["receptacle"])
    elif rule in (
        "legacySurvey",
        "legacyRepairs",
        "legacyWork",
        "legacyInsulation",
        "legacyFlame",
        "legacySmoke",
        "legacyEnclosure",
        "legacySides",
        "legacyHeight",
        "legacyProtection",
    ):
        result["why"] = failure_reason(rule, spec) if failed else finding["reason"]
        result.update(spec["legacyWiring"])
    elif rule in (
        "mdDuctListing",
        "mdDuctInsulation",
        "mdDuctVapor",
        "mdDuctBore",
        "mdDuctGap",
        "mdDuctSupport",
        "mdDuctCondition",
    ):
        result["why"] = failure_reason(rule, spec) if failed else finding["reason"]
        result.update(spec["manufacturedDuct"])
    elif rule in HOME_LIGHT_RULES:
        result["why"] = failure_reason(rule, spec) if failed else finding["reason"]
        result.update(spec["homeLight"])
    elif rule in HEAT_MEASURE_RULES:
        result["why"] = failure_reason(rule, spec) if failed else finding["reason"]
        result.update(spec["heatMeasure"])
    elif rule in SHOWER_RULES:
        result["why"] = failure_reason(rule, spec) if failed else finding["reason"]
        result.update(spec["shower"])
    elif rule in ENERGY_FORM_RULES:
        result["why"] = failure_reason(rule, spec) if failed else finding["reason"]
        result.update(
            {
                k: v
                for k, v in spec["energyForm"].items()
                if k != "issues" and v is not None
            }
        )
    elif rule in PROJECT_ENERGY_RULES:
        result["why"] = failure_reason(rule, spec) if failed else finding["reason"]
        result.update(
            {
                k: v
                for k, v in spec["energyProject"].items()
                if k != "leakageIssue" and v is not None
            }
        )
    elif rule in LIGHTING_RULES:
        result["why"] = failure_reason(rule, spec) if failed else finding["reason"]
        result.update(spec["lighting"])
    elif rule in ENERGY_SYSTEM_RULES:
        result["why"] = failure_reason(rule, spec) if failed else finding["reason"]
        r = facts["energySystemReview"]
        if (
            spec.get("requiredCredits") is not None
            and r.get("earnedCredits") is not None
        ):
            result["requiredCredits"] = spec["requiredCredits"]
            result["earnedCredits"] = r["earnedCredits"]
            result["shortfall"] = max(0, spec["requiredCredits"] - r["earnedCredits"])
        if "itLoadW" in spec:
            result["itLoadW"] = spec["itLoadW"]
            result["conditionedUm2"] = spec["conditionedUm2"]
            result["densityBasis"] = r["densityBasis"]
            if "expectedPath" in spec:
                result["expectedPath"] = spec["expectedPath"]
    elif rule in ENERGY_HVAC_RULES:
        result["why"] = failure_reason(rule, spec) if failed else finding["reason"]
        r = facts["energyHVACReview"]

        # Only include numeric leaves, never pass through a user-provided record.
        def point(value):
            return {name: value[name] for name in ("value", "error")}

        if rule == "radiantFootprint":
            result["maximumUpperUm2"] = spec["maximumUpperUm2"]
            result["heatedUm2"] = point(r["heatedUm2"])
            result["floorUm2"] = point(r["floorUm2"])
        elif rule.startswith("packaged"):
            result["heatBasis"] = r["heatBasis"]
            result["coolingBtuH"] = point(r["coolingBtuH"])
            if rule == "packagedSupplemental":
                result["maximumUpperHeat"] = spec["maximumUpperHeat"]
                result["supplemental"] = point(r["supplemental"])
            else:
                result["resistance"] = point(r["resistance"])
        elif rule == "zoneShutoff":
            result["supplyMlps"] = [point(q) for q in r["supplyMlps"]]
            for k in ("heatingMK", "spaceMK", "coolingMK"):
                result[k] = point(r[k])
        elif rule == "dwellingRecovery":
            result["requiredMilliCfm"] = point(r["requiredMilliCfm"])
    elif rule in GARAGE_RULES:
        result["why"] = failure_reason(rule, spec) if failed else finding["reason"]
        r = facts["garageReview"]
        if rule == "garageLowFlow":
            result["maximumUpperFlowMlps"] = spec["maximumHigh"]
            result["flowMlps"] = {
                k: {t: r[k][t] for t in ("value", "error")}
                for k in ("designFlow", "capableFlow", "configuredFlow")
            }
        if rule == "garageFanPower":
            result["maximumUpperPowerMilliW"] = spec["maximumHigh"]
            result["powerMilliW"] = {
                k: {t: sum(fan[k][t] for fan in r["fans"]) for t in ("value", "error")}
                for k in ("design", "halfFlow")
            }
    elif rule in ("snowRepair", "criticalRepair", "gravityRetrofit", "alteredCapacity"):
        result["why"] = failure_reason(rule, spec) if failed else finding["reason"]
        if rule == "alteredCapacity":
            r = facts["repairReview"]
            result["forcesN"] = {
                key: {field: r[key][field] for field in ("n", "errorN")}
                for key in ("existing", "proposed", "demand")
            }
    elif rule == "pipeSpacing":
        run = facts["pipeRun"]
        direction = "vertical" if run["vertical"] else "horizontal"
        result["why"] = (
            f"The longest {direction} interval is {quantity(value,unit)} ± {quantity(error,unit)}. "
            f"The selected maximum is {quantity(limit,unit)}."
        )
        if failed:
            result["failedSpans"] = spec["failedSpans"]
            if limit >= error:
                result["target"] = (
                    quantity(limit - error, unit) + " maximum measured interval"
                )
    elif rule == "pipeLoads":
        s = facts["pipeSupport"]
        result["why"] = (
            f"Static demand {s['staticDemandN']} N against {s['staticCapacityN']} N capacity."
        )
        if s["dynamicRequired"]:
            result[
                "why"
            ] += f" Dynamic demand {s['dynamicDemandN']} N against {s['dynamicCapacityN']} N capacity."
            result["why"] += (
                " Load combinations confirmed."
                if s["combinationsOK"]
                else " A combined loading check failed."
            )
    elif rule in (
        "pipeGuides",
        "pipeContinuous",
        "pipeAttachment",
        "pipeContact",
        "pipeSeismic",
    ):
        result["why"] = (
            failure_reason(rule, spec)
            if failed
            else {
                "pipeGuides": "The record confirms a mid-story guide for each surveyed story.",
                "pipeContinuous": "The installation record confirms uninterrupted support.",
                "pipeAttachment": "The attachment review confirms an approved connection to the structure.",
                "pipeContact": "The reviewed contact materials satisfy the approval and compatibility checks.",
                "pipeSeismic": "The reviewed record confirms seismic design and installation.",
            }[rule]
        )
        if failed and rule == "pipeGuides":
            result["failedStories"] = spec["failedStories"]
    elif rule in [
        "applianceListing",
        "labelTesting",
        "labelInspection",
        "labelAgency",
        "labelLab",
        "labelStaff",
        "nameplateIdentity",
        "nameplateRatings",
        "componentMarks",
        "fuelSuitability",
        "fuelConversion",
        "fuelInput",
        "vibrationRestraint",
        "repairApproval",
        "windSupport",
        "floodProtection",
        "coastalWalls",
        "seismicSupport",
        "structureSafety",
        "assemblyProtection",
        "woodAlteration",
        "engineeredWood",
        "trussApproval",
        "trussLoad",
        "coldFormedCut",
        "steelAlteration",
        "hvacEnergy",
        "gasInterface",
        "electricalInterface",
        "plumbingInterface",
        "rodentEntry",
        "serviceDisruption",
        "homeRemoval",
        "homeAtticPower",
        "homeUnderfloorPower",
        "removalFit",
        "dwellingAccess",
        "atticElectrical",
        "installationTerms",
        "garageSeparation",
        "ignitionZone",
        "hydrogenInstallation",
        "plantProtection",
        "areaMarking",
        "locationConditions",
        "hazardLocation",
        "fuelRoom",
        "combustionSource",
        "damageBarrier",
        "enclosureListing",
        "outdoorLocation",
        "shaftIntrusion",
        "careAppliance",
    ]:
        result["why"] = finding["reason"]
        if (rule == "serviceDisruption" or rule in INTERFACE_RULES) and failed:
            result["why"] = failure_reason(rule, spec)
        if rule in ("removalFit", "homeRemoval", "dwellingAccess") and failed:
            result["why"] = failure_reason(rule, spec)
            if spec.get("deficits"):
                result["corrections"] = [
                    {
                        "dimension": d["title"],
                        "measured": quantity(d["actual"], "um"),
                        "target": quantity(d["required"] + spec["errorUm"], "um"),
                        "increase": quantity(
                            d["required"] + spec["errorUm"] - d["actual"], "um"
                        ),
                    }
                    for d in spec["deficits"]
                    if d["title"] in ACCESS_CAUSES
                ]
        if rule == "combustionSource" and failed:
            result["failedIntakes"] = spec["failedIntakes"]
        if rule == "trussLoad":
            reserve = facts["structureReview"]["availableN"]
            result[
                "why"
            ] += f" Combined demand {spec['demandN']} N against {reserve} N of reserve."
        if rule == "assemblyProtection" and failed:
            result["failedOpenings"] = spec["failedOpenings"]
        if rule == "fuelInput":
            fuel = facts["equipmentReview"]["fuel"]
            result["why"] += (
                f" Input {fuel['inputW']} ± {fuel['errorW']} W, verified range "
                f"{fuel['minimumW']} to {fuel['maximumW']} W."
            )
        if rule == "floodProtection":
            site = facts["equipmentReview"]["site"]
            result["why"] += (
                f" Equipment base {quantity(site['bottomUm'],'um')} ± {quantity(site['bottomErrorUm'],'um')}, "
                f"utility level {quantity(site['utilityLevelUm'],'um')}."
            )
    elif rule in ("balancedPad", "exitActuator"):
        d = facts["exitDevice"]
        pad = rule == "balancedPad"
        if pad and not d["pushPad"]:
            result["why"] = "The reviewed device is not a push pad."
        else:
            key = "reach" if pad else "actuator"
            label = "Reach from the latch edge" if pad else "Active span"
            direction = "at most" if pad else "at least"
            result["why"] = (
                f"{label} is {quantity(d[key+'Um'],'um')} ± {quantity(d[key+'ErrorUm'],'um')}. "
                f"It must be {direction} half the leaf width of "
                f"{quantity(d['leafUm'],'um')} ± {quantity(d['leafErrorUm'],'um')}."
            )
    elif rule in ("electricalLocks", "exitListing"):
        d = facts["exitDevice"]
        if rule == "electricalLocks":
            pairs = [
                ("lockInstalled", "installed lock"),
                ("keptLocked", "secured door"),
                ("qualifiedOnly", "restricted access"),
            ]
        else:
            pairs = [("ul305", "UL 305")]
            if d["kind"] == "fireExit":
                pairs.append(("ul10c", "UL 10C"))
        result["why"] = (
            ("Negative findings for " if failed else "The record confirms ")
            + ", ".join(label for key, label in pairs if d.get(key) is (not failed))
            + "."
        )
    elif rule in (
        "personnelHardware",
        "panelControls",
        "highVoltageControls",
        "lightingService",
    ):
        if failed:
            result["why"] = ISSUE[rule]
        elif rule == "personnelHardware":
            result["why"] = (
                "The recorded device falls within an accepted exit hardware category. Verify installation separately."
            )
        elif rule == "lightingService":
            result["why"] = (
                "The maintenance assessment records safe access for lighting service."
            )
        else:
            result["why"] = (
                "The reviewed schedule includes lighting independent of automatic control."
            )
    elif rule == "adaSlope":
        result["why"] = (
            "The survey checks the steepest direction on each triangle against 1:48."
        )
        if failed:
            portions = []
            for name in ("stall", "aisle"):
                indices = spec[name + "Failures"]
                if indices:
                    portions.append(f"{name} triangles " + ", ".join(map(str, indices)))
            result["why"] += " Excess slope on " + " and ".join(portions) + "."
        else:
            result["why"] += " Both surfaces meet the slope limit."
    elif rule == "adaLevel":
        b = facts["adaBay"]
        result["why"] = (
            "The largest surveyed seam offset is "
            + quantity(max(b["seamOffsetsUm"]), "um")
            + " ± "
            + quantity(b["seamErrorUm"], "um")
            + ". "
            + (
                "No other steps were reported."
                if b["noOtherSteps"]
                else "The survey identifies another change in level."
            )
        )
    elif rule == "adaFinish":
        b = facts["adaBay"]
        issues = [
            label + " on the " + area
            for area in ("stall", "aisle")
            for key, label in (
                ("stable", "stability"),
                ("firm", "firmness"),
                ("slipResistant", "slip resistance"),
            )
            if not b[area + "Surface"][key]
        ]
        result["why"] = (
            "The finish review found issues with " + ", ".join(issues) + "."
            if issues
            else "The finish review confirms stability, firmness and slip resistance on both surfaces."
        )
    elif rule == "adaOpenings":
        result["why"] = (
            ISSUE[rule]
            if failed
            else "No surveyed opening exceeds the size limit or violates the confirmed travel orientation."
        )
    elif rule == "adaOverhang":
        b = facts["adaBay"]
        gap = min(b["twiceGapsUm"])
        result["why"] = (
            (
                "The worst parked projection overlaps the protected route by "
                if failed
                else "The least separation from the protected route is "
            )
            + quantity(abs(gap) * 500, "nm")
            + " ± "
            + quantity(b["gapErrorUm"], "um")
            + " on the limiting axis."
        )
    elif rule == "adaCount":
        missing = spec["shortages"]
        names = {
            "general": "general",
            "hospital": "hospital outpatient",
            "therapy": "rehabilitation or therapy",
            "resident": "resident",
            "extra": "additional resident",
        }
        result["why"] = (
            f'The facility requires {spec["requiredTotal"]} accessible spaces across the verified uses.'
        )
        if failed:
            shortages = [
                f"{missing[k]} in {names[k]} parking" for k in names if missing[k]
            ]
            result["why"] += (
                " The schedule is short by " + " and ".join(shortages) + "."
            )
        else:
            result["why"] += " The scheduled counts meet each use minimum."
    elif rule == "adaVanCount":
        result["why"] = (
            f'Of {spec["requiredTotal"]} required accessible spaces, at least {limit} must be van spaces. '
            f"The facility designates {value}."
        )
        if failed:
            result["change"] = f"Provide {limit-value} more qualifying van spaces."
    elif rule == "adaWidths":
        b = facts["adaBay"]
        sw, aw, ds, da = (
            b[k]
            for k in ("stallWidthUm", "aisleWidthUm", "stallErrorUm", "aisleErrorUm")
        )
        opts = spec["widthOptionsUm"]
        bounds = " or ".join(
            f"{quantity(s,'um')} with {quantity(a,'um')}" for s, a in opts
        )
        result["why"] = (
            f"The stall measures {quantity(sw,'um')} ± {quantity(ds,'um')} and the aisle {quantity(aw,'um')} ± {quantity(da,'um')}. "
            f"The paired minima are {bounds}, in stall and aisle order."
        )
        if failed:
            result["change"] = " or ".join(
                f"add {quantity(max(0,s+ds-sw),'um')} to the stall and {quantity(max(0,a+da-aw),'um')} to the aisle"
                for s, a in opts
            )
    elif rule == "adaLayout":
        b = facts["adaBay"]
        issues = []
        if not b["stallMarked"]:
            issues.append("the stall width is unmarked")
        if not b["aisleMarked"]:
            issues.append("the aisle lacks protective marking")
        if not b["routeAdjoins"]:
            issues.append("the accessible route does not adjoin the aisle")
        if b["roadwayOverlap"]:
            issues.append("the aisle overlaps a vehicle way")
        result["why"] = (
            "The survey indicates that " + " and ".join(issues) + "."
            if failed
            else "Both markings and the route and traffic determinations are affirmative."
        )
    elif rule == "adaSignContent":
        b = facts["adaBay"]
        issues = []
        if not b["signPresent"]:
            issues.append("the identification sign is missing")
        else:
            if not b["symbol"]:
                issues.append("the accessibility symbol is deficient")
            if b["van"] and not b["vanLegend"]:
                issues.append("the van designation is deficient")
        result["why"] = (
            "The survey indicates that " + " and ".join(issues) + "."
            if failed
            else "The sign review confirms the symbol and any applicable van designation."
        )
    elif rule == "hoodSuppression":
        record = facts["mechanicalRecord"]
        if not record["installed"]:
            result["why"] = (
                "The verified installation record identifies no suppression system for this Type I hood."
            )
        elif failed:
            missing = [
                name
                for field, name in [
                    ("automatic", "automatic operation"),
                    ("approved", "approval"),
                    ("buildingCodeVerified", "the building code determination"),
                ]
                if not record[field]
            ]
            result["why"] = (
                "The system record fails the checks for " + " and ".join(missing) + "."
            )
        else:
            result["why"] = (
                "The installation record confirms automatic suppression, approval and a positive building code determination."
            )
    elif rule == "gasTestDrop":
        result["why"] = (
            "The reviewer recorded a perceptible pressure loss during the hold."
            if failed
            else "The reviewed hold record shows no perceptible pressure loss."
        )
    elif rule in ("gasTestPressure", "gasTestDuration"):
        label = (
            "minimum gauge pressure" if rule == "gasTestPressure" else "continuous hold"
        )
        r = facts["mechanicalRecord"]
        branch = (
            "welded piping"
            if r["welded"]
            else "the selected nonwelded service pressure branch"
        )
        result["why"] = (
            f"The recorded {label} is {quantity(value,unit)} ± {quantity(error,unit)}. "
            f"The minimum for {branch} is {quantity(limit,unit)}."
        )
    elif rule == "h2Pair":
        h = facts["hydrogen"]
        issues = []
        if not h["sameExteriorWall"]:
            issues.append("the openings use different exterior walls")
        for label in ("high", "low"):
            o = h[label]
            if not o["permanent"]:
                issues.append(f"the {label} opening is temporary")
            if not o["outdoors"]:
                issues.append(f"the {label} opening lacks direct outdoor communication")
            if o.get("screen") != "bare" and not o["fixedOpen"]:
                issues.append(f"the {label} covering can close")
        result["why"] = (
            "The survey indicates that " + " and ".join(issues) + "."
            if failed
            else "The surveyed pair shares an exterior wall and satisfies the permanent outdoor opening and covering checks."
        )
    elif rule == "h2Engineered":
        result["why"] = (
            "The recorded decision denies approval for this engineered alternative."
            if failed
            else "The reviewer recorded approval of the engineered alternative."
        )
    elif rule == "h2FreeArea":
        high, low = spec["netAreasUm2"]
        result["why"] = (
            f"The upper and lower net areas are {quantity(high,unit)} and {quantity(low,unit)}. "
            f"Each needs at least {quantity(limit,unit)} for the measured volume."
        )
        if error:
            result[
                "why"
            ] += f" Combined comparison uncertainty is ±{quantity(error,unit)}."
        if failed:
            result["target"] = quantity(limit + error, unit) + " per opening"
            result["change"] = (
                "Increase upper and lower net areas by "
                + " and ".join(
                    quantity(max(0, limit + error - n), unit) for n in (high, low)
                )
                + ", respectively."
            )
    elif rule == "h2Ignition":
        datum = (
            "the ceiling separation boundary"
            if spec["citation"] == "304.5.1"
            else "the lowest exhaust outlet"
        )
        result["why"] = (
            f"The highest ignition source is {quantity(value,unit)} above the floor. "
            f"This check requires it below {quantity(limit+1,unit)}, {datum}. "
            f"Combined comparison uncertainty is ±{quantity(error,unit)}."
        )
        if failed and limit >= error:
            result["target"] = (
                quantity(limit - error, unit) + " or lower above the floor"
            )
    elif rule == "h2Output":
        result["why"] = (
            f"Total rated generation is {quantity(value,unit)}. "
            f"The surveyed floor area allows at most {quantity(limit,unit)} on this path. "
            f"Combined comparison uncertainty is ±{quantity(error,unit)}."
        )
        if failed and limit >= error:
            result["target"] = (
                quantity(limit - error, unit) + " maximum for this floor area"
            )
    elif rule == "guardPresent":
        result["why"] = "The setback and drop trigger protection at this edge. " + (
            "The survey confirms no guard is present."
            if failed
            else "A guard is documented."
        )
    elif rule == "guardEnds":
        ends = facts["edgeGuard"]["endsUm"]
        result["why"] = (
            f"The two end extensions measure {quantity(ends[0],unit)} and {quantity(ends[1],unit)} "
            f"(±{quantity(error,unit)} each). Each must reach {quantity(limit,unit)}."
        )
        if failed:
            result["target"] = quantity(limit + error, unit) + " at each end"
            result["change"] = (
                "Increase the two extensions by "
                + " and ".join(quantity(max(0, limit + error - n), unit) for n in ends)
                + ", respectively."
            )
    elif rule == "guardGap":
        result["why"] = (
            f"The largest clear opening admits a diameter of {quantity(value,unit)} "
            f"± {quantity(error,unit)}. It must be strictly below {quantity(limit+1,unit)}."
        )
        if failed:
            if limit >= error:
                result["target"] = quantity(limit - error, unit)
                result["change"] = "Decrease by at least " + quantity(
                    value - limit + error, unit
                )
            else:
                result["change"] = "Reduce uncertainty before selecting a target."
    elif rule == "pitSafeguards":
        result["why"] = (
            "Both soil separation and approved flood protection are documented."
        )
        if failed:
            issues = []
            if facts["pit"]["soilSeparated"] is False:
                issues.append("the appliance contacts soil")
            if facts["pit"]["floodApproved"] is False:
                issues.append("approved flood protection is absent")
            result["why"] = (
                "The recorded survey indicates that " + " and ".join(issues) + "."
            )
    elif rule == "garageHeight" and "overhead" in spec:
        overhead = spec["overhead"]
        basis = {
            "floor": "garage floor minimum",
            "manufacturer": "manufacturer clearance",
            "opening": "tallest vehicle opening plus its required margin",
        }[overhead["basis"]]
        result["why"] = (
            f'The appliance is {quantity(value,unit)} above the floor (±{quantity(overhead["gapErrorUm"],unit)}). '
            f"The {basis} sets a minimum of {quantity(limit,unit)}. "
            f'The comparison also allows ±{quantity(overhead["doorErrorUm"],unit)} for door height.'
        )
        if failed:
            result["target"] = quantity(limit + error, unit)
            result["change"] = "Increase by " + quantity(limit + error - value, unit)
    elif rule in ("applianceService", "homeService"):
        result["why"] = (
            f"The largest clear square at the verified service point has sides of {quantity(value,unit)} ± {quantity(error,unit)}. "
            f"Width and depth must both reach {quantity(limit,unit)} in one footprint."
        )
        if failed:
            result["target"] = quantity(limit + error, unit) + " in both directions"
    elif rule == "escapeOpenings":
        result["why"] = (
            finding["reason"]
            if failed
            else f"At least one opening qualifies. The verified count is {value}."
        )
        if failed:
            result["target"] = "1 qualifying opening"
    elif unit == "steepSegments":
        grade = spec["grade"]
        cap = grade["maxPercent"]
        if failed:
            index = grade["failed"][0]
            segment = grade["firstFailure"]
            rise, run = (quantity(segment[k], "um") for k in ("riseUm", "runUm"))
            result["why"] = (
                f'The survey shows {value} of {grade["segmentCount"]} segments above {cap}% even with uncertainty. '
                f"Segment {index} changes elevation by {rise} over a horizontal run of {run}."
            )
            if grade["uncertain"]:
                result[
                    "why"
                ] += " Other segments have unresolved measurement uncertainty."
            target = segment["targetRiseUm"]
            if target is not None:
                result["target"] = (
                    f"Segment {index} elevation change at most {quantity(target,'um')} at the same horizontal run."
                )
                result["change"] = (
                    f"Reduce that change by {quantity(segment['riseUm']-target,'um')} and recheck adjoining segments."
                )
            else:
                result["change"] = (
                    "Reduce survey uncertainty or re-evaluate the run before setting a target."
                )
            result["failedSegments"] = grade["failed"]
            result["uncertainSegments"] = grade["uncertain"]
        else:
            result["why"] = (
                f'All {grade["segmentCount"]} surveyed segments stay at or below {cap}% including uncertainty.'
            )
    elif rule == "pdxGateMotion":
        result["why"] = (
            "The documented gate movement falls outside the horizontal swing and slide options."
            if failed
            else "The documented movement matches a horizontal swing or slide."
        )
    elif rule == "pdxLaneSigns":
        result["why"] = (
            f"The survey found signs on {value} of 2 sides. This width requires at least {limit}."
        )
    elif rule == "loftIncline":
        result["why"] = (
            f"The ladder angle differs from 75° by {quantity(value,unit)} ± {quantity(error,unit)}. "
            "The allowed range is 70° through 80° above horizontal."
        )
    elif unit == "um2" and rule != "h2Floor":
        measured = quantity(value, unit)
        if rule == "loftFloorArea":
            boundary = "strictly below " + quantity(limit + 1, unit)
        else:
            boundary = "at most " + quantity(limit, unit)
        result["why"] = (
            f"The surveyed area is {measured}. This check requires an area {boundary}."
        )
        if error:
            result[
                "why"
            ] += f" The combined comparison uncertainty is ± {quantity(error,unit)}."
    elif rule == "elevatorDrains":
        noun = "drain" if value == 1 else "drains"
        result["why"] = (
            f"The inventory identifies {value} {noun} in this restricted space. The allowed count is zero."
        )
        if failed:
            result["target"] = "No drains in this space"
    elif unit == "routes":
        result["why"] = (
            f"{value} of {limit} surveyed routes have a continuous clear strip at least "
            f'{quantity(spec["widthUm"],"um")} wide and {quantity(spec["heightUm"],"um")} high.'
        )
    elif unit == "match":
        result["why"] = (
            "The aisle is on the opposite side from the passenger side."
            if failed
            else "The aisle is on the passenger side."
        )
    else:
        direction = "maximum" if maximum else "minimum"
        measured = quantity(value, unit)
        if error:
            measured += f" ± {quantity(error, unit)}"
        result["why"] = (
            f"Measured {measured}. The selected {direction} is {quantity(limit, unit)}."
        )
        if rule == "pdxAccessSeparation":
            result["why"] += " The target covers half of the largest diagonal allowed by the survey uncertainty."
        if rule == "combustibleGap":
            result["why"] += (
                " This is a reachable position. Recheck the full inventory after a change."
                if failed
                else " This comparison uses the smallest surveyed clearance bound."
            )
        if failed:
            side = "above the maximum" if maximum else "below the minimum"
            result["why"] += (
                f" The full measurement interval is {side}."
                if error
                else f" The measurement is {side}."
            )
            # Change in the central measurement needed to meet the same bound
            # with unchanged uncertainty. This is not a construction tolerance.
            target = limit - error if maximum else limit + error
            if target >= 0:
                result["target"] = quantity(target, unit)
                result["change"] = (
                    ("Decrease" if maximum else "Increase")
                    + " by "
                    + quantity(abs(target - value), unit)
                )
            else:
                result["change"] = "Reduce uncertainty before selecting a target."
    if failed:
        result["nextStep"] = failure_advice(rule, spec)
    return result


def sources_by_rule():
    with (Path(__file__).resolve().parents[1] / "audit/building-checks.csv").open(
        encoding="utf-8"
    ) as f:
        return {
            r["rule"]: r["source"]
            for r in csv.DictReader(f)
            if r["status"] == "experimental"
        }


def notices_only(decision):
    sources = sources_by_rule()
    return {
        "findings": [
            notice(f, i, sources) for i, f in enumerate(decision["findings"], 1)
        ],
        "warning": (
            "Experimental individual checks. A failed exception may require a different analysis. "
            "Match each item to the private review and confirm changes with a qualified reviewer."
        ),
    }


def findings_only(decision, facts):
    sources = sources_by_rule()
    return {
        "findings": [
            explain(f, i, sources, facts[i - 1])
            for i, f in enumerate(decision["findings"], 1)
        ],
        "warning": (
            "Experimental individual conditions only. Match item numbers to the private review. "
            "Targets assume the same uncertainty and scope. Confirm any design change with a qualified reviewer."
        ),
    }
