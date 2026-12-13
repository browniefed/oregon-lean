import UsLaw.Kernel.Norm
import States.OR.Code.T391.S0

namespace States.OR.Rules.Code.T391.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T391.«s391.090»
noncomputable abbrev x1 : Sec := States.OR.Code.T391.«s391.110»
noncomputable abbrev x2 : Sec := States.OR.Code.T391.«s391.120»
noncomputable abbrev x3 : Sec := States.OR.Code.T391.«s391.125»
noncomputable abbrev x4 : Sec := States.OR.Code.T391.«s391.130»
noncomputable abbrev x5 : Sec := States.OR.Code.T391.«s391.140»
noncomputable abbrev x6 : Sec := States.OR.Code.T391.«s391.150»
noncomputable abbrev x7 : Sec := States.OR.Code.T391.«s391.301»
noncomputable abbrev x8 : Sec := States.OR.Code.T391.«s391.306»
noncomputable abbrev x9 : Sec := States.OR.Code.T391.«s391.311»
noncomputable abbrev x10 : Sec := States.OR.Code.T391.«s391.500»
noncomputable abbrev x11 : Sec := States.OR.Code.T391.«s391.510»
noncomputable abbrev x12 : Sec := States.OR.Code.T391.«s391.520»
noncomputable abbrev x13 : Sec := States.OR.Code.T391.«s391.530»
noncomputable abbrev x14 : Sec := States.OR.Code.T391.«s391.540»
noncomputable abbrev x15 : Sec := States.OR.Code.T391.«s391.550»
noncomputable abbrev x16 : Sec := States.OR.Code.T391.«s391.560»
noncomputable abbrev x17 : Sec := States.OR.Code.T391.«s391.570»
noncomputable abbrev x18 : Sec := States.OR.Code.T391.«s391.580»
noncomputable abbrev x19 : Sec := States.OR.Code.T391.«s391.590»
noncomputable abbrev x20 : Sec := States.OR.Code.T391.«s391.600»
noncomputable abbrev x21 : Sec := States.OR.Code.T391.«s391.605»
noncomputable abbrev x22 : Sec := States.OR.Code.T391.«s391.610»
noncomputable abbrev x23 : Sec := States.OR.Code.T391.«s391.620»
noncomputable abbrev x24 : Sec := States.OR.Code.T391.«s391.630»
noncomputable abbrev x25 : Sec := States.OR.Code.T391.«s391.640»
noncomputable abbrev x26 : Sec := States.OR.Code.T391.«s391.650»
noncomputable abbrev x27 : Sec := States.OR.Code.T391.«s391.660»

