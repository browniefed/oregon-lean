import UsLaw.Kernel.Norm
import States.OR.Const.TIX.S0

namespace States.OR.Rules.Const.TIX.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Const.TIX.«s1»
noncomputable abbrev x1 : Sec := States.OR.Const.TIX.«s10»
noncomputable abbrev x2 : Sec := States.OR.Const.TIX.«s11»
noncomputable abbrev x3 : Sec := States.OR.Const.TIX.«s12»
noncomputable abbrev x4 : Sec := States.OR.Const.TIX.«s13»
noncomputable abbrev x5 : Sec := States.OR.Const.TIX.«s14»
noncomputable abbrev x6 : Sec := States.OR.Const.TIX.«s15»
noncomputable abbrev x7 : Sec := States.OR.Const.TIX.«s1a»
noncomputable abbrev x8 : Sec := States.OR.Const.TIX.«s1b»
noncomputable abbrev x9 : Sec := States.OR.Const.TIX.«s1c»
noncomputable abbrev x10 : Sec := States.OR.Const.TIX.«s2»
noncomputable abbrev x11 : Sec := States.OR.Const.TIX.«s3»
noncomputable abbrev x12 : Sec := States.OR.Const.TIX.«s3a»
noncomputable abbrev x13 : Sec := States.OR.Const.TIX.«s3b»
noncomputable abbrev x14 : Sec := States.OR.Const.TIX.«s4»
noncomputable abbrev x15 : Sec := States.OR.Const.TIX.«s5»
noncomputable abbrev x16 : Sec := States.OR.Const.TIX.«s6»
noncomputable abbrev x17 : Sec := States.OR.Const.TIX.«s7»
noncomputable abbrev x18 : Sec := States.OR.Const.TIX.«s8»
noncomputable abbrev x19 : Sec := States.OR.Const.TIX.«s9»

noncomputable def c_s1 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.power, "Legislative Assembly and people", "provide uniform assessment and taxation rules", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Legislative Assembly", "levy and collect taxes uniformly", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s10 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.duty, "state or local employee", "contribute 6% to retirement system", [], [], "", "6 percent of salary", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/2", some 1⟩, [⟨.prohibition, "state and political subdivisions", "agree to relieve employee of contribution obligation", [], [], "on and after January 1, 1995", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/3", some 2⟩, [⟨.prohibition, "state and political subdivisions", "agree to compensate employee for contribution obligation", [], [], "on and after January 1, 1995", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s11 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.prohibition, "state or political subdivision", "contract to guarantee retirement interest or return", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0]⟩

noncomputable def c_s12 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.prohibition, "state or political subdivision", "increase retirement benefits using unused sick leave", [], [], "retiring on or after January 1, 1995", "", "", [], ""⟩], true⟩],
    [some 0]⟩

