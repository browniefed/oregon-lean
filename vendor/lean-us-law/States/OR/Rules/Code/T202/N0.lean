import UsLaw.Kernel.Norm
import States.OR.Code.T202.S0

namespace States.OR.Rules.Code.T202.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T202.«s202.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T202.«s202.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T202.«s202.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T202.«s202.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T202.«s202.050»
noncomputable abbrev x5 : Sec := States.OR.Code.T202.«s202.060»
noncomputable abbrev x6 : Sec := States.OR.Code.T202.«s202.070»
noncomputable abbrev x7 : Sec := States.OR.Code.T202.«s202.080»
noncomputable abbrev x8 : Sec := States.OR.Code.T202.«s202.090»
noncomputable abbrev x9 : Sec := States.OR.Code.T202.«s202.100»
noncomputable abbrev x10 : Sec := States.OR.Code.T202.«s202.110»
noncomputable abbrev x11 : Sec := States.OR.Code.T202.«s202.120»
noncomputable abbrev x12 : Sec := States.OR.Code.T202.«s202.130»
noncomputable abbrev x13 : Sec := States.OR.Code.T202.«s202.140»
noncomputable abbrev x14 : Sec := States.OR.Code.T202.«s202.150»
noncomputable abbrev x15 : Sec := States.OR.Code.T202.«s202.160»
noncomputable abbrev x16 : Sec := States.OR.Code.T202.«s202.170»
noncomputable abbrev x17 : Sec := States.OR.Code.T202.«s202.180»
noncomputable abbrev x18 : Sec := States.OR.Code.T202.«s202.190»
noncomputable abbrev x19 : Sec := States.OR.Code.T202.«s202.200»
noncomputable abbrev x20 : Sec := States.OR.Code.T202.«s202.210»
noncomputable abbrev x21 : Sec := States.OR.Code.T202.«s202.220»
noncomputable abbrev x22 : Sec := States.OR.Code.T202.«s202.230»
noncomputable abbrev x23 : Sec := States.OR.Code.T202.«s202.240»
noncomputable abbrev x24 : Sec := States.OR.Code.T202.«s202.250»
noncomputable abbrev x25 : Sec := States.OR.Code.T202.«s202.260»
noncomputable abbrev x26 : Sec := States.OR.Code.T202.«s202.270»
noncomputable abbrev x27 : Sec := States.OR.Code.T202.«s202.280»
noncomputable abbrev x28 : Sec := States.OR.Code.T202.«s202.290»
noncomputable abbrev x29 : Sec := States.OR.Code.T202.«s202.310»
noncomputable abbrev x30 : Sec := States.OR.Code.T202.«s202.320»

