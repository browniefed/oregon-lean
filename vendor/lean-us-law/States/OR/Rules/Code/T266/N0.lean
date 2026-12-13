import UsLaw.Kernel.Norm
import States.OR.Code.T266.S0

namespace States.OR.Rules.Code.T266.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T266.«s266.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T266.«s266.040»
noncomputable abbrev x2 : Sec := States.OR.Code.T266.«s266.110»
noncomputable abbrev x3 : Sec := States.OR.Code.T266.«s266.310»
noncomputable abbrev x4 : Sec := States.OR.Code.T266.«s266.320»
noncomputable abbrev x5 : Sec := States.OR.Code.T266.«s266.325»
noncomputable abbrev x6 : Sec := States.OR.Code.T266.«s266.330»
noncomputable abbrev x7 : Sec := States.OR.Code.T266.«s266.335»
noncomputable abbrev x8 : Sec := States.OR.Code.T266.«s266.340»
noncomputable abbrev x9 : Sec := States.OR.Code.T266.«s266.370»
noncomputable abbrev x10 : Sec := States.OR.Code.T266.«s266.375»
noncomputable abbrev x11 : Sec := States.OR.Code.T266.«s266.380»
noncomputable abbrev x12 : Sec := States.OR.Code.T266.«s266.385»
noncomputable abbrev x13 : Sec := States.OR.Code.T266.«s266.410»
noncomputable abbrev x14 : Sec := States.OR.Code.T266.«s266.430»
noncomputable abbrev x15 : Sec := States.OR.Code.T266.«s266.440»
noncomputable abbrev x16 : Sec := States.OR.Code.T266.«s266.450»
noncomputable abbrev x17 : Sec := States.OR.Code.T266.«s266.460»
noncomputable abbrev x18 : Sec := States.OR.Code.T266.«s266.480»
noncomputable abbrev x19 : Sec := States.OR.Code.T266.«s266.490»
noncomputable abbrev x20 : Sec := States.OR.Code.T266.«s266.512»
noncomputable abbrev x21 : Sec := States.OR.Code.T266.«s266.514»
noncomputable abbrev x22 : Sec := States.OR.Code.T266.«s266.516»
noncomputable abbrev x23 : Sec := States.OR.Code.T266.«s266.518»
noncomputable abbrev x24 : Sec := States.OR.Code.T266.«s266.530»
noncomputable abbrev x25 : Sec := States.OR.Code.T266.«s266.560»
noncomputable abbrev x26 : Sec := States.OR.Code.T266.«s266.580»
noncomputable abbrev x27 : Sec := States.OR.Code.T266.«s266.590»

