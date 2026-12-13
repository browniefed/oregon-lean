import UsLaw.Kernel.Norm
import States.OR.Code.T118.S0

namespace States.OR.Rules.Code.T118.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T118.«s118.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T118.«s118.007»
noncomputable abbrev x2 : Sec := States.OR.Code.T118.«s118.010»
noncomputable abbrev x3 : Sec := States.OR.Code.T118.«s118.013»
noncomputable abbrev x4 : Sec := States.OR.Code.T118.«s118.016»
noncomputable abbrev x5 : Sec := States.OR.Code.T118.«s118.100»
noncomputable abbrev x6 : Sec := States.OR.Code.T118.«s118.120»
noncomputable abbrev x7 : Sec := States.OR.Code.T118.«s118.140»
noncomputable abbrev x8 : Sec := States.OR.Code.T118.«s118.145»
noncomputable abbrev x9 : Sec := States.OR.Code.T118.«s118.152»
noncomputable abbrev x10 : Sec := States.OR.Code.T118.«s118.160»
noncomputable abbrev x11 : Sec := States.OR.Code.T118.«s118.165»
noncomputable abbrev x12 : Sec := States.OR.Code.T118.«s118.171»
noncomputable abbrev x13 : Sec := States.OR.Code.T118.«s118.210»
noncomputable abbrev x14 : Sec := States.OR.Code.T118.«s118.225»
noncomputable abbrev x15 : Sec := States.OR.Code.T118.«s118.227»
noncomputable abbrev x16 : Sec := States.OR.Code.T118.«s118.230»
noncomputable abbrev x17 : Sec := States.OR.Code.T118.«s118.250»
noncomputable abbrev x18 : Sec := States.OR.Code.T118.«s118.260»
noncomputable abbrev x19 : Sec := States.OR.Code.T118.«s118.265»
noncomputable abbrev x20 : Sec := States.OR.Code.T118.«s118.270»
noncomputable abbrev x21 : Sec := States.OR.Code.T118.«s118.280»
noncomputable abbrev x22 : Sec := States.OR.Code.T118.«s118.290»
noncomputable abbrev x23 : Sec := States.OR.Code.T118.«s118.300»
noncomputable abbrev x24 : Sec := States.OR.Code.T118.«s118.310»
noncomputable abbrev x25 : Sec := States.OR.Code.T118.«s118.350»
noncomputable abbrev x26 : Sec := States.OR.Code.T118.«s118.410»
noncomputable abbrev x27 : Sec := States.OR.Code.T118.«s118.510»
noncomputable abbrev x28 : Sec := States.OR.Code.T118.«s118.525»
noncomputable abbrev x29 : Sec := States.OR.Code.T118.«s118.535»
noncomputable abbrev x30 : Sec := States.OR.Code.T118.«s118.540»
noncomputable abbrev x31 : Sec := States.OR.Code.T118.«s118.990»

