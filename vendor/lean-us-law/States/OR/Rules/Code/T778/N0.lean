import UsLaw.Kernel.Norm
import States.OR.Code.T778.S0

namespace States.OR.Rules.Code.T778.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T778.«s778.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T778.«s778.008»
noncomputable abbrev x2 : Sec := States.OR.Code.T778.«s778.010»
noncomputable abbrev x3 : Sec := States.OR.Code.T778.«s778.015»
noncomputable abbrev x4 : Sec := States.OR.Code.T778.«s778.016»
noncomputable abbrev x5 : Sec := States.OR.Code.T778.«s778.020»
noncomputable abbrev x6 : Sec := States.OR.Code.T778.«s778.025»
noncomputable abbrev x7 : Sec := States.OR.Code.T778.«s778.030»
noncomputable abbrev x8 : Sec := States.OR.Code.T778.«s778.036»
noncomputable abbrev x9 : Sec := States.OR.Code.T778.«s778.040»
noncomputable abbrev x10 : Sec := States.OR.Code.T778.«s778.045»
noncomputable abbrev x11 : Sec := States.OR.Code.T778.«s778.060»
noncomputable abbrev x12 : Sec := States.OR.Code.T778.«s778.065»
noncomputable abbrev x13 : Sec := States.OR.Code.T778.«s778.068»
noncomputable abbrev x14 : Sec := States.OR.Code.T778.«s778.070»
noncomputable abbrev x15 : Sec := States.OR.Code.T778.«s778.073»
noncomputable abbrev x16 : Sec := States.OR.Code.T778.«s778.085»
noncomputable abbrev x17 : Sec := States.OR.Code.T778.«s778.090»
noncomputable abbrev x18 : Sec := States.OR.Code.T778.«s778.095»
noncomputable abbrev x19 : Sec := States.OR.Code.T778.«s778.100»
noncomputable abbrev x20 : Sec := States.OR.Code.T778.«s778.105»
noncomputable abbrev x21 : Sec := States.OR.Code.T778.«s778.110»
noncomputable abbrev x22 : Sec := States.OR.Code.T778.«s778.115»
noncomputable abbrev x23 : Sec := States.OR.Code.T778.«s778.120»
noncomputable abbrev x24 : Sec := States.OR.Code.T778.«s778.125»
noncomputable abbrev x25 : Sec := States.OR.Code.T778.«s778.145»
noncomputable abbrev x26 : Sec := States.OR.Code.T778.«s778.150»
noncomputable abbrev x27 : Sec := States.OR.Code.T778.«s778.155»
noncomputable abbrev x28 : Sec := States.OR.Code.T778.«s778.160»
noncomputable abbrev x29 : Sec := States.OR.Code.T778.«s778.165»
noncomputable abbrev x30 : Sec := States.OR.Code.T778.«s778.170»
noncomputable abbrev x31 : Sec := States.OR.Code.T778.«s778.175»
noncomputable abbrev x32 : Sec := States.OR.Code.T778.«s778.205»
noncomputable abbrev x33 : Sec := States.OR.Code.T778.«s778.210»
noncomputable abbrev x34 : Sec := States.OR.Code.T778.«s778.215»
noncomputable abbrev x35 : Sec := States.OR.Code.T778.«s778.220»
noncomputable abbrev x36 : Sec := States.OR.Code.T778.«s778.225»
noncomputable abbrev x37 : Sec := States.OR.Code.T778.«s778.230»
noncomputable abbrev x38 : Sec := States.OR.Code.T778.«s778.235»
noncomputable abbrev x39 : Sec := States.OR.Code.T778.«s778.255»
noncomputable abbrev x40 : Sec := States.OR.Code.T778.«s778.260»
noncomputable abbrev x41 : Sec := States.OR.Code.T778.«s778.270»
noncomputable abbrev x42 : Sec := States.OR.Code.T778.«s778.990»

