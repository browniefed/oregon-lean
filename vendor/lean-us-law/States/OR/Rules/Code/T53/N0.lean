import UsLaw.Kernel.Norm
import States.OR.Code.T53.S0

namespace States.OR.Rules.Code.T53.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T53.«s53.150»
noncomputable abbrev x1 : Sec := States.OR.Code.T53.«s53.155»
noncomputable abbrev x2 : Sec := States.OR.Code.T53.«s53.160»
noncomputable abbrev x3 : Sec := States.OR.Code.T53.«s53.165»
noncomputable abbrev x4 : Sec := States.OR.Code.T53.«s53.170»
noncomputable abbrev x5 : Sec := States.OR.Code.T53.«s53.175»
noncomputable abbrev x6 : Sec := States.OR.Code.T53.«s53.180»
noncomputable abbrev x7 : Sec := States.OR.Code.T53.«s53.185»
noncomputable abbrev x8 : Sec := States.OR.Code.T53.«s53.190»
noncomputable abbrev x9 : Sec := States.OR.Code.T53.«s53.195»
noncomputable abbrev x10 : Sec := States.OR.Code.T53.«s53.200»
noncomputable abbrev x11 : Sec := States.OR.Code.T53.«s53.205»
noncomputable abbrev x12 : Sec := States.OR.Code.T53.«s53.210»
noncomputable abbrev x13 : Sec := States.OR.Code.T53.«s53.215»
noncomputable abbrev x14 : Sec := States.OR.Code.T53.«s53.220»
noncomputable abbrev x15 : Sec := States.OR.Code.T53.«s53.235»
noncomputable abbrev x16 : Sec := States.OR.Code.T53.«s53.240»
noncomputable abbrev x17 : Sec := States.OR.Code.T53.«s53.245»
noncomputable abbrev x18 : Sec := States.OR.Code.T53.«s53.250»
noncomputable abbrev x19 : Sec := States.OR.Code.T53.«s53.255»
noncomputable abbrev x20 : Sec := States.OR.Code.T53.«s53.260»
noncomputable abbrev x21 : Sec := States.OR.Code.T53.«s53.265»
noncomputable abbrev x22 : Sec := States.OR.Code.T53.«s53.270»
noncomputable abbrev x23 : Sec := States.OR.Code.T53.«s53.275»
noncomputable abbrev x24 : Sec := States.OR.Code.T53.«s53.280»
noncomputable abbrev x25 : Sec := States.OR.Code.T53.«s53.295»
noncomputable abbrev x26 : Sec := States.OR.Code.T53.«s53.300»
noncomputable abbrev x27 : Sec := States.OR.Code.T53.«s53.305»
noncomputable abbrev x28 : Sec := States.OR.Code.T53.«s53.310»
noncomputable abbrev x29 : Sec := States.OR.Code.T53.«s53.325»
noncomputable abbrev x30 : Sec := States.OR.Code.T53.«s53.330»
noncomputable abbrev x31 : Sec := States.OR.Code.T53.«s53.335»
noncomputable abbrev x32 : Sec := States.OR.Code.T53.«s53.350»

