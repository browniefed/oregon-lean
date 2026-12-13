import UsLaw.Kernel.Norm
import States.OR.Code.T174.S0

namespace States.OR.Rules.Code.T174.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T174.«s174.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T174.«s174.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T174.«s174.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T174.«s174.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T174.«s174.060»
noncomputable abbrev x5 : Sec := States.OR.Code.T174.«s174.070»
noncomputable abbrev x6 : Sec := States.OR.Code.T174.«s174.080»
noncomputable abbrev x7 : Sec := States.OR.Code.T174.«s174.090»
noncomputable abbrev x8 : Sec := States.OR.Code.T174.«s174.100»
noncomputable abbrev x9 : Sec := States.OR.Code.T174.«s174.101»
noncomputable abbrev x10 : Sec := States.OR.Code.T174.«s174.102»
noncomputable abbrev x11 : Sec := States.OR.Code.T174.«s174.104»
noncomputable abbrev x12 : Sec := States.OR.Code.T174.«s174.107»
noncomputable abbrev x13 : Sec := States.OR.Code.T174.«s174.108»
noncomputable abbrev x14 : Sec := States.OR.Code.T174.«s174.109»
noncomputable abbrev x15 : Sec := States.OR.Code.T174.«s174.111»
noncomputable abbrev x16 : Sec := States.OR.Code.T174.«s174.112»
noncomputable abbrev x17 : Sec := States.OR.Code.T174.«s174.113»
noncomputable abbrev x18 : Sec := States.OR.Code.T174.«s174.114»
noncomputable abbrev x19 : Sec := States.OR.Code.T174.«s174.116»
noncomputable abbrev x20 : Sec := States.OR.Code.T174.«s174.117»
noncomputable abbrev x21 : Sec := States.OR.Code.T174.«s174.118»
noncomputable abbrev x22 : Sec := States.OR.Code.T174.«s174.120»
noncomputable abbrev x23 : Sec := States.OR.Code.T174.«s174.125»
noncomputable abbrev x24 : Sec := States.OR.Code.T174.«s174.127»
noncomputable abbrev x25 : Sec := States.OR.Code.T174.«s174.129»
noncomputable abbrev x26 : Sec := States.OR.Code.T174.«s174.130»
noncomputable abbrev x27 : Sec := States.OR.Code.T174.«s174.140»
noncomputable abbrev x28 : Sec := States.OR.Code.T174.«s174.160»
noncomputable abbrev x29 : Sec := States.OR.Code.T174.«s174.170»
noncomputable abbrev x30 : Sec := States.OR.Code.T174.«s174.510»
noncomputable abbrev x31 : Sec := States.OR.Code.T174.«s174.515»
noncomputable abbrev x32 : Sec := States.OR.Code.T174.«s174.520»
noncomputable abbrev x33 : Sec := States.OR.Code.T174.«s174.530»
noncomputable abbrev x34 : Sec := States.OR.Code.T174.«s174.535»
noncomputable abbrev x35 : Sec := States.OR.Code.T174.«s174.540»
noncomputable abbrev x36 : Sec := States.OR.Code.T174.«s174.550»
noncomputable abbrev x37 : Sec := States.OR.Code.T174.«s174.580»
noncomputable abbrev x38 : Sec := States.OR.Code.T174.«s174.590»

