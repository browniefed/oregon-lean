import UsLaw.Kernel.Norm
import States.OR.Code.T705.S0

namespace States.OR.Rules.Code.T705.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T705.«s705.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T705.«s705.105»
noncomputable abbrev x2 : Sec := States.OR.Code.T705.«s705.115»
noncomputable abbrev x3 : Sec := States.OR.Code.T705.«s705.117»
noncomputable abbrev x4 : Sec := States.OR.Code.T705.«s705.125»
noncomputable abbrev x5 : Sec := States.OR.Code.T705.«s705.135»
noncomputable abbrev x6 : Sec := States.OR.Code.T705.«s705.137»
noncomputable abbrev x7 : Sec := States.OR.Code.T705.«s705.138»
noncomputable abbrev x8 : Sec := States.OR.Code.T705.«s705.139»
noncomputable abbrev x9 : Sec := States.OR.Code.T705.«s705.141»
noncomputable abbrev x10 : Sec := States.OR.Code.T705.«s705.143»
noncomputable abbrev x11 : Sec := States.OR.Code.T705.«s705.145»
noncomputable abbrev x12 : Sec := States.OR.Code.T705.«s705.146»
noncomputable abbrev x13 : Sec := States.OR.Code.T705.«s705.148»
noncomputable abbrev x14 : Sec := States.OR.Code.T705.«s705.155»
noncomputable abbrev x15 : Sec := States.OR.Code.T705.«s705.165»
noncomputable abbrev x16 : Sec := States.OR.Code.T705.«s705.175»
noncomputable abbrev x17 : Sec := States.OR.Code.T705.«s705.300»
noncomputable abbrev x18 : Sec := States.OR.Code.T705.«s705.310»
noncomputable abbrev x19 : Sec := States.OR.Code.T705.«s705.320»
noncomputable abbrev x20 : Sec := States.OR.Code.T705.«s705.330»
noncomputable abbrev x21 : Sec := States.OR.Code.T705.«s705.340»
noncomputable abbrev x22 : Sec := States.OR.Code.T705.«s705.350»
noncomputable abbrev x23 : Sec := States.OR.Code.T705.«s705.610»
noncomputable abbrev x24 : Sec := States.OR.Code.T705.«s705.630»
noncomputable abbrev x25 : Sec := States.OR.Code.T705.«s705.635»
noncomputable abbrev x26 : Sec := States.OR.Code.T705.«s705.638»
noncomputable abbrev x27 : Sec := States.OR.Code.T705.«s705.640»
noncomputable abbrev x28 : Sec := States.OR.Code.T705.«s705.642»

