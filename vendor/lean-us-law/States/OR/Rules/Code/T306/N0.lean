import UsLaw.Kernel.Norm
import States.OR.Code.T306.S0

namespace States.OR.Rules.Code.T306.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T306.«s306.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T306.«s306.113»
noncomputable abbrev x2 : Sec := States.OR.Code.T306.«s306.115»
noncomputable abbrev x3 : Sec := States.OR.Code.T306.«s306.117»
noncomputable abbrev x4 : Sec := States.OR.Code.T306.«s306.120»
noncomputable abbrev x5 : Sec := States.OR.Code.T306.«s306.125»
noncomputable abbrev x6 : Sec := States.OR.Code.T306.«s306.126»
noncomputable abbrev x7 : Sec := States.OR.Code.T306.«s306.132»
noncomputable abbrev x8 : Sec := States.OR.Code.T306.«s306.135»
noncomputable abbrev x9 : Sec := States.OR.Code.T306.«s306.150»
noncomputable abbrev x10 : Sec := States.OR.Code.T306.«s306.152»
noncomputable abbrev x11 : Sec := States.OR.Code.T306.«s306.220»
noncomputable abbrev x12 : Sec := States.OR.Code.T306.«s306.245»
noncomputable abbrev x13 : Sec := States.OR.Code.T306.«s306.255»
noncomputable abbrev x14 : Sec := States.OR.Code.T306.«s306.265»
noncomputable abbrev x15 : Sec := States.OR.Code.T306.«s306.350»
noncomputable abbrev x16 : Sec := States.OR.Code.T306.«s306.353»
noncomputable abbrev x17 : Sec := States.OR.Code.T306.«s306.356»
noncomputable abbrev x18 : Sec := States.OR.Code.T306.«s306.359»
noncomputable abbrev x19 : Sec := States.OR.Code.T306.«s306.805»
noncomputable abbrev x20 : Sec := States.OR.Code.T306.«s306.815»