noncomputable def c_s174_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.duty, "judge", "ascertain and declare statutory terms", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "judge", "give effect to all statutory provisions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s174_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1/a", some 1⟩, [⟨.duty, "court", "pursue legislative intention if possible", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.permission, "party", "offer legislative history of statute", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 3⟩, [⟨.effect, "particular provision", "paramount to inconsistent general provision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 4⟩, [⟨.power, "court", "limit consideration to provided legislative history", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "give appropriate weight to legislative history", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4]⟩

noncomputable def c_s174_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.effect, "statutory interpretation", "interpretation favoring natural right prevails", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s174_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.effect, "statute parts", "unconstitutional part leaves remainder in force", [], ["subsections 1 to 3"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1", some 0⟩, [⟨.exemption, "statute remainder", "invalidated if statute provides otherwise", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.exemption, "statute remainder", "invalidated if inseparably connected to unconstitutional", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.exemption, "statute remainder", "invalidated if incomplete and unexecutable alone", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s174_060 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.effect, "statutory reference", "includes amendments and replacement statutes", [], ["contrary intent", "substantially different provisions"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s174_070 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.effect, "repeal of validating Act", "does not affect prior validation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s174_080 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.effect, "repeal of repealing statute", "does not revive former statute", [], ["expressly so provided"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s174_090 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.effect, "repeal of repealing constitutional provision", "does not revive former provision", [], ["expressly so provided"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s174_100 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], true⟩,
    ⟨⟨x8, "1", some 0⟩, [⟨.definition, "any other state", "any state and District of Columbia", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.definition, "city", "any incorporated village or town", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.definition, "county court", "board of county commissioners", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 3⟩, [⟨.definition, "gender identity", "individual's gender-related identity, appearance, expression, behavior", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 4⟩, [⟨.definition, "husband and wife", "spouses or spouse in a marriage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "6", some 5⟩, [⟨.definition, "may not and shall not", "absolute prohibition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "7", some 6⟩, [⟨.definition, "person", "individuals, corporations, associations, firms, partnerships, LLCs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "8", some 7⟩, [⟨.definition, "sexual orientation", "individual's actual or perceived orientation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "9", some 8⟩, [⟨.definition, "State Treasury", "treasury financial assets and Treasurer's office", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "10", some 9⟩, [⟨.definition, "to", "to and including", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "11", some 10⟩, [⟨.definition, "United States", "territories, outlying possessions and DC", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "12", some 11⟩, [⟨.definition, "violate", "failure to comply", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s174_101 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.effect, "manufactured structure and recreational vehicle", "defined in section only if referenced", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.definition, "manufactured structure", "manufactured dwelling or recreational vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.definition, "recreational vehicle", "vehicle designed for temporary living quarters", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s174_102 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [], true⟩,
    ⟨⟨x10, "1", some 0⟩, [⟨.definition, "agricultural commodity or agricultural product", "includes straw", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.definition, "farming practice", "harvesting or baling of straw", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s174_104 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.definition, "public notice", "legal publication requiring affidavit or by law", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s174_107 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [⟨.definition, "person with a disability", "person with substantially limiting impairment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [⟨.definition, "person with a disability", "person with record of limiting impairment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/c", some 3⟩, [⟨.definition, "person with a disability", "person regarded as having limiting impairment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 4⟩, [⟨.effect, "specific types of disabilities", "subcategories of person with disability", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s174_108 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.effect, "ORS 174.108 to 174.118 definitions", "apply only if specifically referenced", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.effect, "ORS 174.108 to 174.118 definitions", "do not affect unreferenced statutes", [], [], "before or after Jan 1 2002", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.exemption, "OHSU, Bar, and intergovernmental entities", "excluded from ORS 174.108 to 174.118", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s174_109 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.definition, "public body", "state, local, and special government bodies", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s174_111 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.definition, "state government", "executive, judicial, and legislative departments", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s174_112 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.definition, "executive department", "statewide officers, boards, and executive entities", [], ["judicial, legislative, local, special bodies"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x16, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x16, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x16, "2", some 4⟩, [], true⟩,
    ⟨⟨x16, "2/a", some 5⟩, [⟨.definition, "executive department", "statutory advisory entity advising executive only", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/b", some 6⟩, [⟨.definition, "executive department", "public body advisory entity created by executive", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/c", some 7⟩, [⟨.definition, "executive department", "other entity created by executive department", [], ["non-governmental or lacks substantial control"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s174_113 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.definition, "judicial department", "specified courts and their administrative divisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [], true⟩,
    ⟨⟨x17, "2/a", some 2⟩, [⟨.definition, "judicial department", "statutory advisory entity advising judiciary only", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/b", some 3⟩, [⟨.definition, "judicial department", "public body advisory entity created by judiciary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/c", some 4⟩, [⟨.definition, "judicial department", "other entity created by judicial department", [], ["non-governmental or lacks substantial control"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s174_114 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.definition, "legislative department", "Legislative Assembly, its committees and administrative divisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [], true⟩,
    ⟨⟨x18, "2/a", some 2⟩, [⟨.definition, "legislative department", "statutory advisory entity exclusively to legislative department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/b", some 3⟩, [⟨.definition, "legislative department", "nonstatutory advisory entity indicated as public body", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/c", some 4⟩, [⟨.definition, "legislative department", "other nonstatutory entity under legislative department control", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s174_116 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1/a", some 1⟩, [⟨.definition, "local government", "cities, counties, local service districts, and administrative subdivisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x19, "1/b/A", some 3⟩, [⟨.definition, "local government", "entity created to advise only local government", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b/B", some 4⟩, [⟨.definition, "local government", "entity created to advise and indicated as public body", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b/C", some 5⟩, [⟨.definition, "local government", "entity created by local government under its substantial control", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 6⟩, [], true⟩,
    ⟨⟨x19, "2/a", some 7⟩, [⟨.definition, "local service district", "economic improvement district under ORS 223.112-223.132 or 223.141-223.161", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/b", some 8⟩, [⟨.definition, "local service district", "people's utility district under ORS chapter 261", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/c", some 9⟩, [⟨.definition, "local service district", "domestic water supply district under ORS chapter 264", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/d", some 10⟩, [⟨.definition, "local service district", "cemetery maintenance district under ORS chapter 265", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/e", some 11⟩, [⟨.definition, "local service district", "park and recreation district under ORS chapter 266", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/f", some 12⟩, [⟨.definition, "local service district", "mass transit district under ORS 267.010-267.394", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/g", some 13⟩, [⟨.definition, "local service district", "transportation district under ORS 267.510-267.650", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/h", some 14⟩, [⟨.definition, "local service district", "metropolitan service district under ORS chapter 268", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/i", some 15⟩, [⟨.definition, "local service district", "translator district under ORS 354.605-354.715", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/j", some 16⟩, [⟨.definition, "local service district", "library district under ORS 357.216-357.286", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/k", some 17⟩, [⟨.definition, "local service district", "county road district under ORS 371.055-371.110", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/L", some 18⟩, [⟨.definition, "local service district", "special road district under ORS 371.305-371.360", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/m", some 19⟩, [⟨.definition, "local service district", "road assessment district under ORS 371.405-371.535", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/n", some 20⟩, [⟨.definition, "local service district", "highway lighting district under ORS chapter 372", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/o", some 21⟩, [⟨.definition, "local service district", "9-1-1 communications district under ORS 403.300-403.380", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/p", some 22⟩, [⟨.definition, "local service district", "health district under ORS 440.305-440.410", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/q", some 23⟩, [⟨.definition, "local service district", "sanitary district under ORS 450.005-450.245", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/r", some 24⟩, [⟨.definition, "local service district", "sanitary or water authority under ORS 450.600-450.989", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/s", some 25⟩, [⟨.definition, "local service district", "county service district under ORS chapter 451", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/t", some 26⟩, [⟨.definition, "local service district", "vector control district under ORS 452.020-452.170", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/u", some 27⟩, [⟨.definition, "local service district", "rural fire protection district under ORS chapter 478", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/v", some 28⟩, [⟨.definition, "local service district", "geothermal heating district under ORS chapter 523", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/w", some 29⟩, [⟨.definition, "local service district", "irrigation district under ORS chapter 545", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/x", some 30⟩, [⟨.definition, "local service district", "drainage district under ORS chapter 547", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/y", some 31⟩, [⟨.definition, "local service district", "diking district under ORS chapter 551", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/z", some 32⟩, [⟨.definition, "local service district", "water improvement district under ORS chapter 552", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/aa", some 33⟩, [⟨.definition, "local service district", "water control district under ORS chapter 553", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/bb", some 34⟩, [⟨.definition, "local service district", "district improvement company or corporation under ORS 554", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/cc", some 35⟩, [⟨.definition, "local service district", "weather modification district under ORS 558.200-558.440", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/dd", some 36⟩, [⟨.definition, "local service district", "fair district under ORS chapter 565", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/ee", some 37⟩, [⟨.definition, "local service district", "soil and water conservation district under ORS 568", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/ff", some 38⟩, [⟨.definition, "local service district", "weed control district under ORS 569.350-569.445", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/gg", some 39⟩, [⟨.definition, "local service district", "port organized under ORS 777", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/hh", some 40⟩, [⟨.definition, "local service district", "Port of Portland created under ORS 778.010", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/ii", some 41⟩, [⟨.definition, "local service district", "airport district established under ORS chapter 838", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/jj", some 42⟩, [⟨.definition, "local service district", "heritage district organized under ORS 358.442-358.474", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/kk", some 43⟩, [⟨.definition, "local service district", "radio and data district under ORS 403.500-403.542", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/LL", some 44⟩, [⟨.definition, "local service district", "sand control district under ORS 555.500-555.535", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/mm", some 45⟩, [⟨.definition, "local service district", "urban flood safety district under ORS 550.150-550.410", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45]⟩

noncomputable def c_s174_117 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [], true⟩,
    ⟨⟨x20, "1/a", some 1⟩, [⟨.definition, "special government body", "public corporation created and designated by statute", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/b", some 2⟩, [⟨.definition, "special government body", "school district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/c", some 3⟩, [⟨.definition, "special government body", "public charter school under ORS chapter 338", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/d", some 4⟩, [⟨.definition, "special government body", "education service district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/e", some 5⟩, [⟨.definition, "special government body", "community college district under ORS chapter 341", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/f", some 6⟩, [⟨.definition, "special government body", "intergovernmental body formed by two or more public bodies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/g", some 7⟩, [⟨.definition, "special government body", "created entity not part of state or local government", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/h", some 8⟩, [], true⟩,
    ⟨⟨x20, "1/h/A", some 9⟩, [⟨.definition, "special government body", "non-state non-local entity created under statutory authority", ["identified as governmental entity"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/h/B", some 10⟩, [⟨.definition, "special government body", "non-state non-local entity created under statutory authority", ["identified as governmental entity"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/h/C", some 11⟩, [⟨.definition, "special government body", "non-state non-local entity created under statutory authority", ["identified as governmental entity"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/i", some 12⟩, [⟨.definition, "special government body", "public university listed in ORS 352.002", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 13⟩, [], true⟩,
    ⟨⟨x20, "2/a", some 14⟩, [⟨.definition, "special government body", "entity created by statute to advise special government body", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/b", some 15⟩, [⟨.definition, "special government body", "entity created to advise and designated as public body", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/c", some 16⟩, [⟨.definition, "special government body", "created entity under substantial control of special government body", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s174_118 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.effect, "ORS 174.108 to 174.118 definitions", "apply to ORS 174.108 to 174.118", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s174_120 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.procedure, "person", "compute procedure act time excluding first day", [], ["last day is legal holiday or Saturday"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.procedure, "person", "exclude day period begins for court act time", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/a", some 2⟩, [⟨.procedure, "person", "exclude last day if holiday or Saturday", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/b", some 3⟩, [⟨.procedure, "person", "exclude last day if court is closed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/c", some 4⟩, [⟨.procedure, "person", "exclude last day if closed by Chief Justice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/d", some 5⟩, [⟨.procedure, "person", "exclude last day if court closed early", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 6⟩, [⟨.duty, "person", "perform act on next open court day", ["last day of period excluded"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 7⟩, [⟨.effect, "subsections (2) and (3)", "apply to civil and criminal limitation statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5", some 8⟩, [⟨.procedure, "person", "compute multi-year limitation periods in calendar years", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s174_125 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.procedure, "person", "exclude last day if office closes early", ["document served or filed with public office"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "person", "perform act by close of next business day", ["last day excluded"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s174_127 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [], true⟩,
    ⟨⟨x24, "1", some 0⟩, [⟨.effect, "statute laws of state", "singular number may include plural and vice versa", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.effect, "statute laws of state", "masculine gender words may include feminine and neuter", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s174_129 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.purpose, "State of Oregon", "statutes, rules and orders use sex-neutral terms", [], ["particular gender necessary for purpose"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s174_130 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.power, "majority of three or more persons", "exercise authority conferred by law jointly", [], ["expressly otherwise provided by law"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s174_140 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.permission, "public official", "execute required bond with one or more sureties", [], ["statute specifically provides otherwise"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s174_160 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.effect, "person", "mailing method with return receipt satisfies registered mail", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s174_170 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.effect, "person", "personal service of notice equivalent to mail service", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s174_510 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.effect, "HB 2 statute laws", "enacted as law effective December 31, 1953", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.permission, "person", "cite statute laws as Oregon Revised Statutes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s174_515 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.effect, "three volumes Proposed Oregon Revised Statutes", "considered duplicate original of 1953 statute revision", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "certified copy of volume part", "has same effect as certified original copy", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s174_520 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.effect, "prior general statutes enacted before 1953", "repealed effective December 31, 1953", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [⟨.effect, "preexisting statute", "remains law if revision provision unconstitutional", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s174_530 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [⟨.effect, "1953 revision statutes", "intended to speak for themselves as of same date", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "court", "refer to source Acts to resolve conflicts or ambiguities", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s174_535 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [⟨.purpose, "reviser's bills listed", "do not alter legislative intent or purpose", [], ["amendments or repeals specifically require"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s174_540 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [⟨.effect, "statutory titles, heads, and notes", "do not constitute part of the law", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s174_550 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.effect, "1953 revision provisions", "substituted continuing for repealed prior statute laws", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s174_580 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [⟨.definition, "Oregon Rules of Civil Procedure", "rules adopted, amended or supplemented under ORS 1.735", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 1⟩, [⟨.permission, "person", "cite rule using ORCP designation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s174_590 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "", none⟩, [⟨.effect, "statutory references to law or equity", "do not retain abolished procedural distinctions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s174_010, c_s174_020, c_s174_030, c_s174_040, c_s174_060, c_s174_070, c_s174_080, c_s174_090, c_s174_100, c_s174_101, c_s174_102, c_s174_104, c_s174_107, c_s174_108, c_s174_109, c_s174_111, c_s174_112, c_s174_113, c_s174_114, c_s174_116, c_s174_117, c_s174_118, c_s174_120, c_s174_125, c_s174_127, c_s174_129, c_s174_130, c_s174_140, c_s174_160, c_s174_170, c_s174_510, c_s174_515, c_s174_520, c_s174_530, c_s174_535, c_s174_540, c_s174_550, c_s174_580, c_s174_590]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s174_010, c_s174_020, c_s174_030, c_s174_040, c_s174_060, c_s174_070, c_s174_080, c_s174_090, c_s174_100, c_s174_101, c_s174_102, c_s174_104, c_s174_107, c_s174_108, c_s174_109, c_s174_111, c_s174_112, c_s174_113, c_s174_114, c_s174_116, c_s174_117, c_s174_118, c_s174_120, c_s174_125, c_s174_127, c_s174_129, c_s174_130, c_s174_140, c_s174_160, c_s174_170, c_s174_510, c_s174_515, c_s174_520, c_s174_530, c_s174_535, c_s174_540, c_s174_550, c_s174_580, c_s174_590].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T174.N0
