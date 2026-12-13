import UsLaw.Kernel.Norm
import States.OR.Const.TXI_J.S0

namespace States.OR.Rules.Const.TXI_J.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Const.TXI_J.«s1»
noncomputable abbrev x1 : Sec := States.OR.Const.TXI_J.«s2»
noncomputable abbrev x2 : Sec := States.OR.Const.TXI_J.«s3»
noncomputable abbrev x3 : Sec := States.OR.Const.TXI_J.«s4»
noncomputable abbrev x4 : Sec := States.OR.Const.TXI_J.«s5»

noncomputable def c_s1 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.power, "State of Oregon", "loan credit and incur debt for Energy Fund", [], [], "", "max 0.5% true cash value", "", [], ""⟩,
        ⟨.purpose, "Small Scale Local Energy Project Loan Fund", "finance small scale local energy projects", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "fund administrator", "require secured repayment before advancing money", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s2 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.power, "State of Oregon", "issue direct promise bonds for fund", [], [], "", "amount authorized by section 1", "", [], ""⟩,
        ⟨.effect, "bonds", "direct obligation of the state", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Legislative Assembly", "provide form, duration, and interest rates by statute", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s3 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.power, "State of Oregon", "issue and sell refunding bonds", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "State of Oregon", "exceed total authorized bonds outstanding including refunding", [], [], "", "max amount under section 1", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s4 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.duty, "State of Oregon", "levy ad valorem taxes annually for bonds", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Legislative Assembly", "provide other revenues to supplement or replace", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s5 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.duty, "Legislative Assembly", "enact legislation carrying out Article", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "Article XI-J", "supersedes conflicting charter provisions or acts of incorporation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s1, c_s2, c_s3, c_s4, c_s5]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s1, c_s2, c_s3, c_s4, c_s5].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Const.TXI_J.N0
