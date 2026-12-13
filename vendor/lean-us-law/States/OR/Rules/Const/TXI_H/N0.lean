import UsLaw.Kernel.Norm
import States.OR.Const.TXI_H.S0

namespace States.OR.Rules.Const.TXI_H.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Const.TXI_H.«s1»
noncomputable abbrev x1 : Sec := States.OR.Const.TXI_H.«s2»
noncomputable abbrev x2 : Sec := States.OR.Const.TXI_H.«s3»
noncomputable abbrev x3 : Sec := States.OR.Const.TXI_H.«s4»
noncomputable abbrev x4 : Sec := States.OR.Const.TXI_H.«s5»
noncomputable abbrev x5 : Sec := States.OR.Const.TXI_H.«s6»

noncomputable def c_s1 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.power, "State of Oregon", "loan credit and incur indebtedness for waste facilities", [], [], "", "max 1% true cash value", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.power, "State of Oregon", "loan credit to purchase local public debt obligations", [], [], "", "max 1% true cash value", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s2 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.duty, "agency designated by law", "advance funds only to 70% self-supporting facilities", [], [], "", "at least 70% self-supporting", "", [], ""⟩,
        ⟨.exemption, "hazardous substance facilities and activities", "exempt from 70% self-supporting requirement", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s3 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.power, "municipal corporations and agencies", "receive Article XI-H funds by contract, grant, loan", [], [], "", "", "", [], ""⟩,
        ⟨.power, "municipal corporations and agencies", "receive funds through disposition of obligations to state", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s4 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.duty, "State of Oregon", "levy ad valorem taxes annually for indebtedness", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Legislative Assembly", "provide other revenues to supplement or replace", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s5 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.effect, "bonds under section 1", "direct obligations of the state", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Legislative Assembly", "provide form, period, and interest rates by law", [], [], "", "", "", [], ""⟩,
        ⟨.power, "state", "refund bonds with bonds of like obligation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s6 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.duty, "Legislative Assembly", "enact legislation carrying out Article", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "Article XI-H", "supersedes conflicting constitutional and local charter provisions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s1, c_s2, c_s3, c_s4, c_s5, c_s6]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s1, c_s2, c_s3, c_s4, c_s5, c_s6].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Const.TXI_H.N0
