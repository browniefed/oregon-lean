import UsLaw.Kernel.Norm
import States.OR.Code.T311.S0

namespace States.OR.Rules.Code.T311.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T311.«s311.674»
noncomputable abbrev x1 : Sec := States.OR.Code.T311.«s311.675»
noncomputable abbrev x2 : Sec := States.OR.Code.T311.«s311.676»
noncomputable abbrev x3 : Sec := States.OR.Code.T311.«s311.678»
noncomputable abbrev x4 : Sec := States.OR.Code.T311.«s311.679»
noncomputable abbrev x5 : Sec := States.OR.Code.T311.«s311.681»
noncomputable abbrev x6 : Sec := States.OR.Code.T311.«s311.683»
noncomputable abbrev x7 : Sec := States.OR.Code.T311.«s311.684»
noncomputable abbrev x8 : Sec := States.OR.Code.T311.«s311.686»
noncomputable abbrev x9 : Sec := States.OR.Code.T311.«s311.687»
noncomputable abbrev x10 : Sec := States.OR.Code.T311.«s311.688»
noncomputable abbrev x11 : Sec := States.OR.Code.T311.«s311.689»
noncomputable abbrev x12 : Sec := States.OR.Code.T311.«s311.690»
noncomputable abbrev x13 : Sec := States.OR.Code.T311.«s311.691»
noncomputable abbrev x14 : Sec := States.OR.Code.T311.«s311.693»
noncomputable abbrev x15 : Sec := States.OR.Code.T311.«s311.694»
noncomputable abbrev x16 : Sec := States.OR.Code.T311.«s311.695»
noncomputable abbrev x17 : Sec := States.OR.Code.T311.«s311.696»
noncomputable abbrev x18 : Sec := States.OR.Code.T311.«s311.700»
noncomputable abbrev x19 : Sec := States.OR.Code.T311.«s311.701»
noncomputable abbrev x20 : Sec := States.OR.Code.T311.«s311.740»
noncomputable abbrev x21 : Sec := States.OR.Code.T311.«s311.745»
noncomputable abbrev x22 : Sec := States.OR.Code.T311.«s311.750»
noncomputable abbrev x23 : Sec := States.OR.Code.T311.«s311.755»
noncomputable abbrev x24 : Sec := States.OR.Code.T311.«s311.759»
noncomputable abbrev x25 : Sec := States.OR.Code.T311.«s311.761»
noncomputable abbrev x26 : Sec := States.OR.Code.T311.«s311.771»
noncomputable abbrev x27 : Sec := States.OR.Code.T311.«s311.775»
noncomputable abbrev x28 : Sec := States.OR.Code.T311.«s311.780»
noncomputable abbrev x29 : Sec := States.OR.Code.T311.«s311.785»
noncomputable abbrev x30 : Sec := States.OR.Code.T311.«s311.790»
noncomputable abbrev x31 : Sec := States.OR.Code.T311.«s311.795»
noncomputable abbrev x32 : Sec := States.OR.Code.T311.«s311.800»
noncomputable abbrev x33 : Sec := States.OR.Code.T311.«s311.804»
noncomputable abbrev x34 : Sec := States.OR.Code.T311.«s311.806»
noncomputable abbrev x35 : Sec := States.OR.Code.T311.«s311.807»
noncomputable abbrev x36 : Sec := States.OR.Code.T311.«s311.808»
noncomputable abbrev x37 : Sec := States.OR.Code.T311.«s311.812»
noncomputable abbrev x38 : Sec := States.OR.Code.T311.«s311.813»
noncomputable abbrev x39 : Sec := States.OR.Code.T311.«s311.814»
noncomputable abbrev x40 : Sec := States.OR.Code.T311.«s311.815»
noncomputable abbrev x41 : Sec := States.OR.Code.T311.«s311.821»
noncomputable abbrev x42 : Sec := States.OR.Code.T311.«s311.850»
noncomputable abbrev x43 : Sec := States.OR.Code.T311.«s311.855»
noncomputable abbrev x44 : Sec := States.OR.Code.T311.«s311.860»
noncomputable abbrev x45 : Sec := States.OR.Code.T311.«s311.865»
noncomputable abbrev x46 : Sec := States.OR.Code.T311.«s311.870»
noncomputable abbrev x47 : Sec := States.OR.Code.T311.«s311.990»

noncomputable def c_s311_674 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.duty, "Department of Revenue", "notify county assessor of deferral eligibility", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county assessor", "designate property as tax-deferred on roll", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.duty, "tax collector", "send tax statement to department upon request", [], [], "as taxes extended upon roll", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.effect, "actual taxes advanced", "accrue interest at six percent annually", [], [], "", "6 percent per annum", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/a", some 4⟩, [⟨.effect, "state liens", "for actual amount of taxes advanced", [], [], "deferred after October 3, 1979", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/b", some 5⟩, [⟨.effect, "state liens under ORS 311.673", "for gross amount of taxes extended", [], [], "deferred prior to October 3, 1979", "", "", [], ""⟩,
        ⟨.effect, "interest", "accrues on gross amount of taxes", [], [], "deferred prior to October 3, 1979", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 5]⟩

