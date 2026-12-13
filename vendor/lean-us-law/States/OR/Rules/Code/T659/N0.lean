import UsLaw.Kernel.Norm
import States.OR.Code.T659.S0

namespace States.OR.Rules.Code.T659.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T659.«s659.780»
noncomputable abbrev x1 : Sec := States.OR.Code.T659.«s659.785»
noncomputable abbrev x2 : Sec := States.OR.Code.T659.«s659.800»
noncomputable abbrev x3 : Sec := States.OR.Code.T659.«s659.805»
noncomputable abbrev x4 : Sec := States.OR.Code.T659.«s659.810»
noncomputable abbrev x5 : Sec := States.OR.Code.T659.«s659.815»
noncomputable abbrev x6 : Sec := States.OR.Code.T659.«s659.820»
noncomputable abbrev x7 : Sec := States.OR.Code.T659.«s659.825»
noncomputable abbrev x8 : Sec := States.OR.Code.T659.«s659.830»
noncomputable abbrev x9 : Sec := States.OR.Code.T659.«s659.835»
noncomputable abbrev x10 : Sec := States.OR.Code.T659.«s659.840»
noncomputable abbrev x11 : Sec := States.OR.Code.T659.«s659.845»
noncomputable abbrev x12 : Sec := States.OR.Code.T659.«s659.850»
noncomputable abbrev x13 : Sec := States.OR.Code.T659.«s659.852»
noncomputable abbrev x14 : Sec := States.OR.Code.T659.«s659.855»
noncomputable abbrev x15 : Sec := States.OR.Code.T659.«s659.860»
noncomputable abbrev x16 : Sec := States.OR.Code.T659.«s659.865»
noncomputable abbrev x17 : Sec := States.OR.Code.T659.«s659.875»
noncomputable abbrev x18 : Sec := States.OR.Code.T659.«s659.990»