noncomputable def c_s53_150 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.procedure, "justice court", "commence, proceed, enforce criminal action under statutes", [], ["otherwise specifically provided by statute"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s53_155 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.procedure, "justice court", "commence criminal action by filing verified complaint", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "complainant", "person commencing criminal action in justice court", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s53_160 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.procedure, "justice court", "complaint form and sufficiency governable by statute", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s53_165 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.power, "justice", "require complainant to give security for costs", [], [], "before filing or receiving complaint", "amount authorized in civil actions", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s53_170 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.power, "justice of peace", "issue warrant of arrest under ORS 133.110", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s53_175 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.procedure, "justice court", "issue, direct, execute warrant under ORS 133.140", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s53_180 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.duty, "justice", "read complaint to defendant", [], [], "when defendant brought before justice", "", "", [], ""⟩,
        ⟨.duty, "defendant", "plead to complaint", [], [], "when defendant brought before justice", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s53_185 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.permission, "defendant", "plead same pleas as upon indictment", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "justice court", "defendant plea entered orally in docket", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "justice", "enter defendant refusal and not guilty plea", ["defendant refuses to plead"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.prohibition, "defendant", "enter conditional plea of guilty or no contest", [], [], "", "", "justice court not of record", [], ""⟩,
        ⟨.permission, "defendant", "seek transfer of case to circuit court", [], [], "", "", "justice court not of record", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s53_190 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.duty, "justice court", "try action within one day", ["defendant brought upon warrant of arrest"], ["continued for cause"], "within one day", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s53_195 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.procedure, "justice court", "govern change of place of trial by statute", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s53_200 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.duty, "justice", "proceed to try issue", ["not guilty plea", "jury not demanded"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s53_205 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.prohibition, "justice court", "give judgment of conviction or acquittal", [], ["injured person appears or is subpoenaed"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s53_210 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.procedure, "justice court", "select and summon jury as in civil action", ["trial by jury demanded"], [], "", "", "", [], ""⟩,
        ⟨.right, "each party", "take challenges for cause", ["trial by jury demanded"], [], "", "", "", [], ""⟩,
        ⟨.right, "each party", "take two peremptory challenges", [], ["jury selected under ORS 54.060-54.160"], "", "2 peremptory challenges", "", [], ""⟩,
        ⟨.prohibition, "each party", "take peremptory challenge against juror", ["jury selected under ORS 54.060-54.160"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s53_215 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.duty, "jury", "deliver agreed verdict to justice publicly", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "justice", "enter delivered verdict in docket", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s53_220 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.exemption, "party", "jury trial fee prepayment not required", [], [], "", "", "justice court criminal action", [], ""⟩,
        ⟨.duty, "justice court", "allow and tax fee for state", ["jury demanded", "judgment against defendant"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s53_235 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.duty, "justice", "give judgment prescribing lawful punishment", ["plea of guilty, no contest, or conviction"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s53_240 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.duty, "justice court", "include separate section required by statute", ["judgment imposes monetary obligation"], ["ORS 18.048 (3) and (4)"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s53_245 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.procedure, "justice court", "enforce money judgments under ORS 52.600", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s53_250 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.effect, "entry of judgment or copy", "conclusive evidence of facts stated therein", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s53_255 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.duty, "justice court", "immediately discharge defendant", ["defendant found not guilty"], [], "immediately", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s53_260 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.duty, "justice", "enter malicious or baseless prosecution in docket", ["defendant not guilty", "prosecution malicious or baseless"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s53_265 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.duty, "justice", "give judgment against complainant for costs", ["entry prescribed in ORS 53.260 made"], [], "", "", "", [], ""⟩,
        ⟨.duty, "justice", "require complainant to pay or give security", ["entry prescribed in ORS 53.260 made"], [], "within 30 days of judgment", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s53_270 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.power, "justice court", "enforce judgment against complainant as fine", ["complainant fails to pay or secure"], [], "", "", "", [], ""⟩,
        ⟨.power, "justice court", "enforce judgment against complainant and sureties", ["complainant gives required security"], [], "at expiration of 30 days", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s53_275 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.duty, "defendant", "pay fine and costs to justice", ["paid before commitment"], [], "", "", "", [], ""⟩,
        ⟨.duty, "defendant", "pay fine and costs to custodial officer", ["paid after commitment"], [], "", "", "", [], ""⟩,
        ⟨.duty, "custodial officer", "immediately pay collected funds to justice", [], [], "immediately", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s53_280 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.power, "justice court", "assign criminal judgment to Department of Revenue", [], [], "", "", "Collections Unit", [], ""⟩], true⟩,
    ⟨⟨x24, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x24, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x24, "2", some 3⟩, [⟨.duty, "Department of Revenue", "deduct debt amount from debtor sums owed", ["sums owed to debtor"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Revenue", "remit deducted amount to assigning court", [], [], "after deducting department costs", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 4⟩, [⟨.right, "debtor", "receive notice required by ORS 293.250(5)(d)", ["account assigned for setoff"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s53_295 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.duty, "justice", "release defendant under statutory procedures", [], [], "before commencement of trial", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s53_300 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.duty, "justice", "continue defendant in custody or commit jail", ["defendant not released from custody"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s53_305 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.duty, "justice", "sign commitment with name of office", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "justice", "format commitment substantially as specified", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "C", some 0⟩, [], true⟩],
    [none, some 0]⟩

noncomputable def c_s53_310 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.duty, "peace officer", "deliver defendant and endorsed commitment to officer", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s53_325 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.duty, "justice", "dismiss action and state reasons in entry", ["crime not within court jurisdiction"], [], "", "", "", [], ""⟩,
        ⟨.duty, "justice", "hold defendant and examine charge as information", ["crime not within court jurisdiction"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s53_330 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.permission, "district attorney", "prosecute action in justice court", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "district attorney", "prosecute action in justice court", ["requested by court"], [], "", "", "", [], ""⟩,
        ⟨.duty, "district attorney", "attend examination before magistrate", ["requested by court"], [], "", "", "", [], ""⟩,
        ⟨.duty, "district attorney", "control proceedings on behalf of state", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s53_335 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.duty, "justice court", "apply money from criminal judgment to costs", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "justice court", "pay remainder of money to county treasurer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.duty, "justice court", "deliver money to treasurer", [], [], "by last day of following month", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s53_350 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.power, "justice courts", "exercise concurrent jurisdiction over nonfelony animal offenses", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s53_150, c_s53_155, c_s53_160, c_s53_165, c_s53_170, c_s53_175, c_s53_180, c_s53_185, c_s53_190, c_s53_195, c_s53_200, c_s53_205, c_s53_210, c_s53_215, c_s53_220, c_s53_235, c_s53_240, c_s53_245, c_s53_250, c_s53_255, c_s53_260, c_s53_265, c_s53_270, c_s53_275, c_s53_280, c_s53_295, c_s53_300, c_s53_305, c_s53_310, c_s53_325, c_s53_330, c_s53_335, c_s53_350]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s53_150, c_s53_155, c_s53_160, c_s53_165, c_s53_170, c_s53_175, c_s53_180, c_s53_185, c_s53_190, c_s53_195, c_s53_200, c_s53_205, c_s53_210, c_s53_215, c_s53_220, c_s53_235, c_s53_240, c_s53_245, c_s53_250, c_s53_255, c_s53_260, c_s53_265, c_s53_270, c_s53_275, c_s53_280, c_s53_295, c_s53_300, c_s53_305, c_s53_310, c_s53_325, c_s53_330, c_s53_335, c_s53_350].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T53.N0
