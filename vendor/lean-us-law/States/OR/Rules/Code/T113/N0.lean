import UsLaw.Kernel.Norm
import States.OR.Code.T113.S0

namespace States.OR.Rules.Code.T113.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T113.«s113.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T113.«s113.007»
noncomputable abbrev x2 : Sec := States.OR.Code.T113.«s113.015»
noncomputable abbrev x3 : Sec := States.OR.Code.T113.«s113.025»
noncomputable abbrev x4 : Sec := States.OR.Code.T113.«s113.027»
noncomputable abbrev x5 : Sec := States.OR.Code.T113.«s113.035»
noncomputable abbrev x6 : Sec := States.OR.Code.T113.«s113.038»
noncomputable abbrev x7 : Sec := States.OR.Code.T113.«s113.045»
noncomputable abbrev x8 : Sec := States.OR.Code.T113.«s113.055»
noncomputable abbrev x9 : Sec := States.OR.Code.T113.«s113.065»
noncomputable abbrev x10 : Sec := States.OR.Code.T113.«s113.075»
noncomputable abbrev x11 : Sec := States.OR.Code.T113.«s113.085»
noncomputable abbrev x12 : Sec := States.OR.Code.T113.«s113.086»
noncomputable abbrev x13 : Sec := States.OR.Code.T113.«s113.087»
noncomputable abbrev x14 : Sec := States.OR.Code.T113.«s113.092»
noncomputable abbrev x15 : Sec := States.OR.Code.T113.«s113.095»
noncomputable abbrev x16 : Sec := States.OR.Code.T113.«s113.105»
noncomputable abbrev x17 : Sec := States.OR.Code.T113.«s113.115»
noncomputable abbrev x18 : Sec := States.OR.Code.T113.«s113.125»
noncomputable abbrev x19 : Sec := States.OR.Code.T113.«s113.135»
noncomputable abbrev x20 : Sec := States.OR.Code.T113.«s113.145»
noncomputable abbrev x21 : Sec := States.OR.Code.T113.«s113.155»
noncomputable abbrev x22 : Sec := States.OR.Code.T113.«s113.165»
noncomputable abbrev x23 : Sec := States.OR.Code.T113.«s113.175»
noncomputable abbrev x24 : Sec := States.OR.Code.T113.«s113.185»
noncomputable abbrev x25 : Sec := States.OR.Code.T113.«s113.195»
noncomputable abbrev x26 : Sec := States.OR.Code.T113.«s113.205»
noncomputable abbrev x27 : Sec := States.OR.Code.T113.«s113.215»
noncomputable abbrev x28 : Sec := States.OR.Code.T113.«s113.225»
noncomputable abbrev x29 : Sec := States.OR.Code.T113.«s113.235»
noncomputable abbrev x30 : Sec := States.OR.Code.T113.«s113.238»
noncomputable abbrev x31 : Sec := States.OR.Code.T113.«s113.242»

