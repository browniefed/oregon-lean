import UsLaw.Kernel.Norm
import States.OR.Const.TXVII.S0

namespace States.OR.Rules.Const.TXVII.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Const.TXVII.«s1»
noncomputable abbrev x1 : Sec := States.OR.Const.TXVII.«s2»

noncomputable def c_s1 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.power, "branch of legislative assembly", "propose constitutional amendment", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Secretary of State", "refer agreed amendment to people", [], ["special election ordered"], "next general election", "", "", [], ""⟩,
        ⟨.effect, "proposed amendment", "becomes part of Constitution", ["approved by majority of electors"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "canvass votes in presence of Governor", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Governor", "proclaim adoption of approved amendment", [], [], "forthwith after canvass", "", "", [], ""⟩,
        ⟨.effect, "adopted amendment", "effective from date of proclamation", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Secretary of State", "submit multiple amendments to separate votes", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Legislative Assembly", "call convention without referendum approval", [], [], "", "", "", [], ""⟩,
        ⟨.right, "people of Oregon", "amend Constitution by initiative petition", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s2 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.power, "house of Legislative Assembly", "propose revision of Constitution", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Secretary of State", "refer proposed revision to people", ["agreed to by two-thirds"], ["special election ordered"], "next primary election", "", "", [], ""⟩,
        ⟨.procedure, "voters", "vote upon revision as one question", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "canvass revision votes with Governor", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Governor", "proclaim adoption of approved revision", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "adopted revision", "effective from date of proclamation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.power, "Legislative Assembly", "submit amendment in alternative provisions form", ["under subsection (3)"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "voters", "vote on alternative amendment one question", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [], true⟩,
    ⟨⟨x1, "3/a", some 3⟩, [⟨.effect, "alternative submission authorization", "applies when revision referred to people", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/b", some 4⟩, [⟨.effect, "alternative submission authorization", "applies when constitutional amendment proposed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/c", some 5⟩, [⟨.effect, "alternative submission authorization", "applies when amendment submitted between sessions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def all : List Coverage := [c_s1, c_s2]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s1, c_s2].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Const.TXVII.N0
