import UsLaw.Kernel.Norm
import States.OR.Code.T289.S0

namespace States.OR.Rules.Code.T289.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T289.«s289.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T289.«s289.010»
noncomputable abbrev x2 : Sec := States.OR.Code.T289.«s289.100»
noncomputable abbrev x3 : Sec := States.OR.Code.T289.«s289.105»
noncomputable abbrev x4 : Sec := States.OR.Code.T289.«s289.110»
noncomputable abbrev x5 : Sec := States.OR.Code.T289.«s289.115»
noncomputable abbrev x6 : Sec := States.OR.Code.T289.«s289.120»
noncomputable abbrev x7 : Sec := States.OR.Code.T289.«s289.125»
noncomputable abbrev x8 : Sec := States.OR.Code.T289.«s289.130»
noncomputable abbrev x9 : Sec := States.OR.Code.T289.«s289.200»
noncomputable abbrev x10 : Sec := States.OR.Code.T289.«s289.205»
noncomputable abbrev x11 : Sec := States.OR.Code.T289.«s289.210»
noncomputable abbrev x12 : Sec := States.OR.Code.T289.«s289.215»
noncomputable abbrev x13 : Sec := States.OR.Code.T289.«s289.220»
noncomputable abbrev x14 : Sec := States.OR.Code.T289.«s289.225»
noncomputable abbrev x15 : Sec := States.OR.Code.T289.«s289.230»
noncomputable abbrev x16 : Sec := States.OR.Code.T289.«s289.235»
noncomputable abbrev x17 : Sec := States.OR.Code.T289.«s289.240»
noncomputable abbrev x18 : Sec := States.OR.Code.T289.«s289.250»

