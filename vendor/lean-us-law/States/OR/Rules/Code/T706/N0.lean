import UsLaw.Kernel.Norm
import States.OR.Code.T706.S0

namespace States.OR.Rules.Code.T706.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T706.«s706.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T706.«s706.008»
noncomputable abbrev x2 : Sec := States.OR.Code.T706.«s706.015»
noncomputable abbrev x3 : Sec := States.OR.Code.T706.«s706.500»
noncomputable abbrev x4 : Sec := States.OR.Code.T706.«s706.515»
noncomputable abbrev x5 : Sec := States.OR.Code.T706.«s706.520»
noncomputable abbrev x6 : Sec := States.OR.Code.T706.«s706.530»
noncomputable abbrev x7 : Sec := States.OR.Code.T706.«s706.544»
noncomputable abbrev x8 : Sec := States.OR.Code.T706.«s706.560»
noncomputable abbrev x9 : Sec := States.OR.Code.T706.«s706.570»
noncomputable abbrev x10 : Sec := States.OR.Code.T706.«s706.575»
noncomputable abbrev x11 : Sec := States.OR.Code.T706.«s706.578»
noncomputable abbrev x12 : Sec := States.OR.Code.T706.«s706.580»
noncomputable abbrev x13 : Sec := States.OR.Code.T706.«s706.600»
noncomputable abbrev x14 : Sec := States.OR.Code.T706.«s706.610»
noncomputable abbrev x15 : Sec := States.OR.Code.T706.«s706.620»
noncomputable abbrev x16 : Sec := States.OR.Code.T706.«s706.630»
noncomputable abbrev x17 : Sec := States.OR.Code.T706.«s706.650»
noncomputable abbrev x18 : Sec := States.OR.Code.T706.«s706.655»
noncomputable abbrev x19 : Sec := States.OR.Code.T706.«s706.690»
noncomputable abbrev x20 : Sec := States.OR.Code.T706.«s706.700»
noncomputable abbrev x21 : Sec := States.OR.Code.T706.«s706.710»
noncomputable abbrev x22 : Sec := States.OR.Code.T706.«s706.720»
noncomputable abbrev x23 : Sec := States.OR.Code.T706.«s706.723»
noncomputable abbrev x24 : Sec := States.OR.Code.T706.«s706.725»
noncomputable abbrev x25 : Sec := States.OR.Code.T706.«s706.730»
noncomputable abbrev x26 : Sec := States.OR.Code.T706.«s706.775»
noncomputable abbrev x27 : Sec := States.OR.Code.T706.«s706.780»
noncomputable abbrev x28 : Sec := States.OR.Code.T706.«s706.785»
noncomputable abbrev x29 : Sec := States.OR.Code.T706.«s706.790»
noncomputable abbrev x30 : Sec := States.OR.Code.T706.«s706.795»
noncomputable abbrev x31 : Sec := States.OR.Code.T706.«s706.815»
noncomputable abbrev x32 : Sec := States.OR.Code.T706.«s706.980»
noncomputable abbrev x33 : Sec := States.OR.Code.T706.«s706.990»

