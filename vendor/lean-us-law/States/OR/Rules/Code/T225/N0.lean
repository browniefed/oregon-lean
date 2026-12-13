import UsLaw.Kernel.Norm
import States.OR.Code.T225.S0

namespace States.OR.Rules.Code.T225.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T225.«s225.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T225.«s225.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T225.«s225.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T225.«s225.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T225.«s225.050»
noncomputable abbrev x5 : Sec := States.OR.Code.T225.«s225.060»
noncomputable abbrev x6 : Sec := States.OR.Code.T225.«s225.070»
noncomputable abbrev x7 : Sec := States.OR.Code.T225.«s225.080»
noncomputable abbrev x8 : Sec := States.OR.Code.T225.«s225.085»
noncomputable abbrev x9 : Sec := States.OR.Code.T225.«s225.087»
noncomputable abbrev x10 : Sec := States.OR.Code.T225.«s225.110»
noncomputable abbrev x11 : Sec := States.OR.Code.T225.«s225.120»
noncomputable abbrev x12 : Sec := States.OR.Code.T225.«s225.130»
noncomputable abbrev x13 : Sec := States.OR.Code.T225.«s225.140»
noncomputable abbrev x14 : Sec := States.OR.Code.T225.«s225.150»
noncomputable abbrev x15 : Sec := States.OR.Code.T225.«s225.160»
noncomputable abbrev x16 : Sec := States.OR.Code.T225.«s225.210»
noncomputable abbrev x17 : Sec := States.OR.Code.T225.«s225.220»
noncomputable abbrev x18 : Sec := States.OR.Code.T225.«s225.230»
noncomputable abbrev x19 : Sec := States.OR.Code.T225.«s225.240»
noncomputable abbrev x20 : Sec := States.OR.Code.T225.«s225.250»
noncomputable abbrev x21 : Sec := States.OR.Code.T225.«s225.260»
noncomputable abbrev x22 : Sec := States.OR.Code.T225.«s225.270»
noncomputable abbrev x23 : Sec := States.OR.Code.T225.«s225.280»
noncomputable abbrev x24 : Sec := States.OR.Code.T225.«s225.290»
noncomputable abbrev x25 : Sec := States.OR.Code.T225.«s225.300»
noncomputable abbrev x26 : Sec := States.OR.Code.T225.«s225.310»
noncomputable abbrev x27 : Sec := States.OR.Code.T225.«s225.320»
noncomputable abbrev x28 : Sec := States.OR.Code.T225.«s225.330»
noncomputable abbrev x29 : Sec := States.OR.Code.T225.«s225.340»
noncomputable abbrev x30 : Sec := States.OR.Code.T225.«s225.350»
noncomputable abbrev x31 : Sec := States.OR.Code.T225.«s225.360»
noncomputable abbrev x32 : Sec := States.OR.Code.T225.«s225.370»
noncomputable abbrev x33 : Sec := States.OR.Code.T225.«s225.380»
noncomputable abbrev x34 : Sec := States.OR.Code.T225.«s225.390»
noncomputable abbrev x35 : Sec := States.OR.Code.T225.«s225.400»
noncomputable abbrev x36 : Sec := States.OR.Code.T225.«s225.450»
noncomputable abbrev x37 : Sec := States.OR.Code.T225.«s225.460»
noncomputable abbrev x38 : Sec := States.OR.Code.T225.«s225.470»
noncomputable abbrev x39 : Sec := States.OR.Code.T225.«s225.480»
noncomputable abbrev x40 : Sec := States.OR.Code.T225.«s225.490»

