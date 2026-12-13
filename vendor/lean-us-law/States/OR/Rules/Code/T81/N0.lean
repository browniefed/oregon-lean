import UsLaw.Kernel.Norm
import States.OR.Code.T81.S0

namespace States.OR.Rules.Code.T81.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T81.«s81.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T81.«s81.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T81.«s81.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T81.«s81.150»
noncomputable abbrev x4 : Sec := States.OR.Code.T81.«s81.200»
noncomputable abbrev x5 : Sec := States.OR.Code.T81.«s81.203»
noncomputable abbrev x6 : Sec := States.OR.Code.T81.«s81.230»
noncomputable abbrev x7 : Sec := States.OR.Code.T81.«s81.233»
noncomputable abbrev x8 : Sec := States.OR.Code.T81.«s81.236»
noncomputable abbrev x9 : Sec := States.OR.Code.T81.«s81.239»
noncomputable abbrev x10 : Sec := States.OR.Code.T81.«s81.242»
noncomputable abbrev x11 : Sec := States.OR.Code.T81.«s81.245»
noncomputable abbrev x12 : Sec := States.OR.Code.T81.«s81.248»
noncomputable abbrev x13 : Sec := States.OR.Code.T81.«s81.251»
noncomputable abbrev x14 : Sec := States.OR.Code.T81.«s81.254»
noncomputable abbrev x15 : Sec := States.OR.Code.T81.«s81.257»
noncomputable abbrev x16 : Sec := States.OR.Code.T81.«s81.260»
noncomputable abbrev x17 : Sec := States.OR.Code.T81.«s81.263»

