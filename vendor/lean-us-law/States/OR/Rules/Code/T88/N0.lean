import UsLaw.Kernel.Norm
import States.OR.Code.T88.S0

namespace States.OR.Rules.Code.T88.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T88.«s88.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T88.«s88.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T88.«s88.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T88.«s88.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T88.«s88.050»
noncomputable abbrev x5 : Sec := States.OR.Code.T88.«s88.060»
noncomputable abbrev x6 : Sec := States.OR.Code.T88.«s88.090»
noncomputable abbrev x7 : Sec := States.OR.Code.T88.«s88.100»
noncomputable abbrev x8 : Sec := States.OR.Code.T88.«s88.103»
noncomputable abbrev x9 : Sec := States.OR.Code.T88.«s88.106»
noncomputable abbrev x10 : Sec := States.OR.Code.T88.«s88.110»
noncomputable abbrev x11 : Sec := States.OR.Code.T88.«s88.120»
noncomputable abbrev x12 : Sec := States.OR.Code.T88.«s88.710»
noncomputable abbrev x13 : Sec := States.OR.Code.T88.«s88.720»
noncomputable abbrev x14 : Sec := States.OR.Code.T88.«s88.740»

noncomputable def c_s88_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1/a", some 1⟩, [⟨.duty, "lienholder", "foreclose lien and sell property by suit", [], ["otherwise provided by law"], "", "", "", [], ""⟩,
        ⟨.duty, "court", "declare debt amount in judgment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.duty, "court", "include money award against debtor or obligor", ["personal obligation given", "plaintiff requests"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/c", some 3⟩, [⟨.exemption, "chapter provisions on personalty", "do not exclude other rights or remedies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/a", some 5⟩, [⟨.duty, "plaintiff", "attach foreclosure warning notice to complaint", [], [], "", "", "residential trust deed", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b", some 6⟩, [⟨.duty, "plaintiff", "insert telephone numbers and website addresses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/a", some 8⟩, [⟨.duty, "plaintiff", "attach compliance certificate, affidavit, or notice", [], [], "", "", "residential trust deed complaint", [], ""⟩], true⟩,
    ⟨⟨x0, "3/a/A", some 9⟩, [], true⟩,
    ⟨⟨x0, "3/a/B", some 10⟩, [], true⟩,
    ⟨⟨x0, "3/a/C", some 11⟩, [], true⟩,
    ⟨⟨x0, "3/a/D", some 12⟩, [], true⟩,
    ⟨⟨x0, "3/b/A", some 14⟩, [⟨.power, "court", "dismiss without prejudice or stay suit", ["required document missing", "or notice filed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/b/A/i", some 15⟩, [], true⟩,
    ⟨⟨x0, "3/b/A/ii", some 16⟩, [], true⟩,
    ⟨⟨x0, "3/b/B", some 17⟩, [⟨.power, "court", "release stay upon filing required document", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/b/C", some 18⟩, [⟨.power, "court", "award prevailing defendant costs and fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 19⟩, [⟨.duty, "plaintiff", "include ORS 408.515 information with summons", [], ["ORS 408.515 (3)"], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 5, some 6, some 8, some 9, some 10, some 11, some 12, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s88_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.permission, "plaintiff", "join real property foreclosure with quiet title", ["same property", "separately stated"], [], "", "", "", [], ""⟩,
        ⟨.permission, "party", "be joined if proper to either suit", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "render judgment determining paramount title", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s88_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.duty, "plaintiff", "join subsequent lienholders and personal obligors", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "plaintiff or court", "join prior lienholder as defendant", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "omitted junior lienholder", "barred if failing to redeem in 5 years", [], [], "", "5 years", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s88_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.prohibition, "lienholder", "maintain foreclosure suit during debt action", [], ["judgment recovered and execution returned unsatisfied"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s88_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.duty, "court", "render like judgment for defendant lienholder", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "specify priority order for satisfying multiple debts", ["two or more liens foreclosed"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s88_060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.procedure, "judgment creditor", "enforce judgment by execution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.power, "filing party", "issue execution against property adjudged sold", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.permission, "judgment creditor", "enforce money award deficiency by execution", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "judgment for multiple parties", "separate judgment enforceable accordingly", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s88_090 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.duty, "court", "enter foreclosure judgment when installment not due", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "order sale of whole or partial property", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "judgment creditor", "enforce remainder of foreclosure upon future default", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s88_100 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.duty, "court", "dismiss suit upon payment before judgment", [], [], "before judgment", "", "", [], ""⟩,
        ⟨.duty, "court and clerk", "terminate judgment effect and recall execution", [], [], "payment after judgment before sale", "", "", [], ""⟩,
        ⟨.duty, "court", "specify present value sum for unmatured installment", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s88_103 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.effect, "all judgment remedies", "expire when foreclosure sale made", ["purchase money mortgage", "proceeds inadequate"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [⟨.effect, "all judgment remedies", "apply if seller mortgage for real property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.effect, "all judgment remedies", "apply if nonseller mortgage under $50,000", [], [], "after September 13, 1975", "up to $50,000", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 3⟩, [⟨.effect, "grantor deficiency remedies", "expire upon sale under multiple mortgages", ["single lender/seller", "primary residence"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s88_106 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.duty, "court", "order mortgaged property sold", [], [], "", "", "judgment of foreclosure", [], ""⟩,
        ⟨.right, "debtor or successor", "redeem property like execution sale", [], [], "", "", "ORS 18.860 to 18.993", [], ""⟩,
        ⟨.effect, "sheriff's deed on foreclosure judgment", "same effect as execution sale deed", [], [], "", "", "ORS 18.860 to 18.993", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s88_110 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.effect, "real property mortgage", "ceases being lien after 10 years", [], ["ORS 88.120"], "10 years from debt maturity/term/extension", "", "", [], ""⟩,
        ⟨.effect, "real property mortgage", "conclusively presumed paid and discharged", [], ["ORS 88.120"], "after 10 years", "", "", [], ""⟩,
        ⟨.prohibition, "mortgagee", "maintain suit for foreclosure", [], ["ORS 88.120"], "after 10 years", "", "", [], ""⟩,
        ⟨.effect, "execution date of mortgage or memorandum", "deemed maturity date and expiration of term", ["maturity or term not disclosed"], [], "", "", "", [], ""⟩,
        ⟨.effect, "execution date of earliest recorded document", "determines maturity date and term expiration", ["mortgage and memoranda silent on maturity"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s88_120 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.exemption, "mortgage on real property", "foreclosure not barred by ORS 88.110", ["held of record by Oregon"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [⟨.exemption, "mortgage on real property", "foreclosure not barred by ORS 88.110", ["voluntary payment within preceding 10 years", "original mortgagor still owns", "no third-party lien attached"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [⟨.exemption, "mortgage on real property", "foreclosure not barred by ORS 88.110", ["all conditions in 1/a to 1/c exist"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/c", some 3⟩, [⟨.exemption, "mortgage on real property", "foreclosure not barred by ORS 88.110", ["all conditions in 1/a to 1/c exist"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 4⟩, [⟨.effect, "unenforceable mortgage", "does not become enforceable upon state transfer", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s88_710 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.definition, "lien", "charge upon property for debt to state", [], [], "", "", "ORS 88.710 to 88.740", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s88_720 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.power, "Department of Veterans' Affairs", "bid in or redeem foreclosed property", ["beneficial to state", "on agency advice"], [], "", "maximum appraised value", "", [], ""⟩,
        ⟨.power, "Department of Veterans' Affairs", "acquire title to real property for state", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Veterans' Affairs", "accept deeds in lieu of foreclosure", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Veterans' Affairs", "repair, improve, alter, insure or pay taxes", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Veterans' Affairs", "sell, transfer, lease, assign or administer", [], [], "", "", "manner of ORS 407.135", [], ""⟩,
        ⟨.duty, "Department of Veterans' Affairs", "undertake to sell property after acquiring title", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Department of Veterans' Affairs", "engage in competing private enterprise", [], ["renting or leasing held property"], "", "", "", [], ""⟩,
        ⟨.power, "Department of Veterans' Affairs", "exercise control of property held by state", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s88_740 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.power, "Department of Veterans' Affairs", "use surplus Bond Sinking Account moneys", [], ["tax levies and refunding bond moneys"], "", "", "ORS 88.710 to 88.740", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.effect, "acquired property", "represents Bond Sinking Account investment", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Veterans' Affairs", "deposit disposition proceeds into Sinking Account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [], true⟩,
    ⟨⟨x14, "3/a", some 3⟩, [⟨.power, "Department of Veterans' Affairs", "pay General Fund balance on contracts", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "contract interest", "represents Bond Sinking Account investment", ["payment made to General Fund"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/b", some 4⟩, [⟨.power, "Department of Veterans' Affairs", "pay General Fund for acquisition moneys", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "unsold properties", "represent Bond Sinking Account investment", ["payment made to General Fund"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def all : List Coverage := [c_s88_010, c_s88_020, c_s88_030, c_s88_040, c_s88_050, c_s88_060, c_s88_090, c_s88_100, c_s88_103, c_s88_106, c_s88_110, c_s88_120, c_s88_710, c_s88_720, c_s88_740]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s88_010, c_s88_020, c_s88_030, c_s88_040, c_s88_050, c_s88_060, c_s88_090, c_s88_100, c_s88_103, c_s88_106, c_s88_110, c_s88_120, c_s88_710, c_s88_720, c_s88_740].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T88.N0
