import UsLaw.Kernel.Norm
import States.OR.Code.T116.S0

namespace States.OR.Rules.Code.T116.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T116.«s116.007»
noncomputable abbrev x1 : Sec := States.OR.Code.T116.«s116.013»
noncomputable abbrev x2 : Sec := States.OR.Code.T116.«s116.023»
noncomputable abbrev x3 : Sec := States.OR.Code.T116.«s116.033»
noncomputable abbrev x4 : Sec := States.OR.Code.T116.«s116.043»
noncomputable abbrev x5 : Sec := States.OR.Code.T116.«s116.063»
noncomputable abbrev x6 : Sec := States.OR.Code.T116.«s116.073»
noncomputable abbrev x7 : Sec := States.OR.Code.T116.«s116.083»
noncomputable abbrev x8 : Sec := States.OR.Code.T116.«s116.093»
noncomputable abbrev x9 : Sec := States.OR.Code.T116.«s116.103»
noncomputable abbrev x10 : Sec := States.OR.Code.T116.«s116.113»
noncomputable abbrev x11 : Sec := States.OR.Code.T116.«s116.123»
noncomputable abbrev x12 : Sec := States.OR.Code.T116.«s116.133»
noncomputable abbrev x13 : Sec := States.OR.Code.T116.«s116.143»
noncomputable abbrev x14 : Sec := States.OR.Code.T116.«s116.153»
noncomputable abbrev x15 : Sec := States.OR.Code.T116.«s116.163»
noncomputable abbrev x16 : Sec := States.OR.Code.T116.«s116.173»
noncomputable abbrev x17 : Sec := States.OR.Code.T116.«s116.183»
noncomputable abbrev x18 : Sec := States.OR.Code.T116.«s116.193»
noncomputable abbrev x19 : Sec := States.OR.Code.T116.«s116.203»
noncomputable abbrev x20 : Sec := States.OR.Code.T116.«s116.205»
noncomputable abbrev x21 : Sec := States.OR.Code.T116.«s116.208»
noncomputable abbrev x22 : Sec := States.OR.Code.T116.«s116.213»
noncomputable abbrev x23 : Sec := States.OR.Code.T116.«s116.223»
noncomputable abbrev x24 : Sec := States.OR.Code.T116.«s116.233»
noncomputable abbrev x25 : Sec := States.OR.Code.T116.«s116.243»
noncomputable abbrev x26 : Sec := States.OR.Code.T116.«s116.253»
noncomputable abbrev x27 : Sec := States.OR.Code.T116.«s116.263»
noncomputable abbrev x28 : Sec := States.OR.Code.T116.«s116.303»
noncomputable abbrev x29 : Sec := States.OR.Code.T116.«s116.313»
noncomputable abbrev x30 : Sec := States.OR.Code.T116.«s116.323»
noncomputable abbrev x31 : Sec := States.OR.Code.T116.«s116.333»
noncomputable abbrev x32 : Sec := States.OR.Code.T116.«s116.343»
noncomputable abbrev x33 : Sec := States.OR.Code.T116.«s116.353»
noncomputable abbrev x34 : Sec := States.OR.Code.T116.«s116.363»
noncomputable abbrev x35 : Sec := States.OR.Code.T116.«s116.373»
noncomputable abbrev x36 : Sec := States.OR.Code.T116.«s116.383»