noncomputable def c_s202_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.definition, "county court", "includes board of county commissioners", [], ["context requires otherwise"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s202_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.procedure, "electors", "petition county courts for new county or boundary changes", [], [], "", "majority or 40 percent", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s202_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.duty, "county court", "call election on forming new county", ["constitutional requirements met", "petition filed"], [], "ORS 203.085 date", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.duty, "county court", "call election on eliminating existing county", ["constitutional requirements met", "petition filed"], [], "ORS 203.085 date", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c", some 3⟩, [⟨.duty, "county court", "call election on changing boundaries without new county", ["constitutional requirements met", "petition filed"], [], "ORS 203.085 date", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 4⟩, [⟨.procedure, "county court", "conduct election under ORS chapters 246-260", [], ["ORS 202.050 and 202.060"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 5⟩, [⟨.procedure, "county court", "prepare ballot title under ORS 250.185", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s202_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "county courts", "appoint two commissioners each to arrange terms", ["petition changes boundaries without eliminating county"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.power, "Governor", "appoint additional commissioners to draft terms", ["no agreement within 30 days", "county court requests"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.permission, "majority of commissioners", "report plan for division to county courts", [], [], "within 60 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 3⟩, [⟨.effect, "approved division plan", "becomes binding compact among counties", ["reported within time", "approved by vote"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s202_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.duty, "county clerk", "certify election vote summary to Secretary of State", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "certify boundaries and territorial contents to Secretary", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s202_060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "Governor", "issue proclamation declaring new county created", ["majority of registered electors vote in favor"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "Governor", "issue proclamation declaring change in county boundaries", ["majority of electors of each county vote in favor"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.duty, "Governor", "declare in proclamation what counties were eliminated", ["county eliminated pursuant to boundary change"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s202_070 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.effect, "new county", "becomes county for all civil and military purposes", ["election established new county"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.effect, "county boundaries", "change to conform to certified description", ["election changed boundaries"], [], "", "", "", [], ""⟩,
        ⟨.effect, "eliminated county", "ceases to function except auditing claims and safekeeping property", ["boundary change eliminated county"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.effect, "boundary change", "takes effect; transferred territory becomes part of county", ["election changed boundaries"], [], "within 30 days after proclamation", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s202_080 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "county", "conform new or changed boundaries to legal subdivisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.duty, "county", "file boundary change with assessor and Revenue Department", [], [], "", "", "for ad valorem taxation purposes", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s202_090 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.effect, "official refusal or neglect", "does not affect election validity", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s202_100 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "Governor", "appoint three electors as judge and commissioners", [], [], "within 30 days of proclamation", "3 electors", "", [], ""⟩,
        ⟨.effect, "new county", "has legal existence as county", ["appointees accept and qualify"], [], "", "", "", [], ""⟩,
        ⟨.effect, "appointees", "serve until successor term begins", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.procedure, "electorate", "elect successors to appointed officers", [], [], "next practicable general election", "", "", [], ""⟩,
        ⟨.effect, "highest-vote candidate", "elected county judge", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "highest-vote candidate", "elected to six-year term", ["office has judicial functions"], [], "", "6 years", "", [], ""⟩,
        ⟨.effect, "highest-vote candidate", "elected to four-year term", ["office has no judicial functions"], [], "", "4 years", "", [], ""⟩,
        ⟨.effect, "second highest-vote candidate", "elected commissioner to four-year term", [], [], "", "4 years", "", [], ""⟩,
        ⟨.effect, "third highest-vote candidate", "elected commissioner to two-year term", [], [], "", "2 years", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.procedure, "successors", "take office first Monday in January", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 3⟩, [⟨.procedure, "electorate", "elect successor to fill expiring term", [], [], "each following general election", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s202_110 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "county court", "appoint sheriff, clerk, assessor, treasurer, surveyor", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "appointed officer", "be elector and qualify before serving", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "appointed officers except surveyor", "serve until successor term begins", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "appointed surveyor", "serves term specified in ORS 204.010", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.procedure, "electorate", "elect successors to appointed officers except surveyor", [], [], "next practicable general election", "", "", [], ""⟩,
        ⟨.procedure, "successors", "take office first Monday in January", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.effect, "justices and constables", "continue in office for remainder of term", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "justices and constables", "give bonds to new county", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 3⟩, [⟨.procedure, "electorate", "elect successor to fill expiring term", [], [], "each following general election", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s202_120 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.power, "county court", "temporarily fix county seat", [], [], "", "", "", [], ""⟩,
        ⟨.right, "electors", "vote and select county seat", [], [], "first general election thereafter", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.duty, "county court", "proclaim and publish county seat selection", [], [], "immediately after selection", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s202_130 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.duty, "county court", "be governed by general county laws", [], ["specially provided in chapter"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s202_140 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.right, "members of county court", "receive ordinary official compensation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s202_150 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.effect, "public property of original county", "remains property of original county", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "acquiring county", "pay original county value of public building", ["public building in affected territory"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.effect, "property and tax liens", "become property of acquiring county", ["county eliminated by boundary change"], [], "", "", "", [], ""⟩,
        ⟨.effect, "public records and other property", "become property of majority-area acquiring county", ["county eliminated by boundary change"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s202_160 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "county court of new county", "cause records affecting realty to be transcribed", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "new county", "pay cost of transcription", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.duty, "county court of acquiring county", "cause records affecting realty to be transcribed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.right, "authorized transcriber", "free access to original records", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "transcribed records", "have same force as original records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 5⟩, [⟨.duty, "county court of acquiring county", "procure copies of land records", [], [], "within 60 days after Act", "", "", [], ""⟩,
        ⟨.effect, "recorded copies", "become official records admissible in evidence", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 5]⟩

noncomputable def c_s202_170 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "officer of old county", "transfer wholly applicable records and take receipt", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "filed receipt", "sufficient accounting and discharge for officer", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "transferred records", "considered records of new county", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "transferred records", "need not be transcribed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.duty, "officials of eliminated county", "transfer records to majority-area acquiring county", ["county eliminated", "t:immediately"], [], "", "", "", [], ""⟩,
        ⟨.effect, "transferred records", "original records of acquiring county", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s202_180 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], true⟩,
    ⟨⟨x17, "1/a", some 1⟩, [⟨.duty, "county court", "segregate elector registration records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b", some 2⟩, [⟨.duty, "county court", "deliver registration records to county clerk", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/c", some 3⟩, [⟨.duty, "county court", "transfer list of electors and election records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 4⟩, [⟨.duty, "county clerk", "arrange and install received registration records", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "registration records", "constitute registration of listed electors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 5⟩, [⟨.effect, "transferred records", "records of acquiring or new county", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/a", some 7⟩, [⟨.effect, "boundary change", "not effective for election eligibility", ["boundary change occurs within restricted period", "t:until day after restricted period"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/b", some 8⟩, [], true⟩,
    ⟨⟨x17, "4/b/A", some 9⟩, [], true⟩,
    ⟨⟨x17, "4/b/B", some 10⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s202_190 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.duty, "State of Oregon", "pay moneys due new county to treasurer", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State of Oregon", "pay moneys due divided county proportionally", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s202_200 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [], true⟩,
    ⟨⟨x19, "1", some 0⟩, [⟨.duty, "new county", "pay pro rata share of state taxes", ["formed from one county"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.duty, "new county", "pay pro rata share of state taxes", ["formed from multiple counties"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.effect, "state taxes", "adjusted pro rata as from multiple counties", ["boundary change"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s202_210 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.duty, "new county", "assume just proportion of segregated indebtedness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.duty, "acquiring county", "assume just proportion of segregated indebtedness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.duty, "joint county courts", "meet and ascertain outstanding indebtedness", [], [], "third Monday in sixth month", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/a", some 3⟩, [⟨.procedure, "joint county courts", "deduct dues for rents from indebtedness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/b", some 4⟩, [⟨.procedure, "joint county courts", "deduct value of remaining public buildings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/c", some 5⟩, [⟨.procedure, "joint county courts", "deduct certain public funds on hand", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 6⟩, [⟨.effect, "remaining net indebtedness", "basis for settlement payable by county", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "joint courts", "fix amount payable by acquiring county", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5", some 7⟩, [⟨.duty, "county courts", "meet and determine eliminated county indebtedness", ["county eliminated", "t:third Monday of following month"], [], "", "", "", [], ""⟩,
        ⟨.duty, "acquiring counties", "pay proportional indebtedness to majority-area county", ["county eliminated"], [], "", "", "", [], ""⟩,
        ⟨.duty, "majority-area acquiring county", "pay off outstanding indebtedness of eliminated county", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "eliminated territory", "responsible for own net indebtedness via levies", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "eliminated territory", "not liable for indebtedness of acquiring county", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s202_220 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.duty, "county court of original county", "turn over special funds and property", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "recipient county court", "receipt and credit funds to districts", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s202_230 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.duty, "original county", "pay excess public funds to acquiring county", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county courts", "meet and ascertain amount to pay", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.duty, "county court of original county", "issue warrants payable to acquiring county treasurer", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "acquiring county", "credit received amounts to proper funds", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s202_240 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.duty, "acquiring or new county", "pay apportioned indebtedness in warrants", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s202_250 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.effect, "original county revenue authority", "ceases on settlement date for segregated territory", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "prior assessments and levies", "remain valid and payable to acquiring county", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s202_260 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.duty, "county courts", "redistrict county and fill vacancies", [], [], "immediately after segregation", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s202_270 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.duty, "affected counties", "renumber school and road districts consecutively", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s202_280 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.effect, "prior school district bonds", "validity not affected by division or renumbering", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s202_290 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.effect, "new county", "constitutes judicial subdivision of largest source district", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "segregated territory", "belongs to judicial district of acquiring county", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s202_310 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.effect, "action or proceeding", "venue changed to new or acquiring county", ["demanded by party"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "party", "serve demand or file with clerk", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s202_320 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.effect, "processes, writs, bonds, papers", "deemed returnable to acquiring judicial district", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "bonds and obligations", "payable to and recoverable by acquiring county", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court clerk or administrator", "transmit papers and certified copies", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s202_010, c_s202_020, c_s202_030, c_s202_040, c_s202_050, c_s202_060, c_s202_070, c_s202_080, c_s202_090, c_s202_100, c_s202_110, c_s202_120, c_s202_130, c_s202_140, c_s202_150, c_s202_160, c_s202_170, c_s202_180, c_s202_190, c_s202_200, c_s202_210, c_s202_220, c_s202_230, c_s202_240, c_s202_250, c_s202_260, c_s202_270, c_s202_280, c_s202_290, c_s202_310, c_s202_320]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s202_010, c_s202_020, c_s202_030, c_s202_040, c_s202_050, c_s202_060, c_s202_070, c_s202_080, c_s202_090, c_s202_100, c_s202_110, c_s202_120, c_s202_130, c_s202_140, c_s202_150, c_s202_160, c_s202_170, c_s202_180, c_s202_190, c_s202_200, c_s202_210, c_s202_220, c_s202_230, c_s202_240, c_s202_250, c_s202_260, c_s202_270, c_s202_280, c_s202_290, c_s202_310, c_s202_320].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T202.N0
