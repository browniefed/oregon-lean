import UsLaw.Kernel.Norm
import States.OR.Code.T251.S0

namespace States.OR.Rules.Code.T251.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T251.«s251.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T251.«s251.008»
noncomputable abbrev x2 : Sec := States.OR.Code.T251.«s251.012»
noncomputable abbrev x3 : Sec := States.OR.Code.T251.«s251.014»
noncomputable abbrev x4 : Sec := States.OR.Code.T251.«s251.016»
noncomputable abbrev x5 : Sec := States.OR.Code.T251.«s251.022»
noncomputable abbrev x6 : Sec := States.OR.Code.T251.«s251.026»
noncomputable abbrev x7 : Sec := States.OR.Code.T251.«s251.046»
noncomputable abbrev x8 : Sec := States.OR.Code.T251.«s251.049»
noncomputable abbrev x9 : Sec := States.OR.Code.T251.«s251.055»
noncomputable abbrev x10 : Sec := States.OR.Code.T251.«s251.065»
noncomputable abbrev x11 : Sec := States.OR.Code.T251.«s251.067»
noncomputable abbrev x12 : Sec := States.OR.Code.T251.«s251.069»
noncomputable abbrev x13 : Sec := States.OR.Code.T251.«s251.075»
noncomputable abbrev x14 : Sec := States.OR.Code.T251.«s251.085»
noncomputable abbrev x15 : Sec := States.OR.Code.T251.«s251.087»
noncomputable abbrev x16 : Sec := States.OR.Code.T251.«s251.095»
noncomputable abbrev x17 : Sec := States.OR.Code.T251.«s251.115»
noncomputable abbrev x18 : Sec := States.OR.Code.T251.«s251.125»
noncomputable abbrev x19 : Sec := States.OR.Code.T251.«s251.135»
noncomputable abbrev x20 : Sec := States.OR.Code.T251.«s251.145»
noncomputable abbrev x21 : Sec := States.OR.Code.T251.«s251.155»
noncomputable abbrev x22 : Sec := States.OR.Code.T251.«s251.165»
noncomputable abbrev x23 : Sec := States.OR.Code.T251.«s251.167»
noncomputable abbrev x24 : Sec := States.OR.Code.T251.«s251.170»
noncomputable abbrev x25 : Sec := States.OR.Code.T251.«s251.173»
noncomputable abbrev x26 : Sec := States.OR.Code.T251.«s251.175»
noncomputable abbrev x27 : Sec := States.OR.Code.T251.«s251.185»
noncomputable abbrev x28 : Sec := States.OR.Code.T251.«s251.195»
noncomputable abbrev x29 : Sec := States.OR.Code.T251.«s251.205»
noncomputable abbrev x30 : Sec := States.OR.Code.T251.«s251.215»
noncomputable abbrev x31 : Sec := States.OR.Code.T251.«s251.225»
noncomputable abbrev x32 : Sec := States.OR.Code.T251.«s251.230»
noncomputable abbrev x33 : Sec := States.OR.Code.T251.«s251.235»
noncomputable abbrev x34 : Sec := States.OR.Code.T251.«s251.245»
noncomputable abbrev x35 : Sec := States.OR.Code.T251.«s251.255»
noncomputable abbrev x36 : Sec := States.OR.Code.T251.«s251.260»
noncomputable abbrev x37 : Sec := States.OR.Code.T251.«s251.265»
noncomputable abbrev x38 : Sec := States.OR.Code.T251.«s251.285»
noncomputable abbrev x39 : Sec := States.OR.Code.T251.«s251.295»
noncomputable abbrev x40 : Sec := States.OR.Code.T251.«s251.305»
noncomputable abbrev x41 : Sec := States.OR.Code.T251.«s251.315»
noncomputable abbrev x42 : Sec := States.OR.Code.T251.«s251.325»
noncomputable abbrev x43 : Sec := States.OR.Code.T251.«s251.335»
noncomputable abbrev x44 : Sec := States.OR.Code.T251.«s251.345»
noncomputable abbrev x45 : Sec := States.OR.Code.T251.«s251.355»
noncomputable abbrev x46 : Sec := States.OR.Code.T251.«s251.365»
noncomputable abbrev x47 : Sec := States.OR.Code.T251.«s251.375»
noncomputable abbrev x48 : Sec := States.OR.Code.T251.«s251.385»
noncomputable abbrev x49 : Sec := States.OR.Code.T251.«s251.395»
noncomputable abbrev x50 : Sec := States.OR.Code.T251.«s251.405»
noncomputable abbrev x51 : Sec := States.OR.Code.T251.«s251.415»
noncomputable abbrev x52 : Sec := States.OR.Code.T251.«s251.425»
noncomputable abbrev x53 : Sec := States.OR.Code.T251.«s251.430»
noncomputable abbrev x54 : Sec := States.OR.Code.T251.«s251.435»

