import UsLaw.Kernel.Norm
import States.OR.Const.TXI_D.S0

namespace States.OR.Rules.Const.TXI_D.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Const.TXI_D.«s1»
noncomputable abbrev x1 : Sec := States.OR.Const.TXI_D.«s2»
noncomputable abbrev x2 : Sec := States.OR.Const.TXI_D.«s3»
noncomputable abbrev x3 : Sec := States.OR.Const.TXI_D.«s4»

noncomputable def c_s1 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.duty, "State of Oregon", "hold water rights in perpetuity", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s2 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], true⟩,
    ⟨⟨x1, "1", some 0⟩, [⟨.power, "State of Oregon", "control and develop water power", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.power, "State of Oregon", "lease water and power sites", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.power, "State of Oregon", "control and dispose of electric energy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 3⟩, [⟨.power, "State of Oregon", "develop water power; operate hydroelectric plants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 4⟩, [⟨.power, "State of Oregon", "develop interstate water power", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6", some 5⟩, [⟨.power, "State of Oregon", "contract for water and electric energy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "7", some 6⟩, [⟨.power, "State of Oregon", "fix rates and charges for power", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "8", some 7⟩, [⟨.power, "State of Oregon", "lend credit and incur indebtedness", [], [], "", "up to 1.5 percent value", "", [], ""⟩], true⟩,
    ⟨⟨x1, "9", some 8⟩, [⟨.power, "State of Oregon", "act as necessary to effectuate article", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s3 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.duty, "Legislative Assembly", "enact legislation carrying out article", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "electorate", "elect nonpartisan three-member board", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s4 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.effect, "Article XI-D", "does not affect non-power water laws", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s1, c_s2, c_s3, c_s4]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s1, c_s2, c_s3, c_s4].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Const.TXI_D.N0
