import UsLaw.Kernel.Norm
import States.OR.Code.T226.S0

namespace States.OR.Rules.Code.T226.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T226.«s226.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T226.«s226.110»
noncomputable abbrev x2 : Sec := States.OR.Code.T226.«s226.120»
noncomputable abbrev x3 : Sec := States.OR.Code.T226.«s226.131»
noncomputable abbrev x4 : Sec := States.OR.Code.T226.«s226.140»
noncomputable abbrev x5 : Sec := States.OR.Code.T226.«s226.150»
noncomputable abbrev x6 : Sec := States.OR.Code.T226.«s226.160»
noncomputable abbrev x7 : Sec := States.OR.Code.T226.«s226.170»
noncomputable abbrev x8 : Sec := States.OR.Code.T226.«s226.180»
noncomputable abbrev x9 : Sec := States.OR.Code.T226.«s226.190»
noncomputable abbrev x10 : Sec := States.OR.Code.T226.«s226.210»
noncomputable abbrev x11 : Sec := States.OR.Code.T226.«s226.220»
noncomputable abbrev x12 : Sec := States.OR.Code.T226.«s226.230»
noncomputable abbrev x13 : Sec := States.OR.Code.T226.«s226.240»
noncomputable abbrev x14 : Sec := States.OR.Code.T226.«s226.310»
noncomputable abbrev x15 : Sec := States.OR.Code.T226.«s226.320»
noncomputable abbrev x16 : Sec := States.OR.Code.T226.«s226.330»
noncomputable abbrev x17 : Sec := States.OR.Code.T226.«s226.340»
noncomputable abbrev x18 : Sec := States.OR.Code.T226.«s226.350»
noncomputable abbrev x19 : Sec := States.OR.Code.T226.«s226.360»
noncomputable abbrev x20 : Sec := States.OR.Code.T226.«s226.370»
noncomputable abbrev x21 : Sec := States.OR.Code.T226.«s226.380»
noncomputable abbrev x22 : Sec := States.OR.Code.T226.«s226.390»
noncomputable abbrev x23 : Sec := States.OR.Code.T226.«s226.400»
noncomputable abbrev x24 : Sec := States.OR.Code.T226.«s226.410»
noncomputable abbrev x25 : Sec := States.OR.Code.T226.«s226.420»
noncomputable abbrev x26 : Sec := States.OR.Code.T226.«s226.430»
noncomputable abbrev x27 : Sec := States.OR.Code.T226.«s226.440»
noncomputable abbrev x28 : Sec := States.OR.Code.T226.«s226.450»
noncomputable abbrev x29 : Sec := States.OR.Code.T226.«s226.510»
noncomputable abbrev x30 : Sec := States.OR.Code.T226.«s226.520»
noncomputable abbrev x31 : Sec := States.OR.Code.T226.«s226.530»
noncomputable abbrev x32 : Sec := States.OR.Code.T226.«s226.540»
noncomputable abbrev x33 : Sec := States.OR.Code.T226.«s226.550»
noncomputable abbrev x34 : Sec := States.OR.Code.T226.«s226.560»
noncomputable abbrev x35 : Sec := States.OR.Code.T226.«s226.570»
noncomputable abbrev x36 : Sec := States.OR.Code.T226.«s226.580»
noncomputable abbrev x37 : Sec := States.OR.Code.T226.«s226.590»
noncomputable abbrev x38 : Sec := States.OR.Code.T226.«s226.600»
noncomputable abbrev x39 : Sec := States.OR.Code.T226.«s226.610»
noncomputable abbrev x40 : Sec := States.OR.Code.T226.«s226.620»
noncomputable abbrev x41 : Sec := States.OR.Code.T226.«s226.630»
noncomputable abbrev x42 : Sec := States.OR.Code.T226.«s226.640»
noncomputable abbrev x43 : Sec := States.OR.Code.T226.«s226.990»

