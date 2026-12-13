import UsLaw.Kernel.Norm
import States.OR.Code.T35.S0

namespace States.OR.Rules.Code.T35.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T35.«s35.015»
noncomputable abbrev x1 : Sec := States.OR.Code.T35.«s35.018»
noncomputable abbrev x2 : Sec := States.OR.Code.T35.«s35.205»
noncomputable abbrev x3 : Sec := States.OR.Code.T35.«s35.215»
noncomputable abbrev x4 : Sec := States.OR.Code.T35.«s35.220»
noncomputable abbrev x5 : Sec := States.OR.Code.T35.«s35.235»
noncomputable abbrev x6 : Sec := States.OR.Code.T35.«s35.245»
noncomputable abbrev x7 : Sec := States.OR.Code.T35.«s35.255»
noncomputable abbrev x8 : Sec := States.OR.Code.T35.«s35.265»
noncomputable abbrev x9 : Sec := States.OR.Code.T35.«s35.275»
noncomputable abbrev x10 : Sec := States.OR.Code.T35.«s35.285»
noncomputable abbrev x11 : Sec := States.OR.Code.T35.«s35.295»
noncomputable abbrev x12 : Sec := States.OR.Code.T35.«s35.300»
noncomputable abbrev x13 : Sec := States.OR.Code.T35.«s35.305»
noncomputable abbrev x14 : Sec := States.OR.Code.T35.«s35.315»
noncomputable abbrev x15 : Sec := States.OR.Code.T35.«s35.325»
noncomputable abbrev x16 : Sec := States.OR.Code.T35.«s35.335»
noncomputable abbrev x17 : Sec := States.OR.Code.T35.«s35.346»
noncomputable abbrev x18 : Sec := States.OR.Code.T35.«s35.348»
noncomputable abbrev x19 : Sec := States.OR.Code.T35.«s35.350»
noncomputable abbrev x20 : Sec := States.OR.Code.T35.«s35.352»
noncomputable abbrev x21 : Sec := States.OR.Code.T35.«s35.355»
noncomputable abbrev x22 : Sec := States.OR.Code.T35.«s35.365»
noncomputable abbrev x23 : Sec := States.OR.Code.T35.«s35.375»
noncomputable abbrev x24 : Sec := States.OR.Code.T35.«s35.385»
noncomputable abbrev x25 : Sec := States.OR.Code.T35.«s35.390»
noncomputable abbrev x26 : Sec := States.OR.Code.T35.«s35.395»
noncomputable abbrev x27 : Sec := States.OR.Code.T35.«s35.400»
noncomputable abbrev x28 : Sec := States.OR.Code.T35.«s35.405»
noncomputable abbrev x29 : Sec := States.OR.Code.T35.«s35.410»
noncomputable abbrev x30 : Sec := States.OR.Code.T35.«s35.415»
noncomputable abbrev x31 : Sec := States.OR.Code.T35.«s35.500»
noncomputable abbrev x32 : Sec := States.OR.Code.T35.«s35.505»
noncomputable abbrev x33 : Sec := States.OR.Code.T35.«s35.510»
noncomputable abbrev x34 : Sec := States.OR.Code.T35.«s35.515»
noncomputable abbrev x35 : Sec := States.OR.Code.T35.«s35.520»
noncomputable abbrev x36 : Sec := States.OR.Code.T35.«s35.525»
noncomputable abbrev x37 : Sec := States.OR.Code.T35.«s35.530»
noncomputable abbrev x38 : Sec := States.OR.Code.T35.«s35.550»
noncomputable abbrev x39 : Sec := States.OR.Code.T35.«s35.555»
noncomputable abbrev x40 : Sec := States.OR.Code.T35.«s35.560»
noncomputable abbrev x41 : Sec := States.OR.Code.T35.«s35.565»
noncomputable abbrev x42 : Sec := States.OR.Code.T35.«s35.570»
noncomputable abbrev x43 : Sec := States.OR.Code.T35.«s35.575»
noncomputable abbrev x44 : Sec := States.OR.Code.T35.«s35.600»
noncomputable abbrev x45 : Sec := States.OR.Code.T35.«s35.605»
noncomputable abbrev x46 : Sec := States.OR.Code.T35.«s35.610»
noncomputable abbrev x47 : Sec := States.OR.Code.T35.«s35.615»
noncomputable abbrev x48 : Sec := States.OR.Code.T35.«s35.620»
noncomputable abbrev x49 : Sec := States.OR.Code.T35.«s35.625»

