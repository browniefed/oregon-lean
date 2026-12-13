import UsLaw.Kernel.Norm
import States.OR.Code.T701.S0

namespace States.OR.Rules.Code.T701.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T701.«s701.585»
noncomputable abbrev x1 : Sec := States.OR.Code.T701.«s701.595»
noncomputable abbrev x2 : Sec := States.OR.Code.T701.«s701.600»
noncomputable abbrev x3 : Sec := States.OR.Code.T701.«s701.605»
noncomputable abbrev x4 : Sec := States.OR.Code.T701.«s701.620»
noncomputable abbrev x5 : Sec := States.OR.Code.T701.«s701.625»
noncomputable abbrev x6 : Sec := States.OR.Code.T701.«s701.630»
noncomputable abbrev x7 : Sec := States.OR.Code.T701.«s701.635»
noncomputable abbrev x8 : Sec := States.OR.Code.T701.«s701.640»
noncomputable abbrev x9 : Sec := States.OR.Code.T701.«s701.645»
noncomputable abbrev x10 : Sec := States.OR.Code.T701.«s701.990»
noncomputable abbrev x11 : Sec := States.OR.Code.T701.«s701.992»
noncomputable abbrev x12 : Sec := States.OR.Code.T701.«s701.995»

noncomputable def c_s701_585 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.effect, "time to commence court action", "extended until 120 days after response", ["response contains no offer", "timely notice sent"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.effect, "time to commence court action", "extended until 120 days after rejection", ["owner rejects written offer", "timely notice sent"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/c", some 3⟩, [⟨.effect, "time to commence court action", "extended until 30 days after specified date", ["accepted written offer specifies date", "timely notice sent"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 4⟩, [⟨.effect, "subsection (1)", "does not shorten or terminate claim time", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 5⟩, [⟨.effect, "delivery of secondary notice", "does not toll owner's claim time", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "sender's right to commence action", "extended until owner's action right expires", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 6⟩, [⟨.effect, "remediation under accepted offer", "relates back to completion or abandonment date", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s701_595 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.duty, "arbitrator or court", "dismiss arbitration or action without prejudice", ["owner failed to follow required procedure"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "owner", "commence new proceeding without following procedure", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s701_600 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.exemption, "personal injury or death claims", "ORS 701.560 to 701.595 and 701.605 inapplicable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.exemption, "claims filed under ORS 671.695, 701.139", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.exemption, "claims against registered person under 671.010-671.220", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.exemption, "small claims department complaints under 52.750", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 4⟩, [⟨.exemption, "counterclaims or responses to contractor claims", "= |", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s701_605 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.permission, "building contractor", "record written warranty agreement in county records", [], [], "", "", "new structure or zero-lot-line dwelling", [], ""⟩], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x3, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x3, "2", some 4⟩, [], true⟩,
    ⟨⟨x3, "2/a", some 5⟩, [⟨.effect, "recorded warranties", "benefit and burden subsequent structure owners", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 6⟩, [⟨.effect, "recorded warranties", "cease to affect title 10 years after recording", [], [], "10 years after recording", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s701_620 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], true⟩,
    ⟨⟨x4, "1", some 0⟩, [⟨.definition, "Construction contract", "written or oral construction agreement relating to work", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x4, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x4, "2", some 4⟩, [⟨.definition, "Contractor", "meaning given in ORS 87.005", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 5⟩, [⟨.definition, "Days", "calendar days", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 6⟩, [⟨.definition, "Material supplier", "person providing materials under a construction contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 7⟩, [⟨.definition, "Original contractor", "meaning given in ORS 87.005", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6", some 8⟩, [⟨.definition, "Owner", "meaning given in ORS 701.410", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "7", some 9⟩, [⟨.definition, "Subcontractor", "meaning given in ORS 87.005", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s701_625 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "owner", "make progress payments to original contractor", ["work takes 60 or more days"], [], "", "", "", [], ""⟩,
        ⟨.permission, "owner", "make progress payments by mutual agreement", ["work takes under 60 days"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "owner", "make progress payments on certified billing", [], [], "", "", "preceding or contract billing cycle", [], ""⟩,
        ⟨.duty, "owner", "state alternative billing cycle conspicuously; provide notice", ["contract has alternative billing cycle"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "_1", some 2⟩, [⟨.other, "owner", "notice text for alternative billing cycle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/a", some 4⟩, [], true⟩,
    ⟨⟨x5, "3/a/A", some 5⟩, [⟨.duty, "owner", "make progress payments within 14 days", [], ["subsection 3/b"], "within 14 days of receipt", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/a/B", some 6⟩, [⟨.duty, "owner", "make final payment within seven days", [], ["subsection 3/b"], "within 7 days of approval", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/b", some 7⟩, [⟨.permission, "owner", "make payments later than allowed", ["subparagraphs A and B satisfied"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/b/A", some 8⟩, [⟨.duty, "owner", "provide clear drawings stating extended payment period", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/b/B", some 9⟩, [⟨.duty, "owner", "provide notice on each drawings page", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/b/_1", some 10⟩, [], true⟩,
    ⟨⟨x5, "3/b/_1/1", some 11⟩, [⟨.other, "owner", "notice text for extended progress payments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/b/_1/2", some 12⟩, [⟨.other, "owner", "notice text for extended final payment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 13⟩, [⟨.exemption, "owner", "payment not required", [], ["owner receives billing under contract terms"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 14⟩, [⟨.effect, "owner", "deemed to receive billing when designee receives", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "billing or estimate", "deemed certified after 10 days", [], ["written nonapproval statement issued earlier"], "10 days after receipt", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/a", some 15⟩, [⟨.permission, "owner", "decline approval for unsatisfactory work progress", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/b", some 16⟩, [⟨.permission, "owner", "decline approval for unremedied defective work", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/c", some 17⟩, [⟨.permission, "owner", "decline approval for disputed work", [], [], "", "max 150 percent of dispute", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/d", some 18⟩, [⟨.permission, "owner", "decline approval for contract noncompliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/e", some 19⟩, [⟨.permission, "owner", "decline approval for third-party claim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/f", some 20⟩, [⟨.permission, "owner", "decline approval for failure to pay subcontractors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/g", some 21⟩, [⟨.permission, "owner", "decline approval for damage to owner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/h", some 22⟩, [⟨.permission, "owner", "decline approval for insufficient unpaid balance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/i", some 23⟩, [⟨.permission, "owner", "decline approval for contract terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6", some 24⟩, [⟨.permission, "owner", "extend billing certification period", ["paragraphs a and b satisfied"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6/a", some 25⟩, [⟨.duty, "owner", "provide drawings expressly allowing extended certification period", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6/b", some 26⟩, [⟨.duty, "owner", "provide notice on each page", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "7", some 27⟩, [⟨.procedure, "owner", "satisfy statement requirement on either page side", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8", some 28⟩, [⟨.permission, "owner and original contractor", "agree in writing to change days", [], [], "after pricing info submitted", "", "", [], ""⟩,
        ⟨.effect, "nonconsenting subcontractor billings", "remain subject to original certification period", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "owner and original contractor", "change contract altering prompt payment rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "9", some 29⟩, [⟨.permission, "owner", "withhold amount to correct detailed items", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "owner", "withhold reasonable amount as retainage", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "retainage", "meaning given in ORS 701.410", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "10", some 30⟩, [⟨.duty, "owner", "pay remaining amounts in full", ["original contractor completes and owner approves"], [], "as described in subsection 3", "", "", [], ""⟩,
        ⟨.duty, "owner", "pay portion amounts in full", ["work on separate-priced portion approved"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "11", some 31⟩, [⟨.penalty, "owner", "pay interest on unpaid balance", ["timely payment not made"], [], "", "1.5 percent per month or higher", "", [], ""⟩], true⟩,
    ⟨⟨x5, "12", some 32⟩, [⟨.duty, "owner", "notify subcontractor of progress payment", ["written request by subcontractor"], [], "within 5 days of payment", "", "", [], ""⟩,
        ⟨.duty, "owner", "notify subcontractor of final payment", ["written request by subcontractor"], [], "within 5 days of payment", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "13", some 33⟩, [⟨.duty, "single entity owner-contractor", "make payments to subcontractors and suppliers", [], [], "", "", "described in subsection 3 or 6", [], ""⟩], true⟩,
    ⟨⟨x5, "14", some 34⟩, [⟨.right, "prevailing party", "awarded costs and reasonable attorney fees", [], [], "", "", "interest collection action", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34]⟩

noncomputable def c_s701_630 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.right, "contractor, subcontractor or supplier", "payment from contracting party", ["performs under construction contract"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/a", some 2⟩, [⟨.duty, "original contractor", "pay subcontractor within seven days", ["subcontractor performed and payment received"], [], "within 7 days of payment", "", "", [], ""⟩,
        ⟨.duty, "original contractor", "pay material supplier within seven days", ["supplier performed and payment received"], [], "within 7 days of payment", "", "", [], ""⟩,
        ⟨.duty, "original subcontractor", "pay lower subcontractor or supplier", ["work performed and payment received"], [], "within 7 days of payment", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b", some 3⟩, [⟨.exemption, "original contractor or subcontractor", "payment not required under subsection", [], ["billing and lien waiver provided"], "", "", "", [], ""⟩,
        ⟨.duty, "subcontractor or material supplier", "provide appropriate lien waiver", [], [], "", "", "", [], ""⟩,
        ⟨.power, "original contractor or subcontractor", "require notarized lien waivers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 4⟩, [⟨.penalty, "contractor or subcontractor", "disciplinary action by board", ["failure to account for payments proven"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 5⟩, [⟨.permission, "original contractor or subcontractor", "omit amounts withheld from billing", [], [], "", "", "reasons in paragraphs a to i", [], ""⟩], true⟩,
    ⟨⟨x6, "4/a", some 6⟩, [⟨.other, "original contractor or subcontractor", "withholding for unsatisfactory work progress", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/b", some 7⟩, [⟨.other, "original contractor or subcontractor", "withholding for unremedied defective work", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/c", some 8⟩, [⟨.other, "original contractor or subcontractor", "withholding for disputed work", [], [], "", "max 150 percent of dispute", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/d", some 9⟩, [⟨.other, "original contractor or subcontractor", "withholding for contract noncompliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/e", some 10⟩, [⟨.other, "original contractor or subcontractor", "withholding for third party claim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/f", some 11⟩, [⟨.other, "original contractor or subcontractor", "withholding for nonpayment to lower tiers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/g", some 12⟩, [⟨.other, "original contractor or subcontractor", "withholding for damage to contractor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/h", some 13⟩, [⟨.other, "original contractor or subcontractor", "withholding for insufficient subcontract balance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/i", some 14⟩, [⟨.other, "original contractor or subcontractor", "withholding as allowed under contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 15⟩, [⟨.permission, "original contractor or subcontractor", "omit reasonable retainage from billing", [], [], "", "contract percentage limit", "", [], ""⟩,
        ⟨.definition, "retainage", "meaning given in ORS 701.410", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6", some 16⟩, [⟨.penalty, "original contractor or subcontractor", "pay interest on delayed payment", ["delayed more than seven days"], ["withheld under subsection 4 or 5"], "beginning on eighth day", "1.5 percent per month or higher", "", [], ""⟩], true⟩,
    ⟨⟨x6, "7", some 17⟩, [⟨.right, "prevailing party", "awarded costs and reasonable attorney fees", [], [], "", "", "interest collection action", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s701_635 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.permission, "original contractor", "suspend performance or terminate contract", ["owner fails to pay timely"], [], "termination if suspended over month", "", "", [], ""⟩,
        ⟨.duty, "original contractor", "provide written notice to owner", [], ["shorter notice in contract"], "at least 7 days before action", "", "", [], ""⟩,
        ⟨.exemption, "original contractor", "not deemed in breach of contract", [], [], "", "", "suspending or terminating under subsection", [], ""⟩,
        ⟨.prohibition, "parties to construction contract", "extend notice period under subsection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.permission, "subcontractor", "suspend performance or terminate contract", ["owner nonpayment or no subcontract payment"], [], "termination if suspended over month", "", "", [], ""⟩,
        ⟨.duty, "subcontractor", "provide written notice to parties", [], ["shorter notice in contract"], "at least 3 days before action", "", "", [], ""⟩,
        ⟨.exemption, "subcontractor", "not deemed in breach of contract", [], [], "", "", "suspending or terminating under subsection", [], ""⟩,
        ⟨.prohibition, "parties to construction contract", "extend notice period under subsection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.permission, "subcontractor", "suspend performance or terminate contract", ["owner paid but contractor failed to pay"], [], "termination if suspended over month", "", "", [], ""⟩,
        ⟨.duty, "subcontractor", "provide written notice to parties", [], ["shorter notice in contract"], "at least 7 days before action", "", "", [], ""⟩,
        ⟨.exemption, "subcontractor", "not deemed in breach of contract", [], [], "", "", "suspending or terminating under subsection", [], ""⟩,
        ⟨.prohibition, "parties to construction contract", "extend notice period under subsection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 3⟩, [⟨.permission, "subcontractor", "suspend performance or terminate contract", ["owner nonapproval not subcontractor's fault"], [], "termination if suspended over month", "", "", [], ""⟩,
        ⟨.duty, "subcontractor", "provide written notice to parties", [], ["shorter notice in contract"], "at least 7 days before action", "", "", [], ""⟩,
        ⟨.exemption, "subcontractor", "not deemed in breach of contract", [], [], "", "", "suspending or terminating under subsection", [], ""⟩,
        ⟨.prohibition, "parties to construction contract", "extend notice period under subsection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 4⟩, [⟨.prohibition, "contractor or subcontractor", "submit suspension notice before payment period expires", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6", some 5⟩, [⟨.power, "contractor or subcontractor", "condition further performance on mobilization costs", ["performance suspended under section"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "7", some 6⟩, [⟨.right, "prevailing party", "awarded costs and reasonable attorney fees", [], [], "", "", "action brought pursuant to section", [], ""⟩], true⟩,
    ⟨⟨x7, "8", some 7⟩, [], true⟩,
    ⟨⟨x7, "8/a", some 8⟩, [⟨.effect, "written notice", "deemed provided upon personal delivery", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "8/b", some 9⟩, [⟨.effect, "written notice", "deemed provided upon certified third-party delivery", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s701_640 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [⟨.prohibition, "parties to construction contract", "include out-of-state law or venue clause", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.prohibition, "parties to construction contract", "include waiver of suspension or termination right", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 3⟩, [⟨.effect, "prohibited provision, covenant or clause", "void and unenforceable", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s701_645 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [], true⟩,
    ⟨⟨x9, "1", some 0⟩, [⟨.exemption, "Low-Rise Residential Dwelling Code contract", "ORS 701.620 to 701.640 do not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.exemption, "public contract", "ORS 701.620 to 701.640 do not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.exemption, "income-restricted rental housing", "ORS 701.620 to 701.640 do not apply", [], [], "", "income 80 percent or less of median", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s701_990 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.penalty, "violator of ORS 701.021", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.penalty, "person using license number intentionally unauthorized", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.penalty, "person using license number to deceive", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s701_992 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.penalty, "violator of chapter or board rule", "civil penalty payable to General Fund", [], ["subsections 4 and 5"], "", "not more than $5,000 per offense", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.procedure, "Construction Contractors Board", "impose civil penalties under ORS 183.745", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.effect, "provisions of section", "in addition to other penalties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 3⟩, [], true⟩,
    ⟨⟨x11, "4/a", some 4⟩, [⟨.penalty, "violator", "penalty of $500 to $1,000", [], [], "", "$500 to $1,000", "first offense", [], ""⟩], true⟩,
    ⟨⟨x11, "4/b", some 5⟩, [⟨.penalty, "violator", "penalty of $1,000 to $2,000", [], [], "", "$1,000 to $2,000", "second offense", [], ""⟩], true⟩,
    ⟨⟨x11, "4/c", some 6⟩, [⟨.penalty, "violator", "suspension of license for six months", [], [], "six months", "", "third offense", [], ""⟩], true⟩,
    ⟨⟨x11, "4/d", some 7⟩, [⟨.penalty, "violator", "suspension of license for three years", [], [], "three years", "", "fourth offense", [], ""⟩], true⟩,
    ⟨⟨x11, "4/e", some 8⟩, [⟨.penalty, "violator", "revocation of license", [], [], "", "", "fifth offense", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 9⟩, [⟨.power, "Construction Contractors Board", "impose civil penalty for ORS 87.007 violation", [], [], "", "not to exceed $100 per violation", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s701_995 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.penalty, "violator of lead-based paint provisions", "civil penalty payable to special fund", [], [], "", "not more than $5,000 per violation", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.procedure, "Construction Contractors Board", "impose civil penalties under ORS 183.745", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.effect, "civil penalty under section", "in addition to other penalties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 3⟩, [], true⟩,
    ⟨⟨x12, "4/a", some 4⟩, [⟨.duty, "Construction Contractors Board", "report penalties to Oregon Health Authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/b", some 5⟩, [⟨.duty, "Construction Contractors Board", "report penalties to Occupational Safety Division", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/c", some 6⟩, [⟨.duty, "Construction Contractors Board", "report penalties to DEQ", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def all : List Coverage := [c_s701_585, c_s701_595, c_s701_600, c_s701_605, c_s701_620, c_s701_625, c_s701_630, c_s701_635, c_s701_640, c_s701_645, c_s701_990, c_s701_992, c_s701_995]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s701_585, c_s701_595, c_s701_600, c_s701_605, c_s701_620, c_s701_625, c_s701_630, c_s701_635, c_s701_640, c_s701_645, c_s701_990, c_s701_992, c_s701_995].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T701.N1