noncomputable def c_s289_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.definition, "Authority", "Oregon Facilities Authority created by chapter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.definition, "Bonds or revenue bonds", "revenue bonds defined in ORS 286A.001", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x0, "1/c/A", some 4⟩, [⟨.definition, "Cost", "cost of project construction, acquisition, property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/c/B", some 5⟩, [⟨.definition, "Cost", "cost of building demolition and land acquisition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/c/C", some 6⟩, [⟨.definition, "Cost", "cost of machinery and equipment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/c/D", some 7⟩, [⟨.definition, "Cost", "financing charges, interest, reserves, additions, improvements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/c/E", some 8⟩, [⟨.definition, "Cost", "architectural, engineering, financial, legal services, studies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/c/F", some 9⟩, [⟨.definition, "Cost", "management, operation, funding of qualified program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/c/G", some 10⟩, [⟨.definition, "Cost", "other necessary or incident project expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/d", some 11⟩, [⟨.definition, "Cultural institution", "public or nonprofit cultural enrichment institution", [], ["schools", "religious institutions"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/e", some 12⟩, [⟨.definition, "Health care institution", "public or nonprofit health care services organization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/f", some 13⟩, [⟨.definition, "Housing institution", "public or nonprofit low-income housing organization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/g", some 14⟩, [⟨.definition, "Institution", "enumerated cultural, health, educational, nonprofit entities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/h", some 15⟩, [⟨.definition, "Institution for higher education", "public or nonprofit post-secondary educational institution", [], ["schools", "religious institutions"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/i", some 16⟩, [⟨.definition, "Institution for prekindergarten through grade 12 education", "prenatal-12 public or nonprofit educational institution", [], ["schools", "religious institutions"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/j", some 17⟩, [⟨.definition, "Nonprofit", "section 501(c)(3) tax-exempt institution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/k/A", some 19⟩, [], true⟩,
    ⟨⟨x0, "1/k/A/i", some 20⟩, [⟨.definition, "Project", "costs for higher ed, preK-12, disability facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/k/A/ii", some 21⟩, [⟨.definition, "Project", "costs for housing institution structures and facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/k/A/iii", some 22⟩, [⟨.definition, "Project", "costs for cultural institution structures and resources", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/k/A/iv", some 23⟩, [⟨.definition, "Project", "costs for health care institution facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/k/A/v", some 24⟩, [⟨.definition, "Project", "costs for other specified nonprofit facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/k/A/vi", some 25⟩, [⟨.definition, "Project", "costs to manage qualified program or deficits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/k/B", some 26⟩, [⟨.definition, "Project", "jointly undertaken projects by participating institutions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/k/C", some 27⟩, [⟨.definition, "Project", "excludes facilities for sectarian instruction or divinity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/L", some 28⟩, [], true⟩,
    ⟨⟨x0, "1/L/A", some 29⟩, [⟨.definition, "Qualified program", "tax-exempt revenue bond financed program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/L/B", some 30⟩, [⟨.definition, "Qualified program", "federal tax credit subsidized financing program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/m", some 31⟩, [⟨.definition, "School for persons with disabilities", "accredited school serving at least 70% disabled", [], ["schools", "religious institutions"], "", "70 percent", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 32⟩, [], true⟩,
    ⟨⟨x0, "2/a", some 33⟩, [⟨.definition, "within this state", "headquarters or primary business in Oregon", [], [], "", "", "institution", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b", some 34⟩, [⟨.definition, "within this state", "owns or operates facilities in Oregon", [], [], "", "", "institution", [], ""⟩], true⟩,
    ⟨⟨x0, "2/c", some 35⟩, [⟨.definition, "within this state", "owned, controlled by, or affiliated institution", [], [], "", "", "institution", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 38⟩, [], true⟩,
    ⟨⟨x0, "3/a", some 39⟩, [⟨.definition, "within this state", "structure to be financed located in Oregon", [], [], "", "", "project", [], ""⟩], true⟩,
    ⟨⟨x0, "3/b", some 40⟩, [⟨.definition, "within this state", "structure financed primarily benefiting Oregon institution", [], [], "", "", "project", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 38, some 39, some 40]⟩

noncomputable def c_s289_010 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "advance housing, education, culture through bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.purpose, "state", "exercise additional nonexclusive powers under chapter", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s289_100 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.establishment, "Oregon Facilities Authority", "created as public instrumentality", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.duty, "State Treasurer", "appoint seven resident authority members", [], [], "", "7 members", "", [], ""⟩,
        ⟨.effect, "authority members", "serve at pleasure of State Treasurer", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "appoint finance and construction experts", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "State Treasurer", "appoint over four from same party", [], [], "", "4 members", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.duty, "State Treasurer", "appoint successor for four-year term", [], [], "", "4 years", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.duty, "State Treasurer", "appoint individual for remainder of unexpired term", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s289_105 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.duty, "participating institution", "request eligible project by board majority vote", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s289_110 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.power, "state", "enter agreements to lend bond proceeds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.power, "state", "lease and sublease eligible projects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/c", some 3⟩, [⟨.power, "state", "pledge or assign eligible project revenues", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/d", some 4⟩, [⟨.power, "state", "mortgage or encumber eligible projects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/e", some 5⟩, [⟨.power, "state", "contract and act to execute chapter powers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/f", some 6⟩, [⟨.power, "state", "contract with institutions for project facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/g", some 7⟩, [⟨.power, "state", "accept federal loans or grants for projects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 8⟩, [], true⟩,
    ⟨⟨x4, "2/a", some 9⟩, [⟨.duty, "state", "set lease rents sufficient to pay bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b", some 10⟩, [], true⟩,
    ⟨⟨x4, "2/b/A", some 11⟩, [⟨.duty, "lessee or sublessee", "pay operation, maintenance, and insurance expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b/B", some 12⟩, [⟨.duty, "lessee or sublessee", "pay taxes and special assessments levied", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 13⟩, [⟨.duty, "state", "impose ad valorem taxes on project property", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s289_115 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], true⟩,
    ⟨⟨x5, "1", some 0⟩, [⟨.power, "Oregon Facilities Authority", "acquire, construct, hold, contract for projects", [], [], "", "", "within this state", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.power, "Oregon Facilities Authority", "sell and convey eligible project properties", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "state", "convey properties impairing bondholder rights", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s289_120 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.prohibition, "state", "operate eligible project as a business", [], ["ORS 289.115 (2)"], "", "", "", [], ""⟩,
        ⟨.prohibition, "state", "expend non-project or unauthorized funds on projects", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s289_125 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "Oregon Facilities Authority", "adopt project eligibility standards by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [⟨.purpose, "Oregon Facilities Authority", "support projects increasing affordable housing units", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [⟨.purpose, "Oregon Facilities Authority", "expand educational resources in state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/c", some 3⟩, [⟨.purpose, "Oregon Facilities Authority", "expand cultural resources in state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 4⟩, [⟨.duty, "Oregon Facilities Authority", "forward eligible project application to Treasurer", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "determine whether to issue revenue bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 5⟩, [⟨.permission, "Oregon Facilities Authority", "treat multiple eligible projects as single project", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 6⟩, [⟨.duty, "Oregon Facilities Authority", "collect specified fees from financing applicant", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "Oregon Facilities Authority", "collect application fee before eligibility determination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 7⟩, [], true⟩,
    ⟨⟨x7, "5/a", some 8⟩, [⟨.definition, "application fee", "fee determined by authority rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5/b", some 9⟩, [⟨.definition, "closing fee", "fee up to 0.5 percent total bond issue", [], [], "", "0.5 percent", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6", some 10⟩, [⟨.duty, "Oregon Facilities Authority", "deposit fees into Oregon Facilities Authority Account", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s289_130 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.establishment, "Oregon Facilities Authority Account", "created separate from General Fund", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "Oregon Facilities Authority Account", "investment account under ORS 293.701 to 293.857", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "account interest", "credited to and deposited in account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Oregon Facilities Authority Account", "continuously appropriated to Oregon Facilities Authority", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "Oregon Facilities Authority", "use account for administrative expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s289_200 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], true⟩,
    ⟨⟨x9, "1/a", some 1⟩, [⟨.power, "State Treasurer", "authorize and issue revenue bonds for projects", ["Treasurer determines bonds should issue"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "State Treasurer", "identify bonds by project; follow chapter 286A", ["Treasurer determines bonds should issue"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [⟨.duty, "State Treasurer", "designate trustee, financial advisor, bond counsel", ["Treasurer determines bonds should issue"], [], "", "", "", [], ""⟩,
        ⟨.effect, "bond counsel agreement", "subject to ORS 286A.130 provisions", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "Oregon Facilities Authority", "agency powers under chapter 286A do not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 3⟩, [⟨.duty, "designated trustee", "furnish financial statements and audit reports", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 4⟩, [⟨.effect, "State Treasurer", "applicable elected representative under IRC 147(f)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 5⟩, [⟨.duty, "State Treasurer", "collect bonded indebtedness data from authority", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s289_205 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.effect, "State Treasurer expenses", "charged against bond proceeds or project revenues", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s289_210 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.power, "State Treasurer", "refund bonds by issuing new bonds", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "State Treasurer", "exchange refunding bonds; apply proceeds to bonds", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s289_215 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.effect, "validity of bonds", "not affected by project proceeding validity", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "recital in bond", "conclusive evidence of validity and regularity", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s289_220 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.power, "State Treasurer", "include covenants limiting powers in bond action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1", some 0⟩, [⟨.power, "State Treasurer", "covenant on rents charged for project properties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.power, "State Treasurer", "covenant on use and disposition of revenues", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.power, "State Treasurer", "covenant on creation and maintenance of sinking funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 3⟩, [⟨.power, "State Treasurer", "covenant on funds for project maintenance, replacement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 4⟩, [⟨.power, "State Treasurer", "covenant on application of bond proceeds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "6", some 5⟩, [⟨.power, "State Treasurer", "covenant on nature of mortgages or encumbrances", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "7", some 6⟩, [⟨.power, "State Treasurer", "covenant on default events, rights, suit conditions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "8", some 7⟩, [⟨.power, "State Treasurer", "covenant on issuing additional bonds or charges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "9", some 8⟩, [⟨.power, "State Treasurer", "covenant on insurance and disposition of moneys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "10", some 9⟩, [⟨.power, "State Treasurer", "covenant on keeping, inspecting, auditing books", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "11", some 10⟩, [⟨.power, "State Treasurer", "covenant on declaring bonds due before maturity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "12", some 11⟩, [⟨.power, "State Treasurer", "covenant on rights upon breach of covenants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "13", some 12⟩, [⟨.power, "State Treasurer", "covenant on appointing trustee, vesting enforcement rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "14", some 13⟩, [⟨.power, "State Treasurer", "covenant on bondholder enforcement terms and conditions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "15", some 14⟩, [⟨.power, "State Treasurer", "covenant on procedure for amending bond authorization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "16", some 15⟩, [⟨.power, "State Treasurer", "covenant on subordinating bond security to other obligations", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s289_225 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], true⟩,
    ⟨⟨x14, "1/a", some 1⟩, [⟨.prohibition, "revenue bonds", "be payable from non-pledged funds", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "State of Oregon", "liability on revenue bonds", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "bondholders", "compel taxing power or enforce against property", [], ["encumbered project property"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/b", some 2⟩, [⟨.prohibition, "revenue bonds", "constitute charge, lien, or encumbrance on property", [], ["encumbered eligible projects"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 3⟩, [⟨.duty, "State of Oregon", "recite bonds payable solely from pledged revenue", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "bond", "does not constitute state debt or credit lending", [], [], "", "", "", [], ""⟩,
        ⟨.right, "bondholders", "enforce covenants made for bond security", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s289_230 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.right, "bondholders or trustee", "enforce rights, subject to contractual limitations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1", some 0⟩, [⟨.right, "bondholders or trustee", "compel state and officers to perform duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.right, "bondholders or trustee", "require state to account as express trustee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.right, "bondholders or trustee", "enjoin unlawful acts or violations of rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 3⟩, [⟨.right, "bondholders or trustee", "bring action upon bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5", some 4⟩, [⟨.right, "bondholders or trustee", "foreclose mortgage or lien; cause property sale", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "6", some 5⟩, [⟨.right, "bondholders or trustee", "exercise cumulative rights without exhaustion", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s289_235 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.power, "state", "lend bond proceeds for eligible projects", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer and authority", "secure loans to assure bond repayment", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s289_240 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "Oregon Facilities Authority", "report operations to Governor, Treasurer, Assembly", [], [], "within 90 days after fiscal year", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.power, "Oregon Facilities Authority", "adopt rules to carry out powers", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s289_250 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.definition, "within the State of Oregon", "within this state under ORS 289.005", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.exemption, "bond interest", "exempt from personal income tax", [], [], "", "", "structures located within Oregon", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s289_005, c_s289_010, c_s289_100, c_s289_105, c_s289_110, c_s289_115, c_s289_120, c_s289_125, c_s289_130, c_s289_200, c_s289_205, c_s289_210, c_s289_215, c_s289_220, c_s289_225, c_s289_230, c_s289_235, c_s289_240, c_s289_250]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s289_005, c_s289_010, c_s289_100, c_s289_105, c_s289_110, c_s289_115, c_s289_120, c_s289_125, c_s289_130, c_s289_200, c_s289_205, c_s289_210, c_s289_215, c_s289_220, c_s289_225, c_s289_230, c_s289_235, c_s289_240, c_s289_250].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T289.N0
