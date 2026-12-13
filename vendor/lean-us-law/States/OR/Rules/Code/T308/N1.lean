import UsLaw.Kernel.Norm
import States.OR.Code.T308.S0

namespace States.OR.Rules.Code.T308.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T308.«s308.655»
noncomputable abbrev x1 : Sec := States.OR.Code.T308.«s308.665»
noncomputable abbrev x2 : Sec := States.OR.Code.T308.«s308.671»
noncomputable abbrev x3 : Sec := States.OR.Code.T308.«s308.674»
noncomputable abbrev x4 : Sec := States.OR.Code.T308.«s308.701»
noncomputable abbrev x5 : Sec := States.OR.Code.T308.«s308.704»
noncomputable abbrev x6 : Sec := States.OR.Code.T308.«s308.707»
noncomputable abbrev x7 : Sec := States.OR.Code.T308.«s308.709»
noncomputable abbrev x8 : Sec := States.OR.Code.T308.«s308.712»
noncomputable abbrev x9 : Sec := States.OR.Code.T308.«s308.714»
noncomputable abbrev x10 : Sec := States.OR.Code.T308.«s308.723»
noncomputable abbrev x11 : Sec := States.OR.Code.T308.«s308.724»
noncomputable abbrev x12 : Sec := States.OR.Code.T308.«s308.805»
noncomputable abbrev x13 : Sec := States.OR.Code.T308.«s308.807»
noncomputable abbrev x14 : Sec := States.OR.Code.T308.«s308.810»
noncomputable abbrev x15 : Sec := States.OR.Code.T308.«s308.815»
noncomputable abbrev x16 : Sec := States.OR.Code.T308.«s308.820»
noncomputable abbrev x17 : Sec := States.OR.Code.T308.«s308.865»
noncomputable abbrev x18 : Sec := States.OR.Code.T308.«s308.866»
noncomputable abbrev x19 : Sec := States.OR.Code.T308.«s308.875»
noncomputable abbrev x20 : Sec := States.OR.Code.T308.«s308.880»
noncomputable abbrev x21 : Sec := States.OR.Code.T308.«s308.885»
noncomputable abbrev x22 : Sec := States.OR.Code.T308.«s308.990»