noncomputable def c_s266_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "county board", "county court or board of county commissioners", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "county", "county containing district or greater taxable assessed value", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "district", "park and recreation district formed under chapter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "district board", "governing body of district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.definition, "owner", "holder of record title or contract vendee", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s266_040 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.effect, "ORS chapter 255", "governs nomination and election of board members", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.effect, "ORS chapter 255", "governs conduct of all district elections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 3⟩, [⟨.power, "electors of district", "exercise initiative and referendum on district measures", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s266_110 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.power, "community", "form municipal corporation for park facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.duty, "petitioners", "state board member count and election method", [], [], "", "", "petition for formation", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s266_310 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.effect, "officers of district", "board of three or five members and secretary", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "electors of district", "elect board members", [], [], "", "3 or 5 members", "", [], ""⟩,
        ⟨.power, "board", "appoint secretary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.right, "elector of district", "qualified as board member or officer", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s266_320 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "electors", "elect three or five board members", [], [], "", "3 or 5 board members", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [], true⟩,
    ⟨⟨x4, "2/a", some 2⟩, [⟨.effect, "highest two vote candidates", "elected to term expiring after second election", ["three-member board elected"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b", some 3⟩, [⟨.effect, "third highest vote candidate", "elected to term expiring after first election", ["three-member board elected"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 4⟩, [], true⟩,
    ⟨⟨x4, "3/a", some 5⟩, [⟨.effect, "highest three vote candidates", "elected to term expiring after second election", ["five-member board elected"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/b", some 6⟩, [⟨.effect, "fourth and fifth vote candidates", "elected to term expiring after first election", ["five-member board elected"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s266_325 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x5, "2", some 3⟩, [⟨.procedure, "district board", "determine member count change at regular election", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "district board", "order question submitted upon petition filing", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "petitioners", "follow initiative petition requirements under ORS chapter 255", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "board membership", "increased or decreased if majority votes favor", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "electors", "vote for candidates for additional positions", ["election to increase membership"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 4⟩, [⟨.duty, "district elections authority", "notify Secretary of State of question", [], [], "not later than 40th day before election", "", "", [], ""⟩,
        ⟨.power, "Secretary of State", "allocate and stagger board terms by rule", [], [], "not later than 30th day after election; i:electors favor increase or decrease", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s266_330 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [⟨.effect, "highest vote candidates", "elected to expiring board seats", [], [], "", "", "unzoned district", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x6, "1/b/A", some 3⟩, [⟨.effect, "candidate receiving highest zone vote", "elected to board", [], [], "", "", "zoned district; election by zone", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b/B", some 4⟩, [⟨.effect, "highest vote candidate from same zone", "elected to board", [], [], "", "", "zoned district; at-large election", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 5⟩, [⟨.effect, "term of board member", "four years", [], ["provided in ORS 266.320 and 266.335"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s266_335 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [⟨.duty, "Secretary of State", "provide rule requiring at least one member elected", ["board reduced to three members"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [⟨.duty, "Secretary of State", "provide rule requiring at least two members elected", ["board expanded to five members"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 3⟩, [⟨.power, "Secretary of State", "adjust and stagger board member terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 4⟩, [⟨.duty, "Secretary of State", "consider and provide for district representation method", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s266_340 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.duty, "district board member", "take oath of office", [], [], "within 10 days after certificate", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s266_370 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.power, "park and recreation board", "exercise all powers of district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.duty, "board", "choose president from members; appoint secretary", [], [], "at first meeting or practicable thereafter", "", "", [], ""⟩,
        ⟨.power, "board", "choose president or secretary pro tempore", ["absence or inability to act"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.duty, "board", "hold meetings in day or evening", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 3⟩, [⟨.duty, "board", "fill vacancy on board under ORS 198.320", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s266_375 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [⟨.permission, "electors", "elect board members by zones", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [⟨.permission, "electors", "elect board members at large by position number", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 3⟩, [⟨.duty, "electors of zones", "nominate candidates for election from zones", [], [], "", "", "", [], ""⟩,
        ⟨.power, "electors of zones or district", "nominate at-large candidates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 4⟩, [⟨.duty, "petitioners or board", "specify number of candidates nominated each manner", ["combination method selected"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s266_380 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.procedure, "district", "decide change in board member election method", [], [], "", "", "by election", [], ""⟩], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [⟨.power, "district board", "order election on its own resolution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [⟨.duty, "district board", "order election when petition is filed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 3⟩, [⟨.procedure, "petition", "follow initiative petition rules in ORS 255.135-255.205", [], ["otherwise provided in this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 4⟩, [], true⟩,
    ⟨⟨x11, "3/a", some 5⟩, [⟨.duty, "petition", "contain map of proposed zone boundaries", [], [], "", "maximum 14 by 17 inches", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/b", some 6⟩, [⟨.duty, "ballot title summary statement", "not exceed 150 words", [], [], "", "maximum 150 words", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/b/A", some 7⟩, [⟨.duty, "ballot title summary statement", "specify nomination and election method and voting rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/b/B", some 8⟩, [⟨.duty, "ballot title summary statement", "include general description of proposed zone boundaries", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/c", some 9⟩, [⟨.duty, "election order", "contain map and legal description of boundaries", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county surveyor or county assessor", "prepare map and description reflecting subsection 6 adjustments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 10⟩, [⟨.duty, "county surveyor or county assessor", "prepare map for petition under subsection 3", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "chief petitioners", "pay county for cost of map preparation", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "county clerk", "accept prospective petition before payment of amount due", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 11⟩, [⟨.exemption, "question proposing abolition of all zones", "subsection 3 does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6", some 12⟩, [⟨.duty, "district board", "adjust proposed boundaries for equal population; amend title", [], [], "before submitting question to election", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "7", some 13⟩, [⟨.duty, "board members", "continue serving until terms expire", ["electors approve zone changes"], [], "", "", "", [], ""⟩,
        ⟨.duty, "district", "fill vacancy with resident of unrepresented zone", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "district", "decide by lot which unrepresented zone elects", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s266_385 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "board", "adjust zones for equal population and district changes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.duty, "district", "file boundary change with assessor and department", [], [], "", "", "ORS 308.225", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s266_410 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [], true⟩,
    ⟨⟨x13, "1", some 0⟩, [⟨.power, "district", "have and use a common seal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.power, "district", "sue and be sued in its name", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.power, "district", "acquire property and construct and maintain recreational facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 3⟩, [⟨.power, "district", "make and accept contracts and documents; pay claims", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 4⟩, [⟨.power, "district", "assess, levy and collect taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "6", some 5⟩, [⟨.power, "district", "employ and pay necessary agents and assistants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "7", some 6⟩, [], true⟩,
    ⟨⟨x13, "7/a", some 7⟩, [⟨.power, "district", "make and enforce sanitary and garbage removal regulations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "7/b", some 8⟩, [⟨.power, "district", "make and enforce regulations governing facility user conduct", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "8", some 9⟩, [⟨.power, "district", "prohibit facility use by rule violators", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "9", some 10⟩, [⟨.power, "district", "call necessary or proper elections after formation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "10", some 11⟩, [⟨.power, "district", "enlarge district boundaries under ORS 198.705 to 198.955", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "11", some 12⟩, [⟨.power, "district", "compel sewer and drain connections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "12", some 13⟩, [⟨.power, "district", "establish and collect reasonable facility use charges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "13", some 14⟩, [⟨.power, "district", "perform acts necessary to exercise powers or purposes", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s266_430 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.power, "park and recreation board", "establish sinking funds for land and facilities", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "park and recreation board", "create sinking fund through annual tax budget items", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "proper officer", "collect and credit items as other district taxes", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "levying authority", "need not deduct sinking fund balances from estimates", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "any person", "divert or transfer sinking fund moneys to other funds", [], [], "", "", "", [], ""⟩,
        ⟨.power, "park and recreation board", "transfer unexpended balances to operation fund by resolution", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s266_440 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "district board", "deposit district money with treasurer or designated banks", [], ["ORS 266.530 to 266.580"], "", "", "", [], ""⟩,
        ⟨.duty, "district", "withdraw bank funds only by signed warrant or check", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board", "designate pro tempore officers by resolution to sign", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [], true⟩,
    ⟨⟨x15, "2/a", some 2⟩, [⟨.duty, "county treasurer", "place operation moneys in operation and maintenance fund", ["district funds deposited with treasurer"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/b", some 3⟩, [⟨.duty, "county treasurer", "place construction moneys in construction fund", ["district funds deposited with treasurer"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 4⟩, [⟨.duty, "county treasurer", "pay out moneys only upon signed written order", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board", "specify payee, fund, and purpose; enter in minutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 5⟩, [⟨.duty, "county treasurer", "keep order as voucher; keep specific account", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s266_450 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "district board", "adopt general regulations under ORS 198.510 to 198.600", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.exemption, "ordinary orders", "need not be published or posted", [], ["otherwise provided by this chapter"], "", "", "", [], ""⟩,
        ⟨.procedure, "secretary of the board", "enter non-general orders in minutes and sign", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "ordinary order", "takes effect upon entry in minutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [⟨.penalty, "violator of ORS 266.410 (7)", "misdemeanor, fine up to $100 or 5 days", [], [], "", "up to $100 or 5 days", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s266_460 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.power, "district board", "call upon district attorney for advice", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "district attorney", "give advice when called on by board", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board", "employ special counsel at any time", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s266_480 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [], true⟩,
    ⟨⟨x18, "1", some 0⟩, [⟨.power, "district", "contract bonded debt to acquire land and facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.power, "district", "contract bonded debt to improve parks and recreation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [⟨.power, "district", "contract bonded debt to construct and repair facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 3⟩, [⟨.power, "district", "contract bonded debt to acquire equipment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5", some 4⟩, [⟨.power, "district", "contract bonded debt to pay bond issue expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "6", some 5⟩, [⟨.power, "district", "contract bonded debt to refund outstanding indebtedness", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s266_490 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.power, "district board", "borrow money and sell general obligation bonds", ["authorized by majority at election"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [], true⟩,
    ⟨⟨x19, "2/a", some 2⟩, [⟨.power, "district board", "order bond election on its own resolution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/b", some 3⟩, [⟨.duty, "district board", "order bond election when petition is filed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 4⟩, [⟨.duty, "petition", "specify dollar amount for authorized purposes", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "petition", "follow initiative petition rules in ORS 255.135-255.205", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s266_512 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.power, "district board", "issue authorized general obligation bonds up to stated amount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.prohibition, "district board", "exceed two and one-half percent real market value", [], [], "", "2.5 percent of real market value", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.duty, "district board", "recite issuance under chapter; sign bonds and coupons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 3⟩, [⟨.procedure, "district", "issue all bonds as prescribed in ORS chapter 287A", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s266_514 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.power, "district", "sell revenue bonds and pledge net revenue", ["authorized by majority at election"], [], "", "", "", [], ""⟩,
        ⟨.duty, "district", "issue revenue bonds payable solely from net revenues", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "revenue bonds", "not subject to ORS 266.512 limitation or tax liens", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "revenue bonds", "contain clause reciting payment solely from operating revenues", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s266_516 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.power, "district board", "issue refunding bonds by resolution without elector approval", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s266_518 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.power, "district", "contract with United States for park and recreation facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.effect, "loan contract and bonds", "terms and interest as agreed within federal law", [], [], "", "max 50 years, max 7 percent", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s266_530 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.duty, "county treasurer", "register each bond in book with required particulars", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.duty, "county treasurer", "deliver bonds promptly upon payment; hold proceeds for board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [⟨.effect, "bonds executed, registered, delivered", "legality not open to contest for any reason", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s266_560 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.duty, "county treasurer", "notify bondholder and publish notice", ["sinking fund equals bond due"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.duty, "county treasurer", "redeem and pay bonds numerically by date", [], [], "within 30 days from notice date", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 2⟩, [⟨.effect, "bond interest", "ceases if holder fails to present at notice time", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county treasurer", "pay only bond amount and accrued interest through notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4", some 3⟩, [⟨.duty, "county treasurer", "cancel redeemed bonds, mark date, deliver with receipt", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s266_580 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.right, "purchaser of bond", "elect payment at county treasurer or NY fiscal agency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.duty, "county treasurer", "pay bond principal and interest promptly out of district money", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [⟨.duty, "county treasurer", "immediately report all paid coupons or bonds to board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4", some 3⟩, [⟨.prohibition, "county treasurer or district board", "pay collection commission to purchaser or representing agency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "5", some 4⟩, [⟨.exemption, "county treasurer", "not required to remit redemption amounts before due date", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s266_590 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.effect, "prior bond proceedings", "validated, ratified, confirmed, and approved", [], [], "taken prior to March 18, 1949", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s266_010, c_s266_040, c_s266_110, c_s266_310, c_s266_320, c_s266_325, c_s266_330, c_s266_335, c_s266_340, c_s266_370, c_s266_375, c_s266_380, c_s266_385, c_s266_410, c_s266_430, c_s266_440, c_s266_450, c_s266_460, c_s266_480, c_s266_490, c_s266_512, c_s266_514, c_s266_516, c_s266_518, c_s266_530, c_s266_560, c_s266_580, c_s266_590]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s266_010, c_s266_040, c_s266_110, c_s266_310, c_s266_320, c_s266_325, c_s266_330, c_s266_335, c_s266_340, c_s266_370, c_s266_375, c_s266_380, c_s266_385, c_s266_410, c_s266_430, c_s266_440, c_s266_450, c_s266_460, c_s266_480, c_s266_490, c_s266_512, c_s266_514, c_s266_516, c_s266_518, c_s266_530, c_s266_560, c_s266_580, c_s266_590].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T266.N0
