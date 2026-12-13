import UsLaw.Kernel.Norm
import States.OR.Code.T206.S0

namespace States.OR.Rules.Code.T206.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T206.«s206.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T206.«s206.015»
noncomputable abbrev x2 : Sec := States.OR.Code.T206.«s206.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T206.«s206.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T206.«s206.050»
noncomputable abbrev x5 : Sec := States.OR.Code.T206.«s206.060»
noncomputable abbrev x6 : Sec := States.OR.Code.T206.«s206.070»
noncomputable abbrev x7 : Sec := States.OR.Code.T206.«s206.080»
noncomputable abbrev x8 : Sec := States.OR.Code.T206.«s206.090»
noncomputable abbrev x9 : Sec := States.OR.Code.T206.«s206.100»
noncomputable abbrev x10 : Sec := States.OR.Code.T206.«s206.110»
noncomputable abbrev x11 : Sec := States.OR.Code.T206.«s206.120»
noncomputable abbrev x12 : Sec := States.OR.Code.T206.«s206.180»
noncomputable abbrev x13 : Sec := States.OR.Code.T206.«s206.210»
noncomputable abbrev x14 : Sec := States.OR.Code.T206.«s206.310»
noncomputable abbrev x15 : Sec := States.OR.Code.T206.«s206.315»
noncomputable abbrev x16 : Sec := States.OR.Code.T206.«s206.325»
noncomputable abbrev x17 : Sec := States.OR.Code.T206.«s206.330»
noncomputable abbrev x18 : Sec := States.OR.Code.T206.«s206.345»
noncomputable abbrev x19 : Sec := States.OR.Code.T206.«s206.355»
noncomputable abbrev x20 : Sec := States.OR.Code.T206.«s206.991»