noncomputable def c_s308_655 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.power, "Department of Revenue", "prescribe directions, rules and regulations", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s308_665 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.exemption, "private car companies", "railroad cars undergoing major work exempt", [], [], "period described in subsection (3)", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.definition, "major work", "remodeling, renovation or repairs exceeding 10 hours", [], [], "", ">10 work hours", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.effect, "railroad car exemption", "applies during major work or related transport", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 3⟩, [⟨.prohibition, "Department of Revenue", "allow exemption without sufficient documentary proof", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s308_671 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.power, "ORS 308.515(1) company", "elect one property category to be exempt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 3⟩, [], true⟩,
    ⟨⟨x2, "2/a", some 4⟩, [⟨.definition, "property referred to", "FCC licenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/b", some 5⟩, [⟨.definition, "property referred to", "franchises of communication business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/c", some 6⟩, [⟨.definition, "property referred to", "communication satellites and related FCC licenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 7⟩, [⟨.effect, "property value", "equals owner's book cost less accrued depreciation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s308_674 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.right, "ORS 308.515(1) company", "property exemption for centrally assessed property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.effect, "company's property", "real market value is centrally assessed value", ["subsection (1) amount not positive"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.prohibition, "Department of Revenue", "grant exemption exceeding 95 percent of value", [], [], "", "95 percent maximum", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/a", some 4⟩, [⟨.prohibition, "centrally assessed company", "receive other ad valorem exemption", ["granted exemption under this section"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/b", some 5⟩, [], true⟩,
    ⟨⟨x3, "4/b/A", some 6⟩, [⟨.effect, "ORS 308.671 exemption", "allowed in manner under this section", [], ["paragraph (a)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/b/B", some 7⟩, [⟨.effect, "exemption under this section", "does not affect ORS 285C/307.123 benefits", [], ["paragraph (a)"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s308_701 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], true⟩,
    ⟨⟨x4, "1", some 0⟩, [⟨.definition, "government restriction on use", "restriction limiting to qualified income rental housing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.definition, "government restriction on use", "section 42 low income housing credit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.definition, "government restriction on use", "exempt facility bond financing under section 142", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/c", some 3⟩, [⟨.definition, "government restriction on use", "section 235/236 or 42 U.S.C. 1485 loan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/d", some 4⟩, [⟨.definition, "government restriction on use", "government rent subsidy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/e", some 5⟩, [⟨.definition, "government restriction on use", "government guaranteed loan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 6⟩, [], true⟩,
    ⟨⟨x4, "2/a", some 7⟩, [⟨.definition, "multiunit rental housing", "residential property of four or more units", [], [], "", ">=4 dwelling units", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b", some 8⟩, [⟨.definition, "multiunit rental housing", "excludes assisted living facilities", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s308_704 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.power, "owner of multiunit rental housing", "choose special assessment or ordinary assessment", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "multiunit rental housing", "not required to be specially assessed", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s308_707 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [⟨.duty, "county assessor", "determine values under this section", ["property has government use restriction"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [⟨.duty, "county assessor", "determine values under this section", ["application approved under ORS 308.709"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 3⟩, [⟨.effect, "specially assessed value", "determined by method elected under ORS 308.712", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/a", some 5⟩, [⟨.effect, "first year maximum assessed value", "formula = specially assessed value * ratio", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/b", some 6⟩, [⟨.effect, "subsequent maximum assessed value", "greater of 103% assessed or 100% MAV", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/c", some 7⟩, [⟨.effect, "omitted property or lot line adjustment", "MAV determined under ORS 308.149 to 308.166", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 8⟩, [], true⟩,
    ⟨⟨x6, "4/a", some 9⟩, [⟨.effect, "assessed value", "equals specially assessed value", ["lowest of three values"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/b", some 10⟩, [⟨.effect, "assessed value", "equals maximum assessed value", ["lowest of three values"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/c", some 11⟩, [⟨.effect, "assessed value", "equals real market value", ["lowest of three values"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 12⟩, [⟨.duty, "owner of multiunit rental housing", "comply with department rules for continued assessment", [], [], "tax years following first year", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6", some 13⟩, [⟨.effect, "ORS 308.149 definitions", "apply to this section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s308_709 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "owner of multiunit rental housing", "file written application for special assessment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.duty, "owner of multiunit rental housing", "file application and election on or before April 1", [], ["subsection (3)", "t:by April 1"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.permission, "owner of multiunit rental housing", "file late with fee by December 31", [], [], "after April 1, by Dec 31", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 3⟩, [⟨.duty, "owner of multiunit rental housing", "use department form containing required information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/a", some 4⟩, [⟨.duty, "owner of multiunit rental housing", "include name and address of owner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/b", some 5⟩, [⟨.duty, "owner of multiunit rental housing", "include address and tax lot number", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/c", some 6⟩, [⟨.duty, "owner of multiunit rental housing", "include description of government restriction on use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/d", some 7⟩, [⟨.duty, "owner of multiunit rental housing", "include anticipated duration of restriction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 8⟩, [⟨.duty, "owner of multiunit rental housing", "submit election form and income statement simultaneously", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "election", "applies to each year until changed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6", some 9⟩, [⟨.duty, "county assessor", "review application and approve qualifying housing", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "application approval", "qualifies property for assessment under ORS 308.707", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "7", some 10⟩, [⟨.duty, "county assessor", "notify applicant in writing within 120 days", [], [], "within 120 days of filing", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "8", some 11⟩, [⟨.right, "applicant", "appeal determination under ORS 305.275", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s308_712 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [⟨.power, "owner of multiunit rental housing", "elect net operating income valuation method", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.power, "owner of multiunit rental housing", "elect adjusted unrestricted market value method", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/c", some 3⟩, [⟨.power, "owner of multiunit rental housing", "elect alternative department rule valuation method", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/a", some 5⟩, [⟨.duty, "owner of multiunit rental housing", "make election at time of application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b", some 6⟩, [⟨.power, "owner of multiunit rental housing", "change previously made election", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "owner of multiunit rental housing", "make new election by April 1", [], ["subsection (3)", "t:by April 1"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/c", some 7⟩, [⟨.duty, "owner of multiunit rental housing", "accompany election with income and expense statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 8⟩, [⟨.permission, "owner of multiunit rental housing", "change election by December 31 with fee", [], [], "after April 1, by Dec 31", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s308_714 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], true⟩,
    ⟨⟨x9, "1/a", some 1⟩, [⟨.duty, "owner of specially assessed property", "notify county assessor of status loss", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [⟨.duty, "owner of specially assessed property", "notify assessor of new property or improvements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/c", some 3⟩, [⟨.duty, "owner of specially assessed property", "notify assessor of ORS 308.146 event", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/d", some 4⟩, [⟨.duty, "owner of specially assessed property", "notify assessor of choice to withdraw", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 5⟩, [⟨.duty, "owner of specially assessed property", "notify within 60 days of circumstance", [], [], "within 60 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 6⟩, [⟨.duty, "owner of specially assessed property", "give written notice specifying date of circumstance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 7⟩, [⟨.power, "Department of Revenue", "prescribe penalties by rule for missing notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5/a", some 9⟩, [⟨.effect, "specially assessed property", "disqualified as of following tax year", ["circumstance under (1)(a), (c) or (d)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5/b", some 10⟩, [⟨.right, "property owner", "apply for special assessment after disqualification", ["disqualified under (1)(a) or (c)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5/c", some 11⟩, [⟨.right, "property owner", "reapply once within 10-year period", [], ["after end of 10-year period", "i:disqualified under (1)(d)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "6", some 12⟩, [⟨.right, "property owner", "qualify new property or improvements by application", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county assessor", "specially assess qualifying improvements using existing method", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "7", some 13⟩, [⟨.definition, "new property or new improvements", "meaning given in ORS 308.149", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s308_723 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.exemption, "ORS 308.701 to 308.724", "exempt from ORS 306.353 to 306.359", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s308_724 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.duty, "Department of Revenue", "prescribe rules implementing ORS 308.712(1)(a)", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Revenue", "prescribe administrative rules including valuation methods", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s308_805 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "mutual or cooperative electric association", "pay gross revenue tax in lieu of lines taxes", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "mutual or cooperative electric association", "ad valorem taxation on transmission and distribution lines", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "gross revenue tax", "does not apply to other property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.duty, "Department of Revenue", "centrally assess association property not in lines", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county assessor", "assess other taxable property of association", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [], true⟩,
    ⟨⟨x12, "3/a", some 3⟩, [⟨.definition, "transmission and distribution lines", "energized property, fixtures, equipment and lines", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/b", some 4⟩, [⟨.definition, "wire mile", "single conductor one mile long in line", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s308_807 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [], true⟩,
    ⟨⟨x13, "1", some 0⟩, [⟨.effect, "ORS 308.805 tax", "lesser of 4% gross revenue minus power", [], [], "payments due July 1, 1992 forward", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [], true⟩,
    ⟨⟨x13, "2/a", some 2⟩, [⟨.effect, "ORS 308.805 tax", "or sum: value times max school rate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b", some 3⟩, [⟨.effect, "ORS 308.805 tax", "plus: value times $10 per $1,000", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/c", some 4⟩, [⟨.effect, "ORS 308.805 tax", "plus: value times exempt bonded debt rate", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s308_810 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "ORS 308.805 association", "file gross revenue statement by March 1", [], [], "on or before March 1", "", "", [], ""⟩,
        ⟨.duty, "ORS 308.805 association", "compute and pay tax by July 1", [], [], "on or before July 1", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 3⟩, [⟨.duty, "Department of Revenue", "notify association of lines real market value", [], [], "on or before assessment notice date", "", "", [], ""⟩], true⟩],
    [some 0, some 3]⟩

noncomputable def c_s308_815 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "Department of Revenue", "examine and determine correctness of return, taxes", [], [], "", "", "ORS 308.810", [], ""⟩,
        ⟨.duty, "Department of Revenue", "remit correct tax to county treasurers", ["taxes found correct"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [], true⟩,
    ⟨⟨x15, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x15, "2/a/A", some 3⟩, [⟨.effect, "county treasurers", "credit 60 percent to school fund", [], [], "payments due July 1, 1992", "60%", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/a/B", some 4⟩, [⟨.effect, "county treasurers", "credit 40 percent to general fund", [], [], "payments due July 1, 1992", "40%", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/b", some 5⟩, [], true⟩,
    ⟨⟨x15, "2/b/A", some 6⟩, [⟨.effect, "county treasurers", "credit 55.6 percent to school fund", [], [], "payments due July 1, 1993", "55.6%", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/b/B", some 7⟩, [⟨.effect, "county treasurers", "credit 44.4 percent to general fund", [], [], "payments due July 1, 1993", "44.4%", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/c", some 8⟩, [], true⟩,
    ⟨⟨x15, "2/c/A", some 9⟩, [⟨.effect, "county treasurers", "credit 50 percent to school fund", [], [], "payments due July 1, 1994", "50%", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/c/B", some 10⟩, [⟨.effect, "county treasurers", "credit 50 percent to general fund", [], [], "payments due July 1, 1994", "50%", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/d", some 11⟩, [], true⟩,
    ⟨⟨x15, "2/d/A", some 12⟩, [⟨.effect, "county treasurers", "credit 42.9 percent to school fund", [], [], "payments due July 1, 1995", "42.9%", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/d/B", some 13⟩, [⟨.effect, "county treasurers", "credit 57.1 percent to general fund", [], [], "payments due July 1, 1995", "57.1%", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/e", some 14⟩, [], true⟩,
    ⟨⟨x15, "2/e/A", some 15⟩, [⟨.effect, "county treasurers", "credit 33.3 percent to school fund", [], [], "payments due July 1, 1996, thereafter", "33.3%", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/e/B", some 16⟩, [⟨.effect, "county treasurers", "credit 66.7 percent to general fund", [], [], "payments due July 1, 1996, thereafter", "66.7%", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 17⟩, [⟨.procedure, "county treasurers", "deposit and distribute taxes per ORS 311.390", ["taxes determined under ORS 308.807(2)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 18⟩, [⟨.duty, "Department of Revenue", "notify association of error", ["return or taxes incorrect"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Revenue", "refund overpayment or demand deficiency", ["return or taxes incorrect"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s308_820 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.effect, "taxes under ORS 308.805", "are debt due and lien on property", [], [], "from March 1 of each year", "", "", [], ""⟩,
        ⟨.effect, "taxes under ORS 308.805", "delinquent if unpaid within 30 days", [], [], "within 30 days of due date", "", "", [], ""⟩,
        ⟨.effect, "delinquent taxes", "accrue interest per ORS 305.220", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.power, "Department of Revenue", "enforce collection of taxes under ORS 308.805", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Revenue", "institute collection action with interest and charges", [], [], "immediately after delinquency date", "", "", [], ""⟩,
        ⟨.right, "Department of Revenue", "benefit of provisional remedies without affidavit/undertaking", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s308_865 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.prohibition, "person", "move mobile modular unit to new situs", [], ["notice given", "taxes and assessments paid"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/a", some 1⟩, [⟨.duty, "person moving mobile modular unit", "give notice to county tax collector", [], [], "before move", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b", some 2⟩, [⟨.duty, "person moving mobile modular unit", "pay all current and delinquent property taxes", [], [], "before move", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 3⟩, [⟨.duty, "county tax collector", "send notice copies to assessor and ODOT", ["upon receiving notice of move"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 4⟩, [], true⟩,
    ⟨⟨x17, "3/a", some 5⟩, [⟨.power, "assessor and tax collector", "levy and collect exact amounts", ["assessor can compute exact amount"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/b", some 6⟩, [⟨.duty, "owner", "pay based on roll value and estimate", ["assessor unable to compute exact amount"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/c", some 7⟩, [⟨.effect, "taxes collected under subsection", "subject to ORS 311.370", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s308_866 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.definition, "mobile modular unit", "prefabricated structure over 8.5 feet wide", [], [], "", "", "commercial use, highway capable", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.duty, "owner of mobile modular unit", "submit statement of value and location", [], [], "by March 1 of each year", "", "", [], ""⟩,
        ⟨.duty, "owner of mobile modular unit", "submit statement to county assessor", [], [], "", "", "county where unit located Jan 1", [], ""⟩,
        ⟨.penalty, "owner failing to provide statement", "late filing penalty under ORS 308.295", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Revenue", "prescribe form of statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [⟨.duty, "tax collector", "issue receipt indicating taxes paid", ["taxes paid under ORS 308.865"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 3⟩, [⟨.duty, "county tax collector", "accept cashier's check or money order", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s308_875 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.duty, "assessor", "assess manufactured structure as real property", ["structure and land owned by same person"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.duty, "assessor", "assess and tax structure as personal property", ["structure owned separately from land"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.effect, "classification change for taxes", "does not change classification for other transactions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s308_880 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.permission, "owner of travel trailer", "apply to have trailer assessed ad valorem", ["used as permanent home or nonrecreational"], [], "", "", "", [], ""⟩,
        ⟨.duty, "assessor", "place travel trailer on rolls as manufactured", ["assessor determines permanent or nonrecreational use"], [], "", "", "", [], ""⟩,
        ⟨.duty, "assessor", "accept plate and return to ODOT", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "assessor", "record in deed records or assist under 446.571", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "travel trailer placed on rolls", "considered manufactured structure for all purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.permission, "owner of special use trailer", "apply to have trailer assessed ad valorem", ["width 8.5 feet or less"], [], "", "", "", [], ""⟩,
        ⟨.duty, "assessor", "place special use trailer on rolls", ["width 8.5ft or less", "permanently situated"], [], "", "", "", [], ""⟩,
        ⟨.duty, "assessor", "accept plate and return to ODOT", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "assessor", "record in deed records or assist under 446.571", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "special use trailer placed on rolls", "considered manufactured structure for all purposes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s308_885 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.duty, "assessor", "consider value and apply depreciation or trending", [], [], "years without physical appraisal", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s308_990 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.penalty, "violator of 308.320(3) or 308.330", "Class A misdemeanor", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "assessor convicted under subsection (1)", "forfeiture of office", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.penalty, "taxpayer or managing officer failing demand", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [⟨.penalty, "person presenting willfully false statement", "Class A violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 3⟩, [⟨.penalty, "person presenting false statement under 308.505-308.674", "perjury punished as provided by law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5", some 4⟩, [⟨.penalty, "willful violator of ORS 308.413", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def all : List Coverage := [c_s308_655, c_s308_665, c_s308_671, c_s308_674, c_s308_701, c_s308_704, c_s308_707, c_s308_709, c_s308_712, c_s308_714, c_s308_723, c_s308_724, c_s308_805, c_s308_807, c_s308_810, c_s308_815, c_s308_820, c_s308_865, c_s308_866, c_s308_875, c_s308_880, c_s308_885, c_s308_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s308_655, c_s308_665, c_s308_671, c_s308_674, c_s308_701, c_s308_704, c_s308_707, c_s308_709, c_s308_712, c_s308_714, c_s308_723, c_s308_724, c_s308_805, c_s308_807, c_s308_810, c_s308_815, c_s308_820, c_s308_865, c_s308_866, c_s308_875, c_s308_880, c_s308_885, c_s308_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T308.N1
