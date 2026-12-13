import UsLaw.Kernel.Norm
import States.OR.Code.T33.S0

namespace States.OR.Rules.Code.T33.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T33.«s33.015»
noncomputable abbrev x1 : Sec := States.OR.Code.T33.«s33.025»
noncomputable abbrev x2 : Sec := States.OR.Code.T33.«s33.035»
noncomputable abbrev x3 : Sec := States.OR.Code.T33.«s33.045»
noncomputable abbrev x4 : Sec := States.OR.Code.T33.«s33.055»
noncomputable abbrev x5 : Sec := States.OR.Code.T33.«s33.065»
noncomputable abbrev x6 : Sec := States.OR.Code.T33.«s33.075»
noncomputable abbrev x7 : Sec := States.OR.Code.T33.«s33.085»
noncomputable abbrev x8 : Sec := States.OR.Code.T33.«s33.096»
noncomputable abbrev x9 : Sec := States.OR.Code.T33.«s33.105»
noncomputable abbrev x10 : Sec := States.OR.Code.T33.«s33.115»
noncomputable abbrev x11 : Sec := States.OR.Code.T33.«s33.125»
noncomputable abbrev x12 : Sec := States.OR.Code.T33.«s33.135»
noncomputable abbrev x13 : Sec := States.OR.Code.T33.«s33.145»
noncomputable abbrev x14 : Sec := States.OR.Code.T33.«s33.155»
noncomputable abbrev x15 : Sec := States.OR.Code.T33.«s33.410»
noncomputable abbrev x16 : Sec := States.OR.Code.T33.«s33.420»
noncomputable abbrev x17 : Sec := States.OR.Code.T33.«s33.430»
noncomputable abbrev x18 : Sec := States.OR.Code.T33.«s33.440»
noncomputable abbrev x19 : Sec := States.OR.Code.T33.«s33.460»
noncomputable abbrev x20 : Sec := States.OR.Code.T33.«s33.510»
noncomputable abbrev x21 : Sec := States.OR.Code.T33.«s33.520»
noncomputable abbrev x22 : Sec := States.OR.Code.T33.«s33.530»
noncomputable abbrev x23 : Sec := States.OR.Code.T33.«s33.610»
noncomputable abbrev x24 : Sec := States.OR.Code.T33.«s33.710»
noncomputable abbrev x25 : Sec := States.OR.Code.T33.«s33.720»
noncomputable abbrev x26 : Sec := States.OR.Code.T33.«s33.850»
noncomputable abbrev x27 : Sec := States.OR.Code.T33.«s33.855»
noncomputable abbrev x28 : Sec := States.OR.Code.T33.«s33.857»
noncomputable abbrev x29 : Sec := States.OR.Code.T33.«s33.860»
noncomputable abbrev x30 : Sec := States.OR.Code.T33.«s33.862»
noncomputable abbrev x31 : Sec := States.OR.Code.T33.«s33.865»
noncomputable abbrev x32 : Sec := States.OR.Code.T33.«s33.870»
noncomputable abbrev x33 : Sec := States.OR.Code.T33.«s33.875»