noncomputable def c_s206_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.establishment, "sheriff", "chief executive officer of county", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.duty, "sheriff", "arrest and commit peace-breakers and offenders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.duty, "sheriff", "defend county against peace or safety threats", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.duty, "sheriff", "execute court process and orders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.duty, "sheriff", "execute warrants delivered by public officers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.duty, "sheriff", "attend named courts upon call and obey", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s206_015 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.duty, "candidate for sheriff", "be at least 21 years old", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.duty, "candidate for sheriff", "meet law enforcement and education requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/c", some 3⟩, [⟨.duty, "candidate for sheriff", "have no disqualifying criminal conviction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 4⟩, [⟨.definition, "two years' post-high-school education", "four semesters or six quarters classroom study", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 5⟩, [⟨.duty, "elected or appointed sheriff", "obtain police officer certification within year", [], [], "<=1 year after taking office; u:certified when filing or appointed", "", "", [], ""⟩,
        ⟨.duty, "sheriff", "file certification with county election official", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county governing body", "declare sheriff office vacant", ["sheriff uncertified within one year"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 6⟩, [⟨.power, "Department of Public Safety Standards", "establish eligibility determination procedure", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Public Safety Standards", "file eligibility determination with election official", [], [], "<=61st day before election", "", "", [], ""⟩,
        ⟨.prohibition, "county election official", "place ineligible individual on ballot", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s206_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.duty, "officer", "execute process and make written return", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "sheriff", "demand delivery of concealed personal property", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "sheriff", "use reasonable force to enter and take", ["delivery not made"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s206_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.duty, "officer", "deliver written memorandum upon fee payment", ["required on delivery of paper"], [], "", "", "", [], ""⟩,
        ⟨.duty, "officer", "deliver copy of paper without fee", ["required by law or party request"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s206_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.power, "officer", "command adult county inhabitants to assist", ["resistance to process apprehended"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.exemption, "active National Guard members", "service commanded under subsection (1)", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s206_060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.effect, "sheriff", "justified executing process regular on face", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s206_070 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.effect, "party direction or authority", "excuses sheriff liability only if in writing", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s206_080 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.duty, "county clerk", "give new qualified sheriff certificate under seal", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "new sheriff", "serve certificate upon former sheriff", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "former sheriff", "powers cease upon service of certificate", [], ["otherwise specially provided"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s206_090 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], true⟩,
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "former sheriff", "deliver county jail and property to successor", [], [], "<=1 day after certificate service", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "former sheriff", "deliver confined prisoners to successor", [], [], "<=1 day after certificate service", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.duty, "former sheriff", "deliver process relating to prisoner confinement", [], [], "<=1 day after certificate service", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 3⟩, [⟨.duty, "former sheriff", "deliver unexecuted arrest process and juror papers", [], [], "<=1 day after certificate service", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 4⟩, [⟨.duty, "former sheriff", "deliver executions and final process", [], ["executed or begun by collection levy", "t:<=1 day after certificate service"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "6", some 5⟩, [⟨.duty, "former sheriff", "deliver unexecuted provisional remedy process", [], [], "<=1 day after certificate service", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s206_100 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.duty, "former sheriff", "deliver written assignment of delivered items", [], [], "at time of delivery", "", "", [], ""⟩,
        ⟨.duty, "new sheriff", "acknowledge receipt in writing on assignment", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "new sheriff", "furnish former sheriff certified copy", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "new sheriff", "file original assignment in clerk's office", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s206_110 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "former sheriff", "return all fully executed process", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "successor sheriff", "complete execution of commenced final process", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.duty, "sheriff in office", "execute conveyance to purchaser", ["predecessor failed or deed defective lost"], [], "", "", "", [], ""⟩,
        ⟨.effect, "corrective sheriff conveyance", "relates back to original deed date", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "corrective sheriff conveyance", "has same effect as predecessor conveyance", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s206_120 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.duty, "former sheriff", "turn over official money immediately to successor", [], [], "immediately upon term ending", "", "", [], ""⟩,
        ⟨.duty, "former sheriff", "file duplicate itemized receipts with treasurer", [], [], "immediately upon term ending", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s206_180 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.duty, "sheriff", "keep office at county-designated court location", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s206_210 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [], true⟩,
    ⟨⟨x13, "1", some 0⟩, [⟨.power, "sheriff", "assign office duties to departments and divisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.power, "sheriff", "coordinate assistants and deputies across duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.power, "sheriff", "secure cooperation among staff across divisions", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s206_310 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.procedure, "serving party", "personally serve papers on sheriff as specified", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s206_315 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.right, "sheriff", "receive actual and necessary transport expenses", [], [], "", "", "from county", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.right, "counties", "receive state reimbursement for sheriff expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [], true⟩,
    ⟨⟨x15, "3/a", some 3⟩, [⟨.effect, "state reimbursement", "full reimbursement", [], [], "", "", "persons with mental illness", [], ""⟩], true⟩,
    ⟨⟨x15, "3/b", some 4⟩, [⟨.effect, "state reimbursement", "full reimbursement", [], [], "", "", "returning parole violator", [], ""⟩], true⟩,
    ⟨⟨x15, "3/c", some 5⟩, [⟨.effect, "state reimbursement", "75 percent reimbursement", [], [], "", "75%", "transporting convict", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s206_325 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.right, "sheriff", "claim reasonable property care sums", [], [], "", "", "from plaintiff or moving party", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s206_330 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.right, "sheriff", "demand and receive lawfully offered reward", ["sheriff earned reward by compliance"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s206_345 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.power, "sheriff", "enter into contracts with county board", [], [], "", "", "under ORS 190.010", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.power, "sheriff and deputies", "exercise authority under intergovernmental contract", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s206_355 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.prohibition, "unauthorized person", "wear use copy or imitate sheriff uniform", [], ["sheriff designee or regular deputy"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s206_991 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.penalty, "violator of ORS 206.355", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s206_010, c_s206_015, c_s206_030, c_s206_040, c_s206_050, c_s206_060, c_s206_070, c_s206_080, c_s206_090, c_s206_100, c_s206_110, c_s206_120, c_s206_180, c_s206_210, c_s206_310, c_s206_315, c_s206_325, c_s206_330, c_s206_345, c_s206_355, c_s206_991]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s206_010, c_s206_015, c_s206_030, c_s206_040, c_s206_050, c_s206_060, c_s206_070, c_s206_080, c_s206_090, c_s206_100, c_s206_110, c_s206_120, c_s206_180, c_s206_210, c_s206_310, c_s206_315, c_s206_325, c_s206_330, c_s206_345, c_s206_355, c_s206_991].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T206.N0