noncomputable def c_s225_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.definition, "city", "any incorporated city or town", [], ["context requires otherwise"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s225_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.power, "city", "build, own, operate, maintain utility systems", ["conferred by charter or act"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.power, "city", "acquire water systems and dispose of water", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.power, "city", "build, acquire, own, operate railways", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/c", some 3⟩, [⟨.power, "city", "acquire rights of way, easements, real property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 4⟩, [⟨.power, "city", "bring actions for condemnation or taking", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s225_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.power, "city or person", "sell, supply, dispose of water or electricity", [], [], "", "", "", [], ""⟩,
        ⟨.power, "city or person", "contract for sale of water or electricity", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s225_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.effect, "pre-May 20, 1911 municipal utility contracts", "ratified and declared legal and valid", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s225_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.power, "cities", "jointly construct, own, operate waterworks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [], true⟩,
    ⟨⟨x4, "2/a", some 2⟩, [⟨.power, "cities", "purchase, own, appropriate, condemn land or water", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b", some 3⟩, [⟨.power, "cities", "purchase waterworks, rights or water from another", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/c", some 4⟩, [⟨.power, "cities", "provide joint commissions or agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/d", some 5⟩, [⟨.power, "cities", "issue and sell bonds or securities", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s225_060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.power, "cities and municipal corporations", "purchase, own, operate utilities in adjoining state", ["authorized by charter", "permitted by state"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.power, "cities and municipal corporations", "purchase, own, appropriate, condemn land and water", ["subject to subsection (1) limitations"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.power, "cities and municipal corporations", "issue, sell, dispose of bonds or securities", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s225_070 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.power, "city governing body", "contract with and permit US military water use", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "US military water use", "deemed to be for municipal purposes", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s225_080 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.power, "city council", "make and enforce water improvement benefit assessments", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "city council", "levy assessment outside city", [], ["county governing body approves by resolution"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.effect, "ORS 224.010 to 224.170", "apply to assessments authorized by section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s225_085 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.power, "City of Klamath Falls", "enter into energy production and supply transactions", [], [], "", "", "Klamath Cogeneration Project", [], ""⟩], true⟩,
    ⟨⟨x8, "1", some 0⟩, [⟨.prohibition, "City of Klamath Falls", "invest surplus funds for interest or earnings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.prohibition, "City of Klamath Falls", "enter transaction not for cost-effective energy", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s225_087 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.effect, "section", "applies to Bandon, North Bend, Reedsport", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.power, "governing body of city", "set water and wastewater charges by majority", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s225_110 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.power, "city", "purchase, build, own, operate telephone systems", ["authorized by charter or incorporation act"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s225_120 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.power, "city", "interconnect with telephone systems and conduct business", [], [], "", "", "", [], ""⟩,
        ⟨.power, "city", "cooperate with state for long distance service", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s225_130 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.power, "city", "acquire rights of way, easements, real property", [], [], "", "", "ORS 225.110 and 225.120 purposes", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s225_140 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.power, "city", "bring condemnation actions for telephone system", [], ["ORS 225.150 and 225.160"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s225_150 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.duty, "city", "pay condemnation compensation by deposit in court", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s225_160 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.power, "city", "elect alternate state highway condemnation procedure", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s225_210 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.duty, "city", "charge electric rates meeting statutory requirements", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s225_220 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "designated charter officer", "enforce and observe ORS 225.210 to 225.300", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.definition, "officer", "includes board or other city public authority", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s225_230 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.duty, "designated charter officer", "make written annual expense estimate", [], [], "annually before January 1", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.duty, "designated charter officer", "prescribe electric rates creating sufficient fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [⟨.power, "designated charter officer", "include further amount for contemplated additions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s225_240 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.effect, "designated charter officer", "sole judge of public electric rates", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s225_250 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.duty, "city", "apply electric earnings to warrants, bonds, improvements", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "city", "expend earnings for other municipal purposes", [], ["otherwise provided in ORS 225.270"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s225_260 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.duty, "city", "use post-June 6, 1931 bond proceeds exclusively", [], [], "", "", "authorized and issued purposes", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s225_270 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.duty, "city", "pay itself percentage of gross revenue", ["debt paid", "adequate reserve accumulated"], [], "", "at least 3 percent gross revenue", "", [], ""⟩,
        ⟨.duty, "city", "set volumetric charge meeting 1999 equivalent", [], [], "", "at least 3 percent 1999 revenue", "", [], ""⟩,
        ⟨.duty, "city", "adjust volumetric charge to preserve 1999 relationships", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s225_280 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.power, "designated charter officer", "execute warrants exceeding cash up to limit", ["authorized by charter"], [], "", "maximum one-half estimated annual income", "", [], ""⟩,
        ⟨.duty, "designated charter officer", "estimate annual income for ensuing year", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.procedure, "city treasurer", "stamp warrants \"Not Paid for Want of Funds\"", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "warrants drawn excess cash", "bear legal interest; paid from current receipts", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "warrant indebtedness", "exempt from municipal debt charter limits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 2⟩, [⟨.procedure, "city", "retire warrants in order of indorsement presentation", ["funds are available"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s225_290 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.power, "city", "acquire right to use unappropriated state waters", ["authorized to operate electric plant"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s225_300 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.effect, "city unappropriated water filing", "reserved to city; not subject to appropriation", [], ["judicial determination of excess requirements"], "", "", "", [], ""⟩,
        ⟨.power, "court of competent jurisdiction", "release surplus water from filing", ["filing exceeds reasonable requirements"], [], "", "", "", [], ""⟩,
        ⟨.right, "State or Water Resources Commission", "institute court proceedings to determine excess", [], [], "", "", "", [], ""⟩,
        ⟨.right, "other water right applicant", "= | institute court proceedings to determine excess", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s225_310 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.definition, "facilities", "water supply for irrigation and fire protection", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s225_320 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.permission, "any city", "own, acquire, operate irrigation and fire facilities", [], [], "", "", "within or without corporate limits", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s225_330 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.permission, "city", "acquire lands and rights of way", [], [], "", "", "within or without corporate limits", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.power, "city", "invoke powers granted public corporations for acquisition", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s225_340 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.power, "city governing body", "establish rates for irrigation and fire facilities", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s225_350 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.right, "city governing body", "recover unpaid service charges in action", ["charges not paid when due"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s225_360 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.power, "city governing body", "issue bonds for facilities after elector approval", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "city governing body", "provide for payment from service charges", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "city governing body", "set aside portion as sinking fund", ["service charges imposed for bond payment"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s225_370 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.power, "city governing body", "determine maturities and tenor of bonds", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "city governing body", "issue serial bonds under law or charter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1", some 0⟩, [⟨.duty, "city", "make bonds payable within 30 years", [], [], "", "max 30 years", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [⟨.duty, "city", "sell bonds at par plus accrued interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3", some 2⟩, [⟨.duty, "city", "cap interest at six percent per annum", [], [], "", "max 6 percent", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s225_380 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [⟨.exemption, "self-liquidating bonds", "exempt from debt limitations fixed by law", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "issuing city", "exceed 2.5 percent real market value", [], [], "", "max 2.5 percent RMV", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s225_390 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [⟨.duty, "city governing body", "prepare facility plans, specifications and cost estimates", [], [], "before calling election", "", "", [], ""⟩,
        ⟨.right, "any elector of the city", "examine prepared plans, specifications and estimates", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s225_400 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [⟨.effect, "ORS 225.310 to 225.390 authority", "additional to existing municipal powers", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s225_450 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [], true⟩,
    ⟨⟨x36, "1", some 0⟩, [⟨.definition, "City", "city in specified states operating electric system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 1⟩, [⟨.definition, "Common facilities", "works necessary to electric power operations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3", some 2⟩, [⟨.definition, "District", "people's utility district or similar district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "4", some 3⟩, [⟨.definition, "Electric cooperative", "cooperative operating electric system in specified states", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s225_460 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [], true⟩,
    ⟨⟨x37, "1/a", some 1⟩, [⟨.purpose, "Legislative Assembly", "achieve economies of scale in generation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/b", some 2⟩, [⟨.purpose, "Legislative Assembly", "meet future power needs of state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/c", some 3⟩, [⟨.purpose, "Legislative Assembly", "participate in electric transmission and marketing transactions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 4⟩, [⟨.effect, "ORS 225.450 to 225.490", "construed liberally to effectuate statutory purposes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s225_470 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "", none⟩, [⟨.power, "city with electric system", "plan, finance, own undivided common facilities jointly", [], [], "", "", "", [], ""⟩,
        ⟨.power, "city with electric system", "enter contracts for joint facility operations", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s225_480 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [⟨.effect, "city of this state", "liable only for own acts regarding facilities", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "other participant", "receive credit for city's supplied moneys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [⟨.prohibition, "city", "exercise eminent domain on thermal power plant", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s225_490 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "", none⟩, [⟨.permission, "participating city", "furnish money and property for common facilities", [], [], "", "", "", [], ""⟩,
        ⟨.power, "participating city", "issue and sell electric revenue bonds", [], [], "", "", "", [], ""⟩,
        ⟨.purpose, "participating city", "moneys and property supplied are public purpose", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s225_010, c_s225_020, c_s225_030, c_s225_040, c_s225_050, c_s225_060, c_s225_070, c_s225_080, c_s225_085, c_s225_087, c_s225_110, c_s225_120, c_s225_130, c_s225_140, c_s225_150, c_s225_160, c_s225_210, c_s225_220, c_s225_230, c_s225_240, c_s225_250, c_s225_260, c_s225_270, c_s225_280, c_s225_290, c_s225_300, c_s225_310, c_s225_320, c_s225_330, c_s225_340, c_s225_350, c_s225_360, c_s225_370, c_s225_380, c_s225_390, c_s225_400, c_s225_450, c_s225_460, c_s225_470, c_s225_480, c_s225_490]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s225_010, c_s225_020, c_s225_030, c_s225_040, c_s225_050, c_s225_060, c_s225_070, c_s225_080, c_s225_085, c_s225_087, c_s225_110, c_s225_120, c_s225_130, c_s225_140, c_s225_150, c_s225_160, c_s225_210, c_s225_220, c_s225_230, c_s225_240, c_s225_250, c_s225_260, c_s225_270, c_s225_280, c_s225_290, c_s225_300, c_s225_310, c_s225_320, c_s225_330, c_s225_340, c_s225_350, c_s225_360, c_s225_370, c_s225_380, c_s225_390, c_s225_400, c_s225_450, c_s225_460, c_s225_470, c_s225_480, c_s225_490].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T225.N0
