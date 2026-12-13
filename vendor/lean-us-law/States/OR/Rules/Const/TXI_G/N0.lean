import UsLaw.Kernel.Norm
import States.OR.Const.TXI_G.S0

namespace States.OR.Rules.Const.TXI_G.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Const.TXI_G.«s1»
noncomputable abbrev x1 : Sec := States.OR.Const.TXI_G.«s2»
noncomputable abbrev x2 : Sec := States.OR.Const.TXI_G.«s3»

noncomputable def c_s1 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.power, "State of Oregon", "loan credit and incur indebtedness", [], [], "", "max 0.75% true cash value", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.purpose, "proceeds of loan or debt", "finance higher education and community college projects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.duty, "constructing authority", "match indebtedness with at least equal amount", [], [], "", "at least 100% of indebtedness", "", [], ""⟩,
        ⟨.prohibition, "constructing authority", "use proceeds of debt from other Articles", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Legislative Assembly", "specifically designate General Fund matching amounts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.permission, "state or agency", "finance projects using multiple authorized funding sources", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s2 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.effect, "bonds under Article", "direct general obligations of state", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Legislative Assembly", "provide form, duration, and interest rates", [], [], "", "", "", [], ""⟩,
        ⟨.power, "state", "refund bonds with bonds of like obligation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s3 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.duty, "State of Oregon", "levy ad valorem taxes annually for bonds", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Legislative Assembly", "provide other revenues to supplement or replace", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s1, c_s2, c_s3]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s1, c_s2, c_s3].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Const.TXI_G.N0