noncomputable def c_s659_780 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "constituent group", "civic, community, social groups, alliances, labor orgs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "employee", "individual engaged in service to an employer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [], true⟩,
    ⟨⟨x0, "3/a", some 3⟩, [⟨.definition, "employer", "person engaged in business having employees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/b", some 4⟩, [⟨.definition, "employer", "public body as defined in ORS 174.109", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 5⟩, [⟨.definition, "labor organization", "organization for collective bargaining or mutual aid", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 6⟩, [⟨.definition, "political matters", "activity related to party affiliation or campaigns", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 7⟩, [⟨.definition, "religious matters", "activity related to religious affiliation or decisions", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s659_785 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.prohibition, "employer or agent", "penalize employee declining employer religious/political meeting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.prohibition, "employer or agent", "penalize employee to require attending meeting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/c", some 3⟩, [⟨.prohibition, "employer or agent", "penalize employee for good faith violation report", [], ["employee knows report is false"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 4⟩, [⟨.right, "aggrieved employee", "bring civil action in circuit court", [], [], "within 90 days of violation", "", "", [], ""⟩,
        ⟨.power, "court", "award prevailing employee appropriate relief", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "award treble damages, attorney fees, costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 5⟩, [⟨.duty, "employer", "post notice of employee rights", [], [], "", "", "place for notices and frequented", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 6⟩, [], true⟩,
    ⟨⟨x1, "4/a", some 7⟩, [⟨.effect, "section", "does not limit wrongful termination action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/b", some 8⟩, [⟨.effect, "section", "does not diminish collective bargaining rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/c", some 9⟩, [⟨.effect, "section", "does not limit ORS 260.432 application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/d", some 10⟩, [⟨.exemption, "religious organization", "may require attendance communicating religious beliefs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/e", some 11⟩, [⟨.exemption, "political organization", "may require attendance communicating political tenets", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/f", some 12⟩, [⟨.exemption, "employer", "may communicate matters required by law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/g", some 13⟩, [⟨.exemption, "employer", "may hold mandatory executive/administrative business meetings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/h", some 14⟩, [⟨.effect, "section", "does not limit voluntary meetings/communications", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s659_800 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.prohibition, "person", "prevent another's employment by force or intimidation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.prohibition, "person", "circulate false matter to compel employment actions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s659_805 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.prohibition, "corporation, company or individual", "blacklist discharged employee to prevent employment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.prohibition, "officer, agent or person", "conspire to prevent discharged employee securing employment", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s659_810 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.prohibition, "employer of labor", "file false employment statement with intent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.effect, "refusal to employ laborer", "prima facie evidence of intent", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s659_815 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], true⟩,
    ⟨⟨x5, "1", some 0⟩, [⟨.prohibition, "employer of labor", "induce workers to move by false representations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.prohibition, "employer of labor", "induce workers neglecting to state labor dispute", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s659_820 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [⟨.right, "influenced worker", "action for damages or $500 minimum", [], [], "", "greater of damages or $500", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [⟨.right, "influenced worker", "reasonable attorney fees fixed by court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 3⟩, [⟨.power, "court", "allow prevailing party costs and fees", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s659_825 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.prohibition, "employer", "willfully fail to make agreed benefit payments", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s659_830 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.prohibition, "employee benefit plan", "exclude health coverage due to Medicaid eligibility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.prohibition, "group health plan", "consider Medicaid eligibility when determining coverage/payments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.effect, "state", "acquires individual's rights to third-party payment", [], [], "", "", "Medicaid covered expenses", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 3⟩, [⟨.prohibition, "plan, TPA or responsible party", "deny state Medicaid claim on technical grounds", ["claim timely submitted and enforced"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4/a", some 4⟩, [⟨.procedure, "state Medicaid agency", "submit claim within three years", [], [], "within 3 years of service", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4/b", some 5⟩, [⟨.procedure, "state Medicaid agency", "commence enforcement action within six years", [], [], "within 6 years of submission", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 6⟩, [], true⟩,
    ⟨⟨x8, "5/a", some 7⟩, [⟨.duty, "plan, TPA or responsible party", "provide recipient coverage period on request", [], [], "", "", "to Medicaid agency or CCO", [], ""⟩], true⟩,
    ⟨⟨x8, "5/b", some 8⟩, [⟨.duty, "plan, TPA or responsible party", "provide nature of coverage on request", [], [], "", "", "to Medicaid agency or CCO", [], ""⟩], true⟩,
    ⟨⟨x8, "5/c", some 9⟩, [⟨.duty, "plan, TPA or responsible party", "provide identifying information on request", [], [], "", "", "to Medicaid agency or CCO", [], ""⟩], true⟩,
    ⟨⟨x8, "6", some 10⟩, [], true⟩,
    ⟨⟨x8, "6/a", some 11⟩, [⟨.prohibition, "group health plan", "deny child enrollment because out of wedlock", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "6/b", some 12⟩, [⟨.prohibition, "group health plan", "deny child enrollment because not tax dependent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "6/c", some 13⟩, [⟨.prohibition, "group health plan", "deny child enrollment because non-residence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "7", some 14⟩, [], true⟩,
    ⟨⟨x8, "7/a", some 15⟩, [⟨.duty, "group health plan", "provide necessary coverage information to custodial parent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "7/b", some 16⟩, [⟨.duty, "group health plan", "permit custodial parent or provider claims", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "7/c", some 17⟩, [⟨.duty, "group health plan", "pay claims directly to parent, provider, Medicaid", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "8", some 18⟩, [], true⟩,
    ⟨⟨x8, "8/a", some 19⟩, [⟨.duty, "group health plan", "permit parent to enroll child under order", [], ["enrollment season restrictions"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "8/b", some 20⟩, [⟨.duty, "group health plan", "enroll child upon other parent/agency application", ["enrolled parent fails to apply"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "8/c", some 21⟩, [⟨.prohibition, "group health plan", "disenroll child without satisfactory written evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "8/c/A", some 22⟩, [⟨.effect, "satisfactory written evidence", "court or administrative order no longer effective", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "8/c/B", some 23⟩, [⟨.effect, "satisfactory written evidence", "child enrolled in comparable coverage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "9", some 24⟩, [⟨.prohibition, "group health plan", "impose disparate requirements on Medicaid assignee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "10/a", some 26⟩, [⟨.duty, "group health plan", "provide equal benefits to adopted/placed children", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "10/b", some 27⟩, [⟨.prohibition, "group health plan", "restrict adopted/placed child's coverage for preexisting condition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "11", some 28⟩, [], true⟩,
    ⟨⟨x8, "11/a", some 29⟩, [⟨.definition, "Child", "individual under 18 years of age", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "11/b", some 30⟩, [⟨.definition, "Group health plan", "group health plan under 29 U.S.C. 1167", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "11/c", some 31⟩, [⟨.definition, "Placement for adoption", "assumption of legal support obligation for adoption", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 26, some 27, some 28, some 29, some 30, some 31]⟩

noncomputable def c_s659_835 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [], true⟩,
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "employer", "permit parent to enroll child under order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.duty, "employer", "enroll child on application of parent/agency", ["parent enrolled but fails to apply"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.prohibition, "employer", "disenroll child without satisfactory written evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/a", some 3⟩, [⟨.effect, "satisfactory written evidence", "court order is no longer in effect", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/b", some 4⟩, [⟨.effect, "satisfactory written evidence", "child enrolled in comparable coverage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/c", some 5⟩, [⟨.effect, "satisfactory written evidence", "employer eliminated family coverage for all employees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 6⟩, [⟨.duty, "employer", "withhold employee's premium share and pay provider", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s659_840 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.prohibition, "person, agent or representative", "require breathalyzer or lie detector for employment", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "person, agent or representative", "administer breathalyzer if individual consents", [], [], "", "", "", [], ""⟩,
        ⟨.power, "employer", "require alcohol test if reasonable suspicion exists", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "employer", "require employee to pay cost of test", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.definition, "under the influence of intoxicating liquor", "BAC exceeding collective bargaining or work rules", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s659_845 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.prohibition, "person", "fraudulently accept transportation or advancement without working", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.effect, "failure to work or repay", "prima facie evidence of fraud", ["conditions in 2/a and 2/b met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/a", some 2⟩, [⟨.procedure, "employer", "deliver written statement of wages and conditions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/b", some 3⟩, [⟨.procedure, "employer", "actual wages and conditions match statement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s659_850 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], true⟩,
    ⟨⟨x12, "1/a/A", some 2⟩, [⟨.definition, "Discrimination", "unreasonable differentiation based on protected classes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/a/B", some 3⟩, [⟨.exemption, "dress code or policy", "valid dress code accommodating health and safety", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/a/B/i", some 4⟩, [⟨.effect, "valid dress code", "provides case-by-case reasonable accommodation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/a/B/ii", some 5⟩, [⟨.effect, "valid dress code", "does not have disproportionate adverse impact", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 6⟩, [⟨.definition, "Race", "physical characteristics historically associated with race", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 7⟩, [⟨.prohibition, "education program or activity", "subject person to discrimination", [], [], "", "", "state-financed programs", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 8⟩, [⟨.power, "Board of Education and Commission", "establish rules ensuring compliance with subsection (2)", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s659_852 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], true⟩,
    ⟨⟨x13, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x13, "1/a/A", some 2⟩, [⟨.definition, "Education program", "program provided by school district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/a/B", some 3⟩, [⟨.definition, "Education program", "program provided by public charter school", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/a/C", some 4⟩, [⟨.definition, "Education program", "program provided by education service district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/a/D", some 5⟩, [⟨.definition, "Education program", "program provided by care or treatment facility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/a/E", some 6⟩, [⟨.definition, "Education program", "Youth Corrections Education Program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/a/F", some 7⟩, [⟨.definition, "Education program", "Oregon School for the Deaf", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/a/G", some 8⟩, [⟨.definition, "Education program", "approved recovery school under ORS 336.680", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/a/H", some 9⟩, [⟨.definition, "Education program", "community college under ORS chapter 341", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/a/I", some 10⟩, [⟨.definition, "Education program", "public university under ORS 352.002", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/a/J", some 11⟩, [⟨.definition, "Education program", "career school", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/a/K", some 12⟩, [⟨.definition, "Education program", "private school", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/a/L", some 13⟩, [⟨.definition, "Education program", "private college or university", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b", some 14⟩, [⟨.definition, "Retaliation", "adverse action substantially disadvantaging student", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 15⟩, [⟨.prohibition, "education program", "retaliate against student for good faith report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 16⟩, [⟨.right, "student, parent or guardian", "bring civil action under ORS 659A.885", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s659_855 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.effect, "public school or program", "subject to State Board sanctions for noncompliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/a", some 1⟩, [⟨.penalty, "public school or program", "order to adopt policy, train, or inform", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x14, "1/b/A", some 3⟩, [⟨.penalty, "public school or program", "provide student access to missed activity/service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/b/B", some 4⟩, [⟨.penalty, "public school or program", "reimburse student, parent or guardian costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/c", some 5⟩, [⟨.penalty, "public school or program", "withholding of all or part state funding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 6⟩, [⟨.effect, "public community college", "subject to Commission sanctions for noncompliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 7⟩, [⟨.effect, "public university", "subject to Commission sanctions for noncompliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 8⟩, [⟨.effect, "public charter school", "subject to sponsor/superintendent sanctions for noncompliance", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s659_860 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.right, "aggrieved person", "file civil action for relief, damages", [], [], "", "", "circuit court", [], ""⟩,
        ⟨.power, "court", "order other appropriate relief", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "damages", "greater of $200 or actual damages", [], [], "", "$200 or actual damages", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.procedure, "action authorized by section", "be filed within one year of grievance", [], [], "within 1 year of grievance", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.prohibition, "person", "file action without timely grievance", [], ["grievance filed within 180 days", "s:school district or listed entity"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 3⟩, [⟨.prohibition, "person", "file action until 90 days post-grievance", [], ["only injunctive relief sought", "t:90 days after filing grievance"], "", "", "", [], ""⟩,
        ⟨.right, "complainant", "pursue temporary injunctive relief independently", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5", some 4⟩, [⟨.prohibition, "person", "file action", ["conciliation agreement or final determination", "u:ORS 183.480"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "6", some 5⟩, [⟨.duty, "person seeking action", "file notice of claim within 180 days", [], [], "within 180 days of discrimination", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "7", some 6⟩, [⟨.duty, "court", "award reasonable attorney fees to prevailing plaintiff", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "award reasonable fees to prevailing defendant", ["claim or appeal lacked reasonable basis"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "8", some 7⟩, [⟨.purpose, "section", "not reduce obligations of education agencies", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s659_865 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [⟨.prohibition, "organization or individual", "infringe athlete's right to compete or train", [], [], "", "", "sanctioned Olympic sport event", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b", some 2⟩, [⟨.prohibition, "organization or individual", "punish athlete for participating", [], [], "", "", "sanctioned Olympic sport event", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 3⟩, [⟨.effect, "section", "applies only to Olympic sports", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s659_875 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.prohibition, "health benefit plan", "discriminate against individual on protected bases", [], [], "", "", "plan issued or delivered in state", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.penalty, "violator of section", "unlawful practice under ORS 659A.403", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 2⟩, [⟨.effect, "section", "does not invalidate other rights or remedies", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s659_990 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.penalty, "violator of ORS 659.815", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.penalty, "violator of ORS 659.805", "Class C misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [⟨.penalty, "violator of ORS 659.800", "Class B misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 3⟩, [⟨.penalty, "violator of ORS 659.810 or 659.845", "Class C misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5", some 4⟩, [⟨.penalty, "violator of ORS 659.825", "Class A misdemeanor and immediate restitution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "6", some 5⟩, [⟨.penalty, "violator of ORS 659.840", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def all : List Coverage := [c_s659_780, c_s659_785, c_s659_800, c_s659_805, c_s659_810, c_s659_815, c_s659_820, c_s659_825, c_s659_830, c_s659_835, c_s659_840, c_s659_845, c_s659_850, c_s659_852, c_s659_855, c_s659_860, c_s659_865, c_s659_875, c_s659_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s659_780, c_s659_785, c_s659_800, c_s659_805, c_s659_810, c_s659_815, c_s659_820, c_s659_825, c_s659_830, c_s659_835, c_s659_840, c_s659_845, c_s659_850, c_s659_852, c_s659_855, c_s659_860, c_s659_865, c_s659_875, c_s659_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T659.N0
