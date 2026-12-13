import UsLaw.Kernel.Norm
import States.OR.Code.T316.S1

namespace States.OR.Rules.Code.T316.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T316.«s316.690»
noncomputable abbrev x1 : Sec := States.OR.Code.T316.«s316.693»
noncomputable abbrev x2 : Sec := States.OR.Code.T316.«s316.695»
noncomputable abbrev x3 : Sec := States.OR.Code.T316.«s316.697»
noncomputable abbrev x4 : Sec := States.OR.Code.T316.«s316.698»
noncomputable abbrev x5 : Sec := States.OR.Code.T316.«s316.699»
noncomputable abbrev x6 : Sec := States.OR.Code.T316.«s316.707»
noncomputable abbrev x7 : Sec := States.OR.Code.T316.«s316.716»
noncomputable abbrev x8 : Sec := States.OR.Code.T316.«s316.737»
noncomputable abbrev x9 : Sec := States.OR.Code.T316.«s316.738»
noncomputable abbrev x10 : Sec := States.OR.Code.T316.«s316.739»
noncomputable abbrev x11 : Sec := States.OR.Code.T316.«s316.744»
noncomputable abbrev x12 : Sec := States.OR.Code.T316.«s316.747»
noncomputable abbrev x13 : Sec := States.OR.Code.T316.«s316.749»
noncomputable abbrev x14 : Sec := States.OR.Code.T316.«s316.752»
noncomputable abbrev x15 : Sec := States.OR.Code.T316.«s316.758»
noncomputable abbrev x16 : Sec := States.OR.Code.T316.«s316.765»
noncomputable abbrev x17 : Sec := States.OR.Code.T316.«s316.771»
noncomputable abbrev x18 : Sec := States.OR.Code.T316.«s316.777»
noncomputable abbrev x19 : Sec := States.OR.Code.T316.«s316.778»
noncomputable abbrev x20 : Sec := States.OR.Code.T316.«s316.783»
noncomputable abbrev x21 : Sec := States.OR.Code.T316.«s316.785»
noncomputable abbrev x22 : Sec := States.OR.Code.T316.«s316.787»
noncomputable abbrev x23 : Sec := States.OR.Code.T316.«s316.792»
noncomputable abbrev x24 : Sec := States.OR.Code.T316.«s316.795»
noncomputable abbrev x25 : Sec := States.OR.Code.T316.«s316.796»
noncomputable abbrev x26 : Sec := States.OR.Code.T316.«s316.797»
noncomputable abbrev x27 : Sec := States.OR.Code.T316.«s316.798»
noncomputable abbrev x28 : Sec := States.OR.Code.T316.«s316.800»
noncomputable abbrev x29 : Sec := States.OR.Code.T316.«s316.801»
noncomputable abbrev x30 : Sec := States.OR.Code.T316.«s316.803»
noncomputable abbrev x31 : Sec := States.OR.Code.T316.«s316.807»
noncomputable abbrev x32 : Sec := States.OR.Code.T316.«s316.808»
noncomputable abbrev x33 : Sec := States.OR.Code.T316.«s316.811»
noncomputable abbrev x34 : Sec := States.OR.Code.T316.«s316.812»
noncomputable abbrev x35 : Sec := States.OR.Code.T316.«s316.818»
noncomputable abbrev x36 : Sec := States.OR.Code.T316.«s316.821»
noncomputable abbrev x37 : Sec := States.OR.Code.T316.«s316.824»
noncomputable abbrev x38 : Sec := States.OR.Code.T316.«s316.832»
noncomputable abbrev x39 : Sec := States.OR.Code.T316.«s316.836»
noncomputable abbrev x40 : Sec := States.OR.Code.T316.«s316.837»
noncomputable abbrev x41 : Sec := States.OR.Code.T316.«s316.838»
noncomputable abbrev x42 : Sec := States.OR.Code.T316.«s316.844»
noncomputable abbrev x43 : Sec := States.OR.Code.T316.«s316.845»
noncomputable abbrev x44 : Sec := States.OR.Code.T316.«s316.846»
noncomputable abbrev x45 : Sec := States.OR.Code.T316.«s316.847»
noncomputable abbrev x46 : Sec := States.OR.Code.T316.«s316.848»
noncomputable abbrev x47 : Sec := States.OR.Code.T316.«s316.850»
noncomputable abbrev x48 : Sec := States.OR.Code.T316.«s316.853»
noncomputable abbrev x49 : Sec := States.OR.Code.T316.«s316.856»
noncomputable abbrev x50 : Sec := States.OR.Code.T316.«s316.859»
noncomputable abbrev x51 : Sec := States.OR.Code.T316.«s316.861»
noncomputable abbrev x52 : Sec := States.OR.Code.T316.«s316.866»
noncomputable abbrev x53 : Sec := States.OR.Code.T316.«s316.867»
noncomputable abbrev x54 : Sec := States.OR.Code.T316.«s316.970»
noncomputable abbrev x55 : Sec := States.OR.Code.T316.«s316.992»

