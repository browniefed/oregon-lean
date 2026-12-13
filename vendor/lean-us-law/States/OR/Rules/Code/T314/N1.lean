import UsLaw.Kernel.Norm
import States.OR.Code.T314.S0

namespace States.OR.Rules.Code.T314.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T314.«s314.737»
noncomputable abbrev x1 : Sec := States.OR.Code.T314.«s314.739»
noncomputable abbrev x2 : Sec := States.OR.Code.T314.«s314.761»
noncomputable abbrev x3 : Sec := States.OR.Code.T314.«s314.762»
noncomputable abbrev x4 : Sec := States.OR.Code.T314.«s314.763»
noncomputable abbrev x5 : Sec := States.OR.Code.T314.«s314.764»
noncomputable abbrev x6 : Sec := States.OR.Code.T314.«s314.765»
noncomputable abbrev x7 : Sec := States.OR.Code.T314.«s314.766»
noncomputable abbrev x8 : Sec := States.OR.Code.T314.«s314.767»
noncomputable abbrev x9 : Sec := States.OR.Code.T314.«s314.768»
noncomputable abbrev x10 : Sec := States.OR.Code.T314.«s314.769»
noncomputable abbrev x11 : Sec := States.OR.Code.T314.«s314.770»
noncomputable abbrev x12 : Sec := States.OR.Code.T314.«s314.771»
noncomputable abbrev x13 : Sec := States.OR.Code.T314.«s314.772»
noncomputable abbrev x14 : Sec := States.OR.Code.T314.«s314.775»
noncomputable abbrev x15 : Sec := States.OR.Code.T314.«s314.778»
noncomputable abbrev x16 : Sec := States.OR.Code.T314.«s314.781»
noncomputable abbrev x17 : Sec := States.OR.Code.T314.«s314.784»
noncomputable abbrev x18 : Sec := States.OR.Code.T314.«s314.805»
noncomputable abbrev x19 : Sec := States.OR.Code.T314.«s314.810»
noncomputable abbrev x20 : Sec := States.OR.Code.T314.«s314.815»
noncomputable abbrev x21 : Sec := States.OR.Code.T314.«s314.835»
noncomputable abbrev x22 : Sec := States.OR.Code.T314.«s314.840»
noncomputable abbrev x23 : Sec := States.OR.Code.T314.«s314.843»
noncomputable abbrev x24 : Sec := States.OR.Code.T314.«s314.845»
noncomputable abbrev x25 : Sec := States.OR.Code.T314.«s314.850»
noncomputable abbrev x26 : Sec := States.OR.Code.T314.«s314.855»
noncomputable abbrev x27 : Sec := States.OR.Code.T314.«s314.865»
noncomputable abbrev x28 : Sec := States.OR.Code.T314.«s314.870»
noncomputable abbrev x29 : Sec := States.OR.Code.T314.«s314.991»

