import UsLaw.Kernel.Norm
import States.OR.Const.TXVIII.S0

namespace States.OR.Rules.Const.TXVIII.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Const.TXVIII.«s1»
noncomputable abbrev x1 : Sec := States.OR.Const.TXVIII.«s10»
noncomputable abbrev x2 : Sec := States.OR.Const.TXVIII.«s11»
noncomputable abbrev x3 : Sec := States.OR.Const.TXVIII.«s2»
noncomputable abbrev x4 : Sec := States.OR.Const.TXVIII.«s3»
noncomputable abbrev x5 : Sec := States.OR.Const.TXVIII.«s4»
noncomputable abbrev x6 : Sec := States.OR.Const.TXVIII.«s5»
noncomputable abbrev x7 : Sec := States.OR.Const.TXVIII.«s6»
noncomputable abbrev x8 : Sec := States.OR.Const.TXVIII.«s7»
noncomputable abbrev x9 : Sec := States.OR.Const.TXVIII.«s8»
noncomputable abbrev x10 : Sec := States.OR.Const.TXVIII.«s9»

noncomputable def c_s1 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.duty, "State of Oregon", "hold election to accept Constitution", [], [], "second Monday of November 1857", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s10 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.effect, "property and rights of Territory", "inure to State or local divisions", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "private rights", "not affected by change of government", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s11 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.effect, "judicial districts of State", "constituted as four specified districts", [], [], "until otherwise provided by law", "", "", [], ""⟩,
        ⟨.effect, "County of Tillamook", "attached to Clatsop for judicial purposes", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s2 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.duty, "judges of election", "ask electors questions on Constitution slavery", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "election officers", "enter names and answers in pollbooks", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Governor and Territorial Secretary", "canvass abstracts of votes", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Governor or Territorial Secretary", "proclaim election results in newspapers", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s3 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.effect, "Constitution", "approved if majority votes in favor", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "Constitution", "void if majority votes against", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s4 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.effect, "Constitution", "add slavery or anti-slavery section to Bill", ["Constitution accepted by electors"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s5 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.effect, "Counties of State", "apportioned senators and representatives as specified", [], [], "until enumeration of inhabitants", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s6 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.procedure, "State of Oregon", "hold election for Legislature, Congress, officers", ["Constitution ratified"], [], "first Monday of June 1858", "", "", [], ""⟩,
        ⟨.duty, "Legislative Assembly", "convene, elect two senators, organize government", ["Constitution ratified"], [], "first Monday of July 1858", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s7 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.effect, "laws of Territory of Oregon", "continue in force until altered or repealed", [], ["inconsistent with Constitution"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s8 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.effect, "officers of Territory of Oregon", "continue in office until superseded by State", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s9 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.power, "State of Oregon", "punish crimes committed against Territory", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s1, c_s10, c_s11, c_s2, c_s3, c_s4, c_s5, c_s6, c_s7, c_s8, c_s9]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s1, c_s10, c_s11, c_s2, c_s3, c_s4, c_s5, c_s6, c_s7, c_s8, c_s9].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Const.TXVIII.N0
