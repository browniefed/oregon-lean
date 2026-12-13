import UsLaw.Kernel.Norm
import States.OR.Code.T345.S0

namespace States.OR.Rules.Code.T345.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T345.«s345.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T345.«s345.015»
noncomputable abbrev x2 : Sec := States.OR.Code.T345.«s345.017»
noncomputable abbrev x3 : Sec := States.OR.Code.T345.«s345.020»
noncomputable abbrev x4 : Sec := States.OR.Code.T345.«s345.030»
noncomputable abbrev x5 : Sec := States.OR.Code.T345.«s345.035»
noncomputable abbrev x6 : Sec := States.OR.Code.T345.«s345.040»
noncomputable abbrev x7 : Sec := States.OR.Code.T345.«s345.060»
noncomputable abbrev x8 : Sec := States.OR.Code.T345.«s345.070»
noncomputable abbrev x9 : Sec := States.OR.Code.T345.«s345.080»
noncomputable abbrev x10 : Sec := States.OR.Code.T345.«s345.110»
noncomputable abbrev x11 : Sec := States.OR.Code.T345.«s345.113»
noncomputable abbrev x12 : Sec := States.OR.Code.T345.«s345.115»
noncomputable abbrev x13 : Sec := States.OR.Code.T345.«s345.117»
noncomputable abbrev x14 : Sec := States.OR.Code.T345.«s345.120»
noncomputable abbrev x15 : Sec := States.OR.Code.T345.«s345.210»
noncomputable abbrev x16 : Sec := States.OR.Code.T345.«s345.230»
noncomputable abbrev x17 : Sec := States.OR.Code.T345.«s345.240»
noncomputable abbrev x18 : Sec := States.OR.Code.T345.«s345.320»
noncomputable abbrev x19 : Sec := States.OR.Code.T345.«s345.325»
noncomputable abbrev x20 : Sec := States.OR.Code.T345.«s345.330»
noncomputable abbrev x21 : Sec := States.OR.Code.T345.«s345.340»
noncomputable abbrev x22 : Sec := States.OR.Code.T345.«s345.990»
noncomputable abbrev x23 : Sec := States.OR.Code.T345.«s345.992»
noncomputable abbrev x24 : Sec := States.OR.Code.T345.«s345.995»
noncomputable abbrev x25 : Sec := States.OR.Code.T345.«s345.997»