noncomputable def c_s706_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.definition, "access area", "paved walkway within 50 feet of ATM", [], [], "", "within 50 feet", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.definition, "access area", "does not include public sidewalks or roads", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 3⟩, [], true⟩,
    ⟨⟨x0, "2/a", some 4⟩, [⟨.definition, "access device", "access device defined under Regulation E", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b", some 5⟩, [⟨.definition, "access device", "key or mechanism accessing night deposit facility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 6⟩, [], true⟩,
    ⟨⟨x0, "3/a", some 7⟩, [⟨.definition, "acquisition transaction", "sale of substantially all bank assets outside ordinary course", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/b", some 8⟩, [⟨.definition, "acquisition transaction", "transfer and assumption of substantially all bank liabilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/a", some 10⟩, [], true⟩,
    ⟨⟨x0, "4/a/A", some 11⟩, [⟨.definition, "automated teller machine or ATM", "electronic device accepting cash or initiating customer transactions", [], [], "", "", "in this state", [], ""⟩], true⟩,
    ⟨⟨x0, "4/a/B", some 12⟩, [⟨.definition, "automated teller machine or ATM", "electronic device unstaffed except for installation or maintenance", [], [], "", "", "in this state", [], ""⟩], true⟩,
    ⟨⟨x0, "4/b", some 13⟩, [⟨.definition, "automated teller machine or ATM", "does not include solely check-guarantee or person-to-person devices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 14⟩, [⟨.definition, "Bank Act", "ORS chapters 706 to 716", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/a", some 16⟩, [⟨.definition, "banking business or business of banking", "regular business of receiving deposits of money", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/b", some 17⟩, [], true⟩,
    ⟨⟨x0, "6/b/A", some 18⟩, [⟨.definition, "banking business or business of banking", "does not include money deposited in escrow or agency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/b/B", some 19⟩, [⟨.definition, "banking business or business of banking", "does not include credit union business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/b/C", some 20⟩, [⟨.definition, "banking business or business of banking", "does not include deposits for purchasing or leasing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/b/D", some 21⟩, [⟨.definition, "banking business or business of banking", "does not include accepting deposits via ATM or night deposit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 22⟩, [⟨.definition, "banking day", "meaning given term in ORS 708A.650", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8", some 23⟩, [], true⟩,
    ⟨⟨x0, "8/a", some 24⟩, [⟨.definition, "branch", "place where bank engages in banking business", [], ["principal place of business or ATM"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8/b", some 25⟩, [⟨.definition, "branch", "place where trust company transacts trust business", [], ["principal place of business or ATM"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "9", some 26⟩, [⟨.definition, "candlefoot power", "light intensity at 36 inches above ground", [], [], "", "36 inches high, 5 feet front", "", [], ""⟩], true⟩,
    ⟨⟨x0, "10", some 27⟩, [⟨.definition, "capital debentures", "unsecured obligations subordinate to depositors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "11/a", some 29⟩, [], true⟩,
    ⟨⟨x0, "11/a/A", some 30⟩, [⟨.definition, "defined parking area", "parking open to customers contiguous to access area", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "11/a/B", some 31⟩, [⟨.definition, "defined parking area", "parking regularly used during hours of darkness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "11/a/C", some 32⟩, [⟨.definition, "defined parking area", "parking owned or leased by ATM operator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "11/a/D", some 33⟩, [⟨.definition, "defined parking area", "single level designated most directly accessible", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "11/b", some 34⟩, [], true⟩,
    ⟨⟨x0, "11/b/A", some 35⟩, [⟨.definition, "defined parking area", "does not include parking not regularly used at night", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "11/b/B", some 36⟩, [⟨.definition, "defined parking area", "does not include parking closed or signed closed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "12", some 37⟩, [⟨.definition, "Department", "Department of Consumer and Business Services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "13", some 38⟩, [⟨.definition, "Director", "Director of Department of Consumer and Business Services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "14", some 39⟩, [⟨.definition, "document of title", "document of title defined in ORS 71.2010", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15", some 40⟩, [⟨.definition, "Federal Reserve Act", "Act of Congress approved December 23, 1913", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "16", some 41⟩, [⟨.definition, "Federal Reserve Bank", "Federal Reserve Bank organized under Federal Reserve Act", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "17", some 42⟩, [⟨.definition, "Federal Reserve Board", "Federal Reserve Board described in Federal Reserve Act", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "18", some 43⟩, [], true⟩,
    ⟨⟨x0, "18/a", some 44⟩, [⟨.definition, "home state", "state of incorporation for state bank", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "18/b", some 45⟩, [⟨.definition, "home state", "state of main office for federal bank", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "18/c", some 46⟩, [⟨.definition, "home state", "elected state for extranational institution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "18/d", some 47⟩, [⟨.definition, "home state", "state of largest deposits for holding company", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "19", some 48⟩, [⟨.definition, "hours of darkness", "period between 30 minutes after sunset and sunrise", [], [], "", "30 minutes after/before", "", [], ""⟩], true⟩,
    ⟨⟨x0, "20", some 49⟩, [⟨.definition, "loan production office", "location providing loan services without banking business", [], [], "", "", "in this state", [], ""⟩], true⟩,
    ⟨⟨x0, "21", some 50⟩, [⟨.definition, "night deposit facility", "receptacle provided for delivering cash or checks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "22", some 51⟩, [], true⟩,
    ⟨⟨x0, "22/a", some 52⟩, [⟨.definition, "obligations", "includes direct liability of discounted paper maker", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "22/b", some 53⟩, [⟨.definition, "obligations", "includes liability of drawer, indorser or assignor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "22/c", some 54⟩, [⟨.definition, "obligations", "includes obligations of copartnership or association members", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "22/d", some 55⟩, [⟨.definition, "obligations", "includes obligations of 50 percent owned subsidiaries", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "22/e", some 56⟩, [⟨.definition, "obligations", "includes liability of lessee under lease", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "23", some 57⟩, [⟨.definition, "officer", "specified executive or designated individual under ORS 707.700", [], [], "", "", "of banking institution", [], ""⟩], true⟩,
    ⟨⟨x0, "24", some 58⟩, [⟨.definition, "operator", "entity or person operating ATM or night deposit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "25", some 59⟩, [⟨.definition, "outside director", "board member not employed by banking institution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "26", some 60⟩, [⟨.definition, "paid-in capital", "aggregate amount received from stock or retained earnings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "27", some 61⟩, [⟨.definition, "person", "individual, corporation, LLC, partnership or unincorporated organization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "28", some 62⟩, [⟨.definition, "stockholders’ equity", "aggregate paid-in capital and retained earnings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "29", some 63⟩, [⟨.definition, "trust business", "acting as trustee of trust", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 10, some 11, some 12, some 13, some 14, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56, some 57, some 58, some 59, some 60, some 61, some 62, some 63]⟩

noncomputable def c_s706_008 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], true⟩,
    ⟨⟨x1, "1", some 0⟩, [⟨.definition, "bank", "FDIC-insured deposit-accepting company", [], ["extranational institution"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.definition, "bank holding company", "bank holding company under federal Act", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.definition, "bank service corporation", "entity organized under ORS 708A.145 owned by banks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 3⟩, [⟨.definition, "banking institution", "Oregon commercial bank, trust company or savings bank", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 4⟩, [⟨.definition, "company", "company under federal Bank Holding Company Act", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6", some 5⟩, [⟨.definition, "extranational institution", "foreign entity engaging directly in banking business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "7", some 6⟩, [⟨.definition, "federal bank", "national bank or federally organized bank", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "8", some 7⟩, [⟨.definition, "financial holding company", "company engaging in Gramm-Leach-Bliley section 103 activities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "9", some 8⟩, [⟨.definition, "financial institution", "insured institution, extranational institution or credit union", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "10", some 9⟩, [⟨.definition, "institution", "Oregon commercial bank or Oregon trust company", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "11", some 10⟩, [⟨.definition, "insured institution", "company whose deposits are insured under FDIC Act", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "12", some 11⟩, [⟨.definition, "national bank", "bank organized under National Bank Act", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "13", some 12⟩, [], true⟩,
    ⟨⟨x1, "13/a", some 13⟩, [⟨.definition, "non-Oregon institution", "out-of-state state bank engaging in Oregon banking", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "13/b", some 14⟩, [⟨.definition, "non-Oregon institution", "out-of-state trust company transacting Oregon business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "13/c", some 15⟩, [⟨.definition, "non-Oregon institution", "extranational institution engaging in Oregon banking", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "14", some 16⟩, [⟨.definition, "nonstock bank", "bank that does not issue capital stock", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "15", some 17⟩, [⟨.definition, "Oregon bank", "Oregon stock bank or Oregon nonstock bank", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "16", some 18⟩, [⟨.definition, "Oregon commercial bank", "Oregon stock bank chartered not as savings bank", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "17", some 19⟩, [⟨.definition, "Oregon nonstock bank", "nonstock bank whose home state is Oregon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "18", some 20⟩, [], true⟩,
    ⟨⟨x1, "18/a", some 21⟩, [⟨.definition, "Oregon operating institution", "bank engaging in banking business in Oregon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "18/b", some 22⟩, [⟨.definition, "Oregon operating institution", "extranational institution engaging in Oregon banking", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "18/c", some 23⟩, [⟨.definition, "Oregon operating institution", "trust company transacting trust business in Oregon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "19", some 24⟩, [⟨.definition, "Oregon savings bank or savings bank", "Oregon stock or nonstock savings bank", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "20", some 25⟩, [⟨.definition, "Oregon stock bank", "stock bank whose home state is Oregon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "21", some 26⟩, [⟨.definition, "Oregon stock savings bank", "Oregon stock bank chartered or converted as such", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "22", some 27⟩, [⟨.definition, "Oregon trust company", "trust company organized under ORS chapter 707", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "23", some 28⟩, [⟨.definition, "out-of-state bank", "out-of-state state bank or federal bank", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "24", some 29⟩, [⟨.definition, "out-of-state bank holding company", "non-Oregon bank holding company without in-state stock bank", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "25", some 30⟩, [⟨.definition, "out-of-state federal bank", "federal bank whose home state is not Oregon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "26", some 31⟩, [⟨.definition, "out-of-state financial holding company", "non-Oregon financial holding company without in-state stock bank", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "27", some 32⟩, [⟨.definition, "out-of-state state bank", "state bank whose home state is not Oregon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "28", some 33⟩, [⟨.definition, "out-of-state trust company", "trust company organized under laws of another state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "29", some 34⟩, [⟨.definition, "state bank", "bank organized under laws of state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "30", some 35⟩, [⟨.definition, "stock bank", "bank that issues capital stock", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "31/a", some 37⟩, [⟨.definition, "trust company", "company authorized under ORS chapter 709", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "31/b", some 38⟩, [⟨.definition, "trust company", "does not include court-appointed bankruptcy trustee", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 37, some 38]⟩

noncomputable def c_s706_015 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.effect, "federal references", "refer to statutes in effect January 1, 2015", [], ["otherwise provided in Bank Act"], "", "", "", [], ""⟩,
        ⟨.power, "Director of DCBS", "construe federal references to later effective dates", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s706_500 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.effect, "each banking institution", "subject to inspection of Director", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director", "examine condition, resources and compliance of institution", [], ["subsections (3) and (5)"], "not more than 24 months apart", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.power, "Director", "examine in-state non-Oregon institution branch", [], [], "", "", "in this state", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.power, "Director", "participate in FDIC or Federal Reserve program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 3⟩, [⟨.power, "Director", "examine banking institution at any other time", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 4⟩, [⟨.power, "Director", "accept federal examination or report in lieu", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s706_515 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.power, "Director", "enter into agreements with supervisory agencies or FinCEN", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Director", "accept agency report in lieu of examination", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "supervisory agreement", "may resolve conflicts and specify coordination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.power, "Director", "contract with concurrent bank supervisory agency for examiners", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "interagency examiner contract", "exempt from ORS chapters 279A and 279B", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "interagency examiner contract", "may resolve conflicts and specify coordination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.power, "Director", "enter into joint examinations or joint enforcement actions", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Director", "conduct independent examination or enforcement action at any time", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/a", some 3⟩, [⟨.duty, "Director", "recognize home authority over corporate governance matters", [], [], "", "", "examinations involving non-Oregon institutions", [], ""⟩], true⟩,
    ⟨⟨x4, "3/b", some 4⟩, [⟨.duty, "Director", "recognize home responsibility over safety and soundness", [], [], "", "", "examinations involving non-Oregon institutions", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 5⟩, [⟨.power, "Director", "share non-Oregon institution fees with supervisory agencies", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s706_520 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.power, "Director", "examine affairs of institution upon written request", ["requested by board or majority stockholders"], [], "", "", "", [], ""⟩,
        ⟨.duty, "banking institution or stock savings bank", "pay actual costs of examination under ORS 706.544", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s706_530 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "each banking institution and non-Oregon institution", "pay annual fee set by director schedule", [], [], "by date set in rule", "", "", [], ""⟩,
        ⟨.power, "Director", "adopt fee schedule by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [], true⟩,
    ⟨⟨x6, "2/a", some 2⟩, [⟨.duty, "Director", "consider available moneys when setting fee schedule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b", some 3⟩, [⟨.duty, "Director", "consider anticipated costs when setting fee schedule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/c", some 4⟩, [⟨.duty, "Director", "consider emergency fund needs when setting fee schedule", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s706_544 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.duty, "banking institution or non-Oregon institution", "pay actual costs for special examination or action", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s706_560 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "examiner", "report doubtful securities to Director", ["doubtful securities found during examination"], [], "", "", "", [], ""⟩,
        ⟨.power, "Director", "investigate and appraise securities at institution's expense", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.power, "Director", "audit affairs of banking institution or non-Oregon institution", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "banking institution or non-Oregon institution", "reimburse department for all audit costs", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s706_570 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "banking institution engaging in banking", "keep books and accounts enabling ascertainment of condition", [], [], "", "", "in this state", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.power, "Director", "require officer to open and keep prescribed books", ["institution fails to keep adequate books"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.duty, "Director", "send written notice of intent to penalize", ["institution fails to keep prescribed books"], [], "", "", "", [], ""⟩,
        ⟨.penalty, "banking institution", "penalty of $1,000 per day", ["institution fails after receiving notice"], [], "", "$1,000 per day", "", [], ""⟩,
        ⟨.duty, "banking institution", "pay penalty upon notice and demand", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Attorney General", "bring action to recover penalty", ["institution delays or refuses payment"], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Director", "deposit collected penalties into Consumer and Business Services Fund", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s706_575 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.effect, "Director's certificate attached to copy", "conclusive evidence original document is on file", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.effect, "certified copies and certificates", "prima facie evidence of stated facts", [], [], "", "", "in all courts and public offices", [], ""⟩,
        ⟨.effect, "Director's certificate of presence or absence", "prima facie evidence of existence of facts", [], [], "", "", "in all courts and public offices", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s706_578 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "insured or extranational institution", "file notice and pay $100 fee", [], [], "within 30 days of establishing LPO", "$100", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [⟨.duty, "insured or extranational institution", "include institution name and main office address", [], [], "", "", "in notice", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [⟨.duty, "insured or extranational institution", "include name and address of LPO", [], [], "", "", "in notice", [], ""⟩], true⟩,
    ⟨⟨x11, "1/c", some 3⟩, [⟨.duty, "insured or extranational institution", "include responsible LPO officer name and address", [], [], "", "", "in notice", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 4⟩, [⟨.duty, "insured or extranational institution", "file notice for each established LPO", [], [], "", "", "in this state", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 5⟩, [⟨.duty, "insured or extranational institution", "amend notice upon material change", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "insured or extranational institution", "amendment not subject to fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 6⟩, [⟨.duty, "insured or extranational institution", "notify director upon closing LPO", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "insured or extranational institution", "closure notice not subject to fee", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s706_580 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.power, "director", "take action described in subsection (2)", ["institution engages in specified conduct"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x12, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x12, "2", some 4⟩, [], true⟩,
    ⟨⟨x12, "2/a", some 5⟩, [⟨.power, "director", "notify appropriate bank supervisory agency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/b", some 6⟩, [⟨.power, "director", "provide statement of charges to institution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/c", some 7⟩, [⟨.power, "director", "notify institution of hearing date and place", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/d", some 8⟩, [⟨.power, "director", "conduct hearing and make findings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 9⟩, [], true⟩,
    ⟨⟨x12, "3/a", some 10⟩, [], true⟩,
    ⟨⟨x12, "3/a/A", some 11⟩, [⟨.power, "director", "direct discontinuance of practices by written order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/a/B", some 12⟩, [⟨.power, "director", "direct affirmative action to correct condition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/b", some 13⟩, [⟨.power, "director", "apply for and obtain judicial injunction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/c", some 14⟩, [⟨.power, "director", "publish notice of order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/d", some 15⟩, [⟨.power, "director", "suspend or revoke non-Oregon institution branch authority", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s706_600 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.power, "director", "take actions to protect creditors and depositors", ["any specified condition occurs"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x13, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x13, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x13, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x13, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x13, "1/f", some 6⟩, [], true⟩,
    ⟨⟨x13, "2", some 7⟩, [], true⟩,
    ⟨⟨x13, "2/a", some 8⟩, [⟨.power, "director", "take possession and control of banking institution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b", some 9⟩, [⟨.power, "director", "enter banking institution to monitor order implementation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/c", some 10⟩, [⟨.power, "director", "direct sale of assets and assumption liabilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/d", some 11⟩, [⟨.power, "director", "direct conversion, reorganization or consolidation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/e", some 12⟩, [⟨.power, "director", "direct merger of banking institution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/f", some 13⟩, [⟨.power, "director", "direct sale of banking institution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/g", some 14⟩, [⟨.power, "director", "direct development and implementation of acquisition plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/h", some 15⟩, [⟨.power, "director", "take action facilitating sale, merger or reorganization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 16⟩, [], true⟩,
    ⟨⟨x13, "3/a", some 17⟩, [⟨.power, "director", "take possession and control of property", [], [], "", "", "in this state", [], ""⟩], true⟩,
    ⟨⟨x13, "3/b", some 18⟩, [⟨.power, "director", "enter branches or offices to monitor order", [], [], "", "", "in this state", [], ""⟩], true⟩,
    ⟨⟨x13, "3/c", some 19⟩, [⟨.power, "director", "take action under supervisory agency agreements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 20⟩, [⟨.duty, "institution", "pay actual costs to director", [], [], "", "", "Consumer and Business Services Fund", [], ""⟩,
        ⟨.appropriation, "Consumer and Business Services Fund", "costs deposited not subject to budget limitation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 21⟩, [⟨.effect, "subsections (2)(c) to (h)", "available only if immediate danger insolvency", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s706_610 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.duty, "examiner", "report insolvency or unsafe condition in writing", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s706_620 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.duty, "director", "keep proper books of Bank Act acts", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s706_630 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "director", "require Oregon operating institutions submit condition report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x16, "2/a/A", some 3⟩, [⟨.duty, "Oregon operating institution", "show combined assets and liabilities in report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/a/B", some 4⟩, [⟨.duty, "Oregon operating institution", "include sworn officer statement and two attestations", [], [], "", "at least 2 directors", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/b", some 5⟩, [⟨.duty, "Oregon operating institution", "transmit report within federal regulation time", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 6⟩, [⟨.power, "director", "require additional reports of condition", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon operating institution", "meet subsection (2) requirements for additional reports", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 7⟩, [⟨.exemption, "nonbanking trust companies", "exempt from regular condition reports", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "nonbanking trust companies", "submit reports required by director", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s706_650 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.penalty, "defaulting institution", "$250 penalty per day of default", [], [], "", "$250 per day", "", [], ""⟩,
        ⟨.duty, "defaulting institution", "pay penalty after receiving notice or demand", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "director", "proceed to collect unpaid penalty", [], [], "", "", "", [], ""⟩,
        ⟨.power, "director", "waive penalty if default unavoidable", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s706_655 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.duty, "banking institution", "submit quarterly credit extension records to director", [], [], "each calendar quarter", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.power, "director", "require filing records more often than quarterly", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [⟨.duty, "director", "adopt rules governing credit extension records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/a", some 5⟩, [], true⟩,
    ⟨⟨x18, "3/b", some 8⟩, [], true⟩],
    [some 0, some 1, some 2, some 5, some 8]⟩

noncomputable def c_s706_690 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.duty, "director", "notify institution to report proposed stock transfers", ["stock transfer would jeopardize depositors"], [], "", "", "", [], ""⟩,
        ⟨.duty, "transfer officer", "report proposed stock transfer to director", ["notice issued by director"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "transfer agent", "transfer stock without written consent of director", ["notice issued by director"], [], "", "", "", [], ""⟩,
        ⟨.duty, "director", "notify institution of decision", [], [], "within 30 days after report", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.duty, "director, officer, agent, or party", "notify director immediately of controlling interest transfer", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "controlling interest transfer", "ineffective until notice received and director approves", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x19, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x19, "3", some 4⟩, [⟨.definition, "controlling interest", "ownership or voting power of 25 percent", [], ["fiduciary capacity", "debt collection within two years"], "", "25 percent", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/a", some 5⟩, [⟨.exemption, "controlling interest", "stock held in fiduciary capacity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/b", some 6⟩, [⟨.exemption, "controlling interest", "stock acquired in ordinary course for debt", [], [], "", "", "", [], ""⟩,
        ⟨.power, "director", "extend two-year period to dispose of stock", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 7⟩, [⟨.duty, "director", "approve or disapprove transfer under statutory standards", [], [], "", "", "", [], ""⟩,
        ⟨.power, "director", "disapprove transfer under ORS 707.145 reasons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "5", some 8⟩, [⟨.effect, "ORS chapter 715", "applies in lieu of subsections (2)-(4)", ["acquirer is or becomes holding company"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s706_700 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.duty, "retiring or resigning officer", "give 30 days prior written notice", [], [], "30 days prior", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s706_710 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.power, "director", "waive notices or shorten effective date period", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s706_720 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.duty, "director", "receive and file Bank Act reports", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.right, "public", "inspect department records under Bank Act", [], ["confidential interest", "statutory exemption"], "", "", "", [], ""⟩,
        ⟨.effect, "confidentiality determination", "subject to public records review", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [⟨.exemption, "specified department records", "exempt from disclosure and treated confidential", [], ["subsections (4) and (5)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/a", some 3⟩, [], true⟩,
    ⟨⟨x22, "3/b", some 4⟩, [], true⟩,
    ⟨⟨x22, "3/c", some 5⟩, [], true⟩,
    ⟨⟨x22, "3/d", some 6⟩, [], true⟩,
    ⟨⟨x22, "3/e", some 7⟩, [], true⟩,
    ⟨⟨x22, "3/f", some 8⟩, [], true⟩,
    ⟨⟨x22, "3/g", some 9⟩, [], true⟩,
    ⟨⟨x22, "4", some 10⟩, [⟨.power, "director", "disclose specified records of liquidated institutions", [], ["proprietary or financial affairs info"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4/a", some 11⟩, [], true⟩,
    ⟨⟨x22, "4/b", some 12⟩, [], true⟩,
    ⟨⟨x22, "4/c", some 13⟩, [], true⟩,
    ⟨⟨x22, "4/d", some 14⟩, [], true⟩,
    ⟨⟨x22, "5", some 15⟩, [⟨.power, "civil or criminal court", "order examination and production of exempt records", ["essential for claim or defense"], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "view exempt records in camera", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "6", some 16⟩, [⟨.right, "public", "inspect civil penalty after 20 days", [], [], "after 20th day", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "7", some 17⟩, [⟨.permission, "director", "furnish condition records to specified entities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "7/a", some 18⟩, [], true⟩,
    ⟨⟨x22, "7/b", some 19⟩, [], true⟩,
    ⟨⟨x22, "7/c", some 20⟩, [], true⟩,
    ⟨⟨x22, "7/d", some 21⟩, [], true⟩,
    ⟨⟨x22, "7/e", some 22⟩, [], true⟩,
    ⟨⟨x22, "7/f", some 23⟩, [], true⟩,
    ⟨⟨x22, "7/g", some 24⟩, [], true⟩,
    ⟨⟨x22, "8", some 25⟩, [⟨.duty, "director", "prescribe and furnish report forms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "9", some 26⟩, [⟨.duty, "director", "separate exempt material and disclose nonexempt material", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26]⟩

noncomputable def c_s706_723 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], true⟩,
    ⟨⟨x23, "1/a", some 1⟩, [⟨.effect, "ORS 706.720(3) records and compliance documents", "confidential and not discoverable or admissible", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b", some 2⟩, [⟨.effect, "delivered records and compliance review documents", "remain confidential and not discoverable or admissible", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/c", some 3⟩, [⟨.prohibition, "compliance review committee participant", "testify in civil action on review", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/c/A", some 4⟩, [], true⟩,
    ⟨⟨x23, "1/c/B", some 5⟩, [], true⟩,
    ⟨⟨x23, "2", some 6⟩, [⟨.effect, "other documents", "not limited in discovery or admissibility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 7⟩, [⟨.duty, "court", "determine confidentiality claim after in camera review", ["upon motion by any party"], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "ensure disclosure of only nonconfidential materials", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 8⟩, [⟨.effect, "section provisions", "do not affect claims of legal privilege", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5", some 9⟩, [], true⟩,
    ⟨⟨x23, "5/a", some 10⟩, [⟨.definition, "Compliance review committee", "assignee testing, reviewing, or evaluating compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5/a/A", some 11⟩, [], true⟩,
    ⟨⟨x23, "5/a/B", some 12⟩, [], true⟩,
    ⟨⟨x23, "5/a/C", some 13⟩, [], true⟩,
    ⟨⟨x23, "5/a/D", some 14⟩, [], true⟩,
    ⟨⟨x23, "5/b", some 15⟩, [⟨.definition, "Compliance review document", "document prepared for or created by committee", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s706_725 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [], true⟩,
    ⟨⟨x24, "1", some 0⟩, [⟨.prohibition, "officer, director, stockholder, employee", "make false statement or book entry", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.prohibition, "officer, director, stockholder, employee", "exhibit false papers with intent to deceive", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [⟨.prohibition, "officer, director, stockholder, employee", "publish false report or false minutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "4", some 3⟩, [⟨.prohibition, "officer, director, stockholder, employee", "make improper entry to deceive or conceal", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s706_730 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.effect, "depositor or debtor information", "confidential under ORS 705.137", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "director or Department employee", "knowingly disclose depositor or debtor info", [], ["required under ORS 706.720(5)", "necessary for official duty"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.exemption, "director or Department employee", "disclosure of liquidated banking institution's reports", ["disclosure otherwise allowed under ORS 706.720"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s706_775 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.power, "director", "subpoena witnesses, take evidence, compel production", [], [], "", "", "investigation or proceeding under Bank Act", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.duty, "circuit court judge", "compel obedience by contempt proceedings", ["application of director"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [⟨.right, "witness appearing under subpoena", "receive witness fees and mileage under ORS 44.415", [], ["witness not subpoenaed by director"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4", some 3⟩, [⟨.power, "director", "cause depositions of witnesses to be taken", [], [], "", "", "any investigation", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s706_780 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.duty, "director", "give violation information to law enforcement", ["reason to believe criminal violation occurred"], ["institution reported under ORS 707.735"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s706_785 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.duty, "Attorney General", "conduct all actions begun by director", [], [], "", "", "under Bank Act", [], ""⟩,
        ⟨.power, "Attorney General", "require assistance of district attorney", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s706_790 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.power, "director", "adopt rules to carry out Bank Act", [], [], "", "", "ORS chapter 183", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.duty, "director", "submit copy of rule to institutions", [], [], "before adopting rule", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s706_795 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.power, "director", "make rules authorizing financial institution powers", ["public convenience", "fair competition"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1", some 0⟩, [], true⟩,
    ⟨⟨x30, "2", some 1⟩, [], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s706_815 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.permission, "director", "deposit or withdraw moneys from single account", [], [], "", "", "relating to supervision of institutions", [], ""⟩,
        ⟨.exemption, "director", "no separate account needed for banks or trusts", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s706_980 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.penalty, "violator of Bank Act, rule, order", "civil penalty up to $2,000 per offense", [], [], "", "max $10,000 aggregate per 3 months", "", [], ""⟩,
        ⟨.penalty, "individual violator", "civil penalty up to $1,000 per offense", [], [], "", "max $5,000 aggregate per 3 months", "", [], ""⟩,
        ⟨.effect, "each violation", "is a separate offense", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [⟨.penalty, "violator of ORS 706.610 and 706.725", "civil penalty up to $5,000", [], [], "", "max $5,000", "", [], ""⟩,
        ⟨.penalty, "violator of ORS 706.610", "forfeit office", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3", some 2⟩, [⟨.penalty, "violator of ORS 706.730", "civil penalty up to $1,000 and forfeit office", [], [], "", "max $1,000", "", [], ""⟩], true⟩,
    ⟨⟨x32, "4", some 3⟩, [⟨.duty, "violator", "pay forfeited money to State Treasurer", [], [], "", "", "Consumer and Business Services Fund", [], ""⟩], true⟩,
    ⟨⟨x32, "5", some 4⟩, [⟨.penalty, "violator of Bank Act, rule, order", "forfeit penalty equal to transaction profits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "6", some 5⟩, [⟨.procedure, "State of Oregon or director", "recover civil penalty in court or ORS 183.745", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "7", some 6⟩, [⟨.power, "court", "review penalty liability and reasonableness of amount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "8", some 7⟩, [⟨.duty, "assessed director, officer, employee", "forfeit penalty without bank paying", [], ["director provides otherwise"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "9", some 8⟩, [⟨.effect, "provisions of section", "are in addition to other Bank Act provisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "10", some 9⟩, [⟨.duty, "director", "give notice of assessment to supervisory agency", ["assessed against non-Oregon institution personnel"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s706_990 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [⟨.penalty, "violator of ORS 706.725", "Class C felony", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s706_005, c_s706_008, c_s706_015, c_s706_500, c_s706_515, c_s706_520, c_s706_530, c_s706_544, c_s706_560, c_s706_570, c_s706_575, c_s706_578, c_s706_580, c_s706_600, c_s706_610, c_s706_620, c_s706_630, c_s706_650, c_s706_655, c_s706_690, c_s706_700, c_s706_710, c_s706_720, c_s706_723, c_s706_725, c_s706_730, c_s706_775, c_s706_780, c_s706_785, c_s706_790, c_s706_795, c_s706_815, c_s706_980, c_s706_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s706_005, c_s706_008, c_s706_015, c_s706_500, c_s706_515, c_s706_520, c_s706_530, c_s706_544, c_s706_560, c_s706_570, c_s706_575, c_s706_578, c_s706_580, c_s706_600, c_s706_610, c_s706_620, c_s706_630, c_s706_650, c_s706_655, c_s706_690, c_s706_700, c_s706_710, c_s706_720, c_s706_723, c_s706_725, c_s706_730, c_s706_775, c_s706_780, c_s706_785, c_s706_790, c_s706_795, c_s706_815, c_s706_980, c_s706_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T706.N0
