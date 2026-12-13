import UsLaw.Kernel.Norm
import States.OR.Code.T444.S0

namespace States.OR.Rules.Code.T444.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T444.«s444.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T444.«s444.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T444.«s444.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T444.«s444.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T444.«s444.050»
noncomputable abbrev x5 : Sec := States.OR.Code.T444.«s444.110»
noncomputable abbrev x6 : Sec := States.OR.Code.T444.«s444.120»
noncomputable abbrev x7 : Sec := States.OR.Code.T444.«s444.130»
noncomputable abbrev x8 : Sec := States.OR.Code.T444.«s444.140»
noncomputable abbrev x9 : Sec := States.OR.Code.T444.«s444.150»
noncomputable abbrev x10 : Sec := States.OR.Code.T444.«s444.160»
noncomputable abbrev x11 : Sec := States.OR.Code.T444.«s444.170»
noncomputable abbrev x12 : Sec := States.OR.Code.T444.«s444.180»
noncomputable abbrev x13 : Sec := States.OR.Code.T444.«s444.190»
noncomputable abbrev x14 : Sec := States.OR.Code.T444.«s444.200»
noncomputable abbrev x15 : Sec := States.OR.Code.T444.«s444.210»
noncomputable abbrev x16 : Sec := States.OR.Code.T444.«s444.220»
noncomputable abbrev x17 : Sec := States.OR.Code.T444.«s444.230»
noncomputable abbrev x18 : Sec := States.OR.Code.T444.«s444.240»
noncomputable abbrev x19 : Sec := States.OR.Code.T444.«s444.300»
noncomputable abbrev x20 : Sec := States.OR.Code.T444.«s444.310»
noncomputable abbrev x21 : Sec := States.OR.Code.T444.«s444.320»
noncomputable abbrev x22 : Sec := States.OR.Code.T444.«s444.330»