noncomputable def c_s118_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "beneficiary", "recipient of taxable beneficial property interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "department", "Department of Revenue", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "director", "Director of the Department of Revenue", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "executor", "executor, personal representative, or property possessor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.definition, "federal taxable estate", "taxable estate under IRC subtitle B chapter 11", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 5⟩, [⟨.definition, "gross estate", "meaning given in IRC section 2031", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 6⟩, [⟨.definition, "Oregon taxable estate", "federal taxable estate adjusted under ORS 118.010(3)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8", some 7⟩, [⟨.definition, "passes", "taxable transfer takes place or deemed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "9", some 8⟩, [⟨.definition, "personal representative", "personal representative defined in ORS 111.005", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s118_007 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.definition, "term used", "meaning in IRC relating to estate taxes", [], ["different meaning required", "specifically defined"], "", "", "", [], ""⟩,
        ⟨.definition, "Internal Revenue Code", "IRC amended and effective December 31, 2010", [], ["Legislative Assembly specifically provides otherwise"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s118_010 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.definition, "nonresident decedent", "individual domiciled outside Oregon at death", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.definition, "resident decedent", "individual domiciled in Oregon at death", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 3⟩, [], true⟩,
    ⟨⟨x2, "2/a", some 4⟩, [⟨.effect, "tax", "imposed on resident decedent property transfer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/b", some 5⟩, [], true⟩,
    ⟨⟨x2, "2/b/A", some 6⟩, [⟨.effect, "tax", "imposed on nonresident Oregon real property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/b/B", some 7⟩, [⟨.effect, "tax", "imposed on nonresident Oregon tangible property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 8⟩, [], true⟩,
    ⟨⟨x2, "3/a", some 9⟩, [], true⟩,
    ⟨⟨x2, "3/a/A", some 10⟩, [⟨.effect, "Oregon taxable estate", "federal taxable estate increased by state taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/a/B", some 11⟩, [], true⟩,
    ⟨⟨x2, "3/a/B/i", some 12⟩, [⟨.effect, "Oregon taxable estate", "= increased by special marital property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/a/B/ii", some 13⟩, [⟨.effect, "Oregon taxable estate", "= increased by IRC 2056 election property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b", some 14⟩, [], true⟩,
    ⟨⟨x2, "3/b/A", some 15⟩, [⟨.effect, "Oregon taxable estate", "= reduced by special marital property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b/B", some 16⟩, [⟨.effect, "Oregon taxable estate", "= reduced by ORS 118.145 exemption", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b/C", some 17⟩, [⟨.effect, "Oregon taxable estate", "= reduced by other exclusions or deductions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 18⟩, [⟨.effect, "tax", "calculated by bracketed rates in table", [], [], "", "rates 10.0% to 16.0%", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5/a", some 20⟩, [⟨.effect, "tax on resident decedent", "tax under subsection (4) multiplied by ratio", ["decedent owned out-of-state property"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5/b", some 21⟩, [], true⟩,
    ⟨⟨x2, "5/b/A", some 22⟩, [⟨.procedure, "numerator of ratio", "sum of Oregon property and intangibles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5/b/B", some 23⟩, [⟨.prohibition, "numerator of ratio", "include intangibles taxed by other state/country", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5/b/C", some 24⟩, [⟨.prohibition, "numerator of ratio", "include ORS 118.145 exemption value", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5/c", some 25⟩, [⟨.procedure, "denominator of ratio", "gross estate less ORS 118.145 exemption", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6", some 26⟩, [⟨.effect, "tax on nonresident decedent", "tax under subsection (4) multiplied by ratio", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "7", some 27⟩, [⟨.exemption, "estate tax payment from funds", "not considered a further taxable benefit", ["directed by will or trust agreement"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "8/a", some 29⟩, [⟨.power, "executor", "make separate state elections under IRC", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "8/b", some 30⟩, [⟨.power, "executor", "make elections under ORS provisions and IRC", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "8/c", some 31⟩, [⟨.effect, "elections under subsection (8)", "irrevocable", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 29, some 30, some 31]⟩

noncomputable def c_s118_013 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.definition, "permissible distributee", "meaning given in ORS 130.010", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [], true⟩,
    ⟨⟨x3, "2/a", some 2⟩, [⟨.definition, "Oregon special marital property", "interest distributable only to surviving spouse", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 3⟩, [⟨.definition, "Oregon special marital property", "interest not appointable to another person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/c", some 4⟩, [⟨.definition, "Oregon special marital property", "interest where executor made election", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 5⟩, [⟨.power, "executor", "elect separate share as special marital property", ["allows distribution to other persons"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/a", some 6⟩, [⟨.procedure, "executor", "executor makes election under 118.016(1)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/b", some 7⟩, [⟨.procedure, "each permissible distributee", "makes election under 118.016(2)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/c", some 8⟩, [⟨.procedure, "surviving spouse", "makes election under 118.016(2)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/d", some 9⟩, [⟨.procedure, "executor", "attach elections or maintain records", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s118_016 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "executor", "make election for special marital property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.procedure, "executor", "attach statement to estate tax return", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.procedure, "executor", "make election as prescribed by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 3⟩, [⟨.duty, "spouse and permissible distributees", "consent and elect in statutory form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/a", some 4⟩, [⟨.effect, "distributees election form", "releases current interest during spouse lifetime", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b", some 5⟩, [⟨.effect, "surviving spouse election form", "acknowledges set-aside and terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 6⟩, [⟨.effect, "elections under section", "irrevocable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 7⟩, [⟨.power, "custodial parent, guardian, or representative", "sign election for minor distributee", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s118_100 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.effect, "ORS 118.010 tax", "accrues upon decedent's death", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "taxpayer", "file return and pay tax", [], [], "within 12 months of death", "", "", [], ""⟩,
        ⟨.duty, "Department of Revenue", "refund excess tax with interest", ["tax less than paid"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "executor", "report federal estate tax change to department", ["federal tax change alters taxable estate"], [], "", "", "", [], ""⟩,
        ⟨.effect, "federal reduction report", "treated as timely refund claim", ["filed within two years of correction"], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Revenue", "issue notice of deficiency", ["federal change increases taxable estate"], [], "within two years of report or correction", "", "", [], ""⟩,
        ⟨.duty, "executor", "file amended Oregon return", ["filing amended federal return"], [], "within 90 days of federal filing", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/a", some 3⟩, [⟨.effect, "estate with disqualified 2032A property", "additional tax imposed under ORS 118.005-118.540", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/b", some 4⟩, [⟨.duty, "taxpayer", "notify department of 2032A disqualification", [], [], "", "", "same manner as IRS notification", [], ""⟩], true⟩,
    ⟨⟨x5, "3/c", some 5⟩, [⟨.procedure, "Department of Revenue", "two-year assessment period for additional tax", [], [], "two years from notice receipt", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/d", some 6⟩, [⟨.effect, "ORS 118.005-118.540 and chapter 305", "apply to additional tax under subsection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 7⟩, [⟨.effect, "federal return change or correction", "deemed made on federal audit report date", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 8⟩, [⟨.duty, "executor", "supply federal return or audit report copy", ["upon request of department"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6", some 9⟩, [⟨.duty, "executor", "explain valuation method and attach appraisals", [], [], "", "", "on the return", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s118_120 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [⟨.effect, "estate with qualified business interest", "additional tax imposed under ORS 118.005-118.540", ["section 2057(a) deduction taken", "2057(f) additional federal tax imposed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x6, "2/a", some 4⟩, [⟨.effect, "additional tax", "equals allowable increase in state credit", [], [], "", "section 2011 credit amount", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b", some 5⟩, [⟨.effect, "applicable percentage", "equals percentage under section 2057(f)(2)(B)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 6⟩, [⟨.duty, "taxpayer", "notify department of 2057(f) tax", [], [], "", "", "same time and manner as IRS", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 7⟩, [⟨.procedure, "Department of Revenue", "two-year assessment period for additional tax", [], [], "two years from notice receipt", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 8⟩, [⟨.effect, "ORS 118.005-118.540 and chapter 305", "apply to additional tax under section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s118_140 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [⟨.definition, "adjusted gross estate", "gross estate minus sections 2053-2054 deductions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [⟨.definition, "family member", "member of family under section 2032A", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x7, "1/c/A", some 4⟩, [⟨.definition, "farm business", "business profiting by raising crops", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/c/B", some 5⟩, [⟨.definition, "farm business", "business profiting by raising livestock or bees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/c/C", some 6⟩, [⟨.definition, "farm business", "business profiting by dairying", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/c/D", some 7⟩, [⟨.definition, "farm business", "business profiting by equines", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/c/E", some 8⟩, [⟨.definition, "farm business", "business profiting by permissible aquatic/bird species", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/c/F", some 9⟩, [⟨.definition, "farm business", "business profiting by raising nursery stock", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/c/G", some 10⟩, [⟨.definition, "farm business", "business profiting by animal husbandry", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/c/H", some 11⟩, [⟨.definition, "farm business", "business profiting by other agricultural products", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/d", some 12⟩, [⟨.definition, "farm use", "meaning given in ORS 308A.056", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/e", some 13⟩, [⟨.definition, "fishing business", "meaning given in IRC section 1301(b)(4)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/f", some 14⟩, [⟨.definition, "forestland", "meaning given in ORS 321.201", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/g", some 15⟩, [⟨.definition, "forestry business", "business profiting by timber or tree operations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/h", some 16⟩, [⟨.definition, "homesite", "meaning given in ORS 308A.250", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/i", some 17⟩, [], true⟩,
    ⟨⟨x7, "1/i/A", some 18⟩, [⟨.definition, "natural resource property", "owned forestland up to 5,000 acres or farm use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/i/B", some 19⟩, [⟨.definition, "natural resource property", "owned timber or trees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/i/C", some 20⟩, [⟨.definition, "natural resource property", "owned crops, fruit or horticultural products", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/i/D", some 21⟩, [⟨.definition, "natural resource property", "owned forestry or farm business equipment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/i/E", some 22⟩, [⟨.definition, "natural resource property", "owned livestock, poultry or animal products", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/i/F", some 23⟩, [⟨.definition, "natural resource property", "owned nursery stock under ORS 571.005", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/i/G", some 24⟩, [⟨.definition, "natural resource property", "owned fishing business property, licenses or permits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/i/H", some 25⟩, [⟨.definition, "natural resource property", "owned direct consumer processing property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/i/I", some 26⟩, [⟨.definition, "natural resource property", "operating allowance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/i/J", some 27⟩, [⟨.definition, "natural resource property", "other owned farm, forestry or fishing property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/j", some 28⟩, [⟨.definition, "operating allowance", "cash maintained solely for qualifying business operation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/k", some 29⟩, [⟨.definition, "qualified beneficiary", "meaning given in ORS 130.010", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/L", some 30⟩, [⟨.definition, "real property", "Oregon real property under ORS 307.010", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/a", some 32⟩, [⟨.right, "estate", "credit for natural resource property value", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "taxpayer", "claim allowance over $1M or 15 percent", [], [], "", "lesser of $1M or 15%", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b", some 33⟩, [⟨.effect, "credit amount", "chapter tax multiplied by statutory ratio", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/c", some 34⟩, [], true⟩,
    ⟨⟨x7, "2/c/A", some 35⟩, [⟨.permission, "executor", "elect not to claim credit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/c/B", some 36⟩, [⟨.permission, "executor", "elect to claim partial credit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/c/C", some 37⟩, [⟨.permission, "executor", "elect credit only for certain assets", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 38⟩, [], true⟩,
    ⟨⟨x7, "3/a", some 39⟩, [⟨.procedure, "estate", "allow credit only if adjusted estate <= $15M", [], ["subsections (4), (7) and (8)"], "", "maximum $15 million", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/b", some 40⟩, [⟨.procedure, "estate", "allow credit only if resource property >= 50%", [], ["subsections (4), (7) and (8)"], "", "at least 50 percent", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/c", some 41⟩, [⟨.procedure, "estate", "allow credit only if transferred to family", [], ["subsections (4), (7) and (8)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/d", some 42⟩, [⟨.procedure, "estate", "allow credit only if operated 5 of 8 years", [], ["subsections (4), (7) and (8)"], "5 of 8 years before death", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 43⟩, [], true⟩,
    ⟨⟨x7, "4/a", some 44⟩, [⟨.exemption, "property", "qualifies for credit", ["subject to net cash lease with family"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/b", some 45⟩, [⟨.exemption, "property", "qualifies for credit", ["held in trust for family member"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/c", some 46⟩, [⟨.exemption, "property", "qualifies for credit", ["replaces property before return filed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 47⟩, [], true⟩,
    ⟨⟨x7, "5/a", some 48⟩, [⟨.procedure, "forestland or homesite property", "qualifies only if owned 5 of 8 years", [], [], "5 of 8 years before death", "up to 5,000 acres", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5/b", some 49⟩, [⟨.procedure, "farm use real property", "qualifies only if owned 5 of 8 years", [], [], "5 of 8 years before death", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6", some 50⟩, [], true⟩,
    ⟨⟨x7, "6/a", some 51⟩, [⟨.procedure, "fishing business property", "qualifies only if decedent/family owned vessel", [], [], "5 of 8 years before death", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6/b", some 52⟩, [⟨.procedure, "fishing business property", "qualifies only if decedent/family held boat license", [], [], "5 of 8 years before death", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6/c", some 53⟩, [⟨.procedure, "fishing business property", "qualifies only if commercial license held", [], [], "5 of 8 years before death", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6/d", some 54⟩, [⟨.procedure, "fishing business property", "qualifies only if restricted permits held", [], [], "5 of 8 years before death", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "7", some 55⟩, [⟨.permission, "estate", "include prior 1031 or 1033 holding period", ["real property used in qualifying business"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "8", some 56⟩, [⟨.exemption, "indirectly owned property", "qualifies for credit through entity", ["family member materially participates"], [], "", "", "", [], ""⟩,
        ⟨.definition, "materially participate", "engage in active management under IRC 2032A", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Revenue", "adopt rules administering indirect ownership subsection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "9/a", some 58⟩, [⟨.effect, "natural resource property", "disposition triggers additional tax", ["not used 5 of 8 years or transferred"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "9/b", some 59⟩, [⟨.effect, "cash or credit assets", "use for estate tax constitutes taxable disposition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "9/c", some 60⟩, [⟨.exemption, "conveyance as conservation contribution", "not a disposition triggering additional tax", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "9/d", some 61⟩, [⟨.exemption, "replacement property", "not a disposition", ["replaced within one year or two if 1033"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "9/e", some 62⟩, [⟨.effect, "additional tax liability", "formula based on years used and credit", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "property owner", "pay additional tax", [], [], "within six months of disposition", "", "", [], ""⟩,
        ⟨.power, "Department of Revenue", "establish procedures by rule for reporting tax", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "9/f", some 63⟩, [⟨.duty, "executor", "notify transferee of potential tax consequences", [], [], "prior to identifying property for credit", "", "", [], ""⟩,
        ⟨.duty, "transferee", "attach written acknowledgment to tax return", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "10", some 64⟩, [⟨.duty, "executor", "identify credited property by asset on return", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "transferee", "file annual tracking report with department", [], [], "annually until subsection (9)(a) met", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "10/a", some 65⟩, [⟨.procedure, "transferee report", "confirm asset still used in business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "10/b", some 66⟩, [⟨.procedure, "transferee report", "confirm asset replaced under subsection (9)(d)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "10/c", some 67⟩, [⟨.procedure, "transferee report", "confirm asset subject to disposition", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56, some 58, some 59, some 60, some 61, some 62, some 63, some 64, some 65, some 66, some 67]⟩

noncomputable def c_s118_145 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [⟨.definition, "eligible business entity", "business entity owned 100 percent by family members or eligible entities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.definition, "eligible entity", "eligible business entity or eligible trust", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/c", some 3⟩, [⟨.definition, "eligible trust", "trust whose permissible distributees are family members or eligible entities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/d", some 4⟩, [⟨.definition, "family member", "person within third degree of relation to another person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x8, "1/e/A", some 6⟩, [⟨.definition, "interest in natural resource property", "direct ownership interest in natural resource property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/e/B", some 7⟩, [⟨.definition, "interest in natural resource property", "entity interest attributable to natural resource property and business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/e/C", some 8⟩, [⟨.definition, "interest in natural resource property", "trust beneficial interest attributable to natural resource property and business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/f", some 9⟩, [⟨.definition, "materially participate", "engage in active management under IRC 2032A", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Revenue", "adopt rules consistent with material participation definition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/g", some 10⟩, [⟨.definition, "natural resource property", "meaning given in ORS 118.140", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/h", some 11⟩, [⟨.definition, "permissible distributee", "meaning given in ORS 130.010", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/i", some 12⟩, [⟨.definition, "relevant business days", "days customary for exercising significant management activities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/j", some 13⟩, [⟨.definition, "small forestland owner", "decedent owning 10 to 4,999 forestland acres for five years", [], [], "", "10 to 4,999 acres; t:5 years prior to death", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 14⟩, [⟨.exemption, "interest in natural resource property", "exempt from tax imposed under chapter", ["conditions in paragraphs (a) to (d) met"], ["subsection (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/a", some 15⟩, [⟨.effect, "interest in natural resource property", "must be held by decedent at least five years", [], [], "5 years before death", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b", some 16⟩, [⟨.duty, "decedent or family member", "materially participate during 75 percent of business days", [], [], "5 years prior to death", "75 percent of days", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/c", some 17⟩, [⟨.procedure, "interest in natural resource property", "transferred at death to family members or eligible entities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/d", some 18⟩, [⟨.duty, "family member of decedent", "materially participate in business", [], [], "5 years following death", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 19⟩, [⟨.exemption, "interest in forestland", "exempt from tax imposed under chapter", ["conditions in paragraphs (a) to (e) met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/a", some 20⟩, [⟨.effect, "decedent", "must be small forestland owner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/b", some 21⟩, [⟨.effect, "forestland property", "must be held by decedent at least five years", [], [], "5 years prior to death", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/c", some 22⟩, [⟨.duty, "decedent or family member", "actively manage forestland and maintain documentation", [], [], "5 years prior to death", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/d", some 23⟩, [⟨.procedure, "forestland interest", "transferred at death to family members; owned five years", [], [], "5 consecutive calendar years", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/e", some 24⟩, [⟨.duty, "family member of decedent", "actively manage forestland and maintain documentation", [], [], "5 years following death", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 25⟩, [], true⟩,
    ⟨⟨x8, "4/a", some 26⟩, [⟨.effect, "natural resource property", "deemed owned during transferor's holding period", ["subsequently transferred to family member"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4/b", some 27⟩, [⟨.effect, "natural resource property", "deemed owned during transferor's holding period", ["subsequently transferred to eligible entity"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4/c", some 28⟩, [⟨.effect, "replacement property", "deemed owned during transferor's holding period", ["IRC 1031 exchange or replaced within 180 days"], [], "within 180 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 29⟩, [⟨.penalty, "taxpayer", "additional tax imposed under ORS 118.005 to 118.540", ["conditions in paragraphs (a), (b), or (c) met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5/a", some 30⟩, [⟨.effect, "interest in natural resource property", "subsequently transferred to ineligible person within five years", [], [], "5 years following death", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5/b", some 31⟩, [⟨.effect, "natural resource property", "held by entity ceasing to be eligible entity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5/c", some 32⟩, [⟨.effect, "material participation requirement", "requirement of subsection (2)(d) or (3)(e) not met", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "6", some 33⟩, [⟨.permission, "owner", "replace natural resource property without additional tax disposition", ["replacement used in business operation"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "owner", "replace real property with qualifying real property within deadlines", [], [], "within 1 year; 2 years if IRC 1033", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "7", some 34⟩, [⟨.effect, "additional liability", "amount of additional tax if interest included in estate", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "owner of property", "pay additional tax within six months of disposition", [], [], "within 6 months of event", "", "", [], ""⟩,
        ⟨.duty, "Department of Revenue", "immediately collect additional tax upon notice of disqualifying event", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "8", some 35⟩, [⟨.prohibition, "estate claiming exemption", "claim credit allowed under ORS 118.140", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "9", some 36⟩, [⟨.effect, "exemption under section", "cannot exceed $15 million for estate", [], [], "", "$15 million", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36]⟩

noncomputable def c_s118_152 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.effect, "ORS 315.124 definitions", "apply to this section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.right, "estate of decedent", "credit for small forest owner minimum option", ["decedent held certification", "not used for income taxes"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.power, "Department of Revenue", "impose additional tax, interest and penalties", ["timber harvested in violation of restriction"], [], "", "", "", [], ""⟩,
        ⟨.effect, "additional tax liability", "amount of credit used against decedent's taxable estate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 3⟩, [⟨.duty, "estate", "provide notice of credit amount to heirs or devisees", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "heirs or devisees", "maintain records of credit used", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5", some 4⟩, [⟨.power, "estate", "distribute unused credit to heirs or devisees for income taxes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s118_160 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [⟨.exemption, "estates of decedents", "inheritance tax return not required", [], ["federal estate tax return required"], "death Jan 1 1987 to Dec 31 2002", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x10, "1/b/A", some 3⟩, [⟨.exemption, "estates of decedents", "inheritance tax return not required", [], ["gross estate is $700,000 or more"], "death Jan 1 2003 to Dec 31 2003", "$700,000", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b/B", some 4⟩, [⟨.exemption, "estates of decedents", "inheritance tax return not required", [], ["gross estate is $850,000 or more"], "death Jan 1 2004 to Dec 31 2004", "$850,000", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b/C", some 5⟩, [⟨.exemption, "estates of decedents", "inheritance tax return not required", [], ["gross estate is $950,000 or more"], "death Jan 1 2005 to Dec 31 2005", "$950,000", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b/D", some 6⟩, [⟨.exemption, "estates of decedents", "inheritance tax return not required", [], ["gross estate is $1 million or more"], "death Jan 1 2006 to Dec 31 2011", "$1,000,000", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/c", some 7⟩, [⟨.exemption, "estates of decedents", "estate tax return not required", [], ["gross estate is $1 million or more"], "death on or after Jan 1 2012", "$1,000,000", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 8⟩, [⟨.duty, "executor", "file return listing lifetime property transfers and data", [], ["subsection (1)"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s118_165 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.power, "Department of Revenue", "give notice of deficiency under ORS 305.265", [], [], "within 3 years after return filed", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.power, "Department of Revenue", "give notice of deficiency", ["gross estate undervalued by over 25 percent"], [], "within 5 years after return filed", "over 25 percent", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.exemption, "deficiency notice", "limitations do not apply", ["false or fraudulent return or no return filed"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s118_171 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.effect, "ORS chapter 305 provisions", "apply to determination of estate taxes under chapter", [], ["where context requires otherwise"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s118_210 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.duty, "heirs, devisees, representatives, and grantees", "liable for taxes under ORS 118.010 with interest", [], [], "until paid", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s118_225 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.power, "Department of Revenue", "extend time for payment of tax", ["application by executor and secured by collateral"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.effect, "extension under section", "may not exceed 14 years from payment due date", [], [], "", "up to 14 years", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.power, "Department of Revenue", "extend time for payment of deficiency up to 4 years", [], [], "", "up to 4 years", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s118_227 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.procedure, "Department of Revenue", "period to allow or make refund as in ORS 314.415", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s118_230 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.effect, "tax imposed under ORS 118.005-118.540", "lien on property embraced in inheritance, devise or gift", [], [], "until paid", "", "", [], ""⟩,
        ⟨.duty, "transferee, personal representative, and trustee", "personally liable for tax to extent of property value", [], [], "until paid", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.power, "Department of Revenue", "assess and collect taxes in same manner as income taxes", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Revenue", "issue warrant under ORS 314.430 and record in lien record", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "warrant issued under section", "same force and effect as warrant under ORS 314.430", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s118_250 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "taxpayer", "pay taxes imposed by ORS 118.005-118.540 to department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.duty, "Department of Revenue", "give receipt to person paying tax", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 2⟩, [⟨.duty, "Department of Revenue", "issue copy of receipt to interested person demanding it", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s118_260 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.penalty, "taxpayer", "five percent delinquency penalty added to tax", ["no return filed"], [], "", "5 percent of tax", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.penalty, "taxpayer", "failure to file penalty of 20 percent of tax", ["failure continues over 3 months after due date"], [], "", "20 percent of tax; t:over 3 months past due", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [⟨.penalty, "taxpayer", "assess and collect 100 percent of deficiency", ["deficiency due to fraud to evade tax"], [], "", "100 percent of deficiency", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 3⟩, [⟨.penalty, "taxpayer", "delinquency penalty of five percent of tax", ["tax not paid on or before due date"], ["deferral under extension or ORS 118.300 election"], "", "5 percent of tax", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5/a", some 5⟩, [⟨.duty, "Department of Revenue", "charge and collect interest at ORS 305.220 rate", ["tax not paid on or before due date"], ["subsections (5)(b) and (6)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5/b", some 6⟩, [⟨.duty, "Department of Revenue", "charge interest at ORS 305.220 rate disregarding 305.222", ["payment of tax or deficiency extended under 118.225"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "6", some 7⟩, [⟨.duty, "Department of Revenue", "charge interest at ORS 305.220 rate disregarding 305.222", ["bond given under ORS 118.300"], [], "until payment date", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "7", some 8⟩, [⟨.permission, "taxpayer", "make deposit to avoid interest", ["tax has not been determined"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Revenue", "refund excess deposit with interest under ORS 305.220", ["deposit exceeds sum determined due"], [], "45 days after due date or filing", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "8", some 9⟩, [⟨.procedure, "payments made on tax", "applied first to penalty and interest, then principal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "9", some 10⟩, [⟨.effect, "tax required to be shown on return", "reduced by timely payments and lawful credits", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s118_265 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.duty, "Department of Revenue", "notify executor or trustee of tax due", ["written application for determination and discharge made"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/a", some 1⟩, [⟨.procedure, "Department of Revenue", "give notice within 18 months of application", [], [], "within 18 months of application", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x19, "1/b/A", some 3⟩, [⟨.procedure, "Department of Revenue", "give notice by 18 months after return filed", ["application made before return filed", "earliest period"], [], "18 months after return filed", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b/B", some 4⟩, [⟨.procedure, "Department of Revenue", "give notice by expiration of assessment period", ["application made before return filed", "earliest period"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b/C", some 5⟩, [⟨.procedure, "Department of Revenue", "give notice by expiration of deficiency notice period", ["application made before return filed", "earliest period"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 6⟩, [⟨.effect, "executor or trustee", "discharged from personal liability for tax deficiency", ["amount in notice paid"], ["amount extended"], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Revenue", "furnish receipt or writing showing discharge to applicant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 7⟩, [⟨.power, "Department of Revenue", "adopt rules for administration of applications under section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 8⟩, [⟨.effect, "period for issuing deficiency notice", "as provided under ORS 314.410", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s118_270 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.effect, "tax imposed under ORS 118.010", "assessed and collected from property subject to jurisdiction", [], ["out-of-state real property passing in fee"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s118_280 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.power, "executor, administrator or trustee", "sell property to pay tax imposed by chapter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.effect, "gross estate property sold", "divested of tax lien; lien transfers to proceeds", ["sold for claims, expenses, taxes, or distribution"], [], "", "", "", [], ""⟩,
        ⟨.effect, "mortgage for claims, expenses, or taxes", "lien prior and superior to estate tax lien; attaches to proceeds", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s118_290 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.duty, "heir or devisee", "deduct tax from property and pay to representative", ["bequest or legacy charged on or payable from property"], [], "", "", "", [], ""⟩,
        ⟨.power, "representative or department", "enforce payment of tax in manner authorized", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.duty, "administrator, executor or trustee", "retain tax upon whole amount of money legacy", ["legacy given in money for limited period"], [], "", "", "", [], ""⟩,
        ⟨.duty, "administrator, executor or trustee", "apply to court for apportionment and further orders", ["legacy not given in money for limited period"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s118_300 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.right, "beneficiary, representative or trustee", "elect to defer payment until actual possession", [], [], "on or before tax due date", "", "", [], ""⟩,
        ⟨.duty, "person electing deferral", "give bond or letter of credit in double tax amount", ["deferred property is personal property"], [], "", "double amount of tax", "", [], ""⟩,
        ⟨.duty, "person electing deferral", "file bond and make full return within six months", ["deferred property is personal property"], [], "within 6 months from transfer date", "", "", [], ""⟩,
        ⟨.duty, "person electing deferral", "renew bond or letter of credit every five years", ["deferred property is personal property"], [], "every 5 years", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s118_310 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.duty, "foreign executor, administrator or trustee", "pay tax to Department of Revenue on or before transfer", ["assigns or transfers in-state stock or obligations"], [], "on or before transfer", "", "", [], ""⟩,
        ⟨.effect, "assignment or transfer of stock or obligations", "not valid unless tax is paid", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s118_350 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.power, "Department of Revenue", "compromise estate tax and determine liability", ["liability doubtful or value uncertain"], [], "", "", "", [], ""⟩,
        ⟨.effect, "tax payment agreed upon", "discharges estate property lien", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.procedure, "party in real property action", "serve pleadings on Department of Revenue", ["estate tax might be payable"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "court", "suspend proceedings until department opportunity to appear", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Revenue", "appear and present state estate tax claims", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Attorney General", "represent state and department in proceedings", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Revenue", "compromise and compound real property tax", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Department of Revenue", "enter settlement of record in court register", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "tax payment agreed upon", "discharges estate tax lien against property", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "determine tax due upon real property passing", ["compromise not effected"], [], "", "", "", [], ""⟩,
        ⟨.effect, "judgment of court", "conclusive as to taxes due; discharges lien", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s118_410 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.power, "Oregon Tax Court", "sole jurisdiction over ORS 118.005-118.540 matters", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s118_510 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.appropriation, "net revenue from estate taxes", "credited to General Fund", [], ["deduction of refunds"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s118_525 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.prohibition, "Department of Revenue and employees", "divulge particulars in return or data", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "person acquiring information", "divulge information for unauthorized purpose", [], ["executors, beneficiaries, or authorized representatives"], "", "", "", [], ""⟩,
        ⟨.prohibition, "court or judicial officer", "issue subpoena compelling disclosure of return", [], ["estate taxes adjudicated by Tax Court"], "", "", "", [], ""⟩,
        ⟨.exemption, "Department of Revenue", "publish non-identifying statistics", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [], true⟩,
    ⟨⟨x28, "2/a", some 2⟩, [⟨.definition, "officer, employee or person", "includes authorized representative or former employee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/b", some 3⟩, [⟨.definition, "particulars", "includes taxpayer identifying information and refund amount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 4⟩, [⟨.power, "Department of Revenue", "permit tax officials to inspect return", ["for tax purposes only", "confidentiality met"], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Revenue", "disclose particulars to executor or beneficiary", ["material interest will be affected"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "4", some 5⟩, [⟨.power, "Department of Revenue", "disclose taxpayer particulars", [], [], "", "", "collection activities, processing, or mailing", [], ""⟩], true⟩,
    ⟨⟨x28, "5", some 6⟩, [⟨.power, "Department of Revenue", "disclose information to specified state agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "6", some 7⟩, [⟨.duty, "Department of Revenue", "advise incoming employee of confidentiality rules", [], [], "prior to beginning employment", "", "", [], ""⟩,
        ⟨.duty, "employee or recipient", "execute confidentiality certificate for department", [], [], "prior to beginning employment", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s118_535 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.power, "Department of Revenue", "cause appraisal by fee appraiser", ["needed appraisal not made by executor"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.appropriation, "appraisal cost and appraiser fee", "paid from collected estate taxes", [], [], "before net revenue credited to Fund", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s118_540 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.power, "Department of Revenue", "negotiate and agree with other state", ["conflicting decedent domicile or tax claims"], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Revenue", "enter binding arbitration or compromise agreement", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s118_990 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.penalty, "person possessing estate record", "misdemeanor", ["fails to exhibit upon department request"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.penalty, "person making false statement", "guilty of false swearing", ["willful false statement under ORS 118.160"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 2⟩, [⟨.penalty, "violator of ORS 118.525", "Class C felony", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "state officer or employee violator", "dismissal and five-year public office ban", [], [], "", "5 years", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def all : List Coverage := [c_s118_005, c_s118_007, c_s118_010, c_s118_013, c_s118_016, c_s118_100, c_s118_120, c_s118_140, c_s118_145, c_s118_152, c_s118_160, c_s118_165, c_s118_171, c_s118_210, c_s118_225, c_s118_227, c_s118_230, c_s118_250, c_s118_260, c_s118_265, c_s118_270, c_s118_280, c_s118_290, c_s118_300, c_s118_310, c_s118_350, c_s118_410, c_s118_510, c_s118_525, c_s118_535, c_s118_540, c_s118_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s118_005, c_s118_007, c_s118_010, c_s118_013, c_s118_016, c_s118_100, c_s118_120, c_s118_140, c_s118_145, c_s118_152, c_s118_160, c_s118_165, c_s118_171, c_s118_210, c_s118_225, c_s118_227, c_s118_230, c_s118_250, c_s118_260, c_s118_265, c_s118_270, c_s118_280, c_s118_290, c_s118_300, c_s118_310, c_s118_350, c_s118_410, c_s118_510, c_s118_525, c_s118_535, c_s118_540, c_s118_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T118.N0
