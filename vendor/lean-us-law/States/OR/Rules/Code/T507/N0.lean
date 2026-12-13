import UsLaw.Kernel.Norm
import States.OR.Code.T507.S0

namespace States.OR.Rules.Code.T507.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T507.«s507.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T507.«s507.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T507.«s507.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T507.«s507.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T507.«s507.050»

noncomputable def c_s507_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.effect, "States of Oregon and Washington", "Columbia River fish compact established", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "Columbia River fishery laws", "amended only with mutual consent of states", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s507_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.definition, "concurrent jurisdiction waters", "Columbia River and boundary tributaries", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s507_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.power, "State Fish and Wildlife Commission", "agree with Washington to modify fish compact", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.power, "commission", "hold joint hearing with Washington in Washington", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "commission", "schedule joint meeting within 25 miles", [], [], "", "", "within 25 miles of permitted area", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s507_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.other, "signatory states", "enact Pacific Marine Fisheries Compact", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s507_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "designated individuals", "act as Oregon representatives on commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.duty, "Senate President or House Speaker", "appoint legislative member to commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.procedure, "House Speaker and Senate President", "alternate appointing legislative member", [], [], "term of four years", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 3⟩, [⟨.exemption, "legislative member", "no mileage expenses or per diem", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "legislative member", "serve as volunteer on commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 4⟩, [⟨.exemption, "non-legislator commission members", "no compensation or expense reimbursement", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "non-legislator commission members", "serve as volunteers on commission", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def all : List Coverage := [c_s507_010, c_s507_020, c_s507_030, c_s507_040, c_s507_050]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s507_010, c_s507_020, c_s507_030, c_s507_040, c_s507_050].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T507.N0