noncomputable def c_s316_690 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.effect, "taxpayer", "subtract foreign income taxes from taxable income", ["claimed federal credit or non-itemizer"], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [], true⟩,
    ⟨⟨x0, "2/a", some 2⟩, [⟨.effect, "taxpayer", "foreign and federal tax deductions capped at $3,000", [], ["paragraph (b)"], "", "$3,000", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b", some 3⟩, [⟨.effect, "spouses filing separately", "foreign and federal tax deductions capped at $1,500", [], [], "", "$1,500", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s316_693 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1/a", some 1⟩, [⟨.duty, "taxpayer", "subtract uncompensated medical care payments", ["individual meets age requirement"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/a/A", some 2⟩, [⟨.effect, "maximum subtraction", "$3,600 for joint return", ["both spouses meet age requirement"], [], "", "max $1,800 per spouse", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/a/B", some 3⟩, [⟨.effect, "maximum subtraction", "medical care subtraction max $1,800", ["only one spouse meets age"], [], "", "max $1,800 for that spouse", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/a/C", some 4⟩, [⟨.effect, "maximum subtraction", "medical care subtraction max $1,800", ["individual meets age requirement"], [], "", "max $1,800 per individual", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 5⟩, [⟨.prohibition, "taxpayer", "include previously deducted amounts in subtraction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 6⟩, [], true⟩,
    ⟨⟨x1, "2/a", some 7⟩, [⟨.effect, "age requirement", "attain 62 years of age", [], [], "tax years 2013-2014", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 8⟩, [⟨.effect, "age requirement", "attain 63 years of age", [], [], "tax years 2014-2016", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/c", some 9⟩, [⟨.effect, "age requirement", "attain 64 years of age", [], [], "tax years 2016-2018", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/d", some 10⟩, [⟨.effect, "age requirement", "attain 65 years of age", [], [], "tax years 2018-2020", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/e", some 11⟩, [⟨.effect, "age requirement", "attain 66 years of age", [], [], "tax years on/after Jan 1, 2020", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 12⟩, [], true⟩,
    ⟨⟨x1, "3/a", some 13⟩, [⟨.effect, "maximum subtraction", "$1,400 per individual", ["taxpayer meets specified AGI brackets"], [], "", "max $1,400", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/b", some 14⟩, [⟨.effect, "maximum subtraction", "maximum subtraction $1,000 per individual", ["taxpayer meets specified higher AGI brackets"], [], "", "max $1,000", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 15⟩, [], true⟩,
    ⟨⟨x1, "4/a", some 16⟩, [⟨.prohibition, "taxpayer", "claim subtraction", ["AGI exceeds $200,000", "joint, surviving spouse, head household"], [], "", "exceeds $200,000", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/b", some 17⟩, [⟨.prohibition, "taxpayer", "claim subtraction", ["AGI exceeds $100,000", "single or married separate"], [], "", "exceeds $100,000", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s316_695 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.duty, "taxpayer", "add deducted IRC section 63(d) itemized deductions", ["taxpayer deducted itemized deductions federally"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.duty, "taxpayer", "add deducted IRC section 63(c) standard deduction", ["taxpayer deducted federal standard deduction"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c/A", some 4⟩, [⟨.duty, "taxpayer", "subtract larger of itemized or standard deduction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c/B", some 7⟩, [], true⟩,
    ⟨⟨x2, "1/c/B/i", some 8⟩, [⟨.effect, "basic standard deduction", "$3,280", [], [], "", "$3,280", "joint return or surviving spouse", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c/B/ii", some 9⟩, [⟨.effect, "basic standard deduction", "basic standard deduction $1,640", [], [], "", "$1,640", "unmarried non-surviving spouse individual", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c/B/iii", some 10⟩, [⟨.effect, "basic standard deduction", "basic standard deduction $1,640", [], [], "", "$1,640", "married filing separately", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c/B/iv", some 11⟩, [⟨.effect, "basic standard deduction", "basic standard deduction $2,640", [], [], "", "$2,640", "head of household", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c/C/i", some 13⟩, [⟨.duty, "Department of Revenue", "annually recompute basic standard deduction by formula", [], [], "annually on/after Jan 1, 2003", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c/C/ii", some 14⟩, [⟨.procedure, "Department of Revenue", "round increase to next lower multiple of $5", ["change is not multiple of $5"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c/C/iii", some 15⟩, [⟨.definition, "U.S. City Average Consumer Price Index", "CPI for All Urban Consumers from BLS", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c/D", some 16⟩, [⟨.definition, "additional standard deduction", "sum of additional amounts under subsection (7)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c/E", some 17⟩, [⟨.definition, "surviving spouse and head of household", "meanings in IRC section 2", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c/F", some 18⟩, [], true⟩,
    ⟨⟨x2, "1/c/F/i", some 19⟩, [⟨.effect, "standard deduction", "zero", [], [], "", "", "spouse filing separately where other itemizes", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c/F/ii", some 20⟩, [⟨.effect, "standard deduction", "zero", [], [], "", "", "nonresident noncitizen", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c/F/iii", some 21⟩, [⟨.effect, "standard deduction", "zero", [], [], "", "", "return under 12 months from accounting change", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c/F/iv", some 22⟩, [⟨.effect, "standard deduction", "zero", [], [], "", "", "estate or trust", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c/F/v", some 23⟩, [⟨.effect, "standard deduction", "zero", [], [], "", "", "common trust fund", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c/F/vi", some 24⟩, [⟨.effect, "standard deduction", "zero", [], [], "", "", "partnership", [], ""⟩], true⟩,
    ⟨⟨x2, "1/d", some 25⟩, [⟨.definition, "taxpayer's itemized deductions", "IRC section 63(d) deductions minus Oregon income tax", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a", some 27⟩, [⟨.duty, "taxpayer", "subtract qualifying retirement plan distribution portion", ["contributions taxed by Oregon not federally"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/b", some 28⟩, [⟨.prohibition, "taxpayer", "add or subtract earnings on excess contributions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/a", some 30⟩, [⟨.duty, "taxpayer", "add federal income taxes over limit minus refund", [], ["subsection (4)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b", some 31⟩, [], true⟩,
    ⟨⟨x2, "3/b/A", some 32⟩, [⟨.effect, "federal tax subtraction limit", "$5,500", ["AGI under $125,000, or $250,000 joint"], [], "", "$5,500", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b/B", some 33⟩, [⟨.effect, "federal tax subtraction limit", "limit $4,400", ["AGI $125,000–$130,000, or $250,000–$260,000 joint"], [], "", "$4,400", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b/C", some 34⟩, [⟨.effect, "federal tax subtraction limit", "limit $3,300", ["AGI $130,000–$135,000, or $260,000–$270,000 joint"], [], "", "$3,300", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b/D", some 35⟩, [⟨.effect, "federal tax subtraction limit", "limit $2,200", ["AGI $135,000–$140,000, or $270,000–$280,000 joint"], [], "", "$2,200", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b/E", some 36⟩, [⟨.effect, "federal tax subtraction limit", "limit $1,100", ["AGI $140,000–$145,000, or $280,000–$290,000 joint"], [], "", "$1,100", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/c", some 37⟩, [⟨.effect, "federal tax subtraction limit", "limit zero; no federal tax subtraction", ["AGI $145,000 or more, $290,000 joint"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/d", some 38⟩, [⟨.duty, "married person filing separately", "add federal tax over 50 percent limit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/e", some 39⟩, [⟨.effect, "joint return limits", "apply to head of household or surviving spouse", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/f/A", some 41⟩, [⟨.duty, "Department of Revenue", "adjust federal income tax thresholds for inflation", [], [], "annually on/after Jan 1, 2008", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/f/B", some 42⟩, [⟨.effect, "cost-of-living adjustment", "percentage change in CPI compared to base period", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/f/C", some 43⟩, [⟨.definition, "U.S. City Average Consumer Price Index", "CPI for All Urban Consumers from BLS", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/f/D", some 44⟩, [⟨.procedure, "Department of Revenue", "round adjustment to next lower multiple of $50", ["adjustment not multiple of $50"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/f/E", some 45⟩, [⟨.effect, "threshold adjustment", "applies to all tax years beginning in calendar year", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/a", some 47⟩, [⟨.duty, "full-year nonresident individual", "add proportional excess federal income taxes to taxable income", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/b", some 48⟩, [⟨.power, "Department of Revenue", "determine separate return nonresident computation method by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 49⟩, [⟨.exemption, "married individuals living apart", "subsections (3)(d) and (4)(b) do not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/a", some 51⟩, [⟨.duty, "shareholder of S corporation", "adjust S corporation income or loss for Oregon", [], [], "tax years 1981 through 1982", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/b", some 52⟩, [⟨.duty, "shareholder of S corporation", "adjust S corporation items for Oregon", [], [], "tax years beginning on/after Jan 1, 1983", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/c", some 53⟩, [⟨.effect, "tax years referred to", "are those of the S corporation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/d", some 56⟩, [⟨.definition, "S corporation", "electing small business corporation", [], [], "", "", "paragraph (a)", [], ""⟩], true⟩,
    ⟨⟨x2, "7/a", some 58⟩, [], true⟩,
    ⟨⟨x2, "7/a/A", some 59⟩, [⟨.right, "taxpayer", "additional standard deduction of $1,000", ["taxpayer age 65 before tax year close"], [], "", "$1,000", "", [], ""⟩], true⟩,
    ⟨⟨x2, "7/a/B", some 60⟩, [⟨.right, "taxpayer", "additional standard deduction of $1,000 for spouse", ["spouse age 65", "federal exemption allowable"], [], "", "$1,000", "", [], ""⟩], true⟩,
    ⟨⟨x2, "7/b", some 61⟩, [], true⟩,
    ⟨⟨x2, "7/b/A", some 62⟩, [⟨.right, "taxpayer", "additional standard deduction of $1,000", ["taxpayer blind at tax year close"], [], "", "$1,000", "", [], ""⟩], true⟩,
    ⟨⟨x2, "7/b/B", some 63⟩, [⟨.right, "taxpayer", "additional standard deduction of $1,000 for spouse", ["spouse blind", "federal exemption allowable"], [], "", "$1,000", "", [], ""⟩], true⟩,
    ⟨⟨x2, "7/c", some 64⟩, [⟨.effect, "additional standard deduction amounts", "substitute $1,200 for $1,000", ["unmarried and not surviving spouse"], [], "", "$1,200", "", [], ""⟩], true⟩,
    ⟨⟨x2, "7/d", some 67⟩, [⟨.definition, "blind", "central acuity <= 20/200 or field <= 20 degrees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "8", some 68⟩, [], true⟩,
    ⟨⟨x2, "8/a", some 69⟩, [⟨.effect, "dependent basic standard deduction", "lesser of IRC section 63(c)(5) amount or (8)(b)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "8/b", some 70⟩, [⟨.effect, "dependent basic standard deduction", "lesser of subsection (1)(c)(B) amount or (8)(a)", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 7, some 8, some 9, some 10, some 11, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 27, some 28, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 41, some 42, some 43, some 44, some 45, some 47, some 48, some 49, some 51, some 52, some 53, some 56, some 58, some 59, some 60, some 61, some 62, some 63, some 64, some 67, some 68, some 69, some 70]⟩

noncomputable def c_s316_697 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.duty, "taxpayer", "add or subtract share of fiduciary adjustment", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s316_698 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.duty, "taxpayer", "subtract qualifying film production labor rebate from federal income", ["rebate included in federal taxable income"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s316_699 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [⟨.duty, "taxpayer", "subtract amount contributed to savings network account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [⟨.duty, "taxpayer", "subtract amount contributed to ABLE account", ["contributed before beneficiary attains age 21"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 3⟩, [], true⟩,
    ⟨⟨x5, "2/a", some 4⟩, [⟨.effect, "subtraction limit", "lesser of $4,000 joint or $2,000 nonjoint", [], [], "", "$4,000 joint; $2,000 other", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/b", some 5⟩, [⟨.effect, "subtraction limit", "lesser of year-end account balance or limit", ["amount carried forward under subsection (4)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/a", some 7⟩, [⟨.duty, "Department of Revenue", "annually adjust maximum subtraction by CPI formula", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/b", some 8⟩, [⟨.definition, "U.S. City Average Consumer Price Index", "CPI for All Urban Consumers from BLS", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 9⟩, [⟨.right, "taxpayer", "carry forward unused contributions for four tax years", [], [], "four succeeding tax years", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 10⟩, [⟨.permission, "taxpayer", "subtract contribution from preceding tax year", [], [], "before return filed or 4th month 15th", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6", some 11⟩, [⟨.prohibition, "taxpayer", "claim subtraction for IDA rollover amounts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s316_707 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "taxpayer", "add or subtract depreciation difference under IRC 168", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.effect, "IRC 168 depreciation modifications", "apply only to depreciation computation differences", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.duty, "taxpayer", "add amount deducted under IRC section 179", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "taxpayer", "depreciate asset under chapter as otherwise provided", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [⟨.duty, "shareholder of S corporation", "adjust S corporation income pursuant to section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 4⟩, [⟨.exemption, "taxpayer", "section does not apply to post-1984 property", [], [], "tax years beginning on/after Jan 1, 1985", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s316_716 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [⟨.duty, "taxpayer", "adjust taxable income for depreciation/expense basis difference", [], [], "on asset disposition on/after Jan 1, 1983", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [⟨.duty, "taxpayer", "adjust taxable income for basis difference from credit", [], [], "on asset disposition on/after Jan 1, 1983", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/c", some 3⟩, [⟨.duty, "taxpayer", "adjust taxable income for gain deferral basis difference", [], [], "on asset disposition on/after Jan 1, 1983", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/d", some 4⟩, [⟨.duty, "taxpayer", "adjust taxable income for acquisition basis difference", [], [], "on asset disposition on/after Jan 1, 1983", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/e", some 5⟩, [⟨.duty, "taxpayer", "adjust taxable income for other basis differences", [], [], "on asset disposition on/after Jan 1, 1983", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 6⟩, [⟨.duty, "taxpayer", "add or subtract amount to reflect basis differences", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 7⟩, [⟨.right, "taxpayer", "claim deduction disallowed federally due to credit", ["federal credit requires reduction", "disallowed in Oregon"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s316_737 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.duty, "taxpayer", "add specially taxed deduction back into taxable income", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "taxpayer", "treat added amount as capital gain if federally treated", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s316_738 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.effect, "federal taxable income", "add difference between basis and lesser value", ["gain deferred under IRC 1031/1033", "acquired property out-of-state", "federal gain recognized"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [⟨.effect, "lesser value", "lesser of fair market value at completion or disposition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b/A", some 3⟩, [], true⟩,
    ⟨⟨x9, "1/b/B", some 4⟩, [], true⟩,
    ⟨⟨x9, "2", some 5⟩, [⟨.effect, "federal taxable income", "subtract difference instead of adding", ["basis larger than either value"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 6⟩, [⟨.power, "Department of Revenue", "require annual report on out-of-state acquired property", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Revenue", "adopt reporting requirement rules", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s316_739 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.effect, "federal taxable income", "add IRC 108 deduction difference", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.effect, "federal taxable income", "add IRC 168(k) deduction difference", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.effect, "federal taxable income", "add IRC 179 deduction difference", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 3⟩, [⟨.permission, "taxpayer", "subtract added amounts from federal taxable income", [], [], "tax year deductible under 2008 IRC", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s316_744 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.exemption, "cash payment for energy conservation", "exempt from chapter taxes", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s316_747 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.effect, "federal taxable income", "add IRC 170 charitable contribution amount", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x12, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x12, "2", some 4⟩, [⟨.exemption, "taxpayer", "contributions not added to federal taxable income", ["written receipt lacks ORS 128.763 disclosure"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/a", some 5⟩, [], true⟩,
    ⟨⟨x12, "2/b", some 6⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s316_749 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.effect, "federal taxable income", "subtract dividend from domestic international sales corporation", ["received on/after Jan 1, 2013", "DISC formed on/before Jan 1, 2014", "subject to ORS 317.283(2)(a)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.definition, "domestic international sales corporation", "DISC defined in IRC section 992", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s316_752 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [], true⟩,
    ⟨⟨x14, "1", some 0⟩, [], true⟩,
    ⟨⟨x14, "1/a", some 1⟩, [⟨.definition, "severe disability", "person lost use of lower extremities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/b", some 2⟩, [⟨.definition, "severe disability", "person lost use of both hands", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/c", some 3⟩, [⟨.definition, "severe disability", "person disabled under IRC 72(m)(7)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/d", some 4⟩, [⟨.definition, "severe disability", "person with limiting condition needing equipment/help", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 5⟩, [⟨.definition, "orthopedic or medical equipment", "includes wheelchairs, braces, prostheses, special crutches", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 6⟩, [⟨.definition, "outside help", "includes unrelated individuals employed for assistance", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s316_758 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.right, "taxpayer", "additional personal exemption credit", ["severe disability at tax year close", "federal AGI does not exceed $100,000"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x15, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x15, "2", some 3⟩, [⟨.effect, "additional personal exemption credit", "equal to personal exemption credit amount", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s316_765 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.right, "spouse of taxpayer", "additional personal exemption credit", ["separate return", "spouse severely disabled", "no gross income", "not dependent"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x16, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x16, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x16, "2", some 4⟩, [⟨.right, "each spouse", "additional credit on joint return", ["joint return", "spouse has severe disability"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 5⟩, [⟨.procedure, "determination of severe disability", "determined at close of tax year", [], ["spouse dies during tax year"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s316_771 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.permission, "qualifying person", "claim credit on income tax return", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "qualifying person", "substantiate claim by licensed physician letter", [], ["waived under ORS 315.063"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s316_777 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.exemption, "income from Indian country", "exempt from chapter tax", ["enrolled tribal member residing in Indian country"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.duty, "taxpayer", "attach proof of enrolled status to return", [], ["waived under ORS 315.063"], "", "", "", [], ""⟩,
        ⟨.power, "Department of Revenue", "require additional proofs of enrolled status", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s316_778 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.exemption, "business firm certified facility income", "exempt from chapter tax", ["firm receives annual certification under ORS 285C.506"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.effect, "resident exempt income", "formula: federal taxable income * firm AGI ratio * facility income ratio", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x19, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x19, "3", some 4⟩, [⟨.effect, "nonresident or part-year exempt income", "formula: OR-sourced federal taxable income * firm AGI ratio * facility income ratio", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/a", some 5⟩, [], true⟩,
    ⟨⟨x19, "3/b", some 6⟩, [], true⟩,
    ⟨⟨x19, "4", some 7⟩, [⟨.power, "Department of Revenue", "prescribe method for firm facility income determination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "5/a", some 9⟩, [⟨.duty, "partnership or S corporation", "report computation information to firm owners", [], [], "within 30 days of certification", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "5/b", some 10⟩, [⟨.power, "Department of Revenue", "permit extensions of time for reporting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6", some 11⟩, [], false⟩,
    ⟨⟨x19, "6/a", some 12⟩, [⟨.definition, "business firm", "business firm defined in ORS 285C.500", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6/b", some 13⟩, [⟨.definition, "certified facility", "facility certified under ORS 285C.506", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s316_783 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.exemption, "condemnation awards for tribal lands", "exempt from chapter tax", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s316_785 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.exemption, "Indian fishing rights income", "exempt from chapter tax", ["IRC 7873 bars like federal tax"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s316_787 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.effect, "Civil Liberties Act payments", "treated as damages for human suffering", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "Civil Liberties Act payments", "exempt from chapter taxes", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s316_792 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], true⟩,
    ⟨⟨x23, "1/a", some 1⟩, [⟨.definition, "Armed Forces of the United States", "regular, reserve components and other uniformed services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b", some 2⟩, [⟨.definition, "military pay", "pay for duty/training excluding retirement or pension", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/c", some 3⟩, [⟨.definition, "reserve component duty", "reserve components duty not federal active duty", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/d", some 4⟩, [⟨.definition, "reserve components", "National Guard and reserve departments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/e", some 5⟩, [⟨.definition, "uniformed services", "NOAA and Public Health Service commissioned corps", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 6⟩, [], true⟩,
    ⟨⟨x23, "2/a", some 7⟩, [⟨.effect, "federal taxable income", "subtract military pay for initial/discharge out-of-state service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/b", some 8⟩, [⟨.effect, "federal taxable income", "subtract military pay for Persian Gulf service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/c", some 9⟩, [⟨.effect, "federal taxable income", "subtract military pay for reserve overnight service", ["overnight service at least 21 days"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/c/A", some 10⟩, [], true⟩,
    ⟨⟨x23, "2/c/B", some 11⟩, [], true⟩,
    ⟨⟨x23, "2/c/C", some 12⟩, [], true⟩,
    ⟨⟨x23, "2/d", some 13⟩, [⟨.effect, "federal taxable income", "subtract Oregon National Guard active service pay", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/e", some 14⟩, [⟨.effect, "federal taxable income", "subtract other military pay", [], [], "", "up to $6,000 per year", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 15⟩, [⟨.effect, "total military pay subtraction", "cannot exceed military pay in taxable income", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s316_795 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.exemption, "manufactured dwelling park payments", "exempt from chapter taxes", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s316_796 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [], true⟩,
    ⟨⟨x25, "1", some 0⟩, [⟨.definition, "account holder", "individual establishing first-time home buyer account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.definition, "allowable closing costs", "settlement disbursements for single family residence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 2⟩, [⟨.definition, "eligible costs", "down payment and allowable closing costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4", some 3⟩, [⟨.definition, "financial institution", "authorized bank, credit union or similar entity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "5", some 4⟩, [⟨.definition, "first-time home buyer", "resident not owning residence in three years", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "6", some 5⟩, [⟨.definition, "first-time home buyer savings account", "designated account to pay eligible costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "7", some 6⟩, [⟨.definition, "qualified beneficiary", "designated intended recipient of account funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "8", some 7⟩, [⟨.definition, "resident of this state", "resident defined in ORS 316.027", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "9", some 8⟩, [⟨.definition, "settlement statement", "real estate receipts and disbursements statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "10", some 9⟩, [⟨.definition, "single family residence", "principal residence intended for single family unit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "11", some 10⟩, [⟨.definition, "taxable income", "taxable income defined in ORS 316.022", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s316_797 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.permission, "individual", "create first-time home buyer savings account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.permission, "individual", "jointly own account with joint return filer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [], true⟩,
    ⟨⟨x26, "3/a", some 3⟩, [⟨.prohibition, "individual", "hold more than one account", [], [], "", "", "per calendar year", [], ""⟩], true⟩,
    ⟨⟨x26, "3/b", some 4⟩, [⟨.prohibition, "individual", "be qualified beneficiary of multiple accounts", [], [], "", "", "per calendar year", [], ""⟩], true⟩,
    ⟨⟨x26, "4", some 5⟩, [⟨.procedure, "contributions", "only cash contributed to account", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "other persons", "contribute funds to account", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "contribution amounts", "no limit on contributions or retention", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "5", some 6⟩, [⟨.prohibition, "account holder", "use account funds for administrative expenses", [], [], "", "", "", [], ""⟩,
        ⟨.power, "financial institution", "deduct service fee from account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "6", some 7⟩, [⟨.permission, "account holder", "transfer funds to new account", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s316_798 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.effect, "federal taxable income", "subtract contributed funds up to limit", [], [], "", "up to $5,000 or $10,000 joint", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.exemption, "account earnings", "exempt from taxation until withdrawn", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 2⟩, [⟨.permission, "account holder", "claim subtraction and exemption", ["opened before 2032", "within 10 years", "up to $50,000"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3/a", some 5⟩, [], true⟩,
    ⟨⟨x27, "3/b", some 6⟩, [], true⟩,
    ⟨⟨x27, "3/c", some 7⟩, [], true⟩,
    ⟨⟨x27, "4", some 8⟩, [⟨.exemption, "other contributors", "not entitled to subtraction or exemption", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s316_800 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [], true⟩,
    ⟨⟨x28, "1/a", some 1⟩, [⟨.effect, "subtraction and exemption limit", "$10,000 joint or $5,000 other", ["joint AGI under $149,000", "other under $104,000"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/b", some 2⟩, [⟨.effect, "subtraction and exemption limit", "$8,000 joint or $4,000 other", ["joint AGI $149,000-$158,000", "other $104,000-$111,000"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/c", some 3⟩, [⟨.effect, "subtraction and exemption limit", "$6,000 joint or $3,000 other", ["joint AGI $158,000-$167,000", "other $111,000-$117,000"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/d", some 4⟩, [⟨.effect, "subtraction and exemption limit", "$4,000 joint or $2,000 other", ["joint AGI $167,000-$176,000", "other $117,000-$123,000"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/e", some 5⟩, [⟨.effect, "subtraction and exemption limit", "$2,000 joint or $1,000 other", ["joint AGI $176,000-$187,000", "other $123,000-$131,000"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 6⟩, [⟨.effect, "subtraction and exemption limit", "$0; no subtraction or exemption", ["joint AGI $187,000 or more", "other $131,000 or more"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 7⟩, [⟨.power, "Department of Revenue", "adjust limits by rule using CPI", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "4", some 8⟩, [⟨.prohibition, "taxpayer", "carry forward unused contributed amounts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s316_801 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.effect, "federal taxable income", "add withdrawn account funds", ["used for non-eligible costs", "previously subtracted/exempted", "not redeposited"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x29, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x29, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x29, "2", some 4⟩, [⟨.effect, "federal taxable income", "add remaining account funds", ["unexpended by 10th year end", "previously subtracted/exempted"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 5⟩, [⟨.penalty, "Department of Revenue", "assess 5% penalty on withdrawn funds", ["withdrawn during 10-year period", "non-eligible purpose", "not redeposited"], [], "", "5%", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/a", some 6⟩, [], true⟩,
    ⟨⟨x29, "3/b", some 7⟩, [], true⟩,
    ⟨⟨x29, "4", some 8⟩, [⟨.exemption, "withdrawn funds", "penalty does not apply", ["taxpayer deceased, in bankruptcy, or incapacitated"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/a", some 9⟩, [], true⟩,
    ⟨⟨x29, "4/b", some 10⟩, [], true⟩,
    ⟨⟨x29, "4/c", some 11⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s316_803 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [], true⟩,
    ⟨⟨x30, "1/a", some 1⟩, [⟨.duty, "financial institution", "provide certificate stating account creation date", [], [], "by Jan 31; years before 2025", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/b", some 2⟩, [⟨.duty, "financial institution", "provide certificate stating account holder name", [], [], "by Jan 31; years before 2025", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/c", some 3⟩, [⟨.duty, "financial institution", "provide certificate stating contributed funds amount", [], [], "by Jan 31; years before 2025", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/d", some 4⟩, [⟨.duty, "financial institution", "provide certificate stating withdrawn funds amount", [], [], "by Jan 31; years before 2025", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/e", some 5⟩, [⟨.duty, "financial institution", "provide certificate stating other required information", [], [], "by Jan 31; years before 2025", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 6⟩, [], true⟩,
    ⟨⟨x30, "2/a", some 7⟩, [⟨.exemption, "financial institution", "not required to track withdrawn moneys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/b", some 8⟩, [⟨.exemption, "financial institution", "not required to allocate account funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/c", some 9⟩, [⟨.exemption, "financial institution", "not required to designate account type", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 10⟩, [⟨.permission, "account holder", "designate savings account and qualified beneficiary", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "account holder", "make designations to Department of Revenue", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Revenue", "provide indication of designations on return", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4", some 11⟩, [], true⟩,
    ⟨⟨x30, "4/a", some 12⟩, [⟨.exemption, "financial institution", "not liable for determining account requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4/b", some 13⟩, [⟨.exemption, "financial institution", "not liable for verifying eligible costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4/c", some 14⟩, [⟨.exemption, "financial institution", "not liable for reporting/remitting taxes/penalties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "5", some 15⟩, [⟨.duty, "financial institution", "distribute funds per contract terms", ["upon proof of holder death"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s316_807 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.duty, "taxpayer", "maintain described records and required records", ["claims subtraction or exemption"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [], true⟩,
    ⟨⟨x31, "2/a", some 2⟩, [⟨.duty, "taxpayer", "maintain and furnish account statements", ["upon request of department"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/b", some 3⟩, [⟨.duty, "taxpayer", "maintain and furnish information return", ["upon request of department"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/c", some 4⟩, [⟨.duty, "taxpayer", "maintain and furnish settlement statement copy", ["upon withdrawal", "request of department"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s316_808 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.power, "Department of Revenue", "adopt rules administering ORS 316.796-316.808", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Department of Revenue", "impose account obligations on financial institutions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [⟨.power, "Department of Revenue", "prepare and distribute informational materials", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s316_811 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [⟨.definition, "ORS 316.811 to 316.818 definitions", "construction travel expense terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1", some 0⟩, [⟨.definition, "construction job site", "specific location of construction project", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [⟨.definition, "construction project", "construction, alteration, repair, moving, demolition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 2⟩, [⟨.definition, "construction worker", "member of trade/union laboring on project", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4", some 3⟩, [], true⟩,
    ⟨⟨x33, "4/a", some 4⟩, [⟨.definition, "traveling expenses", "daily transport expenses not federally deductible", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4/b", some 5⟩, [⟨.definition, "traveling expenses", "daily travel expenses over 50 miles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "5", some 6⟩, [⟨.definition, "traveling expenses", "gas, oil, auto repairs; meals excluded", [], ["required overnight stay at job site"], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s316_812 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [⟨.effect, "federal taxable income", "subtract travel expenses for first year", [], [], "", "first year continuous employment", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s316_818 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [⟨.duty, "taxpayer", "substantiate modification by Department rules", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Revenue", "waive substantiation requirement", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s316_821 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [⟨.duty, "taxpayer", "make same state election to deduct", ["elects federal sales tax deduction"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 1⟩, [⟨.duty, "taxpayer", "add deducted sales tax to taxable income", ["elects federal sales tax deduction"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s316_824 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [⟨.definition, "ORS 316.824 and 316.832 definitions", "logger travel expense terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1", some 0⟩, [⟨.definition, "forest products", "merchantable form cut from fallen tree", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 1⟩, [⟨.definition, "logger", "faller or bucker furnishing equipment per-unit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3", some 2⟩, [⟨.definition, "logging operation site", "specific location of commercial timber harvesting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "4", some 3⟩, [], true⟩,
    ⟨⟨x37, "4/a", some 4⟩, [⟨.definition, "traveling expenses", "daily transport expenses not federally deductible", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "4/b", some 5⟩, [⟨.definition, "traveling expenses", "logger daily travel over 50 miles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "5", some 6⟩, [⟨.definition, "traveling expenses", "gas, oil, repairs; excludes meals, lodging", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s316_832 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [⟨.effect, "federal taxable income", "subtract traveling expenses incurred by logger", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [⟨.duty, "taxpayer", "substantiate modification by Department rules", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Revenue", "waive substantiation requirement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s316_836 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "", none⟩, [⟨.duty, "taxpayer", "add IRC 199 deduction to income", ["allowed IRC 199 federal deduction"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s316_837 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "", none⟩, [⟨.duty, "taxpayer", "add IRC 139A exclusion to income", ["allowed IRC 139A federal exclusion"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s316_838 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "1", some 0⟩, [⟨.definition, "art object", "painting, sculpture, photo, craft, sound, film", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2", some 1⟩, [⟨.effect, "federal taxable income", "subtract charitable contribution of art object", ["creator contributes un-transferred art object"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "3", some 2⟩, [⟨.effect, "subtraction amount", "formula per IRC 170(e) calculation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "4", some 3⟩, [⟨.prohibition, "taxpayer-creator", "take subtraction without appraisal report", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s316_844 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "1", some 0⟩, [⟨.effect, "federal taxable income", "add difference in farm/forestland valuation gain/loss", ["property valued under ORS 118.155"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2", some 1⟩, [⟨.effect, "ORS 316.844", "applies to decedent dying before 1987", [], [], "before January 1, 1987", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s316_845 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "", none⟩, [⟨.exemption, "ORS 316.844", "does not apply if carryover basis", ["IRC 1014 basis for post-1976 decedent"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s316_846 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "1", some 0⟩, [⟨.effect, "federal taxable income", "subtract scholarship amounts used for housing", ["recipient attending higher education institution"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "2", some 1⟩, [], true⟩,
    ⟨⟨x44, "2/a", some 2⟩, [⟨.prohibition, "taxpayer", "take subtraction if excluded federally", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "2/b", some 3⟩, [⟨.prohibition, "taxpayer", "take subtraction if deducted federally", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s316_847 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "1", some 0⟩, [⟨.effect, "federal taxable income", "subtract national service educational award amounts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "2", some 1⟩, [], true⟩,
    ⟨⟨x45, "2/a", some 2⟩, [⟨.prohibition, "taxpayer", "take subtraction if excluded federally", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "2/b", some 3⟩, [⟨.prohibition, "taxpayer", "take subtraction if deducted federally", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s316_848 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "1", some 0⟩, [⟨.effect, "federal taxable income", "subtract deposits to individual development account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2", some 1⟩, [⟨.exemption, "matching deposits and interest", "exempt from taxation until withdrawn", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "3", some 2⟩, [⟨.exemption, "withdrawn moneys", "exempt from taxation if approved purpose", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "non-approved withdrawal", "taxable under this chapter", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s316_850 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "1", some 0⟩, [⟨.effect, "federal taxable income", "subtract Oregon personal casualty loss", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "2", some 1⟩, [], true⟩,
    ⟨⟨x47, "2/a", some 2⟩, [⟨.effect, "casualty loss subtraction", "allowed if state of emergency declared", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "2/b", some 3⟩, [⟨.effect, "casualty loss subtraction", "allowed if Emergency Conflagration Act invoked", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "3", some 4⟩, [], true⟩,
    ⟨⟨x47, "3/a", some 5⟩, [⟨.prohibition, "taxpayer", "take casualty loss subtraction for theft", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "3/b", some 6⟩, [⟨.prohibition, "taxpayer", "take casualty loss subtraction if deducted", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s316_853 : Coverage :=
  ⟨x48, [
    ⟨⟨x48, "", none⟩, [⟨.duty, "taxpayer", "add IRC 965(c)(1) deduction to income", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s316_856 : Coverage :=
  ⟨x49, [
    ⟨⟨x49, "1", some 0⟩, [], true⟩,
    ⟨⟨x49, "1/a", some 1⟩, [⟨.definition, "invest", "exchange cash for equity, debt, management", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "1/b", some 2⟩, [⟨.definition, "material participation", "meaning given in IRC 469", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "1/c", some 3⟩, [⟨.definition, "severance pay", "funds paid upon termination of employment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "1/d", some 4⟩, [⟨.definition, "small business", "meaning given in ORS 183.310", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "2", some 5⟩, [], true⟩,
    ⟨⟨x49, "2/a", some 6⟩, [⟨.effect, "federal taxable income", "subtract severance pay invested in business", ["invested before return due date"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "2/b", some 7⟩, [⟨.effect, "federal taxable income", "subtract severance pay invested in business", ["invested 24 months post-termination"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "2/c", some 8⟩, [⟨.effect, "federal taxable income", "subtract severance pay invested in business", ["taxpayer materially participates"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "2/d", some 9⟩, [⟨.effect, "federal taxable income", "subtract severance pay invested in business", ["subtraction not previously claimed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "2/e", some 10⟩, [⟨.effect, "federal taxable income", "subtract severance pay invested in business", ["not employer paying severance"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "3", some 11⟩, [], true⟩,
    ⟨⟨x49, "3/a", some 12⟩, [⟨.effect, "maximum subtraction", "lesser of invested principal minimum balance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "3/b", some 13⟩, [⟨.effect, "maximum subtraction", "lesser of $500,000", [], [], "", "$500,000", "", [], ""⟩], true⟩,
    ⟨⟨x49, "4", some 14⟩, [⟨.duty, "Department of Revenue", "disallow subtraction; collect taxes due", ["taxpayer not in compliance"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "5", some 15⟩, [⟨.power, "Department of Revenue", "adopt rules for administering section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s316_859 : Coverage :=
  ⟨x50, [
    ⟨⟨x50, "", none⟩, [⟨.duty, "taxpayer", "add IRC 199A(a) deduction to income", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s316_861 : Coverage :=
  ⟨x51, [
    ⟨⟨x51, "", none⟩, [⟨.duty, "taxpayer", "add illegal lottery ticket purchase price", ["deducted for federal tax purposes"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s316_866 : Coverage :=
  ⟨x52, [
    ⟨⟨x52, "1", some 0⟩, [⟨.effect, "federal taxable income", "subtract wildfire civil action judgment/settlement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "2", some 1⟩, [], true⟩,
    ⟨⟨x52, "2/a", some 2⟩, [⟨.effect, "wildfire subtraction", "allowed if state of emergency declared", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "2/b", some 3⟩, [⟨.effect, "wildfire subtraction", "allowed if Emergency Conflagration Act invoked", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "2/c", some 4⟩, [⟨.effect, "wildfire subtraction", "allowed if federally declared disaster", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "3", some 5⟩, [], true⟩,
    ⟨⟨x52, "3/a", some 6⟩, [⟨.prohibition, "taxpayer", "take wildfire subtraction if deducted/credited federally", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "3/b", some 7⟩, [⟨.effect, "wildfire subtraction", "allowed only to extent damages uncompensated", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s316_867 : Coverage :=
  ⟨x53, [
    ⟨⟨x53, "1", some 0⟩, [], true⟩,
    ⟨⟨x53, "1/a", some 1⟩, [⟨.definition, "wildfire", "wildfire under emergency, conflagration, or disaster", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "1/a/A", some 2⟩, [], true⟩,
    ⟨⟨x53, "1/a/B", some 3⟩, [], true⟩,
    ⟨⟨x53, "1/a/C", some 4⟩, [], true⟩,
    ⟨⟨x53, "1/b", some 5⟩, [⟨.definition, "wildfire-related litigation", "litigation seeking compensation for wildfire damages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "2", some 6⟩, [⟨.effect, "federal taxable income", "subtract pre-2018 deductible legal fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "2/a", some 7⟩, [], true⟩,
    ⟨⟨x53, "2/b", some 8⟩, [], true⟩,
    ⟨⟨x53, "3", some 9⟩, [⟨.effect, "subtraction", "allowed regardless of itemizing deductions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s316_970 : Coverage :=
  ⟨x54, [
    ⟨⟨x54, "", none⟩, [⟨.effect, "chapter 493 Oregon Laws 1969", "supersedes conflicting laws in effect 1969-08-22", [], [], "August 22, 1969", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s316_992 : Coverage :=
  ⟨x55, [
    ⟨⟨x55, "1", some 0⟩, [], true⟩,
    ⟨⟨x55, "1/a", some 1⟩, [⟨.penalty, "Department of Revenue", "assess $250 penalty for unjudgable return", [], [], "", "$250", "", [], ""⟩], true⟩,
    ⟨⟨x55, "1/b", some 2⟩, [⟨.penalty, "Department of Revenue", "assess $250 penalty for incorrect return", [], [], "", "$250", "", [], ""⟩], true⟩,
    ⟨⟨x55, "2", some 3⟩, [], true⟩,
    ⟨⟨x55, "2/a", some 4⟩, [⟨.penalty, "Department of Revenue", "impose penalty if frivolous position", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "2/b", some 5⟩, [⟨.penalty, "Department of Revenue", "impose penalty if intent to delay", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "3", some 6⟩, [⟨.effect, "penalty", "in addition to any other penalty", [], [], "", "", "", [], ""⟩,
        ⟨.right, "person assessed", "appeal penalty to tax court", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Revenue", "record order and collect penalty", ["penalty unpaid after 10 days"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "4", some 7⟩, [⟨.power, "tax court", "consolidate tax and penalty appeals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "5", some 8⟩, [⟨.definition, "position which is frivolous", "frivolous positions under 5/a to 5/e", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "5/a", some 9⟩, [], true⟩,
    ⟨⟨x55, "5/b", some 10⟩, [], true⟩,
    ⟨⟨x55, "5/c", some 11⟩, [], true⟩,
    ⟨⟨x55, "5/d", some 12⟩, [], true⟩,
    ⟨⟨x55, "5/e", some 13⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def all : List Coverage := [c_s316_690, c_s316_693, c_s316_695, c_s316_697, c_s316_698, c_s316_699, c_s316_707, c_s316_716, c_s316_737, c_s316_738, c_s316_739, c_s316_744, c_s316_747, c_s316_749, c_s316_752, c_s316_758, c_s316_765, c_s316_771, c_s316_777, c_s316_778, c_s316_783, c_s316_785, c_s316_787, c_s316_792, c_s316_795, c_s316_796, c_s316_797, c_s316_798, c_s316_800, c_s316_801, c_s316_803, c_s316_807, c_s316_808, c_s316_811, c_s316_812, c_s316_818, c_s316_821, c_s316_824, c_s316_832, c_s316_836, c_s316_837, c_s316_838, c_s316_844, c_s316_845, c_s316_846, c_s316_847, c_s316_848, c_s316_850, c_s316_853, c_s316_856, c_s316_859, c_s316_861, c_s316_866, c_s316_867, c_s316_970, c_s316_992]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s316_690, c_s316_693, c_s316_695, c_s316_697, c_s316_698, c_s316_699, c_s316_707, c_s316_716, c_s316_737, c_s316_738, c_s316_739, c_s316_744, c_s316_747, c_s316_749, c_s316_752, c_s316_758, c_s316_765, c_s316_771, c_s316_777, c_s316_778, c_s316_783, c_s316_785, c_s316_787, c_s316_792, c_s316_795, c_s316_796, c_s316_797, c_s316_798, c_s316_800, c_s316_801, c_s316_803, c_s316_807, c_s316_808, c_s316_811, c_s316_812, c_s316_818, c_s316_821, c_s316_824, c_s316_832, c_s316_836, c_s316_837, c_s316_838, c_s316_844, c_s316_845, c_s316_846, c_s316_847, c_s316_848, c_s316_850].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s316_853, c_s316_856, c_s316_859, c_s316_861, c_s316_866, c_s316_867, c_s316_970, c_s316_992].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T316.N1
