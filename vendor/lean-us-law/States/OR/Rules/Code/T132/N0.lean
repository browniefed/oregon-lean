import UsLaw.Kernel.Norm
import States.OR.Code.T132.S0

namespace States.OR.Rules.Code.T132.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T132.«s132.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T132.«s132.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T132.«s132.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T132.«s132.050»
noncomputable abbrev x4 : Sec := States.OR.Code.T132.«s132.060»
noncomputable abbrev x5 : Sec := States.OR.Code.T132.«s132.070»
noncomputable abbrev x6 : Sec := States.OR.Code.T132.«s132.090»
noncomputable abbrev x7 : Sec := States.OR.Code.T132.«s132.100»
noncomputable abbrev x8 : Sec := States.OR.Code.T132.«s132.110»
noncomputable abbrev x9 : Sec := States.OR.Code.T132.«s132.120»
noncomputable abbrev x10 : Sec := States.OR.Code.T132.«s132.210»
noncomputable abbrev x11 : Sec := States.OR.Code.T132.«s132.220»
noncomputable abbrev x12 : Sec := States.OR.Code.T132.«s132.250»
noncomputable abbrev x13 : Sec := States.OR.Code.T132.«s132.260»
noncomputable abbrev x14 : Sec := States.OR.Code.T132.«s132.270»
noncomputable abbrev x15 : Sec := States.OR.Code.T132.«s132.310»
noncomputable abbrev x16 : Sec := States.OR.Code.T132.«s132.320»
noncomputable abbrev x17 : Sec := States.OR.Code.T132.«s132.330»
noncomputable abbrev x18 : Sec := States.OR.Code.T132.«s132.340»
noncomputable abbrev x19 : Sec := States.OR.Code.T132.«s132.350»
noncomputable abbrev x20 : Sec := States.OR.Code.T132.«s132.360»
noncomputable abbrev x21 : Sec := States.OR.Code.T132.«s132.370»
noncomputable abbrev x22 : Sec := States.OR.Code.T132.«s132.380»
noncomputable abbrev x23 : Sec := States.OR.Code.T132.«s132.390»
noncomputable abbrev x24 : Sec := States.OR.Code.T132.«s132.400»
noncomputable abbrev x25 : Sec := States.OR.Code.T132.«s132.410»
noncomputable abbrev x26 : Sec := States.OR.Code.T132.«s132.420»
noncomputable abbrev x27 : Sec := States.OR.Code.T132.«s132.430»
noncomputable abbrev x28 : Sec := States.OR.Code.T132.«s132.440»
noncomputable abbrev x29 : Sec := States.OR.Code.T132.«s132.510»
noncomputable abbrev x30 : Sec := States.OR.Code.T132.«s132.540»
noncomputable abbrev x31 : Sec := States.OR.Code.T132.«s132.550»
noncomputable abbrev x32 : Sec := States.OR.Code.T132.«s132.557»
noncomputable abbrev x33 : Sec := States.OR.Code.T132.«s132.560»
noncomputable abbrev x34 : Sec := States.OR.Code.T132.«s132.580»
noncomputable abbrev x35 : Sec := States.OR.Code.T132.«s132.586»
noncomputable abbrev x36 : Sec := States.OR.Code.T132.«s132.990»