noncomputable def c_s778_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Board", "board of commissioners of Port of Portland", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Port", "The Port of Portland", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "Elector", "elector residing in the port", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "Portland metropolitan area", "Oregon portion of OMB MSA over 750,000", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s778_008 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.exemption, "Port of Portland", "exempt from specified chapter 777 provisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.power, "Port of Portland", "exercise powers of ports formed under ORS", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.power, "Port of Portland", "exercise powers granted under ORS 777.530, 777.535", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 3⟩, [⟨.duty, "Port of Portland", "perform duties authorized by legislative Act", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Port of Portland", "exercise additional powers granted by law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 4⟩, [⟨.power, "Port of Portland", "make recommendations to Oregon Board Maritime Pilots", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s778_010 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.establishment, "Portland metropolitan area", "separate district known as Port of Portland", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Port of Portland", "sue and be sued in all proceedings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.exemption, "property east of range 2", "exempt from pre-June 30 1963 indebtedness", [], [], "", "", "east of range 2 east Multnomah", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.exemption, "property in Clackamas/Washington Counties", "exempt from pre-June 30 1973 indebtedness", [], [], "", "", "Clackamas and Washington Counties", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s778_015 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.power, "promote maritime, aviation, commercial and industrial interests", "acquire, hold, use, dispose of property", [], [], "", "", "", [], ""⟩,
        ⟨.power, "promote maritime, aviation, commercial and industrial interests", "make non-prohibited contracts; accomplish statutory purposes", [], [], "", "", "", [], ""⟩,
        ⟨.power, "promote maritime, aviation, commercial and industrial interests", "supply fuel and supplies to surface/air craft", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s778_016 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.power, "Port of Portland", "establish best value standards for contracts/leases", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1", some 0⟩, [], true⟩,
    ⟨⟨x4, "2", some 1⟩, [], true⟩,
    ⟨⟨x4, "3", some 2⟩, [], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s778_020 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.power, "Port of Portland", "acquire City of Portland dock commission properties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.power, "Port of Portland", "assume City of Portland obligations for acquired properties", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "assumed obligations", "not exceed fair value of acquired property", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "assumed obligations", "exempt from ORS 778.030 limitation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.power, "assumed obligations", "exercise acquisition authority only with elector approval", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s778_025 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], true⟩,
    ⟨⟨x6, "1", some 0⟩, [⟨.power, "Port of Portland", "acquire lands for port or waterfront development", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.power, "Port of Portland", "acquire lands for depositing dredged or excavated material", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.power, "Port of Portland", "enlarge tidal area, fill, reclaim, dispose lands", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [⟨.power, "Port of Portland", "construct canals and channels connecting waterways", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 4⟩, [⟨.power, "Port of Portland", "acquire, construct, operate facilities; collect wharfage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6", some 5⟩, [⟨.power, "Port of Portland", "acquire, operate rail, utility infrastructure; transport for hire", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "7", some 6⟩, [⟨.power, "Port of Portland", "acquire, operate vessels on Columbia/Snake rivers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "8", some 7⟩, [⟨.power, "Port of Portland", "acquire, operate unit trains for bulk commodities", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s778_030 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.power, "Port of Portland", "borrow money and sell general obligation bonds", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "outstanding bonds", "not exceed 1.75% real market value", [], [], "", "<= 1.75% real market value", "", [], ""⟩,
        ⟨.duty, "outstanding bonds", "secure bonds by taxing power", [], [], "", "", "", [], ""⟩,
        ⟨.power, "outstanding bonds", "pledge facility revenues to secure bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.power, "outstanding bonds", "create trust funds; appoint trustee; pledge revenues", [], [], "", "", "", [], ""⟩,
        ⟨.power, "outstanding bonds", "fund debt service and maintenance reserves", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.appropriation, "outstanding bonds", "use bond proceeds for issuance, preliminary costs", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "outstanding bonds", "pay bond interest and debt service reserves", [], [], "up to 6 months post-completion", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s778_036 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.procedure, "Port of Portland", "issue bonds as prescribed in ORS 287A", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s778_040 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.prohibition, "Port of Portland", "issue bonds for transport lines without approval", ["electors have not approved"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.prohibition, "Port of Portland", "issue unapproved bonds once 5% threshold reached", ["nonrefunding bonds equal 5% market value"], ["refunding bonds"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s778_045 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.effect, "Port of Portland", "general obligation bonds limited to $3M yearly", [], ["refunding", "elector approval", "assumed obligations"], "", "<= $3,000,000 per calendar year", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s778_060 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.prohibition, "board", "expend over $500,000 bond funds for operations", [], [], "", "<= $500,000 per calendar year", "", [], ""⟩,
        ⟨.definition, "operating expenses", "plant, structure, equipment maintenance and channel dredging", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s778_065 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [], true⟩,
    ⟨⟨x12, "1", some 0⟩, [⟨.power, "Port of Portland", "levy taxes to pay ORS 778.030 bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.power, "Port of Portland", "levy taxes to pay assumed city obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.power, "Port of Portland", "levy taxes to pay other authorized expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s778_068 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.procedure, "Port of Portland", "file boundary change with assessor and department", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s778_070 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.procedure, "Port of Portland", "levy and return taxes pursuant to schedule", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county officer", "extend port levy as city taxes extended", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.duty, "county officer", "collect port taxes as regular county taxes", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county officer", "pay collected taxes to port treasurer", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s778_073 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.power, "Port of Portland", "construct and maintain public recreational facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.power, "Port of Portland", "convey recreational facilities to municipality for operations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.power, "Port of Portland", "contract with municipality for recreational facility operations", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s778_085 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.power, "Port of Portland", "control port rivers, harbors, waterways", [], [], "", "", "within boundaries and to sea", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.power, "Port of Portland", "make, change or abolish wharf lines", [], [], "", "", "within port boundaries", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [], true⟩,
    ⟨⟨x16, "3/a", some 3⟩, [⟨.power, "board", "regulate use or navigation of waterways", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/b", some 4⟩, [⟨.power, "board", "regulate placing or removal of obstructions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 5⟩, [⟨.power, "port", "enforce regulations by penalties or remedies", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "port", "recover penalties in state courts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 6⟩, [⟨.prohibition, "port", "cause removal of state-granted bridges or obstructions", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "port", "exclude non-Portland cities from free channel access", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s778_090 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.right, "adjoining owners or facility owners", "reasonable compensation for moorage removal or rights impairment", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "adjoining owners or facility owners", "not required to remove facilities without compensation", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Port of Portland", "acquire facilities, rights, property by eminent domain", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s778_095 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.power, "Port of Portland", "acquire private property by condemnation or otherwise", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Port of Portland", "exercise condemnation as provided by ORS chapter 35", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s778_100 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.power, "Port of Portland", "provide by ordinance for assessment of damages and benefits", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "board", "consider channel frontage and filling in assessing benefits", [], [], "", "", "", [], ""⟩,
        ⟨.power, "ordinance", "provide for damages payment, lien, installments with interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.duty, "ordinance", "provide for board hearing on due notice", [], [], "before assessment is made", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.right, "aggrieved owner or interested person", "appeal assessment to Multnomah County Circuit Court", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s778_105 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.duty, "Port of Portland", "purchase materials and do work by contract", [], ["emergencies", "ordinary current repair work"], "", "", "", [], ""⟩,
        ⟨.procedure, "Port of Portland", "let contracts to lowest responsible bidder after advertising", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.power, "Port of Portland", "contract dry dock construction to lowest local bidder", [], ["subsection (1)", "any other law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/a", some 2⟩, [⟨.effect, "bidder", "qualifies if bid within 10 percent of outside bid", [], [], "", "within 10 percent", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/b", some 3⟩, [⟨.effect, "bidder", "qualifies if board finds public good served", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s778_110 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.power, "Port of Portland", "employ needed personnel and fix compensation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.prohibition, "employee of port", "join PERS if resulting in dual pension coverage", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s778_115 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.power, "Port of Portland", "contract with US Government to maintain waterway depths", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Port of Portland", "receive agreed compensation from federal government", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s778_120 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.prohibition, "Port of Portland", "interfere with powers of cities, school or road districts", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Port of Portland", "fulfill purpose of creation and assess, levy, collect taxes", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s778_125 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.power, "Port of Portland", "provide research or technical assistance to local governments", ["upon request"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s778_145 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.power, "Port of Portland", "issue and sell revenue bonds without elector authorization", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Port of Portland", "use bond proceeds for costs, reserves, interest", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "revenue bonds", "not general obligation nor charge on unpledged revenues", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.power, "port", "authorize and issue revenue bonds under ORS 287A.150", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s778_150 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.duty, "board", "authorize revenue bonds by ordinance at meeting", [], [], "", "", "", [], ""⟩,
        ⟨.power, "ordinance", "create trust funds, appoint trustee, pledge revenues", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board", "pledge or mortgage unpledged port property", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board", "give published or posted notice of bond ordinance action", [], [], "not less than two consecutive weeks", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.duty, "Port of Portland", "use special trust fund solely for ordinance purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [⟨.power, "ordinance", "obligate port to levy adequate rates, rentals, fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4", some 3⟩, [⟨.power, "ordinance", "make bonds payable from unpledged revenues if fund insufficient", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board", "transfer balance to general fund and dissolve fund", [], [], "after bonds paid", "", "", [], ""⟩,
        ⟨.power, "trustee", "invest moneys in securities authorized for state investment", ["subject to board approval"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "5", some 4⟩, [⟨.right, "bondholder", "sue port to compel compliance with trust fund ordinance", [], [], "", "", "circuit court of port's county", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s778_155 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [], false⟩,
    ⟨⟨x27, "1", some 0⟩, [⟨.effect, "revenue bonds", "deemed negotiable instruments exempt from UCC", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.power, "board", "issue bonds in series with authorized terms and rates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 2⟩, [⟨.duty, "board", "include recital that bonds payable solely from pledged revenues", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4", some 3⟩, [⟨.power, "board", "include covenants and terms protecting security and marketability", [], [], "", "", "", [], ""⟩,
        ⟨.right, "any bondholder", "enforce provisions of ordinance and statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "5", some 4⟩, [⟨.procedure, "port", "issue revenue bonds under ORS chapter 287A", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "revenue bonds", "exempt from requirements of ORS 287A.150", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s778_160 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.power, "Port of Portland", "borrow money in anticipation of bond proceeds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.duty, "Port of Portland", "issue bond anticipation notes for borrowed moneys", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "bond anticipation notes", "mature not later than fifth anniversary of issuance", [], [], "", "maximum 1 year term; 5-year cap", "", [], ""⟩,
        ⟨.duty, "board", "authorize notes by ordinance, set form, interest, execution", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board", "sell notes at public or private sale or exchange", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s778_165 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.power, "board", "sell authorized revenue bonds at public or private sale", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s778_170 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.effect, "revenue bonds", "considered obligations of political subdivision under state law", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s778_175 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.effect, "ORS 778.145 to 778.175", "provides additional, alternative and supplemental authority", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s778_205 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.power, "board of nine commissioners", "vested with and exercise Port of Portland power", [], [], "", "9 commissioners", "", [], ""⟩,
        ⟨.power, "board of nine commissioners", "exercise customary powers at regular or special meetings", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s778_210 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [⟨.duty, "board", "be composed of Oregon residents", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Governor", "appoint at least two members per constituent county", [], [], "", "at least 2 per county", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [⟨.right, "person", "eligible for commissioner appointment", ["citizen and one-year Oregon resident"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s778_215 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.power, "Governor", "appoint successor commissioner subject to Senate confirmation", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "appointees", "hold office for four-year term", [], ["ORS 778.220 and 778.235"], "four-year term", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [⟨.power, "Governor", "fill commissioner vacancy for unexpired term", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s778_220 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [⟨.power, "Governor", "file malfeasance statement with Secretary of State", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Secretary of State", "transmit statement copies to commissioner and Multnomah clerk", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Multnomah County Circuit Court", "hold malfeasance hearing on at least five days' notice", [], [], "after 10 days from delivery", "", "", [], ""⟩,
        ⟨.effect, "commissioner", "considered removed from office upon written malfeasance finding", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Governor", "fill resulting vacancy as provided in ORS 778.215", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s778_225 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [⟨.duty, "board", "hold at least one regular meeting monthly", [], [], "", "at least 1 monthly", "", [], ""⟩,
        ⟨.effect, "majority of commissioners", "constitutes quorum at meetings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 1⟩, [⟨.power, "board", "create executive committee composed of all commissioners", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board", "set committee quorum at less than majority", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "executive committee", "exercise general powers of board", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "board", "delegate power to any committee except executive committee", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s778_230 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [⟨.power, "Governor", "designate member as board president", [], [], "", "", "", [], ""⟩,
        ⟨.power, "president of board", "designate vice president, treasurer and secretary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 1⟩, [⟨.power, "officers", "exercise customary powers of respective offices", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s778_235 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [⟨.effect, "commissioner's place on board", "vacant", ["refusal, disqualification, or 60 days unexcused absence"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [⟨.power, "board", "grant commissioner leave of absence up to three months", [], [], "up to 3 months", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s778_255 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [⟨.power, "board", "legislate internal affairs by adopting ordinances", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board", "precede every ordinance with prescribed enacting clause", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [⟨.effect, "ordinance", "requires affirmative vote of majority of commissioners", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "3", some 2⟩, [⟨.effect, "appropriation, tax levy, emergency ordinances", "take effect immediately upon passage", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "other ordinances", "take effect 30 days after enactment", [], ["later date fixed therein"], "", "", "", [], ""⟩,
        ⟨.duty, "board", "publish concise summary within five days of enactment", [], ["appropriation or tax levy ordinances"], "within five days after passage", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "4", some 3⟩, [⟨.procedure, "board", "pass appropriation, tax levy, emergency ordinances by roll call", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "emergency ordinance", "contain emergency statement specifying facts and reasons", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "emergency ordinance", "requires unanimous vote of present and at least seven", [], [], "", "unanimous present; at least 7", "", [], ""⟩], true⟩,
    ⟨⟨x39, "5", some 4⟩, [⟨.effect, "ordinance or part", "suspended pending referendum election outcome", ["referendum petition filed"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s778_260 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "1", some 0⟩, [⟨.power, "board of Port of Portland", "adopt regulations policing or regulating port properties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2", some 1⟩, [⟨.power, "port", "appoint peace officers with statutory peace officer powers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3", some 2⟩, [⟨.effect, "section", "does not limit non-port peace officer authority", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s778_270 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "1", some 0⟩, [⟨.right, "electors of Port of Portland", "exercise initiative and referendum powers over ordinances", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2", some 1⟩, [⟨.duty, "referendum petitioner", "file petition not more than 30 days after adoption", [], [], "within 30 days of adoption", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s778_990 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "", none⟩, [⟨.penalty, "violator of port ordinance", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s778_005, c_s778_008, c_s778_010, c_s778_015, c_s778_016, c_s778_020, c_s778_025, c_s778_030, c_s778_036, c_s778_040, c_s778_045, c_s778_060, c_s778_065, c_s778_068, c_s778_070, c_s778_073, c_s778_085, c_s778_090, c_s778_095, c_s778_100, c_s778_105, c_s778_110, c_s778_115, c_s778_120, c_s778_125, c_s778_145, c_s778_150, c_s778_155, c_s778_160, c_s778_165, c_s778_170, c_s778_175, c_s778_205, c_s778_210, c_s778_215, c_s778_220, c_s778_225, c_s778_230, c_s778_235, c_s778_255, c_s778_260, c_s778_270, c_s778_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s778_005, c_s778_008, c_s778_010, c_s778_015, c_s778_016, c_s778_020, c_s778_025, c_s778_030, c_s778_036, c_s778_040, c_s778_045, c_s778_060, c_s778_065, c_s778_068, c_s778_070, c_s778_073, c_s778_085, c_s778_090, c_s778_095, c_s778_100, c_s778_105, c_s778_110, c_s778_115, c_s778_120, c_s778_125, c_s778_145, c_s778_150, c_s778_155, c_s778_160, c_s778_165, c_s778_170, c_s778_175, c_s778_205, c_s778_210, c_s778_215, c_s778_220, c_s778_225, c_s778_230, c_s778_235, c_s778_255, c_s778_260, c_s778_270, c_s778_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T778.N0
