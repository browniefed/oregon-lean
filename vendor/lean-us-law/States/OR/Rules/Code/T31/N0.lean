import UsLaw.Kernel.Norm
import States.OR.Code.T31.S0

namespace States.OR.Rules.Code.T31.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T31.«s31.150»
noncomputable abbrev x1 : Sec := States.OR.Code.T31.«s31.152»
noncomputable abbrev x2 : Sec := States.OR.Code.T31.«s31.155»
noncomputable abbrev x3 : Sec := States.OR.Code.T31.«s31.180»
noncomputable abbrev x4 : Sec := States.OR.Code.T31.«s31.200»
noncomputable abbrev x5 : Sec := States.OR.Code.T31.«s31.205»
noncomputable abbrev x6 : Sec := States.OR.Code.T31.«s31.210»
noncomputable abbrev x7 : Sec := States.OR.Code.T31.«s31.215»
noncomputable abbrev x8 : Sec := States.OR.Code.T31.«s31.220»
noncomputable abbrev x9 : Sec := States.OR.Code.T31.«s31.225»
noncomputable abbrev x10 : Sec := States.OR.Code.T31.«s31.230»
noncomputable abbrev x11 : Sec := States.OR.Code.T31.«s31.250»
noncomputable abbrev x12 : Sec := States.OR.Code.T31.«s31.260»
noncomputable abbrev x13 : Sec := States.OR.Code.T31.«s31.262»
noncomputable abbrev x14 : Sec := States.OR.Code.T31.«s31.264»
noncomputable abbrev x15 : Sec := States.OR.Code.T31.«s31.266»
noncomputable abbrev x16 : Sec := States.OR.Code.T31.«s31.268»
noncomputable abbrev x17 : Sec := States.OR.Code.T31.«s31.270»
noncomputable abbrev x18 : Sec := States.OR.Code.T31.«s31.272»
noncomputable abbrev x19 : Sec := States.OR.Code.T31.«s31.274»
noncomputable abbrev x20 : Sec := States.OR.Code.T31.«s31.276»
noncomputable abbrev x21 : Sec := States.OR.Code.T31.«s31.278»
noncomputable abbrev x22 : Sec := States.OR.Code.T31.«s31.300»
noncomputable abbrev x23 : Sec := States.OR.Code.T31.«s31.350»
noncomputable abbrev x24 : Sec := States.OR.Code.T31.«s31.360»
noncomputable abbrev x25 : Sec := States.OR.Code.T31.«s31.370»
noncomputable abbrev x26 : Sec := States.OR.Code.T31.«s31.550»
noncomputable abbrev x27 : Sec := States.OR.Code.T31.«s31.555»
noncomputable abbrev x28 : Sec := States.OR.Code.T31.«s31.560»
noncomputable abbrev x29 : Sec := States.OR.Code.T31.«s31.565»
noncomputable abbrev x30 : Sec := States.OR.Code.T31.«s31.580»
noncomputable abbrev x31 : Sec := States.OR.Code.T31.«s31.600»
noncomputable abbrev x32 : Sec := States.OR.Code.T31.«s31.605»
noncomputable abbrev x33 : Sec := States.OR.Code.T31.«s31.610»
noncomputable abbrev x34 : Sec := States.OR.Code.T31.«s31.615»
noncomputable abbrev x35 : Sec := States.OR.Code.T31.«s31.620»
noncomputable abbrev x36 : Sec := States.OR.Code.T31.«s31.700»
noncomputable abbrev x37 : Sec := States.OR.Code.T31.«s31.705»
noncomputable abbrev x38 : Sec := States.OR.Code.T31.«s31.710»
noncomputable abbrev x39 : Sec := States.OR.Code.T31.«s31.715»
noncomputable abbrev x40 : Sec := States.OR.Code.T31.«s31.725»
noncomputable abbrev x41 : Sec := States.OR.Code.T31.«s31.730»
noncomputable abbrev x42 : Sec := States.OR.Code.T31.«s31.735»
noncomputable abbrev x43 : Sec := States.OR.Code.T31.«s31.740»
noncomputable abbrev x44 : Sec := States.OR.Code.T31.«s31.760»
noncomputable abbrev x45 : Sec := States.OR.Code.T31.«s31.770»
noncomputable abbrev x46 : Sec := States.OR.Code.T31.«s31.800»
noncomputable abbrev x47 : Sec := States.OR.Code.T31.«s31.805»
noncomputable abbrev x48 : Sec := States.OR.Code.T31.«s31.810»
noncomputable abbrev x49 : Sec := States.OR.Code.T31.«s31.815»
noncomputable abbrev x50 : Sec := States.OR.Code.T31.«s31.820»
noncomputable abbrev x51 : Sec := States.OR.Code.T31.«s31.825»
noncomputable abbrev x52 : Sec := States.OR.Code.T31.«s31.980»
noncomputable abbrev x53 : Sec := States.OR.Code.T31.«s31.982»

