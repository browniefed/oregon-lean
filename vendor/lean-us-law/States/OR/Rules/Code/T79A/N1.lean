import UsLaw.Kernel.Norm
import States.OR.Code.T79A.S0

namespace States.OR.Rules.Code.T79A.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T79A.«s79A.6150»
noncomputable abbrev x1 : Sec := States.OR.Code.T79A.«s79A.6160»
noncomputable abbrev x2 : Sec := States.OR.Code.T79A.«s79A.6170»
noncomputable abbrev x3 : Sec := States.OR.Code.T79A.«s79A.6180»
noncomputable abbrev x4 : Sec := States.OR.Code.T79A.«s79A.6190»
noncomputable abbrev x5 : Sec := States.OR.Code.T79A.«s79A.6200»
noncomputable abbrev x6 : Sec := States.OR.Code.T79A.«s79A.6210»
noncomputable abbrev x7 : Sec := States.OR.Code.T79A.«s79A.6220»
noncomputable abbrev x8 : Sec := States.OR.Code.T79A.«s79A.6230»
noncomputable abbrev x9 : Sec := States.OR.Code.T79A.«s79A.6240»
noncomputable abbrev x10 : Sec := States.OR.Code.T79A.«s79A.6250»
noncomputable abbrev x11 : Sec := States.OR.Code.T79A.«s79A.6260»
noncomputable abbrev x12 : Sec := States.OR.Code.T79A.«s79A.6270»
noncomputable abbrev x13 : Sec := States.OR.Code.T79A.«s79A.6280»

