import UsLaw.Kernel.Norm
import States.OR.Code.T124.S0

namespace States.OR.Rules.Code.T124.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T124.«s124.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T124.«s124.010»
noncomputable abbrev x2 : Sec := States.OR.Code.T124.«s124.012»
noncomputable abbrev x3 : Sec := States.OR.Code.T124.«s124.015»
noncomputable abbrev x4 : Sec := States.OR.Code.T124.«s124.020»
noncomputable abbrev x5 : Sec := States.OR.Code.T124.«s124.022»
noncomputable abbrev x6 : Sec := States.OR.Code.T124.«s124.024»
noncomputable abbrev x7 : Sec := States.OR.Code.T124.«s124.025»
noncomputable abbrev x8 : Sec := States.OR.Code.T124.«s124.030»
noncomputable abbrev x9 : Sec := States.OR.Code.T124.«s124.035»
noncomputable abbrev x10 : Sec := States.OR.Code.T124.«s124.040»
noncomputable abbrev x11 : Sec := States.OR.Code.T124.«s124.050»
noncomputable abbrev x12 : Sec := States.OR.Code.T124.«s124.055»
noncomputable abbrev x13 : Sec := States.OR.Code.T124.«s124.060»
noncomputable abbrev x14 : Sec := States.OR.Code.T124.«s124.065»
noncomputable abbrev x15 : Sec := States.OR.Code.T124.«s124.070»
noncomputable abbrev x16 : Sec := States.OR.Code.T124.«s124.071»
noncomputable abbrev x17 : Sec := States.OR.Code.T124.«s124.072»
noncomputable abbrev x18 : Sec := States.OR.Code.T124.«s124.073»
noncomputable abbrev x19 : Sec := States.OR.Code.T124.«s124.075»
noncomputable abbrev x20 : Sec := States.OR.Code.T124.«s124.077»
noncomputable abbrev x21 : Sec := States.OR.Code.T124.«s124.080»
noncomputable abbrev x22 : Sec := States.OR.Code.T124.«s124.085»
noncomputable abbrev x23 : Sec := States.OR.Code.T124.«s124.087»
noncomputable abbrev x24 : Sec := States.OR.Code.T124.«s124.088»
noncomputable abbrev x25 : Sec := States.OR.Code.T124.«s124.090»
noncomputable abbrev x26 : Sec := States.OR.Code.T124.«s124.095»
noncomputable abbrev x27 : Sec := States.OR.Code.T124.«s124.100»
noncomputable abbrev x28 : Sec := States.OR.Code.T124.«s124.105»
noncomputable abbrev x29 : Sec := States.OR.Code.T124.«s124.110»
noncomputable abbrev x30 : Sec := States.OR.Code.T124.«s124.115»
noncomputable abbrev x31 : Sec := States.OR.Code.T124.«s124.120»
noncomputable abbrev x32 : Sec := States.OR.Code.T124.«s124.125»
noncomputable abbrev x33 : Sec := States.OR.Code.T124.«s124.130»
noncomputable abbrev x34 : Sec := States.OR.Code.T124.«s124.135»
noncomputable abbrev x35 : Sec := States.OR.Code.T124.«s124.140»
noncomputable abbrev x36 : Sec := States.OR.Code.T124.«s124.990»