noncomputable def c_s113_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.power, "court", "appoint special administrator", ["property endangered or disposition of remains required"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "petitioner", "state reasons and specify property and danger", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/a", some 2⟩, [⟨.duty, "special administrator", "provide qualified bond to clerk", [], ["ORS 113.007"], "before acting or letters issued", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b", some 3⟩, [⟨.duty, "court", "set bond adequate to protect interested persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b/A", some 4⟩, [⟨.procedure, "court", "consider nature, liquidity and value of property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b/B", some 5⟩, [⟨.procedure, "court", "consider anticipated income during administration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b/C", some 6⟩, [⟨.procedure, "court", "consider probable indebtedness and taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 7⟩, [], true⟩,
    ⟨⟨x0, "3/a", some 8⟩, [⟨.power, "court", "authorize funeral arrangements and expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/b", some 9⟩, [⟨.power, "court", "authorize property protection expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/c", some 10⟩, [⟨.power, "court", "authorize administration of estate property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 11⟩, [⟨.prohibition, "special administrator", "approve or reject creditor claims or pay claims", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "special administrator", "take possession of non-endangered assets pending appointment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 12⟩, [⟨.effect, "powers of special administrator", "cease upon appointment of personal representative", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "special administrator", "file account and deliver assets to representative", [], [], "within 30 days after letters issued", "", "", [], ""⟩,
        ⟨.duty, "court", "examine account and hear any objections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 13⟩, [⟨.appropriation, "court", "approved compensation and expenses paid as administration expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s113_007 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.exemption, "special administrator", "bond not required", ["will provides no bond required"], ["court requires bond for good cause"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.power, "court", "waive bond requirement", ["request states reasons and describes creditors"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/a", some 2⟩, [⟨.procedure, "special administrator", "state reasons for bond waiver in request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 3⟩, [⟨.procedure, "special administrator", "describe known creditors in waiver request", ["administering estate property"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 4⟩, [⟨.power, "court", "waive or reduce bond requirement", ["court orders written confirmation of restricted deposit"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s113_015 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.effect, "venue", "county of decedent's domicile or abode at death", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.effect, "venue", "county where decedent's property located", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c", some 3⟩, [⟨.effect, "venue", "county where decedent died", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/d", some 4⟩, [⟨.effect, "venue", "county where personal injury or wrongful death claim maintainable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 5⟩, [⟨.effect, "filing in other county", "not a jurisdictional defect", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s113_025 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "courts", "stay proceedings except in county first commenced", [], [], "until venue determined", "", "", [], ""⟩,
        ⟨.effect, "proceeding", "considered commenced by filing petition", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "order transfer to another county for best interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "court clerk", "notify other court of transfer order", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "transferee court", "has exclusive jurisdiction of proceeding", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s113_027 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.prohibition, "court", "admit will to probate or reopen estate", [], [], "more than one year after estate closed", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s113_035 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.permission, "interested person or nominated PR", "petition for PR appointment and probate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "petitioner", "include decedent personal details and death info", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "petitioner", "state whether decedent died testate or intestate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.duty, "petitioner", "state facts relied upon to establish venue", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.duty, "petitioner", "state nominee name, address, and qualification facts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 4⟩, [⟨.duty, "petitioner", "state heirs names, relationships, addresses, minor ages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6", some 5⟩, [⟨.duty, "petitioner", "state reasonable efforts made to locate heirs", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "petitioner", "indicate known omissions from heir list", ["petitioner knows of actual or possible omissions"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "7", some 6⟩, [⟨.duty, "petitioner", "state devisee names, addresses, and minor ages", ["decedent died testate"], [], "", "", "", [], ""⟩,
        ⟨.duty, "petitioner", "explain why devise failed", ["devisee predeceased or not entitled to devise"], [], "", "", "", [], ""⟩,
        ⟨.duty, "petitioner", "indicate omissions from devisee list", ["known omissions from devisee list"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8", some 7⟩, [], true⟩,
    ⟨⟨x5, "8/a", some 8⟩, [⟨.duty, "petitioner", "state name and address asserting ineffective will", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8/b", some 9⟩, [⟨.duty, "petitioner", "state name and address asserting unalleged will", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8/c", some 10⟩, [⟨.duty, "petitioner", "state name and address asserting will contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "9", some 11⟩, [⟨.duty, "petitioner", "state claimant under ORS 112.047 desertion/neglect", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "10", some 12⟩, [⟨.duty, "petitioner", "state whether original will is in possession", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "petitioner", "state contents, unavailability, nonrevocation of will", [], ["original or authenticated copy accompanies petition"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "11", some 13⟩, [⟨.duty, "petitioner", "state extent and nature of estate assets", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "12", some 14⟩, [⟨.duty, "petitioner", "state purpose for filing petition", ["no assets stated", "not under ORS 114.453"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "13", some 15⟩, [⟨.duty, "petitioner", "state filing solely for wrongful death claim", ["petition filed under ORS 114.453"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s113_038 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.permission, "petitioner", "request compensation determined by different method", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "petitioner", "show ORS 116.173 (3) compensation is inadequate", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "grant request for different compensation method", ["court finds statutory compensation inadequate"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [], true⟩,
    ⟨⟨x6, "2/a", some 2⟩, [⟨.duty, "petitioner", "give notice and petition to distributees, DHS, OHA", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "petitioner", "allow 20 days for filing objections", [], ["court allows different time"], "20 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b", some 3⟩, [⟨.prohibition, "court", "enter appointment judgment before hearing or objection deadline", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 4⟩, [⟨.right, "personal representative", "elect compensation under ORS 116.173 (3)", ["court allowed different method request"], [], "prior to or at final account", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 5⟩, [⟨.right, "DHS, OHA, or distributee", "object to compensation exceeding reasonable value", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s113_045 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "personal representative", "deliver petition and will copy to Treasurer", [], ["all heirs and devisees found"], "upon appointment", "", "", [], ""⟩,
        ⟨.duty, "personal representative", "file proof of delivery or mailing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.duty, "personal representative", "promptly deliver notice to State Treasurer", ["heir or devisee cannot be found"], [], "promptly", "", "", [], ""⟩,
        ⟨.duty, "personal representative", "file proof of delivery or mailing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.effect, "this section", "does not affect ORS 113.085 (3)", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s113_055 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.permission, "court or petitioner", "use attesting witness affidavit instead of presence", [], [], "", "", "ex parte review of probate petition", [], ""⟩,
        ⟨.permission, "attesting witness", "give execution evidence by attaching affidavit", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "attesting witness affidavit", "has same weight as open court testimony", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "attesting witness", "make affidavit at or after will execution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.power, "court", "require witness be brought before court", ["motion filed within 30 days"], [], "within 30 days", "", "", [], ""⟩,
        ⟨.power, "court", "order deposition of witness outside subpoena reach", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.power, "court", "allow proof of will by signature genuineness", ["no attesting witness evidence available"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 3⟩, [⟨.procedure, "court or parties", "prove facts as in nonjury action", ["will contest or solemn form probate"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s113_065 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.power, "court", "admit out-of-state foreign will to probate", ["petition filed with certified will and order"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.right, "interested person", "contest foreign will on Oregon will grounds", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s113_075 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [⟨.right, "interested person", "contest probate or will as ineffective", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [⟨.right, "interested person", "contest probate alleging unalleged will exists", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/c", some 3⟩, [⟨.right, "interested person", "assert interest based on agreement or promise", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 4⟩, [⟨.procedure, "interested person", "commence action by petition in probate proceedings", [], ["ORS 113.075 (1)(c) separate action"], "", "", "", [], ""⟩,
        ⟨.permission, "interested person", "commence 1(c) action as separate action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 5⟩, [], true⟩,
    ⟨⟨x10, "3/a", some 6⟩, [⟨.procedure, "interested person", "commence action within four months of notice", [], [], "within four months", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/b", some 7⟩, [⟨.procedure, "interested person", "commence action within four months of publication", [], [], "within four months", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4/a", some 9⟩, [⟨.duty, "contestant", "give notice to heirs, devisees, State Treasurer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4/b", some 10⟩, [⟨.duty, "contestant", "give notice to Attorney General", ["devisee is charitable trust, public benefit, religion"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5", some 11⟩, [⟨.prohibition, "claimant", "present subsection (1)(c) action under ORS 115", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 9, some 10, some 11]⟩

noncomputable def c_s113_085 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [⟨.power, "court", "appoint PR named in will", ["no will or will proved", "person qualified"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [⟨.power, "court", "appoint surviving spouse or spouse's nominee", ["spouse is distributee"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/c", some 3⟩, [⟨.power, "court", "appoint intestate succession taker", ["person is distributee"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/d", some 4⟩, [⟨.power, "court", "appoint any other distributee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/e", some 5⟩, [⟨.power, "court", "appoint DHS/OHA Director or approved attorney", ["recoverable assistance or institutional care"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/f", some 6⟩, [⟨.power, "court", "appoint DVA", ["protected person under ORS 406.050 (10)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/g", some 7⟩, [⟨.power, "court", "appoint any other person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 8⟩, [⟨.power, "court", "require petitioner attempt to notify higher-priority persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 9⟩, [⟨.duty, "court", "appoint State Treasurer as personal representative", [], ["subsection (4)", "testate or known heirs"], "", "", "", [], ""⟩,
        ⟨.duty, "Attorney General", "represent State Treasurer in estate administration", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "deposit estate funds in separate Treasury accounts", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "account interest", "credited to separate Treasury account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 10⟩, [⟨.power, "court", "appoint non-Treasurer person to administer estate", ["written authorization from Treasurer attached"], [], "", "", "", [], ""⟩,
        ⟨.power, "State Treasurer", "consent to appointment of another person", [], ["Treasurer rule", "estate is insolvent"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s113_086 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.power, "DHS or OHA Director", "approve eligible attorneys to be personal representative", ["recoverable assistance or institutional care"], [], "", "", "", [], ""⟩,
        ⟨.effect, "approved attorney", "does not represent DHS or OHA", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s113_087 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.effect, "personal representative", "submits personally to court jurisdiction", ["accepts appointment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.duty, "person giving notice", "deliver or mail notice to representative", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "person giving notice", "mail notice to known different address", ["PR has known different address"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s113_092 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "nominated personal representative", "inform court of felony conviction", ["convicted of felony"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "court", "disqualify felon nominee", [], ["substantially similar to removal grounds"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.power, "court", "disqualify nominee failing to inform of conviction", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "remove personal representative failing to inform court", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s113_095 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [], true⟩,
    ⟨⟨x15, "1", some 0⟩, [⟨.prohibition, "incapacitated or financially incapable person", "act as personal representative", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.prohibition, "minor", "act as personal representative", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.prohibition, "suspended or disbarred person", "act as personal representative", [], [], "during suspension or disbarment", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 3⟩, [⟨.prohibition, "resigned bar member under investigation", "act as personal representative", [], [], "until reinstated", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5", some 4⟩, [], true⟩,
    ⟨⟨x15, "5/a", some 5⟩, [⟨.prohibition, "licensed funeral service practitioner", "act as personal representative", [], ["decedent was relative"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5/b", some 6⟩, [⟨.prohibition, "licensed funeral service practitioner", "act as personal representative", [], ["decedent was practice partner, employee, employer"], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s113_105 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1/a", some 1⟩, [⟨.prohibition, "personal representative", "act before providing court-ordered bond to clerk", [], ["subsections (2) to (5)"], "", "", "", [], ""⟩,
        ⟨.prohibition, "court", "issue letters before bond provided", [], ["subsections (2) to (5)"], "", "", "", [], ""⟩,
        ⟨.duty, "personal representative", "provide bond for benefit of interested persons", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "personal representative", "execute bond by qualified surety", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b", some 2⟩, [⟨.duty, "court", "set bond adequate to protect interested persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b/A", some 3⟩, [⟨.duty, "court", "consider asset nature, liquidity, and apparent value", [], [], "", "", "in setting bond", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b/B", some 4⟩, [⟨.duty, "court", "consider anticipated income during administration", [], [], "", "", "in setting bond", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b/C", some 5⟩, [⟨.duty, "court", "consider probable indebtedness and taxes", [], [], "", "", "in setting bond", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 6⟩, [], true⟩,
    ⟨⟨x16, "2/a", some 7⟩, [⟨.exemption, "personal representative", "bond not required", ["will provides no bond", "court finds cause"], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "require bond for good cause", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/b", some 8⟩, [⟨.exemption, "sole heir or devisee PR", "bond not required", [], ["court requires bond for good cause"], "", "", "", [], ""⟩,
        ⟨.power, "court", "require bond for good cause", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/c", some 9⟩, [⟨.exemption, "Treasurer, DVA, DHS, OHA, approved person", "bond not required", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/d", some 10⟩, [⟨.exemption, "personal representative", "bond not required", ["petition states no assets known"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 11⟩, [⟨.duty, "personal representative", "move to set or waive bond", ["assets later known", "no bond required"], [], "within 30 days of inventory", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 12⟩, [⟨.power, "court", "waive bond requirement upon request", ["request states reasons and known creditors"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/a", some 13⟩, [], false⟩,
    ⟨⟨x16, "4/b", some 14⟩, [], false⟩,
    ⟨⟨x16, "5", some 15⟩, [], true⟩,
    ⟨⟨x16, "5/a", some 16⟩, [⟨.power, "court", "waive or reduce bond", [], [], "", "", "assets held subject to court order", [], ""⟩], true⟩,
    ⟨⟨x16, "5/b", some 17⟩, [⟨.power, "court", "waive or reduce bond", [], [], "", "", "court restricts property disposition", [], ""⟩], true⟩,
    ⟨⟨x16, "6", some 18⟩, [⟨.effect, "ORS 709.240", "not affected by this section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s113_115 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.power, "court", "increase, reduce, or require new bond", ["bond inadequate, excessive, or necessary"], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "discharge surety pursuant to ORS 33.510, 33.520", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s113_125 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.duty, "court", "issue letters upon filing required bond", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.duty, "court", "reflect court-imposed conditions in letters", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [⟨.permission, "court", "use statutory form for letters testamentary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 3⟩, [⟨.permission, "court", "use statutory form for letters of administration", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s113_135 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.duty, "personal representative", "file attorney name and address in proceeding", ["attorney employed"], ["info in petition or appointment order"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s113_145 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.duty, "personal representative", "deliver or mail specified information", [], [], "upon appointment", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/a", some 1⟩, [⟨.duty, "personal representative", "include court title and file number", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/b", some 2⟩, [⟨.duty, "personal representative", "include decedent name, death place and date", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/c", some 3⟩, [⟨.duty, "personal representative", "include whether will admitted to probate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/d", some 4⟩, [⟨.duty, "personal representative", "include personal representative and attorney details", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/e", some 5⟩, [⟨.duty, "personal representative", "include date of appointment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/f", some 6⟩, [⟨.duty, "personal representative", "include statement advising of affected rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/g", some 7⟩, [⟨.duty, "personal representative", "include statement of four-month bar", ["person described in ORS 113.035(8)"], [], "within 4 months", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/h", some 8⟩, [⟨.duty, "personal representative", "include statement of four-month bar", ["person described in ORS 113.035(9)"], [], "within 4 months", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 9⟩, [⟨.exemption, "personal representative", "not required to deliver info to self", ["personal representative named in petition"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 10⟩, [⟨.effect, "failure to give information", "breach of duty; validity unaffected", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 11⟩, [⟨.duty, "personal representative", "file proof of mailing or waiver", [], [], "within 30 days after appointment", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5", some 12⟩, [], true⟩,
    ⟨⟨x20, "5/a", some 13⟩, [⟨.duty, "personal representative", "make reasonable efforts to ascertain names", ["petition omitted persons under ORS 113.035"], [], "before final account", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5/b", some 14⟩, [⟨.duty, "personal representative", "promptly deliver or mail specified information", ["petition omitted persons under ORS 113.035"], [], "before final account", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5/c", some 15⟩, [⟨.duty, "personal representative", "file proof of compliance or waiver", ["petition omitted persons under ORS 113.035"], [], "on or before final account", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "6", some 16⟩, [⟨.duty, "personal representative", "mail or deliver info and death record", [], [], "within 30 days after appointment", "", "to DHS and OHA", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s113_155 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.duty, "personal representative", "cause notice to be published once", [], ["subsection (5)"], "", "", "in county newspaper", [], ""⟩], true⟩,
    ⟨⟨x21, "1/a", some 1⟩, [⟨.duty, "personal representative", "publish in county newspaper", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/b", some 2⟩, [⟨.duty, "personal representative", "publish in court-designated newspaper", ["no county newspaper published"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 3⟩, [], true⟩,
    ⟨⟨x21, "2/a", some 4⟩, [⟨.duty, "personal representative", "include title of court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/b", some 5⟩, [⟨.duty, "personal representative", "include name of decedent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/c", some 6⟩, [⟨.duty, "personal representative", "include personal representative name and address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/d", some 7⟩, [⟨.duty, "personal representative", "include statement requiring claims presentation", [], [], "within 4 months of publication", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/e", some 8⟩, [⟨.duty, "personal representative", "include date of publication", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/f", some 9⟩, [⟨.duty, "personal representative", "include statement that info obtainable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 10⟩, [⟨.effect, "failure to publish notice", "breach of duty; validity unaffected", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 11⟩, [⟨.duty, "personal representative", "file proof of publication with copy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "5/a", some 13⟩, [⟨.exemption, "this section", "does not apply", ["petition states no known assets"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "5/b", some 14⟩, [⟨.duty, "personal representative", "commence publication of notice", ["assets later come into possession"], [], "within 30 days after inventory", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 13, some 14]⟩

noncomputable def c_s113_165 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.duty, "personal representative", "file inventory of estate property", [], [], "within 90 days after appointment", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s113_175 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.duty, "personal representative", "file supplemental inventory or include property", [], [], "within 30 days after possession", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.duty, "personal representative", "file supplemental inventory", ["no-assets inventory and assets discovered"], [], "within 30 days after possession", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s113_185 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.permission, "personal representative", "employ qualified appraiser for doubtful property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.power, "court", "direct appraisal by court-appointed appraisers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [⟨.procedure, "appraisal", "must be in writing and signed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "4", some 3⟩, [⟨.right, "appraiser", "reasonable fee and necessary expense reimbursement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s113_195 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.duty, "court", "remove personal representative", ["unqualified or incapable of discharging duties"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.power, "court", "remove personal representative", ["unfaithful to or neglectful of trust"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 2⟩, [⟨.power, "court", "remove personal representative", ["failed to comply with ORS 113.092"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4", some 3⟩, [⟨.power, "court", "remove personal representative", ["other good cause shown"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "5", some 4⟩, [⟨.duty, "court", "order personal representative to show cause", ["grounds for removal appear"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "court", "serve show-cause order and petition", [], [], "", "", "upon personal representative and surety", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s113_205 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.power, "surviving copersonal representatives", "exercise every power of copersonal representatives", [], ["will provides otherwise"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.power, "appointed copersonal representatives", "exercise all powers incident to office", [], ["will provides otherwise"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s113_215 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.power, "court", "appoint successor personal representative", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "appoint successor personal representative", ["sole or last representative", "administration incomplete"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.duty, "court", "revoke letters and issue administration letters", ["will set aside or void"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 2⟩, [⟨.duty, "court", "revoke letters and issue new letters", ["will found and proven"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4", some 3⟩, [⟨.effect, "successor personal representative", "has all rights and powers", [], ["powers personal to predecessor"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s113_225 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.duty, "successor personal representative", "cause notice to be published", ["predecessor died, removed, or resigned"], [], "within 4 months of notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/a", some 1⟩, [⟨.duty, "successor personal representative", "state original representative died, removed, resigned", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/b", some 2⟩, [⟨.duty, "successor personal representative", "state dates of termination and appointment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/c", some 3⟩, [⟨.duty, "successor personal representative", "state claims must be presented", [], [], "within 4 months after publication", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 4⟩, [⟨.exemption, "successor personal representative", "notice not required", ["termination after 4 months"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s113_235 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.duty, "State Treasurer", "appoint estate administrators for administered estates", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "estate administrator", "is employee of State Treasurer", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s113_238 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.duty, "person with knowledge", "give notice of death", ["intestate, property in Oregon, no heirs"], [], "within 48 hours", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.prohibition, "person", "dispose of or diminish estate assets", [], ["written approval", "ORS 708A.430", "723.466"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/a", some 2⟩, [⟨.effect, "prohibition", "applies to guardian or conservator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/b", some 3⟩, [⟨.exemption, "personal representative or affiant", "exempt from asset disposal prohibition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 4⟩, [⟨.definition, "known heir", "heir identified and found", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s113_242 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.power, "estate administrator", "take custody of decedent property", [], [], "", "", "upon notice of no heirs/devisees", [], ""⟩], true⟩,
    ⟨⟨x31, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x31, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x31, "2", some 3⟩, [], true⟩,
    ⟨⟨x31, "2/a", some 4⟩, [⟨.power, "estate administrator", "incur expenses for funeral", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/b", some 5⟩, [⟨.power, "estate administrator", "incur expenses for property protection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/c", some 6⟩, [⟨.power, "estate administrator", "incur expenses searching for will/heirs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/d", some 7⟩, [⟨.power, "estate administrator", "have access to property and records", [], ["records confidential or privileged by statute"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/e", some 8⟩, [⟨.power, "estate administrator", "have access to financial records", [], [], "", "", "with proof of death", [], ""⟩], true⟩,
    ⟨⟨x31, "2/f", some 9⟩, [⟨.power, "estate administrator", "sell perishable estate property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 10⟩, [⟨.effect, "reasonable expenses of Treasurer", "paid from estate assets with priority", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def all : List Coverage := [c_s113_005, c_s113_007, c_s113_015, c_s113_025, c_s113_027, c_s113_035, c_s113_038, c_s113_045, c_s113_055, c_s113_065, c_s113_075, c_s113_085, c_s113_086, c_s113_087, c_s113_092, c_s113_095, c_s113_105, c_s113_115, c_s113_125, c_s113_135, c_s113_145, c_s113_155, c_s113_165, c_s113_175, c_s113_185, c_s113_195, c_s113_205, c_s113_215, c_s113_225, c_s113_235, c_s113_238, c_s113_242]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s113_005, c_s113_007, c_s113_015, c_s113_025, c_s113_027, c_s113_035, c_s113_038, c_s113_045, c_s113_055, c_s113_065, c_s113_075, c_s113_085, c_s113_086, c_s113_087, c_s113_092, c_s113_095, c_s113_105, c_s113_115, c_s113_125, c_s113_135, c_s113_145, c_s113_155, c_s113_165, c_s113_175, c_s113_185, c_s113_195, c_s113_205, c_s113_215, c_s113_225, c_s113_235, c_s113_238, c_s113_242].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T113.N0