noncomputable def c_s132_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.definition, "grand jury", "body of seven qualified sworn circuit court jurors", [], [], "", "7 persons", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s132_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.duty, "clerk of court", "draw seven juror names at random", [], [], "", "7 jurors", "", [], ""⟩,
        ⟨.effect, "seven chosen persons", "constitute the grand jury", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.power, "court", "order selection of additional grand juries", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.effect, "grand jury law", "applies equally to additional grand juries", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "grand jury duties", "performance by one grand jury is sufficient", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 3⟩, [⟨.effect, "inquiry or investigation", "void unless conducted entirely by same jury", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s132_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.prohibition, "any person", "challenge grand jury panel or individual juror", [], [], "", "", "", [], ""⟩,
        ⟨.power, "judge or clerk of court", "excuse drawn juror before swearing", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s132_050 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.duty, "court", "appoint grand jury foreman and alternate foreman", [], [], "", "", "", [], ""⟩,
        ⟨.power, "alternate foreman", "exercise foreman duties in foreman's absence", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s132_060 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "court", "administer grand jury oath before duties commence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.procedure, "court", "insert county name; allow affirmation under perjury", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s132_070 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.duty, "court", "charge grand jury upon formation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s132_090 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.prohibition, "unauthorized person", "be present during grand jury sittings", [], ["subsections 2 and 3", "specified statutes"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.power, "circuit judge", "appoint companion for minor or disabled witness", ["motion filed by district attorney"], [], "", "", "", [], ""⟩,
        ⟨.power, "circuit judge", "appoint attendant or nurse for witness examination", ["district attorney shows necessity"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.power, "district attorney", "designate certified interpreter for grand jury witness", [], [], "", "", "", [], ""⟩,
        ⟨.power, "district attorney", "designate qualified interpreter", ["court determines certified interpreter unavailable"], [], "", "", "", [], ""⟩,
        ⟨.right, "designated interpreter", "attend grand jury sittings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [⟨.prohibition, "non-members of grand jury", "be present during deliberations or voting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 4⟩, [⟨.definition, "intellectual disability", "has meaning given in ORS 427.005", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5/a", some 5⟩, [⟨.procedure, "district attorney", "show intellectual disability by documentary evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5/b", some 6⟩, [⟨.procedure, "district attorney", "show intellectual disability by qualified person affidavit", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s132_100 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.duty, "foreman or grand juror", "administer oath to grand jury witness", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s132_110 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], true⟩,
    ⟨⟨x8, "1", some 0⟩, [], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [⟨.power, "court", "discharge grand juror who is sick, absent, nonappearing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.power, "court", "discharge grand juror related to accused within third degree", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/c", some 3⟩, [⟨.power, "court", "discharge grand juror unable to continue duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 4⟩, [⟨.power, "court", "order replacement juror drawn at random and sworn", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 5⟩, [⟨.power, "court", "allow at least five jurors to proceed", ["good cause shown"], [], "", "at least 5 jurors", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s132_120 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.duty, "court", "discharge grand jury upon term completion", [], [], "", "", "", [], ""⟩,
        ⟨.power, "judge", "continue grand jury in session by entered order", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s132_210 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.exemption, "grand juror", "immune from questioning regarding official words or votes", [], ["perjury or false swearing testimony"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s132_220 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [], true⟩,
    ⟨⟨x11, "1", some 0⟩, [⟨.power, "court", "require grand juror to disclose witness testimony", [], [], "", "", "to ascertain consistency with court testimony", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.power, "court", "require grand juror to disclose witness testimony", [], [], "", "", "upon perjury or false swearing charge", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s132_250 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1/a", some 1⟩, [⟨.duty, "county district attorney", "ensure grand jury proceedings are recorded", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [⟨.duty, "Chief Justice of Supreme Court", "designate suitable audio electronic recording devices", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Chief Justice of Supreme Court", "establish recording policies and procedures by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/c", some 3⟩, [⟨.duty, "district attorney", "use Judicial Department recording devices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/a", some 5⟩, [⟨.duty, "district attorney", "delegate recording to grand juror and provide instruction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/b", some 6⟩, [⟨.power, "court", "appoint shorthand reporter to attend and record", ["request of prosecuting attorney"], [], "", "", "", [], ""⟩,
        ⟨.duty, "prosecuting attorney", "pay for shorthand reporter's services", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "shorthand reporter", "be sworn to report proceedings and keep secrecy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/c", some 7⟩, [⟨.exemption, "recording grand juror or reporter", "immune from subpoena regarding proceedings", [], ["prior court order"], "", "", "", [], ""⟩,
        ⟨.prohibition, "recording grand juror or reporter", "disclose grand jury proceedings information", [], ["prior court order"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/a", some 9⟩, [⟨.effect, "recording device failure", "does not affect validity of prosecution or indictment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/b", some 10⟩, [⟨.effect, "grand juror recording failure", "does not affect validity of prosecution or indictment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/c", some 11⟩, [⟨.effect, "shorthand reporter recording failure", "does not affect validity of prosecution or indictment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 12⟩, [⟨.exemption, "ORS 132.440 proceedings", "exempt from recording requirements under section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 5, some 6, some 7, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s132_260 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "recording grand juror or reporter", "record all testimony given before grand jury", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/a", some 1⟩, [⟨.duty, "recording grand juror or reporter", "include case name and number in recording", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b", some 2⟩, [⟨.duty, "recording grand juror or reporter", "include name of each witness in recording", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/c", some 3⟩, [⟨.duty, "recording grand juror or reporter", "include each question and response in recording", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 4⟩, [], true⟩,
    ⟨⟨x13, "2/a", some 5⟩, [⟨.prohibition, "grand juror or shorthand reporter", "record grand jury deliberations or voting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b", some 6⟩, [⟨.prohibition, "grand juror or shorthand reporter", "record presentment under ORS 132.370", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/c", some 7⟩, [⟨.prohibition, "grand juror or shorthand reporter", "record statements by grand juror witness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/d", some 8⟩, [⟨.prohibition, "grand juror or shorthand reporter", "record procedure for records subpoenaed under 136.583", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 9⟩, [⟨.duty, "district attorney", "maintain grand jury audio recordings or reports", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s132_270 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.effect, "recordings, notes, or reports", "confidential and release restricted", [], ["as described in this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [], true⟩,
    ⟨⟨x14, "2/a", some 2⟩, [⟨.permission, "prosecuting attorney", "access grand jury recording, notes, or report", ["indictment indorsed a true bill"], [], "at any time", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/b", some 3⟩, [⟨.duty, "prosecuting attorney", "determine whether to seek protective order", ["defendant arraigned and represented"], [], "expedited", "", "", [], ""⟩,
        ⟨.procedure, "prosecuting attorney", "file certification and provide copy to defense", ["deciding not to seek protective order"], [], "within 10 days of arraignment", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/b/A", some 4⟩, [⟨.duty, "prosecuting attorney", "provide copy to defense attorney", ["no protective order motion filed"], [], "after 10 days from arraignment", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/b/B", some 5⟩, [⟨.duty, "prosecuting attorney", "provide copy in accordance with court ruling", ["protective order motion filed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/c", some 6⟩, [⟨.prohibition, "prosecuting attorney and defense attorney", "copy, disseminate, or republish recording or transcript", [], ["good cause", "agent for case preparation"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/c/A", some 7⟩, [⟨.prohibition, "defense attorney", "disclose victim, witness, or grand juror identifiers", [], ["court orders otherwise for good cause"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/c/B", some 8⟩, [⟨.prohibition, "defense attorney", "disclose portions containing personal identifiers", [], ["court orders otherwise for good cause"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/d", some 9⟩, [⟨.prohibition, "defense attorney", "provide copy of recording or transcript to defendant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/e", some 10⟩, [⟨.right, "unrepresented defendant", "request by motion access to review recording", ["defendant arraigned"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "defendant", "provide copy of motion to prosecuting attorney", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "prosecuting attorney", "request hearing on motion", [], [], "within 10 days of copy", "", "", [], ""⟩,
        ⟨.duty, "court", "appoint counsel for limited purpose of review", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "set reasonable conditions on review", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/a", some 12⟩, [], true⟩,
    ⟨⟨x14, "3/a/A", some 13⟩, [⟨.right, "public servant or prosecuting attorney", "move to release grand jury transcript", ["public servant conduct", "not true bill"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "public servant or prosecuting attorney", "serve copy of motion on opposing party", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "weigh public interest against grand jury secrecy", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "set reasonable conditions on transcript disclosure", ["ordering disclosure"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/a/B", some 14⟩, [⟨.right, "member of the public", "move for production and release of transcript", ["public servant conduct", "not true bill"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "member of the public", "serve motion on prosecutor and servant", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "moving person", "pay cost of producing transcript", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "order for production and release", "conditioned on receipt of payment", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "weigh public interest against grand jury secrecy", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "set reasonable conditions on transcript disclosure", ["ordering disclosure"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/b", some 15⟩, [], true⟩,
    ⟨⟨x14, "3/b/A", some 16⟩, [⟨.prohibition, "court or releasing party", "release personal identifiers of victim or witness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/b/B", some 17⟩, [⟨.prohibition, "court or releasing party", "release name or identifiers of grand juror", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4/a", some 19⟩, [], true⟩,
    ⟨⟨x14, "4/a/A", some 20⟩, [⟨.permission, "prosecuting attorney", "move for protective order", [], ["certification filed under subsection (2)(b)"], "within 10 days after arraignment", "", "", [], ""⟩,
        ⟨.duty, "prosecuting attorney", "inform victim of ability to seek order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4/a/B", some 21⟩, [⟨.permission, "prosecuting attorney", "move for protective order", [], [], "within 10 days of receiving motion", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4/a/C", some 22⟩, [⟨.permission, "prosecutor or public servant", "move for protective order", [], [], "within 10 days of receiving motion", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4/b", some 23⟩, [⟨.procedure, "moving party", "specifically describe portions to be redacted", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4/c", some 24⟩, [⟨.power, "court", "deny, restrict, or defer access by order", ["finding substantial and compelling circumstances"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4/c/A", some 25⟩, [⟨.other, "court", "consider protecting witnesses and others from harm", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4/c/B", some 26⟩, [⟨.other, "court", "consider maintaining secrecy regarding informants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4/c/C", some 27⟩, [⟨.other, "court", "consider confidential information and privileges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4/c/D", some 28⟩, [⟨.other, "court", "consider any other relevant considerations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4/d", some 29⟩, [⟨.power, "court", "permit evidence by written statement or orally", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5/a", some 31⟩, [⟨.prohibition, "custodian", "disclose or release recording, notes, or report", ["no true bill or not true bill"], ["paragraph (b)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5/b", some 32⟩, [⟨.duty, "prosecuting attorney", "notify charged person of earlier proceedings", ["subsequent true bill for same episode"], [], "", "", "", [], ""⟩,
        ⟨.right, "charged person", "obtain recording from earlier grand jury proceedings", [], [], "after arraignment on indictment", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5/c", some 33⟩, [⟨.definition, "criminal episode", "meaning given in ORS 131.505", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "6", some 34⟩, [⟨.power, "district attorney of each county", "establish fee for providing grand jury recording", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "7", some 35⟩, [], true⟩,
    ⟨⟨x14, "7/a", some 36⟩, [⟨.prohibition, "any person", "use grand jury record as subsequent evidence", [], ["permitted under enumerated evidence rules"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "7/b", some 37⟩, [⟨.prohibition, "any person", "challenge indictment indorsement using grand jury record", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "7/c", some 38⟩, [⟨.permission, "any person", "use record in perjury or false swearing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "7/d", some 39⟩, [⟨.permission, "any person", "use record in contempt of court proceeding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "7/e", some 40⟩, [⟨.permission, "any person", "submit record as evidence in protective hearing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "8", some 41⟩, [⟨.effect, "release under this section", "does not affect statutory discovery obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "9", some 42⟩, [], true⟩,
    ⟨⟨x14, "9/a", some 43⟩, [], true⟩,
    ⟨⟨x14, "9/a/A", some 44⟩, [⟨.definition, "personal identifiers", "specified personal information of witness or juror", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "9/a/B", some 45⟩, [⟨.definition, "personal identifiers", "specified personal information of victim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "9/b", some 46⟩, [⟨.definition, "social media", "meaning given that term in ORS 659A.330", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 12, some 13, some 14, some 15, some 16, some 17, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46]⟩

noncomputable def c_s132_310 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.duty, "grand jury", "retire into private room", [], [], "", "", "", [], ""⟩,
        ⟨.power, "grand jury", "inquire into crimes and present to court", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s132_320 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "grand jury", "receive only evidence admissible at trial", [], ["subsections (2) to (13)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.duty, "grand jury", "receive certified expert report in evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [⟨.duty, "grand jury", "receive witness affidavit authorized by presiding judge", ["witness unable to appear", "good cause"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "party", "authenticate out-of-state affidavit under ORS chapter 194", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 3⟩, [⟨.permission, "grand jury", "receive peace officer affidavit regarding ORS 811.182", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 4⟩, [⟨.permission, "grand jury", "receive testimony by simultaneous television transmission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "6", some 5⟩, [⟨.permission, "grand jury", "receive court employee affidavit of failure to appear", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "7/a", some 7⟩, [⟨.permission, "grand jury", "receive investigating peace officer's report through testimony", [], ["suspect statement", "inadmissible hearsay"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "7/b", some 8⟩, [⟨.duty, "prosecutor or witness", "notify grand jurors evidence submitted by report", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "officer compiling report", "present sworn testimony by telephone", ["undue hardship on officer or agency"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "8", some 9⟩, [⟨.permission, "grand jury", "receive certified sex offender forms and affidavit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "9", some 10⟩, [⟨.duty, "grand jury", "weigh all submitted evidence", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "grand jury", "order reach-explain evidence produced", [], [], "", "", "", [], ""⟩,
        ⟨.power, "grand jury", "require district attorney to issue witness process", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "10", some 11⟩, [], true⟩,
    ⟨⟨x16, "10/a", some 12⟩, [⟨.permission, "grand jury", "receive peace officer affidavit regarding driving", ["investigating driving under influence charge"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "10/b", some 13⟩, [⟨.permission, "grand jury", "receive affidavit regarding test refusal or submission", ["investigating driving under influence charge"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "10/c", some 14⟩, [⟨.permission, "grand jury", "receive affidavit regarding test administration and results", ["investigating driving under influence charge"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "10/d", some 15⟩, [⟨.permission, "grand jury", "receive affidavit regarding observed impairment", ["investigating driving under influence charge"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "11/a", some 17⟩, [⟨.permission, "grand jury", "receive financial institution representative's affidavit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "11/b", some 18⟩, [⟨.definition, "financial institution", "financial institution, credit card issuer, or comparable entity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "12/a", some 20⟩, [⟨.right, "represented defendant arraigned on felony", "appear before grand jury as witness", ["prior written notice served by counsel"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "defense attorney", "include contact electronic mail address in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "12/b", some 21⟩, [⟨.exemption, "district attorney", "no duty to inform defendant of proceedings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "12/c", some 22⟩, [⟨.duty, "district attorney", "provide appearance details in writing to defense", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "district attorney", "reasonably accommodate defendant and counsel schedules", [], ["preliminary hearing delay beyond ORS 135.070(2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "12/d", some 23⟩, [⟨.power, "court", "extend preliminary hearing time limit", [], [], "", "maximum 5 judicial days; or stipulation", "", [], ""⟩,
        ⟨.effect, "ORS 135.230 to 135.290", "continue to apply regarding defendant custody status", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "13", some 24⟩, [], true⟩,
    ⟨⟨x16, "13/a", some 25⟩, [⟨.permission, "grand jury", "receive peace officer testimony of disabled person", ["proceedings recorded under 132.250 and 132.260"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "13/b", some 26⟩, [⟨.permission, "grand jury", "receive officer testimony of minor victim's statement", ["proceedings recorded under 132.250 and 132.260"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 17, some 18, some 20, some 21, some 22, some 23, some 24, some 25, some 26]⟩

noncomputable def c_s132_330 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.power, "district attorney", "submit indictment to grand jury", ["belief that triable crime was committed"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s132_340 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.duty, "district attorney", "prepare indictments or presentments; attend sittings", ["required by grand jury"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s132_350 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.duty, "grand juror", "disclose known triable crime to fellow jurors", [], [], "", "", "", [], ""⟩,
        ⟨.power, "grand jury", "investigate crime disclosed by juror", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.prohibition, "grand jury", "find indictment or presentment on juror statement", [], ["juror sworn and examined as witness"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.prohibition, "testifying grand juror", "vote on indictment or attend deliberations", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s132_360 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.power, "grand jury", "indict or present facts for instruction", [], [], "", "concurrence of at least 5 jurors", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s132_370 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.power, "grand jury", "make presentment of facts for instructions", ["doubt whether facts constitute punishable crime"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.prohibition, "grand jury", "find or make presentment to court", [], ["provided in subsection (1)"], "", "", "", [], ""⟩,
        ⟨.duty, "court", "give proper and necessary instructions on law", ["presentment found and presented"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.procedure, "foreman", "make presentment in presence of grand jury", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "court or clerk", "file or preserve presentment beyond sitting", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s132_380 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.power, "grand jury", "indict person believed guilty of crime", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s132_390 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.power, "grand jury", "find indictment", ["unexplained evidence would warrant trial conviction"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s132_400 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.procedure, "grand jury foreman", "indorse indictment a true bill and sign", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s132_410 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.duty, "clerk of court", "file indictment as public record", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "unauthorized person", "inspect confidential indictment or related process", [], [], "until after arrest of defendant", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s132_420 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.prohibition, "any person", "disclose indictment facts while not publicly inspectable", [], ["district attorney or officer effecting arrest"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s132_430 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.procedure, "grand jury foreman", "indorse not a true bill on indictment", ["person held to answer", "indictment not true bill"], [], "", "", "", [], ""⟩,
        ⟨.duty, "grand jury foreman", "file signed indorsement with clerk of court", ["person held to answer", "indictment not true bill"], [], "", "", "", [], ""⟩,
        ⟨.duty, "grand jury", "destroy indictment not found true bill", ["person not held to answer"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.effect, "filing indorsement with clerk", "dismisses the criminal charge", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "grand jury", "resubmit or inquire of dismissed charge", [], ["court orders resubmission"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s132_440 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.duty, "grand jury", "inquire into county correctional and youth facilities", [], [], "at least once yearly", "", "in the county", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.right, "grand jury", "free access to facilities and county records", [], [], "at all reasonable times", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 2⟩, [⟨.prohibition, "grand jury", "issue report other than authorized report", [], ["indictments", "presentments", "inquiry report under section"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s132_510 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.effect, "criminal procedure statutes", "prescribe forms and sufficiency of pleadings", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s132_540 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [], true⟩,
    ⟨⟨x30, "1/a", some 1⟩, [⟨.effect, "indictment", "sufficient if defendant named or described fictitious", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/b", some 2⟩, [⟨.effect, "indictment", "sufficient if crime within court's jurisdiction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/c", some 3⟩, [⟨.effect, "indictment", "sufficient if crime committed timely before finding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 4⟩, [⟨.prohibition, "prosecution", "allege previous convictions for enhanced penalties", [], ["ORS 136.765(1)", "subsection (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 5⟩, [⟨.duty, "prosecution", "allege previous conviction", ["conviction is material element of offense"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4", some 6⟩, [⟨.permission, "prosecution", "use statutory words or synonymous words", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "5/a", some 8⟩, [⟨.permission, "prosecution", "use pseudonym, initials or signifier for victim", ["conditions in 5/a/A to 5/a/C met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "5/a/A", some 9⟩, [⟨.other, "prosecution", "sex crime alleged against victim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "5/a/B", some 10⟩, [⟨.duty, "prosecution", "file separate document with victim's real name", [], [], "at same time indictment filed", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "5/a/C", some 11⟩, [⟨.duty, "prosecution", "provide copy of document to defense", [], [], "at arraignment on indictment", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "5/b", some 12⟩, [⟨.permission, "defense attorney", "orally inform defendant of victim's name", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "defense attorney", "provide copy of document to defendant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "5/c", some 13⟩, [⟨.duty, "district attorney", "provide copy of document to unrepresented defendant", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "order defendant not to copy or provide", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "5/d", some 14⟩, [⟨.effect, "victim identification document", "confidential to non-parties", [], ["court orders", "final judgment entered"], "", "", "", [], ""⟩,
        ⟨.power, "court", "order document not confidential", ["finding of good cause"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s132_550 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [], true⟩,
    ⟨⟨x31, "1", some 0⟩, [⟨.duty, "grand jury", "state name of circuit court in indictment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.duty, "grand jury", "state title of the action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 2⟩, [⟨.duty, "grand jury", "state accusation of designated offense", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "4", some 3⟩, [⟨.duty, "grand jury", "state separate accusation for each offense charged", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "5", some 4⟩, [⟨.duty, "grand jury", "state designated county where committed in count", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "6", some 5⟩, [⟨.duty, "grand jury", "state designated date or period in count", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "7", some 6⟩, [⟨.duty, "grand jury", "state acts in ordinary and concise language", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "8", some 7⟩, [⟨.duty, "grand jury", "state dates of all grand jury proceedings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "9", some 8⟩, [⟨.duty, "grand jury", "include signatures of foreman and district attorney", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "10", some 9⟩, [⟨.duty, "grand jury", "include date indictment filed with clerk", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s132_557 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.duty, "state", "plead subcategory facts specially in indictment", ["crime includes Criminal Justice Commission subcategories"], [], "", "", "", [], ""⟩,
        ⟨.duty, "state", "plead elements and subcategory facts together", [], [], "", "", "in a single count", [], ""⟩,
        ⟨.permission, "state", "plead alternative theories", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [⟨.duty, "state", "prove each subcategory fact beyond reasonable doubt", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "jury", "return special verdict on subcategory fact", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s132_560 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [⟨.duty, "charging instrument", "charge one offense in one form only", [], ["paragraphs (a) and (b)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/a", some 1⟩, [⟨.permission, "prosecution", "allege means in alternative", ["offense committable by different means"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/b", some 2⟩, [⟨.permission, "prosecution", "charge two or more offenses together", ["same person", "conditions A, B, or C met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/b/A", some 3⟩, [], true⟩,
    ⟨⟨x33, "1/b/B", some 4⟩, [], true⟩,
    ⟨⟨x33, "1/b/C", some 5⟩, [], true⟩,
    ⟨⟨x33, "2", some 6⟩, [⟨.power, "court", "consolidate charging instruments", ["circumstances in subsection (1)(b)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 7⟩, [⟨.power, "court", "order election, separate trials or relief", ["motion showing substantial prejudice"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4", some 10⟩, [⟨.definition, "charging instrument", "written instrument sufficient to charge an offense", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 10]⟩

noncomputable def c_s132_580 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.duty, "prosecution", "insert or indorse witness names before filing", [], ["subsection (2)"], "", "", "", [], ""⟩,
        ⟨.duty, "prosecution", "show manner witness gave testimony or report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/a", some 2⟩, [⟨.permission, "prosecution", "use pseudonym, initials or signifier for witness", ["conditions 2/a/A to 2/a/C met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/a/A", some 3⟩, [⟨.other, "witness", "witness is victim of alleged sex crime", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/a/B", some 4⟩, [⟨.duty, "prosecution", "file separate document identifying witness", [], [], "when indictment is filed", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/a/C", some 5⟩, [⟨.duty, "prosecution", "provide copy to defense", [], [], "at arraignment", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/b", some 6⟩, [⟨.permission, "defense attorney", "orally inform defendant of witness's name", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "defense attorney", "provide copy of document to defendant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/c", some 7⟩, [⟨.duty, "district attorney", "provide document copy to unrepresented defendant", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "order defendant not to copy or provide", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/d", some 8⟩, [⟨.effect, "witness identification document", "confidential to non-parties", [], ["court orders", "final judgment entered"], "", "", "", [], ""⟩,
        ⟨.power, "court", "order document not confidential", ["finding of good cause"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 9⟩, [⟨.prohibition, "unindorsed witness", "testify at trial without defendant's consent", [], ["court finds paragraphs (a)-(c)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3/a", some 10⟩, [⟨.other, "prosecution", "omission was by inadvertence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3/b", some 11⟩, [⟨.other, "prosecution", "witness name furnished at least 10 days", [], [], "at least 10 days before trial", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3/c", some 12⟩, [⟨.other, "defendant", "defendant will not be prejudiced by omission", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s132_586 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.definition, "domestic violence", "meaning given in ORS 135.230", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [⟨.permission, "prosecution", "plead and prove domestic violence as element", ["crime involves domestic violence"], [], "", "", "", [], ""⟩,
        ⟨.permission, "prosecution", "add constituting domestic violence to crime title", ["crime so pleaded"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s132_990 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.penalty, "violator of ORS 132.420 or 132.410", "punishable as contempt", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s132_010, c_s132_020, c_s132_030, c_s132_050, c_s132_060, c_s132_070, c_s132_090, c_s132_100, c_s132_110, c_s132_120, c_s132_210, c_s132_220, c_s132_250, c_s132_260, c_s132_270, c_s132_310, c_s132_320, c_s132_330, c_s132_340, c_s132_350, c_s132_360, c_s132_370, c_s132_380, c_s132_390, c_s132_400, c_s132_410, c_s132_420, c_s132_430, c_s132_440, c_s132_510, c_s132_540, c_s132_550, c_s132_557, c_s132_560, c_s132_580, c_s132_586, c_s132_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s132_010, c_s132_020, c_s132_030, c_s132_050, c_s132_060, c_s132_070, c_s132_090, c_s132_100, c_s132_110, c_s132_120, c_s132_210, c_s132_220, c_s132_250, c_s132_260, c_s132_270, c_s132_310, c_s132_320, c_s132_330, c_s132_340, c_s132_350, c_s132_360, c_s132_370, c_s132_380, c_s132_390, c_s132_400, c_s132_410, c_s132_420, c_s132_430, c_s132_440, c_s132_510, c_s132_540, c_s132_550, c_s132_557, c_s132_560, c_s132_580, c_s132_586, c_s132_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T132.N0
