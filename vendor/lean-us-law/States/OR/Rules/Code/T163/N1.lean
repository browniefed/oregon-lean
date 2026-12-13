import UsLaw.Kernel.Norm
import States.OR.Code.T163.S0

namespace States.OR.Rules.Code.T163.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T163.«s163.750»
noncomputable abbrev x1 : Sec := States.OR.Code.T163.«s163.753»
noncomputable abbrev x2 : Sec := States.OR.Code.T163.«s163.755»
noncomputable abbrev x3 : Sec := States.OR.Code.T163.«s163.760»
noncomputable abbrev x4 : Sec := States.OR.Code.T163.«s163.763»
noncomputable abbrev x5 : Sec := States.OR.Code.T163.«s163.765»
noncomputable abbrev x6 : Sec := States.OR.Code.T163.«s163.767»
noncomputable abbrev x7 : Sec := States.OR.Code.T163.«s163.770»
noncomputable abbrev x8 : Sec := States.OR.Code.T163.«s163.773»
noncomputable abbrev x9 : Sec := States.OR.Code.T163.«s163.775»
noncomputable abbrev x10 : Sec := States.OR.Code.T163.«s163.777»

noncomputable def c_s163_750 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.penalty, "person", "guilty of violating stalking protective order", ["served or waived", "prohibited conduct engaged"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x0, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x0, "2/a", some 5⟩, [⟨.effect, "violating stalking protective order", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b", some 6⟩, [⟨.effect, "violating stalking protective order", "Class C felony", [], ["paragraph (a)", "i:prior conviction or qualifying condition"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b/A", some 7⟩, [], true⟩,
    ⟨⟨x0, "2/b/A/i", some 8⟩, [], true⟩,
    ⟨⟨x0, "2/b/A/ii", some 9⟩, [], true⟩,
    ⟨⟨x0, "2/b/B", some 10⟩, [], true⟩,
    ⟨⟨x0, "2/b/C", some 11⟩, [], true⟩,
    ⟨⟨x0, "2/b/C/i", some 12⟩, [], true⟩,
    ⟨⟨x0, "2/b/C/ii", some 13⟩, [], true⟩,
    ⟨⟨x0, "2/b/C/iii", some 14⟩, [], true⟩,
    ⟨⟨x0, "2/c", some 15⟩, [⟨.effect, "violating stalking protective order", "person felony and crime category 8", ["Class C felony under paragraph (b)"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s163_753 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.exemption, "law enforcement officer", "civil liability for citation actions", ["acting in good faith"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s163_755 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.prohibition, "state", "issue order or citation for labor conduct", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.prohibition, "state", "issue order or citation for in-custody person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c", some 3⟩, [⟨.prohibition, "state", "issue order or citation against official duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c/A", some 4⟩, [], true⟩,
    ⟨⟨x2, "1/c/B", some 5⟩, [], true⟩,
    ⟨⟨x2, "2", some 6⟩, [⟨.definition, "law enforcement unit", "has meaning given in ORS 181A.355", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "parole and probation officer", "has meaning given in ORS 181A.355", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s163_760 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], true⟩,
    ⟨⟨x3, "1", some 0⟩, [⟨.definition, "family or household members", "has meaning given in ORS 107.705", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.definition, "sexual abuse", "nonconsensual sexual contact or with incapable person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x3, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x3, "3", some 4⟩, [⟨.definition, "sexual contact", "has meaning given in ORS 163.305", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s163_763 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.right, "person subjected to sexual abuse", "petition circuit court for restraining order", ["subdivisions 1/a to 1/c met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x4, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x4, "2/a", some 5⟩, [⟨.procedure, "petitioner", "file petition in circuit court of residence/abuse", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "person at least 12", "file petition without guardian ad litem", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "parent or lawful guardian", "file petition for minor under 18", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b", some 6⟩, [⟨.duty, "petition", "allege reasonable fear and sexual abuse", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b/A", some 7⟩, [], true⟩,
    ⟨⟨x4, "2/b/B", some 8⟩, [], true⟩,
    ⟨⟨x4, "2/c", some 9⟩, [⟨.duty, "petitioner", "make allegations under oath, affirmation, or declaration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/d", some 10⟩, [⟨.duty, "petitioner", "prove claim by preponderance of evidence", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s163_765 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "circuit court", "hold ex parte hearing", [], [], "day filed or following judicial day", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [⟨.duty, "circuit court", "enter restraining order against respondent", ["reasonable fear", "respondent committed sexual abuse"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x5, "1/b/A", some 3⟩, [⟨.power, "circuit court", "restrain contact with petitioner's family members", ["petitioner requests"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b/B", some 4⟩, [⟨.power, "circuit court", "restrain entering area surrounding petitioner's residence", ["petitioner requests"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b/C", some 5⟩, [⟨.power, "circuit court", "restrain menacing petitioner's children or family", ["petitioner requests"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b/D", some 6⟩, [⟨.power, "circuit court", "restrain entering premises to prevent menacing", ["petitioner requests"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b/E", some 7⟩, [⟨.power, "circuit court", "order other relief for safety welfare", ["petitioner requests"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 8⟩, [⟨.duty, "circuit court", "specifically describe restrained area or premises", ["respondent restrained from entering area"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 9⟩, [⟨.duty, "circuit court", "set security amount for violation", ["court enters restraining order"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 10⟩, [], true⟩,
    ⟨⟨x5, "4/a", some 11⟩, [⟨.duty, "clerk of court", "provide certified copies without charge", ["restraining order entered under subsection (1)"], [], "", "", "", [], ""⟩,
        ⟨.duty, "clerk of court", "deliver copy to sheriff for service", [], ["respondent appeared in person"], "", "", "", [], ""⟩,
        ⟨.duty, "clerk of court", "provide petitioner two exemplified copies", ["petitioner requests"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4/b", some 12⟩, [⟨.duty, "county sheriff", "serve respondent personally", [], ["petitioner elects other personal service"], "", "", "", [], ""⟩,
        ⟨.procedure, "sheriff or serving party", "make proof of service under 163.773", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "sheriff", "verify and record respondent's birth date", ["order omits birth date", "sheriff serves"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/a", some 14⟩, [], true⟩,
    ⟨⟨x5, "5/a/A", some 15⟩, [⟨.duty, "county sheriff", "return incomplete order and petition", ["documents incomplete"], [], "", "", "", [], ""⟩,
        ⟨.duty, "clerk of court", "notify petitioner of error or omission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/a/B", some 16⟩, [⟨.duty, "county sheriff", "notify petitioner that documents unserved", ["service incomplete within 10 days"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county sheriff", "hold documents and file return", ["petitioner does not respond in 10 days"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/b", some 17⟩, [⟨.power, "circuit court", "order service by alternative method", ["unserved within 30 days", "due diligence"], [], "", "", "", [], ""⟩,
        ⟨.power, "circuit court", "order use of summons for service", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "circuit court", "include notice where respondent obtains copy", ["summons ordered"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6/a", some 19⟩, [⟨.right, "respondent", "request hearing upon relief granted", [], [], "within 30 days after service", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6/b", some 20⟩, [⟨.duty, "clerk of court", "notify petitioner of hearing and request", ["respondent requests hearing"], [], "", "", "", [], ""⟩,
        ⟨.duty, "petitioner", "give clerk information sufficient for notification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "7", some 21⟩, [⟨.effect, "restraining order", "confirmed by operation of law", ["respondent fails to request hearing"], [], "within 30 days after service", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8/a", some 23⟩, [⟨.effect, "restraining order", "effective for five years or until 19", [], ["paragraph (b) or (c)", "renewed, modified, terminated"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8/b", some 24⟩, [⟨.duty, "circuit court", "enter permanent restraining order", ["respondent convicted of qualifying crime"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8/c", some 25⟩, [⟨.power, "circuit court", "enter permanent restraining order", ["fear objectively reasonable", "time will not dissipate"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8/c/A", some 26⟩, [⟨.procedure, "circuit court", "consider respondent's abuse or violence history", ["evaluating permanent restraining order request"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8/c/B", some 27⟩, [⟨.procedure, "circuit court", "consider respondent related to minor petitioner", ["evaluating permanent restraining order request"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8/c/C", some 28⟩, [⟨.procedure, "circuit court", "consider unchanging vulnerability of petitioner", ["evaluating permanent restraining order request"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 14, some 15, some 16, some 17, some 19, some 20, some 21, some 23, some 24, some 25, some 26, some 27, some 28]⟩

noncomputable def c_s163_767 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "circuit court", "hold hearing within 21 days", [], [], "within 21 days after request", "", "", [], ""⟩,
        ⟨.power, "circuit court", "terminate or modify restraining order", [], [], "", "", "at hearing", [], ""⟩], true⟩,
    ⟨⟨x6, "2/a", some 2⟩, [⟨.power, "circuit court", "extend hearing date up to five days", ["service of notice inadequate"], [], "", "up to 5 days", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b", some 3⟩, [⟨.power, "circuit court", "extend hearing date up to five days", ["one party represented", "other requests"], [], "", "up to 5 days", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 4⟩, [⟨.duty, "circuit court", "include certificate of compliance in order", ["order continued after actual notice hearing"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 5⟩, [⟨.power, "circuit court", "approve consent agreement", ["agreement provides sufficient protections"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 6⟩, [⟨.effect, "restraining order or consent agreement", "continues for five years or until 19", [], ["permanent order entered", "renewed, modified, terminated"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s163_770 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.right, "party", "move to appear by electronic device", [], [], "", "", "proceeding under ORS 163.760 to 163.777", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.duty, "circuit court", "consider expedited nature of proceeding", [], [], "", "", "evaluating advance notice under 45.400(2)", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.duty, "circuit court", "consider threat to safety or welfare", [], [], "", "", "evaluating good cause under 45.400(3)(b)", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 3⟩, [⟨.exemption, "ex parte telephone hearing", "motion or good cause determination not required", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s163_773 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1/a", some 1⟩, [⟨.duty, "person serving order", "deliver copies and proof to sheriff", [], ["respondent appeared in person"], "", "", "", [], ""⟩,
        ⟨.procedure, "person performing service", "make proof by affidavit or declaration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.duty, "county sheriff", "enter restraining order into LEDS and NCIC", ["receipt of order and proof"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county sheriff", "provide petitioner copy of proof of service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/c", some 3⟩, [⟨.effect, "LEDS entry", "constitutes notice to law enforcement agencies", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "law enforcement agencies", "establish procedures ensuring officer informed of terms", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "restraining order", "fully enforceable in state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/d", some 4⟩, [⟨.duty, "county sheriff", "cooperate with other jurisdiction's verification request", ["order entered into LEDS and NCIC"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 5⟩, [⟨.power, "sheriff", "serve restraining order in adjacent counties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/a", some 7⟩, [⟨.power, "sheriff", "serve and enter electronically transmitted order", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "transmitting person", "receive confirmation that device is operating", [], [], "before transmitting order", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/b", some 8⟩, [⟨.definition, "electronic communication device", "device by which electronic communication made", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 9⟩, [⟨.duty, "clerk of court", "deliver termination order to county sheriff", ["order terminated before expiration"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county sheriff", "remove order from LEDS and NCIC", ["receipt of termination order"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5/a", some 11⟩, [⟨.procedure, "circuit court", "conduct contempt proceeding for alleged violation", [], [], "", "", "issuing court or violation county", [], ""⟩,
        ⟨.duty, "initiating person", "file certified copy of restraining order", ["proceedings in county of violation"], [], "", "", "", [], ""⟩,
        ⟨.duty, "circuit court", "enforce restraining order as original issuer", ["certified copy filed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5/b", some 12⟩, [⟨.permission, "custodial authority", "release arrested person under 135.230-135.290", [], [], "pending contempt hearing", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5/c", some 13⟩, [⟨.exemption, "person serving process on petitioner", "not a violation of restraining order", ["served under ORCP 7 or 9"], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 11, some 12, some 13]⟩

noncomputable def c_s163_775 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1/a", some 1⟩, [⟨.power, "circuit court", "renew restraining order", ["objectively reasonable fear for physical safety"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [⟨.power, "circuit court", "renew order on ex parte petition", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "petitioner", "allege facts under oath or declaration", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "renewal order granted", "specified statutory provisions apply", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "circuit court", "hear issue beyond renewal basis", [], ["requested in form and agreed by petitioner"], "", "", "", [], ""⟩,
        ⟨.duty, "circuit court", "hold hearing within 21 days", [], [], "within 21 days after respondent's request", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 3⟩, [], true⟩,
    ⟨⟨x9, "2/a", some 4⟩, [⟨.right, "party", "request modification of terms", ["for good cause shown"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/b", some 5⟩, [⟨.right, "petitioner", "request removal or relaxation of terms", [], [], "", "", "by ex parte motion", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 6⟩, [⟨.duty, "clerk of court", "provide certified copies without charge", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "clerk of court", "deliver copies to sheriff upon election", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 7⟩, [⟨.duty, "county sheriff", "serve modification request by personal service", [], ["private service elected", "court orders otherwise"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5", some 8⟩, [⟨.effect, "ORS 163.767 (3)", "applies to restraining order modification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "6", some 9⟩, [⟨.duty, "clerk of court", "deliver modification order to county sheriff", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "7/a", some 11⟩, [], true⟩,
    ⟨⟨x9, "7/a/A", some 12⟩, [⟨.duty, "county sheriff", "serve modification order by personal service", ["order entered under subsection (2)(a)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "7/a/B", some 13⟩, [⟨.duty, "county sheriff", "mail modification order by first class mail", ["order entered under subsection (2)(b)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "7/b", some 14⟩, [⟨.exemption, "respondent and server", "service and proof of service waived", ["order recites respondent appeared in person"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "8", some 15⟩, [], false⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s163_777 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1/a", some 1⟩, [⟨.prohibition, "court or officer", "charge filing, service, or hearing fee", [], [], "", "", "ORS 163.760 to 163.777 proceedings", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [⟨.prohibition, "circuit court", "require undertaking", [], [], "", "", "ORS 163.760 to 163.777 proceedings", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 3⟩, [⟨.effect, "ORS 163.760 to 163.777 proceedings", "in addition to other remedies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/a", some 5⟩, [], true⟩,
    ⟨⟨x10, "3/a/A", some 6⟩, [⟨.duty, "State Court Administrator", "produce forms for petitions, orders, requests", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/a/B", some 7⟩, [⟨.duty, "State Court Administrator", "produce instructional brochure explaining rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/b", some 8⟩, [⟨.duty, "State Court Administrator", "provide forms and brochures to clerks", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "clerks of circuit court", "make forms and brochures publicly available", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 5, some 6, some 7, some 8]⟩

noncomputable def all : List Coverage := [c_s163_750, c_s163_753, c_s163_755, c_s163_760, c_s163_763, c_s163_765, c_s163_767, c_s163_770, c_s163_773, c_s163_775, c_s163_777]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s163_750, c_s163_753, c_s163_755, c_s163_760, c_s163_763, c_s163_765, c_s163_767, c_s163_770, c_s163_773, c_s163_775, c_s163_777].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T163.N1