noncomputable def c_s705_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Board", "Workers' Compensation Board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Department", "Department of Consumer and Business Services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "Director", "Director of Department of Consumer and Business Services", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s705_105 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.establishment, "Department of Consumer and Business Services", "created", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.duty, "Director", "supervise control and direct department functions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.power, "Governor", "appoint director subject to Senate confirmation", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director", "be qualified by training and experience", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 3⟩, [⟨.appropriation, "Director", "receive salary fixed by law or Governor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 4⟩, [⟨.power, "Director", "use Insurance Commissioner title or appoint designee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6", some 5⟩, [⟨.duty, "Director", "give fidelity bond or letter of credit", [], [], "before entering functions of office", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "7", some 6⟩, [⟨.establishment, "Department of Consumer and Business Services", "official seal", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "sealed document or paper", "has same effect as original in court", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s705_115 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "Director", "organize and reorganize department", ["approved by Governor"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.power, "Director", "divide department functions into divisions or offices", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "appointees", "supervise division or office at director pleasure", [], ["State Personnel Relations Law"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s705_117 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.duty, "Director", "establish Consumer Advocacy Section", [], [], "by January 1, 1988", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s705_125 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.power, "Director", "appoint deputy director with Governor approval", [], [], "", "", "", [], ""⟩,
        ⟨.power, "deputy director", "act for director subject to director control", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Director", "file written order of appointment with Secretary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.power, "Director", "appoint subordinate officers and employees", [], ["ORS 705.115 and subsection 1"], "", "", "", [], ""⟩,
        ⟨.duty, "Director", "prescribe subordinate functions and fix compensation", [], ["ORS 705.115 and subsection 1"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s705_135 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.power, "Director", "delegate duties powers and functions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.power, "Director", "adopt rules carrying out department functions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.duty, "Director", "adopt rules on employee indebtedness and interests", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director", "provide rules for reporting and resolving conflicts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s705_137 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.effect, "specified confidential information", "not disclosable under public records law", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "specified confidential information", "not subject to subpoena discovery or evidence", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Director", "use confidential information in regulatory legal actions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.effect, "confidential information", "subject to public officer privilege", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [], true⟩,
    ⟨⟨x6, "3/a", some 3⟩, [⟨.power, "Director", "share confidential information among department divisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/b", some 4⟩, [⟨.power, "Director", "share confidential information with specified external entities", ["recipient agrees to maintain confidentiality"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/c", some 5⟩, [⟨.power, "Director", "receive confidential information from specified external entities", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director", "maintain confidentiality of received confidential information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 6⟩, [⟨.effect, "disclosure under section", "does not waive privilege or confidentiality", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 7⟩, [⟨.power, "Director", "disclose final adjudicated action to clearinghouse", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s705_138 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.power, "Director", "share confidential insurance documents with regulator", [], ["substantially similar law", "written agreement"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x7, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x7, "2", some 3⟩, [⟨.duty, "Director", "enter written agreement with NAIC governing information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/a", some 4⟩, [⟨.duty, "written agreement", "specify confidentiality and security protocols", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b", some 5⟩, [⟨.duty, "written agreement", "specify sharing conditions with other agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/c", some 6⟩, [⟨.duty, "written agreement", "state director retains ownership and control", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/d", some 7⟩, [⟨.duty, "written agreement", "require notice to insurer upon subpoena", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/e", some 8⟩, [⟨.duty, "written agreement", "require NAIC consent to insurer intervention", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/f", some 9⟩, [⟨.duty, "written agreement", "state NAIC must maintain confidentiality", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s705_139 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.power, "Director", "enter information sharing agreements with specified agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.procedure, "information sharing agreement", "specify duration purpose termination methods", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.effect, "information sharing agreement", "does not relieve director of legal obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 3⟩, [⟨.appropriation, "Director", "expend department funds and supply services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 4⟩, [⟨.exemption, "information sharing agreements", "exempt from ORS 190.410 to 190.490", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s705_141 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.power, "Department", "require fingerprints for criminal records check", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/a", some 1⟩, [⟨.effect, "fingerprint requirement", "applies to department employees or applicants", ["meeting subsection 2 criteria"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [⟨.effect, "fingerprint requirement", "applies to contractors vendors or volunteers", ["meeting subsection 2 criteria"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 3⟩, [], true⟩,
    ⟨⟨x9, "2/a", some 4⟩, [⟨.effect, "fingerprint requirement", "applies to information technology system access", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/b", some 5⟩, [⟨.effect, "fingerprint requirement", "applies to confidential information access", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/c", some 6⟩, [⟨.effect, "fingerprint requirement", "applies to payroll financial property functions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/d", some 7⟩, [⟨.effect, "fingerprint requirement", "applies to primary mailroom duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/e", some 8⟩, [⟨.effect, "fingerprint requirement", "applies to auditing department responsibility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/f", some 9⟩, [⟨.effect, "fingerprint requirement", "applies to primary personnel HR functions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/g", some 10⟩, [⟨.effect, "fingerprint requirement", "applies to identifier or background information access", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/h", some 11⟩, [⟨.effect, "fingerprint requirement", "applies to tax or financial information access", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s705_143 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.power, "Department", "establish combined license processing programs", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "state agency participation", "voluntary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [⟨.power, "participating agencies", "use combined license applications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [⟨.power, "participating agencies", "adopt standardized license terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/c", some 3⟩, [⟨.power, "participating agencies", "charge adjusted license fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/d", some 4⟩, [⟨.power, "participating agencies", "issue combined license documents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/e", some 5⟩, [⟨.power, "participating agencies", "take rule-authorized simplified processing action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 6⟩, [⟨.power, "Department", "establish standardized term for participating agency licenses", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "participating agencies", "adjust statutory license fees to prevent loss", ["standardized term established"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 7⟩, [⟨.power, "Department", "adopt rules implementing combined license programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/a", some 8⟩, [⟨.power, "participating agency", "agree to be bound by department rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/b", some 9⟩, [⟨.power, "participating agency", "adopt rules necessary for program participation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s705_145 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.establishment, "Consumer and Business Services Fund", "created in State Treasury", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Department", "pay collected moneys into fund", [], ["Workers' Benefit Fund moneys"], "", "", "", [], ""⟩,
        ⟨.power, "State Treasurer", "invest fund moneys and credit interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.duty, "Department", "keep record of deposits interest and withdrawals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.effect, "unauthorized withdrawal", "interest accrues until restoration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 3⟩, [⟨.appropriation, "Department", "moneys continuously appropriated for expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 4⟩, [⟨.purpose, "Legislative Assembly", "program fees finance program performance", [], ["ORS 705.165"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6", some 5⟩, [⟨.establishment, "revolving administrative account", "created by transfer in amount of $100,000", [], [], "", "$100,000", "", [], ""⟩,
        ⟨.power, "Director and Board", "disburse revolving account moneys", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department", "reimburse revolving account from fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "7", some 6⟩, [], true⟩,
    ⟨⟨x11, "7/a", some 7⟩, [⟨.power, "Department and Board", "use revolving account for compensation benefits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "7/b", some 8⟩, [⟨.power, "Department and Board", "refund excess payments to employers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "8", some 9⟩, [⟨.duty, "Department", "assign specified manufactured structure moneys single account", [], ["ORS 455.220 (1)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "9", some 10⟩, [⟨.duty, "Department", "assign specified building specialty code moneys single account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "10", some 11⟩, [⟨.power, "Department", "contract for training and education programs", ["after consulting specialty code advisory boards"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s705_146 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.establishment, "Prescription Drug Affordability Account", "established as subaccount in Fund", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "interest earned on account", "credited to account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Department of Consumer and Business Services", "continuously appropriated to carry out statutes", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s705_148 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "Director of DCBS", "transfer assessment revenue to Workers' Benefit Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.effect, "total transfers during any one year", "limited to six months projected expenditures", [], [], "", "approx 6 months", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.permission, "Director of DCBS", "conduct transfers annually, quarterly or monthly", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director of DCBS", "comply with total annual transfer limit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 3⟩, [⟨.effect, "department's funded liability for claims", "limited to moneys included in transfers", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s705_155 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.power, "Director of DCBS and Board", "establish and maintain petty cash funds", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s705_165 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "Department of DCBS", "pay net revenues to State Treasurer", [], ["exceptions in cited statutes"], "at least monthly", "", "", [], ""⟩,
        ⟨.effect, "net revenues", "used only for departmental expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.duty, "Director of DCBS", "transfer excess quarterly amount to General Fund", [], [], "end of each quarter", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s705_175 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.power, "Department of DCBS", "issue warrant for unpaid debt", ["unpaid within 30 days of due"], [], "after 30 days", "", "", [], ""⟩,
        ⟨.permission, "Department of DCBS", "file and record warrant with county clerk", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "warrant amount", "includes principal, interest and recording costs", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of DCBS", "mail copy of warrant to debtor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.duty, "county clerk", "enter warrant in County Clerk Lien Record", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "warrant", "effective and enforceable per statutes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s705_300 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.duty, "Director of DCBS", "keep books showing all acts under statutes", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s705_310 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.effect, "certified copies of department records", "received in evidence equally with original", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.duty, "Department of DCBS", "collect rule-set fee for document copies", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of DCBS", "collect additional $2 fee for certifying", [], [], "", "$2", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s705_320 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.effect, "certified certificates and document copies", "received as prima facie evidence of facts", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "director's certificate of compliance or facts", "received as prima facie evidence of facts", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s705_330 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.power, "Director of DCBS", "withdraw prematurely or mistakenly filed document", ["person advises", "authority statement provided"], [], "within one year of filing", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.power, "Director of DCBS", "withdraw certificate or document without hearing", ["fee paid with returned NSF check"], [], "", "", "", [], ""⟩,
        ⟨.effect, "NSF withdrawal", "retroactive to date of filing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.right, "affected person", "seek review under ORS chapter 183", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 3⟩, [⟨.effect, "withdrawal under this section", "retroactive but does not relieve liability", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "Director of DCBS", "not required to refund fees paid", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s705_340 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.duty, "Director of DCBS", "adopt schedule establishing access priority by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.exemption, "Director of DCBS", "not responsible for accuracy of records", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s705_350 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.power, "Director of DCBS", "establish reasonable document fees by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1", some 0⟩, [], true⟩,
    ⟨⟨x22, "2", some 1⟩, [], true⟩,
    ⟨⟨x22, "3", some 2⟩, [], true⟩,
    ⟨⟨x22, "4", some 3⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s705_610 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.duty, "Director of DCBS", "appoint examiners of financial institutions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s705_630 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.power, "Director of DCBS", "charge actual extra expenses to person", ["expenses incurred for primary benefit"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director of DCBS", "notify person of charged amounts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.right, "charged person", "request contested case hearing before director", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s705_635 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.permission, "person", "submit written request for approval certificate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.duty, "Director of DCBS", "determine compliance of name and activity", [], [], "within 10 business days", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3/a", some 3⟩, [⟨.duty, "Director of DCBS", "issue written certificate", ["name and activity in compliance"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3/b", some 4⟩, [⟨.duty, "Director of DCBS", "promptly notify requester in writing", ["name or activity not in compliance"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3/b/A", some 5⟩, [⟨.permission, "requester", "amend and submit request for reconsideration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3/b/B", some 6⟩, [⟨.permission, "requester", "request contested case administrative hearing", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s705_638 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.definition, "company", "corporation, cooperative, LLC, partnership or entity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.duty, "company conducting banking business", "be organized under ORS chapter 707", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s705_640 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [], true⟩,
    ⟨⟨x27, "1/a", some 1⟩, [⟨.right, "Director of DCBS", "have access to suspect premises", ["reason to believe violation occurs"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/b", some 2⟩, [⟨.power, "Director of DCBS", "examine, copy or take records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 3⟩, [⟨.power, "Director of DCBS", "apply for compliance order from court", ["person refuses access or compliance"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 4⟩, [], true⟩,
    ⟨⟨x27, "3/a", some 5⟩, [⟨.power, "Director of DCBS", "issue cease and desist order with penalty", ["satisfactory evidence of violation"], [], "", "costs plus $1,000 up to $5,000", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3/b", some 6⟩, [⟨.power, "Director of DCBS", "publish notice of order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4", some 7⟩, [⟨.effect, "order under this section", "remains in effect until withdrawn", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s705_642 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.power, "Director of DCBS", "bring suit to enjoin banking violations", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "grant injunction, restraining order or mandamus", ["proper showing made"], [], "", "", "", [], ""⟩,
        ⟨.penalty, "violator", "not more than $20,000 per violation", [], [], "", "max $20,000 per violation", "", [], ""⟩,
        ⟨.effect, "continuing violation", "separate violation daily up to $100,000", [], [], "", "max $100,000", "", [], ""⟩,
        ⟨.power, "court", "appoint receiver for defendant or assets", ["defendant violated statute, rule or order"], [], "", "", "", [], ""⟩,
        ⟨.exemption, "Director of DCBS", "court may not require bond", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "court", "award reasonable attorney fees to director", ["director prevails"], [], "", "", "", [], ""⟩,
        ⟨.permission, "court", "award attorney fees to prevailing defendant", ["claim or appeal lacked reasonable basis"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [], true⟩,
    ⟨⟨x28, "2/a", some 2⟩, [⟨.power, "Director of DCBS", "include claim for restitution or damages", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "award appropriate relief to injured persons", ["private civil action impractical"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/b", some 3⟩, [⟨.power, "Director of DCBS", "include claim for disgorgement of profits", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "recovering party", "turn over recovery to General Fund", [], ["court requires another disposition"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def all : List Coverage := [c_s705_010, c_s705_105, c_s705_115, c_s705_117, c_s705_125, c_s705_135, c_s705_137, c_s705_138, c_s705_139, c_s705_141, c_s705_143, c_s705_145, c_s705_146, c_s705_148, c_s705_155, c_s705_165, c_s705_175, c_s705_300, c_s705_310, c_s705_320, c_s705_330, c_s705_340, c_s705_350, c_s705_610, c_s705_630, c_s705_635, c_s705_638, c_s705_640, c_s705_642]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s705_010, c_s705_105, c_s705_115, c_s705_117, c_s705_125, c_s705_135, c_s705_137, c_s705_138, c_s705_139, c_s705_141, c_s705_143, c_s705_145, c_s705_146, c_s705_148, c_s705_155, c_s705_165, c_s705_175, c_s705_300, c_s705_310, c_s705_320, c_s705_330, c_s705_340, c_s705_350, c_s705_610, c_s705_630, c_s705_635, c_s705_638, c_s705_640, c_s705_642].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T705.N0