noncomputable def c_s444_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.establishment, "Oregon Health and Science University", "designated to administer children with disabilities program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.duty, "Oregon Health and Science University", "supervise program services not administered directly", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s444_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], true⟩,
    ⟨⟨x1, "1", some 0⟩, [⟨.power, "Oregon Health and Science University", "make rules administering services to disabled children", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.power, "Oregon Health and Science University", "accept, expend and disburse federal funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.duty, "Oregon Health and Science University", "make required reports to federal government", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 3⟩, [⟨.power, "Oregon Health and Science University", "cooperate with health groups and vocational agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 4⟩, [⟨.power, "Oregon Health and Science University", "cooperate with federal government in administering services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6", some 5⟩, [⟨.power, "Oregon Health and Science University", "accept funds from private sources for care", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "7", some 6⟩, [⟨.power, "Oregon Health and Science University", "accept fees for rendered services", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s444_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.duty, "Oregon Health and Science University", "administer services for children with disabilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.power, "Oregon Health and Science University", "establish qualifications of medical and nursing personnel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.power, "Oregon Health and Science University", "establish standards of practice, hospitalization, clinics", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s444_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.establishment, "Services for Children Account", "created in General Fund of State Treasury", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "State Treasurer", "deposit ORS 444.020 moneys in account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.appropriation, "General Fund", "continuously appropriated to DAS for OHSU program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 3⟩, [⟨.duty, "Oregon Department of Administrative Services", "draw warrants to pay OHSU-approved claims", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s444_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.prohibition, "state official, agent, representative", "take charge of child over parental objection", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s444_110 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.power, "judge", "appoint examining physician for child on motion", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "judge", "appoint examining physician on filed complaint", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "examining physician", "make written report in duplicate to judge", [], [], "within time fixed by judge", "", "", [], ""⟩,
        ⟨.duty, "examining physician", "send duplicate report to OHSU with patient", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.power, "judge", "appoint person to investigate complaint allegations", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s444_120 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [⟨.duty, "judge", "fix day for complaint hearing", [], [], "upon filing physician report", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [⟨.duty, "judge", "cause service of hearing notice on custodian", [], [], "upon filing physician report", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/c", some 3⟩, [⟨.duty, "judge", "notify district attorney of hearing", [], [], "upon filing physician report", "", "", [], ""⟩,
        ⟨.duty, "district attorney", "appear and conduct hearing proceedings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 4⟩, [⟨.right, "parties", "introduce evidence at complaint hearing", [], [], "", "", "", [], ""⟩,
        ⟨.power, "judge", "order child sent to OHSU", ["remediable condition", "unable to pay", "consent"], [], "", "", "", [], ""⟩,
        ⟨.duty, "person legally chargeable or state", "provide child proper and sufficient clothing", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s444_130 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [⟨.duty, "president of OHSU", "provide hospital facilities for child if available", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [⟨.duty, "president of OHSU", "designate OHSU clinic for patient's treatment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 3⟩, [⟨.exemption, "Oregon Health and Science University", "not required to receive child without probable benefit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 4⟩, [⟨.duty, "physician or surgeon in charge", "proceed with diligence to treat admitted patient", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Health and Science University", "provide proper hospital care during patient's stay", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s444_140 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.duty, "physician or surgeon", "report examination and reasons for declining treatment", ["treatment declined"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Health and Science University", "preserve duplicate report in records; transmit original", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s444_150 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.prohibition, "physician or surgeon", "charge or receive compensation for committed patient", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s444_160 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [], true⟩,
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "superintendent or designated person", "keep correct account of patient costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.duty, "superintendent or designated person", "file monthly sworn statement of expenses", [], [], "monthly", "", "judge exercising jurisdiction", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s444_170 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.duty, "judge", "present OHSU statement to county commissioners", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board of county commissioners", "approve correct statement and direct warrants", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "transmit drawn warrants to OHSU", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "OHSU", "deposit warrants to credited university hospital funds", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county treasurer", "pay warrants from poor relief funds", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s444_180 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.power, "judge", "appoint person to accompany child", [], [], "", "", "OHSU to or from designated place", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s444_190 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.right, "appointed attendant or investigator", "receive $3 daily and necessary expenses", [], ["parent, relative, or salaried officer"], "", "$3 per day", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.right, "examining physician", "receive up to $5 plus necessary expenses", [], [], "", "up to $5", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.duty, "claimant for compensation", "present itemized sworn statement to juvenile judge", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board of county commissioners", "allow approved claim from poor relief funds", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s444_200 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], true⟩,
    ⟨⟨x14, "1/a", some 1⟩, [⟨.permission, "OHSU", "pay necessary patient return expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/b", some 2⟩, [⟨.permission, "OHSU", "pay attendant necessary expenses and $3 daily", [], ["parent, relative, or salaried person"], "", "up to $3 per day", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 3⟩, [⟨.duty, "OHSU", "present itemized verified per diem and expenses", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board of county commissioners", "allow per diem and expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s444_210 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.power, "judge", "order child sent to designated hospital", ["written request by child's custodian"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.effect, "institution receiving child", "accepts applicable provisions of ORS chapter 444", [], ["ORS 444.220"], "", "", "", [], ""⟩,
        ⟨.duty, "institution receiving child", "furnish requisite care without compensation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s444_220 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.duty, "person in charge of institution", "perform duties set forth in ORS 444.160", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "warrants for bills", "payable to the non-affiliated institution", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s444_230 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.prohibition, "any person", "treat child for undescribed ailment", [], ["permitted by parents or guardians"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.prohibition, "any person", "use child for experimentation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s444_240 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.duty, "OHSU", "prepare examination blanks for examining physician", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.duty, "OHSU", "send blanks to juvenile court judge", [], [], "", "", "", [], ""⟩,
        ⟨.power, "president of OHSU", "determine number of blanks printed and distributed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [⟨.procedure, "OHSU", "audit, allow and pay printing bills", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s444_300 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.duty, "Oregon Health Authority", "establish statewide childhood diabetes database", ["funding available"], [], "", "", "", [], ""⟩,
        ⟨.purpose, "childhood diabetes database", "serve as repository and research resource", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.effect, "childhood diabetes database", "includes data provided under 444.310 and 444.320", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [], true⟩,
    ⟨⟨x19, "3/a", some 3⟩, [⟨.power, "Oregon Health Authority", "adopt rules to carry out diabetes reporting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/b", some 4⟩, [⟨.power, "Oregon Health Authority", "adopt rules for third-party confidential data use", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s444_310 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.duty, "Oregon Health Authority", "conduct annual school diabetes survey", [], [], "completed by June 15", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1", some 0⟩, [⟨.duty, "public school", "report student name and address", [], [], "", "", "students with diabetes", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.duty, "public school", "report student gender", [], [], "", "", "students with diabetes", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.duty, "public school", "report student date of birth", [], [], "", "", "students with diabetes", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 3⟩, [⟨.duty, "public school", "report type of diabetes diagnosed", [], [], "", "", "students with diabetes", [], ""⟩], true⟩,
    ⟨⟨x20, "5", some 4⟩, [⟨.duty, "public school", "report date of diagnosis", [], [], "", "", "students with diabetes", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s444_320 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.definition, "child", "individual 18 years of age or younger", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [], true⟩,
    ⟨⟨x21, "2/a", some 2⟩, [⟨.duty, "physician", "report child name and address to authority", [], [], "upon diagnosing or treating diabetes", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/b", some 3⟩, [⟨.duty, "physician", "report child gender to authority", [], [], "upon diagnosing or treating diabetes", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/c", some 4⟩, [⟨.duty, "physician", "report child date of birth to authority", [], [], "upon diagnosing or treating diabetes", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/d", some 5⟩, [⟨.duty, "physician", "report type of child's diabetes", [], [], "upon diagnosing or treating diabetes", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/e", some 6⟩, [⟨.duty, "physician", "report diagnosis or first treatment date", [], [], "upon diagnosing or treating diabetes", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s444_330 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.effect, "identifying information on children", "confidential and privileged", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "person with data access", "be examined in proceeding regarding database data", [], ["public health enforcement"], "", "", "", [], ""⟩,
        ⟨.duty, "researcher using confidential data", "obtain human research committee review and approval", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s444_010, c_s444_020, c_s444_030, c_s444_040, c_s444_050, c_s444_110, c_s444_120, c_s444_130, c_s444_140, c_s444_150, c_s444_160, c_s444_170, c_s444_180, c_s444_190, c_s444_200, c_s444_210, c_s444_220, c_s444_230, c_s444_240, c_s444_300, c_s444_310, c_s444_320, c_s444_330]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s444_010, c_s444_020, c_s444_030, c_s444_040, c_s444_050, c_s444_110, c_s444_120, c_s444_130, c_s444_140, c_s444_150, c_s444_160, c_s444_170, c_s444_180, c_s444_190, c_s444_200, c_s444_210, c_s444_220, c_s444_230, c_s444_240, c_s444_300, c_s444_310, c_s444_320, c_s444_330].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T444.N0