noncomputable def c_s81_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.effect, "unaccepted written offer", "equivalent to actual tender of money/property", ["offer not accepted"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s81_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.duty, "person to whom tender made", "specify objection to money, instrument or property", [], [], "at time tender is made", "", "", [], ""⟩,
        ⟨.effect, "person receiving tender", "waives unstated objections; precluded from objecting", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s81_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.right, "person paying or delivering", "receive receipt from recipient", [], [], "", "", "", [], ""⟩,
        ⟨.power, "person paying or delivering", "demand proper signature as condition of payment", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s81_150 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.definition, "Consumer", "individual purchasing for personal/family/household purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.definition, "Consumer contract", "consumer purchase contract of $15,000 or less", [], [], "", "$15,000 or less", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 3⟩, [⟨.power, "consumer", "revoke provision requiring out-of-state forum", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "arbitration forum revocation", "hearings must be conducted in this state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 4⟩, [⟨.procedure, "consumer", "communicate written revocation to other party", [], [], "reasonable time after dispute", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 5⟩, [⟨.effect, "section", "applies only if consumer was resident", ["consumer entered contract while resident"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 6⟩, [⟨.penalty, "party seeking enforcement", "liable for consumer reasonable attorney fees", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s81_200 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.effect, "assignment of chose in action", "completed and effective at execution", [], ["notice required by statute"], "", "", "", [], ""⟩,
        ⟨.effect, "unnotified debtor payment", "discharges obligation to extent of payment", ["debtor pays without notice/knowledge"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s81_203 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.effect, "action by assignee", "without prejudice to existing defenses", [], ["good-faith negotiable instrument transferred before due"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s81_230 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], true⟩,
    ⟨⟨x6, "1", some 0⟩, [⟨.definition, "Approved unique identifier", "identifier prescribed by Secretary of State", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.definition, "Buyer", "person buying farm products in ordinary course", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.definition, "Central filing system", "certified statewide farm product financing system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [⟨.definition, "Commission merchant", "person receiving farm products on commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 4⟩, [⟨.definition, "Effective financing statement", "FSA § 1324 farm products statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6", some 5⟩, [⟨.definition, "Farm product", "agricultural commodity or livestock in farmer possession", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "7", some 6⟩, [⟨.definition, "Knows or knowledge", "actual knowledge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "8", some 7⟩, [⟨.definition, "Security interest", "interest in farm products securing obligation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "9", some 8⟩, [⟨.definition, "Selling agent", "person negotiating farm product sales for farmers", [], ["commission merchant"], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s81_233 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "Secretary of State", "devise approved unique identifier system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.duty, "Secretary of State", "seek approval from US Agriculture Secretary", ["necessary under federal law"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s81_236 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.permission, "filer", "file statements in electronic format", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "electronic filer", "conform to Secretary of State specifications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.duty, "electronic filer", "supply required signatures as electronic signatures", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s81_239 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "Secretary of State", "establish, implement, operate central filing system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.duty, "Secretary of State", "ensure central filing system complies with 7 USC 1631", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [], true⟩,
    ⟨⟨x9, "3/a", some 3⟩, [⟨.power, "Secretary of State", "prescribe rules, fees, forms for system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/b", some 4⟩, [⟨.power, "Secretary of State", "prescribe rules for approved unique identifiers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 5⟩, [⟨.effect, "filing fees", "nonrefundable and capped at administration cost", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s81_242 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.exemption, "buyer, commission merchant, selling agent", "takes free of seller security interest", [], ["ORS 81.245"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s81_245 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [], true⟩,
    ⟨⟨x11, "1", some 0⟩, [⟨.effect, "buyer, commission merchant, selling agent", "subject to security interest", ["unregistered and effective statement filed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.effect, "buyer, commission merchant, selling agent", "subject to security interest", ["received master list/notice", "no waiver/release"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.effect, "buyer, commission merchant, selling agent", "subject to security interest", ["uses computer access", "no waiver/release"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s81_248 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [⟨.procedure, "effective financing statement", "contain name and address of secured party", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [⟨.procedure, "effective financing statement", "contain name/address of person subjecting products", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/c", some 3⟩, [⟨.procedure, "effective financing statement", "contain approved unique identifier of each person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/d", some 4⟩, [⟨.procedure, "effective financing statement", "describe products, amounts, and identify county", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/e", some 5⟩, [⟨.procedure, "effective financing statement", "be signed/authorized/authenticated by debtor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/f", some 6⟩, [⟨.procedure, "effective financing statement", "be original or reproduced copy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/g", some 7⟩, [⟨.procedure, "effective financing statement", "be accompanied by required filing fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 8⟩, [⟨.duty, "filer", "amend statement in writing for changes", [], [], "within three months", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 9⟩, [⟨.effect, "effective financing statement", "remains effective for five years", [], [], "", "5 years", "", [], ""⟩,
        ⟨.procedure, "filer", "extend statement by refiling or continuation statement", [], [], "within six months before expiration", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 10⟩, [⟨.effect, "effective financing statement", "lapses upon expiration or notice of lapse", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "secured party", "file statement that statement has lapsed", [], ["otherwise agreed", "t:within 15 days of payoff"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5", some 11⟩, [⟨.power, "Secretary of State", "prescribe filing and lapse fees by rule", [], [], "", "", "per debtor name", [], ""⟩], true⟩,
    ⟨⟨x12, "6", some 12⟩, [⟨.effect, "defective statement", "sufficient if errors not seriously misleading", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "7", some 13⟩, [⟨.effect, "authentication requirement", "satisfied if debtor executed security agreement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s81_251 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "Secretary of State", "record filing data and compile master list", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Secretary of State", "determine categories of farm products by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [], true⟩,
    ⟨⟨x13, "2/a", some 2⟩, [⟨.procedure, "Secretary of State", "arrange master list alphabetically by debtor name", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b", some 3⟩, [⟨.procedure, "Secretary of State", "arrange list in order by unique identifier", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/c", some 4⟩, [⟨.procedure, "Secretary of State", "arrange list geographically by county", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/d", some 5⟩, [⟨.procedure, "Secretary of State", "arrange list by crop year", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 6⟩, [⟨.procedure, "Secretary of State", "include all unlapsed information in readable form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 7⟩, [], true⟩,
    ⟨⟨x13, "4/a", some 8⟩, [⟨.duty, "Secretary of State", "maintain list with registrant names/addresses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4/b", some 9⟩, [⟨.duty, "Secretary of State", "maintain list with registrants master list interests", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4/c", some 10⟩, [⟨.duty, "Secretary of State", "maintain list with registrants product interests", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 11⟩, [⟨.duty, "Secretary of State", "distribute monthly master list portions to registrants", [], [], "monthly", "", "", [], ""⟩,
        ⟨.power, "Secretary of State", "prescribe yearly subscription fee by rule", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s81_254 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "Secretary of State", "furnish oral confirmation within 24 hours", [], [], "within 24 hours", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "furnish written confirmation to buyer/agent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.procedure, "requestor", "present written oral confirmation request during hours", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.permission, "Secretary of State", "furnish statement information by telephone", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 3⟩, [⟨.duty, "Secretary of State", "furnish written confirmation within 48 hours", [], [], "within 48 hours of oral confirmation", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5", some 4⟩, [⟨.power, "Secretary of State", "prescribe oral and written confirmation fees", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s81_257 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.permission, "secured party", "provide courtesy notice regarding security interest", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "courtesy notice omission/error", "does not affect rights or obligations", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s81_260 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.procedure, "effective financing statement", "file in Secretary of State office", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s81_263 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.procedure, "buyer, commission merchant, selling agent", "register in Secretary of State office", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "registration", "effective for one year", [], [], "", "1 year", "", [], ""⟩,
        ⟨.procedure, "registrant", "amend registration by filing new registration", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Secretary of State", "prescribe registration fee by rule", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s81_010, c_s81_020, c_s81_030, c_s81_150, c_s81_200, c_s81_203, c_s81_230, c_s81_233, c_s81_236, c_s81_239, c_s81_242, c_s81_245, c_s81_248, c_s81_251, c_s81_254, c_s81_257, c_s81_260, c_s81_263]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s81_010, c_s81_020, c_s81_030, c_s81_150, c_s81_200, c_s81_203, c_s81_230, c_s81_233, c_s81_236, c_s81_239, c_s81_242, c_s81_245, c_s81_248, c_s81_251, c_s81_254, c_s81_257, c_s81_260, c_s81_263].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T81.N0
