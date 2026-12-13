import UsLaw.Kernel.Norm
import States.OR.Code.T421.S0

namespace States.OR.Rules.Code.T421.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T421.«s421.655»
noncomputable abbrev x1 : Sec := States.OR.Code.T421.«s421.657»
noncomputable abbrev x2 : Sec := States.OR.Code.T421.«s421.670»
noncomputable abbrev x3 : Sec := States.OR.Code.T421.«s421.805»
noncomputable abbrev x4 : Sec := States.OR.Code.T421.«s421.990»

noncomputable def c_s421_655 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.duty, "court", "consolidate review proceedings under ORS 421.635-421.657", [], ["not practicable"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.duty, "circuit court, Court of Appeals, Supreme Court", "give review proceedings and appeals priority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.prohibition, "circuit court", "issue injunction or stay under ORS 421.635-421.657", [], ["mandamus under ORS 421.645(1) to (7)"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s421_657 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.procedure, "Department of Corrections", "conduct condemnations under ORS chapter 35", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "just compensation amounts", "determined according to ORS 35.346", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s421_670 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.power, "Department of Corrections", "dispose of sited correctional real property", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s421_805 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.power, "Department of Corrections", "establish and operate institutions or branches", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Corrections", "site institutions in accordance with statutes", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Corrections", "use and operate facilities for custody, reentry", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s421_990 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.penalty, "violator of ORS 421.105(2)", "punished as if victim not convicted", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s421_655, c_s421_657, c_s421_670, c_s421_805, c_s421_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s421_655, c_s421_657, c_s421_670, c_s421_805, c_s421_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T421.N1