noncomputable def c_s35_015 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.prohibition, "public body", "condemn specified private property to convey", [], ["otherwise provided in this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [], true⟩,
    ⟨⟨x0, "2/a", some 2⟩, [⟨.exemption, "health or safety danger property", "exempt from subsection (1) condemnation ban", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b", some 3⟩, [⟨.exemption, "removable timber, crops, gravel or fixtures", "exempt from subsection (1) condemnation ban", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/c", some 4⟩, [⟨.exemption, "transportation or utility facilities property", "exempt from subsection (1) condemnation ban", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 5⟩, [⟨.permission, "public body", "lease public facility portion for retail", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 6⟩, [⟨.power, "public body", "publish notice of intent to condemn", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "lot conveyed after published notice", "subsection (1) ban temporarily inapplicable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 7⟩, [⟨.effect, "subsection (1)", "does not affect financing nonpossessory conveyance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 8⟩, [⟨.duty, "court", "independently determine taking compliance without deference", [], [], "", "", "", [], ""⟩,
        ⟨.right, "property owner", "reasonable attorney fees, expenses and disbursements", ["taking noncompliant with section"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s35_018 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.effect, "remaining portions of 2007 c.1", "remain in full force and effect", ["any portions declared invalid"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s35_205 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.definition, "chapter citation", "General Condemnation Procedure Act", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s35_215 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], true⟩,
    ⟨⟨x3, "1", some 0⟩, [⟨.definition, "condemner", "state, political subdivision, agency or private corporation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.definition, "owner or owner of the property", "owner of property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.definition, "person", "ORS 174.100 person, state, or political subdivision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 3⟩, [⟨.definition, "private condemner", "private corporation with eminent domain power", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 4⟩, [⟨.definition, "property", "real or personal property subject to condemnation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "6", some 5⟩, [⟨.definition, "public condemner", "condemner other than private condemner", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s35_220 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.power, "condemner", "enter, examine, survey, test and sample property", [], ["requirements of section"], "", "", "", [], ""⟩,
        ⟨.prohibition, "condemner", "enter without attempting actual notice", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "condemner", "post written notice conspicuously", ["condemner has not provided actual notice"], [], "", "", "", [], ""⟩,
        ⟨.duty, "condemner", "include name, contact and purpose in notice", [], [], "", "", "", [], ""⟩,
        ⟨.power, "condemner", "test or sample property", [], ["consent or subsection (2) order"], "", "", "", [], ""⟩,
        ⟨.duty, "condemner", "conform testing and sampling with laws", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "condemner", "provide testing and sampling results to owner", ["requested by owner"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.power, "condemner", "file petition seeking entry and testing order", ["owner objects or withholds consent"], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "enter order establishing entry terms and conditions", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "court", "establish reasonable compensation in proceeding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [], true⟩,
    ⟨⟨x4, "3/a", some 3⟩, [⟨.right, "owner", "reasonable compensation for physical damage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/b", some 4⟩, [⟨.right, "owner", "reasonable compensation for substantial possession interference", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 5⟩, [⟨.prohibition, "owner", "receive duplicate compensation in condemnation action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 6⟩, [⟨.effect, "section", "does not affect condemner's other liabilities", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s35_235 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "condemner", "attempt agreement on compensation and damages", ["necessity determined", "resolution declared"], ["ORS 758.015 and 836.050"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.effect, "public condemner resolution or ordinance", "presumptive evidence of necessity and proper planning", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.effect, "private condemner action commencement", "creates disputable presumption of necessity and planning", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.duty, "court", "determine validity of presumptions in summary proceeding", ["raised", "t:prior to trial"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 4⟩, [⟨.exemption, "condemner", "attempting agreement not prerequisite", ["owner concealed or cannot be found"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s35_245 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.power, "condemner", "commence condemnation action in circuit court", ["unable to agree or locate owner"], [], "", "", "county where property mostly located", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.procedure, "condemner", "commence action against record title person", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "condemner", "include lessees, possessors and claimants as defendants", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s35_255 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.duty, "complaint", "describe property and allege true value", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s35_265 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "public condemner", "create fund and deposit with clerk", ["immediate possession considered necessary"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "state agency", "certify facts and authorize advancement of funds", ["immediate possession considered necessary"], [], "", "", "", [], ""⟩,
        ⟨.duty, "state agency or treasurer", "draw warrant to clerk for authorized amount", ["upon certification and authorization"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.prohibition, "court", "allow interest on deposited estimated compensation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s35_275 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.power, "private condemner", "apply for order to occupy property", [], [], "after action commenced", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.duty, "court", "determine reasons for speedy occupation", [], [], "at hearing on motion", "", "", [], ""⟩,
        ⟨.duty, "court", "grant motion", ["interests of owners adequately protected"], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "make orders preventing prejudice to parties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/a", some 3⟩, [⟨.power, "court", "require deposit or approved surety bond", ["order to occupy granted"], [], "", "", "", [], ""⟩,
        ⟨.effect, "surety bond", "conditioned to pay just compensation and costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/b", some 4⟩, [⟨.power, "court", "require additional bond or deposit", [], [], "after order to occupy entered", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/c", some 5⟩, [⟨.prohibition, "court", "admit evidence of bond or deposit finding", [], [], "", "", "at trial of just compensation", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5]⟩

noncomputable def c_s35_285 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.power, "court", "distribute deposited funds to entitled persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.right, "entitled persons", "withdraw deposit without waiving appeal rights", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s35_295 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.permission, "defendant", "set forth legal defenses in answer", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "defendant", "allege true value and appropriation damage", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s35_300 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.power, "condemner", "serve offer of compromise on defendant", [], [], "after filing; by 10 days before trial", "", "", [], ""⟩,
        ⟨.duty, "condemner", "identify just compensation, damages, and expenses", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "defendant", "file signed acceptance with attached offer", ["offer accepted"], [], "within 3 days of service", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.duty, "court", "give judgment for offer plus pre-service expenses", ["offer without expenses accepted"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.power, "defendant", "accept all amounts or just compensation portion", [], [], "", "", "", [], ""⟩,
        ⟨.right, "defendant", "costs, attorney fees, and pre-service expenses", ["only compensation portion accepted"], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "determine costs, fees, and expenses awarded", [], [], "after acceptance filed", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 3⟩, [⟨.effect, "offer of compromise", "withdrawn and inadmissible at trial", ["not accepted within allowed time"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/a", some 4⟩, [⟨.prohibition, "defendant", "recover prevailing fees or post-service costs", ["failed to beat offer"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/b", some 5⟩, [⟨.duty, "court", "give defendant judgment for pre-service costs", ["defendant failed to beat offer"], ["parties agree otherwise"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/c", some 6⟩, [⟨.duty, "court", "give condemner judgment for post-service costs", ["defendant failed to beat offer"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5", some 7⟩, [⟨.procedure, "court", "calculate whether judgment more favorable than offer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "6", some 8⟩, [⟨.definition, "expenses", "meaning given term in ORS 35.335", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s35_305 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.procedure, "court", "receive evidence and conduct trial like civil action", [], ["defendant's election of presentation order"], "", "", "", [], ""⟩,
        ⟨.procedure, "condemner", "proceed first in presenting evidence", [], ["defendant timely files election"], "", "", "", [], ""⟩,
        ⟨.procedure, "party presenting evidence first", "open and close argument to jury", [], ["case submitted without argument"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.permission, "condemner and defendant", "offer evidence of just compensation", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "condemner and defendant", "no burden of proof of just compensation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s35_315 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.duty, "court", "order view of property", ["motion made before jury formation"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "court", "hear evidence and receive verdict after return", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s35_325 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.duty, "court", "give judgment appropriating property conditioned on payment", [], [], "upon jury compensation assessment", "", "", [], ""⟩,
        ⟨.effect, "judgment", "conveys property and possession to condemner", [], [], "after payment into court", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s35_335 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "court", "enter judgment for defendant's costs, fees, expenses", ["action abandoned by condemner"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.definition, "expenses", "costs of appraisals and expert fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [⟨.effect, "action", "considered abandoned", ["dismissed, terminated, or election filed"], [], "", "", "", [], ""⟩,
        ⟨.effect, "condemner", "considered to have elected to take property", ["no election filed within 60 days"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s35_346 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "condemner", "make written offer to purchase property", [], [], "40 days before filing action", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.duty, "condemner", "accompany offer with written appraisal", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "condemner", "provide written explanation of valuation method", ["compensation due under $20,000"], [], "", "$20,000", "", [], ""⟩,
        ⟨.prohibition, "condemner", "reduce just compensation offered before/during trial", [], ["court order entered 60 days prior"], "60 days prior to trial", "", "", [], ""⟩,
        ⟨.power, "court", "enter order reducing just compensation offered", ["clear and convincing evidence mistake shown"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 2⟩, [⟨.duty, "condemner", "provide 15 days' written appraisal notice", [], ["otherwise agreed"], "15 days prior to inspection", "", "", [], ""⟩,
        ⟨.duty, "condemner", "invite owner to accompany appraiser on inspection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 3⟩, [⟨.right, "owner", "40 days to accept or reject offer", [], [], "40 days from receipt", "", "", [], ""⟩,
        ⟨.duty, "owner", "provide copy of appraisal to condemner", ["owner obtains separate appraisal"], [], "60 days prior to proceeding", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/a", some 7⟩, [⟨.prohibition, "party", "use appraisal at trial or arbitration", ["failed to provide copy to opponent"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/b", some 8⟩, [⟨.duty, "each party", "provide copy of every appraisal obtained", ["parties proceed to trial or arbitration"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6/a", some 10⟩, [⟨.power, "owner", "elect binding arbitration for compensation", ["claimed compensation not exceeding $20,000"], [], "", "$20,000", "", [], ""⟩,
        ⟨.duty, "owner", "give notice of binding arbitration election", [], [], "90 days prior to scheduled hearing", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6/b", some 11⟩, [⟨.procedure, "arbitrator", "conduct arbitration under mandatory arbitration program", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "party", "request trial de novo after arbitration award", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "any party", "file motion to vacate, modify, correct award", [], [], "within 20 days after award filing", "", "", [], ""⟩,
        ⟨.power, "court", "vacate award under ORS 36.705 grounds", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "modify or correct award under ORS 36.710", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "party", "appeal from arbitrator decision and award", [], ["as provided in this subsection"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6/c", some 12⟩, [⟨.power, "owner", "elect nonbinding arbitration under ORS 36.400-36.425", ["claim exceeds $20,000 under $50,000"], [], "", "$20,000 to $50,000", "", [], ""⟩], true⟩,
    ⟨⟨x17, "7", some 13⟩, [], true⟩,
    ⟨⟨x17, "7/a", some 14⟩, [⟨.duty, "court or arbitrator", "award defendant costs, disbursements, attorney fees", ["verdict exceeds highest pre-filing settlement offer"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "7/b", some 15⟩, [⟨.duty, "court or arbitrator", "award defendant costs, disbursements, attorney fees", ["first pre-filing offer not good faith"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "8", some 16⟩, [⟨.duty, "party providing appraisal", "provide copy of relied-on non-appraiser report", ["appraisal relies on non-appraiser written report"], [], "", "", "", [], ""⟩,
        ⟨.duty, "party providing appraisal", "provide name and address of provider", ["appraisal relies on unwritten report"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "9", some 17⟩, [⟨.duty, "court or arbitrator", "award condemner costs and disbursements", [], ["defendant entitled under subsection 7"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 7, some 8, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s35_348 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.permission, "condemner", "immediately file condemnation action after written offer", ["emergency posing threat to persons/property"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s35_350 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.exemption, "public body", "immediate possession authority unaffected by chapter", ["emergency posing threat to persons/property"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s35_352 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.power, "public condemner", "serve notice of immediate possession", [], [], "", "", "manner provided by ORCP 9", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.right, "defendant", "file written objection to immediate possession", [], [], "within 10 days after notice served", "", "", [], ""⟩,
        ⟨.duty, "defendant", "request hearing at earliest possible time", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/a", some 2⟩, [⟨.power, "court", "consider whether condemnation is legal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/b", some 3⟩, [⟨.power, "court", "consider bad faith, fraud, abuse of discretion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 4⟩, [⟨.power, "public condemner", "file form of order confirming possession", ["no objection filed within 10 days"], [], "", "", "", [], ""⟩,
        ⟨.duty, "clerk of court", "affix seal to form of order", ["affidavit of service and non-objection filed"], [], "", "", "", [], ""⟩,
        ⟨.effect, "possession order", "enforceable as any other court order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 5⟩, [⟨.procedure, "public condemner", "notice substantially in specified form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4/vs", some 6⟩, [], true⟩,
    ⟨⟨x20, "4/_1", some 7⟩, [], true⟩,
    ⟨⟨x20, "4/_1/1", some 8⟩, [], true⟩,
    ⟨⟨x20, "4/_1/2", some 9⟩, [], true⟩,
    ⟨⟨x20, "4/_2", some 10⟩, [], true⟩,
    ⟨⟨x20, "4/_2/1", some 11⟩, [], true⟩,
    ⟨⟨x20, "4/_2/2", some 12⟩, [], true⟩,
    ⟨⟨x20, "5", some 13⟩, [⟨.duty, "court", "expeditiously consider objection to immediate possession", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "6", some 14⟩, [⟨.effect, "filing or non-filing of objection", "does not affect assertion of legal defenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "7", some 15⟩, [⟨.other, "public condemner", "procedure not mandatory and not exclusive method", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s35_355 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.right, "either party", "appeal from judgment in ordinary manner", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "appeal", "does not stay condemner possession and use", [], [], "", "", "", [], ""⟩,
        ⟨.right, "defendant", "recover costs, disbursements and attorney fees", ["defendant prevails on appeal"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s35_365 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.effect, "withdrawal of award", "defendant waives right of appeal", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "retain control of award pending appeal", ["defendant does not withdraw award"], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "invest unclaimed sum for benefit of concerned", ["defendant does not appear and claim"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s35_375 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.effect, "condemnation action", "conducted according to this chapter", [], ["procedures in ORS chapter 368"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s35_385 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [], true⟩,
    ⟨⟨x24, "1/a", some 1⟩, [⟨.duty, "condemner and owner", "specify reasonable or 10-year use period", ["acquired by agreement before judgment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/b", some 2⟩, [⟨.duty, "condemner and owner", "specify owner waived right of repurchase", ["acquired by agreement before judgment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 3⟩, [], true⟩,
    ⟨⟨x24, "2/a", some 4⟩, [⟨.duty, "court", "specify reasonable or 10-year use period", ["acquired by judgment under ORS 35.325"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/b", some 5⟩, [⟨.duty, "court", "specify owner waived right of repurchase", ["acquired by judgment under ORS 35.325"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 6⟩, [⟨.effect, "resolution or ordinance", "presumptive evidence proposed use period is reasonable", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "owner or beneficiary", "contest reasonableness of specified period", ["period specifies 10 years or less"], [], "", "10 years or less", "", [], ""⟩], true⟩,
    ⟨⟨x24, "4", some 7⟩, [⟨.right, "owner", "repurchase property under ORS 35.385-35.415", ["agreement omits required terms", "conditions met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "4/a", some 8⟩, [⟨.other, "owner", "ten years expired since property transfer", [], [], "", "10 years", "", [], ""⟩], true⟩,
    ⟨⟨x24, "4/b", some 9⟩, [⟨.other, "condemner", "has not used property for public purpose", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "5", some 10⟩, [⟨.exemption, "transportation facility property", "subsection 4 repurchase right does not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s35_390 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.duty, "condemner", "offer unused property to prior owner/beneficiary", ["condemner failed to use within period"], [], "", "", "", [], ""⟩,
        ⟨.duty, "condemner", "insure title conveyed at condemner's expense", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.right, "prior owner or beneficiary", "repurchase real property at compensation plus interest", [], [], "", "7 percent per year", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 2⟩, [], true⟩,
    ⟨⟨x25, "3/a", some 3⟩, [⟨.effect, "portion repurchase price", "includes fair cash market value at action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3/b", some 4⟩, [⟨.effect, "portion repurchase price", "includes diminution damages to remainder", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3/c", some 5⟩, [⟨.effect, "portion repurchase price", "includes seven percent interest per year", [], [], "", "7 percent per year", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4", some 6⟩, [⟨.duty, "condemner", "offer portion in writing with itemized price", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s35_395 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.permission, "condemner", "change specified period of use", ["no waiver", "extension needed for completion"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.duty, "condemner", "notify prior owner or beneficiary of change", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "condemner", "negotiate on requested change", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/a", some 2⟩, [⟨.procedure, "condemner", "mail notification letter by certified mail", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "owner or beneficiary rights", "considered waived", ["no response within 60 days of receipt"], [], "60 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/b", some 3⟩, [⟨.permission, "condemner", "give notice by newspaper publication", ["owner or beneficiary cannot be located"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "condemner", "publish notice weekly for four weeks", [], [], "once each week for four weeks", "", "", [], ""⟩,
        ⟨.effect, "owner or beneficiary rights", "considered waived", ["no response within 10 days last notice"], [], "10 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 4⟩, [⟨.effect, "agreed changed period", "considered period specified in agreement or judgment", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "condemner", "notify court of agreed change in period", ["property acquired by judgment"], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "modify judgment to reflect agreed period", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4", some 5⟩, [], true⟩,
    ⟨⟨x26, "4/a", some 6⟩, [⟨.power, "condemner", "petition circuit court for hearing on change", ["property acquired by agreement", "parties disagree"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4/b", some 7⟩, [⟨.power, "condemner", "petition court for hearing on judgment modification", ["property acquired by judgment", "parties disagree"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "5", some 8⟩, [⟨.power, "court", "grant proposed change in period", ["change is reasonable and necessary"], [], "", "", "", [], ""⟩,
        ⟨.effect, "period changed by court", "considered period specified in agreement or judgment", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "resolution or ordinance", "presumptive evidence proposed change is reasonable/necessary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "6", some 9⟩, [⟨.duty, "court", "deny requested change in period", ["change unreasonable or not necessary"], [], "", "", "", [], ""⟩,
        ⟨.effect, "original agreement or judgment", "controls exercise of right of repurchase", ["court denies requested change"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s35_400 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.permission, "owner of acquired real property", "designate person to exercise repurchase right", [], ["owner waived repurchase right"], "", "", "", [], ""⟩,
        ⟨.effect, "designation of repurchase beneficiary", "constitutes assignment of repurchase right", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "parties to agreement or judgment", "include designated person's name and address", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "owners and designated beneficiaries", "notify condemner in writing of address change", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "person designated to repurchase", "assign or transfer repurchase right", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.right, "owner", "exclusively exercise right of repurchase", ["no designated person", "no waiver"], [], "", "", "", [], ""⟩,
        ⟨.power, "personal representative of owner's estate", "act as owner to exercise repurchase", ["owner dies while right exists"], [], "prior to personal representative discharge", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 2⟩, [], true⟩,
    ⟨⟨x27, "3/a", some 3⟩, [⟨.effect, "right of repurchase", "terminated", ["offer of entire parcel not accepted"], [], "within 30 days", "", "", [], ""⟩,
        ⟨.permission, "condemner", "use and dispose of property", ["offer of entire parcel not accepted"], [], "after 30 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3/b", some 4⟩, [], true⟩,
    ⟨⟨x27, "3/b/A", some 5⟩, [⟨.permission, "owner or beneficiary", "accept offer for portion of parcel", [], [], "within 30 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3/b/B", some 6⟩, [⟨.permission, "owner or beneficiary", "notify condemner of intent but refuse price", [], [], "within 30 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3/c", some 7⟩, [⟨.effect, "right of repurchase", "terminated", ["failure to timely notify under paragraph (b)"], [], "", "", "", [], ""⟩,
        ⟨.permission, "condemner", "use or dispose of portion of property", ["failure to timely notify under paragraph (b)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3/d", some 8⟩, [⟨.duty, "owner or beneficiary", "commence price determination action in original court", ["timely notice given under (b)(B)"], [], "within 60 days", "", "", [], ""⟩,
        ⟨.effect, "failure to commence action within 60 days", "voids notice of intention to exercise repurchase", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3/d/A", some 9⟩, [⟨.duty, "court", "give judgment vesting title conditioned upon payment", ["price determined by court or jury"], [], "", "", "", [], ""⟩,
        ⟨.effect, "payment into court within 90 days", "judgment conveys property and possession right", [], [], "within 90 days of judgment", "", "", [], ""⟩,
        ⟨.effect, "failure to pay within 90 days", "voids notice of intent to repurchase", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "withdraw judgment", ["failure to pay within 90 days"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3/d/B", some 10⟩, [⟨.duty, "court clerk", "tax owner's or beneficiary's costs and disbursements", ["determined price is less than offer"], [], "", "", "", [], ""⟩,
        ⟨.effect, "judgment rendered", "reflect costs only as price offset", ["determined price is less than offer"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s35_405 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.duty, "multiple executing persons or named defendants", "designate one person as repurchase beneficiary", [], ["all such persons waive repurchase right"], "", "", "", [], ""⟩,
        ⟨.right, "designated beneficiary", "exclusively have and exercise all statutory rights", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s35_410 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.right, "prior owner or designated beneficiary", "contest proposed change in public purpose", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "condemner resolution or ordinance", "presumptive evidence proposed change is necessary", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "condemner proposing change", "notify owner or beneficiary and state reasons", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "condemner", "mail notice to most recent recorded address", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s35_415 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.effect, "ORS 35.385 to 35.415", "apply to property acquired after complaint filed", ["resolution adopted on or after 1973-10-05", "action commenced on or after 1973-10-05"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.effect, "ORS 35.385 to 35.415", "apply to county property under chapter 368", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 2⟩, [⟨.exemption, "real property acquired under ORS 35.385", "from ORS 35.385 to 35.415", ["after property used for acquired purpose"], [], "", "", "", [], ""⟩,
        ⟨.exemption, "tract of real property", "from ORS 35.385 to 35.415", ["compensation and damages under $1,000"], [], "", "less than $1,000", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s35_500 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [], true⟩,
    ⟨⟨x31, "1", some 0⟩, [⟨.definition, "displaced person", "person required to move residence or business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/a", some 1⟩, [⟨.definition, "displaced person", "person moving due to public entity acquisition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/b", some 2⟩, [⟨.definition, "displaced person", "person moving due to public entity order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 3⟩, [⟨.definition, "Federal Act", "Uniform Relocation Assistance Act on January 1, 2003", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 4⟩, [⟨.definition, "Public entity", "state, local entities, or private condemner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "4", some 5⟩, [⟨.definition, "Public use", "use for which property is legally acquired", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "5", some 6⟩, [⟨.definition, "Real property", "tenements, hereditaments, and every legal or equitable interest", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s35_505 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.duty, "public entity undertaking urban renewal", "make reasonable efforts to allow neighborhood relocation", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "public entity undertaking urban renewal", "displace person before appropriate housing is available", [], ["temporarily as required by emergency"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [⟨.prohibition, "public entity", "require move without 90 days written notice", [], ["as required by emergency"], "at least 90 days prior", "", "", [], ""⟩,
        ⟨.prohibition, "public entity", "require move before giving written cost notice", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s35_510 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [], true⟩,
    ⟨⟨x33, "1", some 0⟩, [⟨.duty, "public entity", "provide relocation payments and assistance under Federal Act", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [⟨.duty, "public entity", "provide relocation programs under section 205 Federal Act", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 2⟩, [⟨.duty, "public entity", "follow land acquisition policies in Federal Act", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4", some 3⟩, [⟨.duty, "public entity", "pay or reimburse necessary expenses under Federal Act", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "5", some 4⟩, [⟨.duty, "public entity", "share costs with federal government under Federal Act", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "6", some 7⟩, [⟨.power, "public entity", "appoint officers, contract, and use federal funds", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 7]⟩

noncomputable def c_s35_515 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [⟨.duty, "business or farm operation", "make tax returns and financial records available", ["seeking payment authorized by ORS 35.510"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s35_520 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [⟨.right, "applicant for relocation benefits", "receive written decision with reasons and facts", [], [], "", "", "", [], ""⟩,
        ⟨.right, "aggrieved person", "hearing of character required by ORS chapter 183", [], ["federal, state or local law provides otherwise"], "", "", "", [], ""⟩,
        ⟨.procedure, "aggrieved party", "serve required hearing notice", [], [], "within 180 days of decision receipt", "", "", [], ""⟩,
        ⟨.right, "aggrieved party", "judicial review pursuant to ORS 183.480", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s35_525 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.effect, "ORS 35.510, 35.515 or 35.520", "create no new condemnation valuation elements", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s35_530 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [⟨.effect, "federal laws and regulations", "control over ORS 35.500 to 35.530", ["entity receives federal aid and conflict exists"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s35_550 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "", none⟩, [], true⟩,
    ⟨⟨x38, "1", some 0⟩, [⟨.definition, "Property", "real property, water, watercourses, and water rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [], true⟩,
    ⟨⟨x38, "2/a", some 2⟩, [⟨.definition, "Board", "state board having direction of department or institution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/b", some 3⟩, [⟨.definition, "Board", "Department of State Lands if no other board", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s35_555 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "", none⟩, [⟨.power, "state board", "decide and declare necessity of acquiring property", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "board", "request Attorney General commence condemnation proceeding", ["state requires property", "price cannot be agreed"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Attorney General", "commence condemnation proceeding upon request of board", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s35_560 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "", none⟩, [], true⟩,
    ⟨⟨x40, "1", some 0⟩, [⟨.duty, "district attorney", "commence and prosecute condemnation action upon request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2", some 1⟩, [⟨.duty, "district attorney", "aid Attorney General in condemnation action upon request", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s35_565 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "", none⟩, [⟨.procedure, "court and parties", "follow public corporation condemnation procedure", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s35_570 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "", none⟩, [⟨.appropriation, "Oregon Department of Administrative Services", "pay proceeding expenses, property value, and damages", [], [], "", "", "department funds or unappropriated treasury funds", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s35_575 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "", none⟩, [⟨.exemption, "State of Oregon", "need not tender compensation prior to taking", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s35_600 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "", none⟩, [⟨.effect, "ORS 35.600 to 35.625", "apply to condemners other than the state", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s35_605 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "1", some 0⟩, [⟨.power, "condemner acquiring road property", "acquire land immediately adjoining proposed road boundaries", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "2", some 1⟩, [⟨.prohibition, "condemner", "acquire adjoining land exceeding statutory size limits", [], [], "", "over 100 feet; lot 5,000+ sq ft", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s35_610 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "", none⟩, [⟨.duty, "governing body of condemner", "describe adjoining land and determine necessity by enactment", [], [], "before exercising right to acquire adjoining land", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s35_615 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "", none⟩, [⟨.power, "condemner", "declare adjoining land burdened with use restrictions", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "condemner", "sell adjoining land subject to declared restrictions", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "condemner", "apply and account for sale proceeds under law", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "condemner", "include use restrictions in deed or conveyance", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s35_620 : Coverage :=
  ⟨x48, [
    ⟨⟨x48, "", none⟩, [⟨.purpose, "Legislative Assembly", "declares adjoining land acquisition necessary public use", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s35_625 : Coverage :=
  ⟨x49, [
    ⟨⟨x49, "", none⟩, [⟨.procedure, "condemner and court", "determine and pay compensation under this chapter", ["compensation and damages cannot be agreed upon"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s35_015, c_s35_018, c_s35_205, c_s35_215, c_s35_220, c_s35_235, c_s35_245, c_s35_255, c_s35_265, c_s35_275, c_s35_285, c_s35_295, c_s35_300, c_s35_305, c_s35_315, c_s35_325, c_s35_335, c_s35_346, c_s35_348, c_s35_350, c_s35_352, c_s35_355, c_s35_365, c_s35_375, c_s35_385, c_s35_390, c_s35_395, c_s35_400, c_s35_405, c_s35_410, c_s35_415, c_s35_500, c_s35_505, c_s35_510, c_s35_515, c_s35_520, c_s35_525, c_s35_530, c_s35_550, c_s35_555, c_s35_560, c_s35_565, c_s35_570, c_s35_575, c_s35_600, c_s35_605, c_s35_610, c_s35_615, c_s35_620, c_s35_625]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s35_015, c_s35_018, c_s35_205, c_s35_215, c_s35_220, c_s35_235, c_s35_245, c_s35_255, c_s35_265, c_s35_275, c_s35_285, c_s35_295, c_s35_300, c_s35_305, c_s35_315, c_s35_325, c_s35_335, c_s35_346, c_s35_348, c_s35_350, c_s35_352, c_s35_355, c_s35_365, c_s35_375, c_s35_385, c_s35_390, c_s35_395, c_s35_400, c_s35_405, c_s35_410, c_s35_415, c_s35_500, c_s35_505, c_s35_510, c_s35_515, c_s35_520, c_s35_525, c_s35_530, c_s35_550, c_s35_555, c_s35_560, c_s35_565, c_s35_570, c_s35_575, c_s35_600, c_s35_605, c_s35_610, c_s35_615, c_s35_620, c_s35_625].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T35.N0