noncomputable def c_s391_090 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.purpose, "Legislative Assembly", "light rail provides public infrastructure framework", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.purpose, "Legislative Assembly", "light rail increases transportation efficiency and economy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/c", some 3⟩, [⟨.purpose, "Legislative Assembly", "light rail alleviates congestion and reduces pollution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/d", some 4⟩, [⟨.purpose, "Legislative Assembly", "light rail creates metropolitan employment opportunities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 5⟩, [⟨.purpose, "Legislative Assembly", "state and local funding encourages federal matching", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 6⟩, [⟨.purpose, "Legislative Assembly", "use of lottery proceeds is appropriate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 7⟩, [⟨.purpose, "Legislative Assembly", "insure funding for Westside light rail project", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s391_110 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "transportation infrastructure supports economic growth and livability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.purpose, "Legislative Assembly", "surface transportation must balance highways with transit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.duty, "Legislative Assembly", "establish Regional Light Rail Extension Construction Fund", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s391_120 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.establishment, "State Treasury", "Regional Light Rail Extension Construction Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Department of Transportation", "all fund moneys continuously appropriated", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "fund interest", "accrues to fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.permission, "Department of Transportation", "expend fund moneys for light rail extensions", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Director of Transportation", "enter agreements committing fund moneys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a", some 2⟩, [⟨.effect, "Westside corridor", "authorized light rail project extension", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/b", some 3⟩, [⟨.effect, "Interstate 5 North corridor", "authorized light rail project extension", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/c", some 4⟩, [⟨.effect, "Interstate 205 corridor", "authorized light rail project extension", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/d", some 5⟩, [⟨.effect, "Milwaukie corridor", "authorized light rail project extension", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/e", some 6⟩, [⟨.effect, "Barbur corridor", "authorized light rail project extension", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/f", some 7⟩, [⟨.effect, "Lake Oswego corridor", "authorized light rail project extension", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/g", some 8⟩, [⟨.effect, "branches to Banfield corridor", "authorized light rail project extension", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/h", some 9⟩, [⟨.effect, "branches to designated corridors", "authorized light rail project extension", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 10⟩, [], true⟩,
    ⟨⟨x2, "3/a", some 11⟩, [⟨.duty, "Director of Transportation", "determine all approvals are in place", [], [], "before fund expenditure", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b", some 12⟩, [⟨.duty, "Director of Transportation", "determine funding assurances and matching agreement", [], [], "before fund expenditure", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/c", some 13⟩, [⟨.duty, "Director of Transportation", "determine committee certified regional priority", [], [], "before fund expenditure", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/d", some 14⟩, [⟨.duty, "Director of Transportation", "determine state participation and funding obligation", [], [], "before fund expenditure", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 15⟩, [⟨.effect, "unexpended project moneys", "remain in fund for other projects", [], ["federal moneys"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 16⟩, [⟨.duty, "Director of Transportation", "certify unobligated balance from ORS 391.130", [], [], "on or before August 31 annually", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "credit unobligated balance to development fund", ["director certifies unobligated balance"], [], "on or before September 15", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6", some 17⟩, [⟨.duty, "Director of Transportation", "certify unobligated balance to revert", ["all projects completed and resolved"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "7", some 18⟩, [⟨.definition, "obligated", "needed for committed agreements or bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "8", some 19⟩, [⟨.power, "Department of Transportation", "deduct fund administration costs", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s391_125 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.establishment, "State Treasury", "Regional Light Rail Extension Bond Account", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director of Transportation", "transfer sufficient moneys to bond account", ["bonds principal or interest due"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.appropriation, "State Treasury", "bond account moneys continuously appropriated", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasury", "retain investment earnings to pay bonds", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s391_130 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.appropriation, "State Treasury", "allocate $8 million from development fund", [], [], "each fiscal year from 1991", "$8 million", "", [], ""⟩,
        ⟨.appropriation, "State Treasury", "allocate $10 million from development fund", [], [], "each fiscal year after bonds", "$10 million", "", [], ""⟩,
        ⟨.duty, "Director of Transportation", "certify allotted funds exceeding debt service", [], [], "after bonds first issued", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "return certified excess to development fund", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "transfer allocations to construction fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [], true⟩,
    ⟨⟨x4, "2/a", some 2⟩, [⟨.purpose, "annual construction fund transfers", "funding Westside corridor extension", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b", some 3⟩, [⟨.purpose, "annual construction fund transfers", "paying revenue bonds principal and interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 4⟩, [⟨.procedure, "State Treasurer", "satisfy allocation when net proceeds received", [], ["subsection (4) of this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 5⟩, [], true⟩,
    ⟨⟨x4, "4/a", some 6⟩, [⟨.effect, "lottery net proceeds", "excludes prizes and lottery expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4/b", some 7⟩, [⟨.effect, "lottery net proceeds", "excludes revenues applied under ORS 461.543", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 8⟩, [], true⟩,
    ⟨⟨x4, "5/a", some 9⟩, [⟨.procedure, "State Treasurer", "cease transfers when certified no longer necessary", ["fund sufficient for commitments and bonds"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5/b", some 10⟩, [⟨.procedure, "State Treasurer", "cease transfers when certified no longer necessary", ["Westside corridor completed and resolved"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6", some 11⟩, [⟨.duty, "Director of Transportation", "deliver certification copy to Governor and Treasurer", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "credit received moneys to development fund", [], [], "upon receipt of certification", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s391_140 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [⟨.duty, "State Treasurer", "issue revenue bonds under chapter 286A", [], [], "", "up to $115 million principal", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [⟨.duty, "State Treasurer", "issue revenue bonds for issuance costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/c", some 3⟩, [⟨.duty, "State Treasurer", "issue revenue bonds for necessary reserves", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 4⟩, [⟨.duty, "Director of Transportation", "submit written requests to issue bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 5⟩, [⟨.purpose, "bond proceeds", "finance Westside project, costs, and reserves", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 6⟩, [⟨.effect, "revenue bonds", "secured equally by pledged fund moneys", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "revenue bonds", "not general obligation of state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 7⟩, [⟨.duty, "Director of Transportation", "pay principal and interest from bond account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6", some 8⟩, [⟨.exemption, "revenue bond interest", "exempt from state personal income taxation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "7", some 9⟩, [⟨.duty, "State Treasurer", "deposit bond proceeds in segregated subaccount", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Director of Transportation", "disburse subaccount moneys upon written request", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s391_150 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "Department and district", "jointly manage Westside project construction", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department and district", "provide district manages right of way", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department and district", "provide department manages highway improvements", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department and district", "describe responsibilities in memorandum or agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "managing agencies", "develop procedures for Oregon businesses competition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.duty, "managing agencies", "seek cooperation of contracting associations", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "managing agencies", "implement project information programs for businesses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [⟨.duty, "managing agencies", "encourage disadvantaged business enterprises to participate", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s391_301 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.effect, "Columbia River Compact", "adopted, ratified, and declared state law", [], [], "upon becoming effective under Article XXII", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s391_306 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.establishment, "States of Oregon and Washington", "establish Columbia River Light Rail Transit Authority", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "Authority", "body corporate and politic with specified powers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1", some 0⟩, [⟨.definition, "C-TRAN", "Clark County Public Transportation Benefit Authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.definition, "Major feeder system", "connecting bus/transit services by C-TRAN/Tri-Met", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.definition, "Signatory", "State of Oregon or State of Washington", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 3⟩, [⟨.definition, "South North light rail transit line", "light rail connecting Clackamas, Portland, Clark", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 4⟩, [⟨.definition, "Transit facilities", "property necessary/useful for rendering transit service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "6", some 5⟩, [⟨.definition, "Transit service", "transportation of persons/packages by transit facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "7", some 6⟩, [⟨.definition, "Tri-Met", "Tri-County Metropolitan Transportation District", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_1", some 7⟩, [], true⟩,
    ⟨⟨x8, "_1/1", some 8⟩, [⟨.purpose, "Authority", "cause South North light rail transit development", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_1/2", some 9⟩, [⟨.purpose, "Authority", "facilitate operation/maintenance of light rail line", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_1/3", some 10⟩, [⟨.purpose, "Authority", "coordinate C-TRAN/Tri-Met major feeder system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_1/4", some 11⟩, [⟨.purpose, "Authority", "coordinate bi-state bus and transit facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_1/5", some 12⟩, [⟨.purpose, "Authority", "serve other authorized regional transit purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_2", some 13⟩, [], true⟩,
    ⟨⟨x8, "_2/1", some 14⟩, [⟨.power, "Authority", "sue and be sued", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_2/2", some 15⟩, [⟨.power, "Authority", "adopt rules not inconsistent with compact/constitutions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_2/2/a", some 16⟩, [⟨.power, "Authority", "adopt rules governing activities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_2/2/b", some 17⟩, [⟨.power, "Authority", "adopt rules adding specificity to powers/duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_2/2/c", some 18⟩, [⟨.power, "Authority", "adopt rules interpreting applicable legislation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_2/2/d", some 19⟩, [⟨.power, "Authority", "adopt rules resolving multi-state legal inconsistencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_2/3", some 20⟩, [⟨.power, "Authority", "acquire limited property rights for construction", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Authority", "own real property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_2/4", some 21⟩, [⟨.power, "Authority", "receive and accept funds and properties", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Authority", "commingle and expend funds across fiscal periods", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_2/5", some 22⟩, [⟨.power, "Authority", "disburse funds and make grants/loans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_2/6", some 23⟩, [], true⟩,
    ⟨⟨x8, "_2/6/a", some 24⟩, [⟨.power, "Authority", "agree with C-TRAN/Tri-Met for transit services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_2/6/b", some 25⟩, [⟨.power, "Authority", "agree with public/private entities for construction", [], ["matters specified in paragraph (a)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_2/6/c", some 26⟩, [⟨.power, "Authority", "agree for bridge and tunnel construction", [], ["matters specified in paragraph (a)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_2/6/d", some 27⟩, [⟨.power, "Authority", "agree with C-TRAN/Tri-Met for maintenance/operation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_2/6/e", some 28⟩, [⟨.power, "Authority", "agree with C-TRAN/Tri-Met for property acquisition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_2/6/f", some 29⟩, [⟨.power, "Authority", "agree to acquire materials, equipment, vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_2/6/g", some 30⟩, [⟨.power, "Authority", "agree with C-TRAN/Tri-Met to implement decisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_2/7", some 31⟩, [⟨.power, "Authority", "delegate powers and duties to governmental agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_2/8", some 32⟩, [⟨.power, "Authority", "resolve C-TRAN and Tri-Met disputes", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Authority", "require capital improvements from C-TRAN/Tri-Met", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_2/9", some 33⟩, [⟨.power, "Authority", "encourage and assist development along line", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_2/10", some 34⟩, [⟨.power, "Authority", "perform necessary and incidental functions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_2/11", some 35⟩, [⟨.power, "Authority", "exercise additional powers conferred by Congress/signatories", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_3", some 36⟩, [⟨.establishment, "Authority", "governed by six-member board of directors", [], [], "", "6 directors", "", [], ""⟩,
        ⟨.power, "C-TRAN and Tri-Met governing bodies", "appoint three directors each", [], [], "", "3 directors each", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_4", some 37⟩, [⟨.procedure, "board members", "serve terms of four years", [], ["terminated earlier by appointing transit agency"], "4 years", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_5", some 38⟩, [⟨.exemption, "directors", "serve without compensation", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "directors", "be reimbursed for necessary incurred expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_6", some 39⟩, [⟨.power, "board of directors", "provide by rule for organization/procedure", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board of directors", "biennially elect chairperson for two-year term", [], [], "2 years", "", "", [], ""⟩,
        ⟨.procedure, "board of directors", "hold meetings as frequently as required", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board of directors", "keep minutes of meetings", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board of directors", "adopt rules governing meetings and transactions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_7", some 40⟩, [⟨.prohibition, "Authority", "hire administrative staff", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "C-TRAN and Tri-Met", "provide administrative staff support by agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_8", some 41⟩, [⟨.effect, "four directors", "constitute a quorum", [], [], "", "4 directors", "", [], ""⟩,
        ⟨.effect, "board action", "requires affirmative vote of majority present", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_9", some 42⟩, [], true⟩,
    ⟨⟨x8, "_9/1", some 43⟩, [], true⟩,
    ⟨⟨x8, "_9/1/a", some 44⟩, [⟨.prohibition, "director", "be financially interested in board contracts/property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_9/1/b", some 45⟩, [⟨.prohibition, "director", "solicit or accept money for services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_9/1/c", some 46⟩, [⟨.prohibition, "director", "offer value for appointment or promotion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_9/2", some 47⟩, [⟨.penalty, "violating director", "forfeit office in discretion of board", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board", "declare void contracts made in contravention", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "federal or state law", "applicability not abrogated or limited", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_10", some 48⟩, [⟨.duty, "board of directors", "publish financial plans and annual budgets", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "board of directors", "publish other public reports and information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_11", some 49⟩, [], true⟩,
    ⟨⟨x8, "_11/1", some 50⟩, [⟨.duty, "Authority", "annually determine cost contributions from transit agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_11/2", some 51⟩, [⟨.power, "Authority", "levy annual assessment on transit agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_12", some 52⟩, [], true⟩,
    ⟨⟨x8, "_12/1", some 53⟩, [⟨.duty, "Authority", "enter into financing plan agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_12/1/a", some 54⟩, [⟨.permission, "financing plan agreement", "specify each party's obligation per segment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_12/1/b", some 55⟩, [⟨.permission, "financing plan agreement", "limit liability of transit agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_12/1/c", some 56⟩, [⟨.permission, "financing plan agreement", "provide for interim financing and guarantees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_12/1/d", some 57⟩, [⟨.permission, "financing plan agreement", "provide for payment and reimbursement obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_12/2", some 58⟩, [⟨.right, "C-TRAN and Tri-Met", "retain full power to pledge funds", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "financing plan agreement", "shall not create lien on funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_12/3", some 59⟩, [⟨.duty, "C-TRAN and Tri-Met", "enter into Full Funding Grant Agreements", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Authority", "cause transit line design matching grant agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_12/4", some 60⟩, [⟨.power, "Authority, C-TRAN, Tri-Met", "amend financing plan agreement", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Authority, C-TRAN, Tri-Met", "obtain consent of private entity if required", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_13", some 61⟩, [], true⟩,
    ⟨⟨x8, "_13/1", some 62⟩, [⟨.duty, "C-TRAN", "hold harmless and indemnify from negligence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_13/2", some 63⟩, [⟨.duty, "Tri-Met", "hold harmless and indemnify from negligence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_13/3", some 64⟩, [⟨.duty, "Authority", "hold harmless and indemnify from negligence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_14", some 65⟩, [⟨.power, "C-TRAN and Tri-Met", "establish and collect fares for districts", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Authority", "honor paid fares for passage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_15", some 66⟩, [⟨.power, "board of directors", "self-insure or purchase insurance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_16", some 67⟩, [], false⟩,
    ⟨⟨x8, "_16/1", some 68⟩, [⟨.purpose, "Authority and board", "perform public purpose and essential function", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "Authority and board", "exempt from taxes or assessments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_16/2", some 69⟩, [], true⟩,
    ⟨⟨x8, "_16/2/a", some 70⟩, [⟨.effect, "C-TRAN and Tri-Met", "remain subject to own state's taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_16/2/b", some 71⟩, [⟨.effect, "C-TRAN", "subject to Oregon taxes like Tri-Met", [], [], "", "", "Oregon", [], ""⟩], true⟩,
    ⟨⟨x8, "_16/2/c", some 72⟩, [⟨.effect, "Tri-Met", "subject to Washington taxes like C-TRAN", [], [], "", "", "Washington", [], ""⟩], true⟩,
    ⟨⟨x8, "_17", some 73⟩, [⟨.effect, "laws of respective states", "continue to apply to in-state activities", [], ["made inapplicable by legislative action"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_17/1", some 74⟩, [⟨.effect, "Federal Administrative Procedures Act", "applies generally and exclusively to Authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_17/2", some 75⟩, [⟨.effect, "Federal Miller Act", "applies generally and exclusively to Authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_17/3", some 76⟩, [⟨.effect, "Federal prevailing wage law", "applies generally and exclusively to Authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_17/4", some 77⟩, [⟨.effect, "disadvantaged business enterprise rules", "apply generally and exclusively to Authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_17/5", some 78⟩, [⟨.effect, "Federal competitive bidding laws", "apply generally and exclusively to Authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_17/6", some 79⟩, [⟨.effect, "ORS 30.260 to 30.300", "applies generally and exclusively to Authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_18", some 80⟩, [], false⟩,
    ⟨⟨x8, "_18/1", some 81⟩, [⟨.effect, "United States District Courts", "have concurrent original jurisdiction and enforce subpoenas", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "party in state court", "may remove action under 28 USC 1446", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_18/2", some 82⟩, [⟨.effect, "inconsistent federal/state laws", "amended to eliminate inconsistencies with compact", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_19", some 83⟩, [⟨.effect, "provisions of compact", "are severable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_20", some 84⟩, [⟨.effect, "compact", "takes effect upon ratification, adoption, appointments", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56, some 57, some 58, some 59, some 60, some 61, some 62, some 63, some 64, some 65, some 66, some 67, some 68, some 69, some 70, some 71, some 72, some 73, some 74, some 75, some 76, some 77, some 78, some 79, some 80, some 81, some 82, some 83, some 84]⟩

noncomputable def c_s391_311 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.right, "mass transit district", "retains powers under ORS 267.010 to 267.394", ["consistent with compact"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.power, "Washington mass transit agency", "may exercise ORS 267.010 to 267.394 powers", ["consistent with compact"], [], "", "", "Oregon", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s391_500 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [⟨.purpose, "Legislative Assembly", "provide methods of financing mass transit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [⟨.purpose, "Legislative Assembly", "financing method is in public interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 3⟩, [⟨.purpose, "Legislative Assembly", "create authority providing mass transit assistance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 4⟩, [⟨.effect, "ORS 267.227 and 391.500 to 391.660", "shall be liberally construed", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s391_510 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [], true⟩,
    ⟨⟨x11, "1", some 0⟩, [⟨.definition, "Acquire or acquisition", "acquisition, equipment, improvement, extension of transit facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.definition, "Authority", "Oregon Mass Transportation Financing Authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.definition, "Board", "members of authority created in ORS 391.520", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 3⟩, [⟨.definition, "District", "mass transit district under ORS 267.010-267.394", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 4⟩, [⟨.definition, "Finance or financing", "issuing revenue bonds providing assistance to districts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6", some 5⟩, [⟨.definition, "Financial assistance", "providing methods of financing transit facility costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "7", some 6⟩, [⟨.definition, "Mass transit facility or facilities", "property constituting district mass transit system", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s391_520 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.establishment, "Oregon Mass Transportation Financing Authority", "created as state public instrumentality", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "authority's exercise of powers", "is performance of essential public function", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "authority", "composed of named officials and district representatives", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s391_530 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.duty, "members", "select chairperson from among themselves", [], [], "", "", "", [], ""⟩,
        ⟨.power, "members", "select necessary officers", [], [], "", "", "", [], ""⟩,
        ⟨.power, "any member", "call meeting of board", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "majority of members", "constitutes quorum for all purposes", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "members of authority", "receive compensation for services", [], [], "", "", "", [], ""⟩,
        ⟨.right, "members of authority", "necessary expenses incurred in duty discharge", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s391_540 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.power, "Oregon Mass Transportation Financing Authority", "adopt and amend bylaws", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Mass Transportation Financing Authority", "elect secretary who need not be member", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "secretary", "perform duties designated by board", [], [], "", "", "", [], ""⟩,
        ⟨.power, "secretary", "give certificates under official authority seal", [], [], "", "", "", [], ""⟩,
        ⟨.right, "all persons", "rely on secretary's official certificates", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s391_550 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [], true⟩,
    ⟨⟨x15, "1", some 0⟩, [⟨.power, "Oregon Mass Transportation Financing Authority", "have perpetual succession as public instrumentality", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.power, "Oregon Mass Transportation Financing Authority", "sue and be sued in court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.power, "Oregon Mass Transportation Financing Authority", "have, use and alter corporate seal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 3⟩, [⟨.power, "Oregon Mass Transportation Financing Authority", "maintain office at designated places", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5", some 4⟩, [⟨.power, "Oregon Mass Transportation Financing Authority", "acquire, finance, lease, dispose of facilities; contract", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Mass Transportation Financing Authority", "allow facility title to remain in district", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "district", "operate financed facility except as lessor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "6", some 5⟩, [⟨.power, "Oregon Mass Transportation Financing Authority", "lease or sell facilities to district", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Mass Transportation Financing Authority", "charge and collect rent or payments", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Mass Transportation Financing Authority", "terminate lease or sales agreement upon default", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Mass Transportation Financing Authority", "include renewal, purchase or conveyance options", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "7", some 6⟩, [⟨.power, "Oregon Mass Transportation Financing Authority", "issue bonds up to $250 million par", [], [], "", "maximum $250 million par", "", [], ""⟩,
        ⟨.power, "Oregon Mass Transportation Financing Authority", "refund bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "8", some 7⟩, [⟨.power, "Oregon Mass Transportation Financing Authority", "employ or contract with agencies for personnel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "9", some 8⟩, [⟨.power, "Oregon Mass Transportation Financing Authority", "receive loans or grants from public agencies", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Mass Transportation Financing Authority", "receive grants, gifts, contributions from any source", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "10", some 9⟩, [⟨.power, "Oregon Mass Transportation Financing Authority", "refund outstanding district obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "11", some 10⟩, [⟨.power, "Oregon Mass Transportation Financing Authority", "pledge district obligations as bond security", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "12", some 11⟩, [⟨.power, "Oregon Mass Transportation Financing Authority", "make loans to district for financial assistance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "13", some 12⟩, [⟨.power, "Oregon Mass Transportation Financing Authority", "do things necessary to carry out purposes", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s391_560 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.duty, "Oregon Mass Transportation Financing Authority", "set lease term at least longest bond maturity", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Mass Transportation Financing Authority", "provide adequate pledged revenues for bond payments", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board", "create and maintain depreciation reserves and accounts", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s391_570 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.power, "board", "issue bonds as serial, term, or combination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/a", some 1⟩, [⟨.power, "Oregon Mass Transportation Financing Authority", "execute and deliver bonds at any time", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b", some 2⟩, [⟨.power, "board", "set bond form, denominations, terms, maturities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/c", some 3⟩, [⟨.power, "board", "issue fully registered or registerable bearer bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/d", some 4⟩, [⟨.power, "board", "provide conversion privileges and installment payments", [], [], "not exceeding 40 years", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/e", some 5⟩, [⟨.power, "board", "set payment time, place and evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/f", some 6⟩, [⟨.power, "board", "make bonds optionally redeemable prior to maturity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/g", some 7⟩, [⟨.power, "board", "authorize execution by manual or facsimile signatures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/h", some 8⟩, [⟨.power, "board", "include other provisions not inconsistent with law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 9⟩, [⟨.power, "board", "sell bonds at price, manner, time determined", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board", "publish notice of intent to sell bonds", [], [], "at least two days prior", "", "", [], ""⟩,
        ⟨.effect, "bond issuance for one purpose", "does not preclude issuing other bonds", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "bond issuance for one purpose", "protect prior pledges in subsequent bond proceedings", [], [], "", "", "", [], ""⟩,
        ⟨.power, "bond issuance for one purpose", "issue refunding bonds", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "authority bonds and interest coupons", "are negotiable instruments", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s391_580 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.duty, "Oregon Mass Transportation Financing Authority", "secure bonds solely by pledged revenues or proceeds", [], [], "", "", "", [], ""⟩,
        ⟨.power, "district board", "pledge tax revenues to secure authority bonds", [], [], "", "", "", [], ""⟩,
        ⟨.power, "district board", "reserve right to pledge taxes on parity", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "parity bonds", "equally and ratably secured without preference", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "district tax pledge", "not considered incurring bonded indebtedness", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "pledge under section", "valid, binding, immediately subject to lien", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "lien of pledge", "valid and binding against all claimant persons", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board", "include specified agreements in bond resolution or indenture", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "pledge and agreement", "continues effective until bonds fully paid", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s391_590 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.effect, "authority bonds", "not debt, liability, or state general obligation", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "authority bonds", "payable solely from pledged income, revenues, assets", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Mass Transportation Financing Authority", "include required non-obligation statement on bond face", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s391_600 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.exemption, "authority income and property", "exempt from all state taxation", [], [], "", "", "to extent permitted by Constitution", [], ""⟩,
        ⟨.effect, "authority bonds", "deemed securities of state instrumentality or subdivision", [], [], "", "", "Oregon Securities Law", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.exemption, "interest on authority bonds", "exempt from state income taxes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s391_605 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.prohibition, "metropolitan service district", "take transfer of mass transit district system", ["authority bonds outstanding"], ["repayment plan approved by officials"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/a", some 1⟩, [⟨.power, "chairperson of OTC or designee", "approve repayment plan for system transfer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/b", some 2⟩, [⟨.power, "State Treasurer or designee", "approve repayment plan for system transfer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/c", some 3⟩, [⟨.power, "chairperson of OIC or designee", "approve repayment plan for system transfer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 4⟩, [⟨.prohibition, "approving persons", "refuse transfer except for financial effect reasons", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s391_610 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.duty, "Oregon Mass Transportation Financing Authority", "pay expenses solely from provided funds", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Mass Transportation Financing Authority", "borrow moneys from districts for initial expenses", [], [], "", "", "", [], ""⟩,
        ⟨.power, "districts", "lend money to authority for initial expenses", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "Oregon Mass Transportation Financing Authority", "pay application expenses from bond proceeds", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s391_620 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.prohibition, "Oregon Mass Transportation Financing Authority", "convey facility rights to district before full payment", [], ["adequate provision for bond payment made"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s391_630 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.power, "Oregon Mass Transportation Financing Authority", "invest surplus moneys in permitted investments", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s391_640 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.permission, "state, municipalities, financial institutions, fiduciaries", "invest funds in authority bonds", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s391_650 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.effect, "invalid provision of Act", "severable from remaining provisions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s391_660 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.other, "Legislative Assembly", "name Act Oregon Mass Transportation Financing Act", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s391_090, c_s391_110, c_s391_120, c_s391_125, c_s391_130, c_s391_140, c_s391_150, c_s391_301, c_s391_306, c_s391_311, c_s391_500, c_s391_510, c_s391_520, c_s391_530, c_s391_540, c_s391_550, c_s391_560, c_s391_570, c_s391_580, c_s391_590, c_s391_600, c_s391_605, c_s391_610, c_s391_620, c_s391_630, c_s391_640, c_s391_650, c_s391_660]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s391_090, c_s391_110, c_s391_120, c_s391_125, c_s391_130, c_s391_140, c_s391_150, c_s391_301, c_s391_306, c_s391_311, c_s391_500, c_s391_510, c_s391_520, c_s391_530, c_s391_540, c_s391_550, c_s391_560, c_s391_570, c_s391_580, c_s391_590, c_s391_600, c_s391_605, c_s391_610, c_s391_620, c_s391_630, c_s391_640, c_s391_650, c_s391_660].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T391.N0
