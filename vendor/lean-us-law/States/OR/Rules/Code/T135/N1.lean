import UsLaw.Kernel.Norm
import States.OR.Code.T135.S0

namespace States.OR.Rules.Code.T135.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T135.«s135.770»
noncomputable abbrev x1 : Sec := States.OR.Code.T135.«s135.773»
noncomputable abbrev x2 : Sec := States.OR.Code.T135.«s135.775»
noncomputable abbrev x3 : Sec := States.OR.Code.T135.«s135.777»
noncomputable abbrev x4 : Sec := States.OR.Code.T135.«s135.779»
noncomputable abbrev x5 : Sec := States.OR.Code.T135.«s135.783»
noncomputable abbrev x6 : Sec := States.OR.Code.T135.«s135.785»
noncomputable abbrev x7 : Sec := States.OR.Code.T135.«s135.787»
noncomputable abbrev x8 : Sec := States.OR.Code.T135.«s135.789»
noncomputable abbrev x9 : Sec := States.OR.Code.T135.«s135.791»
noncomputable abbrev x10 : Sec := States.OR.Code.T135.«s135.793»
noncomputable abbrev x11 : Sec := States.OR.Code.T135.«s135.805»
noncomputable abbrev x12 : Sec := States.OR.Code.T135.«s135.815»
noncomputable abbrev x13 : Sec := States.OR.Code.T135.«s135.825»
noncomputable abbrev x14 : Sec := States.OR.Code.T135.«s135.835»
noncomputable abbrev x15 : Sec := States.OR.Code.T135.«s135.845»
noncomputable abbrev x16 : Sec := States.OR.Code.T135.«s135.855»
noncomputable abbrev x17 : Sec := States.OR.Code.T135.«s135.857»
noncomputable abbrev x18 : Sec := States.OR.Code.T135.«s135.865»
noncomputable abbrev x19 : Sec := States.OR.Code.T135.«s135.873»
noncomputable abbrev x20 : Sec := States.OR.Code.T135.«s135.881»
noncomputable abbrev x21 : Sec := States.OR.Code.T135.«s135.886»
noncomputable abbrev x22 : Sec := States.OR.Code.T135.«s135.891»
noncomputable abbrev x23 : Sec := States.OR.Code.T135.«s135.893»
noncomputable abbrev x24 : Sec := States.OR.Code.T135.«s135.896»
noncomputable abbrev x25 : Sec := States.OR.Code.T135.«s135.898»
noncomputable abbrev x26 : Sec := States.OR.Code.T135.«s135.901»
noncomputable abbrev x27 : Sec := States.OR.Code.T135.«s135.925»
noncomputable abbrev x28 : Sec := States.OR.Code.T135.«s135.941»
noncomputable abbrev x29 : Sec := States.OR.Code.T135.«s135.942»
noncomputable abbrev x30 : Sec := States.OR.Code.T135.«s135.943»
noncomputable abbrev x31 : Sec := States.OR.Code.T135.«s135.948»
noncomputable abbrev x32 : Sec := States.OR.Code.T135.«s135.949»
noncomputable abbrev x33 : Sec := States.OR.Code.T135.«s135.951»
noncomputable abbrev x34 : Sec := States.OR.Code.T135.«s135.953»
noncomputable abbrev x35 : Sec := States.OR.Code.T135.«s135.955»
noncomputable abbrev x36 : Sec := States.OR.Code.T135.«s135.957»
noncomputable abbrev x37 : Sec := States.OR.Code.T135.«s135.959»
noncomputable abbrev x38 : Sec := States.OR.Code.T135.«s135.970»
noncomputable abbrev x39 : Sec := States.OR.Code.T135.«s135.973»
noncomputable abbrev x40 : Sec := States.OR.Code.T135.«s135.980»
noncomputable abbrev x41 : Sec := States.OR.Code.T135.«s135.983»
noncomputable abbrev x42 : Sec := States.OR.Code.T135.«s135.985»
noncomputable abbrev x43 : Sec := States.OR.Code.T135.«s135.990»