noncomputable def c_s314_737 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.duty, "taxpayer", "file refund or credit claim on or before later date", [], ["adjustments under IRC 6225(a)(2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.procedure, "taxpayer", "file on or before ORS 314.415 limitations date", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.procedure, "taxpayer", "file within two years of federal adjustment notice", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s314_739 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.effect, "ORS 314.731 to 314.737", "does not affect right or duty to report changes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1", some 0⟩, [⟨.procedure, "partner", "report changes from IRS where IRC 6221(b) elected", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.procedure, "partner or partnership", "report changes from taxing authority of another state", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s314_761 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.definition, "C corporation", "corporation not an S corporation for taxable year", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.definition, "S corporation", "corporation with IRC section 1362(a) election in effect", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s314_762 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.exemption, "S corporation", "taxes under ORS chapter 316, 317, 318", [], ["ORS 314.766, 314.767, 317.090"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/a", some 2⟩, [⟨.procedure, "S corporation", "compute taxable income under IRC 1363(b)", [], [], "", "", "with Oregon modifications", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 3⟩, [⟨.effect, "IRC chapter 1 subchapter C", "applies to S corporation and shareholders", [], ["as provided in ORS 314, 316-318"], "", "", "", [], ""⟩,
        ⟨.effect, "IRC section 1371", "applies for Oregon tax purposes", [], [], "", "", "subject to Oregon modifications", [], ""⟩], true⟩,
    ⟨⟨x3, "2/c", some 4⟩, [⟨.prohibition, "corporation", "carry forward C corporation carryforward to S year", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/d", some 5⟩, [⟨.prohibition, "corporation", "carry forward or back corporate-level S carryovers", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s314_763 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.effect, "shareholder's pro rata S corporation income", "subject to ORS chapter 316 tax", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "shareholder", "include pro rata items under IRC 1366", [], [], "", "", "with Oregon modifications", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.effect, "item of shareholder income or loss", "same character as for federal tax purposes", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "item of shareholder income or loss", "character determined as if realized directly", ["not characterized for federal tax purposes"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.procedure, "shareholder", "include pro rata S corporation gross income", ["necessary to determine gross income"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 3⟩, [⟨.effect, "recognized built-in gain amount", "reduced by proportionate share of ORS 314.766 tax", ["ORS 314.766 tax imposed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 4⟩, [⟨.effect, "passive investment income item", "reduced proportionally by ORS 314.767 tax", ["ORS 314.767 tax imposed"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s314_764 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.procedure, "S corporation", "treat property distributions under IRC 1368", [], [], "", "", "subject to Oregon modifications", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s314_765 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.effect, "IRC section 1372", "applies to S corporation and shareholders", [], [], "", "", "for employee fringe benefits", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.effect, "IRC section 1373", "applies to S corporation and shareholders", [], [], "", "", "for foreign income", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s314_766 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.penalty, "S corporation", "tax on corporation's net recognized built-in gain", ["net recognized built-in gain in period"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.effect, "built-in gain tax amount", "computed using rate in ORS 317.061", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.effect, "tax under subsection (1)", "treated as ORS chapter 317 or 318 tax", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "allocation and apportionment rules", "apply to income subject to tax", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "State of Oregon", "distribute proceeds as chapter 317 or 318", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 3⟩, [⟨.exemption, "tax under this section", "ORS 317.476, 317.478 and 317.479 do not apply", [], [], "", "", "", [], ""⟩,
        ⟨.right, "S corporation", "deduct C corporation net operating loss carryforward", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "net recognized built-in gain amount", "treated as taxable income for loss carryforward", [], [], "", "15 subsequent taxable years", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5/a", some 5⟩, [⟨.prohibition, "S corporation", "credits against built-in gain tax", [], ["advance tax payments", "paragraph (b)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5/b", some 6⟩, [⟨.right, "S corporation", "claim C corporation credit carryforward against tax", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6", some 7⟩, [⟨.effect, "IRC section 1374 provisions", "apply to measurement of built-in gain", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 7]⟩

noncomputable def c_s314_767 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [⟨.penalty, "S corporation", "tax on income of corporation", ["accumulated earnings at year close", "gross receipts >25% passive"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.penalty, "S corporation", "tax on income of corporation", ["accumulated earnings at year close", "gross receipts >25% passive"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 3⟩, [⟨.effect, "passive income tax amount", "excess net passive income times 317.061 rate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 4⟩, [⟨.effect, "tax under subsection (1)", "treated as ORS chapter 317 or 318 tax", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "allocation and apportionment rules", "apply to income subject to tax", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "State of Oregon", "distribute proceeds as chapter 317 or 318", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 5⟩, [⟨.procedure, "S corporation", "exclude recognized built-in gain or loss", [], [], "", "", "passive investment income calculation", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 6⟩, [⟨.prohibition, "S corporation", "credits against excess net passive income tax", [], ["estimated and advance tax payments"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "6", some 7⟩, [⟨.effect, "IRC section 1375 provisions", "apply to excess net passive income measurement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "7", some 8⟩, [⟨.effect, "IRC section 1375(d)", "applies substituting \"department\" for \"secretary\"", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s314_768 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.effect, "S corporation federal election or revocation", "applies for Oregon tax purposes", [], ["subsection (2)"], "", "", "", [], ""⟩,
        ⟨.effect, "shareholder federal election or revocation", "applies for Oregon tax purposes", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.power, "Department of Revenue", "adopt rules contravening federal election or revocation", ["election fails statutory purposes"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s314_769 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.effect, "IRC sections 1377 and 1379", "apply for Oregon tax purposes", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s314_770 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.power, "Department of Revenue", "disclose S corporation items to shareholder", ["department considers disclosure necessary for audit"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s314_771 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "corporation", "pay LIFO recapture tax increase in installments", [], [], "", "4 equal installments", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/a", some 2⟩, [⟨.duty, "corporation", "pay first installment", [], [], "due date for final C return", "", "", [], ""⟩,
        ⟨.duty, "corporation", "pay three succeeding installments", [], [], "due date for succeeding returns", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/b", some 3⟩, [⟨.effect, "return due date", "determined without regard to extensions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 4⟩, [⟨.effect, "interest on unpaid installment", "accrues only from installment due date", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 5⟩, [⟨.effect, "this section", "applies to elections after December 17, 1987", [], [], "after December 17, 1987", "", "", [], ""⟩,
        ⟨.prohibition, "taxpayer", "no refund or interest from retroactive application", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s314_772 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.prohibition, "S corporation", "claim C corporation tax credits", [], ["ORS 314.766 (5)(b)"], "", "", "", [], ""⟩,
        ⟨.right, "S corporation shareholders", "claim business tax credits under ORS chapter 316", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.procedure, "S corporation shareholders", "take into account pro rata tax credits", [], [], "", "", "manner under IRC section 1377(a)", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.effect, "credit item in pro rata share", "character determined as if realized directly", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 3⟩, [⟨.effect, "ORS 316.117 proportional credit rule", "applies to nonresident shareholder", ["applicable requirement for nonresident"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 4⟩, [⟨.definition, "business tax credit", "enumerated credits in ORS chapters 315 and 317", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s314_775 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [], true⟩,
    ⟨⟨x14, "1", some 0⟩, [⟨.definition, "distributive income", "net income, gain, deduction, loss of entity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.definition, "lower-tier pass-through entity", "pass-through entity owned by another pass-through entity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [], true⟩,
    ⟨⟨x14, "3/a", some 3⟩, [⟨.definition, "nonresident", "individual not resident of Oregon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/b", some 4⟩, [⟨.definition, "nonresident", "business entity with commercial domicile outside Oregon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/c", some 5⟩, [⟨.definition, "nonresident", "trust that is not resident or funeral", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 6⟩, [⟨.definition, "owner", "person owning interest in pass-through entity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5", some 7⟩, [⟨.definition, "pass-through entity", "entity federally recognized with owners reporting items", [], ["certain tax avoidance trusts"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "6", some 8⟩, [⟨.definition, "upper-tier pass-through entity", "pass-through entity owning another pass-through entity", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s314_778 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1/a", some 1⟩, [⟨.duty, "pass-through entity", "file composite return for electing owners", [], [], "", "", "Oregon source distributive income", [], ""⟩,
        ⟨.exemption, "corporate partner distributive share", "excluded from composite return distributive income", [], ["corporate partner provides written statement"], "", "", "", [], ""⟩,
        ⟨.effect, "corporate partner distributive share", "presumed included in corporate partner apportionable income", [], ["partner provides statement to partnership"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/b", some 2⟩, [⟨.exemption, "indirect corporate partner distributive share", "excluded from composite return distributive income", ["partnership can reasonably determine"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 3⟩, [⟨.duty, "pass-through entity", "file composite return", ["one or more nonresident owners elect"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 4⟩, [⟨.effect, "election to be in composite return", "irrevocable; made as prescribed by department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 5⟩, [⟨.duty, "pass-through entity", "report owners' shares and required information", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "pass-through entity", "file composite return with department", [], [], "", "", "form and manner prescribed", [], ""⟩,
        ⟨.duty, "pass-through entity", "file amended return to report adjustments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5/a", some 7⟩, [⟨.permission, "electing owner", "file nonresident personal, corporate or excise return", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5/b", some 8⟩, [⟨.right, "electing owner filing return", "subtraction for income reported on composite return", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "6/a", some 10⟩, [⟨.effect, "pass-through entity filing composite return", "subject to ORS chapters 305 and 314", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "6/b", some 11⟩, [⟨.power, "Department of Revenue", "adopt rules preventing double taxation or deduction", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 10, some 11]⟩

noncomputable def c_s314_781 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [⟨.duty, "pass-through entity", "withhold tax as prescribed in section", ["Oregon source income", "nonresident owner lacks other income"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b", some 2⟩, [⟨.duty, "pass-through entity", "withhold tax as prescribed in section", ["Oregon source income", "nonresident owner lacks other income"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 3⟩, [⟨.duty, "pass-through entity", "withhold tax at highest marginal rate", [], [], "", "", "for ORS chapter 316 taxpayer", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 4⟩, [⟨.duty, "pass-through entity", "withhold tax at corporate rate", [], [], "", "", "for corporate taxpayer", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 5⟩, [⟨.duty, "pass-through entity", "file withholding return with department", [], [], "", "", "form and manner prescribed", [], ""⟩,
        ⟨.duty, "pass-through entity", "pay withheld taxes to department", [], [], "", "", "time and manner prescribed", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 6⟩, [⟨.duty, "pass-through entity", "furnish withholding statement to each owner", [], [], "", "", "form prescribed by department", [], ""⟩], true⟩,
    ⟨⟨x16, "6", some 7⟩, [⟨.duty, "Department of Revenue", "apply lower-tier withheld taxes to upper-tier withholding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "7", some 8⟩, [⟨.effect, "pass-through entity", "liable to Oregon for required withholding amounts", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "pass-through entity", "not liable to owner for properly paid withholding", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s314_784 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], true⟩,
    ⟨⟨x17, "1/a", some 1⟩, [⟨.exemption, "pass-through entity", "withhold taxes on nonresident owner", ["distributive income under $1,000"], [], "", "<$1,000", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b", some 2⟩, [⟨.exemption, "pass-through entity", "withhold taxes on nonresident owner", ["withholding not required by rule"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/c", some 3⟩, [⟨.exemption, "pass-through entity", "withhold taxes on nonresident owner", ["owner elects composite return under 314.778"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/d", some 4⟩, [⟨.exemption, "pass-through entity", "withhold taxes on nonresident owner", ["publicly traded partnership filing annual return"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/e", some 5⟩, [⟨.exemption, "pass-through entity", "withhold taxes on nonresident owner", ["nonresident files personal jurisdiction affidavit"], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Revenue", "reject nonresident owner affidavit", ["taxpayer fails to file or pay"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 6⟩, [⟨.power, "Department of Revenue", "adopt rules exempting pass-through entity withholding", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s314_805 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.duty, "Department of Revenue", "administer and enforce net income tax", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Revenue", "divide state into enforcement districts; change limits", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Revenue", "establish branch office in each district", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s314_810 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.power, "authorized officers, Director and designees", "administer oaths and take acknowledgments", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s314_815 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.power, "Department of Revenue", "make rules to enforce income tax laws", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s314_835 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.prohibition, "Department of Revenue or personnel", "divulge income tax particulars", [], ["ORS 305.193 rules or other law"], "", "", "", [], ""⟩,
        ⟨.prohibition, "recipient of tax information", "divulge or use for unauthorized purpose", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "court", "issue subpoena compelling disclosure of particulars", [], ["taxpayer liability is to be adjudicated"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.effect, "confidentiality rules and requirements", "apply to local government agency personnel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [], true⟩,
    ⟨⟨x21, "3/a", some 3⟩, [⟨.definition, "Local government agency", "local agency collecting or managing specified taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/b", some 4⟩, [⟨.definition, "Officer, employee or person", "includes authorized representative or former personnel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/c", some 5⟩, [⟨.definition, "Particulars", "includes identifiers and claimed refund amounts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s314_840 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], true⟩,
    ⟨⟨x22, "1/a", some 1⟩, [⟨.power, "Department of Revenue", "furnish return copies to taxpayer or representative", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/b", some 2⟩, [⟨.power, "Department of Revenue", "publish lists of unclaimed refund recipients", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/c", some 3⟩, [⟨.power, "Department of Revenue", "publish nonidentifying tax statistics", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/d", some 4⟩, [⟨.power, "Department of Revenue", "disclose particulars necessary for collection or mailing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 5⟩, [], true⟩,
    ⟨⟨x22, "2/a", some 6⟩, [⟨.power, "Department of Revenue", "disclose specified tax information to Governor", [], [], "", "", "nominee or employee consideration", [], ""⟩], true⟩,
    ⟨⟨x22, "2/a/A", some 7⟩, [⟨.effect, "disclosed information to Governor", "confined to three-year filing status", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/a/B", some 8⟩, [⟨.effect, "disclosed information to Governor", "confined to failure to pay deficiency", [], [], "within 30 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/a/C", some 9⟩, [⟨.effect, "disclosed information to Governor", "confined to personal income tax penalties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/a/D", some 10⟩, [⟨.effect, "disclosed information to Governor", "confined to criminal investigations", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Governor", "use disclosed info except for employment decision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/b", some 11⟩, [⟨.power, "Department of Revenue", "disclose information for revenue estimates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/b/A", some 12⟩, [⟨.procedure, "DAS representative", "submit signed written request for information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/b/B", some 13⟩, [⟨.prohibition, "person receiving information", "remove identifying materials from department premises", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/c", some 14⟩, [⟨.power, "Department of Revenue", "disclose information to IRS Commissioner", [], [], "", "", "tax administration and compliance only", [], ""⟩], true⟩,
    ⟨⟨x22, "2/d", some 15⟩, [⟨.power, "Department of Revenue", "disclose information to qualifying taxing entities", [], [], "", "", "tax administration and compliance only", [], ""⟩], true⟩,
    ⟨⟨x22, "2/d/A", some 16⟩, [], true⟩,
    ⟨⟨x22, "2/d/B", some 17⟩, [], true⟩,
    ⟨⟨x22, "2/d/C", some 18⟩, [], true⟩,
    ⟨⟨x22, "2/d/D", some 19⟩, [], true⟩,
    ⟨⟨x22, "2/e", some 20⟩, [⟨.power, "Department of Revenue", "disclose information to Multistate Tax Commission", [], [], "", "", "tax administration and compliance only", [], ""⟩,
        ⟨.power, "Multistate Tax Commission", "make information available to qualifying entities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/f", some 21⟩, [⟨.power, "Department of Revenue", "disclose information to DOJ legal representatives", [], [], "", "", "tax legal representation duties", [], ""⟩], true⟩,
    ⟨⟨x22, "2/g", some 22⟩, [⟨.power, "Department of Revenue", "disclose information to other state employees", [], [], "", "", "interagency tax administration contracts", [], ""⟩], true⟩,
    ⟨⟨x22, "2/h", some 23⟩, [⟨.power, "Department of Revenue", "disclose information to contracting entities", [], [], "", "", "tax administration contracts", [], ""⟩], true⟩,
    ⟨⟨x22, "2/i", some 24⟩, [⟨.power, "Department of Revenue", "disclose information to Legislative Revenue Officer", ["compliance with ORS 173.850"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Legislative Revenue Officer", "remove identifying materials from department premises", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/j", some 25⟩, [⟨.power, "Department of Revenue", "disclose information to DCBS", [], [], "", "", "workers compensation benefit adjustment", [], ""⟩], true⟩,
    ⟨⟨x22, "2/k", some 26⟩, [⟨.power, "Department of Revenue", "disclose information to authorized state agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/L", some 27⟩, [⟨.power, "Department of Revenue", "disclose specified employer information to DCBS", [], [], "", "", "ORS chapter 656 compliance", [], ""⟩,
        ⟨.power, "Department of Revenue", "disclose specified employer info to Employment Department", [], [], "", "", "ORS chapters 657 and 657B compliance", [], ""⟩], true⟩,
    ⟨⟨x22, "2/L/A", some 28⟩, [], true⟩,
    ⟨⟨x22, "2/L/B", some 29⟩, [], true⟩,
    ⟨⟨x22, "2/L/C", some 30⟩, [], true⟩,
    ⟨⟨x22, "2/L/D", some 31⟩, [], true⟩,
    ⟨⟨x22, "2/L/E", some 32⟩, [], true⟩,
    ⟨⟨x22, "2/L/F", some 33⟩, [], true⟩,
    ⟨⟨x22, "2/m", some 34⟩, [⟨.power, "Department of Revenue", "disclose information to OHA Director", [], [], "", "", "ability to pay or collect care costs", [], ""⟩], true⟩,
    ⟨⟨x22, "2/n", some 35⟩, [], true⟩,
    ⟨⟨x22, "2/n/A", some 36⟩, [⟨.power, "Department of Revenue", "disclose report information to Employment Department", [], [], "", "", "administering chapter 657 and 657B taxes", [], ""⟩], true⟩,
    ⟨⟨x22, "2/n/B", some 37⟩, [⟨.power, "Department of Revenue", "disclose taxpayer particulars to Employment Department", [], [], "", "", "detecting identity theft or fraud", [], ""⟩], true⟩,
    ⟨⟨x22, "2/n/B/i", some 38⟩, [], true⟩,
    ⟨⟨x22, "2/n/B/ii", some 39⟩, [], true⟩,
    ⟨⟨x22, "2/n/B/iii", some 40⟩, [], true⟩,
    ⟨⟨x22, "2/n/B/iv", some 41⟩, [], true⟩,
    ⟨⟨x22, "2/n/B/v", some 42⟩, [], true⟩,
    ⟨⟨x22, "2/o", some 43⟩, [⟨.power, "Department of Revenue", "disclose employer info to State Fire Marshal", [], [], "", "", "ORS 453.307 to 453.414 duties", [], ""⟩], true⟩,
    ⟨⟨x22, "2/p", some 44⟩, [⟨.power, "Department of Revenue", "disclose information to DSL or State Treasurer", [], [], "", "", "unclaimed property and refunds", [], ""⟩], true⟩,
    ⟨⟨x22, "2/q", some 45⟩, [⟨.power, "Department of Revenue", "disclose check theft/fraud info to law enforcement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/q/A", some 46⟩, [], true⟩,
    ⟨⟨x22, "2/q/B", some 47⟩, [], true⟩,
    ⟨⟨x22, "2/r", some 48⟩, [⟨.power, "Department of Revenue", "disclose check theft/fraud info to federal agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/r/A", some 49⟩, [], true⟩,
    ⟨⟨x22, "2/r/B", some 50⟩, [], true⟩,
    ⟨⟨x22, "2/s", some 51⟩, [⟨.power, "Department of Revenue", "disclose information to Financial Management Service", [], [], "", "", "facilitating ORS 305.612 offsets", [], ""⟩], true⟩,
    ⟨⟨x22, "2/t", some 52⟩, [⟨.power, "Department of Revenue", "disclose information to municipal corporation", [], [], "", "", "pursuant to confidentiality agreement", [], ""⟩], true⟩,
    ⟨⟨x22, "2/u", some 53⟩, [⟨.power, "Department of Revenue", "disclose information to consumer reporting agency", [], [], "", "", "ORS 314.843 purposes", [], ""⟩], true⟩,
    ⟨⟨x22, "2/v", some 54⟩, [⟨.power, "Department of Revenue", "disclose information to PERS and public employers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/w", some 55⟩, [⟨.power, "Department of Revenue", "disclose info to Secretary of State", [], [], "", "", "administrative dissolution recommendations", [], ""⟩], true⟩,
    ⟨⟨x22, "2/x/A", some 57⟩, [⟨.power, "Department of Revenue", "disclose information to identity theft organization", ["department is a member"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/x/B", some 58⟩, [⟨.power, "Department of Revenue", "disclose information to member tax software vendors", [], [], "", "", "investigating identity theft or fraud leads", [], ""⟩], true⟩,
    ⟨⟨x22, "2/y", some 59⟩, [⟨.power, "Department of Revenue", "disclose employer retirement plan responses to Treasurer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/z", some 60⟩, [⟨.power, "Department of Revenue", "disclose info to Oregon 529 Savings Board", [], [], "", "", "facilitating account establishment", [], ""⟩], true⟩,
    ⟨⟨x22, "3/a", some 62⟩, [⟨.duty, "department personnel and specified recipients", "execute confidentiality certificate before beginning duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/b", some 63⟩, [⟨.procedure, "Department of Revenue", "execute written agreement before federal disclosure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/b/A", some 64⟩, [⟨.prohibition, "federal agency", "disclose information except for criminal investigation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/b/B", some 65⟩, [⟨.duty, "federal agency", "protect information as confidential", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/b/C", some 66⟩, [⟨.duty, "federal agency", "give notice of FOIA requests to department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 67⟩, [⟨.power, "Department of Revenue", "recover furnishing costs from specified agencies", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 57, some 58, some 59, some 60, some 62, some 63, some 64, some 65, some 66, some 67]⟩

noncomputable def c_s314_843 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.definition, "consumer reporting agency", "person assembling credit info for consumer reports", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x23, "2/a/A", some 3⟩, [⟨.power, "Department of Revenue", "report delinquent taxpayer names and amounts", ["tax unpaid and no timely appeal"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/a/B", some 4⟩, [⟨.power, "Department of Revenue", "disclose delinquent tax amounts upon request", ["tax unpaid and no timely appeal"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/b", some 5⟩, [⟨.duty, "Department of Revenue", "provide advance notice to taxpayer of reporting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/b/A", some 6⟩, [⟨.effect, "advance notice", "must state tax liability amount reported", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/b/B", some 7⟩, [⟨.effect, "advance notice", "must state continued reporting without additional notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/b/C", some 8⟩, [⟨.effect, "advance notice", "must state right to administrative review", [], [], "within 30 days of notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/b/D", some 9⟩, [⟨.effect, "advance notice", "must state issues considered on review", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 10⟩, [⟨.duty, "Department of Revenue", "report only to verified consumer reporting agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 11⟩, [⟨.duty, "Department of Revenue", "promptly notify agency when taxes no longer delinquent", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s314_845 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.effect, "certificate of Department of Revenue", "prima facie evidence of noncompliance", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s314_850 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.duty, "Department of Revenue", "prepare and publish income tax statistics annually", [], [], "annually", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s314_855 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.power, "Department of Revenue", "pay rewards for tax evasion information", [], ["officers or employees of department"], "", "max 10 percent of recovered amount", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s314_865 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.prohibition, "person preparing revenue estimates", "use tax information for private pecuniary benefit", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s314_870 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.effect, "IRC Section 7508 combat zone rules", "apply to Oregon income tax acts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.effect, "overpayment on timely combat return", "bears interest from original return due date", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 2⟩, [⟨.effect, "IRC Section 692 liability forgiveness", "forgives Oregon income tax liability identically", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s314_991 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.penalty, "violator of ORS 314.075", "penalty up to $1,000 and Class C felony", [], [], "", "max $1,000", "", [], ""⟩,
        ⟨.power, "Attorney General", "recover penalty by action in competent court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.penalty, "violator of ORS 314.835", "Class C felony", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "state officer or employee violator", "dismissal and five-year public office ban", [], [], "for five years", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s314_737, c_s314_739, c_s314_761, c_s314_762, c_s314_763, c_s314_764, c_s314_765, c_s314_766, c_s314_767, c_s314_768, c_s314_769, c_s314_770, c_s314_771, c_s314_772, c_s314_775, c_s314_778, c_s314_781, c_s314_784, c_s314_805, c_s314_810, c_s314_815, c_s314_835, c_s314_840, c_s314_843, c_s314_845, c_s314_850, c_s314_855, c_s314_865, c_s314_870, c_s314_991]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s314_737, c_s314_739, c_s314_761, c_s314_762, c_s314_763, c_s314_764, c_s314_765, c_s314_766, c_s314_767, c_s314_768, c_s314_769, c_s314_770, c_s314_771, c_s314_772, c_s314_775, c_s314_778, c_s314_781, c_s314_784, c_s314_805, c_s314_810, c_s314_815, c_s314_835, c_s314_840, c_s314_843, c_s314_845, c_s314_850, c_s314_855, c_s314_865, c_s314_870, c_s314_991].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T314.N1