noncomputable def c_s124_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.definition, "Abuse", "non-accidental or unexplained physical injury", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.definition, "Abuse", "neglect causing physical harm withholding services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/c", some 3⟩, [⟨.definition, "Abuse", "abandonment or willful forsaking by caregiver", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/d", some 4⟩, [⟨.definition, "Abuse", "willful infliction of physical pain injury", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/e", some 5⟩, [⟨.definition, "Abuse", "derogatory harassment threatening physical emotional harm", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/f", some 6⟩, [⟨.definition, "Abuse", "mailing sweepstakes promotion to qualifying person", [], [], "", "over $500 spent", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/g", some 7⟩, [⟨.definition, "Abuse", "wrongfully taking property or conveying threats", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/h", some 8⟩, [⟨.definition, "Abuse", "sexual contact with nonconsenting protected person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 9⟩, [⟨.definition, "Declaration under penalty of perjury", "declaration under ORCP 1 E form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 10⟩, [⟨.definition, "Elderly person", "person 65 years or older", [], [], "", "65 years of age", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 11⟩, [⟨.definition, "Guardian petitioner", "guardian filing petition for protected person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 12⟩, [⟨.definition, "Interfere", "interpose in way that hinders impedes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 13⟩, [⟨.definition, "Intimidate", "compel or deter conduct by threat", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 14⟩, [⟨.definition, "Menace", "act in a threatening manner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8", some 15⟩, [⟨.definition, "Molest", "annoy disturb persecute with hostile intent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "9", some 16⟩, [], true⟩,
    ⟨⟨x0, "9/a", some 17⟩, [⟨.definition, "Person with a disability", "person described in ORS 410.040(7)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "9/b", some 18⟩, [⟨.definition, "Person with a disability", "person described in ORS 410.715", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "10", some 19⟩, [⟨.definition, "Petitioner", "elderly or disabled person filing petition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "11", some 20⟩, [], true⟩,
    ⟨⟨x0, "11/a", some 21⟩, [⟨.definition, "Sweepstakes", "prize procedure based on chance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "11/b", some 22⟩, [⟨.definition, "Sweepstakes", "prize conditioned on purchase or donation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "11/c", some 23⟩, [⟨.definition, "Sweepstakes", "procedure advertised as conditioning prize winning", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "12", some 24⟩, [⟨.definition, "Sweepstakes promotion", "offer to participate in a sweepstakes", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24]⟩

noncomputable def c_s124_010 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1/a", some 1⟩, [⟨.right, "elderly or disabled abuse victim", "petition circuit court for relief", ["in immediate danger", "abuse within 180 days"], ["subsection 8"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.procedure, "petitioner or guardian", "file petition alleging danger and abuse", [], [], "abuse within 180 days before filing", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/c", some 3⟩, [⟨.exemption, "petitioner or guardian petitioner", "not required to state relationship info", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/d", some 4⟩, [⟨.procedure, "petitioner", "include allegations under oath or declaration", [], [], "", "", "", [], ""⟩,
        ⟨.power, "circuit court", "jurisdiction over abuse proceedings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 5⟩, [⟨.duty, "petitioner or guardian petitioner", "prove claim by preponderance of evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 6⟩, [⟨.effect, "right to petition", "unaffected by leaving residence to avoid", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 7⟩, [⟨.duty, "petitioner", "disclose pending related proceedings in petition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 8⟩, [⟨.duty, "clerk of court", "give petitioner DHS protective services information", [], [], "upon filing petition", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6", some 9⟩, [⟨.effect, "180-day period", "excludes respondent incarceration or distant residence", [], [], "", "", "more than 100 miles", [], ""⟩], true⟩,
    ⟨⟨x1, "7", some 10⟩, [], true⟩,
    ⟨⟨x1, "7/a", some 11⟩, [⟨.right, "elderly or disabled person", "contact and retain counsel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "7/b", some 12⟩, [⟨.right, "elderly or disabled person", "access personal records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "7/c", some 13⟩, [⟨.right, "elderly or disabled person", "file objections to restraining order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "7/d", some 14⟩, [⟨.right, "elderly or disabled person", "request a hearing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "7/e", some 15⟩, [⟨.right, "elderly or disabled person", "present evidence and cross-examine witnesses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "8", some 16⟩, [⟨.prohibition, "elderly or disabled person", "petition against guardian or conservator", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s124_012 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.procedure, "petitioner", "file petition where petitioner resides", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.procedure, "petitioner", "file petition where respondent resides", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c", some 3⟩, [⟨.procedure, "petitioner", "file petition where abuse occurred", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 4⟩, [⟨.duty, "court", "conduct contempt proceedings", [], [], "", "", "issuing court or violation county court", [], ""⟩,
        ⟨.procedure, "initiator of contempt", "file certified copy of restraining order", ["in county of violation"], [], "", "", "", [], ""⟩,
        ⟨.duty, "circuit court", "enforce filed certified restraining order", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s124_015 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "court", "hold hearing within 21 days of request", [], [], "within 21 days", "", "", [], ""⟩,
        ⟨.power, "court", "cancel or change order issued under ORS 124.020", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [], true⟩,
    ⟨⟨x3, "2/a", some 2⟩, [⟨.power, "court", "require party to move from joint residence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 3⟩, [⟨.power, "court", "assess reasonable attorney fees and costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/a", some 5⟩, [⟨.power, "court", "extend hearing up to five days", ["respondent has attorney", "petitioner requests"], [], "", "5 days", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/b", some 6⟩, [⟨.power, "court", "extend hearing up to five days", ["victim has attorney", "respondent requests"], [], "", "5 days", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 7⟩, [⟨.power, "court", "approve consent agreement to cease abuse", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "court", "approve restraint term in consent agreement", [], ["other party was granted order"], "", "", "", [], ""⟩,
        ⟨.effect, "order or consent agreement", "amendable anytime and effective one year", [], [], "", "1 year", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 8⟩, [⟨.prohibition, "order or agreement", "affect title to real property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "6", some 9⟩, [⟨.exemption, "proceeding under ORS 124.005 to 124.040", "no undertaking required", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7", some 10⟩, [⟨.effect, "proceeding under ORS 124.005 to 124.040", "in addition to other available remedies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "8", some 11⟩, [⟨.power, "petitioner or guardian petitioner", "enforce order notwithstanding landlord tenant statutes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s124_020 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "circuit court", "hold ex parte hearing", [], [], "day petition filed or next judicial day", "", "", [], ""⟩,
        ⟨.power, "circuit court", "order requested relief for up to one year", ["showing of abuse within 180 days", "immediate danger"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.effect, "court order", "require respondent move from residence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.effect, "court order", "peace officer accompany party removing personal effects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/c", some 3⟩, [⟨.effect, "court order", "restrain respondent from abusing or menacing victim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/d", some 4⟩, [⟨.effect, "court order", "restrain respondent from entering premises", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x4, "1/e/A", some 6⟩, [⟨.prohibition, "respondent", "mail sweepstakes promotion to victim", [], [], "not less than 150 days from order", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/e/B", some 7⟩, [⟨.duty, "respondent", "remove victim from sweepstakes promotion mailing list", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/e/C", some 8⟩, [⟨.duty, "respondent", "promptly refund payment received after order entered", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/f", some 9⟩, [⟨.power, "court", "order other relief for safety and welfare", [], ["ORS 124.020(2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/a", some 11⟩, [⟨.power, "court", "order relief to prevent wrongful taking", ["victim of ORS 124.005(1)(g) abuse"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/a/A", some 12⟩, [⟨.power, "court", "direct respondent refrain from controlling money or property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/a/B", some 13⟩, [⟨.power, "court", "require respondent return custody of money or property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/a/C", some 14⟩, [⟨.power, "court", "require respondent follow guardian or conservator instructions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/a/D", some 15⟩, [⟨.power, "court", "prohibit respondent from transferring money or property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b", some 16⟩, [], true⟩,
    ⟨⟨x4, "2/b/A", some 17⟩, [⟨.prohibition, "court", "allow non-victim to manage victim money or property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b/B", some 18⟩, [⟨.prohibition, "court", "grant relief more appropriately obtained under chapter 125", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 19⟩, [⟨.effect, "showing of abuse", "may be made by specified testimony", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/a", some 20⟩, [], true⟩,
    ⟨⟨x4, "3/b", some 21⟩, [], true⟩,
    ⟨⟨x4, "3/c", some 22⟩, [], true⟩,
    ⟨⟨x4, "3/d", some 23⟩, [], true⟩,
    ⟨⟨x4, "4", some 24⟩, [⟨.definition, "immediate and present danger", "includes recent threats of additional abuse", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 25⟩, [⟨.duty, "guardian petitioner", "provide information about victim, not guardian petitioner", ["forms require petitioner info"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6", some 26⟩, [⟨.power, "State Court Administrator", "prescribe content and form of petition and orders", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "clerk of court", "make available forms and instruction brochure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "7", some 27⟩, [], true⟩,
    ⟨⟨x4, "7/a", some 28⟩, [⟨.duty, "clerk of court", "provide certified copies; deliver to sheriff", ["court orders relief"], ["respondent appeared in court"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "7/b", some 29⟩, [⟨.duty, "county sheriff", "serve respondent personally", [], ["petitioner elects private or peace officer service"], "", "", "", [], ""⟩,
        ⟨.procedure, "server", "make proof of service under ORS 124.030", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "7/c", some 30⟩, [], true⟩,
    ⟨⟨x4, "7/c/A", some 31⟩, [⟨.permission, "server", "serve sweepstakes respondent personally", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "7/c/B", some 32⟩, [⟨.permission, "server", "serve sweepstakes respondent by certified mail to order address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "7/c/C", some 33⟩, [⟨.permission, "server", "serve sweepstakes respondent in manner directed by court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "7/d", some 34⟩, [⟨.prohibition, "court clerk", "charge filing, service or hearing fee", [], [], "", "", "proceedings seeking only chapter 124 relief", [], ""⟩], true⟩,
    ⟨⟨x4, "8", some 35⟩, [], true⟩,
    ⟨⟨x4, "8/a", some 36⟩, [⟨.procedure, "county sheriff", "return incomplete order and petition to clerk", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "clerk of court", "notify petitioner of error or omission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "8/b", some 37⟩, [⟨.duty, "county sheriff", "notify petitioner if service not completed in 10 days", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "county sheriff", "hold petition for future service; file return", ["petitioner does not respond in 10 days"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "9/a", some 39⟩, [⟨.right, "respondent, elderly person, or disabled person", "request hearing on relief granted", [], [], "within 30 days of service", "", "", [], ""⟩,
        ⟨.duty, "clerk of court", "make hearing request form available", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "9/b", some 40⟩, [⟨.duty, "clerk of court", "notify petitioner of hearing; supply request copy", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "petitioner or guardian petitioner", "give clerk sufficient notification information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "9/c", some 41⟩, [⟨.procedure, "court", "conduct hearing in person or by telephone", [], [], "", "", "", [], ""⟩,
        ⟨.right, "petitioner or guardian petitioner", "reasonable continuance to prepare response", ["new issue raised at hearing"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "9/d", some 42⟩, [⟨.duty, "court", "exercise discretion to protect victim from confrontation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 39, some 40, some 41, some 42]⟩

noncomputable def c_s124_022 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.power, "sheriff", "serve ORS 124.020 order", [], [], "", "", "elected county or adjacent county", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.power, "sheriff", "serve and enter order transmitted electronically into LEDS", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "sender", "confirm sheriff electronic communication device available", [], [], "before transmitting order", "", "", [], ""⟩,
        ⟨.definition, "electronic communication device", "device by which electronic communication can be made", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s124_024 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "guardian petitioner", "give notice of petition, order and forms to victim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "guardian petitioner", "serve notice of rights on victim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/a", some 2⟩, [⟨.right, "elderly or disabled person", "contact and retain counsel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b", some 3⟩, [⟨.right, "elderly or disabled person", "have access to personal records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/c", some 4⟩, [⟨.right, "elderly or disabled person", "file objections to restraining order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/d", some 5⟩, [⟨.right, "elderly or disabled person", "request hearing to contest restraining order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/e", some 6⟩, [⟨.right, "elderly or disabled person", "present evidence and cross-examine witnesses at hearing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 7⟩, [⟨.duty, "guardian petitioner", "provide notice similar to respondent's with objection form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 8⟩, [⟨.duty, "guardian petitioner", "personally serve notice on victim", [], [], "within 72 hours after order issues", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 9⟩, [⟨.procedure, "guardian petitioner", "file proof of service", [], [], "before ORS 124.015 hearing", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s124_025 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "peace officer", "remain for up to 20 minutes accompanying party", [], [], "", "", "", [], ""⟩,
        ⟨.power, "peace officer", "temporarily interrupt removal of property at any time", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "peace officer duty to arrest", "unaffected by subsection (1)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.right, "party removing effects", "accompanied by peace officer on one occasion only", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.exemption, "peace officer", "civil or criminal liability for party's removal actions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s124_030 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "clerk or process server", "deliver proof of service and order to sheriff", ["order issued", "respondent had actual notice"], [], "", "", "", [], ""⟩,
        ⟨.effect, "proof of service", "waived if respondent appeared in person before court", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county sheriff", "immediately enter order into LEDS", ["receipt of order and notice or proof"], [], "", "", "", [], ""⟩,
        ⟨.effect, "entry into LEDS", "notice of order to all law enforcement", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "law enforcement agencies", "establish procedures to inform officers of order", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "restraining order", "fully enforceable in any county in state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/a", some 2⟩, [⟨.effect, "restraining order", "remains in effect until expired or terminated", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b", some 3⟩, [⟨.prohibition, "court", "terminate order on unnotarized dismissal motion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 4⟩, [⟨.duty, "clerk of court", "deliver termination order copy immediately to sheriff", ["order terminated before expiration"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county sheriff", "promptly remove terminated order from LEDS", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 5⟩, [⟨.permission, "custodial authority", "release arrested person pending contempt hearing", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "issuing court", "set security amount for order violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s124_035 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.power, "court", "renew order for good cause shown", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s124_040 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.effect, "ORS 124.005 to 124.040", "cited as Elderly Persons Abuse Prevention Act", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s124_050 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [], true⟩,
    ⟨⟨x11, "1", some 0⟩, [⟨.definition, "abuse", "acts specified in paragraphs (a) to (j)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [⟨.definition, "abuse", "physical injury caused by non-accidental means", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [⟨.definition, "abuse", "neglect", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/c", some 3⟩, [⟨.definition, "abuse", "abandonment, desertion or forsaking of elderly person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/d", some 4⟩, [⟨.definition, "abuse", "willful infliction of physical pain or injury", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/e", some 5⟩, [⟨.definition, "abuse", "act constituting specified crimes under ORS chapter 163", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/f", some 6⟩, [⟨.definition, "abuse", "verbal abuse", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/g", some 7⟩, [⟨.definition, "abuse", "financial exploitation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/h", some 8⟩, [⟨.definition, "abuse", "sexual abuse", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/i", some 9⟩, [⟨.definition, "abuse", "involuntary seclusion for convenience or discipline", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/j", some 10⟩, [⟨.definition, "abuse", "wrongful use of physical or chemical restraint", [], ["prescribed by physician", "approved treatment plan"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 11⟩, [⟨.definition, "elderly person", "person 65 or older not subject to 441.640-441.665", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 12⟩, [⟨.definition, "facility", "facility described in paragraphs (a) to (c)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/a", some 13⟩, [⟨.definition, "facility", "long term care facility under ORS 442.015", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/b", some 14⟩, [⟨.definition, "facility", "residential facility under ORS 443.400", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/c", some 15⟩, [⟨.definition, "facility", "adult foster home under ORS 443.705", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 16⟩, [⟨.definition, "financial exploitation", "acts specified in paragraphs (a) to (d)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/a", some 17⟩, [⟨.definition, "financial exploitation", "wrongfully taking assets or property of person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/b", some 18⟩, [⟨.definition, "financial exploitation", "alarming person by threatening to take property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/c", some 19⟩, [⟨.definition, "financial exploitation", "misappropriating or transferring account funds without authorization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/d", some 20⟩, [⟨.definition, "financial exploitation", "failing to use income or assets effectively", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 21⟩, [⟨.definition, "intimidation", "compelling or deterring conduct by threat", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6", some 22⟩, [⟨.definition, "law enforcement agency", "agency described in paragraphs (a) to (e)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6/a", some 23⟩, [⟨.definition, "law enforcement agency", "city or municipal police department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6/b", some 24⟩, [⟨.definition, "law enforcement agency", "county sheriff's office", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6/c", some 25⟩, [⟨.definition, "law enforcement agency", "Oregon State Police", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6/d", some 26⟩, [⟨.definition, "law enforcement agency", "district attorney", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6/e", some 27⟩, [⟨.definition, "law enforcement agency", "university police department under 352.121 or 353.125", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "7", some 28⟩, [⟨.definition, "neglect", "failure to provide basic care or services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "8", some 29⟩, [⟨.definition, "person with a disability", "person described in ORS 410.040(7) or 410.715", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "8/a", some 30⟩, [], true⟩,
    ⟨⟨x11, "8/b", some 31⟩, [], true⟩,
    ⟨⟨x11, "9", some 32⟩, [⟨.definition, "public or private official", "person described in paragraphs (a) to (y)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "9/a", some 33⟩, [⟨.definition, "public or private official", "physician, naturopathic physician or chiropractor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "9/b", some 34⟩, [⟨.definition, "public or private official", "nurse, nurse's aide or home health employee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "9/c", some 35⟩, [⟨.definition, "public or private official", "employee of DHS or developmental disabilities program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "9/d", some 36⟩, [⟨.definition, "public or private official", "employee of OHA, health department or CMHP", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "9/e", some 37⟩, [⟨.definition, "public or private official", "peace officer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "9/f", some 38⟩, [⟨.definition, "public or private official", "member of the clergy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "9/g", some 39⟩, [⟨.definition, "public or private official", "regulated social worker", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "9/h", some 40⟩, [⟨.definition, "public or private official", "physical, speech or occupational therapist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "9/i", some 41⟩, [⟨.definition, "public or private official", "senior center employee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "9/j", some 42⟩, [⟨.definition, "public or private official", "information and referral or outreach worker", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "9/k", some 43⟩, [⟨.definition, "public or private official", "licensed professional counselor or marriage therapist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "9/L", some 44⟩, [⟨.definition, "public or private official", "elected official of state or political subdivision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "9/m", some 45⟩, [⟨.definition, "public or private official", "firefighter or emergency medical services provider", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "9/n", some 46⟩, [⟨.definition, "public or private official", "psychologist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "9/o", some 47⟩, [⟨.definition, "public or private official", "adult foster care provider or employee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "9/p", some 48⟩, [⟨.definition, "public or private official", "audiologist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "9/q", some 49⟩, [⟨.definition, "public or private official", "speech-language pathologist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "9/r", some 50⟩, [⟨.definition, "public or private official", "attorney", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "9/s", some 51⟩, [⟨.definition, "public or private official", "dentist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "9/t", some 52⟩, [⟨.definition, "public or private official", "optometrist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "9/u", some 53⟩, [⟨.definition, "public or private official", "chiropractor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "9/v", some 54⟩, [⟨.definition, "public or private official", "personal support worker under ORS 410.600", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "9/w", some 55⟩, [⟨.definition, "public or private official", "home care worker under ORS 410.600", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "9/x", some 56⟩, [⟨.definition, "public or private official", "referral agent under ORS 443.370", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "9/y", some 57⟩, [⟨.definition, "public or private official", "person providing agency with choice services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "10", some 58⟩, [⟨.definition, "services", "provision of food, housing, medical, hygiene essentials", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "11/a", some 60⟩, [⟨.definition, "sexual abuse", "conduct described in sub-subparagraphs (A) to (E)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "11/a/A", some 61⟩, [⟨.definition, "sexual abuse", "nonconsensual sexual contact with elderly person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "11/a/B", some 62⟩, [⟨.definition, "sexual abuse", "verbal or physical sexual harassment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "11/a/C", some 63⟩, [⟨.definition, "sexual abuse", "sexual exploitation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "11/a/D", some 64⟩, [⟨.definition, "sexual abuse", "sexual contact between caregiver and client", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "11/a/E", some 65⟩, [⟨.definition, "sexual abuse", "sexual contact achieved through force or coercion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "11/b", some 66⟩, [⟨.exemption, "consensual sexual contact with spouse or caregiver", "excluded from definition of sexual abuse", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "11/b/A", some 67⟩, [], true⟩,
    ⟨⟨x11, "11/b/B", some 68⟩, [], true⟩,
    ⟨⟨x11, "12", some 69⟩, [⟨.definition, "sexual contact", "meaning given term in ORS 163.305", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "13", some 70⟩, [⟨.definition, "verbal abuse", "threatening significant physical or emotional harm", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "13/a", some 71⟩, [], true⟩,
    ⟨⟨x11, "13/b", some 72⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56, some 57, some 58, some 60, some 61, some 62, some 63, some 64, some 65, some 66, some 67, some 68, some 69, some 70, some 71, some 72]⟩

noncomputable def c_s124_055 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.purpose, "Legislative Assembly", "require mandatory reports and investigations of abuse", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s124_060 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "public or private official", "report abuse of person 65 or older", ["reasonable cause to believe abuse occurred"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.exemption, "psychiatrist, psychologist, clergy, or attorney", "report privileged communications under ORS 40.225-40.295", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.exemption, "attorney", "report detrimental client communications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 3⟩, [⟨.exemption, "Long Term Care Ombudsman", "report violating 42 U.S.C. 3058g(d)", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s124_065 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "reporting person", "make oral report of elder abuse", [], [], "immediately", "", "", [], ""⟩,
        ⟨.procedure, "reporting person", "include specified information in report", ["information is known"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.duty, "department or designee", "notify law enforcement agency in county", ["report of possible crime received"], [], "", "", "", [], ""⟩,
        ⟨.permission, "department or designee", "contact law enforcement agency for assistance", ["unable to access elderly person"], [], "", "", "", [], ""⟩,
        ⟨.duty, "law enforcement agency", "provide assistance to department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.duty, "department or designee", "notify law enforcement agency in county", ["reason to believe crime committed"], [], "immediately", "", "", [], ""⟩,
        ⟨.duty, "law enforcement agency", "confirm receipt of notification to department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 3⟩, [⟨.duty, "receiving law enforcement agency", "notify law enforcement agency having jurisdiction", ["receiving agency lacks jurisdiction"], [], "immediately", "", "", [], ""⟩,
        ⟨.duty, "receiving law enforcement agency", "notify local office of department", [], [], "immediately", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s124_070 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "department or law enforcement", "promptly commence elder abuse investigation", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "investigating entity", "visit elderly person and communicate with witnesses", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "investigate abuse occurring in residential facility", [], ["whether suspected abuser remains employed"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.duty, "department", "notify appropriate law enforcement agency in writing", ["reasonable cause of crime found"], [], "", "", "", [], ""⟩,
        ⟨.duty, "investigating law enforcement agency", "notify department in writing", ["reasonable cause of abuse found"], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "prepare written findings after case evaluation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [], true⟩,
    ⟨⟨x15, "3/a", some 3⟩, [⟨.duty, "law enforcement agency", "notify department of no investigation with explanation", ["notification of crime received"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/b", some 4⟩, [⟨.duty, "law enforcement agency", "notify department findings given to DA", ["notification of crime received"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/c", some 5⟩, [⟨.duty, "law enforcement agency", "notify department criminal investigation will occur", ["notification of crime received"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 6⟩, [⟨.duty, "district attorney", "notify department findings received and purpose", ["findings received from law enforcement"], [], "", "", "", [], ""⟩,
        ⟨.duty, "district attorney", "determine whether to file charges", [], [], "within six months of receipt", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5", some 7⟩, [⟨.duty, "district attorney", "notify department and basis for nonprosecution", ["charges filed and case dropped"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s124_071 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "department", "complete abuse investigation", [], ["ongoing concurrent criminal investigation"], "within 120 days of report", "", "", [], ""⟩,
        ⟨.permission, "department", "take reasonable additional time to complete", ["ongoing concurrent criminal investigation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.duty, "department", "prepare written report upon completing investigation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x16, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x16, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x16, "2/d", some 5⟩, [], true⟩,
    ⟨⟨x16, "2/e", some 6⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s124_072 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], true⟩,
    ⟨⟨x17, "1/a", some 1⟩, [⟨.duty, "health care provider", "permit law enforcement inspection of health information", ["notice of ORS 124.070 investigation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b", some 2⟩, [⟨.duty, "health care provider", "consult with law enforcement about information", ["requested by law enforcement"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 3⟩, [⟨.exemption, "health care provider", "civil or criminal state liability", ["good faith disclosure under section"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 4⟩, [], true⟩,
    ⟨⟨x17, "3/a", some 5⟩, [⟨.definition, "Health care provider", "meaning given in ORS 192.556", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/b", some 6⟩, [⟨.definition, "Protected health information", "meaning given in ORS 192.556", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s124_073 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [⟨.duty, "department", "develop and implement abuse investigation curriculum", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [⟨.duty, "department", "develop and implement training for caregivers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 3⟩, [⟨.definition, "vulnerable person", "person 65 years of age older", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s124_075 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.exemption, "good faith reporter", "criminal or civil liability for reporting", ["reasonable grounds for report"], [], "", "", "", [], ""⟩,
        ⟨.exemption, "good faith reporter", "liability for participating in judicial proceeding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.duty, "department or court", "maintain confidentiality of reporter's identity", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "department or court", "disclose reporter's identity", ["consent, judicial process, or ORS 124.070"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s124_077 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.exemption, "person with personal knowledge", "civil liability for disclosing abuse facts", ["disclosure to prospective employer"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s124_080 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.power, "law enforcement or department", "photograph investigation victim to preserve evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.effect, "photographs taken under subsection (1)", "considered records for ORS 124.090", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s124_085 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.duty, "department", "maintain proper record of abuse complaints", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "prepare written reports when abuse shown", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "catalog complaints and reports under victim name", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "treat complaints and reports as confidential", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "department", "disclose records", ["consent of victim or judicial process"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s124_087 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.power, "department", "adopt policies and guidelines for resources", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1", some 0⟩, [⟨.procedure, "department", "standardize database of abuse reports and investigations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x23, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x23, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x23, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x23, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x23, "1/f", some 6⟩, [], true⟩,
    ⟨⟨x23, "2", some 7⟩, [⟨.procedure, "department", "standardize procedures for making and responding reports", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 8⟩, [⟨.procedure, "department", "standardize procedures for abuse investigations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 9⟩, [⟨.procedure, "department", "coordinate communication and sharing with law enforcement", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s124_088 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.prohibition, "parties in judicial proceeding", "excluding abuse evidence based on listed privileges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.effect, "either spouse", "competent and compellable witness against other", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [⟨.definition, "abuse", "meaning given in ORS 124.050", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "elderly person", "meaning given in ORS 124.050", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s124_090 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.duty, "custodian of records", "keep abuse reports and identities confidential", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [], true⟩,
    ⟨⟨x25, "2/a", some 2⟩, [⟨.permission, "department or designee", "disclose confidential information to law enforcement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/b", some 3⟩, [⟨.permission, "department or designee", "disclose information to licensing public agency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/c", some 4⟩, [⟨.permission, "department or designee", "disclose information to protective services agency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/d", some 5⟩, [⟨.permission, "department or designee", "disclose information to Long Term Care Ombudsman", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/e", some 6⟩, [⟨.permission, "department or designee", "disclose information to licensing agency of abuser", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/f", some 7⟩, [⟨.permission, "department or designee", "disclose information to court", ["court order or ORS 125.012"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/g", some 8⟩, [⟨.permission, "department or designee", "disclose information to administrative law judge", ["necessary for protective services or investigation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 9⟩, [⟨.effect, "information recipient", "subject to confidentiality provisions of chapter", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s124_095 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.exemption, "elderly person receiving spiritual treatment", "not considered subjected to neglect abuse", ["treatment voluntarily through prayer alone"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s124_100 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [], true⟩,
    ⟨⟨x27, "1/a", some 1⟩, [⟨.definition, "Elderly person", "person 65 years of age older", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/b", some 2⟩, [⟨.definition, "Financially incapable", "meaning given in ORS 125.005", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/c", some 3⟩, [⟨.definition, "Incapacitated", "meaning given in ORS 125.005", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/d", some 4⟩, [⟨.definition, "Person with a disability", "person with long-term impairment preventing occupations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/d/A", some 5⟩, [], true⟩,
    ⟨⟨x27, "1/d/B", some 6⟩, [], true⟩,
    ⟨⟨x27, "1/e", some 7⟩, [], true⟩,
    ⟨⟨x27, "1/e/A", some 8⟩, [⟨.definition, "Vulnerable person", "elderly person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/e/B", some 9⟩, [⟨.definition, "Vulnerable person", "financially incapable person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/e/C", some 10⟩, [⟨.definition, "Vulnerable person", "incapacitated person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/e/D", some 11⟩, [⟨.definition, "Vulnerable person", "person with disability susceptible to harm", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 12⟩, [⟨.right, "vulnerable person", "bring action for physical or financial abuse", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/a", some 13⟩, [⟨.duty, "court", "award three times economic damages or $500", [], [], "", "$500 minimum", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/b", some 14⟩, [⟨.duty, "court", "award three times noneconomic damages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/c", some 15⟩, [⟨.duty, "court", "award reasonable attorney fees to prevailing plaintiff", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/d", some 16⟩, [⟨.duty, "court", "award reasonable conservator or guardian fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 17⟩, [], true⟩,
    ⟨⟨x27, "3/a", some 18⟩, [⟨.right, "vulnerable person", "bring action under this section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3/b", some 19⟩, [⟨.right, "guardian, conservator, or attorney-in-fact", "bring action for vulnerable person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3/c", some 20⟩, [⟨.right, "personal representative of estate", "bring action for deceased vulnerable person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3/d", some 21⟩, [⟨.right, "trustee", "bring action for vulnerable trustor or spouse", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4", some 22⟩, [⟨.effect, "action under this section", "only for abuse under ORS 124.105, 124.110", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "5", some 23⟩, [⟨.effect, "action for permitting abuse", "authorized if defendant knowingly ignored circumstances", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "6", some 24⟩, [⟨.duty, "plaintiff", "mail complaint copy to Attorney General", [], [], "at commencement", "", "", [], ""⟩,
        ⟨.prohibition, "court", "enter judgment for plaintiff before proof filed", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24]⟩

noncomputable def c_s124_105 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.right, "vulnerable person", "bring action for specified criminal conduct", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x28, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x28, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x28, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x28, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x28, "1/f", some 6⟩, [], true⟩,
    ⟨⟨x28, "1/g", some 7⟩, [], true⟩,
    ⟨⟨x28, "1/h", some 8⟩, [], true⟩,
    ⟨⟨x28, "1/i", some 9⟩, [], true⟩,
    ⟨⟨x28, "2", some 10⟩, [⟨.right, "vulnerable person", "bring action for restraint or deprivation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 11⟩, [⟨.right, "vulnerable person", "bring action for unauthorized restraint or medication", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3/a", some 12⟩, [], true⟩,
    ⟨⟨x28, "3/b", some 13⟩, [], true⟩,
    ⟨⟨x28, "3/c", some 14⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s124_110 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [], true⟩,
    ⟨⟨x29, "1/a", some 1⟩, [⟨.right, "vulnerable person", "bring action for wrongful property appropriation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/b", some 2⟩, [⟨.right, "vulnerable person", "bring action for wrongful withholding of property", ["ownership acquired and bad faith shown"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/b/A", some 3⟩, [], true⟩,
    ⟨⟨x29, "1/b/B", some 4⟩, [], true⟩,
    ⟨⟨x29, "1/c", some 5⟩, [⟨.right, "vulnerable person", "bring action for sweepstakes order violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 6⟩, [⟨.exemption, "transfer to qualify for assistance", "not wrongful taking or withholding", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s124_115 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.prohibition, "plaintiff", "bring action against listed financial/health entities", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x30, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x30, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x30, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x30, "2", some 5⟩, [], true⟩,
    ⟨⟨x30, "2/a", some 6⟩, [⟨.right, "plaintiff", "bring action against listed entity", ["convicted of ORS 124.105 (1) crime"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/b", some 7⟩, [⟨.right, "plaintiff", "bring action against listed entity", ["financial abuse and criminal conviction"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s124_120 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [], true⟩,
    ⟨⟨x31, "1", some 0⟩, [⟨.power, "court", "issue judgment for ORS 124.100 remedies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.power, "court", "issue restraining orders, injunctions, or receiverships", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 2⟩, [⟨.power, "court", "order divestment of interest or contact", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "4", some 3⟩, [⟨.power, "court", "impose reasonable restrictions on activities or investments", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s124_125 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.power, "AG, DHS or district attorney", "bring action against person", [], [], "", "", "ORS 124.105 and 124.110", [], ""⟩,
        ⟨.duty, "court", "award costs and penalties to prevailing petitioner", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "penalties awarded", "not exceed $25,000 per occurrence", [], [], "", "$25,000", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [⟨.power, "Attorney General", "intervene in civil action", ["AG certifies public importance"], [], "", "", "", [], ""⟩,
        ⟨.right, "state", "same relief as if AG instituted action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3", some 2⟩, [⟨.power, "AG or district attorney", "issue and serve investigative demand", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "recipient of demand", "testify, answer interrogatories, or produce evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "4", some 3⟩, [⟨.right, "recipient of demand", "petition to extend, modify, or set aside", [], [], "before return date or within 20 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "5", some 4⟩, [⟨.procedure, "serving party", "personally serve investigative demand within state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "5/a", some 5⟩, [⟨.procedure, "serving party", "substitute service personally outside state", ["in-state personal service not possible"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "5/b", some 6⟩, [⟨.procedure, "serving party", "substitute service by registered or certified mail", ["in-state personal service not possible"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "5/c", some 7⟩, [⟨.procedure, "serving party", "substitute service as summons in action", ["in-state personal service not possible"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "5/d", some 8⟩, [⟨.procedure, "serving party", "substitute service per court direction", ["in-state personal service not possible"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "6", some 9⟩, [], true⟩,
    ⟨⟨x32, "6/a", some 10⟩, [⟨.power, "AG or district attorney", "request injunctive relief order", ["demand recipient fails or refuses"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "6/b", some 11⟩, [⟨.power, "AG or district attorney", "request other relief order until compliance", ["demand recipient fails or refuses"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "7", some 12⟩, [⟨.penalty, "disobedient person", "punished as contempt of court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "8", some 13⟩, [⟨.effect, "ORS 192.583 to 192.607", "apply to disclosure of financial records", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s124_130 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [⟨.procedure, "claimant", "commence action within seven years of discovery", [], [], "within seven years of discovery", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s124_135 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [⟨.effect, "remedies", "in addition to other available remedies", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s124_140 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [⟨.effect, "criminal defendant", "estopped from denying conduct in civil action", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s124_990 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.penalty, "violator of ORS 124.060", "Class A violation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s124_005, c_s124_010, c_s124_012, c_s124_015, c_s124_020, c_s124_022, c_s124_024, c_s124_025, c_s124_030, c_s124_035, c_s124_040, c_s124_050, c_s124_055, c_s124_060, c_s124_065, c_s124_070, c_s124_071, c_s124_072, c_s124_073, c_s124_075, c_s124_077, c_s124_080, c_s124_085, c_s124_087, c_s124_088, c_s124_090, c_s124_095, c_s124_100, c_s124_105, c_s124_110, c_s124_115, c_s124_120, c_s124_125, c_s124_130, c_s124_135, c_s124_140, c_s124_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s124_005, c_s124_010, c_s124_012, c_s124_015, c_s124_020, c_s124_022, c_s124_024, c_s124_025, c_s124_030, c_s124_035, c_s124_040, c_s124_050, c_s124_055, c_s124_060, c_s124_065, c_s124_070, c_s124_071, c_s124_072, c_s124_073, c_s124_075, c_s124_077, c_s124_080, c_s124_085, c_s124_087, c_s124_088, c_s124_090, c_s124_095, c_s124_100, c_s124_105].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s124_110, c_s124_115, c_s124_120, c_s124_125, c_s124_130, c_s124_135, c_s124_140, c_s124_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T124.N0