noncomputable def c_s311_675 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.duty, "Department of Revenue", "record list of tax-deferred properties", [], [], "", "", "mortgage records of county", [], ""⟩], true⟩,
    ⟨⟨x1, "2/a", some 2⟩, [⟨.effect, "recording of properties", "notice of lien for taxes, interest, fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 3⟩, [⟨.effect, "recording prior to 1990", "notice of lien whether amounts listed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/a", some 5⟩, [⟨.duty, "Department of Revenue", "file application for notation of security interest", [], [], "", "", "manufactured structure under ORS 308.875", [], ""⟩,
        ⟨.duty, "Department of Consumer and Business Services", "note lien as security interest", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "noted lien", "same effect as other security interests", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/b", some 6⟩, [⟨.power, "Department of Revenue", "file notice of lien as security interest", [], [], "", "", "homestead assessed as personal property", [], ""⟩], true⟩,
    ⟨⟨x1, "4/a", some 8⟩, [⟨.exemption, "Department of Revenue", "exempt from paying county fees in advance", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Department of Revenue", "pay county fees under ORS 205.395", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/b", some 9⟩, [⟨.duty, "Department of Revenue", "pay filing fees to DCBS under 446.646", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/c", some 10⟩, [⟨.duty, "Department of Revenue", "pay filing fees under chapter 79A", ["filed with Secretary of State"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 5, some 6, some 8, some 9, some 10]⟩

noncomputable def c_s311_676 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "Department of Revenue", "pay county tax collectors deferred taxes minus 3%", [], [], "", "", "from revolving account", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.duty, "Department of Revenue", "maintain accounts for each deferred property", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Department of Revenue", "accrue interest only on actual advanced taxes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s311_678 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "Department of Revenue", "send annual notice to taxpayer claiming deferral", [], [], "on or before December 15", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.duty, "Department of Revenue", "inform taxpayer whether taxes deferred", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.duty, "Department of Revenue", "show unpaid deferred taxes and accrued interest", [], [], "accruing to November 15", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/c", some 3⟩, [⟨.duty, "Department of Revenue", "inform taxpayer voluntary payment permitted", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/d", some 4⟩, [⟨.duty, "Department of Revenue", "contain other information department considers necessary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 5⟩, [⟨.procedure, "Department of Revenue", "give notice by unsealed postcard or mail", [], [], "", "", "taxpayer residence address", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s311_679 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1/a", some 1⟩, [⟨.duty, "Department of Revenue", "estimate deferred taxes, interest, insurance and fees", [], [], "at deferral or pre-July 1990", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.right, "Department of Revenue", "lien in amount of estimate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 3⟩, [⟨.right, "Department of Revenue", "lien for amount exceeding estimate", ["taxes, interest, costs exceed estimate"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/a", some 5⟩, [⟨.effect, "lien under subsection (1)", "attaches to homestead July 1", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/b", some 6⟩, [⟨.effect, "lien under subsection (2)", "attaches on July 1 excess occurs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 7⟩, [⟨.effect, "lien under this section", "same priority as real property tax liens", [], ["prior recorded DCBS security interests"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5/a", some 11⟩, [⟨.duty, "notice of lien on/after 10/3/1989", "list estimated taxes, interest, insurance, fees", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "amendment to notice of lien", "list amount of excess claimed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5/b", some 14⟩, [⟨.duty, "Department of Revenue", "record further notice of lien", [], [], "recorded prior to January 1, 1990", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a", some 18⟩, [⟨.power, "Department of Revenue", "foreclose lien as purchase money mortgage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/b", some 19⟩, [], true⟩,
    ⟨⟨x4, "6/b/A", some 20⟩, [⟨.power, "court", "award reasonable attorney fees to prevailing party", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/b/B", some 21⟩, [⟨.power, "court", "award foreclosure costs to prevailing department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "7", some 22⟩, [⟨.effect, "foreclosure receipts", "credited as repayments under ORS 311.701", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "8/a", some 24⟩, [⟨.power, "taxpayer", "limit lien amount by voluntary payment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "8/b", some 25⟩, [⟨.duty, "taxpayer", "request recording of partial satisfaction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "8/c", some 26⟩, [⟨.duty, "Department of Revenue", "record partial satisfaction for voluntary payment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "8/d", some 27⟩, [⟨.effect, "subsections (1) and (2) liens", "priority unaffected by partial satisfaction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "9/a", some 31⟩, [⟨.effect, "section", "does not affect pre-1990 tax liens", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "9/b", some 32⟩, [⟨.effect, "liens for taxes assessed post-1989", "arise only as provided under this section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "10", some 33⟩, [⟨.effect, "section", "first applies to liens on/after 10/3/1989", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 5, some 6, some 7, some 11, some 14, some 18, some 19, some 20, some 21, some 22, some 24, some 25, some 26, some 27, some 31, some 32, some 33]⟩

noncomputable def c_s311_681 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.permission, "individual or eligible spouse", "request retroactive deferral of property taxes", ["prior deferral", "missed subsequent timely claim"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.power, "Director of Revenue", "grant or deny retroactive deferral", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "any person", "appeal director decision under section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.prohibition, "Director of Revenue", "grant retroactive deferral", ["property ineligible during intervening year"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.duty, "Department of Revenue", "pay county tax collector deferred taxes", ["retroactive deferral granted"], [], "", "deferred taxes less 3 percent", "", [], ""⟩,
        ⟨.effect, "interest", "accrues on taxes advanced to county", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 4⟩, [⟨.right, "Department of Revenue", "lien against property for deferred amounts", [], [], "", "", "ORS 311.673", [], ""⟩,
        ⟨.effect, "lien", "attaches July 1 of related year", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s311_683 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [⟨.procedure, "taxpayer", "file notice of intent within 30 days", [], [], "within 30 days after condemnation", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [⟨.procedure, "taxpayer", "file deferral claim for new homestead", [], [], "within 1 year after condemnation", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 3⟩, [⟨.duty, "Department of Revenue", "estimate deferred amounts, interest, insurance, fees", [], [], "upon receiving notice of intent", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 4⟩, [⟨.duty, "Department of Revenue", "grant temporary deferral of taxes", ["condemnation", "valid title company escrow agreement"], [], "not exceeding one year", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/a", some 5⟩, [], false⟩,
    ⟨⟨x6, "3/b", some 6⟩, [], true⟩,
    ⟨⟨x6, "3/b/A", some 7⟩, [⟨.duty, "escrow agreement", "provide interest-bearing account sufficient for amounts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/b/B", some 8⟩, [⟨.duty, "escrow agreement", "establish department as beneficiary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/b/C", some 9⟩, [⟨.duty, "escrow agreement", "release escrow funds to taxpayer upon approval", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/b/D", some 10⟩, [⟨.duty, "escrow agreement", "release escrow funds to department if unapproved", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 11⟩, [⟨.duty, "Department of Revenue", "provide release or satisfaction of lien", ["escrow account established"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 12⟩, [⟨.duty, "Department of Revenue", "approve continued deferral of temporarily deferred taxes", ["equity exceeds amounts plus $10,000", "eligible", "consents"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5/a", some 13⟩, [⟨.definition, "equity requirement", "taxpayer equity exceeds amounts plus $10,000", [], [], "", "$10,000", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5/b", some 14⟩, [⟨.definition, "eligibility requirement", "taxpayer entitled to deferral on new homestead", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5/c", some 15⟩, [⟨.definition, "consent requirement", "taxpayer consents to continued deferral and lien", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6", some 16⟩, [⟨.right, "Department of Revenue", "additional lien on new homestead", ["continued deferral granted"], [], "", "", "", [], ""⟩,
        ⟨.effect, "ORS 311.679 provisions", "apply to lien on new homestead", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "escrow agent", "close escrow account and release moneys", [], [], "at time lien recorded", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "7", some 17⟩, [⟨.power, "Department of Revenue", "prescribe rules to implement section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s311_684 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [], true⟩,
    ⟨⟨x7, "1", some 0⟩, [⟨.effect, "deferred taxes and accrued interest", "become payable under ORS 311.686", ["taxpayer or surviving claimant dies"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.effect, "deferred taxes and accrued interest", "become payable under ORS 311.686", ["property sold or non-claimant becomes owner"], ["ORS 311.683"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.effect, "deferred taxes and accrued interest", "become payable under ORS 311.686", ["no longer claimant's homestead"], ["absent due to health"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 3⟩, [⟨.effect, "deferred taxes and accrued interest", "become payable under ORS 311.686", ["manufactured structure or floating home moved out"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s311_686 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x8, "1/a/A", some 2⟩, [⟨.effect, "deferral of taxes", "continues for assessment year", ["circumstance occurs on or after October 31"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/a/B", some 3⟩, [⟨.effect, "deferral of taxes", "continues for assessment year", ["circumstance under 311.684 (1) or (3)", "September 1 to October 31"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 4⟩, [], true⟩,
    ⟨⟨x8, "1/b/A", some 5⟩, [⟨.effect, "deferral of taxes", "discontinued for assessment year", ["circumstance occurs before September 1"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b/B/i", some 7⟩, [⟨.effect, "deferral of taxes", "discontinued for assessment year", ["circumstance under (2) or (4)", "September 1 to October 31", "guaranteed funds", "waiver", "release request"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b/B/ii", some 8⟩, [], true⟩,
    ⟨⟨x8, "1/b/B/iii", some 9⟩, [], true⟩,
    ⟨⟨x8, "1/b/B/iv", some 10⟩, [], true⟩,
    ⟨⟨x8, "2", some 11⟩, [⟨.effect, "deferred property taxes and accrued interest", "due and payable to department", [], ["subsection (3)", "ORS 311.688"], "on or before August 15 following", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 12⟩, [⟨.effect, "deferred taxes", "due and payable five days before removal", ["ORS 311.684 (4) occurs"], [], "5 days before removal", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 13⟩, [⟨.effect, "unpaid amounts falling due", "delinquent and subject to foreclosure", [], [], "after due date", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s311_687 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], true⟩,
    ⟨⟨x9, "1/a", some 1⟩, [⟨.effect, "homestead property taxes", "ineligible for deferral", ["disability ceased", "younger than 62"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [⟨.effect, "homestead property taxes", "ineligible for deferral", ["disability ceased", "62+ with non-disabled spouse under 62"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 3⟩, [⟨.effect, "ineligible property taxes", "apply to tax years after disability loss", [], [], "until individual requalifies", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 4⟩, [⟨.effect, "prior deferred taxes", "continue deferral unaffected", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s311_688 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.right, "surviving spouse or disabled heir", "continue property deferred tax status", ["taxpayer dies", "meets age/disability and homestead"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/a/A", some 2⟩, [⟨.definition, "age requirement", "surviving spouse 60 within six months", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/a/B", some 3⟩, [⟨.definition, "disability requirement", "disabled heir eligible under ORS 311.668 (1)(a)(B)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 4⟩, [⟨.definition, "homestead requirement", "homestead meets ORS 311.670 within two years", [], [], "within two years of death", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/a", some 6⟩, [⟨.right, "non-age-qualifying surviving spouse", "continue deferral of prior years' taxes", ["otherwise qualified under subsection (1)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/b", some 7⟩, [⟨.right, "surviving spouse continuing prior deferral", "elect to defer current year's taxes", ["turns 62 prior to April 15"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/c", some 8⟩, [⟨.effect, "homestead property taxes", "may be deferred under ORS 311.666-311.701", ["claim filed under paragraph (b)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/a", some 10⟩, [⟨.prohibition, "claimant", "file initial claim late under ORS 311.672", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/b", some 11⟩, [⟨.right, "surviving spouse or disabled heir", "file claim within 180 days", ["good cause determined by department"], [], "within 180 days after notice", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 6, some 7, some 8, some 10, some 11]⟩

noncomputable def c_s311_689 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "Department of Revenue", "certify eligibility of homesteads and claimants", [], [], "at least once every three years", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.duty, "Department of Revenue", "notify taxpayers in writing of obligation", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "taxpayers", "respond within 65 days after notice", [], [], "within 65 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.duty, "Department of Revenue", "notify Aging and Disability Resource Connection electronically", ["no response within 35 days"], [], "as soon as practicable", "", "", [], ""⟩,
        ⟨.permission, "Department of Revenue", "identify taxpayers by name, address, phone", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/a", some 4⟩, [], true⟩,
    ⟨⟨x11, "4/a/A", some 5⟩, [⟨.effect, "homestead", "ineligible for deferral for next year", ["information shows ineligibility"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/a/B", some 6⟩, [⟨.effect, "homestead", "ineligible for deferral for next year", ["no response 30 days after agency notice"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/b", some 7⟩, [⟨.right, "eligible claimant", "file timely deferral application for subsequent year", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s311_690 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "payor", "pay deferred taxes to department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.permission, "taxpayer or spouse", "pay all or part of deferred amounts", [], [], "at any time", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x12, "2/b", some 3⟩, [⟨.permission, "kin, heir, child, or interested person", "pay all or part of deferred amounts", [], ["subsection (3)"], "at any time", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 4⟩, [⟨.procedure, "Department of Revenue", "mail notice of tendered payment to taxpayer", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "third party", "pay deferred taxes", ["taxpayer objects within 30 days"], [], "within 30 days after mailed notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 5⟩, [⟨.procedure, "Department of Revenue", "apply payment first to interest, then taxes", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "tax payment", "does not affect deferred status of property", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "tax payment", "does not give payor property interest", [], ["valid agreement to contrary"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5", some 6⟩, [⟨.duty, "Department of Revenue", "record release or satisfaction of lien", ["paid in full", "deferral ended"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s311_691 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.effect, "unpaid pre-deferral taxes", "remain lien and not subject to foreclosure", [], ["ORS 312", "ORS 311.696 (1)"], "before August 15 following 311.684 event", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [], true⟩,
    ⟨⟨x13, "2/a", some 2⟩, [⟨.exemption, "manufactured structure or floating home", "this section does not apply", ["moved out of state"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b", some 3⟩, [⟨.exemption, "personal property", "this section does not apply", [], ["manufactured structure or floating home"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/c", some 4⟩, [⟨.exemption, "owner exceeding income limits", "this section does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 5⟩, [⟨.duty, "court or tax collector", "remove property from list or vacate judgment", ["proceeding involves only subsection (1) taxes"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4/a", some 7⟩, [⟨.prohibition, "county", "impose penalty under ORS 312.110 or 312.120", ["removal or vacation of judgment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4/b", some 8⟩, [⟨.effect, "penalty", "abated or refunded upon timely application", [], [], "on or before July 1 following", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 9⟩, [⟨.duty, "tax collector", "update tax roll and remove property", [], [], "within 60 days after application approval", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "6", some 10⟩, [⟨.effect, "foreclosure judgment", "null and void", ["only subsection (1) taxes delinquent"], [], "", "", "", [], ""⟩,
        ⟨.duty, "tax collector", "update assessment and tax rolls", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "7", some 11⟩, [⟨.effect, "unpaid taxes", "remain valid and subsisting liens", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "8", some 12⟩, [⟨.effect, "foreclosure proceeding for other taxes", "unaffected by this section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "9", some 13⟩, [⟨.procedure, "county tax collector", "determine interest as for other unpaid taxes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s311_693 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.prohibition, "county assessor", "grant delay in foreclosure", [], ["application filed before redemption expires"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/a", some 2⟩, [⟨.duty, "county assessor", "approve or deny delay application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/b", some 3⟩, [⟨.right, "owner", "appeal denial to circuit court", [], [], "within 90 days after mailed notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/c", some 4⟩, [⟨.right, "party", "appeal circuit court order to Court of Appeals", [], [], "", "", "ORS 312.210", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4]⟩

noncomputable def c_s311_694 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "county court", "order treasurer to pay uncollected deferred taxes", [], [], "when deeded to county under 312.200", "", "unsegregated tax collections account", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.duty, "county treasurer", "notify tax collector of amount paid to department", [], [], "immediately upon payment", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s311_695 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.effect, "ineligible transferee of homestead", "jointly and severally liable for deferred amounts", ["transferee occupies, leases or uses property", "transferee receives property from deceased estate", "transferee receives property from insolvent taxpayer"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [⟨.effect, "transferee occupying or using property", "qualifies for transferee liability under subsection (1)", [], [], "more than 90 days after death", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b", some 2⟩, [⟨.effect, "transferee receiving property from estate", "qualifies for transferee liability under subsection (1)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/c", some 3⟩, [⟨.effect, "transferee receiving property by gift", "qualifies for transferee liability under subsection (1)", ["from insolvent taxpayer"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 4⟩, [⟨.duty, "Department of Revenue", "mail notice of liability to transferee", [], [], "after deferred amounts become payable", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/a", some 6⟩, [], true⟩,
    ⟨⟨x16, "3/a/A", some 7⟩, [⟨.duty, "transferee", "pay deferred amounts, interest, insurance, fees", [], [], "within 30 days after notice mailed", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/a/B/i", some 9⟩, [⟨.duty, "transferee", "notify department in writing of objections", [], [], "within 30 days after notice mailed", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/a/B/ii", some 10⟩, [⟨.permission, "transferee", "request conference", [], [], "within 30 days after notice mailed", "", "", [], ""⟩,
        ⟨.procedure, "transferee and department", "conduct conference pursuant to ORS 305.265", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/b", some 11⟩, [⟨.effect, "notice of liability", "becomes final", ["no payment or written objection within 30 days"], [], "30 days after notice mailed", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/c", some 12⟩, [⟨.right, "transferee", "appeal notice of liability to tax court", [], [], "within 90 days after notice final", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/a", some 14⟩, [⟨.duty, "department", "mail conference letter to transferee", [], [], "after conference or determining written objections", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/b", some 15⟩, [⟨.duty, "transferee", "pay amounts or appeal to tax court", [], [], "within 90 days after letter mailed", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5/a", some 17⟩, [⟨.power, "department", "require transferees to appear for joint determination", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "notify each transferee of time and place", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5/b", some 18⟩, [⟨.duty, "notified transferee", "appear and present necessary information", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "make determination based on presented evidence", ["notified person fails to appear"], [], "", "", "", [], ""⟩,
        ⟨.effect, "department's determination", "binding on all notified persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5/c/A", some 20⟩, [⟨.duty, "plaintiff transferee", "implead each person required to appear", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "implead any jointly and severally liable transferee", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "impleaded person", "make information available to tax court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5/c/B", some 21⟩, [⟨.power, "tax court", "determine impleaded persons are liable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5/c/C", some 22⟩, [⟨.power, "tax court", "determine liability on all evidence introduced", ["person fails to appear or produce"], [], "", "", "", [], ""⟩,
        ⟨.effect, "determination of tax court", "binding on all parties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5/d", some 23⟩, [⟨.other, "department or Oregon Tax Court", "may determine multiple transferees liable", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 6, some 7, some 9, some 10, some 11, some 12, some 14, some 15, some 17, some 18, some 20, some 21, some 22, some 23]⟩

noncomputable def c_s311_696 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [], true⟩,
    ⟨⟨x17, "1", some 0⟩, [⟨.effect, "ORS 311.666 to 311.701", "does not prevent tax foreclosure collection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.effect, "ORS 311.666 to 311.701", "does not defer unrolled special assessments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 2⟩, [⟨.effect, "ORS 311.666 to 311.701", "does not affect mortgage tax-payment requirements", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s311_700 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.effect, "mortgage or contract deferral-prohibiting clause", "void", ["contract executed after September 9, 1971"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.prohibition, "homestead pledged for reverse mortgage", "eligible for homestead tax deferral", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [], true⟩,
    ⟨⟨x18, "3/a", some 3⟩, [⟨.exemption, "certain reverse-mortgaged homesteads", "exempt from deferral ban", [], [], "", "", "under 2012 or 2013 laws", [], ""⟩], true⟩,
    ⟨⟨x18, "3/b", some 4⟩, [⟨.exemption, "reverse-mortgaged homestead with 40% equity", "exempt from deferral ban", [], [], "contract July 1 2011 to Jan 1 2017", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s311_701 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.establishment, "State Treasury", "Senior Property Tax Deferral Revolving Account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/a", some 1⟩, [⟨.duty, "Department of Revenue", "pay county tax collectors deferred taxes", [], [], "", "", "revolving account", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b", some 2⟩, [⟨.duty, "Department of Revenue", "pay local officer deferred assessments", [], [], "", "", "revolving account", [], ""⟩], true⟩,
    ⟨⟨x19, "1/c", some 3⟩, [⟨.appropriation, "Department of Revenue", "pay department expenses for deferral programs", [], [], "", "", "revolving account", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 4⟩, [⟨.appropriation, "Senior Property Tax Deferral Account", "may include reserve for administrative expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 5⟩, [⟨.appropriation, "repayments of deferred amounts", "credited to revolving account and continuously appropriated", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4/a", some 7⟩, [⟨.power, "State Treasurer", "lend money to Department of Revenue", ["revolving account and General Fund insufficient"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4/b", some 8⟩, [⟨.appropriation, "State Treasurer", "may lend investable moneys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4/c", some 9⟩, [⟨.duty, "Department of Revenue", "repay borrowed moneys with interest", [], [], "within five years", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9]⟩

noncomputable def c_s311_740 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [], true⟩,
    ⟨⟨x20, "1", some 0⟩, [⟨.definition, "Commissioners", "county governing body", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.definition, "Department", "Department of Revenue", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.definition, "Disaster area", "area Governor declared a disaster area", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 3⟩, [⟨.definition, "Land", "agricultural land or rangeland under farm use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5", some 4⟩, [⟨.definition, "Taxes", "ad valorem taxes, assessments, fees and charges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "6", some 5⟩, [⟨.definition, "Taxpayer", "person who pays taxes upon land", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s311_745 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.right, "taxpayer with land in disaster area", "elect to defer taxes for that year", [], [], "on or before September 1", "", "", [], ""⟩,
        ⟨.duty, "taxpayer with land in disaster area", "file deferral claim with commissioners", [], [], "on or before September 1", "", "", [], ""⟩,
        ⟨.duty, "commissioners", "examine application and certify adverse effect", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "commissioners", "forward certified application to Department of Revenue", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.effect, "filing claim for deferral", "defers payment during disaster area designation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s311_750 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [], true⟩,
    ⟨⟨x22, "1", some 0⟩, [⟨.effect, "property", "must be located in disaster area", ["to qualify for disaster deferral"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.duty, "taxpayer not owner of land", "obtain written approval from owner", ["to qualify for disaster deferral"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [⟨.effect, "property", "must be land under ORS 311.740", ["to qualify for disaster deferral"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s311_755 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [], true⟩,
    ⟨⟨x23, "1", some 0⟩, [⟨.duty, "taxpayer", "pay 20 percent of deferred taxes", [], [], "on or before November 15 annually", "20 percent", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.duty, "taxpayer", "pay accrued interest with each payment", [], [], "at rate under ORS 311.775", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 2⟩, [⟨.duty, "taxpayer", "pay amounts to Department of Revenue", [], [], "on or before November 15 annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 5⟩, [⟨.effect, "unpaid deferred amounts", "deemed delinquent and subject to foreclosure", [], [], "after indicated due date", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5", some 6⟩, [⟨.appropriation, "Department of Revenue", "deposit collected moneys into General Fund", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 5, some 6]⟩

noncomputable def c_s311_759 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.right, "taxpayer", "pay deferred taxes and interest anytime", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.duty, "Department of Revenue", "record satisfaction of deferred tax lien", [], [], "after taxes paid in full", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s311_761 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.duty, "Department of Revenue", "record list of deferred properties", [], [], "", "", "mortgage record of county", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.effect, "recording list of deferred properties", "gives notice of department's lien", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s311_771 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.effect, "Department of Revenue", "lien against property for deferred taxes", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "lien for deferred taxes", "attaches July 1 of assessment year", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "deferred property tax lien", "same priority as real property tax lien", [], ["prior recorded mortgages or trust deeds"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.power, "Department of Revenue", "foreclose lien as purchase money mortgage", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "award reasonable attorney fees to prevailing party", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [⟨.appropriation, "Department of Revenue", "pay foreclosure and voluntary receipts to General Fund", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s311_775 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.duty, "Department of Revenue", "notify county assessor of deferral eligibility", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county assessor", "show tax deferred property on roll", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.duty, "tax collector", "send tax statement to department", ["requested by department"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 2⟩, [⟨.effect, "interest on deferred taxes", "accrues at nine percent per annum", [], [], "", "9 percent per annum", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s311_780 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.duty, "Oregon Department of Administrative Services", "pay county tax collectors tax amount less 3%", [], [], "", "tax amount less 3 percent", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.duty, "Department of Revenue", "maintain accounts and accrue interest", [], [], "", "", "Oregon Short Term Fund rate", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 2⟩, [⟨.effect, "payment to county tax collectors", "made only if General Fund moneys available", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Revenue", "repay General Fund advances with interest", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s311_785 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.prohibition, "county court", "compromise taxes or abate interest or charges", [], ["pending or threatened litigation with grave question"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s311_790 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.permission, "tax collector and district attorney", "request county court order canceling taxes", ["personal property taxes wholly uncollectible"], [], "", "", "", [], ""⟩,
        ⟨.power, "county court", "order tax collector to cancel uncollectible taxes", ["requested in writing"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county court", "enter cancellation order in court journal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.permission, "tax collector", "request county court order canceling taxes", ["disqualified real property taxes wholly uncollectible"], [], "", "", "", [], ""⟩,
        ⟨.power, "county court", "order tax collector to cancel uncollectible taxes", ["requested in writing"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county court", "enter cancellation order in court journal", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s311_795 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.power, "county governing body", "cancel delinquent taxes on donated park property", [], ["city or district paid owner for property"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.power, "county governing body", "cancel delinquent real property taxes of $10 or less", ["collection cost exceeds amount collected"], [], "", "$10 or less", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 2⟩, [⟨.power, "county governing body", "cancel delinquent personal property taxes of $10 or less", ["collection cost exceeds amount collected"], [], "", "$10 or less", "", [], ""⟩], true⟩,
    ⟨⟨x31, "4", some 3⟩, [⟨.definition, "delinquent taxes", "does not include deferred property taxes", [], [], "", "", "ORS 311.666 to 311.701 or 311.740 to 311.780", [], ""⟩,
        ⟨.prohibition, "county governing body", "cancel deferred taxes, interest or penalties", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s311_800 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.power, "county court", "compromise taxes on lands conveyed to US", [], ["exchanges of real property under Act"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s311_804 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [⟨.effect, "taxes on Common School Fund land", "void upon notice of cancellation of sale", ["certificate or contract canceled by department"], [], "", "", "", [], ""⟩,
        ⟨.duty, "tax records officials", "note invalidated and cancellation date on records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [⟨.exemption, "irrigation or drainage districts' tax liens", "exempt from tax cancellation", ["organized prior to department's lien"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s311_806 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.duty, "county governing body", "refund collected taxes plus interest", [], ["subsections (2) and (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1/a", some 1⟩, [⟨.duty, "county governing body", "refund taxes to board or court petitioner", ["ordered change in property value final"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1/b", some 2⟩, [⟨.duty, "county governing body", "refund taxes to DOR petitioner", ["ordered change in property value final"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1/c", some 3⟩, [⟨.duty, "county governing body", "refund taxes to court appellant", ["court order final determination"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x34, "1/d/A", some 5⟩, [⟨.duty, "county governing body", "refund taxes to appellant", ["tax change made under 309.115", "person listed as owner"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1/d/B", some 6⟩, [⟨.duty, "county governing body", "refund taxes to owner of record", ["tax change made under 309.115", "each year thereafter"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1/e", some 7⟩, [⟨.duty, "county governing body", "refund taxes to owner of record", ["property outside taxing jurisdiction"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1/f", some 8⟩, [⟨.duty, "county governing body", "refund excess taxes to owner of record", ["paid via excusable neglect or error"], ["ORS 310.143"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1/g", some 9⟩, [⟨.duty, "county governing body", "refund taxes to appeal filer", ["correction made under 311.205(1)(b)(A)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1/h", some 10⟩, [⟨.duty, "county governing body", "refund taxes to payer", ["taxes paid on another's property mistakenly"], ["ORS 311.808"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1/i", some 11⟩, [⟨.duty, "county governing body", "refund taxes to property owner", ["entitled to proration under 308.425"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1/j", some 12⟩, [⟨.duty, "county governing body", "refund taxes to personal property purchaser", ["described in 311.642(4)", "collector notifies body"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/a", some 14⟩, [⟨.permission, "county governing body", "allow refund not exceeding five years prior", [], ["paragraphs (b) and (c)"], "", "5 years", "", [], ""⟩,
        ⟨.effect, "refund under this subsection", "payable only if subsection (5) unpaid", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/b", some 15⟩, [⟨.permission, "county governing body", "allow refund after five-year period", ["written claim filed before expiration"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/c", some 16⟩, [⟨.duty, "county governing body", "order refund without claim or time limit", ["receipt of final unappealable order"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3/a", some 18⟩, [⟨.duty, "county governing body", "credit refund amount against tax liability", [], [], "before refunding taxes", "", "", [], ""⟩,
        ⟨.duty, "county governing body", "pay remaining refund amount after credit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3/b", some 19⟩, [], true⟩,
    ⟨⟨x34, "3/b/A", some 20⟩, [⟨.power, "county governing body", "authorize crediting refund against requester's liability", ["request made", "collector approves"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3/b/B", some 21⟩, [⟨.power, "county governing body", "authorize crediting remaining refund to another account", ["request made", "collector approves"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "4/a", some 23⟩, [⟨.power, "county governing body", "elect periodic installment payments over five years", ["final order", "refund exceeds threshold"], [], "within 5 years", "lesser of $250k or 0.25%", "", [], ""⟩], true⟩,
    ⟨⟨x34, "4/b", some 24⟩, [⟨.right, "requester", "appeal installment election to tax court", ["election results in hardship"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "5/a", some 26⟩, [⟨.duty, "tax collector", "refund taxes paid on property value", ["board or court decision", "appeal pending", "body orders"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "5/a/A", some 27⟩, [], true⟩,
    ⟨⟨x34, "5/a/B", some 28⟩, [], true⟩,
    ⟨⟨x34, "5/a/C", some 29⟩, [], true⟩,
    ⟨⟨x34, "5/b", some 30⟩, [⟨.prohibition, "appellate body", "consider order or recommendation in controversies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "5/c", some 31⟩, [⟨.prohibition, "tax collector", "pay interest on refund prior to resolution", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "tax collector", "determine and pay interest under 311.812", ["resolution results in refund due"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "5/d", some 32⟩, [⟨.duty, "tax collector", "bill and collect additional taxes under 311.513", ["resolution results in taxes due"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "6", some 33⟩, [⟨.duty, "tax collector", "make correcting entries in records", [], [], "immediately upon refund payment", "", "", [], ""⟩,
        ⟨.exemption, "refunds from reserve or unsegregated accounts", "ORS 294.305 to 294.565", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "7", some 34⟩, [⟨.exemption, "county governing body", "no refund required if $10 or less", [], [], "", "$10 or less", "", [], ""⟩,
        ⟨.duty, "county governing body", "distribute unrefunded amount to taxing districts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "8", some 35⟩, [], true⟩,
    ⟨⟨x34, "8/a", some 36⟩, [⟨.definition, "Owner of record on the tax roll at the time of refund", "owner or assessed person on roll", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "8/b", some 37⟩, [⟨.definition, "Total tax liability account", "total tax extended or charged against account", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 14, some 15, some 16, some 18, some 19, some 20, some 21, some 23, some 24, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37]⟩

noncomputable def c_s311_807 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.power, "county treasurer", "maintain refund reserve account", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "refund reserve account", "consists of deposited funds plus interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/a", some 2⟩, [⟨.power, "treasurer", "deposit up to 100 percent anticipated refunds", [], [], "", "100%", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/b", some 3⟩, [⟨.prohibition, "treasurer", "deposit from November collections over two-thirds", [], [], "", "two-thirds", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 4⟩, [⟨.duty, "county treasurer", "use refund reserve moneys first for refunds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "4", some 5⟩, [⟨.duty, "county treasurer", "pay refunds from unsegregated account", ["refund reserve account insufficient"], [], "", "", "", [], ""⟩,
        ⟨.power, "county governing body", "delay refund payments", ["funds unavailable in either account"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5", some 6⟩, [⟨.duty, "treasurer", "distribute excess balance to unsegregated account", [], [], "end of fiscal year", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "6", some 7⟩, [⟨.duty, "Department of Revenue", "provide calculation method for anticipated refunds", [], [], "", "", "by rule", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s311_808 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.prohibition, "county governing body", "refund property taxes under 311.806(1)(h)", ["all conditions 1 and 2 present"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1", some 0⟩, [⟨.other, "mortgagee", "requested statement and paid property tax", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 1⟩, [⟨.other, "property", "tax roll shows payment and sold bona fide", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s311_812 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [⟨.prohibition, "tax collector", "pay interest on refunds under 311.806", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 1⟩, [], true⟩,
    ⟨⟨x37, "2/a", some 2⟩, [⟨.duty, "tax collector", "pay interest on refund from error correction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/b", some 3⟩, [⟨.duty, "tax collector", "pay interest on refund from written stipulation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/c", some 4⟩, [⟨.duty, "tax collector", "pay interest on refund ordered by department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/d", some 5⟩, [⟨.duty, "tax collector", "pay interest on refund ordered by court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/e", some 6⟩, [⟨.duty, "tax collector", "pay interest on jurisdictional refund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/f", some 7⟩, [⟨.duty, "tax collector", "pay interest on appeals board refund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/g", some 8⟩, [⟨.duty, "tax collector", "pay interest on ORS 309.115 refund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/h", some 9⟩, [⟨.duty, "tax collector", "pay interest on veteran exemption refund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3/a", some 11⟩, [⟨.effect, "interest on refunds", "one percent per month from payment date", [], [], "", "1% per month", "", [], ""⟩,
        ⟨.procedure, "tax collector", "compute interest on net refund amount", ["discount given at payment"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "tax collector", "compute interest excluding inaccurate taxpayer information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3/b", some 12⟩, [⟨.definition, "report", "return statement or written taxpayer information", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 11, some 12]⟩

noncomputable def c_s311_813 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "", none⟩, [⟨.duty, "tax collector", "refund court-ordered tax from unsegregated account", ["court other than 311.806(1)(a)"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s311_814 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [⟨.duty, "Department of Revenue", "notify county treasurer of tax court appeal", ["appeal unresolved and exceeds threshold"], [], "not later than following October 15", "exceeds 0.25% of county value", "", [], ""⟩,
        ⟨.duty, "county treasurer", "set aside interest-bearing reserve account", ["ordered by county governing body"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [⟨.effect, "reserve account", "consists of disputed taxes paid each year", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county treasurer", "pay refund and interest to petitioner", [], [], "upon termination of controversy", "", "", [], ""⟩,
        ⟨.duty, "county treasurer", "deposit excess reserve in unsegregated account", [], [], "upon termination of controversy", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "3", some 2⟩, [⟨.duty, "county treasurer", "deposit reserve amount into unsegregated account", ["resolution results in additional taxes"], [], "", "", "", [], ""⟩,
        ⟨.duty, "tax collector", "collect additional taxes under ORS 311.513", ["resolution results in additional taxes"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s311_815 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "", none⟩, [⟨.power, "county court", "provide by resolution for refund or cancellation", ["tax abandoned or unexpended two years", "request"], [], "two years", "", "", [], ""⟩,
        ⟨.duty, "county court", "take action by resolution spread upon journal", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county court", "repay taxpayers shown on tax records", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "county court", "note cancellation of unpaid taxes on records", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s311_821 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "1", some 0⟩, [⟨.duty, "county governing body", "refund proportionate excess taxes to taxpayers", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "taxpayer", "file written claim within six years", [], [], "within 6 years of assessment date", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2", some 1⟩, [⟨.duty, "county governing body", "refund proportionate excess taxes from double taxation", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "withdrawn property", "remains liable for prior indebtedness", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "taxpayer", "file written claim within two years", [], [], "within 2 years of assessment date", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "3", some 2⟩, [⟨.duty, "county governing body", "take action by resolution upon proper claim", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county governing body", "issue repayment orders on county treasurer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "4", some 3⟩, [⟨.duty, "tax collector", "make correcting entries in records", [], [], "immediately upon reimbursement", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s311_850 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "", none⟩, [⟨.purpose, "Legislative Assembly", "provide method for prepaying property taxes", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s311_855 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "", none⟩, [], true⟩,
    ⟨⟨x43, "1", some 0⟩, [⟨.definition, "facility", "thermal power plant under ORS 469.300", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2", some 1⟩, [⟨.definition, "facility", "hydroelectric power project under ORS 543.010", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "3", some 2⟩, [⟨.definition, "facility", "building suitable for industrial or commercial purposes", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s311_860 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "1", some 0⟩, [⟨.power, "person and taxing unit", "enter agreement to prepay taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "1/a", some 1⟩, [⟨.duty, "person proposing facility", "pay moneys prior to or during construction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "1/b", some 2⟩, [⟨.effect, "agreement", "must contain payment amounts and dates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "1/c", some 3⟩, [⟨.effect, "agreement", "reduction in real market value up to 50%", [], [], "", "not to exceed 10 years; max 50%; max 8% interest", "", [], ""⟩], true⟩,
    ⟨⟨x44, "2", some 4⟩, [⟨.duty, "parties to agreement", "file agreement copy with county assessor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "3", some 5⟩, [⟨.power, "governing body of taxing unit", "certify all payments made to assessor", [], [], "prior to April 1", "", "", [], ""⟩,
        ⟨.prohibition, "county assessor", "grant exemption without receiving certificate", [], [], "", "", "", [], ""⟩,
        ⟨.right, "person", "review denial of exemption under ORS 305.275", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s311_865 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "", none⟩, [⟨.exemption, "facility", "percentage amount of real market value", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "assessor", "modify or terminate exemption when payments equaled", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s311_870 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "", none⟩, [⟨.effect, "moneys received under agreement", "budget resource not offset against levy", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s311_990 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "1", some 0⟩, [⟨.penalty, "violator of ORS 311.270", "Class B violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "2", some 1⟩, [⟨.penalty, "violator of ORS 311.350", "Class B misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "3", some 2⟩, [⟨.penalty, "violator of ORS 311.425(1)", "Class A violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "4", some 3⟩, [⟨.penalty, "tax collector", "Class A violation", ["fails to comply with receiving/receipting laws"], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "declare tax collector office vacant", [], [], "remainder of term", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "5", some 4⟩, [⟨.penalty, "tax collector", "Class B misdemeanor", ["willfully returns paid tax as unpaid"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "6", some 5⟩, [⟨.penalty, "tax collector or sheriff", "Class C felony", ["neglects/refuses to pay over taxes or make returns"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "7", some 6⟩, [⟨.penalty, "person", "guilty of false swearing under ORS 162.075", ["knowingly makes untrue statement under ORS 311.666-311.701"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def all : List Coverage := [c_s311_674, c_s311_675, c_s311_676, c_s311_678, c_s311_679, c_s311_681, c_s311_683, c_s311_684, c_s311_686, c_s311_687, c_s311_688, c_s311_689, c_s311_690, c_s311_691, c_s311_693, c_s311_694, c_s311_695, c_s311_696, c_s311_700, c_s311_701, c_s311_740, c_s311_745, c_s311_750, c_s311_755, c_s311_759, c_s311_761, c_s311_771, c_s311_775, c_s311_780, c_s311_785, c_s311_790, c_s311_795, c_s311_800, c_s311_804, c_s311_806, c_s311_807, c_s311_808, c_s311_812, c_s311_813, c_s311_814, c_s311_815, c_s311_821, c_s311_850, c_s311_855, c_s311_860, c_s311_865, c_s311_870, c_s311_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s311_674, c_s311_675, c_s311_676, c_s311_678, c_s311_679, c_s311_681, c_s311_683, c_s311_684, c_s311_686, c_s311_687, c_s311_688, c_s311_689, c_s311_690, c_s311_691, c_s311_693, c_s311_694, c_s311_695, c_s311_696, c_s311_700, c_s311_701, c_s311_740, c_s311_745, c_s311_750, c_s311_755, c_s311_759, c_s311_761, c_s311_771, c_s311_775, c_s311_780, c_s311_785, c_s311_790, c_s311_795, c_s311_800, c_s311_804, c_s311_806, c_s311_807, c_s311_808, c_s311_812, c_s311_813, c_s311_814, c_s311_815, c_s311_821, c_s311_850, c_s311_855, c_s311_860, c_s311_865, c_s311_870, c_s311_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T311.N1