noncomputable def c_s31_150 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.right, "defendant", "make special motion to strike", [], [], "", "", "claims under subsection (2)", [], ""⟩,
        ⟨.duty, "court", "grant special motion to strike", [], ["plaintiff establishes probability of prevailing"], "", "", "", [], ""⟩,
        ⟨.procedure, "court", "treat special motion as motion to dismiss", [], [], "", "", "ORCP 21 A; not ORCP 21 F", [], ""⟩,
        ⟨.duty, "court", "enter dismissal judgment without prejudice", ["granting special motion"], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "enter limited judgment denying motion", ["denying special motion"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [], true⟩,
    ⟨⟨x0, "2/a/A", some 3⟩, [⟨.permission, "defendant", "file special motion against claim", [], [], "", "", "statement in legal proceeding", [], ""⟩], true⟩,
    ⟨⟨x0, "2/a/B", some 4⟩, [⟨.permission, "defendant", "file special motion against claim", [], [], "", "", "statement regarding proceeding issue", [], ""⟩], true⟩,
    ⟨⟨x0, "2/a/C", some 5⟩, [⟨.permission, "defendant", "file special motion against claim", [], [], "", "", "public statement on public issue", [], ""⟩], true⟩,
    ⟨⟨x0, "2/a/D", some 6⟩, [⟨.permission, "defendant", "file special motion against claim", [], [], "", "", "exercise of speech, petition, assembly rights", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b", some 7⟩, [⟨.permission, "defendant", "file special motion against claim", [], [], "", "", "good-faith statement regarding sexual assault", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 8⟩, [⟨.prohibition, "defendant", "make special motion against commercial seller", ["claim arises from commercial sale communication"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 9⟩, [⟨.duty, "defendant", "make prima facie showing", [], [], "", "", "claim arises under subsection (2)", [], ""⟩,
        ⟨.duty, "plaintiff", "establish probability of prevailing by substantial evidence", ["defendant meets initial burden", "u:subsection (5)"], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "deny motion to strike", ["plaintiff establishes probability of prevailing"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 10⟩, [⟨.duty, "plaintiff", "establish probability of prevailing and malice", ["defamation claim under subsection (2)(b)"], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "deny motion to strike", ["plaintiff establishes probability and malice"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 11⟩, [⟨.duty, "court", "consider pleadings and supporting and opposing affidavits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 12⟩, [], true⟩,
    ⟨⟨x0, "7/a", some 13⟩, [⟨.prohibition, "party", "admit probability determination into evidence", [], [], "", "", "later stage of case", [], ""⟩], true⟩,
    ⟨⟨x0, "7/b", some 14⟩, [⟨.effect, "probability determination", "does not affect burden or standard of proof", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s31_152 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.duty, "moving party", "file special motion to strike", [], [], "within 60 days after complaint service", "", "", [], ""⟩,
        ⟨.power, "court", "permit filing of motion at later time", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "court", "hold hearing within 30 days of filing", [], [], "within 30 days after filing; u:court docket conditions require later hearing", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/a", some 2⟩, [⟨.effect, "discovery", "stayed upon filing special motion to strike", [], [], "until entry of judgment", "", "", [], ""⟩,
        ⟨.power, "court", "order specified discovery for good cause", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 3⟩, [⟨.power, "court", "hear motion for attorney fees during stay", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/c", some 4⟩, [⟨.effect, "stay", "does not affect voluntary dismissal or severance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/d", some 5⟩, [], true⟩,
    ⟨⟨x1, "2/d/A", some 6⟩, [⟨.power, "court", "hear unrelated motion for good cause", [], [], "during discovery stay", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/d/B", some 7⟩, [⟨.power, "court", "hear preliminary injunction motion for good cause", [], [], "during discovery stay", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 8⟩, [⟨.right, "prevailing defendant", "reasonable attorney fees and costs", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "award attorney fees to plaintiff", ["motion frivolous or for delay"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/a", some 10⟩, [⟨.right, "moving party", "seek ruling and attorney fees", ["voluntary dismissal without prejudice"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/b", some 11⟩, [⟨.effect, "voluntary dismissal with prejudice", "establishes moving party prevailed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 12⟩, [⟨.right, "moving party", "appeal denial of special motion to strike", [], [], "", "", "ORS 19.205", [], ""⟩], true⟩,
    ⟨⟨x1, "6", some 13⟩, [⟨.purpose, "statute", "provide right to avoid trial; liberal construction", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s31_155 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.exemption, "Attorney General, district attorney, county or city counsel", "provisions of ORS 31.150 and 31.152", ["acting in official capacity"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.effect, "ORS 31.150 and 31.152", "do not affect substantive law", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s31_180 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.effect, "felonious conduct of damaged person", "complete defense in tort action", ["felonious conduct contributed to harm"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.effect, "felonious conduct", "must be substantial factor contributing to harm", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 3⟩, [⟨.duty, "defendant", "prove felonious conduct by preponderance of evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 4⟩, [⟨.effect, "section", "does not affect 42 U.S.C. 1983 action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 5⟩, [⟨.exemption, "section", "defense unavailable for unlawful springgun use", ["plaintiff proves violation by preponderance"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 6⟩, [⟨.exemption, "section", "defense unavailable for unjustifiable physical force", ["force unjustified under ORS 161.195-161.275"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s31_200 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.exemption, "broadcasting station owner, licensee, operator or staff", "liability for third-party defamation", [], ["failure to exercise due care proved"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.exemption, "broadcasting station owner, licensee, operator or staff", "liability for political broadcast defamation", ["broadcast cannot be censored under federal law"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s31_205 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.right, "plaintiff", "recover proven general and special damages", [], ["ORS 31.210", "s:defamation in media"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s31_210 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [⟨.right, "plaintiff", "recover general damages", ["retraction demanded but not published"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [⟨.right, "plaintiff", "recover general damages", ["actual intent to defame proved"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 3⟩, [⟨.permission, "factfinder", "consider correction or retraction in mitigating damages", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s31_215 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "defamed person", "deliver signed written demand for retraction", [], [], "within 20 days after actual knowledge", "", "", [], ""⟩,
        ⟨.procedure, "defamed person", "demand specify false statements and request correction", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "defamed person", "refer to accurate sources in demand", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.procedure, "publisher", "investigate demand within two weeks", [], [], "within two weeks after receipt", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/a", some 2⟩, [⟨.duty, "publisher", "publish retraction in first issue thereafter", [], [], "", "", "printed periodicals", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b", some 3⟩, [⟨.duty, "publisher", "broadcast retraction in first broadcast thereafter", [], [], "", "", "radio or television stations", [], ""⟩], true⟩,
    ⟨⟨x7, "2/c", some 4⟩, [⟨.duty, "publisher", "exhibit retraction in first exhibition thereafter", [], [], "", "", "motion picture theaters", [], ""⟩], true⟩,
    ⟨⟨x7, "2/d", some 5⟩, [⟨.duty, "publisher", "place link to retraction on page immediately", [], [], "", "", "electronic periodicals", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 6⟩, [⟨.procedure, "publisher", "state defamatory statements unsupported and express regret", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 7⟩, [⟨.procedure, "publisher", "publish retraction in substantially conspicuous manner", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s31_220 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.effect, "retraction prior to demand", "same effect as retraction after demand", ["ORS 31.215 (2)-(4) substantially complied with"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s31_225 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.effect, "ORS 31.205 to 31.220", "does not affect publisher defenses or privileges", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s31_230 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.right, "claimant", "bring wrongful civil proceeding claim without special injury", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.exemption, "filing civil action near limitations deadline", "not grounds for wrongful civil proceeding claim", ["dismissed within 120 days of filing"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.procedure, "damages claim for wrongful civil proceeding", "brought in original action after proceeding concludes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s31_250 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "parties and attorneys", "participate in dispute resolution", [], [], "within 270 days after filing; u:settled or resolved; written waiver", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [⟨.exemption, "parties and attorneys", "dispute resolution requirement", ["settled or resolved within 270 days"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [⟨.exemption, "parties and attorneys", "dispute resolution requirement", ["parties agree in writing to waive"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 3⟩, [⟨.definition, "dispute resolution", "arbitration, mediation or judicial settlement conference", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 4⟩, [⟨.duty, "parties or attorneys", "file certificate of compliance", [], [], "within 270 days after filing action", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 5⟩, [], true⟩,
    ⟨⟨x11, "4/a", some 6⟩, [⟨.power, "court", "impose sanctions for nonattendance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/b", some 7⟩, [⟨.power, "court", "impose sanctions for bad faith", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/c", some 8⟩, [⟨.power, "court", "impose sanctions for late document submission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/d", some 9⟩, [⟨.power, "court", "impose sanctions for lacking settlement authority", [], ["exemption received from court"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 10⟩, [⟨.exemption, "participating parties", "section does not apply", ["participated in ORS 31.264/31.268 process"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6", some 11⟩, [⟨.effect, "section", "applies to malpractice actions against health providers", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s31_260 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [], true⟩,
    ⟨⟨x12, "1", some 0⟩, [⟨.definition, "adverse health care incident", "unanticipated, preventable care consequence causing injury/death", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.definition, "health care facility", "meaning given in ORS 442.015", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [], true⟩,
    ⟨⟨x12, "3/a", some 3⟩, [⟨.definition, "health care provider", "licensed psychologist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/b", some 4⟩, [⟨.definition, "health care provider", "licensed occupational therapist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/c", some 5⟩, [⟨.definition, "health care provider", "licensed physician", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/d", some 6⟩, [⟨.definition, "health care provider", "licensed emergency medical services provider", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/e", some 7⟩, [⟨.definition, "health care provider", "licensed podiatric physician and surgeon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/f", some 8⟩, [⟨.definition, "health care provider", "licensed registered nurse", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/g", some 9⟩, [⟨.definition, "health care provider", "licensed dentist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/h", some 10⟩, [⟨.definition, "health care provider", "licensed dental hygienist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/i", some 11⟩, [⟨.definition, "health care provider", "licensed denturist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/j", some 12⟩, [⟨.definition, "health care provider", "licensed audiologist or speech-language pathologist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/k", some 13⟩, [⟨.definition, "health care provider", "licensed optometrist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/L", some 14⟩, [⟨.definition, "health care provider", "licensed chiropractor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/m", some 15⟩, [⟨.definition, "health care provider", "licensed naturopathic physician", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/n", some 16⟩, [⟨.definition, "health care provider", "licensed massage therapist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/o", some 17⟩, [⟨.definition, "health care provider", "licensed direct entry midwife", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/p", some 18⟩, [⟨.definition, "health care provider", "licensed physical therapist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/q", some 19⟩, [⟨.definition, "health care provider", "licensed medical imaging licensee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/r", some 20⟩, [⟨.definition, "health care provider", "licensed pharmacist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/s", some 21⟩, [⟨.definition, "health care provider", "licensed physician associate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/t", some 22⟩, [⟨.definition, "health care provider", "licensed counselor or marriage/family therapist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 23⟩, [⟨.definition, "patient", "patient or patient representative under ORS 31.274", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23]⟩

noncomputable def c_s31_262 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1/a", some 1⟩, [⟨.permission, "health care facility", "file notice with commission", [], [], "", "", "facility adverse incident", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b", some 2⟩, [⟨.duty, "health care facility", "provide copy of notice to patient", ["notice filed under subsection"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/c", some 3⟩, [⟨.prohibition, "health care facility", "include provider name in facility notice", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "health care facility", "notify involved providers of notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/a", some 5⟩, [⟨.permission, "provider or employer", "file notice with commission", [], [], "", "", "outside facility adverse incident", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b", some 6⟩, [⟨.duty, "provider or employer", "provide copy of notice to patient", ["notice filed under subsection"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/c", some 7⟩, [⟨.prohibition, "employer", "include provider name in employer notice", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "employer", "notify involved providers of notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 8⟩, [⟨.permission, "patient", "file notice of adverse health care incident", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "commission", "notify named facilities and providers", [], [], "within seven days after receipt", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 9⟩, [], true⟩,
    ⟨⟨x13, "4/a", some 10⟩, [⟨.effect, "notice of adverse incident", "not a written claim or demand", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4/b", some 11⟩, [⟨.effect, "notice of adverse incident", "not a claim under ORS 742.400", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 12⟩, [⟨.effect, "notice of adverse incident", "satisfies notice requirements of ORS 30.275", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "6", some 13⟩, [⟨.prohibition, "adult in custody", "file notice of adverse health care incident", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s31_264 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.permission, "named facility, provider, and patient", "engage in discussion regarding incident", [], [], "within commission rule time", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.duty, "named facility or provider", "notify patient and involved providers; accommodate attendees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.permission, "named facility, provider, and patient", "include other persons in discussion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 3⟩, [], true⟩,
    ⟨⟨x14, "4/a", some 4⟩, [⟨.permission, "named facility or provider", "communicate prevention steps to patient", [], [], "within commission rule time", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4/b/A", some 6⟩, [⟨.permission, "named facility or provider", "determine no compensation warranted and communicate determination", [], [], "within commission rule time", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4/b/B", some 7⟩, [⟨.permission, "named facility or provider", "determine compensation warranted and extend written offer", [], [], "within commission rule time", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5", some 8⟩, [⟨.duty, "named facility or provider", "advise patient of right to counsel", ["offer made under subsection (4)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "6", some 9⟩, [⟨.duty, "facility, provider, and patient", "keep compensation amount discussions oral", [], ["offers extended under subsection (4)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "7", some 10⟩, [⟨.permission, "facility, provider, and patient", "agree to extend rule time limit", [], ["parties agree to extend limitations"], "", "up to 180 days", "", [], ""⟩,
        ⟨.prohibition, "facility, provider, and patient", "extend time limit over 180 days", [], ["parties agree to extend limitations"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "8", some 11⟩, [⟨.duty, "offering facility or provider", "notify commission", ["patient accepts compensation offer"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "9", some 12⟩, [⟨.duty, "commission", "request status report from filing person", [], [], "within 180 days after filing", "", "", [], ""⟩,
        ⟨.power, "commission", "request additional reports from filing person", ["matter not resolved after 180 days"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s31_266 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], true⟩,
    ⟨⟨x15, "1/a", some 1⟩, [⟨.definition, "discussion communication", "written and oral communications in discussion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/b", some 2⟩, [⟨.definition, "discussion communication", "materials prepared for or submitted in discussion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 3⟩, [], true⟩,
    ⟨⟨x15, "2/a", some 4⟩, [⟨.effect, "discussion communications and compensation offers", "do not constitute admission of liability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/b", some 5⟩, [⟨.effect, "discussion communications and compensation offers", "are confidential and nondisclosable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/c", some 6⟩, [⟨.prohibition, "parties", "disclose discussion communications in adjudicatory proceeding", [], ["provided in subsection (3)"], "", "", "", [], ""⟩,
        ⟨.effect, "discussion communications and compensation offers", "inadmissible in subsequent adjudicatory proceeding", [], ["provided in subsection (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/a", some 8⟩, [⟨.procedure, "party", "move to admit contradicting discussion communication", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court or decision maker", "admit contradicting discussion communication", ["material to presented claims"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/b", some 9⟩, [⟨.prohibition, "party", "move to admit regret or apology", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 10⟩, [⟨.exemption, "materials not prepared specifically for discussion", "not confidential", ["otherwise subject to discovery"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5", some 11⟩, [⟨.effect, "preexisting public record", "remains subject to statutory disclosure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "6", some 12⟩, [⟨.effect, "limitations on admissibility and disclosure", "apply to judicial, administrative, arbitration proceedings", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "any person", "compelled to reveal confidential communications in discovery", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s31_268 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.permission, "patient and named facility or provider", "enter into mediation", ["discussion does not resolve incident"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.duty, "Oregon Patient Safety Commission", "develop and maintain qualified mediator panel", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "parties", "choose any mediator by mutual agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [⟨.duty, "parties", "bear mediation cost equally", [], ["otherwise mutually agreed"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 3⟩, [], true⟩,
    ⟨⟨x16, "4/a", some 4⟩, [⟨.permission, "patient's family members", "participate in mediation", ["at discretion of patient"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/b", some 5⟩, [⟨.permission, "attorneys for parties", "participate in mediation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/c", some 6⟩, [⟨.permission, "liability insurance carriers", "participate in mediation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/d", some 7⟩, [⟨.permission, "risk management personnel", "participate in mediation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/e", some 8⟩, [⟨.permission, "interested lien holder", "participate in mediation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 9⟩, [⟨.duty, "facility or provider", "advise patient of right to counsel", ["compensation offer made in mediation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "6", some 10⟩, [⟨.effect, "mediation under section", "subject to specified Oregon mediation statutes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s31_270 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.effect, "payment under ORS 31.264 or 31.268", "not payment resulting from written claim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.power, "health care provider or facility", "require executed documents and court approval", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "parties", "negotiate form of documents or approval", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s31_272 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.right, "patient", "bring civil action for negligence", [], ["patient signed claim release"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.effect, "negligence statute of limitations", "tolled for 180 days or agreed period", [], [], "from date notice filed", "180 days", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [⟨.duty, "court", "inform parties of notice, discussion, mediation", ["action based on incident commenced"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 3⟩, [⟨.effect, "participation in notice, discussion, mediation process", "inadmissible in adjudicatory proceeding", [], ["provided in ORS 31.266"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5", some 4⟩, [⟨.effect, "compensation offer, amount, payment, acceptance", "inadmissible in adjudicatory proceeding", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "judgment in favor of patient", "reduced by compensation paid", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s31_274 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.power, "listed person by priority", "represent patient for ORS 31.260-31.278", ["minor, deceased, or incapable patient"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/a", some 1⟩, [⟨.definition, "patient's representative", "authorized health care guardian", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b", some 2⟩, [⟨.definition, "patient's representative", "spouse of patient", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/c", some 3⟩, [⟨.definition, "patient's representative", "parent of patient", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/d", some 4⟩, [⟨.definition, "patient's representative", "majority of locatable adult children", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/e", some 5⟩, [⟨.definition, "patient's representative", "majority of locatable adult siblings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/f", some 6⟩, [⟨.definition, "patient's representative", "adult friend of patient", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/g", some 7⟩, [⟨.definition, "patient's representative", "hospital appointee under ORS 127.760", [], ["involved health care provider"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 8⟩, [⟨.power, "appointed conservator", "serve as patient's representative", ["necessary to consider compensation offer"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s31_276 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.power, "Oregon Patient Safety Commission", "make rules implementing ORS 31.260-31.278", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/a", some 1⟩, [⟨.power, "Oregon Patient Safety Commission", "make rules on notices, discussions, mediations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/b", some 2⟩, [⟨.power, "Oregon Patient Safety Commission", "make rules on form of notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 3⟩, [], true⟩,
    ⟨⟨x20, "2/a", some 4⟩, [⟨.duty, "commission", "establish quality improvement techniques", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/b", some 5⟩, [⟨.duty, "commission", "develop evidence-based prevention practices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/c", some 6⟩, [⟨.power, "commission", "assist requesting facility or provider", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 7⟩, [], true⟩,
    ⟨⟨x20, "3/a", some 8⟩, [⟨.duty, "commission", "continuously evaluate statutory implementation and effects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/b", some 9⟩, [⟨.duty, "commission", "report annually to Legislative Assembly committee", [], [], "before December 31 each year", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s31_278 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.power, "Oregon Patient Safety Commission", "disseminate notice information to public and providers", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Oregon Patient Safety Commission", "identify facility, provider, or patient", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.prohibition, "Oregon Patient Safety Commission", "disclose discussion information to regulatory agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.power, "Oregon Patient Safety Commission", "use and disclose discussion information to assist", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Oregon Patient Safety Commission", "identify facility, provider, or patient involved", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 3⟩, [⟨.prohibition, "regulatory agency, insurer, or entity", "inquire about notice or base action on notice", [], [], "", "", "", [], ""⟩,
        ⟨.right, "any person", "use otherwise available information for quality review", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s31_300 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.definition, "design professional", "registered or out-of-state licensed professional", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.prohibition, "claimant's attorney", "file covered claim without expert certification", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "claimant's attorney", "file certification of qualified testifying professional", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/a", some 2⟩, [⟨.procedure, "claimant's attorney", "certify expert testimony on breach of standard", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/b", some 3⟩, [⟨.procedure, "claimant's attorney", "certify expert testimony on causation of damages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 4⟩, [⟨.procedure, "claimant's attorney", "file affidavit in lieu of certification", [], [], "at time of filing complaint", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/a", some 5⟩, [⟨.procedure, "claimant's attorney", "state statute of limitations is about to expire", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/b", some 6⟩, [⟨.duty, "claimant's attorney", "state certification will be filed within 30 days", [], [], "within 30 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/c", some 7⟩, [⟨.procedure, "claimant's attorney", "state reasonable inquiry and good faith consult attempt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 8⟩, [⟨.duty, "court", "enter judgment dismissing noncompliant complaint", ["upon motion of design professional"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5", some 9⟩, [], true⟩,
    ⟨⟨x22, "5/a", some 10⟩, [⟨.effect, "section", "applies to improvement labor or service provider", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5/b", some 11⟩, [⟨.effect, "section", "applies to real property improvement owner or occupier", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5/c", some 12⟩, [⟨.effect, "section", "applies to person operating or managing improvement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5/d", some 13⟩, [⟨.effect, "section", "applies to person contracting with design professional", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5/e", some 14⟩, [⟨.effect, "section", "applies to beneficiary of professional services", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s31_350 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.definition, "real estate licensee", "meaning given in ORS 696.010", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.prohibition, "claimant's attorney", "file professional negligence claim without certification", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "claimant's attorney", "file certification of qualified testifying licensee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/a", some 2⟩, [⟨.procedure, "claimant's attorney", "certify expert testimony on standard of care breach", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/b", some 3⟩, [⟨.procedure, "claimant's attorney", "certify expert testimony on causation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 4⟩, [⟨.procedure, "claimant's attorney", "file affidavit in lieu of certification", [], [], "at time of filing complaint", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/a", some 5⟩, [⟨.procedure, "claimant's attorney", "state statute of limitations is about to expire", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/b", some 6⟩, [⟨.duty, "claimant's attorney", "state certification will be filed within 30 days", [], [], "within 30 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/c", some 7⟩, [⟨.procedure, "claimant's attorney", "state reasonable inquiry and good faith consult attempt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 8⟩, [⟨.duty, "court", "enter judgment dismissing noncompliant claim", ["upon motion of real estate licensee"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5", some 9⟩, [], true⟩,
    ⟨⟨x23, "5/a", some 10⟩, [⟨.effect, "section", "applies to employer or client of licensee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5/b", some 11⟩, [⟨.effect, "section", "applies to beneficiary of licensee's services", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s31_360 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [], true⟩,
    ⟨⟨x24, "1/a", some 1⟩, [⟨.exemption, "plaintiff", "need not prove dog injury was foreseeable", [], [], "", "", "economic damages claim for dog injury", [], ""⟩], true⟩,
    ⟨⟨x24, "1/b", some 2⟩, [⟨.prohibition, "dog owner", "assert lack of foreseeability as defense", [], [], "", "", "economic damages claim for dog injury", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 3⟩, [⟨.right, "dog owner", "assert provocation or other available defense", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 4⟩, [⟨.effect, "ORS 31.730 (1)", "punitive damages requirements unaffected", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s31_370 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.effect, "defendant", "rebuttably presumed not negligent", ["records check through State Police"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.effect, "Law Enforcement Data System check", "meets criminal records check requirements", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s31_550 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.definition, "advance payment", "pre-liability compensation for injury, death, property damage", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s31_555 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.effect, "judgment against paying party", "reduced by advance payments", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "person making advance payment", "recover advance payment or excess amount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.effect, "judgment against insured party", "reduced by reimbursement benefits under ORS 742.534", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3/a", some 3⟩, [⟨.procedure, "paying party", "submit advance payment amount under ORCP 68 C(4)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3/b", some 4⟩, [⟨.procedure, "reimbursing insurer", "submit proportional benefit amount under ORCP 68 C(4)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3/c", some 5⟩, [⟨.duty, "court clerk", "apply claimed amounts in partial satisfaction", [], ["timely objections filed under ORCP 68 C(4)"], "", "", "", [], ""⟩,
        ⟨.right, "party claiming reduction", "receive partial satisfaction without entitlement to costs", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5]⟩

noncomputable def c_s31_560 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.effect, "advance payment for death or injury", "not admission of liability", [], ["parties agree to contrary in writing"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [], true⟩,
    ⟨⟨x28, "2/a", some 2⟩, [⟨.effect, "advance payment", "made when paid to injured person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/b", some 3⟩, [⟨.effect, "advance payment", "made when paid to authorized representative", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/c", some 4⟩, [⟨.effect, "advance payment", "made when paid to person entitled to damages", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s31_565 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.effect, "advance payment for property damage", "not admission of liability", [], ["parties agree to contrary in writing"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s31_580 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.power, "court", "deduct collateral benefits from damages award", [], ["paragraphs 1/a through 1/d"], "before entry of judgment", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/a", some 1⟩, [⟨.exemption, "collateral benefits", "repayable benefits not deducted", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/b", some 2⟩, [⟨.exemption, "collateral benefits", "life insurance or death benefits not deducted", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/c", some 3⟩, [⟨.exemption, "collateral benefits", "premium-paid insurance benefits not deducted", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/d", some 4⟩, [⟨.exemption, "collateral benefits", "retirement, disability, pension, Social Security not deducted", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 5⟩, [⟨.prohibition, "parties", "introduce evidence of benefit at trial", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "court", "receive benefit evidence by affidavit post-verdict", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s31_600 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.effect, "contributory negligence", "does not bar recovery", ["claimant fault not greater than combined"], [], "", "", "", [], ""⟩,
        ⟨.effect, "allowed damages", "diminished in proportion to claimant fault", [], [], "", "", "", [], ""⟩,
        ⟨.purpose, "section", "does not create or abolish defense", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.duty, "trier of fact", "compare fault of specified persons", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "failure to claim directly", "does not affect fault comparison requirement", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "trier of fact", "compare fault with certain persons", [], ["persons settling with claimant"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/a", some 2⟩, [⟨.exemption, "immune person", "fault not compared", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/b", some 3⟩, [⟨.exemption, "person outside jurisdiction", "fault not compared", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/c", some 4⟩, [⟨.exemption, "time-barred person", "fault not compared", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 5⟩, [], false⟩,
    ⟨⟨x31, "3/a", some 6⟩, [⟨.duty, "defendant claiming third-party fault", "prove fault of third-party or settler", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3/b", some 7⟩, [⟨.duty, "defendant claiming third-party fault", "prove fault was contributing cause", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "4", some 8⟩, [⟨.permission, "any party", "establish person excluded under subsection (2)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "5", some 9⟩, [⟨.permission, "any party", "allege sole fault of nonparty", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s31_605 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [], true⟩,
    ⟨⟨x32, "1/a", some 1⟩, [⟨.duty, "trier of fact", "state damages assuming no claimant fault", ["requested by any party"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/b", some 2⟩, [⟨.duty, "trier of fact", "state degree of fault of persons", ["requested by any party"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 3⟩, [⟨.duty, "court", "inform jury of legal effect", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3", some 4⟩, [⟨.prohibition, "court", "inform jury of claimant settlement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "4", some 5⟩, [⟨.power, "court", "order persons considered single person", [], [], "", "", "for determining fault degree", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s31_610 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [⟨.effect, "defendants' liability", "several only and not joint", [], ["otherwise provided in this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [⟨.duty, "court", "determine damages award according to percentages", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "enter judgment against liable third-party defendant", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "court", "set out several liability separately in judgment", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "state each specified person's monetary share", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "person's share of obligation", "damages multiplied by percentage of fault", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 2⟩, [⟨.procedure, "court", "determine uncollectible shares upon motion", [], [], "within one year after final judgment", "", "", [], ""⟩,
        ⟨.duty, "court", "reallocate uncollectible share among other parties", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "court", "base claimant's reallocation on claimant/settler fault", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "reallocation of obligations", "does not affect right to contribution", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "reallocation of obligations", "does not affect continuing liability on judgment", [], ["covenant not to sue or enforce"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4", some 3⟩, [⟨.prohibition, "court", "increase party's share by reallocation", ["conditions in 4/a or 4/b met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4/a", some 4⟩, [⟨.effect, "claimant fault equal or greater", "prevents increase by reallocation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4/b", some 5⟩, [⟨.effect, "party fault 25 percent or less", "prevents increase by reallocation", [], [], "", "25 percent or less", "", [], ""⟩], true⟩,
    ⟨⟨x33, "5", some 6⟩, [⟨.duty, "court", "reallocate exempt party's share among others", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "6", some 7⟩, [], true⟩,
    ⟨⟨x33, "6/a", some 8⟩, [⟨.exemption, "hazardous or radioactive waste actions", "section does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "6/b", some 9⟩, [⟨.exemption, "air or water pollution actions", "section does not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s31_615 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [⟨.prohibition, "court", "grant setoff of damages", [], [], "", "", "actions subject to ORS 31.600-31.620", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s31_620 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.effect, "doctrine of last clear chance", "abolished", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [⟨.effect, "implied assumption of risk", "abolished", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s31_700 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [⟨.permission, "parent or conservator", "file consent to include medical expenses", [], [], "", "", "accompanying complaint", [], ""⟩], true⟩,
    ⟨⟨x36, "2/a", some 2⟩, [⟨.prohibition, "court", "entertain medical expenses action by parent/conservator", ["consent allowed by guardian ad litem"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2/b", some 3⟩, [⟨.prohibition, "court", "entertain medical expenses action by parent", ["consent filed by conservator"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3]⟩

noncomputable def c_s31_705 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [⟨.duty, "trier of fact", "set forth economic/noneconomic damages separately", [], [], "", "", "in verdict", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 1⟩, [], true⟩,
    ⟨⟨x37, "2/a", some 2⟩, [⟨.definition, "economic damages", "objectively verifiable monetary losses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/b", some 3⟩, [⟨.definition, "noneconomic damages", "subjective nonmonetary losses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s31_710 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [⟨.effect, "noneconomic damages award", "shall not exceed $500,000", [], ["ORS 30.260-30.300 and chapter 656"], "", "$500,000 max", "wrongful death civil actions", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [⟨.exemption, "punitive damages", "section does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3", some 2⟩, [⟨.prohibition, "court", "advise jury of damages limitation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s31_715 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [⟨.prohibition, "plaintiff", "recover noneconomic damages in vehicle action", ["violating ORS 806.010 or 813.010", "u:exceptions in section"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "jury", "consider noneconomic damages claim", ["limitation applies"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [⟨.effect, "criminal conviction", "conclusively presumes statutory violation", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "defendant", "prove violation by preponderance of evidence", ["plaintiff not convicted"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "3", some 2⟩, [⟨.duty, "court", "abate action upon defendant's motion", ["conditions in 3/a or 3/b met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "3/a", some 3⟩, [⟨.effect, "commenced ORS 813.010 criminal proceeding", "requires abatement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "3/b", some 4⟩, [⟨.effect, "district attorney notice of proceedings", "requires abatement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "4", some 5⟩, [⟨.power, "court", "abate only the limited claim", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "abatement", "remains in effect until criminal conclusion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "5", some 6⟩, [], true⟩,
    ⟨⟨x39, "5/a", some 7⟩, [⟨.exemption, "violating defendant", "limitation does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "5/b", some 8⟩, [⟨.exemption, "intentional tort of defendant", "limitation does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "5/c", some 9⟩, [⟨.exemption, "reckless driving by defendant", "limitation does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "5/d", some 10⟩, [⟨.exemption, "felony conduct by defendant", "limitation does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "6", some 11⟩, [⟨.exemption, "previously insured plaintiff", "uninsured vehicle limitation does not apply", ["insured within 180 days", "no violation in prior year"], [], "180 days; 1 year", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s31_725 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "1", some 0⟩, [⟨.prohibition, "party", "request punitive damages in civil pleading", [], ["provided in this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2", some 1⟩, [⟨.prohibition, "party", "request punitive damages when filing pleading", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "party", "move court to amend pleading", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "party", "submit affidavits and documentation", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "opposing party", "submit opposing affidavits and documentation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3", some 2⟩, [], true⟩,
    ⟨⟨x40, "3/a", some 3⟩, [⟨.duty, "court", "deny motion if evidence inadequate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3/b", some 4⟩, [⟨.duty, "court", "deny motion if timing prejudices defense", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "4", some 5⟩, [⟨.power, "court", "grant continuance for discovery", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "continue action for defendant discovery", ["motion to amend granted"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "5", some 6⟩, [⟨.procedure, "court", "conduct hearing on motion", [], [], "within 30 days after service", "", "", [], ""⟩,
        ⟨.procedure, "court", "issue decision within 10 days", [], [], "within 10 days after hearing", "", "", [], ""⟩,
        ⟨.effect, "failure to issue decision", "motion considered denied", [], [], "after 10 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "6", some 7⟩, [⟨.prohibition, "failure to issue decision", "allow discovery of defendant's ability", [], ["motion to amend granted"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s31_730 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "1", some 0⟩, [⟨.effect, "punitive damages", "not recoverable", [], ["clear and convincing evidence of malice/indifference"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2", some 1⟩, [⟨.duty, "court", "review jury punitive damages award", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "3", some 2⟩, [⟨.power, "court", "reduce punitive damages judgment", ["defendant established reasonable remedial measures"], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "consider previous punitive judgments against defendant", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s31_735 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "1", some 0⟩, [⟨.effect, "Department of Justice", "becomes judgment creditor", [], [], "upon entry of verdict", "", "", [], ""⟩,
        ⟨.effect, "punitive damages portion", "allocated under paragraphs (a) through (c)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/a", some 1⟩, [⟨.effect, "thirty percent of punitive damages", "payable to prevailing party", [], [], "", "30 percent", "", [], ""⟩,
        ⟨.procedure, "attorney for prevailing party", "paid out of prevailing party's share", [], [], "", "20 percent max of punitive award", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/b", some 2⟩, [⟨.appropriation, "Attorney General", "deposit sixty percent in Victims' Account", [], [], "", "60 percent", "", [], ""⟩,
        ⟨.effect, "prevailing public entity", "receives Victims' Account portion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/c", some 3⟩, [⟨.appropriation, "Attorney General", "deposit ten percent in Court Facilities Account", [], [], "", "10 percent", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2", some 4⟩, [⟨.duty, "party preparing judgment", "assure judgment identifies specified judgment creditors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "3", some 5⟩, [⟨.duty, "prevailing party", "provide written notice to Department", [], [], "within five days of verdict/judgment", "", "Salem, Oregon", [], ""⟩], true⟩,
    ⟨⟨x42, "4", some 6⟩, [⟨.procedure, "judgment debtor", "apply payment first to compensatory obligations", [], ["parties agree otherwise", "terms contrary"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "5", some 7⟩, [⟨.duty, "judgment creditor receiving payment", "notify attorney for other judgment creditors", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "judgment creditor receiving payment", "apply collected sums per subsections (1)/(4)", [], ["parties agree otherwise", "terms contrary"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s31_740 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "", none⟩, [⟨.prohibition, "court", "award punitive damages against health practitioner", ["conditions in (1) and (2) met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1", some 0⟩, [], true⟩,
    ⟨⟨x43, "1/a", some 1⟩, [⟨.definition, "health practitioner", "licensed psychologist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/b", some 2⟩, [⟨.definition, "health practitioner", "licensed occupational therapist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/c", some 3⟩, [⟨.definition, "health practitioner", "regulated social worker", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/d", some 4⟩, [⟨.definition, "health practitioner", "licensed physician", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/e", some 5⟩, [⟨.definition, "health practitioner", "certified emergency medical services provider", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/f", some 6⟩, [⟨.definition, "health practitioner", "licensed nurse", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/g", some 7⟩, [⟨.definition, "health practitioner", "licensed nurse practitioner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/h", some 8⟩, [⟨.definition, "health practitioner", "licensed dentist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/i", some 9⟩, [⟨.definition, "health practitioner", "licensed dental hygienist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/j", some 10⟩, [⟨.definition, "health practitioner", "certified denturist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/k", some 11⟩, [⟨.definition, "health practitioner", "licensed audiologist or speech-language pathologist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/L", some 12⟩, [⟨.definition, "health practitioner", "licensed optometrist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/m", some 13⟩, [⟨.definition, "health practitioner", "licensed chiropractor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/n", some 14⟩, [⟨.definition, "health practitioner", "licensed naturopathic physician", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/o", some 15⟩, [⟨.definition, "health practitioner", "licensed massage therapist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/p", some 16⟩, [⟨.definition, "health practitioner", "licensed physical therapist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/q", some 17⟩, [⟨.definition, "health practitioner", "medical imaging licensee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/r", some 18⟩, [⟨.definition, "health practitioner", "licensed pharmacist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/s", some 19⟩, [⟨.definition, "health practitioner", "licensed physician associate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/t", some 20⟩, [⟨.definition, "health practitioner", "licensed professional counselor or marriage therapist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2", some 21⟩, [⟨.effect, "licensed conduct without malice", "satisfies condition for punitive damages protection", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s31_760 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "1", some 0⟩, [⟨.permission, "party", "admit safety belt nonuse to mitigate", [], [], "", "", "vehicle personal injury action", [], ""⟩,
        ⟨.effect, "mitigation for nonuse", "shall not exceed five percent", [], [], "", "5 percent max", "", [], ""⟩], true⟩,
    ⟨⟨x44, "2", some 1⟩, [], true⟩,
    ⟨⟨x44, "2/a", some 2⟩, [⟨.exemption, "product liability actions", "mitigation rule does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "2/b", some 3⟩, [⟨.exemption, "accident caused by nonuse", "mitigation rule does not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s31_770 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "1", some 0⟩, [⟨.prohibition, "court", "admit plaintiff earning calculation based on race", [], [], "", "", "civil action", [], ""⟩], true⟩,
    ⟨⟨x45, "2", some 1⟩, [⟨.duty, "court", "instruct jury not to consider plaintiff race", [], [], "", "", "civil action", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s31_800 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "1", some 0⟩, [⟨.right, "jointly or severally liable tortfeasors", "contribution among tortfeasors", [], ["otherwise provided in this section"], "", "", "", [], ""⟩,
        ⟨.prohibition, "tortfeasor", "recover contribution from nonliable person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2", some 1⟩, [⟨.effect, "right of contribution", "exists only after paying excess proportional share", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "court", "compel contribution beyond tortfeasor proportional share", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "3", some 2⟩, [⟨.prohibition, "settling tortfeasor", "recover contribution from nonextinguished tortfeasor", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "settling tortfeasor", "recover contribution for unreasonable settlement excess", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "4", some 3⟩, [⟨.effect, "liability insurer", "subrogated to tortfeasor right of contribution", ["paid excess of proportional share"], [], "", "", "", [], ""⟩,
        ⟨.effect, "subsection 4", "does not impair other subrogation rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "5", some 4⟩, [⟨.effect, "this section", "does not impair right of indemnity", [], [], "", "", "", [], ""⟩,
        ⟨.right, "indemnity obligee", "entitled to indemnity and not contribution", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "indemnity obligor", "recover contribution from indemnity obligee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "6", some 5⟩, [⟨.exemption, "breaches of trust or fiduciary obligation", "provisions of this section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s31_805 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "1", some 0⟩, [⟨.effect, "proportional shares of tortfeasors", "based on relative fault or responsibility", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "proportional shares of tortfeasors", "percentage of common negligence", ["ORS 31.600 liability"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "2", some 1⟩, [⟨.effect, "collective liability of group", "constitute single share if equity requires", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "principles of equity", "apply to contribution generally", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s31_810 : Coverage :=
  ⟨x48, [
    ⟨⟨x48, "1", some 0⟩, [⟨.permission, "tortfeasor", "enforce contribution by separate action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "2", some 1⟩, [⟨.permission, "tortfeasor", "enforce contribution in original action by motion", ["judgment entered against tortfeasors"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "3", some 2⟩, [⟨.procedure, "tortfeasor seeking contribution", "commence separate action within two years", [], [], "within 2 years after final judgment", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "4", some 3⟩, [], true⟩,
    ⟨⟨x48, "4/a", some 4⟩, [⟨.procedure, "tortfeasor seeking contribution", "discharge liability and sue within two years", [], [], "within SOL; sue within 2 years", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "4/b", some 5⟩, [⟨.procedure, "tortfeasor seeking contribution", "agree, pay liability, and sue within two years", [], [], "pay, sue within 2 years of agreement", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "5", some 6⟩, [⟨.effect, "running of claimant's limitations period", "does not bar contribution recovery", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "6", some 7⟩, [⟨.effect, "judgment against one tortfeasor", "does not discharge others unless satisfied", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "satisfaction of judgment", "does not impair right of contribution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "7", some 8⟩, [⟨.effect, "judgment determining defendants' liability", "binding among defendants for contribution", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s31_815 : Coverage :=
  ⟨x49, [
    ⟨⟨x49, "1", some 0⟩, [], true⟩,
    ⟨⟨x49, "1/a", some 1⟩, [⟨.effect, "good faith covenant not to sue", "does not discharge other tortfeasors", [], ["covenant terms so provide"], "", "", "", [], ""⟩,
        ⟨.effect, "claim against other persons", "reduced by share of covenant recipient", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "1/b", some 2⟩, [⟨.effect, "good faith covenant not to sue", "discharges recipient from contribution liability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "2", some 3⟩, [⟨.duty, "claimant", "give notice of covenant terms to defendants", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s31_820 : Coverage :=
  ⟨x50, [
    ⟨⟨x50, "", none⟩, [⟨.effect, "invalid provisions of ORS 31.800-31.820", "severable from valid provisions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s31_825 : Coverage :=
  ⟨x51, [
    ⟨⟨x51, "", none⟩, [⟨.permission, "tort defendant with judgment", "assign cause of action against insurer", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "assignment, release, or covenant", "does not extinguish cause of action", [], ["assignment specifically so provides"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s31_980 : Coverage :=
  ⟨x52, [
    ⟨⟨x52, "", none⟩, [⟨.prohibition, "any person", "bring civil action for alienation of affections", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s31_982 : Coverage :=
  ⟨x53, [
    ⟨⟨x53, "", none⟩, [⟨.prohibition, "any person", "bring civil action for criminal conversation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s31_150, c_s31_152, c_s31_155, c_s31_180, c_s31_200, c_s31_205, c_s31_210, c_s31_215, c_s31_220, c_s31_225, c_s31_230, c_s31_250, c_s31_260, c_s31_262, c_s31_264, c_s31_266, c_s31_268, c_s31_270, c_s31_272, c_s31_274, c_s31_276, c_s31_278, c_s31_300, c_s31_350, c_s31_360, c_s31_370, c_s31_550, c_s31_555, c_s31_560, c_s31_565, c_s31_580, c_s31_600, c_s31_605, c_s31_610, c_s31_615, c_s31_620, c_s31_700, c_s31_705, c_s31_710, c_s31_715, c_s31_725, c_s31_730, c_s31_735, c_s31_740, c_s31_760, c_s31_770, c_s31_800, c_s31_805, c_s31_810, c_s31_815, c_s31_820, c_s31_825, c_s31_980, c_s31_982]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s31_150, c_s31_152, c_s31_155, c_s31_180, c_s31_200, c_s31_205, c_s31_210, c_s31_215, c_s31_220, c_s31_225, c_s31_230, c_s31_250, c_s31_260, c_s31_262, c_s31_264, c_s31_266, c_s31_268, c_s31_270, c_s31_272, c_s31_274, c_s31_276, c_s31_278, c_s31_300, c_s31_350, c_s31_360, c_s31_370, c_s31_550, c_s31_555, c_s31_560, c_s31_565, c_s31_580, c_s31_600, c_s31_605, c_s31_610, c_s31_615, c_s31_620, c_s31_700, c_s31_705, c_s31_710, c_s31_715, c_s31_725, c_s31_730, c_s31_735, c_s31_740].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s31_760, c_s31_770, c_s31_800, c_s31_805, c_s31_810, c_s31_815, c_s31_820, c_s31_825, c_s31_980, c_s31_982].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T31.N0