noncomputable def c_s251_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Candidate", "individual whose name is on official ballot", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "City office", "mayor, auditor, councillor or municipal judge in >=50,000 city", [], [], "", "population >= 50,000", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "County clerk", "county clerk or county official in charge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "Elector", "individual qualified under Oregon Constitution Article II, section 2", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.definition, "Measure", "proposed law, Act, amendment, local legislation or proposition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/a", some 5⟩, [], true⟩,
    ⟨⟨x0, "5/b", some 6⟩, [], true⟩,
    ⟨⟨x0, "5/c", some 7⟩, [], true⟩,
    ⟨⟨x0, "5/d", some 8⟩, [], true⟩,
    ⟨⟨x0, "5/e", some 9⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s251_008 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.power, "Secretary of State and county", "enter intergovernmental agreement for joint voters' pamphlet", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s251_012 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.power, "Secretary of State", "prescribe size, format and distribution of pamphlet", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s251_014 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.power, "Secretary of State", "adopt electronic filing system by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.power, "Secretary of State", "adopt rules to administer electronic filing system", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s251_016 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.duty, "Secretary of State", "pay chapter fees into General Fund", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s251_022 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "Secretary of State", "prepare voters' pamphlet for vacancy special election", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "voters' pamphlet", "contain information about candidate nominations or elections", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s251_026 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "Secretary of State", "prepare and print statement in voters' pamphlet", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [⟨.duty, "Secretary of State", "include elector qualification requirements if applicable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [⟨.duty, "Secretary of State", "include registration deadlines and updates if applicable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/c", some 3⟩, [⟨.duty, "Secretary of State", "include precinct committeeperson duties in primary pamphlet", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/d", some 4⟩, [⟨.duty, "Secretary of State", "include relevant election conduct information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 5⟩, [], true⟩,
    ⟨⟨x6, "2/a", some 6⟩, [⟨.duty, "Secretary of State", "include use-to-assist statement on pamphlet cover", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b/A", some 8⟩, [], true⟩,
    ⟨⟨x6, "2/b/A/i", some 9⟩, [⟨.duty, "Secretary of State", "include information in English and 10 common languages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b/A/ii", some 10⟩, [⟨.duty, "Secretary of State", "explain electronic translated copy availability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b/A/iii", some 11⟩, [⟨.duty, "Secretary of State", "provide website address to translated voters' pamphlet", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b/B", some 12⟩, [⟨.duty, "Secretary of State", "write translation statements so clearly readable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b/C", some 13⟩, [⟨.power, "Secretary of State", "adopt rules to implement paragraph (b)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 14⟩, [], true⟩,
    ⟨⟨x6, "3/a", some 15⟩, [⟨.permission, "Secretary of State", "include district boundary maps in voters' pamphlet", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/b", some 16⟩, [⟨.permission, "Secretary of State", "include voter registration forms in voters' pamphlet", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/c", some 17⟩, [⟨.permission, "Secretary of State", "include elector instructions in voters' pamphlet", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/a", some 19⟩, [⟨.prohibition, "county clerk or filing officer", "have name in pamphlet in official capacity", ["clerk or officer is candidate"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/b", some 20⟩, [⟨.definition, "filing officer", "has meaning given in ORS 254.165", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 19, some 20]⟩

noncomputable def c_s251_046 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "statements and arguments", "consist only of words or numbers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.duty, "Secretary of State", "specify on filing instructions that material may be excluded", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s251_049 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.prohibition, "Secretary of State", "print cited endorsing name or title in pamphlet", [], ["provided in subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [], true⟩,
    ⟨⟨x8, "2/a", some 2⟩, [⟨.permission, "Secretary of State", "print endorsing name or title with signed consent statement", [], [], "before filing deadline", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b", some 3⟩, [⟨.permission, "Secretary of State", "print endorsing name or title with cited published quote", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 4⟩, [], true⟩,
    ⟨⟨x8, "3/a", some 5⟩, [⟨.prohibition, "person", "submit false signature under subsection (2)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/b", some 6⟩, [⟨.prohibition, "person", "alter designated name, title or organization on consent", [], ["revisions under ORS 251.055 or 251.087"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s251_055 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "Secretary of State", "reject obscene, hateful or unmailable pamphlet material", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/a", some 1⟩, [⟨.duty, "Secretary of State", "reject obscene, profane or defamatory language", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [⟨.duty, "Secretary of State", "reject language inciting hatred, abuse or violence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/c", some 3⟩, [⟨.duty, "Secretary of State", "reject language illegal to circulate through mails", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 4⟩, [⟨.exemption, "author of statement", "not exempt from civil or criminal action", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "authors and publishers", "persons writing, signing or offering material for filing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 5⟩, [⟨.power, "Secretary of State", "establish rejected-material notification procedure by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/a", some 6⟩, [⟨.duty, "Secretary of State", "make reasonable attempts to notify person of rejection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/b", some 7⟩, [⟨.right, "notified person", "revise statement, argument or translation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s251_065 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1/a", some 1⟩, [⟨.permission, "candidate or agent", "file portrait and statement", [], ["paragraph (b) of this subsection"], "120th to 68th day before primary", "", "", [], ""⟩,
        ⟨.permission, "candidate or agent", "file portrait and statement", ["permitted under ORS 251.067"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [⟨.permission, "candidate or agent", "file portrait and statement", ["vacancy described in ORS 249.037 (2)"], [], "not later than 63rd day before primary", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 3⟩, [⟨.permission, "candidate or agent", "file portrait and statement", [], [], "120th to 70th day before general", "", "", [], ""⟩,
        ⟨.permission, "candidate or agent", "file portrait and statement", ["permitted under ORS 251.067"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 4⟩, [⟨.power, "Secretary of State", "set portrait and statement filing deadline", [], [], "", "", "special election to fill vacancy", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 5⟩, [⟨.duty, "candidate or agent", "file portraits and statements electronically", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5", some 6⟩, [⟨.power, "Secretary of State", "establish format of permitted statements by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "6", some 7⟩, [⟨.duty, "filer", "accompany portrait or statement with contact number", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s251_067 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.permission, "candidate or agent", "file portrait or statement for state pamphlet", ["county voters' pamphlet not prepared"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [], true⟩,
    ⟨⟨x11, "2/a", some 2⟩, [⟨.duty, "Secretary of State", "include measure materials in state pamphlet", ["county pamphlet not prepared for measure"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/b", some 3⟩, [⟨.duty, "Secretary of State", "include measure materials in state pamphlet", ["county pamphlet not prepared in each county"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 4⟩, [⟨.duty, "county clerk", "include candidate or measure in county pamphlet", ["county voters' pamphlet prepared"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Secretary of State", "include office or measure in state pamphlet", ["county voters' pamphlet prepared"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 5⟩, [⟨.duty, "Secretary of State", "include candidates or measures in state pamphlet", ["county does not prepare county pamphlet"], [], "", "", "", [], ""⟩,
        ⟨.power, "Secretary of State", "designate candidates and measures for state pamphlet", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 6⟩, [⟨.definition, "community college district", "meaning given that term in ORS 341.005", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s251_069 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.duty, "Secretary of State", "include service district map in pamphlet", [], [], "", "", "immediately preceding candidates' material", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s251_075 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.prohibition, "candidate", "submit portrait taken over four years before", [], [], "over 4 years before filing date", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [], true⟩,
    ⟨⟨x13, "2/a", some 2⟩, [⟨.duty, "candidate", "submit conventional photograph with plain background", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b", some 3⟩, [⟨.duty, "candidate", "submit portrait showing face, head, neck, shoulders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/c", some 4⟩, [⟨.duty, "candidate", "submit portrait prepared as Secretary prescribes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 5⟩, [], true⟩,
    ⟨⟨x13, "3/a", some 6⟩, [⟨.prohibition, "candidate", "submit portrait including hands or held items", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/b", some 7⟩, [⟨.prohibition, "candidate", "submit portrait showing judicial robe, hat, uniform", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/c", some 8⟩, [⟨.prohibition, "candidate", "submit portrait showing organizational uniform or insignia", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 9⟩, [⟨.power, "Secretary of State", "prescribe size and placement of portrait", [], [], "", "at least 1.5 by 1.75 inches", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "apply portrait size rule equally to candidates", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s251_085 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.duty, "candidate", "begin statement with required biographical summary", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s251_087 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "Secretary of State", "review portrait and statement for statutory compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.effect, "Secretary of State review", "limited to specified compliance; excludes accuracy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.duty, "Secretary of State", "review portrait and statement", [], [], "within three business days after deadline", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "attempt to contact candidate regarding revisions", [], [], "not later than fifth business day", "", "", [], ""⟩,
        ⟨.permission, "contacted candidate", "file revised portrait or statement", [], [], "not later than seventh business day", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 3⟩, [⟨.procedure, "Secretary of State", "attempt contact by telephone or fax machine", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5", some 4⟩, [], true⟩,
    ⟨⟨x15, "5/a", some 5⟩, [⟨.power, "Secretary of State", "modify noncompliant portrait", ["no contact or no candidate revision"], [], "", "", "", [], ""⟩,
        ⟨.duty, "candidate", "pay modification expense prior to publication", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Secretary of State", "print portrait in voters' pamphlet", ["portrait cannot be modified"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5/b", some 6⟩, [⟨.prohibition, "Secretary of State", "print statement in voters' pamphlet", ["statement does not comply with 251.085"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5/c", some 7⟩, [⟨.duty, "Secretary of State", "edit statement to remove noncompliant language", ["statement does not comply with 251.049"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "6", some 8⟩, [⟨.effect, "portrait or statement", "printed as filed", ["Secretary fails to attempt timely contact"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "7", some 9⟩, [⟨.duty, "candidate", "make only revisions necessary to comply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "8", some 10⟩, [⟨.power, "Secretary of State", "define contact by rule", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s251_095 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [⟨.duty, "candidate", "pay $3,500 fee or submit 500 signatures", [], [], "at time materials are filed", "$3,500 fee or 500 signatures", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b", some 2⟩, [⟨.duty, "candidate", "pay $3,000 fee or submit 500 signatures", [], [], "at time materials are filed", "$3,000 fee or 500 signatures", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/c", some 3⟩, [⟨.duty, "candidate", "pay $2,500 fee or submit 300 signatures", [], [], "at time materials are filed", "$2,500 fee or 300 signatures", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/d", some 4⟩, [⟨.duty, "candidate", "pay $750 fee or submit 200 signatures", [], [], "at time materials are filed", "$750 fee or 200 signatures", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/e", some 5⟩, [⟨.duty, "candidate", "pay $600 fee or submit 200 signatures", [], [], "at time materials are filed", "$600 fee or 200 signatures", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/a", some 7⟩, [⟨.duty, "county clerk or Secretary", "verify petition signatures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/b", some 8⟩, [⟨.power, "Secretary of State", "establish signature verification procedures by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 9⟩, [⟨.duty, "candidate", "use allotted space for materials filed under 251.065", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "candidate", "exceed 325 words in statement", [], [], "", "maximum 325 words", "", [], ""⟩,
        ⟨.right, "candidate", "equal amount of space as other candidates", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Secretary of State", "prescribe allotted space size by rule", [], [], "", "at least 30 square inches", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9]⟩

noncomputable def c_s251_115 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.permission, "party officers", "file statement of arguments statewide", [], [], "120th to 70th day before general", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.permission, "party officers", "file statement of arguments on county basis", [], [], "120th to 70th day before general", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/a", some 3⟩, [⟨.duty, "party or assembly", "pay $1,200 fee or submit 500 signatures", [], [], "when statement is filed", "$1,200 or 500 signatures", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/b", some 4⟩, [⟨.duty, "party or assembly", "pay $600 fee or submit 300 signatures", [], [], "when statement is filed", "$600 or 300 signatures", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/c", some 5⟩, [⟨.duty, "county clerk or Secretary", "verify petition signatures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/d", some 6⟩, [⟨.power, "Secretary of State", "establish signature verification procedures by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 7⟩, [⟨.duty, "filer", "file statement using electronic filing system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5", some 8⟩, [⟨.power, "Secretary of State", "prescribe size of statements by rule", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "allot statewide party more space than nonstatewide", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6", some 9⟩, [⟨.definition, "active elector", "person whose registration is active under ORS 247.013", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s251_125 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.duty, "Secretary of State", "include boldfaced disclaimer in voters' pamphlet", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.duty, "Secretary of State", "include statement identifying provider of material", [], [], "", "", "bottom of each allotted space", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s251_135 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.permission, "filer", "withdraw material filed for voters' pamphlet", [], [], "on or before filing deadline", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.right, "fee payer", "receive refund from Secretary of State", ["refund request received on or before deadline"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Secretary of State", "include refunded material in voters' pamphlet", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s251_145 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.exemption, "voters' pamphlet materials", "inspection under public records law", [], [], "until fourth business day after deadline", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s251_155 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.prohibition, "court", "admit submitted material in suit against Secretary", [], [], "", "", "suit to restrain pamphlet publication", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s251_165 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], true⟩,
    ⟨⟨x22, "1/a", some 1⟩, [⟨.duty, "Secretary of State", "prepare candidate list with office designations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/b", some 2⟩, [⟨.duty, "Secretary of State", "prepare filed portraits and statements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/c", some 3⟩, [⟨.duty, "Secretary of State", "prepare measure information specified in ORS 251.185", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 4⟩, [⟨.duty, "Secretary of State", "prepare special election candidates, portraits, and statements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 5⟩, [⟨.duty, "Secretary of State", "compile, edit, prepare, index items for printing", [], [], "before delivery to printer", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s251_167 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], true⟩,
    ⟨⟨x23, "1/a", some 1⟩, [⟨.duty, "Secretary of State", "create and publish five common non-English languages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b", some 2⟩, [⟨.duty, "Secretary of State", "create and publish county 10 common languages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 3⟩, [], true⟩,
    ⟨⟨x23, "2/a", some 4⟩, [⟨.duty, "Secretary of State", "base language lists on best available data", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/b", some 5⟩, [⟨.duty, "Secretary of State", "include county estimated speaker counts on list", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/c", some 6⟩, [⟨.duty, "Secretary of State", "update language lists at least every five years", [], [], "at least once every 5 years", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 7⟩, [], true⟩,
    ⟨⟨x23, "3/a", some 8⟩, [], true⟩,
    ⟨⟨x23, "3/a/A", some 9⟩, [⟨.duty, "Secretary of State", "ensure state pamphlet translated into statewide languages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/a/B", some 10⟩, [⟨.duty, "Secretary of State", "ensure state pamphlet translated into 300+ languages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/a/C", some 11⟩, [⟨.duty, "Secretary of State", "ensure state pamphlet translated into previously listed languages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/b", some 12⟩, [], true⟩,
    ⟨⟨x23, "3/b/A", some 13⟩, [⟨.duty, "Secretary of State", "ensure county pamphlet translated into statewide languages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/b/B", some 14⟩, [⟨.duty, "Secretary of State", "ensure county pamphlet translated into 300+ languages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/b/C", some 15⟩, [⟨.duty, "Secretary of State", "ensure county pamphlet translated into previously listed languages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/c", some 16⟩, [⟨.duty, "Secretary of State", "make translations available on websites", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/d", some 19⟩, [⟨.duty, "Secretary of State", "prominently provide translation website address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 20⟩, [], true⟩,
    ⟨⟨x23, "4/a", some 21⟩, [⟨.duty, "Secretary of State", "ensure state pamphlet translated into top language", ["no non-English language reaches 300 speakers"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4/b", some 22⟩, [⟨.duty, "Secretary of State", "ensure county pamphlet translated into top language", ["no non-English language reaches 300 speakers"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5", some 23⟩, [], false⟩,
    ⟨⟨x23, "5/a", some 24⟩, [⟨.power, "Secretary of State", "adopt rules to implement section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5/b", some 25⟩, [⟨.appropriation, "Secretary of State", "responsible for all costs under section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 19, some 20, some 21, some 22, some 23, some 24, some 25]⟩

noncomputable def c_s251_170 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.procedure, "Secretary of State", "translate voters' pamphlets per section", [], [], "", "", "state or county voters' pamphlet", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [], true⟩,
    ⟨⟨x24, "2/a", some 2⟩, [⟨.duty, "Secretary of State", "professionally translate public official statements", [], [], "", "", "required languages", [], ""⟩], true⟩,
    ⟨⟨x24, "2/b", some 3⟩, [⟨.duty, "Secretary of State", "professionally translate measure ballot titles", [], [], "", "", "required languages", [], ""⟩], true⟩,
    ⟨⟨x24, "2/c", some 4⟩, [⟨.duty, "Secretary of State", "professionally translate measure explanatory statements", [], [], "", "", "required languages", [], ""⟩], true⟩,
    ⟨⟨x24, "2/d", some 5⟩, [⟨.duty, "Secretary of State", "professionally translate measure financial estimates", [], [], "", "", "required languages", [], ""⟩], true⟩,
    ⟨⟨x24, "2/e", some 6⟩, [⟨.duty, "Secretary of State", "professionally translate measure racial/ethnic impact statements", [], [], "", "", "required languages", [], ""⟩], true⟩,
    ⟨⟨x24, "2/f", some 7⟩, [⟨.duty, "Secretary of State", "professionally translate citizen panel measure statements", [], [], "", "", "required languages", [], ""⟩], true⟩,
    ⟨⟨x24, "2/g", some 8⟩, [⟨.duty, "Secretary of State", "professionally translate other public body measure statements", [], ["Legislative Assembly arguments", "s:required languages"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 9⟩, [], true⟩,
    ⟨⟨x24, "3/a", some 10⟩, [⟨.duty, "Secretary of State", "allow translated candidate statements on website", ["conditions in subparagraphs A to E met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3/a/A", some 11⟩, [], true⟩,
    ⟨⟨x24, "3/a/B", some 12⟩, [], true⟩,
    ⟨⟨x24, "3/a/C", some 13⟩, [], true⟩,
    ⟨⟨x24, "3/a/D", some 14⟩, [], true⟩,
    ⟨⟨x24, "3/a/E", some 15⟩, [], true⟩,
    ⟨⟨x24, "3/b", some 16⟩, [⟨.duty, "Secretary of State", "allow translated measure arguments on website", ["conditions in subparagraphs A to D met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3/b/A", some 17⟩, [], true⟩,
    ⟨⟨x24, "3/b/B", some 18⟩, [], true⟩,
    ⟨⟨x24, "3/b/C", some 19⟩, [], true⟩,
    ⟨⟨x24, "3/b/D", some 20⟩, [], true⟩,
    ⟨⟨x24, "3/c", some 21⟩, [⟨.duty, "Secretary of State", "allow translated party arguments on website", ["conditions in subparagraphs A to D met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3/c/A", some 22⟩, [], true⟩,
    ⟨⟨x24, "3/c/B", some 23⟩, [], true⟩,
    ⟨⟨x24, "3/c/C", some 24⟩, [], true⟩,
    ⟨⟨x24, "3/c/D", some 25⟩, [], true⟩,
    ⟨⟨x24, "3/d", some 26⟩, [⟨.duty, "Secretary of State", "allow translated legislative measure arguments on website", ["in top 10 spoken languages"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "4/a", some 28⟩, [⟨.effect, "voters' pamphlet translation", "need not be identical words; must match meaning", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "4/b", some 29⟩, [⟨.exemption, "voters' pamphlet translation", "exempt from chapter word count limitations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "5", some 30⟩, [⟨.permission, "county", "publish other translated pamphlet portions on website", [], [], "", "", "at county's own expense", [], ""⟩], true⟩,
    ⟨⟨x24, "6", some 31⟩, [], true⟩,
    ⟨⟨x24, "6/a", some 32⟩, [⟨.power, "Secretary of State", "adopt rules to implement section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "6/b", some 33⟩, [⟨.duty, "Secretary of State", "pay all costs to comply with section", [], ["subsection 5"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "7", some 34⟩, [⟨.definition, "statewide office", "named statewide executive and judicial offices", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 28, some 29, some 30, some 31, some 32, some 33, some 34]⟩

noncomputable def c_s251_173 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1/a", some 1⟩, [⟨.establishment, "Translation Advisory Council", "Translation Advisory Council established", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "appoint council members", [], [], "", "5 at-large and translator members", "", [], ""⟩,
        ⟨.power, "Secretary of State", "appoint additional translator members for common languages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/b", some 2⟩, [⟨.effect, "council member", "two-year term; maximum six years total", [], [], "", "2 years; max 6 years", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "appoint successor or reappoint member", [], [], "before term expires", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "appoint immediately on vacancy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/c", some 3⟩, [⟨.duty, "Secretary of State", "ensure geographic diversity of council members", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "confer with county commissioners before appointing translator", [], [], "prior to appointment", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/d", some 4⟩, [⟨.duty, "translator member", "be proficient in English and translated language", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/d/A", some 5⟩, [⟨.procedure, "translator member", "demonstrate proficiency via interpreter certification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/d/B", some 6⟩, [⟨.procedure, "translator member", "demonstrate proficiency via bachelor's degree or higher", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/d/C", some 7⟩, [⟨.procedure, "translator member", "demonstrate proficiency via written translation example", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/d/D", some 8⟩, [⟨.procedure, "translator member", "demonstrate proficiency via volunteer translation experience", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/a", some 10⟩, [⟨.duty, "council members", "elect one chairperson or two co-chairpersons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/b", some 11⟩, [⟨.effect, "majority of members", "constitutes quorum for business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/c", some 12⟩, [⟨.duty, "Translation Advisory Council", "meet at least once per calendar year", [], [], "", "at least once yearly", "", [], ""⟩,
        ⟨.permission, "Translation Advisory Council", "meet by telephone, video, or in person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/d", some 13⟩, [⟨.right, "council members", "compensation and expenses under ORS 292.495", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/e", some 14⟩, [⟨.duty, "Secretary of State", "provide clerical and necessary support services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 15⟩, [⟨.duty, "Secretary of State", "consult council and implement translation recommendations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3/a", some 16⟩, [], true⟩,
    ⟨⟨x25, "3/b", some 17⟩, [], true⟩,
    ⟨⟨x25, "3/c", some 18⟩, [], true⟩,
    ⟨⟨x25, "3/d", some 19⟩, [], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s251_175 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.duty, "Secretary of State", "mail voters' pamphlet to Oregon mailing addresses", [], ["subsection 2", "t:by 20th day before election"], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "use additional distribution means for electors", [], ["subsection 2"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.power, "Secretary of State", "prescribe distribution rules for nonstatewide special elections", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "mail pamphlet to active eligible electors", [], [], "by ballot mailing date", "", "", [], ""⟩,
        ⟨.permission, "Secretary of State", "specify other distribution methods by rule", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s251_185 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.duty, "Secretary of State", "print measure title, text, complaint procedures", [], [], "", "", "general or special election pamphlet", [], ""⟩], true⟩,
    ⟨⟨x27, "1/a", some 1⟩, [⟨.duty, "Secretary of State", "print measure number and ballot title", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/b", some 2⟩, [⟨.duty, "Secretary of State", "print measure financial estimates and statements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/c", some 3⟩, [⟨.duty, "Secretary of State", "print measure explanatory statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/d", some 4⟩, [⟨.duty, "Secretary of State", "print filed measure arguments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/e", some 5⟩, [⟨.duty, "Secretary of State", "print measure racial and ethnic impact statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/f", some 6⟩, [⟨.duty, "Secretary of State", "print citizen panel measure statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 7⟩, [⟨.duty, "Secretary of State", "include local and district measures if required", ["required under ORS 251.067"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 8⟩, [⟨.definition, "community college district", "meaning given in ORS 341.005", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s251_195 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.procedure, "Secretary of State", "format constitutional amendments with brackets and boldface", [], [], "", "", "voters' pamphlet", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s251_205 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [], true⟩,
    ⟨⟨x29, "1/a", some 1⟩, [⟨.definition, "proponents", "chief petitioners for initiated or referred measure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/b", some 2⟩, [⟨.definition, "proponents", "Senate President and House Speaker appointees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 3⟩, [⟨.duty, "five citizens", "form committee to prepare explanatory statement", [], [], "", "5 citizens", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 4⟩, [⟨.duty, "proponents of measure", "appoint two committee members and notify secretary", [], [], "by 120th day before election; a:2 members", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "appoint two members if proponents fail", [], [], "by 118th day before election; a:2 members", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 5⟩, [⟨.duty, "Secretary of State", "appoint two committee members from opponents", [], [], "by 118th day before election; a:2 members", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "5", some 6⟩, [⟨.duty, "four appointed members", "select fifth member and notify secretary", [], [], "by 111th day before election; a:1 member", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "appoint fifth member if not selected", [], [], "by 109th day before election; a:1 member", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "6", some 7⟩, [⟨.duty, "original appointing person", "fill vacancy and notify secretary", [], ["Secretary of State fills", "t:within two business days"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "7", some 8⟩, [⟨.permission, "legislative appointee", "disclose support or opposition to legislative measure", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "print legislative appointee disclosure in pamphlet", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "8", some 9⟩, [⟨.duty, "Legislative Policy and Research Committee", "provide administrative staff assistance to committee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "9", some 10⟩, [⟨.definition, "measure", "includes filed initiative petition for signature verification", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "initiative petition", "exempt from section if signatures insufficient", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s251_215 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.duty, "explanatory statement committee", "file impartial statement under 500 words", [], [], "by 99th day before election; a:max 500 words", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.duty, "Secretary of State", "hold public hearing in Salem on statement", [], [], "by 95th day before election", "", "", [], ""⟩,
        ⟨.right, "any person", "submit suggested changes orally or in writing", [], [], "at or before hearing", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 2⟩, [⟨.power, "explanatory statement committee", "file revised statement after considering suggestions", [], [], "by 90th day before election", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4", some 3⟩, [⟨.duty, "explanatory statement committee", "approve statement by at least three members", [], [], "", "at least 3 members", "", [], ""⟩,
        ⟨.procedure, "explanatory statement committee", "show only member dissents if nonconcurring", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "5", some 4⟩, [⟨.definition, "measure", "includes filed initiative petition for signature verification", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "initiative petition", "exempt from section if signatures insufficient", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s251_225 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.duty, "Legislative Counsel Committee", "electronically file explanatory statement under 500 words", [], [], "by deadline under ORS 251.215; a:max 500 words", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.effect, "Legislative Counsel Committee statement", "becomes official explanatory statement if none filed", ["no statement under ORS 251.215"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s251_230 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.procedure, "Secretary of State", "print measure without explanatory statement", ["no statement filed under 251.215 or 251.225"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s251_235 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [⟨.right, "dissatisfied person", "petition Supreme Court for different explanatory statement", [], [], "within five days after revision deadline", "", "", [], ""⟩,
        ⟨.duty, "Supreme Court", "review and certify statement to Secretary of State", ["petition filed and served timely"], [], "", "", "", [], ""⟩,
        ⟨.power, "Supreme Court", "allow oral argument on petition", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Supreme Court", "conduct review expeditiously", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "certified statement", "is explanatory statement printed in pamphlet", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [⟨.duty, "petitioner", "serve copy of petition on specified persons", [], [], "at time of petitioning", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x33, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x33, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x33, "2/d", some 5⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s251_245 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.permission, "Legislative Assembly", "have support argument printed in pamphlet", [], [], "", "", "legislative referred measure", [], ""⟩,
        ⟨.effect, "support argument", "size and length determined under ORS 251.255", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [⟨.duty, "joint legislative committee", "prepare and electronically file argument", [], [], "by 70th or 68th day; a:3 members", "", "", [], ""⟩,
        ⟨.exemption, "support argument", "no fee for including legislative argument", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s251_255 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.permission, "any person", "file argument supporting or opposing state measure", [], [], "120th to 70th/68th day before election", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/a", some 2⟩, [⟨.duty, "person filing argument", "pay $1,200 fee or submit 500-signature petition", [], [], "", "$1,200 fee or 500 signatures", "", [], ""⟩,
        ⟨.duty, "petition signer", "subscribe statement reading and agreeing with argument", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/b", some 3⟩, [⟨.duty, "county clerk or Secretary of State", "verify signatures on petition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/c", some 4⟩, [⟨.power, "Secretary of State", "adopt rules for verifying petition signatures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 5⟩, [⟨.duty, "person filing argument", "file using electronic filing system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "4", some 6⟩, [⟨.power, "Secretary of State", "establish size and length of arguments by rule", [], [], "", "max 325 words", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "apply same size and length limitations", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s251_260 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [⟨.duty, "Secretary of State", "review arguments for measure error or designation error", [], [], "within three business days", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x36, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x36, "2", some 3⟩, [⟨.duty, "Secretary of State", "attempt to contact filer regarding possible error", [], [], "by fifth business day after deadline", "", "", [], ""⟩,
        ⟨.permission, "contacted person", "file change to measure number or designation", [], [], "by seventh business day after deadline", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3", some 4⟩, [⟨.duty, "Secretary of State", "attempt contact by phone, email, fax, or rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "4", some 5⟩, [⟨.procedure, "Secretary of State", "print argument in voters' pamphlet as changed", ["person files change"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Secretary of State", "print argument as originally filed", ["unable to contact or no change filed"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s251_265 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [⟨.duty, "Secretary of State", "print argument author, organization, and stance on page", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s251_285 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [⟨.duty, "local district or county", "satisfy section requirements to include measure", ["measure to be in state pamphlet"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [], true⟩,
    ⟨⟨x38, "2/a", some 2⟩, [⟨.effect, "ballot title", "must be concise and impartial statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/b", some 3⟩, [⟨.effect, "explanatory statement", "must be impartial, simple and understandable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/c", some 4⟩, [⟨.duty, "county or district", "adopt ordinance with contested review procedure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/d", some 7⟩, [⟨.duty, "county or district", "adopt ordinance accepting typewritten arguments", [], [], "", "max 325 words", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/e", some 8⟩, [⟨.prohibition, "county or district", "require payment exceeding $300 or petition signatures", [], [], "", "max $300 or 1,000 signatures or 10%", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3", some 9⟩, [], true⟩,
    ⟨⟨x38, "3/a", some 10⟩, [⟨.procedure, "circuit court of county", "first and finally review county determination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3/b", some 11⟩, [⟨.procedure, "circuit court of administrative office", "first and finally review district determination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "4", some 12⟩, [], true⟩,
    ⟨⟨x38, "4/a", some 13⟩, [⟨.power, "governing body, council, or authority", "decide inclusion in voters' pamphlet", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "4/b", some 14⟩, [⟨.power, "chief petitioners", "decide inclusion for initiated or referred measure", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "chief petitioners", "file signed statement indicating decision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "4/b/A", some 15⟩, [⟨.procedure, "chief petitioners", "file statement with county clerk", [], [], "", "", "county measure", [], ""⟩], true⟩,
    ⟨⟨x38, "4/b/B", some 16⟩, [⟨.procedure, "chief petitioners", "file statement with executive officer", [], [], "", "", "metropolitan service district measure", [], ""⟩], true⟩,
    ⟨⟨x38, "4/b/C", some 17⟩, [⟨.procedure, "chief petitioners", "file statement with district elections authority", [], [], "", "", "community college district bond measure", [], ""⟩], true⟩,
    ⟨⟨x38, "4/c", some 18⟩, [⟨.power, "opposing political committee", "decide inclusion in voters' pamphlet", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "opposing political committee", "file signed statement indicating decision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "4/c/A", some 19⟩, [⟨.procedure, "opposing political committee", "file statement with county clerk", [], [], "", "", "county measure", [], ""⟩], true⟩,
    ⟨⟨x38, "4/c/B", some 20⟩, [⟨.procedure, "opposing political committee", "file statement with executive officer", [], [], "", "", "metropolitan service district measure", [], ""⟩], true⟩,
    ⟨⟨x38, "4/c/C", some 21⟩, [⟨.procedure, "opposing political committee", "file statement with district elections authority", [], [], "", "", "community college district bond measure", [], ""⟩], true⟩,
    ⟨⟨x38, "5", some 22⟩, [⟨.duty, "county or district", "file measure and materials with Secretary", [], [], "by 70th or 68th day", "", "", [], ""⟩,
        ⟨.duty, "county or district", "pay cost of including material in pamphlet", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "5/a", some 23⟩, [⟨.prohibition, "Secretary of State", "print material in pamphlet", [], ["judicial review filing time has passed"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "5/b", some 24⟩, [⟨.prohibition, "Secretary of State", "print material in pamphlet", [], ["properly filed materials are delivered"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "6", some 25⟩, [⟨.definition, "community college district", "has meaning given in ORS 341.005", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25]⟩

noncomputable def c_s251_295 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "", none⟩, [⟨.power, "Secretary of State", "supplement pamphlet by broadcast", [], [], "4 weeks before election", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "1", some 0⟩, [⟨.effect, "broadcast material", "may include ballot title or popular name", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [⟨.effect, "broadcast material", "may include number and ballot title form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "3", some 2⟩, [⟨.effect, "broadcast material", "may include summary of explanatory statements", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s251_305 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "", none⟩, [⟨.power, "county clerk", "prepare, print and distribute county pamphlet", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s251_315 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "1", some 0⟩, [], true⟩,
    ⟨⟨x41, "1/a", some 1⟩, [⟨.duty, "county clerk", "include elector qualification requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "1/b", some 2⟩, [⟨.duty, "county clerk", "include registration and update requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "1/c", some 3⟩, [⟨.duty, "county clerk", "include elector instructions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "1/d", some 4⟩, [⟨.duty, "county clerk", "include deposit locations and hours", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "1/e", some 5⟩, [⟨.duty, "county clerk", "include candidate portraits and statements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "1/f", some 6⟩, [⟨.duty, "county clerk", "include ballot titles, statements and arguments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "1/g/A", some 8⟩, [], true⟩,
    ⟨⟨x41, "1/g/A/i", some 9⟩, [⟨.duty, "county clerk", "include statements in English and 10 languages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "1/g/A/ii", some 10⟩, [⟨.duty, "county clerk", "include statement that electronic copy is available", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "1/g/A/iii", some 11⟩, [⟨.duty, "county clerk", "include website address to translated pamphlet", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "1/g/B", some 12⟩, [⟨.duty, "county clerk", "write statements so as clearly readable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "1/g/C", some 13⟩, [⟨.power, "Secretary of State", "adopt rules implementing paragraph", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "1/h", some 14⟩, [⟨.permission, "county clerk", "include other appropriate or necessary information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2", some 15⟩, [⟨.duty, "county clerk", "distribute pamphlet by ballot mailing deadline", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "3/a", some 17⟩, [⟨.prohibition, "county clerk or filing officer", "have name appear in official capacity", ["candidate in election"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "3/b", some 18⟩, [⟨.definition, "filing officer", "has meaning given in ORS 254.165", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 17, some 18]⟩

noncomputable def c_s251_325 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "1", some 0⟩, [⟨.power, "Secretary of State", "adopt schedule and procedures by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2", some 1⟩, [], true⟩,
    ⟨⟨x42, "2/a", some 2⟩, [⟨.duty, "candidate", "pay $100 fee to county clerk", ["office has salary or compensation"], [], "", "$100", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2/b", some 3⟩, [⟨.duty, "candidate", "pay $25 fee to county clerk", ["office has no salary or compensation"], [], "", "$25", "", [], ""⟩], true⟩,
    ⟨⟨x42, "3", some 4⟩, [], true⟩,
    ⟨⟨x42, "3/a", some 5⟩, [⟨.duty, "candidate", "pay $25 fee to county clerk", ["electors under 1,000", "city or county"], [], "", "$25", "", [], ""⟩], true⟩,
    ⟨⟨x42, "3/b", some 6⟩, [⟨.duty, "candidate", "pay $50 fee to county clerk", ["electors 1,000 to 9,999", "city or county"], [], "", "$50", "", [], ""⟩], true⟩,
    ⟨⟨x42, "3/c", some 7⟩, [⟨.duty, "candidate", "pay $100 fee to county clerk", ["electors 10,000 to 49,999", "city or county"], [], "", "$100", "", [], ""⟩], true⟩,
    ⟨⟨x42, "3/d", some 8⟩, [⟨.duty, "candidate", "pay $300 fee to county clerk", ["electors 50,000 or more", "city or county"], [], "", "$300", "", [], ""⟩], true⟩,
    ⟨⟨x42, "4", some 9⟩, [⟨.power, "Secretary of State", "adopt fee schedule for arguments by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "5", some 10⟩, [⟨.duty, "county clerk", "refund filing fee upon timely application", [], [], "by last day for filing", "", "", [], ""⟩,
        ⟨.prohibition, "county clerk", "include material when refund is made", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "6", some 11⟩, [⟨.definition, "electoral district", "county, city part, zone or subdistrict", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s251_335 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "1", some 0⟩, [⟨.definition, "district", "has meaning given in ORS 255.012", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2", some 1⟩, [⟨.permission, "candidate or agent", "file portrait and statement with clerk", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "candidate or agent", "comply with Secretary of State rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "3/a", some 3⟩, [⟨.permission, "candidate or agent", "file portrait and statement", [], [], "120th to 68th day before primary", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "3/b", some 4⟩, [⟨.permission, "candidate or agent", "file portrait and statement", [], [], "120th to 70th day before general", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "3/c", some 5⟩, [⟨.power, "Secretary of State", "establish filing date by rule", [], [], "", "", "vacancy or other election", [], ""⟩], true⟩,
    ⟨⟨x43, "4", some 6⟩, [⟨.prohibition, "county clerk", "accept filing not accompanied by fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "5", some 7⟩, [], true⟩,
    ⟨⟨x43, "5/a", some 8⟩, [⟨.duty, "county clerk", "include statement identifying person furnishing material", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "5/b", some 9⟩, [⟨.duty, "county clerk", "include boldfaced disclaimer of accuracy", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s251_345 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "", none⟩, [⟨.duty, "governing body", "submit explanatory statement on referred measure", [], [], "by date specified by Secretary", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s251_355 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "1", some 0⟩, [⟨.permission, "any person", "file typewritten argument with county clerk", [], [], "by date specified by rule", "", "", [], ""⟩,
        ⟨.prohibition, "county clerk", "accept argument without fee or petition", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "petition", "must contain required elector signatures", [], [], "", "at least 4% or 1,000", "", [], ""⟩,
        ⟨.duty, "petition signer", "subscribe to reading and agreeing statement", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "certify petition signatures under ORS 249.008", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "petitioner", "file petition with county clerk", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "2", some 1⟩, [⟨.duty, "county clerk", "include submitter name, organization, stance, disclaimer", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s251_365 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "1", some 0⟩, [⟨.power, "county clerk", "apportion pamphlet cost as election cost", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "reduce apportioned costs by revenue received", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2", some 1⟩, [⟨.duty, "county clerk", "apply excess revenue to reduce shared costs", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s251_375 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "", none⟩, [⟨.exemption, "special district", "ORS 251.365 does not apply", ["demonstrates inability to pay expenses"], [], "", "", "", [], ""⟩,
        ⟨.power, "county clerk", "apportion unpaid expenses among other districts", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s251_385 : Coverage :=
  ⟨x48, [
    ⟨⟨x48, "", none⟩, [⟨.definition, "electoral district", "county, city, or special district in county", [], [], "", "", "ORS 251.345 to 251.375", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s251_395 : Coverage :=
  ⟨x49, [
    ⟨⟨x49, "1", some 0⟩, [⟨.duty, "submitter", "consist only of words or numbers", [], [], "", "", "pamphlet statements and arguments", [], ""⟩], true⟩,
    ⟨⟨x49, "2", some 1⟩, [⟨.duty, "county clerk", "specify on instructions that material excludable", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s251_405 : Coverage :=
  ⟨x50, [
    ⟨⟨x50, "1", some 0⟩, [⟨.prohibition, "county clerk", "print endorsing name or title in pamphlet", [], ["subsection (2) applies"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "2", some 1⟩, [], true⟩,
    ⟨⟨x50, "2/a", some 2⟩, [⟨.permission, "county clerk", "print endorsing name or title", ["signed consent received by deadline"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "2/b", some 3⟩, [⟨.permission, "county clerk", "print endorsing name or title", ["prior public quote with source and date"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "3", some 4⟩, [], true⟩,
    ⟨⟨x50, "3/a", some 5⟩, [⟨.prohibition, "any person", "submit false signature", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "3/b", some 6⟩, [⟨.prohibition, "any person", "alter manner person designates name or title", [], ["revisions allowed under ORS 251.415"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s251_415 : Coverage :=
  ⟨x51, [
    ⟨⟨x51, "1", some 0⟩, [], true⟩,
    ⟨⟨x51, "1/a", some 1⟩, [⟨.duty, "county clerk", "reject obscene, profane or defamatory matter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "1/b", some 2⟩, [⟨.duty, "county clerk", "reject matter inciting hatred, abuse or violence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "1/c", some 3⟩, [⟨.duty, "county clerk", "reject matter not legally circulated by mail", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "2", some 4⟩, [⟨.effect, "author of statement", "not exempt from civil or criminal action", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "writer, signer, or offerer", "deemed author and publisher", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "3", some 5⟩, [], true⟩,
    ⟨⟨x51, "3/a", some 6⟩, [⟨.duty, "county clerk", "make reasonable attempts to notify submitter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "3/b", some 7⟩, [⟨.duty, "county clerk", "allow notified person to revise statement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s251_425 : Coverage :=
  ⟨x52, [
    ⟨⟨x52, "", none⟩, [⟨.duty, "candidate", "begin statement with required biographical summary", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s251_430 : Coverage :=
  ⟨x53, [
    ⟨⟨x53, "", none⟩, [⟨.exemption, "candidate materials and arguments", "exempt from public inspection temporarily", [], [], "until 4th business day after deadline", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s251_435 : Coverage :=
  ⟨x54, [
    ⟨⟨x54, "", none⟩, [⟨.effect, "submitted pamphlet material", "inadmissible in suit to enjoin publication", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s251_005, c_s251_008, c_s251_012, c_s251_014, c_s251_016, c_s251_022, c_s251_026, c_s251_046, c_s251_049, c_s251_055, c_s251_065, c_s251_067, c_s251_069, c_s251_075, c_s251_085, c_s251_087, c_s251_095, c_s251_115, c_s251_125, c_s251_135, c_s251_145, c_s251_155, c_s251_165, c_s251_167, c_s251_170, c_s251_173, c_s251_175, c_s251_185, c_s251_195, c_s251_205, c_s251_215, c_s251_225, c_s251_230, c_s251_235, c_s251_245, c_s251_255, c_s251_260, c_s251_265, c_s251_285, c_s251_295, c_s251_305, c_s251_315, c_s251_325, c_s251_335, c_s251_345, c_s251_355, c_s251_365, c_s251_375, c_s251_385, c_s251_395, c_s251_405, c_s251_415, c_s251_425, c_s251_430, c_s251_435]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s251_005, c_s251_008, c_s251_012, c_s251_014, c_s251_016, c_s251_022, c_s251_026, c_s251_046, c_s251_049, c_s251_055, c_s251_065, c_s251_067, c_s251_069, c_s251_075, c_s251_085, c_s251_087, c_s251_095, c_s251_115, c_s251_125, c_s251_135, c_s251_145, c_s251_155, c_s251_165, c_s251_167, c_s251_170, c_s251_173, c_s251_175, c_s251_185, c_s251_195, c_s251_205, c_s251_215, c_s251_225, c_s251_230, c_s251_235, c_s251_245, c_s251_255, c_s251_260, c_s251_265, c_s251_285, c_s251_295, c_s251_305, c_s251_315, c_s251_325].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s251_335, c_s251_345, c_s251_355, c_s251_365, c_s251_375, c_s251_385, c_s251_395, c_s251_405, c_s251_415, c_s251_425, c_s251_430, c_s251_435].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T251.N0