noncomputable def c_s79A_6150 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.duty, "secured party", "apply cash proceeds to reasonable expenses", [], [], "", "", "first priority", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.duty, "secured party", "apply proceeds to obligations secured", [], [], "", "", "second priority", [], ""⟩], true⟩,
    ⟨⟨x0, "1/c", some 3⟩, [⟨.duty, "secured party", "apply proceeds to subordinate interests", ["timely signed demand received", "senior to consignor"], [], "", "", "third priority", [], ""⟩], true⟩,
    ⟨⟨x0, "1/c/A", some 4⟩, [], true⟩,
    ⟨⟨x0, "1/c/B", some 5⟩, [], true⟩,
    ⟨⟨x0, "1/d", some 6⟩, [⟨.duty, "secured party", "pay proceeds to consignor", ["timely signed demand received"], [], "", "", "fourth priority", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 7⟩, [⟨.duty, "holder of subordinate interest", "furnish reasonable proof within reasonable time", ["requested by secured party"], [], "", "", "", [], ""⟩,
        ⟨.exemption, "secured party", "comply with subordinate demand", [], ["reasonable proof furnished"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 8⟩, [⟨.exemption, "secured party", "apply noncash proceeds of disposition", [], ["failure commercially unreasonable"], "", "", "", [], ""⟩,
        ⟨.duty, "secured party", "apply noncash proceeds in commercially reasonable manner", ["applying noncash proceeds"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 9⟩, [], true⟩,
    ⟨⟨x0, "4/a", some 10⟩, [⟨.duty, "secured party", "account to and pay debtor surplus", [], ["subsection (1)(d) applies"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/b", some 11⟩, [⟨.effect, "obligor", "liable for any deficiency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 12⟩, [], true⟩,
    ⟨⟨x0, "5/a", some 13⟩, [⟨.right, "debtor", "not entitled to surplus", [], [], "", "", "sale of accounts, chattel paper, notes", [], ""⟩], true⟩,
    ⟨⟨x0, "5/b", some 14⟩, [⟨.exemption, "obligor", "not liable for deficiency", [], [], "", "", "sale of accounts, chattel paper, notes", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 15⟩, [⟨.effect, "surplus or deficiency", "calculated using complying disposition proceeds formula", ["transferee related", "proceeds significantly below range"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/a", some 16⟩, [], true⟩,
    ⟨⟨x0, "6/b", some 17⟩, [], true⟩,
    ⟨⟨x0, "7", some 18⟩, [], true⟩,
    ⟨⟨x0, "7/a", some 19⟩, [⟨.effect, "good faith cash transferee", "takes cash proceeds free of lien", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7/b", some 20⟩, [⟨.exemption, "good faith cash transferee", "not obligated to apply proceeds to lien", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7/c", some 21⟩, [⟨.exemption, "good faith cash transferee", "not obligated to account for surplus", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s79A_6160 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x1, "1/a/A", some 2⟩, [⟨.definition, "explanation", "record stating surplus or deficiency amount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/a/B", some 3⟩, [⟨.definition, "explanation", "record providing calculation explanation under subsection 3", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/a/C", some 4⟩, [⟨.definition, "explanation", "record stating potential future debits or credits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/a/D", some 5⟩, [⟨.definition, "explanation", "record providing phone or address for info", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 6⟩, [⟨.definition, "request", "signed record requesting explanation sent after disposition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b/A", some 7⟩, [], true⟩,
    ⟨⟨x1, "1/b/B", some 8⟩, [], true⟩,
    ⟨⟨x1, "1/b/C", some 9⟩, [], true⟩,
    ⟨⟨x1, "2", some 10⟩, [], true⟩,
    ⟨⟨x1, "2/a", some 11⟩, [⟨.duty, "secured party", "send explanation to debtor or obligor", [], [], "before paying surplus or demand; within 14 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/a/A", some 12⟩, [], true⟩,
    ⟨⟨x1, "2/a/B", some 13⟩, [], true⟩,
    ⟨⟨x1, "2/b", some 14⟩, [⟨.duty, "secured party", "send record waiving deficiency right", ["consumer obligor liable", "within 14 days"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 15⟩, [], true⟩,
    ⟨⟨x1, "3/a", some 16⟩, [⟨.duty, "secured party", "state aggregate secured obligation amount", [], [], "", "", "aggregate obligation", [], ""⟩], true⟩,
    ⟨⟨x1, "3/a/A", some 17⟩, [], true⟩,
    ⟨⟨x1, "3/a/B", some 18⟩, [], true⟩,
    ⟨⟨x1, "3/b", some 19⟩, [⟨.duty, "secured party", "state proceeds of disposition amount", [], [], "", "", "proceeds", [], ""⟩], true⟩,
    ⟨⟨x1, "3/c", some 20⟩, [⟨.duty, "secured party", "state aggregate obligations less proceeds", [], [], "", "", "net obligation", [], ""⟩], true⟩,
    ⟨⟨x1, "3/d", some 21⟩, [⟨.duty, "secured party", "state known disposition expenses and fees", [], [], "", "", "expenses", [], ""⟩], true⟩,
    ⟨⟨x1, "3/e", some 22⟩, [⟨.duty, "secured party", "state known credits and rebates", [], [], "", "", "credits", [], ""⟩], true⟩,
    ⟨⟨x1, "3/f", some 23⟩, [⟨.duty, "secured party", "state amount of surplus or deficiency", [], [], "", "", "result", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 24⟩, [⟨.effect, "explanation", "particular phrasing not required; substantial compliance sufficient", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 25⟩, [⟨.right, "debtor or consumer obligor", "one free response per six-month period", [], ["explanation sent under subsection (2)(a)"], "", "", "", [], ""⟩,
        ⟨.power, "secured party", "charge up to $25 per additional response", [], [], "", "up to $25", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25]⟩

noncomputable def c_s79A_6170 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.effect, "disposition after default", "transfers debtor's rights to value transferee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.effect, "disposition after default", "discharges security interest under which made", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c", some 3⟩, [⟨.effect, "disposition after default", "discharges subordinate security interests and liens", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 4⟩, [⟨.effect, "good faith transferee", "takes free of subordinate interests and rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 5⟩, [], true⟩,
    ⟨⟨x2, "3/a", some 6⟩, [⟨.effect, "non-qualifying transferee", "takes collateral subject to debtor rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b", some 7⟩, [⟨.effect, "non-qualifying transferee", "takes collateral subject to disposition security interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/c", some 8⟩, [⟨.effect, "non-qualifying transferee", "takes collateral subject to other liens", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s79A_6180 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.effect, "secondary obligor", "acquires secured party rights and duties", ["assignment, transfer, or subrogation occurs"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x3, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x3, "2", some 4⟩, [], true⟩,
    ⟨⟨x3, "2/a", some 5⟩, [⟨.effect, "assignment, transfer or subrogation", "is not disposition under ORS 79A.6100", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 6⟩, [⟨.effect, "assignment, transfer or subrogation", "relieves secured party of further chapter duties", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s79A_6190 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.definition, "transfer statement", "signed record stating default, remedies, transferee rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x4, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x4, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x4, "2", some 5⟩, [⟨.right, "transferee", "transfer of record of debtor's rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/a", some 6⟩, [⟨.duty, "recording official", "accept transfer statement", ["presented with fee and form"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b", some 7⟩, [⟨.duty, "recording official", "promptly amend records to reflect transfer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/c", some 8⟩, [⟨.duty, "recording official", "issue new certificate of title to transferee", ["applicable"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 9⟩, [⟨.effect, "transfer of record title", "not a disposition; does not relieve duties", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s79A_6200 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.power, "secured party", "accept collateral in satisfaction of obligation", [], ["subsection 7", "objection", "consumer debtor in possession"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x5, "1/b/A", some 3⟩, [], true⟩,
    ⟨⟨x5, "1/b/B", some 4⟩, [], true⟩,
    ⟨⟨x5, "1/c", some 5⟩, [], true⟩,
    ⟨⟨x5, "1/d", some 6⟩, [], true⟩,
    ⟨⟨x5, "2", some 7⟩, [⟨.effect, "acceptance of collateral", "ineffective unless consented to and conditions met", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/a", some 8⟩, [], true⟩,
    ⟨⟨x5, "2/b", some 9⟩, [], true⟩,
    ⟨⟨x5, "3", some 10⟩, [], true⟩,
    ⟨⟨x5, "3/a", some 11⟩, [⟨.effect, "debtor consent", "partial satisfaction requires signed post-default record", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/b", some 12⟩, [⟨.effect, "debtor consent", "full satisfaction requires signed record or non-objection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/b/A", some 13⟩, [], true⟩,
    ⟨⟨x5, "3/b/B", some 14⟩, [], true⟩,
    ⟨⟨x5, "3/b/C", some 15⟩, [], true⟩,
    ⟨⟨x5, "4", some 16⟩, [], true⟩,
    ⟨⟨x5, "4/a", some 17⟩, [⟨.procedure, "objecting party", "deliver objection within 20 days of notice", [], [], "within 20 days", "", "proposal sent under ORS 79A.6210", [], ""⟩], true⟩,
    ⟨⟨x5, "4/b", some 18⟩, [⟨.procedure, "objecting party", "deliver objection within 20 days or pre-consent", [], [], "", "", "other cases", [], ""⟩], true⟩,
    ⟨⟨x5, "4/b/A", some 19⟩, [], true⟩,
    ⟨⟨x5, "4/b/B", some 20⟩, [], true⟩,
    ⟨⟨x5, "5", some 21⟩, [⟨.duty, "secured party", "dispose of consumer goods within subsection 6", ["60 percent paid"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/a", some 22⟩, [], true⟩,
    ⟨⟨x5, "5/b", some 23⟩, [], true⟩,
    ⟨⟨x5, "6", some 24⟩, [], true⟩,
    ⟨⟨x5, "6/a", some 25⟩, [⟨.procedure, "secured party", "dispose of collateral within 180 days", [], [], "within 180 days of possession", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6/b", some 26⟩, [⟨.procedure, "secured party", "dispose of collateral within agreed period", ["post-default agreement by all obligors"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "7", some 27⟩, [⟨.prohibition, "secured party", "accept collateral in partial satisfaction", [], [], "", "", "consumer transaction", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27]⟩

noncomputable def c_s79A_6210 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [⟨.duty, "secured party", "send acceptance proposal to lien claimants", ["signed notice received before debtor consented"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [⟨.duty, "secured party", "send proposal to perfected financing statement holders", ["perfected 10 days before debtor consent"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b/A", some 3⟩, [], true⟩,
    ⟨⟨x6, "1/b/B", some 4⟩, [], true⟩,
    ⟨⟨x6, "1/b/C", some 5⟩, [], true⟩,
    ⟨⟨x6, "1/c", some 6⟩, [⟨.duty, "secured party", "send proposal to certificate-perfected secured parties", ["perfected 10 days before debtor consent"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 7⟩, [⟨.duty, "secured party", "send partial satisfaction proposal to secondary obligors", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s79A_6220 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [⟨.effect, "acceptance of collateral", "discharges obligation to consented extent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [⟨.effect, "acceptance of collateral", "transfers debtor rights to secured party", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/c", some 3⟩, [⟨.effect, "acceptance of collateral", "discharges subject interest and subordinate liens", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/d", some 4⟩, [⟨.effect, "acceptance of collateral", "terminates subordinate interests", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 5⟩, [⟨.effect, "subordinate interest", "discharged or terminated despite chapter noncompliance", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s79A_6230 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.right, "debtor, secondary obligor, lienholder", "redeem collateral", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "redeeming person", "tender fulfillment of obligations, expenses, and fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x8, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x8, "3", some 4⟩, [⟨.effect, "redemption", "may occur before collection, disposition, or acceptance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/a", some 5⟩, [], true⟩,
    ⟨⟨x8, "3/b", some 6⟩, [], true⟩,
    ⟨⟨x8, "3/c", some 7⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s79A_6240 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.power, "debtor or secondary obligor", "waive disposition notification by post-default agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.power, "debtor", "waive compulsory disposition by post-default agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.power, "debtor or secondary obligor", "waive redemption right by post-default agreement", [], ["consumer-goods transaction"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s79A_6250 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.power, "court", "order or restrain collection, enforcement or disposition", ["secured party noncompliance established"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.effect, "person", "liable for damages caused by noncompliance", [], ["subsections (3), (4) and (6)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [], true⟩,
    ⟨⟨x10, "3/a", some 3⟩, [⟨.right, "debtor, obligor, or lienholder", "recover damages in individual action", [], ["ORS 79A.6280"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/b", some 4⟩, [⟨.right, "debtor or secondary obligor", "recover at least $1,000 individually", ["consumer goods collateral"], ["ORS 79A.6280"], "", "at least $1,000", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/c", some 5⟩, [⟨.power, "court", "award reasonable attorney fees to prevailing party", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 6⟩, [⟨.right, "debtor whose deficiency eliminated", "recover damages for loss of surplus", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "debtor or secondary obligor", "otherwise recover under subsection (2)", ["deficiency eliminated or reduced"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5", some 7⟩, [⟨.right, "debtor, consumer obligor, named debtor", "recover $500 per instance individually", ["consumer transaction or goods", "under 5/a-e"], [], "", "$500", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5/a", some 8⟩, [⟨.other, "person", "fails to comply with ORS 79A.2080", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5/b", some 9⟩, [⟨.other, "person", "fails to comply with ORS 79A.2090", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5/c", some 10⟩, [⟨.other, "person", "unauthorized record filing not timely released", [], [], "within 10 days of request; after 2001-07-01", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5/d", some 11⟩, [⟨.other, "person", "fails to cause termination statement filing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5/e", some 12⟩, [⟨.other, "person", "fails to comply with ORS 79A.6160(2)", ["pattern or practice of noncompliance"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "6", some 13⟩, [⟨.right, "debtor or consumer obligor", "recover damages plus $500", ["failure to comply without cause"], [], "", "$500", "", [], ""⟩,
        ⟨.effect, "uninterested recipient of request", "has reasonable excuse for failure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "7", some 14⟩, [⟨.effect, "noncomplying secured party", "claim security interest only as requested", ["against person reasonably misled"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s79A_6260 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [⟨.exemption, "secured party", "need not prove compliance", [], ["compliance placed in issue", "consumer transactions"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [⟨.duty, "secured party", "establish compliance with ORS 79A.6010-79A.6280", ["compliance placed in issue"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/c", some 3⟩, [⟨.effect, "debtor or secondary obligor", "deficiency limited to excess over proceeds", ["secured party fails compliance proof"], ["ORS 79A.6280"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/c/A", some 4⟩, [⟨.effect, "deficiency limit formula", "proceeds of collection, enforcement, disposition, acceptance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/c/B", some 5⟩, [⟨.effect, "deficiency limit formula", "proceeds realized had secured party complied", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/d", some 6⟩, [⟨.effect, "proceeds that would have been", "equal to obligation, expenses, attorney fees", [], ["secured party proves lesser amount"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/e", some 7⟩, [⟨.duty, "debtor or obligor", "prove proceeds significantly below market range", ["calculated under ORS 79A.6150(6)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 8⟩, [⟨.purpose, "Oregon Legislative Assembly", "leave consumer transaction rules to court", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "court", "infer proper consumer rule from limitation", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "continue to apply established consumer approaches", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s79A_6270 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.effect, "greater amount obtainable otherwise", "not sufficient to preclude commercial reasonableness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [], true⟩,
    ⟨⟨x12, "2/a", some 2⟩, [⟨.effect, "disposition of collateral", "commercially reasonable if usual market manner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/b", some 3⟩, [⟨.effect, "disposition of collateral", "commercially reasonable if at current price", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/c", some 4⟩, [⟨.effect, "disposition of collateral", "commercially reasonable if conforming with practices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 5⟩, [], true⟩,
    ⟨⟨x12, "3/a", some 6⟩, [⟨.effect, "collection, enforcement, disposition, acceptance", "commercially reasonable if judicially approved", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/b", some 7⟩, [⟨.effect, "collection, enforcement, disposition, acceptance", "commercially reasonable if creditors committee approved", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/c", some 8⟩, [⟨.effect, "collection, enforcement, disposition, acceptance", "commercially reasonable if representative approved", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/d", some 9⟩, [⟨.effect, "collection, enforcement, disposition, acceptance", "commercially reasonable if assignee approved", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 10⟩, [⟨.exemption, "secured party", "approval under subsection (3) not required", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "lack of approval", "does not mean commercially unreasonable", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s79A_6280 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], true⟩,
    ⟨⟨x13, "1/a", some 1⟩, [⟨.exemption, "secured party", "not liable for failure to comply", ["secured party knows debtor and contact", "sub (6)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b", some 2⟩, [⟨.effect, "failure to comply", "does not affect deficiency liability", ["secured party knows debtor and contact", "sub (6)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 3⟩, [], true⟩,
    ⟨⟨x13, "2/a", some 4⟩, [⟨.exemption, "secured party", "not liable to debtor or obligor", [], ["knows debtor status, identity, and contact", "sub (6)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/a/A", some 5⟩, [], true⟩,
    ⟨⟨x13, "2/a/B", some 6⟩, [], true⟩,
    ⟨⟨x13, "2/a/C", some 7⟩, [], true⟩,
    ⟨⟨x13, "2/b", some 8⟩, [⟨.exemption, "secured party", "not liable to filed secured party", [], ["knows debtor status and identity", "sub (6)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b/A", some 9⟩, [], true⟩,
    ⟨⟨x13, "2/b/B", some 10⟩, [], true⟩,
    ⟨⟨x13, "3", some 11⟩, [⟨.exemption, "secured party", "not liable based on reasonable belief", ["reasonable reliance on debtor/obligor representation"], [], "", "", "", [], ""⟩,
        ⟨.effect, "person's deficiency liability", "unaffected based on reasonable belief", ["reasonable reliance on debtor/obligor representation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/a", some 12⟩, [], true⟩,
    ⟨⟨x13, "3/b", some 13⟩, [], true⟩,
    ⟨⟨x13, "4", some 14⟩, [⟨.exemption, "secured party", "not liable under ORS 79A.6250(3)(b)", [], [], "", "", "for failure under ORS 79A.6160", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 15⟩, [⟨.effect, "secured party liability", "limited to once per secured obligation", [], [], "", "", "under ORS 79A.6250(3)(b)", [], ""⟩], true⟩,
    ⟨⟨x13, "6", some 16⟩, [⟨.exemption, "secured party", "subsections (1) and (2) do not limit", ["later of control or attachment", "sub (6)(a)-(b)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "6/a", some 19⟩, [], true⟩,
    ⟨⟨x13, "6/b", some 20⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 19, some 20]⟩

noncomputable def all : List Coverage := [c_s79A_6150, c_s79A_6160, c_s79A_6170, c_s79A_6180, c_s79A_6190, c_s79A_6200, c_s79A_6210, c_s79A_6220, c_s79A_6230, c_s79A_6240, c_s79A_6250, c_s79A_6260, c_s79A_6270, c_s79A_6280]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s79A_6150, c_s79A_6160, c_s79A_6170, c_s79A_6180, c_s79A_6190, c_s79A_6200, c_s79A_6210, c_s79A_6220, c_s79A_6230, c_s79A_6240, c_s79A_6250, c_s79A_6260, c_s79A_6270, c_s79A_6280].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T79A.N1