noncomputable def c_s33_015 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Confinement", "actual or constructive custody or incarceration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [], true⟩,
    ⟨⟨x0, "2/a", some 2⟩, [⟨.definition, "Contempt of court", "willful misconduct interfering with court or proceedings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b", some 3⟩, [⟨.definition, "Contempt of court", "willful disobedience or obstruction of court authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/c", some 4⟩, [⟨.definition, "Contempt of court", "willful refusal of witness to appear or answer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/d", some 5⟩, [⟨.definition, "Contempt of court", "willful refusal to produce record or document", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/e", some 6⟩, [⟨.definition, "Contempt of court", "willful violation of contempt-subjecting statute", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 7⟩, [⟨.definition, "Punitive sanction", "sanction imposed to punish past contempt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 8⟩, [⟨.definition, "Remedial sanction", "sanction to terminate continuing contempt or compensate", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s33_025 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.effect, "court power to sanction contempt", "inherent judicial power", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "ORS 33.015 to 33.155", "establish procedures governing contempt power", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [], true⟩,
    ⟨⟨x1, "2/a", some 2⟩, [⟨.effect, "entity", "liable for contempt by agent in employment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 3⟩, [⟨.effect, "entity", "liable for omission of specific affirmative duty", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/c", some 4⟩, [⟨.effect, "entity", "liable for contempt authorized by management", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 5⟩, [⟨.effect, "entity managers, directors, and partners", "subject to contempt power for entity contempt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 6⟩, [], true⟩,
    ⟨⟨x1, "4/a", some 7⟩, [⟨.definition, "Agent", "person authorized to act for entity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/b", some 8⟩, [⟨.definition, "Entity", "meaning given in ORS 63.001", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/c", some 9⟩, [⟨.definition, "High managerial agent", "officer or agent formulating policy or supervising", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/d", some 10⟩, [⟨.definition, "Manager; member", "meaning given in ORS 63.001", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/e", some 11⟩, [⟨.definition, "Partnership", "meaning given in ORS 67.005", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s33_035 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.procedure, "court", "appoint and pay counsel under specified statutes", [], [], "", "", "circuit, tax, or appellate courts", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.procedure, "justice or municipal court", "appoint and pay counsel as provided by law", [], [], "", "", "justice, municipal court, public body", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s33_045 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.power, "court", "impose remedial or punitive sanctions for contempt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [], true⟩,
    ⟨⟨x3, "2/a", some 2⟩, [⟨.definition, "Remedial confinement", "confinement accumulating until compliance with court order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 3⟩, [⟨.definition, "Punitive confinement", "confinement for definite period not reduced", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 4⟩, [], true⟩,
    ⟨⟨x3, "3/a", some 5⟩, [⟨.definition, "Punitive fine", "fine imposed for past contempt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/b", some 6⟩, [⟨.definition, "Remedial fine", "fine accumulating until compliance or forgivable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 7⟩, [⟨.definition, "Remedial sanction", "sanction requiring payment of amounts to party", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 8⟩, [⟨.effect, "contempt sanction", "in addition to civil or criminal remedies", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "consider contempt sanctions in subsequent proceedings", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s33_055 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.procedure, "court", "conduct remedial contempt proceedings under this section", [], ["ORS 161.685"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [], true⟩,
    ⟨⟨x4, "2/a", some 2⟩, [⟨.right, "aggrieved party", "initiate proceeding and request order to appear", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b", some 3⟩, [⟨.right, "district attorney", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/c", some 4⟩, [⟨.right, "city attorney", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/d", some 5⟩, [⟨.right, "Attorney General", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/e", some 6⟩, [⟨.right, "statutorily authorized person", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 7⟩, [⟨.procedure, "initiator of related proceeding", "file action under ORS 33.145 rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 8⟩, [⟨.duty, "initiator of proceeding", "file supporting documentation or affidavits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5/a", some 10⟩, [⟨.procedure, "initiator of proceeding", "serve initiating document under ORCP 7", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "issue order directing contempt defendant to appear", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "initiator of proceeding", "personally serve order to appear under ORCP 7", [], ["paragraph (b) of this subsection"], "", "", "", [], ""⟩,
        ⟨.procedure, "initiator of proceeding", "serve defendant counsel under ORCP 9", ["action related to existing proceeding"], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "order nonpersonal service or issue arrest warrant", ["defendant cannot be personally served"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5/b", some 11⟩, [⟨.procedure, "initiator of proceeding", "serve by substituted service", ["personal service waived under ORS 107.835"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6", some 12⟩, [⟨.power, "court", "impose remedial sanction only after hearing opportunity", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "contempt defendant", "waive hearing opportunity by stipulated order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "7", some 13⟩, [⟨.prohibition, "contempt defendant", "demand jury trial in remedial proceeding", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "contempt defendant", "has rights of civil action defendant", [], ["provided in this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "8", some 14⟩, [⟨.right, "contempt defendant", "represented by counsel", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "court", "impose remedial confinement without required notices", [], ["informed", "afforded appointed counsel right"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "8/a", some 15⟩, [⟨.duty, "court", "inform defendant remedial confinement may be imposed", [], [], "before hearing", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "8/b", some 16⟩, [⟨.duty, "court", "afford appointed counsel right for confinement", [], [], "before hearing", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "9", some 17⟩, [⟨.duty, "court", "inform defendant of counsel rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "10", some 18⟩, [⟨.effect, "inability to comply with order", "affirmative defense", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "11", some 19⟩, [⟨.effect, "proof of remedial sanction", "clear and convincing evidence", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "proof of remedial confinement", "beyond a reasonable doubt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "12", some 20⟩, [⟨.effect, "remedial contempt proceedings", "subject to rules under ORS 33.145", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "remedial contempt proceedings", "not subject to ORCP", [], ["subsection 5", "ORS 33.145 rules"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s33_065 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.procedure, "court", "conduct punitive contempt proceedings under this section", [], ["ORS 161.685"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [], true⟩,
    ⟨⟨x5, "2/a", some 2⟩, [⟨.right, "city attorney", "initiate punitive contempt by accusatory instrument", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/b", some 3⟩, [⟨.right, "district attorney", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/c", some 4⟩, [⟨.right, "Attorney General", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 5⟩, [⟨.power, "court", "appoint attorney to prosecute contempt", ["prosecutor declines", "remedial sanctions ineffective"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/a", some 6⟩, [⟨.appropriation, "Oregon Department of Administrative Services", "pay appointed attorney compensation", ["appointed by Supreme, Appeals, Tax Court"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/b", some 7⟩, [⟨.appropriation, "city where court is located", "=", ["appointed by municipal court"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/c", some 8⟩, [⟨.appropriation, "county where prosecution initiated", "=", ["all other cases"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 9⟩, [⟨.power, "prosecutor", "initiate proceedings on own or upon request", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "issue order or warrant to compel appearance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 10⟩, [⟨.procedure, "prosecutor and court", "follow criminal accusatory instrument laws and procedure", [], ["otherwise provided by this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6", some 11⟩, [⟨.right, "defendant", "criminal procedural protections and appointed counsel", [], ["right to jury trial"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "7", some 12⟩, [⟨.effect, "inability to comply with order", "affirmative defense", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "defendant", "file and serve notice of defense evidence", [], [], "at least 5 days before trial", "", "", [], ""⟩,
        ⟨.prohibition, "defendant", "introduce inability evidence without notice", [], ["court permits for just cause"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8", some 13⟩, [⟨.power, "court", "impose remedial sanction with or without punitive", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "9", some 14⟩, [⟨.effect, "proof of punitive sanction", "beyond a reasonable doubt", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s33_075 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.power, "court", "issue warrant to compel appearance", ["defendant fails to appear"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.power, "court", "issue citation to appear in lieu of custody", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "issue warrant to compel appearance", ["defendant fails to appear on citation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.duty, "court", "specify security amount upon issuing warrant", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "sheriff", "keep defendant in custody until release or disposition", [], ["defendant pays security amount"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [⟨.right, "defendant", "discharged from arrest upon delivering security release", [], [], "before return day of warrant", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 4⟩, [⟨.duty, "sheriff", "return warrant and security deposit", [], [], "by return day specified in warrant", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6", some 5⟩, [], true⟩,
    ⟨⟨x6, "6/a", some 6⟩, [⟨.power, "court", "issue another warrant", ["defendant fails to appear on return day"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6/b", some 7⟩, [⟨.power, "court", "proceed against security deposit", ["defendant fails to appear on return day"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "7", some 8⟩, [⟨.power, "court", "award recovered security money as remedial damages", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s33_085 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.power, "court", "compel testimony of witness under ORS 136.617", ["motion of initiating person"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.duty, "initiating person not public counsel", "serve notice of intent to compel testimony", [], [], "not less than 14 calendar days", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.duty, "initiating person not public counsel", "include witness identifiers and proceeding details in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 3⟩, [⟨.duty, "court", "grant continuance of at least 14 days", ["initiator fails to give required notice"], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "compel testimony under subsection", [], ["after notice period", "written waiver"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 4⟩, [⟨.permission, "district attorney or Attorney General", "appear at hearing on motion to compel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6", some 5⟩, [⟨.power, "court", "continue contempt proceeding pending witness criminal action", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s33_096 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.power, "court", "summarily impose sanction for contempt in presence", [], [], "", "", "", [], ""⟩,
        ⟨.purpose, "court", "preserve order or protect authority and dignity", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "summary imposition of sanctions", "ORS 33.055 and 33.065 procedures do not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s33_105 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], true⟩,
    ⟨⟨x9, "1/a", some 1⟩, [⟨.power, "court", "order payment compensating party for contempt loss", [], ["otherwise provided by statute"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [⟨.power, "court", "order confinement during contempt up to six months", [], ["otherwise provided by statute"], "", "up to 6 months", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/c", some 3⟩, [⟨.power, "court", "order fine or compensation per continuing day", [], ["otherwise provided by statute"], "", "up to greater of $500 or 1% income", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/d", some 4⟩, [⟨.power, "court", "order compliance with prior order including probation", [], ["otherwise provided by statute"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/e", some 5⟩, [⟨.power, "court", "order payment of attorney fees from contempt", [], ["otherwise provided by statute"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/f", some 6⟩, [⟨.power, "court", "impose other effective remedial sanction", ["court determines sanction is effective remedy"], ["otherwise provided by statute"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 7⟩, [], true⟩,
    ⟨⟨x9, "2/a", some 8⟩, [⟨.power, "court", "impose punitive fine per separate contempt", [], ["otherwise provided by statute"], "", "up to greater of $500 or 1% income", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/b", some 9⟩, [⟨.power, "court", "order forfeiture of contempt proceeds or profits", [], ["otherwise provided by statute"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/c", some 10⟩, [⟨.power, "court", "order punitive confinement up to six months", [], ["otherwise provided by statute"], "", "up to 6 months", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/d", some 11⟩, [⟨.power, "court", "impose probation or community service", [], ["otherwise provided by statute"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 12⟩, [], true⟩,
    ⟨⟨x9, "3/a", some 13⟩, [⟨.power, "court", "impose punitive fine up to $500", [], [], "", "up to $500", "summary proceeding under ORS 33.096", [], ""⟩], true⟩,
    ⟨⟨x9, "3/b", some 14⟩, [⟨.power, "court", "impose punitive confinement up to 30 days", [], [], "", "up to 30 days", "summary proceeding under ORS 33.096", [], ""⟩], true⟩,
    ⟨⟨x9, "3/c", some 15⟩, [⟨.power, "court", "impose probation or community service", [], [], "", "", "summary proceeding under ORS 33.096", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 16⟩, [⟨.power, "court", "impose punitive sanction for past contempt conduct", ["similar present conduct is continuing contempt"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s33_115 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.permission, "judge", "be disqualified from contempt proceeding", [], [], "", "", "under ORS 14.210 to 14.270", [], ""⟩,
        ⟨.exemption, "motion to disqualify judge", "ORS 14.260 (3) does not apply", [], [], "", "", "contempt proceeding", [], ""⟩,
        ⟨.duty, "referred judge", "assume authority and conduct further contempt proceedings", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s33_125 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.effect, "sanction for contempt", "imposed by judgment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.procedure, "party", "appeal remedial sanction judgment as in law action", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "party", "appeal punitive sanction judgment under ORS 138", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "party", "appeal municipal or justice court contempt judgment", [], [], "", "", "as provided by law for those courts", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.power, "court", "suspend contempt sanctions and judgment entry", ["remedial proceeding related", "before related judgment"], [], "until judgment in related proceeding", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 3⟩, [⟨.effect, "appeal from contempt judgment", "does not stay related action or proceeding", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s33_135 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "party", "commence contempt proceedings within two years", [], ["subsection (5)"], "within 2 years", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.effect, "remedial sanctions proceeding", "deemed commenced when motion is filed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.effect, "punitive sanctions proceedings", "subject to ORS 131.135, 131.145, 131.155", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 3⟩, [⟨.exemption, "continuing contempt sanctions proceedings", "not barred by subsection (1) limits", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "willful failure to pay support judgment", "constitutes contempt regardless of judgment date", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5", some 4⟩, [⟨.duty, "party", "commence support contempt proceedings within 10 years", [], [], "within 10 years", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s33_145 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.power, "Supreme Court", "adopt rules for ORS 33.015 to 33.155", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s33_155 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.effect, "ORS 33.015 to 33.145", "apply to every state court and officer", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "Supreme Court rules", "apply to municipal, county, justice courts", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "application of rules", "does not confer supervisory or administrative authority", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s33_410 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.power, "probate or circuit court", "hear and determine name change application", [], [], "", "", "county where person resides", [], ""⟩,
        ⟨.duty, "court", "grant change of name", [], ["change not consistent with public interest"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s33_420 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "court", "require written notice to parents and guardian", [], ["as provided in ORS 109.360"], "before judgment for child name change", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.exemption, "applicant", "need not give notice to parent", ["other parent files verified nonresidence/nonsupport statement"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/a", some 3⟩, [⟨.duty, "court", "seal record upon participant request", ["applicant certified under ORS 192.826"], ["order issued under ORS 192.848"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/b", some 4⟩, [⟨.exemption, "adult applicant as guardian ad litem", "subsection 3 does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 5⟩, [⟨.duty, "court", "seal record upon applicant request", [], [], "", "", "proceeding under ORS 33.460", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5]⟩

noncomputable def c_s33_430 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "State Registrar", "prepare new record of live birth", ["parents name changed", "certified order received"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.duty, "State Registrar", "seal and file evidence and original record", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "person changed or court", "demand or order opening of sealed record", ["person is of legal age"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 2⟩, [⟨.power, "court", "take child testimony and exclude others", ["parents name change affects child", "in best interests"], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "permit parents attorney to attend conference", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "report conference", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "order that name change not affect child", ["change not in child best interests"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s33_440 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.power, "court", "confer with child and exclude others", ["minor child applies", "in best interests"], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "permit child attorney to attend conference", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "report conference", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s33_460 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.power, "circuit court", "hear and determine sex change application", [], [], "", "", "", [], ""⟩,
        ⟨.power, "circuit court", "order legal change of sex by judgment", ["individual attests appropriate treatment for gender identity"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.procedure, "court", "order change and enter judgment under 33.410", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.power, "circuit court", "hear and determine simultaneous name/sex change", [], [], "", "", "", [], ""⟩,
        ⟨.power, "circuit court", "order name and sex change simultaneously", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s33_510 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.right, "surety or letter of credit issuer", "discharge from liability upon application to court", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "applicant surety or issuer", "serve personal notice on principal", [], ["due diligence cannot serve within state"], "not less than 5 days prior", "", "", [], ""⟩,
        ⟨.power, "court or judge", "direct manner of notice outside state", ["cannot serve within state with due diligence"], [], "", "", "", [], ""⟩,
        ⟨.power, "court or judge", "restrain principal from acting pending hearing", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court or judge", "order principal to file new bond/credit", ["principal fails to file new bond/credit"], [], "within 5 days", "", "", [], ""⟩,
        ⟨.duty, "court or judge", "order accounting and discharge applicant surety/issuer", ["new bond or credit filed"], [], "accounting within up to 20 days", "", "", [], ""⟩,
        ⟨.duty, "court or judge", "revoke appointment and order account filing", ["principal fails to file new bond/credit"], [], "accounting within up to 20 days", "", "", [], ""⟩,
        ⟨.power, "surety or letter of credit issuer", "make and file account", ["principal fails to file account"], [], "", "", "", [], ""⟩,
        ⟨.effect, "surety or issuer filing account", "credited allowances and expenses upon settlement", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court or judge", "order interested persons to attend settlement", ["account filed and petition submitted"], [], "", "", "", [], ""⟩,
        ⟨.effect, "surety or letter of credit issuer", "discharged from liability upon fund being settled", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "surety or letter of credit issuer", "return unexpired compensation upon written demand", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s33_520 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.right, "fiduciary", "have surety or credit issuer discharged", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "fiduciary", "serve notice on surety, issuer, interested persons", [], ["cannot serve within state with diligence"], "at least 10 days prior", "", "", [], ""⟩,
        ⟨.power, "court or judge", "direct notice manner outside state", ["notice cannot be served within state"], [], "", "", "", [], ""⟩,
        ⟨.permission, "principal", "file new bond or credit with account", [], [], "upon return of application", "", "", [], ""⟩,
        ⟨.duty, "court or judge", "judicially settle account upon due notice", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "surety or letter of credit issuer", "discharged upon trust fund made good", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s33_530 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.effect, "former surety or issuer", "not liable for acts after new issuance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.effect, "new surety or issuer", "not liable for acts prior to issuance", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s33_610 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.procedure, "creditor and liquidator", "determine securities value by agreement or converting", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "securities valuation in court proceedings", "subject to court control or decision", [], [], "", "", "", [], ""⟩,
        ⟨.right, "assignee or secured creditor", "apply for declaratory judgment valuing securities", ["parties cannot agree under assignment"], [], "", "", "", [], ""⟩,
        ⟨.effect, "determined value of securities", "credited upon secured claim", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "unsecured dividend", "paid only on uncredited balance of claim", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "secured creditor", "not compelled to file claim or foreclose", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s33_710 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [], true⟩,
    ⟨⟨x24, "1/a", some 1⟩, [⟨.definition, "Governing body", "city council, commissioners, directors, or managing board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/b", some 2⟩, [⟨.definition, "Municipal corporation", "county, city, port, district, or public corporation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 3⟩, [], true⟩,
    ⟨⟨x24, "2/a", some 4⟩, [⟨.power, "governing body", "commence proceeding examining creation regularity and legality", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/b", some 5⟩, [⟨.power, "governing body", "commence proceeding examining bond issuance and sale", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/c", some 6⟩, [⟨.power, "governing body", "commence proceeding examining order levying tax", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/d", some 7⟩, [⟨.power, "governing body", "commence proceeding examining contract authorization and validity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/e", some 8⟩, [⟨.power, "governing body", "commence proceeding examining novel or important decision", ["meets expenditure, population, or burden criteria"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/e/A", some 9⟩, [], true⟩,
    ⟨⟨x24, "2/e/B", some 10⟩, [], true⟩,
    ⟨⟨x24, "2/e/C", some 11⟩, [], true⟩,
    ⟨⟨x24, "2/f", some 12⟩, [⟨.power, "governing body", "commence proceeding examining authority to enact ordinance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/g", some 13⟩, [⟨.power, "governing body", "commence proceeding examining enacted ordinance, resolution, or regulation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 14⟩, [⟨.power, "court", "examine all proceedings together or separately", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "4", some 15⟩, [⟨.prohibition, "governing body", "obtain examination without justiciable controversy", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s33_720 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.procedure, "proceeding under ORS 33.710", "proceed in rem as nonjury action", [], ["as provided in this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.procedure, "petitioner", "obtain jurisdiction over corporation and electors by publication", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "petitioner", "publish notice once weekly for three weeks", [], [], "", "3 successive weeks", "newspaper in county or contiguous county", [], ""⟩,
        ⟨.effect, "jurisdiction", "complete 10 days after publication completed", [], [], "within 10 days after publication", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 2⟩, [⟨.right, "interested person", "appear and contest validity of proceeding", [], [], "before expiration of 10 days", "", "", [], ""⟩,
        ⟨.duty, "court", "try proceeding forthwith and render judgment expeditiously", [], [], "", "", "", [], ""⟩,
        ⟨.power, "judge", "make order or judgment in vacation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4", some 3⟩, [⟨.right, "any party", "appeal judgment to Court of Appeals", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "disregard error not affecting substantial rights", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "approve or disapprove proceedings in whole/part", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "5", some 4⟩, [⟨.power, "court", "allow and apportion costs between parties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "6", some 5⟩, [⟨.effect, "judgment under ORS 33.710 (2)(b)", "binding upon parties and all persons", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "matters adjudicated under 33.710 (2)(b)", "subject to claim and issue preclusion", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "state courts", "exercise jurisdiction over action reviewing adjudicated matter", [], ["action to enforce judgment"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s33_850 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [], true⟩,
    ⟨⟨x26, "1", some 0⟩, [⟨.definition, "annuity issuer", "insurer funding periodic structured settlement payments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.definition, "independent professional advice", "advice of qualified independent professional advisor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/a", some 2⟩, [⟨.definition, "independent professional advice", "advisor engaged by payee regarding transfer implications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/b", some 3⟩, [⟨.definition, "independent professional advice", "advisor not affiliated with or compensated by transferee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/c", some 4⟩, [⟨.definition, "independent professional advice", "advisor compensation unaffected by transfer occurrence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 5⟩, [⟨.definition, "obligor", "party obligated to make periodic payments under settlement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4", some 6⟩, [⟨.definition, "payee", "individual receiving tax-free settlement payments proposing transfer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "5", some 7⟩, [⟨.definition, "payment rights", "rights to receive periodic structured settlement payments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "6", some 8⟩, [⟨.definition, "periodic payments", "recurring payments and scheduled future lump sum payments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "7", some 9⟩, [⟨.definition, "responsible administrative authority", "government authority with exclusive original claim jurisdiction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "8", some 10⟩, [⟨.definition, "structured settlement agreement", "arrangement for periodic payments resolving tort or compensation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "8/a", some 11⟩, [⟨.definition, "structured settlement agreement", "periodic payments for personal injuries from tort claim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "8/b", some 12⟩, [⟨.definition, "structured settlement agreement", "periodic payments in settlement of workers' compensation claim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "9", some 13⟩, [⟨.definition, "terms of the structured settlement agreement", "terms of settlement, annuity, assignment, or approval order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "9/a", some 14⟩, [⟨.definition, "terms of the structured settlement agreement", "terms of a structured settlement agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "9/b", some 15⟩, [⟨.definition, "terms of the structured settlement agreement", "terms of an annuity contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "9/c", some 16⟩, [⟨.definition, "terms of the structured settlement agreement", "terms of qualified assignment agreement under IRC 130", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "9/d", some 17⟩, [⟨.definition, "terms of the structured settlement agreement", "terms of order approving structured settlement agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "10", some 18⟩, [⟨.definition, "transfer", "sale, assignment, pledge, alienation or encumbrance of rights", [], ["unspecified security interest without payment redirection"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "11", some 19⟩, [⟨.definition, "transfer agreement", "agreement providing for transfer of payment rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "12", some 20⟩, [⟨.definition, "transferee", "party acquiring or proposing to acquire payment rights", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s33_855 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.permission, "payee", "transfer payment rights", ["statutory nexus condition met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/a", some 1⟩, [⟨.procedure, "payee", "payee is domiciled in this state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/b", some 2⟩, [⟨.procedure, "payee", "obligor or annuity issuer domiciled in state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/c", some 3⟩, [⟨.procedure, "payee", "agreement approved by court or authority in state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/d", some 4⟩, [⟨.procedure, "payee", "agreement expressly governed by Oregon law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 5⟩, [⟨.duty, "transferee", "file petition for transfer approval", [], [], "prior to transferring payment rights", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/a", some 6⟩, [⟨.procedure, "transferee", "file petition in payee's county of residence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/b", some 7⟩, [⟨.procedure, "transferee", "file in approving court or responsible administrative authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 8⟩, [⟨.duty, "transferee", "send notice of proposed transfer to interested parties", [], [], "at least 20 days before hearing", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3/a", some 9⟩, [⟨.procedure, "transferee", "send notice to payee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3/b", some 10⟩, [⟨.procedure, "transferee", "send notice to irrevocably designated annuity beneficiary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3/c", some 11⟩, [⟨.procedure, "transferee", "send notice to annuity issuer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3/d", some 12⟩, [⟨.procedure, "transferee", "send notice to obligor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3/e", some 13⟩, [⟨.procedure, "transferee", "send notice to party with continuing rights or obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4", some 14⟩, [], true⟩,
    ⟨⟨x27, "4/a", some 15⟩, [⟨.procedure, "transferee", "include copy of petition in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4/b", some 16⟩, [⟨.procedure, "transferee", "include copy of transfer agreement in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4/c", some 17⟩, [⟨.procedure, "transferee", "include copy of ORS 33.860 disclosure statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4/d", some 18⟩, [⟨.procedure, "transferee", "include list and ages of legal dependents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4/e", some 19⟩, [⟨.procedure, "transferee", "notify recipient of right to respond or participate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4/f", some 20⟩, [⟨.procedure, "transferee", "notify recipient of hearing time and place", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4/g", some 21⟩, [⟨.procedure, "transferee", "notify manner and time for written responses", [], [], "at least 15 days after service", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s33_857 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [], true⟩,
    ⟨⟨x28, "1/a", some 1⟩, [⟨.procedure, "transferee", "include payee name, age, and county in petition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/b", some 2⟩, [⟨.procedure, "transferee", "describe financial terms of proposed transfer in petition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/c", some 3⟩, [⟨.procedure, "transferee", "accompany petition with copy of transfer agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/d", some 4⟩, [⟨.procedure, "transferee", "accompany petition with signed disclosure statement acknowledgement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/e", some 5⟩, [⟨.procedure, "transferee", "describe reasons payee seeks to transfer rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/f", some 6⟩, [], true⟩,
    ⟨⟨x28, "1/f/A", some 7⟩, [⟨.procedure, "payee", "declare whether dependent on payments for living or medical", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/f/B", some 8⟩, [⟨.procedure, "payee", "declare personal injury sustained and work limitations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/f/C", some 9⟩, [], true⟩,
    ⟨⟨x28, "1/f/C/i", some 10⟩, [⟨.procedure, "payee", "summarize prior transfers to transferee within five years", [], [], "", "5 years", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/f/C/ii", some 11⟩, [⟨.procedure, "payee", "summarize prior transfers to others within five years", [], [], "", "5 years", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/f/C/iii", some 12⟩, [⟨.procedure, "payee", "summarize prior attempted transfers within one year", [], [], "", "1 year", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/f/D", some 13⟩, [⟨.procedure, "payee", "state child support obligation and arrears status", ["payee has minor children"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/a", some 15⟩, [], true⟩,
    ⟨⟨x28, "2/a/A", some 16⟩, [⟨.duty, "transferee", "provide orders regarding transferee's prior transfers", [], [], "at or before hearing", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/a/B", some 17⟩, [⟨.duty, "transferee", "request and provide orders involving payee and others", [], [], "at or before hearing", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/b", some 18⟩, [⟨.effect, "court or responsible administrative authority", "may approve transfer without prior orders", ["orders unavailable after reasonable requests"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s33_860 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.duty, "transferee", "provide disclosure statement in 14-point type", [], [], "at least 14 days before signing", "14-point type", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1", some 0⟩, [⟨.procedure, "transferee", "disclose amounts and due dates of payments transferred", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.procedure, "transferee", "disclose aggregate amount of payments transferred", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 2⟩, [⟨.procedure, "transferee", "disclose discounted present value and federal rate used", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 3⟩, [⟨.procedure, "transferee", "disclose amount payable to payee before expense deductions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "5", some 4⟩, [⟨.procedure, "transferee", "disclose itemized transfer expenses and estimated attorney fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "5/a", some 5⟩, [⟨.definition, "transfer expenses", "transfer fees and costs paid or deducted", [], [], "", "", "ORS 33.860(5)", [], ""⟩], true⟩,
    ⟨⟨x29, "5/b", some 6⟩, [⟨.exemption, "transfer expenses", "preexisting payee obligations payable from proceeds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "6", some 7⟩, [⟨.procedure, "transferee", "disclose net amount payable after transfer expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "7", some 8⟩, [⟨.procedure, "transferee", "disclose penalty or liquidated damages amounts for breach", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "8", some 9⟩, [⟨.procedure, "transferee", "state payee right to cancel before approval", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "9", some 10⟩, [⟨.procedure, "transferee", "state payee entitlement and advice to seek independent counsel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "10", some 11⟩, [⟨.procedure, "transferee", "state transfer financial considerations and alternatives caution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "11", some 12⟩, [⟨.procedure, "transferee", "state transferee attorney does not represent payee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "12", some 13⟩, [⟨.procedure, "transferee", "state court may require independent advice paid from proceeds", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s33_862 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.power, "court or responsible administrative authority", "ask payee for testimony and evidence at hearing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1", some 0⟩, [⟨.procedure, "court or responsible administrative authority", "inquire regarding marital status and spouse name", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.procedure, "court or responsible administrative authority", "inquire regarding names, ages, residences of dependents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 2⟩, [⟨.procedure, "court or responsible administrative authority", "inquire regarding amounts and sources of monthly income", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4", some 3⟩, [⟨.procedure, "court or responsible administrative authority", "inquire regarding child support obligations and payees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "5", some 4⟩, [⟨.procedure, "court or responsible administrative authority", "inquire whether payee depends on payments for living", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s33_865 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.effect, "transfer of payment rights", "ineffective without filed petition and approval findings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/a", some 1⟩, [⟨.procedure, "court or responsible administrative authority", "find transfer is in payee best interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/b", some 2⟩, [⟨.procedure, "court or responsible administrative authority", "find independent advice advised and received or waived", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/c", some 3⟩, [⟨.procedure, "court or responsible administrative authority", "find transfer does not contravene law or order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/d", some 4⟩, [⟨.procedure, "court or responsible administrative authority", "find payee understands agreement, disclosures, and terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/e", some 5⟩, [⟨.procedure, "court or responsible administrative authority", "find payee understands cancellation right and elected against", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/f", some 6⟩, [⟨.procedure, "court or responsible administrative authority", "find payee confirmed desire for approval at hearing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 7⟩, [⟨.power, "court or responsible administrative authority", "consider relevant information in determining approval", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/a", some 8⟩, [⟨.procedure, "court or responsible administrative authority", "consider payee preference and maturity level", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/b", some 9⟩, [⟨.procedure, "court or responsible administrative authority", "consider purpose and intended use of proceeds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/c", some 10⟩, [⟨.procedure, "court or responsible administrative authority", "consider payee financial situation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/d", some 11⟩, [⟨.procedure, "court or responsible administrative authority", "consider payee dependency on payments for necessities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/e", some 12⟩, [⟨.procedure, "court or responsible administrative authority", "consider whether payee is employed or employable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/f", some 13⟩, [⟨.procedure, "court or responsible administrative authority", "consider agreement terms, transaction size, and alternatives", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/g", some 14⟩, [⟨.procedure, "court or responsible administrative authority", "consider change in personal or financial circumstances", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/h", some 15⟩, [⟨.procedure, "court or responsible administrative authority", "consider alternative income sufficient for dependent support", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/i", some 16⟩, [⟨.procedure, "court or responsible administrative authority", "consider fairness of transfer terms, expenses, and costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/j", some 17⟩, [⟨.procedure, "court or responsible administrative authority", "consider payee previous transfers or attempts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/k", some 18⟩, [⟨.procedure, "court or responsible administrative authority", "consider hardship if transfer is not approved", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/L", some 19⟩, [⟨.procedure, "court or responsible administrative authority", "consider whether payee received independent professional advice", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s33_870 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [], true⟩,
    ⟨⟨x32, "1", some 0⟩, [⟨.effect, "obligor and annuity issuer", "discharged from liability for transferred payments", [], ["as to transferee"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [], true⟩,
    ⟨⟨x32, "2/a", some 2⟩, [⟨.duty, "transferee", "pay taxes incurred from transfer contravening settlement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2/b", some 3⟩, [⟨.duty, "transferee", "pay liabilities and costs arising from compliance or noncompliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3", some 4⟩, [⟨.exemption, "annuity issuer or obligor", "need not divide periodic payments among parties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "4", some 5⟩, [⟨.duty, "payee", "comply with ORS 33.850 to 33.875 for further transfers", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s33_875 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [⟨.prohibition, "payee", "waive provisions of ORS 33.850 to 33.875", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [⟨.duty, "parties to transfer agreement", "specify disputes determined under Oregon law", ["payee resides in Oregon", "on or after Jan 1 2006"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "transfer agreement", "authorize confession of judgment against payee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 2⟩, [⟨.prohibition, "transferee", "transfer life contingent payments without confirmed survival procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3/a", some 3⟩, [⟨.procedure, "transferee", "maintain procedures periodically confirming payee survival", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3/b", some 4⟩, [⟨.procedure, "transferee", "maintain procedures giving prompt written notice of death", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4", some 5⟩, [⟨.exemption, "payee", "incur no penalty or liability for unfulfilled conditions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "5", some 6⟩, [⟨.effect, "ORS 33.850 to 33.875", "does not authorize unlawful transfer or imply validity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "6", some 7⟩, [⟨.duty, "transferee", "bear sole responsibility for statutory compliance", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "obligor and annuity issuer", "bear no liability for transferee noncompliance", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def all : List Coverage := [c_s33_015, c_s33_025, c_s33_035, c_s33_045, c_s33_055, c_s33_065, c_s33_075, c_s33_085, c_s33_096, c_s33_105, c_s33_115, c_s33_125, c_s33_135, c_s33_145, c_s33_155, c_s33_410, c_s33_420, c_s33_430, c_s33_440, c_s33_460, c_s33_510, c_s33_520, c_s33_530, c_s33_610, c_s33_710, c_s33_720, c_s33_850, c_s33_855, c_s33_857, c_s33_860, c_s33_862, c_s33_865, c_s33_870, c_s33_875]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s33_015, c_s33_025, c_s33_035, c_s33_045, c_s33_055, c_s33_065, c_s33_075, c_s33_085, c_s33_096, c_s33_105, c_s33_115, c_s33_125, c_s33_135, c_s33_145, c_s33_155, c_s33_410, c_s33_420, c_s33_430, c_s33_440, c_s33_460, c_s33_510, c_s33_520, c_s33_530, c_s33_610, c_s33_710, c_s33_720, c_s33_850, c_s33_855, c_s33_857, c_s33_860, c_s33_862, c_s33_865, c_s33_870, c_s33_875].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T33.N0