noncomputable def c_s306_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Assessor", "charter county officer performing assessor duties", [], [], "", "", "ad valorem tax laws", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Clerk", "charter county officer performing clerk duties", [], [], "", "", "ad valorem tax laws", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "Court", "charter county body performing court duties", [], [], "", "", "ad valorem tax laws", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "Sheriff", "charter county officer performing sheriff duties", [], [], "", "", "ad valorem tax laws", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.definition, "Tax collector", "charter county officer performing collector duties", [], [], "", "", "ad valorem tax laws", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 5⟩, [⟨.definition, "Treasurer", "charter county officer performing treasurer duties", [], [], "", "", "ad valorem tax laws", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s306_113 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.purpose, "Legislative Assembly", "administration be results-based, innovative and efficient", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State of Oregon", "carry out legislative finding", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s306_115 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "Department of Revenue", "supervise and control property taxation system", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Revenue", "do acts or give orders to officers", [], [], "", "", "property tax laws administration", [], ""⟩,
        ⟨.power, "Department of Revenue", "order correction of errors or omissions", [], [], "", "", "assessment or tax roll", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.power, "Department of Revenue", "order change or correction to roll", ["order mailed by October 15"], [], "not later than October 15", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.power, "Department of Revenue", "order change to current or prior rolls", ["discovers reason to conform to law"], [], "current or preceding 2 years", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.power, "Department of Revenue", "determine whether conditions in subsection (3) exist", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Revenue", "hold conference to determine roll correction", ["condition specified does exist"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 4⟩, [⟨.definition, "current tax year", "tax year when need brought to attention", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6", some 5⟩, [⟨.effect, "remedies under section", "in addition to all other remedies", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s306_117 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.power, "county governing body", "request Governor declare property tax emergency", ["in fiscal distress"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "Governor", "consult director on declaring emergency", ["request under subsection (1)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [], true⟩,
    ⟨⟨x3, "3/a", some 3⟩, [⟨.power, "Governor", "declare property tax emergency in county", [], [], "within 14 days after consultation", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/b", some 4⟩, [⟨.power, "Governor", "determine fiscal situation does not cause deficit", [], [], "within 14 days after consultation", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 5⟩, [⟨.duty, "Department of Revenue", "provide property tax services in county", ["emergency declared under subsection (3)(a)"], [], "as soon as practicable", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5/a", some 7⟩, [], true⟩,
    ⟨⟨x3, "5/a/A", some 8⟩, [⟨.duty, "Department of Revenue", "discontinue grants to county from Account", ["emergency declared under subsection (3)(a)"], [], "immediately", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5/a/B", some 9⟩, [⟨.duty, "Department of Revenue", "notify State Treasurer to discontinue distributions", ["emergency declared under subsection (3)(a)"], [], "immediately", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5/b", some 10⟩, [⟨.duty, "Department of Revenue", "submit itemized statement of actual costs", [], [], "within 30 days post-quarter", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5/c", some 11⟩, [], true⟩,
    ⟨⟨x3, "5/c/A", some 12⟩, [⟨.duty, "Department of Revenue", "transfer grant funds to County Account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5/c/B", some 13⟩, [⟨.duty, "State Treasurer", "transfer state-shared funds to County Account", ["subparagraph (A) less than costs"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5/d", some 14⟩, [⟨.duty, "Department of Revenue", "seek reimbursement from Emergency Board", ["paragraph (c) less than costs"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "6", some 15⟩, [⟨.power, "county governing body or director", "request Governor issue determination under (3)(b)", [], [], "after declaration of emergency", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7", some 16⟩, [], true⟩,
    ⟨⟨x3, "7/a", some 17⟩, [⟨.duty, "county", "resume providing property tax services", [], [], "date determination issued under (6)", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7/b", some 18⟩, [⟨.duty, "county", "resume providing property tax services", [], [], "2 years after emergency declaration", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s306_120 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], true⟩,
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "Department of Revenue", "issue regulations and directions for uniformity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.duty, "Department of Revenue", "study equalizing property values within counties", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s306_125 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.power, "Department of Revenue", "institute appraisal programs and make appraisals", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Revenue", "install and maintain record systems", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.power, "department and county courts", "enter agreements for expense sharing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [], true⟩,
    ⟨⟨x5, "3/a", some 3⟩, [⟨.permission, "counties", "pay moneys for agreed expense sharing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/b", some 4⟩, [⟨.permission, "counties", "pay moneys to reimburse department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4/a", some 6⟩, [⟨.duty, "Department of Revenue", "turn over received moneys to Treasurer", [], [], "immediately", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "deposit moneys into Assessment and Taxation Account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Legislative Assembly", "continuously appropriate Account to Revenue Department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4/b", some 7⟩, [⟨.power, "Department of Revenue", "use Account moneys for appraisals and installations", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Revenue", "deposit advance reimbursements into Account", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Revenue", "make refunds of unexpended receipts to counties", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 6, some 7]⟩

noncomputable def c_s306_126 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x6, "1/a/A", some 2⟩, [⟨.definition, "County-appraised industrial property", "industrial property with improvements $1M or less", [], [], "", "$1 million or less", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/a/B", some 3⟩, [⟨.definition, "County-appraised industrial property", "industrial property delegated to county assessor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b/A", some 5⟩, [⟨.definition, "State-appraised industrial property", "industrial property with improvements over $1M", [], [], "", "over $1 million", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b/B", some 6⟩, [⟨.definition, "State-appraised industrial property", "excludes property delegated to county assessor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/a", some 8⟩, [⟨.duty, "Department of Revenue", "appraise state-appraised industrial property in county", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "county", "no part of appraisal cost borne", [], ["as provided in subsection (3)"], "", "", "", [], ""⟩,
        ⟨.appropriation, "Legislative Assembly", "reimburse appraisal cost from Assistance Account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b", some 9⟩, [⟨.duty, "Department of Revenue", "advise assessor of determined values", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/a", some 11⟩, [⟨.power, "Department of Revenue", "delegate industrial property appraisal to assessor", ["upon request of county assessor"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/b", some 12⟩, [⟨.procedure, "county assessor", "request delegation and provide information", [], [], "prior to January 1", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/c", some 13⟩, [⟨.duty, "county", "bear entire cost of delegated appraisals", ["responsibility delegated under subsection (3)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/d", some 14⟩, [⟨.prohibition, "any person", "appeal department determination under subsection (3)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/a", some 16⟩, [⟨.effect, "delegated industrial property", "remains county-appraised for five years", [], [], "5 consecutive assessment years", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/b", some 17⟩, [⟨.effect, "delegated industrial property", "remains county-appraised until assessor requests resumption", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "delegated industrial property", "reverts to state-appraised next assessment year", ["upon request of county assessor"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 18⟩, [⟨.power, "Department of Revenue", "adopt rules for section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6", some 19⟩, [⟨.power, "Department of Revenue", "adopt appraisal schedule promoting efficient resources", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 8, some 9, some 11, some 12, some 13, some 14, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s306_132 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.establishment, "Legislative Assembly", "Oregon Land Information System Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.appropriation, "Legislative Assembly", "continuously appropriate Fund to Department", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s306_135 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "Department of Revenue", "develop base map system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.establishment, "Legislative Assembly", "Oregon Land Information System Advisory Committee", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "advisory committee", "advise department concerning base map system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.duty, "Director of Department of Revenue", "appoint individuals to advisory committee", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s306_150 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], true⟩,
    ⟨⟨x9, "1/a", some 1⟩, [⟨.duty, "Department of Revenue", "distribute bulletins to assessors and collectors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [⟨.duty, "Department of Revenue", "distribute reading lists on assessment taxation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/c", some 3⟩, [⟨.duty, "Department of Revenue", "conduct instruction classes for assessors and collectors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 4⟩, [⟨.power, "Director of Department of Revenue", "call one meeting each year of assessors", [], [], "", "1 meeting each year", "", [], ""⟩,
        ⟨.power, "Director of Department of Revenue", "provide payment of assessors' traveling expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s306_152 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.duty, "Department of Revenue", "conduct training for appeal board pool", [], [], "annually; max 4 days", "up to 4 days", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s306_220 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "every public officer", "comply with lawful order, rule or regulation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.power, "Department of Revenue", "direct noncomplying public officer to comply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.power, "Department of Revenue", "apply to Tax Court to compel compliance", ["officer neglects for 10 days"], [], "returnable within 5 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 3⟩, [⟨.effect, "order issued by judge", "final", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 4⟩, [⟨.effect, "remedy in section", "cumulative and does not preclude powers", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s306_245 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "Department of Revenue", "prescribe standard forms for automated and nonautomated", [], [], "", "", "counties", [], ""⟩], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x12, "2", some 3⟩, [⟨.duty, "counties", "use prescribed forms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 4⟩, [⟨.duty, "Department of Revenue", "consult county officers and consider equipment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 5⟩, [⟨.duty, "Department of Revenue", "provide and bear cost of forms", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s306_255 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], true⟩,
    ⟨⟨x13, "1/a", some 1⟩, [⟨.duty, "county assessor", "provide explanation of property tax system", ["upon request of taxpayer"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b", some 2⟩, [⟨.duty, "county assessor", "provide explanation of appraisal methods", ["upon request of taxpayer"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/c", some 3⟩, [⟨.duty, "county assessor", "provide explanation of property value appeals", ["upon request of taxpayer"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 4⟩, [⟨.duty, "Department of Revenue", "prepare and provide written taxpayer materials", ["upon request"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s306_265 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.power, "Department of Revenue", "prescribe rules permitting electronic exemption applications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.prohibition, "any person", "file invalid electronic application", [], ["identified by department rule"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s306_350 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], true⟩,
    ⟨⟨x15, "1/a", some 1⟩, [⟨.purpose, "Legislative Assembly", "exemption reduces local resources", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/b", some 2⟩, [⟨.purpose, "Legislative Assembly", "local entities bear cost of exemptions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/c", some 3⟩, [⟨.purpose, "Legislative Assembly", "demand for exemptions likely to increase", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 4⟩, [], true⟩,
    ⟨⟨x15, "2/a", some 5⟩, [⟨.purpose, "Legislative Assembly", "adverse consequences eliminable by state funding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/b", some 6⟩, [⟨.purpose, "Legislative Assembly", "adverse consequences eliminable by reducing exemptions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s306_353 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.appropriation, "state", "fund 50 percent of forgone revenues", ["expenditure created or expanded", "after July 1 2001"], [], "", "50 percent", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [], true⟩,
    ⟨⟨x16, "2/a", some 2⟩, [⟨.effect, "operating taxes of entity", "subsection 1 applies only to operating taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/b", some 3⟩, [⟨.effect, "revenue loss offset", "applies if act did not offset loss", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 4⟩, [], true⟩,
    ⟨⟨x16, "3/a", some 5⟩, [⟨.definition, "Property tax expenditure", "exemption or special assessment of assessed value", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/b", some 6⟩, [⟨.definition, "Special district", "excludes district funding public school system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 7⟩, [⟨.exemption, "extension legislation", "exempt from ORS 306.353 to 306.359", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 8⟩, [⟨.exemption, "local authorization legislation", "exempt from ORS 306.353 to 306.359", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s306_356 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.establishment, "General Fund", "creates Property Tax Expenditure Funding Account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Department of Revenue", "continuous appropriation for expenditure funding payments", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s306_359 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1/a", some 1⟩, [⟨.duty, "Department of Revenue", "determine expenditures subject to funding requirements", [], [], "practicable after regular session", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [⟨.procedure, "Department of Revenue", "calculate cost adjustment factor fraction", ["expansion subject to funding"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x18, "1/c/A", some 4⟩, [⟨.duty, "Department of Revenue", "distribute list of new expenditures to assessors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/c/B", some 5⟩, [⟨.duty, "Department of Revenue", "distribute list of expanded expenditures and factors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 6⟩, [⟨.duty, "county assessor", "estimate forgone taxes and multiply by factor", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county assessor", "certify total forgone taxes to department", [], [], "on or before October 25", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 7⟩, [⟨.duty, "Department of Revenue", "pay 50 percent of certified amounts", [], [], "", "50 percent", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 8⟩, [⟨.prohibition, "Department of Revenue", "use over 50 percent of account balance", ["first fiscal year of biennium"], [], "", "50 percent max", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5", some 9⟩, [⟨.effect, "payments to local entities", "proportionally reduced if funds insufficient", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s306_805 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.procedure, "Department of Revenue", "serve property tax orders by certified mail", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Revenue", "give notice under 1a or 1b", ["affected taxpayers exceed three"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/a", some 1⟩, [⟨.procedure, "Department of Revenue", "mail notice describing order, property and area", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b", some 2⟩, [⟨.procedure, "Department of Revenue", "publish notice in newspaper in two publications", [], [], "first within 10 days of order", "", "", [], ""⟩,
        ⟨.effect, "newspaper publication", "deemed complete five days after last publication", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "affected person", "appeal period commences day after publication completion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 3⟩, [⟨.procedure, "Department of Revenue", "serve other orders by mailing certified copy", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s306_815 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.prohibition, "political subdivision or municipality", "impose tax or fee on estate transfer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.definition, "tax or fee upon transfer", "excludes fees not on act of transferring", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.exemption, "fee under ORS 203.148", "exempt from subsection 1", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 3⟩, [⟨.exemption, "pre-March 31 1997 tax", "exempt from subsection 1", [], [], "in effect on March 31 1997", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5", some 4⟩, [⟨.exemption, "transfer tax or fee", "exempt from subsection 1", ["ORS 205.323 fee under $107"], [], "", "under $107", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def all : List Coverage := [c_s306_005, c_s306_113, c_s306_115, c_s306_117, c_s306_120, c_s306_125, c_s306_126, c_s306_132, c_s306_135, c_s306_150, c_s306_152, c_s306_220, c_s306_245, c_s306_255, c_s306_265, c_s306_350, c_s306_353, c_s306_356, c_s306_359, c_s306_805, c_s306_815]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s306_005, c_s306_113, c_s306_115, c_s306_117, c_s306_120, c_s306_125, c_s306_126, c_s306_132, c_s306_135, c_s306_150, c_s306_152, c_s306_220, c_s306_245, c_s306_255, c_s306_265, c_s306_350, c_s306_353, c_s306_356, c_s306_359, c_s306_805, c_s306_815].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T306.N0