noncomputable def c_s345_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Agent", "individual actively procuring students outside school office", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Career school or school", "private proprietary school offering profession training", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "License", "authority granted to operate career school", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "Registration", "commission approval of teacher or agent", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s345_015 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], true⟩,
    ⟨⟨x1, "1", some 0⟩, [⟨.exemption, "avocational or recreational instruction", "ORS 345.010 to 345.340 do not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.exemption, "bona fide organization membership instruction", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [], true⟩,
    ⟨⟨x1, "3/a", some 3⟩, [⟨.exemption, "self-improvement instruction not leading to credentials", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/b", some 4⟩, [⟨.exemption, "self-improvement instruction not leading to compensation", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 5⟩, [⟨.exemption, "hospital courses meeting AMA or nursing standards", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 6⟩, [⟨.exemption, "instruction for limited hours defined by rule", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6", some 7⟩, [⟨.exemption, "advanced training solely to licensed practitioners", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "7", some 8⟩, [⟨.exemption, "nursing assistant or medication aide training", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "8", some 9⟩, [], true⟩,
    ⟨⟨x1, "8/a", some 10⟩, [], true⟩,
    ⟨⟨x1, "8/b", some 11⟩, [⟨.exemption, "schools granted exemption after adequacy determination", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "9", some 12⟩, [⟨.exemption, "exam review instruction after prior training", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "10", some 13⟩, [⟨.exemption, "degree-granting schools under ORS 348.597, 348.606", "=", [], ["ORS 345.017"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "11", some 14⟩, [⟨.exemption, "non-degree parochial religious instruction", "= |", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s345_017 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "approved degree-granting career school", "continue career school license", [], ["commission approves all courses", "original students finish"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x2, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x2, "1/b/A", some 3⟩, [], true⟩,
    ⟨⟨x2, "1/b/B", some 4⟩, [], true⟩,
    ⟨⟨x2, "2", some 5⟩, [⟨.right, "enrolled career school student", "eligible for Tuition Protection Fund moneys", ["qualifies under rules", "first admitted when licensed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a", some 6⟩, [], true⟩,
    ⟨⟨x2, "2/b", some 7⟩, [], true⟩,
    ⟨⟨x2, "3", some 8⟩, [⟨.effect, "regulatory authority", "transfers to commission upon degree approval", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s345_020 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.power, "Higher Education Coordinating Commission", "adopt rules for career school governance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "Higher Education Coordinating Commission", "administer and enforce career school laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.power, "Higher Education Coordinating Commission", "establish federal student assistance procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 3⟩, [⟨.prohibition, "members and employees of commission", "have financial interests or work for schools", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s345_030 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.prohibition, "person", "conduct career school without license", [], [], "", "", "in this state", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.power, "Higher Education Coordinating Commission", "issue career school license", [], ["subsection 8"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.duty, "out-of-state career school", "obtain license before establishing physical presence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 3⟩, [⟨.power, "commission", "consider prior operating history for licensing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4/a", some 4⟩, [], true⟩,
    ⟨⟨x4, "4/b", some 5⟩, [], true⟩,
    ⟨⟨x4, "4/c", some 6⟩, [], true⟩,
    ⟨⟨x4, "5", some 7⟩, [⟨.prohibition, "commission", "issue or renew license before required items", [], ["applicant provides all required items"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5/a", some 8⟩, [], true⟩,
    ⟨⟨x4, "5/b", some 9⟩, [], true⟩,
    ⟨⟨x4, "5/c", some 10⟩, [], true⟩,
    ⟨⟨x4, "6/a", some 12⟩, [⟨.duty, "applicant enrolling minors", "provide fingerprints of faculty, agents, authorities", [], ["paragraph c"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/b", some 13⟩, [⟨.power, "commission", "require fingerprints of agents contacting minors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/c", some 14⟩, [⟨.exemption, "applicant", "providing fingerprints", ["criminal records check conducted within three years"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/d", some 17⟩, [⟨.duty, "commission", "request criminal records check under ORS 181A.195", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "commission", "use acquired fingerprints for other purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "7", some 18⟩, [⟨.power, "commission", "deny, suspend, revoke license for disqualifying conviction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "8", some 19⟩, [⟨.power, "commission", "issue conditional license not exceeding 90 days", [], [], "", "max 90 days", "", [], ""⟩], true⟩,
    ⟨⟨x4, "9/a", some 21⟩, [⟨.effect, "career school license", "nontransferable", [], ["paragraph b"], "", "", "", [], ""⟩,
        ⟨.duty, "licensee", "give 30 days notice before transfer", [], [], "", "30 days", "", [], ""⟩], true⟩,
    ⟨⟨x4, "9/b", some 22⟩, [⟨.power, "commission", "transfer license with less notice on incapacitation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "9/b/A", some 23⟩, [], true⟩,
    ⟨⟨x4, "9/b/B", some 24⟩, [], true⟩,
    ⟨⟨x4, "10", some 25⟩, [⟨.duty, "career school", "display license in prominent place", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 12, some 13, some 14, some 17, some 18, some 19, some 21, some 22, some 23, some 24, some 25]⟩

noncomputable def c_s345_035 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.power, "Higher Education Coordinating Commission", "seek injunction against violating person or school", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.procedure, "Higher Education Coordinating Commission", "seek injunction in Marion or local circuit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [], true⟩,
    ⟨⟨x5, "3/a", some 3⟩, [⟨.power, "injunction", "require person or school refrain from activity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/b", some 4⟩, [⟨.power, "injunction", "require action necessary to remedy violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/c", some 5⟩, [⟨.power, "injunction", "require action to protect student health safety", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 6⟩, [⟨.permission, "commission", "obtain injunction regardless of adequate legal remedy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4/a", some 7⟩, [], true⟩,
    ⟨⟨x5, "4/b", some 8⟩, [], true⟩,
    ⟨⟨x5, "5", some 9⟩, [⟨.effect, "regulatory enforcement action", "does not bar injunction or relieve prosecution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/a", some 10⟩, [], true⟩,
    ⟨⟨x5, "5/b", some 11⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s345_040 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.prohibition, "person", "act as agent without approved registration", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "person", "act as agent unless school obtained license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.effect, "agents", "are employees included under school protection policy", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "agents", "perform duties in accordance with statute", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.duty, "agent", "be at least 18, good character, competent", [], [], "", "18 years of age", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s345_060 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.effect, "out-of-state agent", "appoints executive director as service agent", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "service upon executive director", "valid as personal service within state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.procedure, "server", "serve executive director by duplicate copies", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "executive director", "file duplicate and mail duplicate to agent", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "plaintiff", "cause agent to be served per ORCP 7", ["service of summons"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s345_070 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.duty, "employing school", "issue identification credential to registered agent", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "agent", "carry credential at all times while engaged", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s345_080 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "Higher Education Coordinating Commission", "collect nonrefundable annual license fee", [], [], "before issuing licenses", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.power, "Higher Education Coordinating Commission", "impose up to $1,000 new program fee", [], [], "", "up to $1,000", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.power, "Higher Education Coordinating Commission", "adopt fees by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/a", some 3⟩, [], true⟩,
    ⟨⟨x9, "3/b", some 4⟩, [], true⟩,
    ⟨⟨x9, "3/c", some 5⟩, [], true⟩,
    ⟨⟨x9, "3/d", some 6⟩, [], true⟩,
    ⟨⟨x9, "3/e", some 7⟩, [], true⟩,
    ⟨⟨x9, "4", some 8⟩, [⟨.power, "Higher Education Coordinating Commission", "charge criminal records check fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5", some 9⟩, [⟨.duty, "commission", "credit fees to commission for licensing administration", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "commission", "continuously appropriates fee moneys to commission", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s345_110 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.establishment, "State of Oregon", "Tuition Protection Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Legislative Assembly", "continuously appropriates fund proceeds to commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.duty, "Higher Education Coordinating Commission", "maintain and administer Tuition Protection Fund", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Higher Education Coordinating Commission", "adopt fund administration rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.duty, "career school", "pay initial capitalization deposit and installments", [], [], "", "", "", [], ""⟩,
        ⟨.power, "commission", "consider enrollment and financial condition for payments", [], [], "", "", "", [], ""⟩,
        ⟨.power, "commission", "deny, suspend, or revoke noncompliant school license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 3⟩, [⟨.duty, "commission", "deposit received moneys with State Treasurer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5", some 4⟩, [⟨.power, "commission", "disburse moneys for tuition protection purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "6", some 5⟩, [⟨.power, "commission", "enter into contracts for fund purposes", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "fund contracts", "exempt from public contracting laws", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s345_113 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "career school or lender", "print \"Student Loan\" on face of indebtedness", [], [], "", "", "credit contract for career school services", [], ""⟩,
        ⟨.effect, "student indebtedness instrument", "not negotiable instrument under ORS chapter 73", ["printed with \"Student Loan\""], [], "", "", "", [], ""⟩,
        ⟨.exemption, "government-owned or guaranteed instrument", "ORS 345.113 has no effect on negotiability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.effect, "assignee of school or lender", "subject to student's claims and defenses", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "contrary agreement", "no force or effect limiting student rights", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "assignee liability", "limited to amount owing at assertion time", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "government-owned or guaranteed instrument", "restrictions of subsection (2) do not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.exemption, "assignee enforcing security interest", "not liable for punitive damages for repossession", ["enforces in good faith"], [], "", "", "", [], ""⟩,
        ⟨.effect, "school misrepresentation", "does not make assignee repossession wrongful", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s345_115 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "career school and person", "include refund schedule in enrollment agreement", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "career school or assigns", "bring suit if agreement lacks refund schedule", [], [], "", "", "", [], ""⟩,
        ⟨.right, "career school", "defend action brought on contract lacking schedule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.power, "Higher Education Coordinating Commission", "establish refund schedule by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/a", some 2⟩, [⟨.duty, "Higher Education Coordinating Commission", "consider reasonable obligated and fixed costs", [], [], "", "", "establishing refund schedule", [], ""⟩], true⟩,
    ⟨⟨x12, "2/b", some 3⟩, [⟨.duty, "Higher Education Coordinating Commission", "consider method of instruction", [], [], "", "", "establishing refund schedule", [], ""⟩], true⟩,
    ⟨⟨x12, "2/c", some 4⟩, [⟨.duty, "Higher Education Coordinating Commission", "consider reasonable value of prior services", [], [], "", "", "establishing refund schedule", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 5⟩, [⟨.power, "Higher Education Coordinating Commission", "establish varying refund schedules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 6⟩, [⟨.permission, "career school", "require advance tuition deposit", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "advance deposit", "limited to 20 percent of tuition and fees", [], ["commission determines larger deposit by rule"], "", "20%", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5", some 7⟩, [⟨.effect, "school", "in default when program discontinued or school closes", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "commission", "refund student tuition on pro rata basis", ["comparable program provided at no added cost"], [], "", "", "", [], ""⟩,
        ⟨.duty, "school", "make total refund of tuition and fees", ["comparable program provision not made"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s345_117 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.duty, "career school", "print or stamp specified inquiry notice", [], [], "", "", "enrollment agreement used in state", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s345_120 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "Higher Education Coordinating Commission", "investigate actions of school, agent, or actor", ["written complaint of any person"], [], "", "", "", [], ""⟩,
        ⟨.power, "Higher Education Coordinating Commission", "investigate actions on commission's own motion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.duty, "Higher Education Coordinating Commission", "notify school; engage with school and students", [], [], "after complaint or decision to investigate", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.power, "Higher Education Coordinating Commission", "issue corrective notice, suspend or revoke license", [], ["procedures in subsection (4)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/a", some 3⟩, [⟨.power, "Higher Education Coordinating Commission", "suspend or revoke license", ["license obtained by misrepresentation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/b", some 4⟩, [⟨.power, "Higher Education Coordinating Commission", "suspend or revoke license", ["ORS 345.010 to 345.340 or rule violated"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/c", some 5⟩, [⟨.power, "Higher Education Coordinating Commission", "suspend or revoke license", ["licensee ceased authorized business"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/d", some 6⟩, [⟨.power, "Higher Education Coordinating Commission", "suspend or revoke license", ["licensee willfully used unlawful practice under 646.608"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4/a", some 8⟩, [⟨.duty, "Higher Education Coordinating Commission", "notify licensee of suspension or revocation", [], [], "", "", "", [], ""⟩,
        ⟨.right, "licensee", "granted contested case hearing under ORS 183.310(2)", ["upon request"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4/b", some 9⟩, [⟨.effect, "suspension or revocation", "takes effect only after officer finds cause", ["licensee requests hearing"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5", some 10⟩, [⟨.duty, "commission", "formally notify licensee of deficiencies and correction deadline", ["notice for corrective action issued"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "6", some 11⟩, [⟨.prohibition, "suspended licensee", "advertising, recruiting, or enrolling students", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "suspended licensee", "remain in operation to complete enrolled students' training", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "7", some 12⟩, [⟨.prohibition, "revoked licensee", "continue in operation on and after effective date", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s345_210 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.prohibition, "career school, agent, or employee", "bring or maintain action arising from business", [], ["alleging and proving required licensure compliance"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s345_230 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.effect, "remedies in specified ORS sections", "additional to and not exclusive of other remedies", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s345_240 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.prohibition, "career school licensed under ORS 345.010-345.340", "refuse admission or discriminate against qualified person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.effect, "violation of section", "unlawful practice under ORS chapter 659A", [], [], "", "", "", [], ""⟩,
        ⟨.right, "discriminated person", "file complaint with BOLI Commissioner under ORS 659A.820", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 2⟩, [⟨.effect, "certified finding of violation under ORS 659A.850", "adequate proof of violation of section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 3⟩, [⟨.definition, "discriminate", "discrimination as defined in ORS 659.850", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s345_320 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "career schools increase educational opportunities and progress", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.purpose, "Legislative Assembly", "provide protection, education, welfare, and standards", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s345_325 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.duty, "Higher Education Coordinating Commission", "adopt minimum licensing standards by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1", some 0⟩, [⟨.duty, "Higher Education Coordinating Commission", "ensure course quality and content achieve objective", [], [], "", "", "licensing standards rule", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.duty, "Higher Education Coordinating Commission", "ensure adequate facilities, equipment, and materials", [], [], "", "", "licensing standards rule", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.duty, "Higher Education Coordinating Commission", "ensure properly qualified personnel", [], [], "", "", "licensing standards rule", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 3⟩, [⟨.duty, "Higher Education Coordinating Commission", "ensure catalog provided prior to agreement signing", [], [], "", "", "licensing standards rule", [], ""⟩], true⟩,
    ⟨⟨x19, "5", some 4⟩, [⟨.duty, "Higher Education Coordinating Commission", "ensure appropriate educational credentials given upon completion", [], [], "", "", "licensing standards rule", [], ""⟩], true⟩,
    ⟨⟨x19, "6", some 5⟩, [⟨.duty, "Higher Education Coordinating Commission", "ensure adequate records and standard transcripts maintained", [], [], "", "", "licensing standards rule", [], ""⟩], true⟩,
    ⟨⟨x19, "7", some 6⟩, [⟨.duty, "Higher Education Coordinating Commission", "ensure operation complies with ordinances and laws", [], [], "", "", "licensing standards rule", [], ""⟩], true⟩,
    ⟨⟨x19, "8", some 7⟩, [⟨.duty, "Higher Education Coordinating Commission", "ensure school is financially sound", [], [], "", "", "licensing standards rule", [], ""⟩], true⟩,
    ⟨⟨x19, "9", some 8⟩, [⟨.duty, "Higher Education Coordinating Commission", "ensure practices not unlawful under ORS 646.608", [], [], "", "", "licensing standards rule", [], ""⟩], true⟩,
    ⟨⟨x19, "10", some 9⟩, [⟨.duty, "Higher Education Coordinating Commission", "ensure staff good reputation and character", [], [], "", "", "licensing standards rule", [], ""⟩,
        ⟨.prohibition, "Higher Education Coordinating Commission", "deny, suspend, revoke license for faculty crime", [], ["authorized under ORS 670.280"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "11", some 10⟩, [⟨.duty, "Higher Education Coordinating Commission", "ensure student housing is appropriate, safe, adequate", [], [], "", "", "licensing standards rule", [], ""⟩], true⟩,
    ⟨⟨x19, "12", some 11⟩, [⟨.duty, "Higher Education Coordinating Commission", "ensure written placement assistance plan", [], [], "", "", "licensing standards rule", [], ""⟩], true⟩,
    ⟨⟨x19, "13", some 12⟩, [⟨.duty, "Higher Education Coordinating Commission", "ensure application includes labor market need information", [], [], "", "", "licensing standards rule", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s345_330 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.duty, "Higher Education Coordinating Commission", "appoint representative advisory committee of 11 members", [], [], "3-year terms ending June 30", "11 members", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/a", some 1⟩, [⟨.effect, "seven committee members", "affiliated with career schools; max 1 out-of-state", [], [], "", "7 members", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/b", some 2⟩, [⟨.effect, "four committee members", "not eligible under paragraph (a); at least 1 graduate", [], [], "", "4 members", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 3⟩, [], true⟩,
    ⟨⟨x20, "2/a", some 4⟩, [⟨.duty, "advisory committee", "make recommendations concerning facility and training needs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/b", some 5⟩, [⟨.duty, "advisory committee", "recommend standards for career schools", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/c", some 6⟩, [⟨.duty, "advisory committee", "investigate and present findings on law operations", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "advisory committee", "investigations do not affect commission licensing authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/d", some 7⟩, [⟨.duty, "advisory committee", "consult with commission on refund schedule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/e", some 8⟩, [⟨.duty, "advisory committee", "make recommendations concerning rules under specified sections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 9⟩, [⟨.right, "advisory committee members", "compensation and expenses as provided in ORS 292.495", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s345_340 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.duty, "advisory committee", "recommend minimum standards for career school operation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s345_990 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.penalty, "violator of specified sections", "Class B misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s345_992 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.penalty, "violator of specified provisions or ORS 646.608", "civil penalty per schedule under ORS 345.995", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.procedure, "Higher Education Coordinating Commission", "impose civil penalties under ORS 183.745", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s345_995 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.power, "Higher Education Coordinating Commission", "adopt rules establishing civil penalty schedule", [], [], "after consulting advisory committee", "", "", [], ""⟩,
        ⟨.effect, "civil penalty", "may not exceed $500 per violation", [], [], "", "max $500", "", [], ""⟩,
        ⟨.duty, "Higher Education Coordinating Commission", "consult with Attorney General before adopting penalty schedule", [], [], "", "", "violations of ORS 345.120(3)(d)", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [], true⟩,
    ⟨⟨x24, "2/a", some 2⟩, [⟨.duty, "Higher Education Coordinating Commission", "consider past history in correcting violations", [], [], "", "", "imposing penalty", [], ""⟩], true⟩,
    ⟨⟨x24, "2/b", some 3⟩, [⟨.duty, "Higher Education Coordinating Commission", "consider prior violations", [], [], "", "", "imposing penalty", [], ""⟩], true⟩,
    ⟨⟨x24, "2/c", some 4⟩, [⟨.duty, "Higher Education Coordinating Commission", "consider economic and financial conditions", [], [], "", "", "imposing penalty", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 5⟩, [⟨.power, "Higher Education Coordinating Commission", "remit or mitigate penalty upon proper terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "4", some 6⟩, [⟨.power, "Higher Education Coordinating Commission", "impose penalty remitted or mitigated on condition", [], [], "period not exceeding 15 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "5", some 7⟩, [⟨.power, "Higher Education Coordinating Commission", "retain reasonable investigation and assessment costs", [], ["penalties deposited in Tuition Protection Fund"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s345_997 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.procedure, "State Treasury", "credit penalties recovered under ORS 345.992 to General Fund", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s345_010, c_s345_015, c_s345_017, c_s345_020, c_s345_030, c_s345_035, c_s345_040, c_s345_060, c_s345_070, c_s345_080, c_s345_110, c_s345_113, c_s345_115, c_s345_117, c_s345_120, c_s345_210, c_s345_230, c_s345_240, c_s345_320, c_s345_325, c_s345_330, c_s345_340, c_s345_990, c_s345_992, c_s345_995, c_s345_997]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s345_010, c_s345_015, c_s345_017, c_s345_020, c_s345_030, c_s345_035, c_s345_040, c_s345_060, c_s345_070, c_s345_080, c_s345_110, c_s345_113, c_s345_115, c_s345_117, c_s345_120, c_s345_210, c_s345_230, c_s345_240, c_s345_320, c_s345_325, c_s345_330, c_s345_340, c_s345_990, c_s345_992, c_s345_995, c_s345_997].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T345.N0
