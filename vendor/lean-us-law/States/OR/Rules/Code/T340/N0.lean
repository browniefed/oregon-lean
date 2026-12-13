import UsLaw.Kernel.Norm
import States.OR.Code.T340.S0

namespace States.OR.Rules.Code.T340.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T340.«s340.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T340.«s340.015»
noncomputable abbrev x2 : Sec := States.OR.Code.T340.«s340.025»
noncomputable abbrev x3 : Sec := States.OR.Code.T340.«s340.030»
noncomputable abbrev x4 : Sec := States.OR.Code.T340.«s340.040»
noncomputable abbrev x5 : Sec := States.OR.Code.T340.«s340.045»
noncomputable abbrev x6 : Sec := States.OR.Code.T340.«s340.050»
noncomputable abbrev x7 : Sec := States.OR.Code.T340.«s340.070»
noncomputable abbrev x8 : Sec := States.OR.Code.T340.«s340.073»
noncomputable abbrev x9 : Sec := States.OR.Code.T340.«s340.080»
noncomputable abbrev x10 : Sec := States.OR.Code.T340.«s340.083»
noncomputable abbrev x11 : Sec := States.OR.Code.T340.«s340.090»
noncomputable abbrev x12 : Sec := States.OR.Code.T340.«s340.300»
noncomputable abbrev x13 : Sec := States.OR.Code.T340.«s340.305»
noncomputable abbrev x14 : Sec := States.OR.Code.T340.«s340.310»
noncomputable abbrev x15 : Sec := States.OR.Code.T340.«s340.315»
noncomputable abbrev x16 : Sec := States.OR.Code.T340.«s340.320»
noncomputable abbrev x17 : Sec := States.OR.Code.T340.«s340.323»
noncomputable abbrev x18 : Sec := States.OR.Code.T340.«s340.326»
noncomputable abbrev x19 : Sec := States.OR.Code.T340.«s340.330»

