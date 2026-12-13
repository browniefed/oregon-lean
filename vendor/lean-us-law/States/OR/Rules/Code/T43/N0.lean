import UsLaw.Kernel.Norm
import States.OR.Code.T43.S0

namespace States.OR.Rules.Code.T43.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T43.«s43.130»
noncomputable abbrev x1 : Sec := States.OR.Code.T43.«s43.140»
noncomputable abbrev x2 : Sec := States.OR.Code.T43.«s43.150»
noncomputable abbrev x3 : Sec := States.OR.Code.T43.«s43.160»
noncomputable abbrev x4 : Sec := States.OR.Code.T43.«s43.170»
noncomputable abbrev x5 : Sec := States.OR.Code.T43.«s43.180»
noncomputable abbrev x6 : Sec := States.OR.Code.T43.«s43.200»
noncomputable abbrev x7 : Sec := States.OR.Code.T43.«s43.220»
noncomputable abbrev x8 : Sec := States.OR.Code.T43.«s43.450»

noncomputable def c_s43_130 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.effect, "judgment, decree or order", "conclusive on title, will, administration or condition", [], [], "", "", "in rem, probate or status", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.effect, "judgment, decree or order", "conclusive on directly determined matter between parties", [], [], "", "", "in personam cases", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s43_140 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.effect, "judicial order other than final", "creates disputable presumption between same parties", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s43_150 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.definition, "same parties", "adverse in former case where determination possible", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s43_160 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.effect, "former judgment, decree or order", "determines only what appears or was necessary", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s43_170 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.effect, "principal of bound surety", "bound upon notice and request to defend", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s43_180 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], true⟩,
    ⟨⟨x5, "1", some 0⟩, [⟨.procedure, "judicial record of sister jurisdiction", "enforced in state only by action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.effect, "guardian, conservator, committee or personal representative", "authority limited to appointing government jurisdiction", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s43_200 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.effect, "foreign admiralty court record", "same effect as US admiralty court record", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s43_220 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.effect, "any judicial record", "impeached for want of jurisdiction, collusion, fraud", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "jurisdiction sufficient to sustain record", "jurisdiction over cause, parties and thing", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s43_450 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.effect, "military official records and files", "prima facie evidence of death or disappearance", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s43_130, c_s43_140, c_s43_150, c_s43_160, c_s43_170, c_s43_180, c_s43_200, c_s43_220, c_s43_450]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s43_130, c_s43_140, c_s43_150, c_s43_160, c_s43_170, c_s43_180, c_s43_200, c_s43_220, c_s43_450].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T43.N0
