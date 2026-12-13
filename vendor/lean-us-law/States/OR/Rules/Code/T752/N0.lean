import UsLaw.Kernel.Norm
import States.OR.Code.T752.S0

namespace States.OR.Rules.Code.T752.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T752.«s752.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T752.«s752.015»
noncomputable abbrev x2 : Sec := States.OR.Code.T752.«s752.025»
noncomputable abbrev x3 : Sec := States.OR.Code.T752.«s752.035»
noncomputable abbrev x4 : Sec := States.OR.Code.T752.«s752.045»
noncomputable abbrev x5 : Sec := States.OR.Code.T752.«s752.055»

noncomputable def c_s752_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.other, "qualified member of a profession", "holds current license regulated by legislative board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.other, "qualified member of a profession", "has principal office in Oregon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/c", some 3⟩, [⟨.other, "qualified member of a profession", "engages in private practice of profession", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/d", some 4⟩, [⟨.other, "qualified member of a profession", "not exempted from belonging to fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 5⟩, [⟨.definition, "private practice of a profession", "excludes full-time public or non-chapter-58 employment", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "person practicing outside full-time employment", "engaged in private practice of profession", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 6⟩, [⟨.effect, "principal office of person", "location of private practice over 50 percent", [], [], "", ">50 percent", "", [], ""⟩,
        ⟨.effect, "out-of-state branch office member", "principal office in Oregon if in-state practice >50%", [], [], "", ">50 percent", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s752_015 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.power, "Director of DCBS", "determine professional liability fund necessary", ["after hearings", "insurance unavailable or costly"], [], "", "", "", [], ""⟩,
        ⟨.establishment, "professional liability fund", "separate and distinct fund retaining earned interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.prohibition, "Director", "determine to implement fund", ["lack due to underwriting", "actuarial studies adverse"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/a", some 2⟩, [⟨.other, "Director", "underwriting considerations include claims, licensing, risk management", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 3⟩, [⟨.other, "Director", "studies show private rates adequate, fund ineffective", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 4⟩, [⟨.power, "Director", "contract for actuarial studies", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s752_025 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.power, "Governor", "appoint commission for proposed liability fund", ["Director determines necessity under ORS 752.015"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.establishment, "commission", "nine Governor-appointed individuals confirmed by Senate", [], [], "", "9 individuals", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.duty, "Governor", "appoint six professional members and three lay members", [], [], "", "6 professional, 3 lay", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.effect, "commission member term of office", "three years serving at Governor's pleasure", [], [], "3 years", "", "", [], ""⟩,
        ⟨.duty, "Governor", "appoint successor starting July 1 next following", [], [], "", "", "", [], ""⟩,
        ⟨.right, "commission member", "eligible for reappointment", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Governor", "appoint member for unexpired vacancy term", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s752_035 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.duty, "professional liability fund commission", "establish professional liability fund for qualified members", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "professional liability fund commission", "require qualified members carry insurance via fund", [], [], "", "at least $200,000 limits", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "professional liability fund", "pay sums member becomes legally obligated to pay", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [], true⟩,
    ⟨⟨x3, "3/a", some 3⟩, [⟨.power, "commission", "assess covered persons for contributions to fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/b", some 4⟩, [⟨.power, "commission", "establish definitions of coverage provided by fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/c", some 5⟩, [⟨.power, "commission", "employ legal counsel to represent and defend", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/d", some 6⟩, [⟨.power, "commission", "employ persons necessary for fund administration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/e", some 7⟩, [⟨.power, "commission", "contract with local insurer to administer fund", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s752_045 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.power, "Director of DCBS", "adopt rules for professional liability funds", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director of DCBS", "include rules requiring annual reports from commissions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.duty, "commissions", "report to Director annually on fund operations", [], [], "annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.effect, "professional liability fund", "subject to Director's adopted rules", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "professional liability fund", "not subject to Insurance Code; no OIGA", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s752_055 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.other, "ORS 752.005 to 752.055", "cited as Oregon Professional Liability Funds Law", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s752_005, c_s752_015, c_s752_025, c_s752_035, c_s752_045, c_s752_055]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s752_005, c_s752_015, c_s752_025, c_s752_035, c_s752_045, c_s752_055].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T752.N0