noncomputable def c_s340_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Accelerated college credit program", "term defined by State Board rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [], true⟩,
    ⟨⟨x0, "2/a", some 2⟩, [⟨.definition, "At-risk student", "free or reduced lunch eligible student", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b", some 3⟩, [⟨.definition, "At-risk student", "at-risk student defined by board rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 4⟩, [⟨.definition, "Duplicate course", "course with scope identical to another", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/a", some 6⟩, [⟨.definition, "Eligible post-secondary course", "nonsectarian course leading to completion/degree", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/b", some 7⟩, [⟨.definition, "Eligible post-secondary course", "course not duplicate at resident school", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/c", some 8⟩, [], true⟩,
    ⟨⟨x0, "4/c/A", some 9⟩, [⟨.effect, "eligible post-secondary course", "includes academic courses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/c/B", some 10⟩, [⟨.effect, "eligible post-secondary course", "includes career and technical education courses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/c/C", some 11⟩, [⟨.effect, "eligible post-secondary course", "includes distance education courses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 12⟩, [], true⟩,
    ⟨⟨x0, "5/a", some 13⟩, [⟨.definition, "Eligible post-secondary institution", "community college", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/b", some 14⟩, [⟨.definition, "Eligible post-secondary institution", "public university listed in ORS 352.002", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/c", some 15⟩, [⟨.definition, "Eligible post-secondary institution", "Oregon Health and Science University", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/a", some 17⟩, [], true⟩,
    ⟨⟨x0, "6/a/A", some 18⟩, [⟨.definition, "Eligible student", "enrolled public student aged 16+", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/a/B/i", some 20⟩, [⟨.definition, "Eligible student", "enrolled student in grade 11-12", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/a/B/ii", some 21⟩, [⟨.definition, "Eligible student", "district-approved non-grade 11-12 student", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/a/C", some 22⟩, [⟨.definition, "Eligible student", "student with educational learning plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/a/D", some 23⟩, [⟨.definition, "Eligible student", "student not completing diploma requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/b", some 24⟩, [⟨.definition, "Eligible student", "excludes foreign exchange student", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 25⟩, [⟨.definition, "Expanded Options Program", "program created under ORS 340.005-340.090", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8", some 26⟩, [⟨.definition, "Scope", "depth and breadth of course content", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 17, some 18, some 20, some 21, some 22, some 23, some 24, some 25, some 26]⟩

noncomputable def c_s340_015 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.duty, "school district", "notify high schoolers and parents of program", [], [], "prior to February 15 yearly", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.duty, "school district", "notify transfer or returning dropout students", [], [], "", "", "enrollment materials", [], ""⟩], true⟩,
    ⟨⟨x1, "2/a", some 2⟩, [⟨.effect, "transfer student", "triggers enrollment materials notice requirement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 3⟩, [⟨.effect, "returning dropout student", "triggers enrollment materials notice requirement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 4⟩, [], true⟩,
    ⟨⟨x1, "3/a", some 5⟩, [⟨.duty, "school district", "establish process notifying at-risk students", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/b", some 6⟩, [⟨.duty, "school district", "identify dropouts and send program information", [], [], "", "", "family last-known address", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 7⟩, [⟨.duty, "school district", "notify student and parents of eligibility", [], [], "within 20 business days", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 8⟩, [⟨.power, "State Board of Education", "establish notice components by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5/a", some 9⟩, [⟨.duty, "State Board of Education", "include financial arrangements in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5/b", some 10⟩, [⟨.duty, "State Board of Education", "include transportation services in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5/c", some 11⟩, [⟨.duty, "State Board of Education", "include effect on graduation in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5/d", some 12⟩, [⟨.duty, "State Board of Education", "include noncompletion consequences in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5/e", some 13⟩, [⟨.duty, "State Board of Education", "include acceptance requirement in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5/f", some 14⟩, [⟨.duty, "State Board of Education", "include timeline requirements in notice", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s340_025 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "interested student", "notify resident district of enrollment intent", [], [], "prior to May 15 yearly", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.duty, "transfer or returning dropout", "indicate interest within 20 business days", [], [], "20 business days from enrollment", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 4⟩, [⟨.duty, "resident school district", "review graduation status and course applicability", [], [], "", "", "with student and parent", [], ""⟩], true⟩,
    ⟨⟨x2, "4/a", some 6⟩, [⟨.duty, "eligible student", "develop educational learning plan", [], [], "", "", "with advisory support team", [], ""⟩], true⟩,
    ⟨⟨x2, "4/b", some 7⟩, [], true⟩,
    ⟨⟨x2, "4/b/A", some 8⟩, [⟨.permission, "educational learning plan", "include student goals and proposed activities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/b/B", some 9⟩, [⟨.permission, "educational learning plan", "include relationship of courses to goals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/c", some 10⟩, [⟨.definition, "advisory support team", "may include student, parent, teacher, counselor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 4, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s340_030 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.permission, "eligible student", "apply to eligible post-secondary institution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "eligible post-secondary institution", "send written acceptance notice", [], [], "within 20 business days", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.duty, "eligible post-secondary institution", "provide academic advising to accepted student", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 3⟩, [⟨.power, "eligible post-secondary institution", "designate individual programs for eligible students", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5/a", some 5⟩, [⟨.duty, "school district", "establish duplicate course determination process", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5/b", some 6⟩, [⟨.duty, "school district", "notify student of duplicate course designation", [], [], "within 20 business days", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5/c/A", some 8⟩, [⟨.right, "student", "appeal duplicate course determination to board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5/c/B", some 9⟩, [⟨.duty, "school district board", "decide duplicate course appeal", [], [], "within 30 business days", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5/c/C", some 10⟩, [⟨.right, "student", "appeal board denial to Superintendent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5/d", some 11⟩, [⟨.duty, "Department of Education", "create process for duplicate course appeals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5/e", some 12⟩, [⟨.duty, "Superintendent", "issue decision on duplicate course appeal", [], [], "within 30 days of receipt", "", "", [], ""⟩,
        ⟨.effect, "course", "deemed not duplicate if timely undecided", [], [], "after 30 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "6", some 13⟩, [⟨.duty, "eligible student", "maintain satisfactory academic progress", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7", some 14⟩, [⟨.exemption, "eligible post-secondary institution", "not required to accept student", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s340_040 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.prohibition, "eligible post-secondary institution", "enroll eligible student in noneligible courses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.prohibition, "eligible student", "enroll in courses over two years", [], [], "", "max 2 academic years", "", [], ""⟩,
        ⟨.prohibition, "eligible student", "enroll in courses over one year", ["first enrolling in grade 12"], [], "", "max 1 academic year", "", [], ""⟩,
        ⟨.effect, "participation time", "reduced proportionately for midyear enrollments", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "summer sessions", "not counted against participation time", ["in year-round program"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.prohibition, "high school graduate", "participate in Expanded Options Program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 3⟩, [⟨.power, "State Board of Education", "establish credit-awarding procedure for districts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 4⟩, [⟨.duty, "school district", "notify student of granted credits", [], [], "prior to course start", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6", some 5⟩, [⟨.right, "eligible student", "appeal credit determination dispute", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "7", some 6⟩, [⟨.effect, "granted credits", "count toward graduation requirements", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "school district", "include completion and credits in record", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "student", "provide copy of course grade to district", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "school district", "indicate credits earned at post-secondary institution", [], [], "", "", "in education record", [], ""⟩], true⟩,
    ⟨⟨x4, "8", some 7⟩, [⟨.duty, "eligible post-secondary institution", "award post-secondary credit for college-level courses", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "other post-secondary institutions", "award credit after secondary school", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "post-secondary institution", "charge student for credit award", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s340_045 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.effect, "eligible student", "considered resident pupil for grant calculation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "Department of Education", "determine and provide ADMw grant amounts", [], [], "each fiscal year", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.duty, "school district and institution", "negotiate financial agreement in good faith", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.duty, "eligible post-secondary institution", "provide published refund policy to district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 4⟩, [⟨.right, "district or institution", "appeal good-faith negotiation to department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6", some 5⟩, [⟨.power, "Department of Education", "develop process and criteria for appeals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "7/a", some 7⟩, [⟨.power, "Department of Education", "order district and institution renegotiate", ["negotiations not in good faith"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "7/b", some 8⟩, [⟨.power, "Department of Education", "grant district waiver from program participation", ["negotiations in good faith"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8", some 9⟩, [⟨.effect, "department decision", "binding on district and institution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "9", some 10⟩, [⟨.duty, "resident school district", "enter instructional cost agreement for noncredit/nontuition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "10", some 11⟩, [⟨.effect, "eligible post-secondary institution", "not prohibited from receiving additional funds", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s340_050 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.exemption, "eligible student", "not eligible for state financial aid", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/a", some 2⟩, [⟨.right, "eligible student", "apply for reimbursement for course materials", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b", some 3⟩, [⟨.effect, "textbooks, fees, equipment, materials", "property of resident school district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 4⟩, [⟨.prohibition, "eligible post-secondary institution", "charge paid student for instructional costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 5⟩, [⟨.permission, "resident school district", "provide transportation services to students", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "district transportation costs", "considered approved transportation costs", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s340_070 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "resident school district", "provide required special education and services", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "special education student", "considered resident where parents reside", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.duty, "eligible post-secondary institution", "contract with district to provide services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/a", some 2⟩, [⟨.duty, "district and institution", "allow student to remain during hearing", [], [], "", "", "in contract", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b", some 3⟩, [⟨.duty, "district and institution", "require immediate notice of suspected disability", [], [], "", "", "in contract", [], ""⟩], true⟩,
    ⟨⟨x7, "2/c", some 4⟩, [⟨.duty, "district and institution", "require notice of possible suspension conduct", [], [], "", "", "in contract", [], ""⟩], true⟩,
    ⟨⟨x7, "2/d", some 5⟩, [⟨.duty, "district and institution", "require notice of parental complaints", [], [], "", "", "in contract", [], ""⟩], true⟩,
    ⟨⟨x7, "3/a", some 7⟩, [⟨.duty, "eligible post-secondary institution", "comply with State Board standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/b", some 8⟩, [⟨.duty, "State Board of Education", "establish standards for contracted institutions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/b/A", some 9⟩, [⟨.duty, "eligible post-secondary institution", "implement services per student's IEP", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/b/B", some 10⟩, [⟨.duty, "eligible post-secondary institution", "maintain confidentiality of education records", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s340_073 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.power, "public charter school", "participate in Expanded Options Program", [], [], "", "", "amending charter under ORS 338.065", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "public charter school", "negotiate and pay instructional costs directly", [], [], "", "", "eligible post-secondary institution", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.prohibition, "public charter school", "require additional funding from school sponsor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s340_080 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.effect, "eligible students", "maximum 330 quarter credit hours awarded", [], [], "each school year", "330 hours", "high school of 1,000 students", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.power, "State Board of Education", "establish proportional credit hour caps by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.power, "school district", "exceed credit hour caps", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4/a", some 6⟩, [⟨.duty, "school district board", "establish selection process giving priority to at-risk", ["applicants exceed credit hour cap"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4/b", some 7⟩, [], true⟩,
    ⟨⟨x9, "4/b/A", some 8⟩, [⟨.duty, "school district", "allow all eligible at-risk students participate", ["credit hour caps not exceeded"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4/b/B", some 9⟩, [⟨.permission, "school district", "allow non-at-risk eligible students participate", ["credit hour caps not exceeded"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5", some 10⟩, [⟨.exemption, "post-secondary courses", "exempt from ORS 340.005 to 340.090", ["student enrolled full-time in resident district"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s340_083 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.power, "school district", "request waiver from Department of Education", [], [], "", "", "ORS 340.005 to 340.090", [], ""⟩], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [⟨.duty, "Department of Education", "grant waiver", ["compliance would adversely impact finances"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x10, "1/b/A", some 3⟩, [⟨.duty, "Department of Education", "grant waiver", ["district offers accelerated college credit program", "at-risk participate without payment", "process meets criteria"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b/B", some 4⟩, [⟨.duty, "Department of Education", "grant waiver", ["district offers accelerated college credit program", "at-risk participate without payment", "process meets criteria"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b/C", some 5⟩, [], true⟩,
    ⟨⟨x10, "1/b/C/i", some 6⟩, [⟨.duty, "Department of Education", "grant waiver", ["district offers accelerated college credit program", "at-risk participate without payment", "process meets criteria"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b/C/ii", some 7⟩, [⟨.duty, "Department of Education", "grant waiver", ["district offers accelerated college credit program", "at-risk participate without payment", "process meets criteria"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b/C/iii", some 8⟩, [⟨.duty, "Department of Education", "grant waiver", ["district offers accelerated college credit program", "at-risk participate without payment", "process meets criteria"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 9⟩, [⟨.effect, "waiver duration", "maximum two school years", [], [], "", "2 school years", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 10⟩, [⟨.right, "school district", "apply for and receive unlimited waivers", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s340_090 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.effect, "existing program, agreement or plan", "unaffected by ORS 340.005 to 340.090", [], [], "in effect on January 1, 2006", "", "", [], ""⟩,
        ⟨.power, "parties to program, agreement, plan", "continue or renew program at discretion", [], [], "in effect on January 1, 2006", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.power, "school district and post-secondary institution", "initiate new post-secondary access program", [], [], "developed after January 1, 2006", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s340_300 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.definition, "accelerated college credit programs", "includes dual credit, two-plus-two, AP, IB", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [], true⟩,
    ⟨⟨x12, "2/a", some 2⟩, [⟨.duty, "school district", "provide grades 9-12 accelerated college programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/b", some 3⟩, [⟨.duty, "school district", "ensure grades 9-12 online access to programs", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s340_305 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], true⟩,
    ⟨⟨x13, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x13, "1/a/A", some 2⟩, [⟨.definition, "accelerated learning entity", "entity assisting with college credit options", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/a/B", some 3⟩, [⟨.definition, "accelerated learning entity", "entity providing standardized testing for options", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b", some 4⟩, [⟨.definition, "accelerated learning options", "meaning given by State Board rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 5⟩, [⟨.duty, "Superintendent of Public Instruction", "make available accelerated learning information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 6⟩, [⟨.duty, "Superintendent of Public Instruction", "publish resources information on department website", [], [], "updated annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 7⟩, [⟨.duty, "Superintendent of Public Instruction", "contact certain high schools annually with resources", [], [], "annually", "", "schools offering 3 or fewer subjects", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s340_310 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "Higher Education Coordinating Commission", "develop statewide standards for dual credit programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/a", some 1⟩, [⟨.duty, "Higher Education Coordinating Commission", "establish dual high school and college credit", [], [], "", "", "grades 9 through 12", [], ""⟩], true⟩,
    ⟨⟨x14, "1/b", some 2⟩, [⟨.duty, "Higher Education Coordinating Commission", "establish teacher collaboration and alignment standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/c", some 3⟩, [⟨.duty, "Higher Education Coordinating Commission", "establish career and technical organization standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 4⟩, [⟨.duty, "high school, community college, university", "implement statewide dual credit standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 5⟩, [⟨.duty, "school district, community college, university", "submit annual dual credit performance report", [], [], "annually", "", "", [], ""⟩,
        ⟨.power, "Higher Education Coordinating Commission", "establish required contents of dual credit report", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s340_315 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.definition, "accelerated college credit programs", "includes dual credit, two-plus-two, AP, IB", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s340_320 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "Department of Education", "administer instructor grant program", [], [], "", "", "with Higher Education Coordinating Commission", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.purpose, "Accelerated College Credit Instructor Grant Program", "provide education or training to instructors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [⟨.right, "school, ESD, community college, institution", "apply for instructor grant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 3⟩, [], true⟩,
    ⟨⟨x16, "4/a", some 4⟩, [⟨.power, "grant recipient", "expand support for professional learning opportunities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/b", some 5⟩, [⟨.power, "grant recipient", "ensure online access to graduate courses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/c", some 6⟩, [⟨.power, "grant recipient", "improve professional relationships among instructors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/d", some 7⟩, [⟨.power, "grant recipient", "develop online graduate courses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/e", some 8⟩, [⟨.power, "grant recipient", "collect and analyze qualitative experience data", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 9⟩, [], true⟩,
    ⟨⟨x16, "5/a", some 10⟩, [⟨.power, "Department of Education", "accept contributions and agree to conditions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5/b", some 11⟩, [⟨.power, "Department of Education", "enter into agreements for teacher training funding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "6", some 12⟩, [⟨.appropriation, "funds received under section", "paid into Accelerated College Credit Account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "7", some 13⟩, [⟨.duty, "Department of Education", "submit annual grant report to committee", [], [], "by December 1 each year", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s340_323 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "Department of Education", "administer planning partnership grant program", [], [], "", "", "with Higher Education Coordinating Commission", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.purpose, "Accelerated College Credit Planning Partnership Grant Program", "encourage partnerships offering accelerated programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x17, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x17, "3", some 4⟩, [⟨.right, "school district, consortium, ESD", "apply to department for grant", ["meets student participation or demographic criteria", "has qualifying plan", "has partnership agreement"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/a/A", some 6⟩, [], true⟩,
    ⟨⟨x17, "3/a/B", some 7⟩, [], true⟩,
    ⟨⟨x17, "3/b", some 8⟩, [], true⟩,
    ⟨⟨x17, "3/b/A", some 9⟩, [], true⟩,
    ⟨⟨x17, "3/b/B", some 10⟩, [], true⟩,
    ⟨⟨x17, "3/b/C", some 11⟩, [], true⟩,
    ⟨⟨x17, "3/c", some 12⟩, [], true⟩,
    ⟨⟨x17, "4", some 13⟩, [], true⟩,
    ⟨⟨x17, "4/a", some 14⟩, [⟨.power, "grant recipient", "distribute information to students and families", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/b", some 15⟩, [⟨.power, "grant recipient", "provide academic advising to students", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/c", some 16⟩, [⟨.power, "grant recipient", "promote culture encouraging post-secondary education", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/d", some 17⟩, [⟨.power, "grant recipient", "develop courses and ensure curriculum alignment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/e", some 18⟩, [⟨.power, "grant recipient", "hire staff to provide instruction and support", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/f", some 19⟩, [⟨.power, "grant recipient", "facilitate collaboration between high school and faculty", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/g", some 20⟩, [⟨.power, "grant recipient", "coordinate regional offerings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/h", some 21⟩, [⟨.power, "grant recipient", "leverage emerging best practices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/i", some 22⟩, [⟨.power, "grant recipient", "purchase books and materials excluding test fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/j", some 23⟩, [⟨.power, "grant recipient", "provide classroom supplies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5", some 24⟩, [⟨.procedure, "Department of Education", "award grants based on board rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6", some 25⟩, [⟨.duty, "grant-funded course", "comply with credit transferability standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "7/a", some 27⟩, [⟨.power, "Department of Education", "accept contributions and agree to conditions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "7/b", some 28⟩, [⟨.appropriation, "funds received under section", "paid into Accelerated College Credit Account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "8", some 29⟩, [⟨.duty, "Department of Education", "submit annual grant report to committee", [], [], "by December 1 each year", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 27, some 28, some 29]⟩

noncomputable def c_s340_326 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.duty, "Department of Education", "administer partnership enhancement grant program", [], [], "", "", "with Higher Education Coordinating Commission", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.purpose, "Accelerated College Credit Partnership Enhancement Grant Program", "enhance accelerated college credit programs and partnerships", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [⟨.right, "school district or post-secondary institution", "apply to department for grant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 3⟩, [], true⟩,
    ⟨⟨x18, "4/a", some 4⟩, [⟨.power, "grant recipient", "establish equitable and sustainable funding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/b", some 5⟩, [⟨.power, "grant recipient", "encourage high school and faculty collaboration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/c", some 6⟩, [⟨.power, "grant recipient", "ensure information distribution to students and families", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/d", some 7⟩, [⟨.power, "grant recipient", "coordinate programs within and across regions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/e", some 8⟩, [⟨.power, "grant recipient", "collect and analyze qualitative experience data", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5", some 9⟩, [⟨.procedure, "Department of Education", "award grants based on board rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5/a", some 10⟩, [], true⟩,
    ⟨⟨x18, "5/b", some 11⟩, [], true⟩,
    ⟨⟨x18, "6/a", some 13⟩, [⟨.power, "Department of Education", "accept contributions and agree to conditions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "6/b", some 14⟩, [⟨.appropriation, "funds received under section", "paid into Accelerated College Credit Account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "7", some 15⟩, [⟨.duty, "Department of Education", "submit annual grant report to committee", [], [], "by December 1 each year", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 13, some 14, some 15]⟩

noncomputable def c_s340_330 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.establishment, "Accelerated College Credit Account", "established in State Treasury", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.appropriation, "Accelerated College Credit Account", "consists of legislative appropriations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.appropriation, "interest earned", "credited to Accelerated College Credit Account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 3⟩, [⟨.appropriation, "Accelerated College Credit Account", "continuously appropriated to Department of Education", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Education", "determine biennial distribution amount per program", [], [], "", "", "with Higher Education Coordinating Commission", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def all : List Coverage := [c_s340_005, c_s340_015, c_s340_025, c_s340_030, c_s340_040, c_s340_045, c_s340_050, c_s340_070, c_s340_073, c_s340_080, c_s340_083, c_s340_090, c_s340_300, c_s340_305, c_s340_310, c_s340_315, c_s340_320, c_s340_323, c_s340_326, c_s340_330]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s340_005, c_s340_015, c_s340_025, c_s340_030, c_s340_040, c_s340_045, c_s340_050, c_s340_070, c_s340_073, c_s340_080, c_s340_083, c_s340_090, c_s340_300, c_s340_305, c_s340_310, c_s340_315, c_s340_320, c_s340_323, c_s340_326, c_s340_330].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T340.N0