noncomputable def c_s116_007 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.duty, "personal representative", "charge estate expenses against principal", [], ["will provides otherwise, subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [], true⟩,
    ⟨⟨x0, "2/a", some 2⟩, [⟨.duty, "personal representative", "distribute net property income to specific devisees", [], ["will provides otherwise"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b", some 3⟩, [⟨.duty, "personal representative", "distribute balance of income proportionally", [], ["will provides otherwise"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 4⟩, [⟨.effect, "income received by trustee", "treated as income of the trust", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s116_013 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.power, "court", "order partial distribution of estate property", ["statutory requirements met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1", some 0⟩, [⟨.other, "court", "condition that sufficient assets remain", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.other, "court", "condition of no loss or injury", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s116_023 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.power, "court", "require bond or security from distributee", [], [], "", "", "ORS 116.013 distribution", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s116_033 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.effect, "partial distribution order", "discharges personal representative for embraced property", [], ["ORS chapters 111 to 117"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s116_043 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.duty, "personal representative", "petition court for return of property", ["property required to pay claims"], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "order distributee return property or value", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "noncompliant distributee", "adjudged in contempt of court", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s116_063 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], true⟩,
    ⟨⟨x5, "1", some 0⟩, [⟨.effect, "personal representative", "chargeable with all estate property possessed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [], true⟩,
    ⟨⟨x5, "2/a", some 2⟩, [⟨.effect, "personal representative", "chargeable with commingled non-estate property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/b", some 3⟩, [⟨.effect, "personal representative", "chargeable with non-estate property received legally", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 4⟩, [], true⟩,
    ⟨⟨x5, "3/a", some 5⟩, [⟨.effect, "personal representative", "chargeable for loss from collection neglect", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/b", some 6⟩, [⟨.effect, "personal representative", "chargeable for loss from payment neglect", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/c", some 7⟩, [⟨.effect, "personal representative", "chargeable for loss from tax/closing neglect", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/d", some 8⟩, [⟨.effect, "personal representative", "chargeable for loss from embezzlement/commingling", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/e", some 9⟩, [⟨.effect, "personal representative", "chargeable for loss from self-dealing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/f", some 10⟩, [⟨.effect, "personal representative", "chargeable for loss from copersonal representatives", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/g", some 11⟩, [⟨.effect, "personal representative", "chargeable for loss from any nonfeasance", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s116_073 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], true⟩,
    ⟨⟨x6, "1", some 0⟩, [⟨.exemption, "personal representative", "not liable for uncollected fault-free debts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.exemption, "personal representative", "not liable for fault-free property loss", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s116_083 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [⟨.duty, "personal representative", "file annual account within 60 days", [], [], "annually within 60 days; u:court orders otherwise", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [⟨.duty, "personal representative", "file account within 30 days", [], [], "30 days after resignation", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/c", some 3⟩, [⟨.duty, "personal representative", "file account within 30 days", [], [], "30 days after removal/revocation", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/d", some 4⟩, [⟨.duty, "personal representative", "file account when estate ready", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/e", some 5⟩, [⟨.duty, "personal representative", "file account when court orders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 6⟩, [], true⟩,
    ⟨⟨x7, "2/a", some 7⟩, [⟨.duty, "personal representative", "include time period covered", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b", some 8⟩, [⟨.duty, "personal representative", "include total chargeable property value", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/c", some 9⟩, [⟨.duty, "personal representative", "include money and property received", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/d", some 10⟩, [⟨.duty, "personal representative", "include disbursements and accompanying evidence", [], ["order/rule of court or trust company"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/d/A", some 11⟩, [⟨.duty, "trust company personal representative", "maintain disbursement evidence for one year", [], [], "one year after final account", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/d/B", some 12⟩, [⟨.duty, "trust company personal representative", "permit inspection of disbursement evidence", [], [], "one year after final account", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/d/C", some 13⟩, [⟨.duty, "trust company personal representative", "include statement of maintained evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/e", some 14⟩, [⟨.duty, "personal representative", "include money and property on hand", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/f", some 15⟩, [⟨.duty, "personal representative", "include required or necessary condition information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/g", some 16⟩, [⟨.duty, "personal representative", "include declaration under penalty of perjury", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/a", some 18⟩, [⟨.power, "personal representative", "file statement in lieu of account", ["distributees consent in writing", "u:court orders otherwise"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/b", some 19⟩, [], true⟩,
    ⟨⟨x7, "3/b/A", some 20⟩, [⟨.duty, "personal representative", "include time period covered", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/b/B", some 21⟩, [⟨.duty, "personal representative", "include property value description", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/b/C", some 22⟩, [⟨.duty, "personal representative", "include recent financial account statements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/b/D", some 23⟩, [⟨.duty, "personal representative", "include list of unpaid claims", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/b/E", some 24⟩, [⟨.duty, "personal representative", "include reason estate not ready", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/b/F", some 25⟩, [⟨.duty, "personal representative", "include declaration under penalty of perjury", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/c", some 26⟩, [⟨.duty, "personal representative", "mail statement copy to unpaid creditors", [], [], "", "", "", [], ""⟩,
        ⟨.right, "creditor", "require personal representative file full account", [], [], "within 30 days of notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 27⟩, [], true⟩,
    ⟨⟨x7, "4/a", some 28⟩, [⟨.duty, "personal representative", "include statement of estate tax return", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/b", some 29⟩, [⟨.duty, "personal representative", "include statement of Oregon taxes paid", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/c", some 30⟩, [⟨.duty, "personal representative", "include request to retain tax reserve", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/d", some 31⟩, [⟨.duty, "personal representative", "include personal representative compensation statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/e", some 32⟩, [⟨.duty, "personal representative", "include petition for distribution judgment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/f", some 33⟩, [⟨.duty, "personal representative", "include escheat compliance documentation statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5/a", some 35⟩, [⟨.power, "personal representative", "file statement in lieu of final account", ["distributees consent and creditors paid"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5/a/A", some 36⟩, [], false⟩,
    ⟨⟨x7, "5/a/B", some 37⟩, [], false⟩,
    ⟨⟨x7, "5/b", some 38⟩, [], true⟩,
    ⟨⟨x7, "5/b/A", some 39⟩, [⟨.duty, "personal representative", "include time period covered", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5/b/B", some 40⟩, [⟨.duty, "personal representative", "include statement that creditors are paid", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5/b/C", some 41⟩, [⟨.duty, "personal representative", "include subsection (4) statements and petition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5/b/D", some 42⟩, [⟨.duty, "personal representative", "include declaration under penalty of perjury", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6", some 43⟩, [⟨.exemption, "personal representative", "no notice of time for objections required", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "7", some 44⟩, [⟨.power, "Chief Justice of Supreme Court", "specify form and contents of accounts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44]⟩

noncomputable def c_s116_093 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "personal representative", "set time for filing objections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [⟨.duty, "personal representative", "mail final account and notice", [], [], "not less than 20 days before", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.duty, "personal representative", "mail final account and notice to creditors", [], [], "not less than 20 days before", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 3⟩, [⟨.duty, "personal representative", "mail notice to Attorney General", ["charitable or religious beneficiary qualifies"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 4⟩, [⟨.exemption, "personal representative", "notice need not be mailed to self", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 5⟩, [⟨.duty, "personal representative", "file proof of mailing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 6⟩, [⟨.duty, "personal representative", "mail final account to presenting agency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "6", some 7⟩, [⟨.power, "Oregon Health Authority", "adopt rules designating Department of Human Services", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s116_103 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.right, "person entitled to notice", "file objections to final account", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "fix time for hearing on objections", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s116_113 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "court", "enter general judgment of final distribution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [⟨.duty, "court", "contain findings regarding advancements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [⟨.duty, "court", "contain findings regarding spousal election", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/c", some 3⟩, [⟨.duty, "court", "contain findings regarding renunciation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/d", some 4⟩, [⟨.duty, "court", "contain findings regarding lapse", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/e", some 5⟩, [⟨.duty, "court", "contain findings regarding adjudicated controversies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/f", some 6⟩, [⟨.duty, "court", "contain findings confirming or modifying partial distribution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/g", some 7⟩, [⟨.duty, "court", "contain findings regarding retainer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/h", some 8⟩, [⟨.duty, "court", "contain findings regarding special fund claims", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/i", some 9⟩, [⟨.duty, "court", "contain findings regarding contingent claims", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/j", some 10⟩, [⟨.duty, "court", "contain findings regarding requested reserve", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/k", some 11⟩, [⟨.duty, "court", "contain findings regarding attorney fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/L", some 12⟩, [⟨.duty, "court", "contain findings approving final account or statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 13⟩, [⟨.effect, "judgment of final distribution", "operates as property transfer between persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 14⟩, [⟨.effect, "judgment of final distribution", "conclusively determines successors and interests", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s116_123 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.effect, "personal representative and surety", "relieved from administration liability", ["final account approved"], ["vacation, appeal, ORS 116.213"], "", "", "", [], ""⟩,
        ⟨.power, "court", "disapprove account in whole or part", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "surcharge representative for loss from breach", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "deny representative compensation in whole or part", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s116_133 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "distributees' shares", "abate to effectuate testator's intent", ["will expresses order or purpose defeated"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [], true⟩,
    ⟨⟨x12, "2/a", some 2⟩, [⟨.effect, "undisposed property", "abates first", [], ["ORS 112.405", "ORS 114.600-114.725"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/b", some 3⟩, [⟨.effect, "residuary devises", "abate second", [], ["ORS 112.405", "ORS 114.600-114.725"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/c", some 4⟩, [⟨.effect, "general devises", "abate third", [], ["ORS 112.405", "ORS 114.600-114.725"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/d", some 5⟩, [⟨.effect, "specific devises", "abate fourth", [], ["ORS 112.405", "ORS 114.600-114.725"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 6⟩, [⟨.effect, "general devise charged on property", "considered specific devise to charged value", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "general devise charged on property", "considered general devise to failed extent", ["charged thing fails or insufficient"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 7⟩, [⟨.effect, "distributees within classification", "abate proportionally to full distribution shares", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5", some 8⟩, [⟨.exemption, "tangible personal nonbusiness property recipient", "contribute from that property", [], ["substantial amount and ordered by court"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "6", some 9⟩, [⟨.duty, "distributees", "adjust or contribute from remaining assets", ["preferred devise sold or used"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s116_143 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.definition, "discount rate", "auction average rate on 91-day T-bills", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court or representative", "determine discount rate before May/Nov 15", [], [], "before May 15 and November 15", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.effect, "general pecuniary devises", "bear interest at discount rate", ["not entitled to ORS 116.007(2) income"], ["contrary intent", "court order"], "one year post-appointment until payment", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s116_153 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.duty, "representative", "offset distributee's debt against distributee's interest", [], [], "", "", "", [], ""⟩,
        ⟨.right, "distributee", "assert direct proceeding defenses to debt", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "offset and retainer right", "prior and superior to creditors and heirs", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s116_163 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.power, "court", "authorize delivery to foreign personal representative", ["administration complete and ready for distribution"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s116_173 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [⟨.definition, "property subject to court's jurisdiction", "owned property subject to administration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b", some 2⟩, [⟨.definition, "property subject to court's jurisdiction", "income received during estate administration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/c", some 3⟩, [⟨.definition, "property subject to court's jurisdiction", "gains realized exceeding asset valuation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/d", some 4⟩, [⟨.definition, "property subject to court's jurisdiction", "unrealized gains on acquired assets", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/e", some 5⟩, [⟨.definition, "property subject to court's jurisdiction", "wrongful death claim proceeds recovered", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/a", some 7⟩, [⟨.duty, "representative", "value asset at highest inventory/account value", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/b", some 8⟩, [⟨.duty, "representative", "value materially misstated asset at correctly-stated value", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 9⟩, [⟨.right, "personal representative", "receive statutory commission compensation", [], ["ORS 113.038 grant"], "", "", "", [], ""⟩,
        ⟨.prohibition, "multiple personal representatives", "increase aggregate compensation", [], [], "", "", "", [], ""⟩,
        ⟨.power, "multiple personal representatives", "divide compensation by agreement or order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/a", some 10⟩, [], true⟩,
    ⟨⟨x16, "3/a/A", some 11⟩, [⟨.effect, "personal representative commission", "seven percent of first $1,000", [], [], "", "7% of sum <= $1,000", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/a/B", some 12⟩, [⟨.effect, "personal representative commission", "four percent between $1,000 and $10,000", [], [], "", "4% of sum $1,000-$10,000", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/a/C", some 13⟩, [⟨.effect, "personal representative commission", "three percent between $10,000 and $50,000", [], [], "", "3% of sum $10,000-$50,000", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/a/D", some 14⟩, [⟨.effect, "personal representative commission", "two percent above $50,000", [], [], "", "2% of sum > $50,000", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/b", some 15⟩, [⟨.effect, "personal representative commission", "one percent of reportable non-court property", [], [], "", "1% of non-court taxable property", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 16⟩, [⟨.power, "court", "allow further compensation for extraordinary services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 17⟩, [], true⟩,
    ⟨⟨x16, "5/a", some 18⟩, [⟨.right, "personal representative", "receive testamentary compensation only", [], ["written renunciation filed before appointment"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5/b", some 19⟩, [⟨.prohibition, "personal representative compensation", "exceed subsection (3) and (4) compensation", ["estate assets insufficient for expenses/claims"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s116_183 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "court", "allow necessary administration expenses in final account", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "allow partial expense award prior to final", ["petition shows final reasonably impossible"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/a", some 2⟩, [⟨.procedure, "court", "award reasonable attorney fees considering statutory factors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/b", some 3⟩, [⟨.duty, "court", "allow attorney to submit supporting materials", [], [], "before awarding less than requested", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 4⟩, [⟨.right, "personal representative", "receive necessary expenses for good-faith proceedings", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4]⟩

noncomputable def c_s116_193 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.duty, "court", "order estate escheat to State Treasurer", ["four months elapsed", "no known heir"], [], "after four months from notice", "", "", [], ""⟩,
        ⟨.effect, "estate administration", "summarily closed without further proceeding", ["order of escheat entered"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s116_203 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.duty, "personal representative", "file motion requesting order to liquidate/pay", ["property undelivered 30 days post-judgment"], [], "within 30 days post-judgment", "", "", [], ""⟩,
        ⟨.duty, "personal representative", "obtain receipt from State Treasurer", [], [], "", "", "", [], ""⟩,
        ⟨.right, "person entitled", "apply for and recover escheated funds", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s116_205 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.duty, "personal representative", "use best efforts to liquidate escheated property", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "personal representative", "retain unliquidated property for delivery to Treasurer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.prohibition, "personal representative", "deliver property with insubstantial commercial value", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "personal representative", "destroy or dispose of insubstantial property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.duty, "personal representative", "execute and record conforming deed", [], [], "", "", "county where real property located", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s116_208 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.permission, "personal representative", "move to close no-asset estate", ["no assets known or possessed"], [], "at least 4 months after ORS 113.145", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.procedure, "motion to close", "state no assets and petition purpose accomplished", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.duty, "personal representative", "set objection time and mail motion", [], [], "not less than 20 days before time", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 3⟩, [⟨.duty, "court", "enter general judgment closing and discharging", ["motion granted"], [], "", "", "", [], ""⟩,
        ⟨.effect, "discharge entry", "releases representative and bars actions", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "permit action against discharged representative", ["fraud, misrepresentation, or excusable neglect"], [], "within one year after judgment", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s116_213 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.duty, "court", "enter supplemental judgment of discharge", ["satisfactory distribution receipts filed"], [], "", "", "", [], ""⟩,
        ⟨.effect, "discharge entry", "releases representative and surety and bars actions", [], ["ORS 115.004"], "", "", "", [], ""⟩,
        ⟨.power, "court", "permit action against representative and surety", ["fraud, misrepresentation, or excusable neglect"], [], "within one year after discharge", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s116_223 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.duty, "personal representative", "record deed in county where property situated", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "bargain and sale deed execution", "excludes personal representative from chain of title", [], ["representative is heir, devisee, or successor"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s116_233 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.power, "court", "order reopening of decedent's estate", ["discovered property, unperformed act, proper cause"], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "reappoint former or appoint new personal representative", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "original administration laws", "apply to reopened estate", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "any person", "assert already adjudicated or barred claim", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s116_243 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.duty, "court clerk or administrator", "furnish titles of open contested/heirless estates", ["requested by State Treasurer", "open >3 years"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s116_253 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.right, "claimant without knowledge or proof", "claim escheated property or proceeds", [], [], "within 10 years death or 8 order", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.procedure, "claimant", "file petition with State Treasurer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/a", some 2⟩, [⟨.procedure, "claimant", "include perjury declaration or unsworn foreign declaration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/b", some 3⟩, [⟨.procedure, "claimant", "include claimant's age and residence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/c", some 4⟩, [⟨.procedure, "claimant", "include brief description of escheated property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/d", some 5⟩, [⟨.procedure, "claimant", "include statement of lawful entitlement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/e", some 6⟩, [⟨.procedure, "claimant", "include lack of knowledge or new evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/f", some 7⟩, [⟨.procedure, "claimant", "include basis of claim and decedent relationship", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/g", some 8⟩, [⟨.procedure, "claimant", "include timeliness statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/h", some 9⟩, [⟨.procedure, "claimant", "include status of non-claimant petitioner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 10⟩, [], false⟩,
    ⟨⟨x26, "3/a", some 11⟩, [⟨.duty, "State Treasurer", "pay proportional share without interest less costs", ["claimant entitled and proceeds held"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3/b", some 12⟩, [⟨.duty, "State Treasurer", "transfer property without interest subject to costs", ["claimant entitled and property held"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4", some 13⟩, [⟨.power, "State Treasurer", "deduct care costs of institutionalized person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "5", some 14⟩, [⟨.effect, "decedent's death", "presumed on date shown in death record", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "6", some 15⟩, [⟨.right, "aggrieved person", "seek contested case hearing under ORS 183", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s116_263 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.permission, "debtor or property possessor", "pay debt or deliver property to representative", ["affidavit presented", "3+ months post-death"], [], "3 months or more after death", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/a", some 1⟩, [⟨.procedure, "foreign personal representative affidavit", "state date of death", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/b", some 2⟩, [⟨.procedure, "foreign personal representative affidavit", "state no local administration is pending", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/c", some 3⟩, [⟨.procedure, "foreign personal representative affidavit", "state representative entitled to payment or delivery", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 4⟩, [⟨.effect, "good faith payment or delivery", "discharges debtor or personal property possessor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 5⟩, [⟨.prohibition, "debtor or property possessor", "pay or deliver to foreign representative", ["resident creditor gave notice not to"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s116_303 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [], true⟩,
    ⟨⟨x28, "1", some 0⟩, [⟨.definition, "estate", "gross estate for federal/state estate tax", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.definition, "person", "individual, business, government or legal entity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 2⟩, [⟨.definition, "person interested in the estate", "person entitled to or who received property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "4", some 3⟩, [⟨.definition, "state", "US state, territory, DC or Puerto Rico", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "5", some 4⟩, [⟨.definition, "tax", "estate tax, interest and additions", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s116_313 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.duty, "estate", "apportion tax among persons interested proportionally", [], ["will or revocable trust provides otherwise"], "", "", "", [], ""⟩,
        ⟨.procedure, "estate", "use estate tax values for apportionment", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "will or revocable trust method", "controls tax apportionment", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "mere direction to pay debts/taxes", "not direction against apportionment", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s116_323 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.power, "court", "determine tax apportionment on petition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.power, "court", "direct equitable apportionment of penalties/interest", ["inequitable under ORS 116.313"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 2⟩, [⟨.power, "court", "charge personal representative with penalties/interest", ["delay caused by representative negligence"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4", some 3⟩, [⟨.effect, "probate court apportionment determination", "prima facie correct in recovery suits", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s116_333 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.permission, "personal representative or possessor", "withhold tax attributable to interest", [], [], "", "", "upon distribution to person", [], ""⟩,
        ⟨.permission, "personal representative or possessor", "recover tax deficiency from interested person", ["distributable property insufficient"], [], "", "", "", [], ""⟩,
        ⟨.permission, "personal representative or possessor", "recover apportioned tax from interested person", ["property not in possession"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.duty, "distributee", "provide bond or security for apportionment", ["property distributed before final apportionment"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s116_343 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.duty, "apportionment authority", "allow for exemptions, classifications, deductions, credits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [⟨.effect, "exemption or deduction", "inures to relationship or purpose beneficiary", [], ["prior non-deductible present interest"], "", "", "", [], ""⟩,
        ⟨.duty, "present interest beneficiary", "pay apportionable tax from principal", ["interest subject to prior present interest"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3", some 2⟩, [⟨.effect, "deduction or foreign tax credit", "inures proportionately to all apportioned persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "4", some 3⟩, [⟨.effect, "estate tax credit", "inures to chargeable persons reducing tax", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "5", some 4⟩, [⟨.effect, "qualifying marital or charitable transfer", "excluded from computation and apportionment", ["not deductible solely due to tax"], [], "", "", "", [], ""⟩,
        ⟨.exemption, "deduction under IRC 2053(d)", "subsection 5 does not apply", ["estate would be deprived of deduction"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s116_353 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [⟨.exemption, "temporary or income interest", "not subject to apportionment with remainder", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "temporary and remainder tax", "chargeable against corpus of property", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s116_363 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [⟨.exemption, "personal representative or possessor", "no duty to sue until three months", [], [], "three months following final tax determination", "", "", [], ""⟩,
        ⟨.exemption, "personal representative or possessor", "not liable for uncollectible tax", ["suit brought within reasonable time"], [], "", "", "", [], ""⟩,
        ⟨.effect, "unrecoverable tax amount", "equitably apportioned among other interested persons", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s116_373 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [⟨.power, "foreign personal representative", "sue in Oregon to recover tax", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "foreign court apportionment", "prima facie correct", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s116_383 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.purpose, "Uniform Estate Tax Apportionment Act", "effectuate uniformity among enacting states", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s116_007, c_s116_013, c_s116_023, c_s116_033, c_s116_043, c_s116_063, c_s116_073, c_s116_083, c_s116_093, c_s116_103, c_s116_113, c_s116_123, c_s116_133, c_s116_143, c_s116_153, c_s116_163, c_s116_173, c_s116_183, c_s116_193, c_s116_203, c_s116_205, c_s116_208, c_s116_213, c_s116_223, c_s116_233, c_s116_243, c_s116_253, c_s116_263, c_s116_303, c_s116_313, c_s116_323, c_s116_333, c_s116_343, c_s116_353, c_s116_363, c_s116_373, c_s116_383]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s116_007, c_s116_013, c_s116_023, c_s116_033, c_s116_043, c_s116_063, c_s116_073, c_s116_083, c_s116_093, c_s116_103, c_s116_113, c_s116_123, c_s116_133, c_s116_143, c_s116_153, c_s116_163, c_s116_173, c_s116_183, c_s116_193, c_s116_203, c_s116_205, c_s116_208, c_s116_213, c_s116_223, c_s116_233, c_s116_243, c_s116_253, c_s116_263, c_s116_303, c_s116_313, c_s116_323, c_s116_333, c_s116_343, c_s116_353, c_s116_363, c_s116_373, c_s116_383].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T116.N0