noncomputable def c_s13 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.effect, "unconstitutional provision", "remaining parts remain in full force", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s14 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "Governor", "cause biennial General Fund revenue estimate", [], [], "after sine die of odd-numbered session", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "Governor", "cause actual biennial revenue collections determined", [], [], "after end of biennium", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.duty, "state", "retain excess corporate tax revenue for K-12", ["corporate revenue exceeds estimate by 2%+"], [], "", "excess over estimate", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.duty, "state", "return excess non-corporate revenue to taxpayers", ["revenue exceeds estimate by 2%+"], [], "", "excess over estimate", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 4⟩, [], true⟩,
    ⟨⟨x5, "5/a", some 5⟩, [⟨.power, "Legislative Assembly", "establish mechanism to return excess revenues", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/b", some 6⟩, [⟨.power, "Legislative Assembly", "allow excess revenues reduced by administrative costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/c", some 7⟩, [⟨.power, "Legislative Assembly", "permit de minimis shares not returned", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/d", some 8⟩, [⟨.power, "Legislative Assembly", "permit shares offset by taxpayer state liability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6/a", some 10⟩, [⟨.power, "Legislative Assembly", "declare emergency and increase revenue estimate", ["two-thirds majority vote"], [], "prior to close of biennium", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6/b", some 11⟩, [⟨.exemption, "emergency increase legislation", "exempt from section 1a emergency declaration ban", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "7", some 12⟩, [], true⟩,
    ⟨⟨x5, "7/a", some 13⟩, [⟨.exemption, "section", "inapplicable if individual income tax not imposed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "7/b", some 14⟩, [⟨.exemption, "section", "inapplicable to fixed corporate minimum tax", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "7/c", some 15⟩, [⟨.exemption, "section", "inapplicable to biennia beginning before July 2001", [], [], "before July 1, 2001", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s15 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.prohibition, "state or political subdivision", "tax or assess real property transfer", [], ["in effect on December 31, 2009"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s1a : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.prohibition, "state of Oregon", "levy or collect poll or head tax", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Legislative Assembly", "declare emergency in tax or exemption act", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s1b : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.exemption, "ships of 50 tons or more", "exempted from all taxes", [], ["taxes for State purposes"], "until January 1, 1935", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s1c : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.power, "Legislative Assembly", "authorize division of ad valorem taxes", [], [], "", "", "redevelopment or urban renewal project", [], ""⟩,
        ⟨.power, "Legislative Assembly", "enact laws to carry out section", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s2 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.duty, "Legislative Assembly", "raise revenue to defray state expenses", [], [], "each fiscal year", "", "", [], ""⟩,
        ⟨.duty, "Legislative Assembly", "raise sufficient sum to pay interest", ["state debt exists"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s3 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.prohibition, "state", "levy tax not in accordance with law", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "tax law", "state distinctly purpose of revenue", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s3a : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [⟨.duty, "state", "use fuel tax revenue exclusively for highways", [], ["provided in subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [⟨.duty, "state", "use vehicle excise revenue for highways", [], ["provided in subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 3⟩, [], true⟩,
    ⟨⟨x12, "2/a", some 4⟩, [⟨.permission, "state", "use revenues for administration, refunds, credits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/b", some 5⟩, [⟨.permission, "state", "use revenues to retire pledged bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/c", some 6⟩, [⟨.permission, "state", "use vehicle levies for parks or recreation", ["levies on campers, travel trailers, snowmobiles"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/d", some 7⟩, [⟨.permission, "state", "use commercial vehicle levies for regulatory enforcement", ["levies on commercial vehicles"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 8⟩, [⟨.duty, "state", "generate vehicle taxes fairly and proportionately", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Legislative Assembly", "provide biennial review and adjustment of sources", [], [], "biennially", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s3b : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.prohibition, "state", "levy oil or gas tax exceeding 6%", [], ["proceeds dedicated under sections 3 and 3a"], "", "maximum 6 percent", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s4 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.prohibition, "state", "draw money without appropriation by law", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s5 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.duty, "Legislative Assembly", "publish accurate statement of receipts and expenditures", [], [], "odd-numbered year regular session", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s6 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.duty, "Legislative Assembly", "levy tax to pay deficiency and expenses", ["fiscal year expenses exceed income"], [], "ensuing fiscal year", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s7 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.prohibition, "appropriation laws", "contain provisions on other subjects", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s8 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.duty, "state", "procure stationery from lowest responsible bidder", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "State Officer or legislator", "be interested in stationery bid or contract", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s9 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.prohibition, "state or local government", "consider specified federal benefits as income", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "state or local government", "use specified benefits in computing tax liability", [], [], "", "", "", [], ""⟩,
        ⟨.purpose, "section", "does not affect benefits entitled", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "section", "applies to tax periods beginning post-1986", [], [], "on or after January 1, 1986", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s1, c_s10, c_s11, c_s12, c_s13, c_s14, c_s15, c_s1a, c_s1b, c_s1c, c_s2, c_s3, c_s3a, c_s3b, c_s4, c_s5, c_s6, c_s7, c_s8, c_s9]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s1, c_s10, c_s11, c_s12, c_s13, c_s14, c_s15, c_s1a, c_s1b, c_s1c, c_s2, c_s3, c_s3a, c_s3b, c_s4, c_s5, c_s6, c_s7, c_s8, c_s9].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Const.TIX.N0