noncomputable def c_s135_770 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.prohibition, "sheriff", "release adult in custody pending proceeding or appeal", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s135_773 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.duty, "district attorney", "obtain and furnish certified commitment order to court", [], [], "", "", "proceedings under ORS 135.760 to 135.773", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s135_775 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.purpose, "party states", "expeditious disposition of untried charges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "a", some 0⟩, [⟨.definition, "State", "US state, territory, DC, Puerto Rico", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "b", some 1⟩, [⟨.definition, "Sending state", "state where prisoner is incarcerated", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "c", some 2⟩, [⟨.definition, "Receiving state", "state where trial is to be had", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "d", some 3⟩, [⟨.definition, "Department of Corrections institution", "institution operated by Department of Corrections", [], [], "", "", "Oregon", [], ""⟩], true⟩,
    ⟨⟨x2, "_1", some 4⟩, [], true⟩,
    ⟨⟨x2, "_1/a", some 5⟩, [⟨.duty, "receiving state", "bring prisoner to trial within 180 days", [], [], "within 180 days after notice", "", "", [], ""⟩,
        ⟨.power, "court having jurisdiction", "grant necessary or reasonable continuance", ["good cause shown in open court"], [], "", "", "", [], ""⟩,
        ⟨.duty, "appropriate official having custody", "furnish certificate regarding prisoner's commitment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "_1/b", some 6⟩, [⟨.duty, "prisoner", "send notice and request to warden", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "warden or official", "forward notice and certificate", [], [], "", "", "registered or certified mail", [], ""⟩], true⟩,
    ⟨⟨x2, "_1/c", some 7⟩, [⟨.duty, "warden or official", "inform prisoner of detainer and rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "_1/d", some 8⟩, [⟨.effect, "request for final disposition", "operates on all untried detainers from state", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "warden or official", "notify all prosecuting officers and courts", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "dismiss untried charges with prejudice", ["trial not had prior to return"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "_1/e", some 9⟩, [⟨.effect, "request for final disposition", "deemed waiver of extradition and consents", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "court", "impose concurrent sentence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "_1/f", some 10⟩, [⟨.effect, "escape from custody", "voids request for final disposition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "_2", some 11⟩, [], true⟩,
    ⟨⟨x2, "_2/a", some 12⟩, [⟨.right, "officer of jurisdiction", "obtain temporary custody of incarcerated prisoner", [], [], "", "", "", [], ""⟩,
        ⟨.power, "governor of sending state", "disapprove request for temporary custody", [], [], "within 30 days after receipt", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "_2/b", some 13⟩, [⟨.duty, "authorities having custody", "furnish certificate and notices of request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "_2/c", some 14⟩, [⟨.duty, "receiving state", "commence trial within 120 days", [], [], "within 120 days of arrival", "", "", [], ""⟩,
        ⟨.power, "court having jurisdiction", "grant necessary or reasonable continuance", ["good cause shown in open court"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "_2/d", some 15⟩, [⟨.right, "prisoner", "contest legality of delivery", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "prisoner", "oppose delivery for lack of consent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "_2/e", some 16⟩, [⟨.duty, "court", "dismiss charges with prejudice", ["no trial prior to return"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "_3", some 17⟩, [], true⟩,
    ⟨⟨x2, "_3/a", some 18⟩, [⟨.duty, "appropriate authority in sending state", "offer temporary custody of prisoner", [], [], "", "", "", [], ""⟩,
        ⟨.right, "appropriate authority in receiving state", "temporary custody of federal prisoner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "_3/b", some 19⟩, [], true⟩,
    ⟨⟨x2, "_3/b/1", some 20⟩, [⟨.duty, "officer accepting custody", "present identification and evidence of authority", [], [], "upon demand", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "_3/b/2", some 21⟩, [⟨.duty, "officer accepting custody", "present certified copy of accusatory instrument", [], [], "upon demand", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "_3/c", some 22⟩, [⟨.duty, "appropriate court", "dismiss indictment with prejudice", ["custody refused or trial untimely"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "_3/d", some 23⟩, [⟨.effect, "temporary custody", "limited to prosecution of detainer charges", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "receiving state", "hold prisoner in suitable facility", [], ["attendance at court or transport"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "_3/e", some 24⟩, [⟨.duty, "receiving state", "return prisoner to sending state", [], [], "earliest practicable time", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "_3/f", some 25⟩, [⟨.effect, "time being served", "continues to run during temporary custody", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "_3/g", some 26⟩, [⟨.effect, "prisoner in temporary custody", "deemed in custody of sending state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "_3/h", some 27⟩, [⟨.duty, "receiving state", "pay costs of transport, care, return", [], ["supplementary agreement provides otherwise"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "_4", some 28⟩, [], true⟩,
    ⟨⟨x2, "_4/a", some 29⟩, [⟨.effect, "time periods in Articles III, IV", "tolled while prisoner unable to stand", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "_4/b", some 30⟩, [⟨.exemption, "person with mental illness", "exempt from agreement provisions and remedies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "_5", some 31⟩, [⟨.duty, "each state party", "designate officer to promulgate rules", [], [], "", "", "", [], ""⟩,
        ⟨.power, "designated officer", "promulgate rules jointly with other states", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "_6", some 32⟩, [⟨.effect, "Agreement on Detainers", "effective when enacted into law", [], [], "", "", "", [], ""⟩,
        ⟨.power, "state party", "withdraw by repealing agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "_7", some 33⟩, [⟨.other, "party states", "provisions shall be severable", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33]⟩

noncomputable def c_s135_777 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.definition, "appropriate court", "court of this state with criminal jurisdiction", [], [], "", "", "Oregon", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s135_779 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.duty, "courts, agencies, and employees", "enforce Agreement on Detainers and cooperate", [], [], "", "", "Oregon", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s135_783 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.effect, "escape in another state", "offense punishable as escape from Oregon", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s135_785 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.duty, "official in charge of institution", "surrender custody of adult when required", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s135_787 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.power, "Governor", "appoint administrator under Article VII", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s135_789 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.duty, "authorities having custody", "notify prisoner and Governor of custody request", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "authorities having custody", "advise prisoner in writing of rights", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s135_791 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.duty, "district attorney", "give written notice and summary to Governor", [], [], "promptly upon receipt of request", "", "", [], ""⟩,
        ⟨.duty, "Governor", "send written direction to district attorney", [], [], "within 10 days after receiving", "", "", [], ""⟩,
        ⟨.effect, "decision of Governor", "final", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "district attorney", "act as directed by Governor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s135_793 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.duty, "officer desiring prisoner's return", "give written notice and summary to Governor", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Governor", "send written direction approving or disapproving", [], [], "within 10 days after receiving", "", "", [], ""⟩,
        ⟨.prohibition, "officer desiring return", "seek court approval prior to Governor approval", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s135_805 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.effect, "ORS 135.805 to 135.873", "apply to criminal prosecutions in record courts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [], true⟩,
    ⟨⟨x11, "2/a", some 2⟩, [⟨.definition, "disclose", "provide copy of material", [], ["protective order or law prohibiting disclosure"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/b", some 3⟩, [⟨.definition, "disclose", "provide opportunity to inspect and photograph evidence", [], ["protective order or law prohibiting disclosure"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/c", some 4⟩, [⟨.definition, "disclose", "provide opportunity for nondestructive independent testing", [], ["protective order or law prohibiting disclosure"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 5⟩, [⟨.exemption, "depictions of child sexually explicit conduct", "exempt from subsection (2)(a) disclosure", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s135_815 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [⟨.duty, "district attorney", "disclose witness names addresses numbers statements", [], ["ORS 135.855", "ORS 135.873"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [⟨.duty, "district attorney", "disclose statements made by defendant or codefendant", [], ["ORS 135.855", "ORS 135.873"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/c", some 3⟩, [⟨.duty, "district attorney", "disclose expert reports and examination results", [], ["ORS 135.855", "ORS 135.873"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x12, "1/d/A", some 5⟩, [⟨.duty, "district attorney", "disclose documents and objects intended for trial", [], ["ORS 135.855", "ORS 135.873"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/d/B", some 6⟩, [⟨.duty, "district attorney", "disclose documents and objects obtained from defendant", [], ["ORS 135.855", "ORS 135.873"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/e", some 7⟩, [⟨.duty, "district attorney", "disclose witness criminal convictions and make effort", [], ["ORS 135.855", "ORS 135.873"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/f", some 8⟩, [⟨.duty, "district attorney", "disclose known prior convictions of defendant", [], ["ORS 135.855", "ORS 135.873"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/g", some 9⟩, [], true⟩,
    ⟨⟨x12, "1/g/A", some 10⟩, [⟨.duty, "district attorney", "disclose information tending to exculpate defendant", [], ["ORS 135.855", "ORS 135.873"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/g/B", some 11⟩, [⟨.duty, "district attorney", "disclose information tending to negate or mitigate", [], ["ORS 135.855", "ORS 135.873"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/g/C", some 12⟩, [⟨.duty, "district attorney", "disclose information tending to impeach trial witness", [], ["ORS 135.855", "ORS 135.873"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/a", some 14⟩, [], true⟩,
    ⟨⟨x12, "2/a/A", some 15⟩, [⟨.duty, "district attorney", "disclose exculpatory material whether recorded or writing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/a/B", some 16⟩, [⟨.duty, "district attorney", "disclose exculpatory material without delay", [], [], "prior to guilty plea or upon discovery", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/b", some 17⟩, [], true⟩,
    ⟨⟨x12, "2/b/A", some 18⟩, [⟨.other, "subsection (1)(g)", "does not expand officer personnel file disclosure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/b/B", some 19⟩, [⟨.other, "subsection (1)(g)", "does not impose obligations beyond Constitutions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 20⟩, [], true⟩,
    ⟨⟨x12, "3/a", some 21⟩, [⟨.duty, "district attorney", "disclose police reports relating to DUII offense", [], ["ORS 135.855", "ORS 135.873"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/b", some 22⟩, [⟨.duty, "district attorney", "disclose reports relating to test results", [], ["ORS 135.855", "ORS 135.873"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/c", some 23⟩, [⟨.duty, "district attorney", "disclose copy of implied consent form", [], ["ORS 135.855", "ORS 135.873"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/d", some 24⟩, [⟨.duty, "district attorney", "disclose operator checklist for test", [], ["ORS 135.855", "ORS 135.873"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/a", some 26⟩, [⟨.duty, "district attorney", "disclose required information excluding personal identifiers", ["defendant not represented by lawyer"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/b", some 27⟩, [⟨.duty, "district attorney", "disclose victim and witness personal identifiers", ["trial court orders disclosure"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/b/A", some 28⟩, [⟨.procedure, "trial court", "order disclosure of personal identifiers", ["defendant requested information"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/b/B/i", some 30⟩, [⟨.procedure, "trial court", "order disclosure of personal identifiers", ["victim or witness business without harm risk"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/b/B/ii", some 31⟩, [⟨.procedure, "trial court", "order disclosure of personal identifiers", ["need cannot reasonably be met otherwise"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5/a", some 33⟩, [⟨.prohibition, "defendant's lawyer or representative", "disclose victim or witness personal identifiers", [], ["authorized by trial court"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5/b", some 34⟩, [⟨.duty, "trial court", "order lawyer to disclose personal identifiers", ["requested, refused, and need unmet otherwise"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5/b/A", some 35⟩, [], true⟩,
    ⟨⟨x12, "5/b/B", some 36⟩, [], true⟩,
    ⟨⟨x12, "5/b/C", some 37⟩, [], true⟩,
    ⟨⟨x12, "6", some 38⟩, [], true⟩,
    ⟨⟨x12, "6/a", some 39⟩, [], true⟩,
    ⟨⟨x12, "6/a/A", some 40⟩, [⟨.definition, "personal identifiers", "witness address, phone, SSN, birthdate, account numbers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "6/a/B", some 41⟩, [⟨.definition, "personal identifiers", "victim identifiers including email and social media", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "6/b", some 42⟩, [⟨.definition, "representative of the lawyer", "meaning given in ORS 40.225", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "6/c", some 43⟩, [⟨.definition, "represented defendant", "defendant represented by lawyer in criminal action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "6/d", some 44⟩, [⟨.definition, "social media", "meaning given in ORS 659A.330", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 26, some 27, some 28, some 30, some 31, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44]⟩

noncomputable def c_s135_825 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [], true⟩,
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "district attorney", "disclose occurrence of search or seizure", [], ["ORS 135.855", "ORS 135.873"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.duty, "district attorney", "disclose search details and statements obtained", ["written request by defense"], ["ORS 135.855", "ORS 135.873"], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s135_835 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [], true⟩,
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "defense", "disclose witness names, addresses, and statements", [], ["ORS 135.855", "ORS 135.873"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.duty, "defense", "disclose expert reports and test results", [], ["ORS 135.855", "ORS 135.873"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.duty, "defense", "disclose tangible objects intended for trial", [], ["ORS 135.855", "ORS 135.873"], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s135_845 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "disclosing party", "perform disclosure obligations as soon as practicable", [], [], "following filing of accusatory instrument", "", "", [], ""⟩,
        ⟨.power, "court", "supervise exercise of discovery", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.duty, "party", "promptly notify other party of additional material", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s135_855 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [⟨.exemption, "opinions theories or conclusions", "not subject to criminal discovery", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b", some 2⟩, [⟨.exemption, "confidential informant identity", "not subject to criminal discovery", ["identity secret and rights not infringed"], ["witnesses to be produced at trial"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/c", some 3⟩, [⟨.exemption, "grand jury testimony transcripts or recordings", "not subject to criminal discovery", [], ["statements made by defendant"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/d", some 4⟩, [⟨.exemption, "instrument schematics, source codes or software", "not subject to criminal discovery", ["not in actual possession of state"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 5⟩, [⟨.duty, "disclosing party", "disclose discoverable parts of material", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s135_857 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "district attorney", "disclose defendant's discovery to collision victims", ["automobile collision DUII prosecution", "request"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "district attorney", "make available at disclosure or as practicable", [], [], "", "", "", [], ""⟩,
        ⟨.power, "district attorney", "impose reasonable conditions to prevent trial interference", [], [], "", "", "", [], ""⟩,
        ⟨.power, "district attorney", "apply for order requiring compliance with conditions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [], true⟩,
    ⟨⟨x17, "2/a", some 2⟩, [⟨.definition, "district attorney", "meaning given in ORS 131.005", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/b", some 3⟩, [⟨.definition, "drug", "meaning given in ORS 475.005", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s135_865 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.power, "court", "order inspection, continuance, or evidentiary sanctions", ["breach of discovery duty"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s135_873 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], true⟩,
    ⟨⟨x19, "1/a", some 1⟩, [⟨.definition, "local government", "meaning given in ORS 174.116", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b", some 2⟩, [⟨.definition, "sexual offense", "includes sex crime under ORS 163A.005", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/c", some 3⟩, [⟨.definition, "state government", "meaning given in ORS 174.111", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/d", some 4⟩, [⟨.definition, "victim", "meaning given in ORS 131.007", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 5⟩, [⟨.power, "court", "order disclosures denied, restricted, or deferred", ["showing of good cause"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 6⟩, [⟨.power, "court", "permit showing of good cause in camera", ["request of any party"], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "make record of in camera proceedings", ["showing permitted in camera"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 7⟩, [⟨.duty, "court", "seal and preserve in camera record", ["order granting relief after in camera showing"], [], "", "", "", [], ""⟩,
        ⟨.power, "trial court", "unseal matters previously sealed", [], ["order entered under subsection (5) or (6)"], "after case concluded", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "5", some 8⟩, [⟨.duty, "court", "enter protective order prohibiting copying explicit info", ["request of district attorney or victim"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6", some 9⟩, [⟨.duty, "court", "enter protective order prohibiting copying victim recording", ["request of district attorney or victim"], ["court finds good cause otherwise"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "7", some 10⟩, [⟨.permission, "any person", "copy or disseminate protected material for discovery", [], ["protective order under (5) or (6)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "7/a", some 11⟩, [⟨.permission, "any person", "copy or disseminate for discovery", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "7/b", some 12⟩, [⟨.permission, "any person", "copy or disseminate for evidence in proceedings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "7/c", some 13⟩, [⟨.permission, "any person", "copy or disseminate for expert examination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "7/d", some 14⟩, [⟨.permission, "any person", "copy or disseminate to parties' attorneys or agents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "7/e", some 15⟩, [⟨.permission, "any person", "copy or disseminate to state agency for statutory duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "8", some 16⟩, [⟨.power, "court", "order victim provided copy of protected materials", ["request of victim"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s135_881 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [], true⟩,
    ⟨⟨x20, "1", some 0⟩, [⟨.definition, "district attorney", "meaning given in ORS 131.005", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.definition, "diversion", "referral to supervised program prior to adjudication", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.definition, "diversion agreement", "formal terms to have charges dismissed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 3⟩, [], true⟩,
    ⟨⟨x20, "4/a", some 4⟩, [⟨.definition, "servicemember", "active military, reserve, or National Guard member", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4/b/A", some 6⟩, [⟨.definition, "servicemember", "veteran of military, reserves, or National Guard", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4/b/B", some 7⟩, [⟨.definition, "servicemember", "veteran receiving qualifying discharge", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 6, some 7]⟩

noncomputable def c_s135_886 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.power, "district attorney", "propose diversion agreement to defendant", ["charges filed", "not DUII", "factors considered"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "district attorney", "offer diversion agreement under this section", ["defendant charged with DUII"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [], true⟩,
    ⟨⟨x21, "2/a", some 2⟩, [⟨.duty, "district attorney", "consider nature of offense", [], ["subsection (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/b", some 3⟩, [⟨.duty, "district attorney", "consider special characteristics or difficulties of offender", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/c", some 4⟩, [⟨.duty, "district attorney", "consider whether defendant is first-time offender", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/d", some 5⟩, [⟨.duty, "district attorney", "consider probability defendant cooperates with alternative treatment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/e", some 6⟩, [⟨.duty, "district attorney", "consider appropriateness of available program to offender", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/f", some 7⟩, [⟨.duty, "district attorney", "consider impact of diversion upon community", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/g", some 8⟩, [⟨.duty, "district attorney", "consider law enforcement agency recommendations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/h", some 9⟩, [⟨.duty, "district attorney", "consider victim recommendations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/i", some 10⟩, [⟨.duty, "district attorney", "consider provisions for restitution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/j", some 11⟩, [⟨.duty, "district attorney", "consider any mitigating circumstances", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 12⟩, [⟨.duty, "district attorney", "consider subsection (2) factors for servicemember", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/a", some 13⟩, [⟨.prohibition, "district attorney", "offer diversion to servicemember", ["offense involved serious physical injury"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/b", some 14⟩, [⟨.prohibition, "district attorney", "offer diversion to servicemember", ["Class A or B felony with injury"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/c", some 15⟩, [⟨.prohibition, "district attorney", "offer diversion to servicemember", ["specified sex offenses"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/d", some 16⟩, [⟨.prohibition, "district attorney", "offer diversion to servicemember", ["domestic violence while subject to protective order"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 17⟩, [], true⟩,
    ⟨⟨x21, "4/a", some 18⟩, [⟨.definition, "physical injury and serious physical injury", "meanings given in ORS 161.015", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4/b", some 19⟩, [], true⟩,
    ⟨⟨x21, "4/b/A", some 20⟩, [⟨.definition, "protective order", "specified statutory restraining or protective orders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4/b/B", some 21⟩, [⟨.definition, "protective order", "no-contact condition of release, probation, or parole", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s135_891 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.effect, "diversion agreement", "criminal charges dismissed with prejudice upon fulfillment", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "diversion agreement", "specifically include waiver of speedy trial", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "diversion agreement", "include admissions, stipulations, restitution, costs, or programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.duty, "defendant", "pay program fee of $100", [], [], "", "$100", "", [], ""⟩,
        ⟨.power, "court", "waive fee or allow installments", ["indigent defendant"], [], "", "", "", [], ""⟩,
        ⟨.duty, "court clerk", "deposit circuit court fee in Criminal Fine Account", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "municipal or justice court", "forward $35 to Revenue and remainder locally", [], [], "", "$35", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s135_893 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.definition, "cannabinoid terms", "meanings given in ORS 475C.777", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.duty, "district attorney or court", "impose cannabis diversion conditions like prescription drugs", ["person holds registry identification card"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s135_896 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.duty, "court", "stay criminal proceedings for definite period", ["diversion offered and agreed with counsel"], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "limit stay to 270 days", ["felony charge"], ["ORS 135.898", "subsection (2)"], "", "270 days", "", [], ""⟩,
        ⟨.duty, "court", "limit stay to 180 days", ["misdemeanor charge"], ["ORS 135.898", "subsection (2)"], "", "180 days", "", [], ""⟩,
        ⟨.duty, "court", "resume criminal proceedings", ["defendant declines diversion"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.right, "defendant", "request extension of diversion stay", [], [], "prior to end of stay", "up to 270 or 180 days", "", [], ""⟩,
        ⟨.duty, "court", "order extension of stay for approved period", ["district attorney approves extension"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s135_898 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.duty, "diversion agreement", "require guilty or no contest plea", ["servicemember diversion involving domestic violence"], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "stay criminal proceedings up to two years", ["servicemember agrees and enters plea"], [], "", "up to 2 years", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s135_901 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.duty, "district attorney", "terminate diversion", ["divertee failed terms of agreement"], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "resume criminal proceedings", ["district attorney terminates diversion"], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "consider partial fulfillment at sentencing", ["former divertee adjudicated guilty"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.duty, "court", "dismiss criminal charges with prejudice", ["district attorney informs terms fulfilled"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [⟨.duty, "Department of Justice", "keep diversion record and provide to prosecutors", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s135_925 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.definition, "bad check diversion program", "program established under subsection (2)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.power, "district attorney", "establish bad check diversion program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 2⟩, [⟨.duty, "district attorney", "determine appropriateness of case for diversion", ["diversion program established", "bad check case received"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3/a", some 3⟩, [⟨.duty, "district attorney", "consider amount of bad check", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3/b", some 4⟩, [⟨.duty, "district attorney", "consider criminal record and diversion history", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3/c", some 5⟩, [⟨.duty, "district attorney", "consider number of alleged check violations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3/d", some 6⟩, [⟨.duty, "district attorney", "consider whether check charges are pending", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3/e", some 7⟩, [⟨.duty, "district attorney", "consider evidence of intent to defraud", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4", some 8⟩, [⟨.duty, "district attorney", "send notice to alleged violator", ["case referred to diversion program"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4/a", some 9⟩, [⟨.duty, "district attorney", "include check date and amount in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4/b", some 10⟩, [⟨.duty, "district attorney", "include payee name in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4/c", some 11⟩, [⟨.duty, "district attorney", "include deadline for contacting district attorney", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4/d", some 12⟩, [⟨.duty, "district attorney", "include penalty for ORS 165.065 violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "5", some 13⟩, [⟨.power, "district attorney", "agree to forgo prosecution for diversion", [], [], "within six-month period", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "5/a", some 14⟩, [⟨.procedure, "alleged violator", "complete check writing class", [], [], "within six-month period", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "5/b", some 15⟩, [⟨.procedure, "alleged violator", "make full restitution to payee", [], [], "within six-month period", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "5/c", some 16⟩, [⟨.procedure, "alleged violator", "pay collection fee under subsection (6)", [], [], "within six-month period", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "6", some 17⟩, [⟨.power, "district attorney", "collect fee for processing bad check", [], [], "", "up to $35 plus actual charges", "", [], ""⟩], true⟩,
    ⟨⟨x27, "7", some 18⟩, [⟨.prohibition, "district attorney", "require admission of guilt for diversion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "8", some 19⟩, [], true⟩,
    ⟨⟨x27, "8/a", some 20⟩, [⟨.prohibition, "court", "admit eligibility statements in check action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "8/b", some 21⟩, [⟨.prohibition, "court", "admit post-eligibility statements in check action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "8/c", some 22⟩, [⟨.prohibition, "court", "admit participation statements in check action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "8/d", some 23⟩, [⟨.prohibition, "court", "admit diversion participation info in check action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "9", some 24⟩, [⟨.prohibition, "district attorney", "authorize private entity using DA insignia", [], [], "", "", "debt collection in diversion program", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24]⟩

noncomputable def c_s135_941 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [], true⟩,
    ⟨⟨x28, "1", some 0⟩, [⟨.duty, "local public safety coordinating council", "establish early disposition programs", [], [], "", "", "nonperson offenses and probation violations", [], ""⟩], true⟩,
    ⟨⟨x28, "1/a", some 1⟩, [⟨.definition, "nonperson offense", "offense other than Class A/B felony", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/b", some 2⟩, [⟨.definition, "nonperson offense", "offense other than person felony/misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 3⟩, [⟨.power, "local public safety coordinating council", "establish early disposition programs for others", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s135_942 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [], true⟩,
    ⟨⟨x29, "1", some 0⟩, [⟨.purpose, "early disposition program", "hold offenders accountable for their actions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.purpose, "early disposition program", "ensure prompt resolution of criminal matters", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 2⟩, [⟨.purpose, "early disposition program", "protect rights of public and offender", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 3⟩, [⟨.purpose, "early disposition program", "maximize community resources for alternative sanctions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "5", some 4⟩, [⟨.purpose, "early disposition program", "reduce criminal justice system costs", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s135_943 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [], true⟩,
    ⟨⟨x30, "1", some 0⟩, [⟨.duty, "early disposition program", "provide written eligibility criteria", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.duty, "early disposition program", "provide victim notification and appearance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 2⟩, [⟨.duty, "early disposition program", "provide legal representation and discovery process", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4", some 3⟩, [⟨.duty, "early disposition program", "provide evaluation criteria and evaluation schedule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4/a", some 4⟩, [⟨.duty, "early disposition program", "address cost avoidance in evaluation criteria", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4/b", some 5⟩, [⟨.duty, "early disposition program", "address cost savings in evaluation criteria", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4/c", some 6⟩, [⟨.duty, "early disposition program", "address outcomes in evaluation criteria", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s135_948 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1/a", some 1⟩, [⟨.power, "district attorney", "offer agreed disposition to probationer", [], [], "at first appearance for violation", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/b", some 2⟩, [⟨.effect, "offer and agreed disposition recommendation", "expire upon completion of appearance", [], ["extended by court"], "", "", "", [], ""⟩,
        ⟨.prohibition, "court", "extend offer beyond 7 or 21 days", [], ["good cause"], "", "7 days misdemeanor, 21 felony", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 3⟩, [⟨.duty, "court", "advise parties and allow admission withdrawal", ["agreed recommendation determined inappropriate"], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3]⟩

noncomputable def c_s135_949 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.other, "state", "other early disposition programs permitted", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s135_951 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [⟨.power, "law enforcement and prosecutors", "consider mediation availability and effectiveness", [], [], "", "", "", [], ""⟩,
        ⟨.power, "law enforcement and prosecutors", "propose mediation through qualified program", ["in interests of justice and benefit"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [], true⟩,
    ⟨⟨x33, "2/a", some 2⟩, [⟨.duty, "law enforcement and prosecutors", "consider nature of offense for mediation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2/b", some 3⟩, [⟨.duty, "law enforcement and prosecutors", "consider offender and victim special characteristics", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2/c", some 4⟩, [⟨.duty, "law enforcement and prosecutors", "consider prior mediation participation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2/d", some 5⟩, [⟨.duty, "law enforcement and prosecutors", "consider probability of cooperation and benefit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2/e", some 6⟩, [⟨.duty, "law enforcement and prosecutors", "consider recommendations of victim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2/f", some 7⟩, [⟨.duty, "law enforcement and prosecutors", "consider qualified mediation program availability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2/g", some 8⟩, [⟨.duty, "law enforcement and prosecutors", "consider mediation impact on community", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2/h", some 9⟩, [⟨.duty, "law enforcement and prosecutors", "consider recommendations of law enforcement agency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2/i", some 10⟩, [⟨.duty, "law enforcement and prosecutors", "consider any mitigating circumstances", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 11⟩, [], true⟩,
    ⟨⟨x33, "3/a", some 12⟩, [⟨.prohibition, "state", "use mediation for family/household assault or strangulation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3/b", some 13⟩, [⟨.prohibition, "state", "use mediation for sex crimes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s135_953 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.permission, "defendant", "participate in mediation in diversion agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [], true⟩,
    ⟨⟨x34, "2/a", some 2⟩, [⟨.power, "court", "authorize pretrial release contact for mediation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/b", some 3⟩, [⟨.power, "court", "consider mediation for compromise of crimes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/c", some 4⟩, [⟨.power, "court", "include mediation as probation condition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 5⟩, [], true⟩,
    ⟨⟨x34, "3/a", some 6⟩, [⟨.power, "district attorney or city attorney", "suspend prosecution and dismiss charges", ["mediation terms successfully completed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3/b", some 7⟩, [⟨.power, "district attorney or city attorney", "include mediation in plea agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "4", some 8⟩, [⟨.power, "county juvenile department", "include mediation in formal accountability agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "5", some 9⟩, [⟨.power, "Department of Corrections", "use mediation for rehabilitation and treatment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "6", some 10⟩, [⟨.permission, "state", "use mediation to resolve criminal disputes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s135_955 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [], true⟩,
    ⟨⟨x35, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x35, "1/a/A", some 2⟩, [⟨.power, "law enforcement and prosecutors", "inform victim of mediation opportunities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/a/B", some 3⟩, [⟨.power, "law enforcement and prosecutors", "inform victim how to request mediation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/b", some 4⟩, [], true⟩,
    ⟨⟨x35, "1/b/A", some 5⟩, [⟨.power, "law enforcement and prosecutors", "inform defendant of mediation opportunities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/b/B", some 6⟩, [⟨.power, "law enforcement and prosecutors", "inform defendant how to request mediation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 7⟩, [⟨.prohibition, "state", "compel any party into mediation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s135_957 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.exemption, "criminal mediation", "ORS 36.220 to 36.238 confidentiality inapplicable", [], ["parties enter written confidentiality agreement"], "", "", "", [], ""⟩,
        ⟨.prohibition, "court", "admit mediation communications into evidence", ["written confidentiality agreement entered"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1", some 0⟩, [⟨.duty, "mediator", "inform parties of confidentiality agreement right", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 1⟩, [⟨.duty, "mediator", "inform parties mediation statements not admissions", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s135_959 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [⟨.power, "law enforcement and court agencies", "contract with dispute resolution programs", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "dispute resolution programs", "meet Law School Dean standards", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s135_970 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [⟨.duty, "court", "order victim/witness contact info withheld", ["victim or witness requests", "unless good cause"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [⟨.duty, "defense or contacting agent", "clearly inform victim of identity and rights", ["contacting victim"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3", some 2⟩, [⟨.exemption, "victim", "not required to be interviewed or deposed", [], ["victim consents"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3/a", some 3⟩, [⟨.power, "defendant", "subpoena or examine victim at trial", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3/b", some 4⟩, [⟨.power, "defendant", "subpoena books, papers or documents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "4/a", some 6⟩, [⟨.duty, "court", "prohibit victim contact in release order", [], ["specifically authorized by court"], "", "", "", [], ""⟩,
        ⟨.exemption, "defense attorney or agent", "contact victim pursuant to subsection (2)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "4/b", some 7⟩, [⟨.duty, "district attorney", "notify court and defense of threats", ["victim reports threats by defendant"], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "issue order to show cause immediately", ["defendant not in custody", "probable cause of threats"], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "revoke release and set safety security", ["court finds victim threatened by defendant"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "5", some 8⟩, [⟨.definition, "victim", "person suffering harm from crime", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "court", "consider criminal defendant a victim", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 6, some 7, some 8]⟩

noncomputable def c_s135_973 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [⟨.definition, "treatment court", "meaning given in ORS 137.680", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [⟨.prohibition, "treatment court", "deny entry solely for prescribed medications", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s135_980 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "1", some 0⟩, [⟨.duty, "Director of Department of Corrections", "maintain directory of rehabilitative programs", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "rehabilitative program", "planned activity to treat or rehabilitate", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "drug or alcohol rehabilitative programs", "meet minimum Oregon Health Authority standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/a", some 1⟩, [⟨.duty, "Director of Department of Corrections", "include contact info in directory", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/b", some 2⟩, [⟨.duty, "Director of Department of Corrections", "include geographical jurisdiction in directory", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/c", some 3⟩, [⟨.duty, "Director of Department of Corrections", "include offender types and criteria in directory", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/d", some 4⟩, [⟨.duty, "Director of Department of Corrections", "include effectiveness claims in directory", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/e", some 5⟩, [⟨.duty, "Director of Department of Corrections", "include corrections agency assessment in directory", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/f", some 6⟩, [⟨.duty, "Director of Department of Corrections", "include capacity for new cases in directory", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2", some 7⟩, [⟨.duty, "Director of Department of Corrections", "make directory available to commission, judges, staff", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3", some 8⟩, [⟨.duty, "Director of Department of Corrections", "update directory at least semiannually", [], [], "no less than every six months", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s135_983 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "1", some 0⟩, [⟨.prohibition, "court", "inquire into or require immigration disclosure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2", some 1⟩, [⟨.permission, "defendant", "voluntarily disclose immigration status to court", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s135_985 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "1", some 0⟩, [⟨.definition, "servicemember", "member or veteran of US Armed Forces", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2", some 1⟩, [⟨.duty, "court", "inform defendant of servicemember options", [], [], "at time of arraignment", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "3", some 2⟩, [⟨.permission, "defendant's attorney", "notify court that defendant is servicemember", ["defendant permits"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "4", some 3⟩, [⟨.prohibition, "court", "use servicemember status as aggravating factor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s135_990 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "", none⟩, [⟨.penalty, "violator of ORS 135.155", "punishable as contempt of court", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s135_770, c_s135_773, c_s135_775, c_s135_777, c_s135_779, c_s135_783, c_s135_785, c_s135_787, c_s135_789, c_s135_791, c_s135_793, c_s135_805, c_s135_815, c_s135_825, c_s135_835, c_s135_845, c_s135_855, c_s135_857, c_s135_865, c_s135_873, c_s135_881, c_s135_886, c_s135_891, c_s135_893, c_s135_896, c_s135_898, c_s135_901, c_s135_925, c_s135_941, c_s135_942, c_s135_943, c_s135_948, c_s135_949, c_s135_951, c_s135_953, c_s135_955, c_s135_957, c_s135_959, c_s135_970, c_s135_973, c_s135_980, c_s135_983, c_s135_985, c_s135_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s135_770, c_s135_773, c_s135_775, c_s135_777, c_s135_779, c_s135_783, c_s135_785, c_s135_787, c_s135_789, c_s135_791, c_s135_793, c_s135_805, c_s135_815, c_s135_825, c_s135_835, c_s135_845, c_s135_855, c_s135_857, c_s135_865, c_s135_873, c_s135_881, c_s135_886, c_s135_891, c_s135_893, c_s135_896, c_s135_898, c_s135_901, c_s135_925, c_s135_941, c_s135_942, c_s135_943, c_s135_948, c_s135_949, c_s135_951, c_s135_953, c_s135_955, c_s135_957, c_s135_959, c_s135_970, c_s135_973, c_s135_980, c_s135_983, c_s135_985, c_s135_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T135.N1