noncomputable def c_s226_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.power, "city owning lands outside boundaries", "enact and enforce penal ordinances for lands", [], [], "", "", "", [], ""⟩,
        ⟨.power, "city owning lands outside boundaries", "make arrests and serve process on lands", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s226_110 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], true⟩,
    ⟨⟨x1, "1", some 0⟩, [⟨.definition, "Board", "board of city park commissioners", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.definition, "City", "incorporated city containing at least 3,000 inhabitants", [], [], "", "3,000 inhabitants", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.definition, "Commissioner", "city park commissioner", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s226_120 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.establishment, "board of park commissioners", "mayor, engineer or auditor, five appointed citizens", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "circuit court", "appoint five citizens to park board", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "circuit court", "appoint more than three from same party", [], [], "", "max 3 same party", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s226_131 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.effect, "ORS 226.110 to 226.240 effectiveness", "decided by election", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "governing body", "submit park commission question to electors", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "city", "conduct election under ORS chapters 246-260", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s226_140 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.duty, "commissioners", "organize at meeting called by mayor", [], [], "30 to 60 days post-appointment", "", "", [], ""⟩,
        ⟨.effect, "mayor", "chairperson of park board", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "proper judge or judges", "fill vacancy in appointed board", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "commissioners", "receive compensation for services", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s226_150 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.duty, "board", "appoint secretary", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "secretary", "keep accurate record of proceedings and rules", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s226_160 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.effect, "city treasurer", "treasurer of the park board", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "city treasurer", "keep accurate separate account of park moneys", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "city treasurer", "pay moneys without drawn countersigned warrant", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s226_170 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.duty, "board", "make public rules with fixed penalties", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s226_180 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.procedure, "board", "hold regular meetings first Tuesday each month", [], [], "first Tuesday each month", "", "", [], ""⟩,
        ⟨.permission, "chairperson", "call special meeting upon application of three", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "board", "transact business without three commissioners present", [], [], "", "min 3 commissioners", "", [], ""⟩,
        ⟨.prohibition, "board", "purchase land without concurrence of majority", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s226_190 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.prohibition, "commissioner", "be interested in any board contract", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s226_210 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.power, "board", "exercise full control of connected parks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [⟨.power, "board", "lay out and improve parks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [⟨.power, "board", "appoint and compensate employees and police force", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/c", some 3⟩, [⟨.power, "board", "act for protection, care or improvement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/d", some 4⟩, [⟨.power, "board", "make rules for use or government", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/e", some 5⟩, [⟨.power, "board", "affix penalties for rule breaches", [], [], "", "max $20 per offense", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/f", some 6⟩, [⟨.power, "board", "acquire park land in city's name", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 7⟩, [⟨.duty, "board", "disburse all appropriated or received park moneys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 8⟩, [⟨.duty, "board", "make all land purchase contracts for parks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 9⟩, [⟨.power, "board", "proceed in circuit court for condemnation", ["cannot agree with owner on price"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s226_220 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.power, "board", "provide for land payment by special tax", [], [], "", "max 0.5 mill per dollar", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.duty, "city council", "submit special tax proposition to electors", ["written application by board"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/a", some 3⟩, [⟨.duty, "board", "levy and use approved tax for parks", ["proposition is approved"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/b", some 4⟩, [⟨.prohibition, "board", "levy special tax", ["proposition is rejected"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4]⟩

noncomputable def c_s226_230 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.duty, "governing body", "submit abolition of board to electors", ["governing body decides to abolish"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s226_240 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.effect, "park commission and offices", "terminate within 30 days after canvass", ["electors approve abolition", "t:within 30 days"], [], "", "", "", [], ""⟩,
        ⟨.power, "city council or city commission", "exercise all park commission powers exclusively", ["electors approve abolition"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s226_310 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.definition, "city", "incorporated city having 5,000 or more inhabitants", [], [], "", "5,000 inhabitants", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.purpose, "taking private property", "declared to be for public use", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s226_320 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.power, "city", "acquire land for parks, memorials, campgrounds", ["municipal authorities determine by ordinance", "s:within or without corporate limits"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1", some 0⟩, [], true⟩,
    ⟨⟨x15, "2", some 1⟩, [], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s226_330 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.power, "city", "acquire property in excess of park needs", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s226_340 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "municipal authorities", "specify and describe land taken in ordinance", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "municipal authorities", "embrace more than 200 feet beyond boundary", [], [], "", "max 200 feet beyond boundary", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.duty, "council", "declare neighboring 200 feet control reasonably necessary", [], [], "", "", "in ordinance", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s226_350 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.power, "municipal authorities", "authorize sale of excess land by ordinance", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "municipal authorities", "specify land and protective restrictions in ordinance", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "city", "insert protective restrictions in deed of resale", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s226_360 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.duty, "city", "deposit excess land resale proceeds in treasury", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "city", "use proceeds for interest and sinking fund", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "city", "transfer surplus proceeds to park department", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s226_370 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.duty, "municipal authorities", "give notice of sale by publication and posting", [], [], "5 successive days before sale", "", "", [], ""⟩,
        ⟨.duty, "municipal authorities", "state property, restrictions, and terms in notice", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "municipal authorities", "open proposals at appointed time", [], [], "", "", "", [], ""⟩,
        ⟨.power, "municipal authorities", "award to highest responsible bidder or reject", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s226_380 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.procedure, "municipal authorities", "determine and pay compensation under condemnation laws", ["cannot agree with owner on compensation"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s226_390 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.power, "municipal authorities", "issue general obligation bonds for acquisition costs", [], [], "", "", "", [], ""⟩,
        ⟨.power, "municipal authorities", "determine interest rate, maturity, and sale manner", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "municipal authorities", "provide for payment of interest and sinking fund", [], [], "at time of bond issuance", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s226_400 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.power, "city", "permit memorials, museums, and veteran meeting places", [], ["use forbidden by conveyance terms"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1", some 0⟩, [], true⟩,
    ⟨⟨x23, "2", some 1⟩, [], true⟩,
    ⟨⟨x23, "3", some 2⟩, [], true⟩,
    ⟨⟨x23, "4", some 3⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s226_410 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.power, "incorporated city", "acquire and operate cemeteries, crematoria, disposition facilities", [], [], "", "", "inside or outside corporate limits", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s226_420 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.power, "incorporated city", "acquire property belonging to cemetery association", [], [], "", "", "situate within corporate limits", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s226_430 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.effect, "city", "has exclusive control of transferred cemetery property", ["cemetery association transfers property"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s226_440 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.power, "incorporated city", "sell lots in acquired cemetery association property", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s226_450 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.power, "cities owning cemetery lands", "expend budgeted public funds for cemetery care", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s226_510 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [], true⟩,
    ⟨⟨x29, "1", some 0⟩, [⟨.purpose, "municipal corporations", "state abandoned and dilapidated cemeteries exist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.purpose, "municipal corporations", "cemeteries constitute public menace necessitating public funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 2⟩, [⟨.purpose, "municipal corporations", "cemetery clearance is public use and governmental function", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 3⟩, [⟨.purpose, "municipal corporations", "condemnation and reinterment declared public use and purpose", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s226_520 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [], true⟩,
    ⟨⟨x30, "1", some 0⟩, [⟨.definition, "Abandoned cemetery", "cemetery without interments for five years and lacking owner", [], [], "", "5 years", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/a", some 1⟩, [⟨.definition, "Abandoned cemetery", "abandoned cemetery lacking known owner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/b", some 2⟩, [⟨.definition, "Abandoned cemetery", "abandoned cemetery whose deceased owner did not convey title", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/c", some 3⟩, [⟨.definition, "Abandoned cemetery", "abandoned cemetery owned by defunct entity without conveying title", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 4⟩, [⟨.definition, "Cemetery", "tract of land set apart for burial ground", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 5⟩, [], true⟩,
    ⟨⟨x30, "3/a", some 6⟩, [⟨.definition, "Diligent search", "search reasonably calculated to discover graves", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3/b", some 7⟩, [⟨.definition, "Diligent search", "search calculated to discover remains by probing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4", some 8⟩, [⟨.definition, "Municipal corporation", "governing body of incorporated city", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "5", some 9⟩, [⟨.definition, "Remains", "remains of a deceased person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "6", some 10⟩, [⟨.definition, "Suitable location", "cemetery with provision for perpetual care", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s226_530 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [], true⟩,
    ⟨⟨x31, "1", some 0⟩, [⟨.power, "municipal corporation", "acquire cemeteries by eminent domain or conveyance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.power, "municipal corporation", "acquire real property for reinterment of remains", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 2⟩, [⟨.power, "municipal corporation", "disinter remains and remove gravestones to another site", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "4", some 3⟩, [⟨.power, "municipal corporation", "sell, lease or convey acquired cemetery land", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s226_540 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.power, "governing body of municipal corporation", "hold public hearing regarding abandoned cemetery", ["cemetery endangers public", "no Parks Department permit", "10 percent petition filed", "published notice"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x32, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x32, "1/b/A", some 3⟩, [], true⟩,
    ⟨⟨x32, "1/b/B", some 4⟩, [], true⟩,
    ⟨⟨x32, "1/c", some 5⟩, [], true⟩,
    ⟨⟨x32, "1/d", some 6⟩, [], true⟩,
    ⟨⟨x32, "2", some 7⟩, [⟨.duty, "governing body of municipal corporation", "hold hearing within 60 days of petition", [], [], "within 60 days", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s226_550 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [⟨.duty, "governing body of municipal corporation", "publish relocation findings by ordinance or resolution", ["cemetery is abandoned or dilapidated and endangering public"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s226_560 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [⟨.power, "governing body of municipal corporation", "expend public funds for removal and reinterment", ["resolution or ordinance adopted under ORS 226.540, 226.550"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s226_570 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [⟨.power, "governing body of municipal corporation", "condemn cemetery via circuit court action", ["ordinance or resolution adopted under ORS 226.540, 226.550"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s226_580 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.procedure, "complaint in condemnation suit", "include record owners, heirs, and claimants as defendants", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s226_590 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [⟨.procedure, "summons", "serve on findable named defendants like civil action", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "summons", "serve unfindable named defendants by publication under ORCP 7", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "summons", "serve unknown claimants by publication without order", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s226_600 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "", none⟩, [⟨.effect, "claimants served by publication", "have same rights as other publication defendants", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "claimants served by publication", "bound by judgment as if named and served", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s226_610 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "", none⟩, [⟨.procedure, "jury", "determine compensation for condemned cemetery property", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "instruct jury to consider reinterment costs as offset", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "1", some 0⟩, [], true⟩,
    ⟨⟨x39, "2", some 1⟩, [], true⟩,
    ⟨⟨x39, "3", some 2⟩, [], true⟩,
    ⟨⟨x39, "4", some 3⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s226_620 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "", none⟩, [⟨.duty, "municipal corporation", "remove remains and reinter in suitable location", [], [], "reasonable time after final judgment", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s226_630 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "1", some 0⟩, [⟨.permission, "governing body of municipal corporation", "directly supervise removal or appoint commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "1/a", some 1⟩, [⟨.procedure, "governing body of municipal corporation", "remove all locatable remains respectfully after search", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "1/b", some 2⟩, [⟨.procedure, "governing body of municipal corporation", "preserve identity and erect markers at new location", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "1/c", some 3⟩, [⟨.permission, "governing body of municipal corporation", "inter unidentified remains together under one monument", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2", some 4⟩, [⟨.right, "municipal corporation or actor", "substantial compliance is complete defense to damages", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s226_640 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "1", some 0⟩, [⟨.power, "State Parks and Recreation Department", "issue permit to restore abandoned cemetery", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2", some 1⟩, [], true⟩,
    ⟨⟨x42, "2/a", some 2⟩, [⟨.power, "permittee", "restore, maintain and preserve abandoned cemetery grounds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2/b", some 3⟩, [⟨.power, "permittee", "take custody of abandoned cemetery documents for preservation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2/c", some 4⟩, [⟨.power, "permittee", "establish fund to collect donations for abandoned cemetery", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "3", some 5⟩, [⟨.prohibition, "permittee", "inter remains in abandoned cemetery", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "4", some 6⟩, [], true⟩,
    ⟨⟨x42, "4/a", some 7⟩, [⟨.exemption, "permittee", "not liable for reasonable restoration alterations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "4/b", some 8⟩, [⟨.exemption, "permittee", "not liable to burial or ancestral claimants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "4/c", some 9⟩, [⟨.exemption, "permittee", "not liable for injury from maintenance or visitation", [], ["intentional injury or damage"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "5", some 10⟩, [⟨.duty, "State Parks and Recreation Department", "revoke permit if entity ceases to exist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "6", some 11⟩, [⟨.power, "State Parks and Recreation Department", "adopt rules to administer cemetery permits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "6/a", some 12⟩, [], true⟩,
    ⟨⟨x42, "6/b", some 13⟩, [], true⟩,
    ⟨⟨x42, "6/c", some 14⟩, [], true⟩,
    ⟨⟨x42, "6/d", some 15⟩, [], true⟩,
    ⟨⟨x42, "6/e", some 16⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s226_990 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "", none⟩, [⟨.penalty, "violator of ORS 226.190", "penalties for ORS 164.043, 164.045, 164.055, 164.057 crimes", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s226_010, c_s226_110, c_s226_120, c_s226_131, c_s226_140, c_s226_150, c_s226_160, c_s226_170, c_s226_180, c_s226_190, c_s226_210, c_s226_220, c_s226_230, c_s226_240, c_s226_310, c_s226_320, c_s226_330, c_s226_340, c_s226_350, c_s226_360, c_s226_370, c_s226_380, c_s226_390, c_s226_400, c_s226_410, c_s226_420, c_s226_430, c_s226_440, c_s226_450, c_s226_510, c_s226_520, c_s226_530, c_s226_540, c_s226_550, c_s226_560, c_s226_570, c_s226_580, c_s226_590, c_s226_600, c_s226_610, c_s226_620, c_s226_630, c_s226_640, c_s226_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s226_010, c_s226_110, c_s226_120, c_s226_131, c_s226_140, c_s226_150, c_s226_160, c_s226_170, c_s226_180, c_s226_190, c_s226_210, c_s226_220, c_s226_230, c_s226_240, c_s226_310, c_s226_320, c_s226_330, c_s226_340, c_s226_350, c_s226_360, c_s226_370, c_s226_380, c_s226_390, c_s226_400, c_s226_410, c_s226_420, c_s226_430, c_s226_440, c_s226_450, c_s226_510, c_s226_520, c_s226_530, c_s226_540, c_s226_550, c_s226_560, c_s226_570, c_s226_580, c_s226_590, c_s226_600, c_s226_610, c_s226_620, c_s226_630, c_s226_640, c_s226_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T226.N0
