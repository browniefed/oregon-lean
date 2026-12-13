import UsLaw.Kernel.Norm
import States.OR.Const.TVIII.S0

namespace States.OR.Rules.Const.TVIII.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Const.TVIII.«s1»
noncomputable abbrev x1 : Sec := States.OR.Const.TVIII.«s2»
noncomputable abbrev x2 : Sec := States.OR.Const.TVIII.«s3»
noncomputable abbrev x3 : Sec := States.OR.Const.TVIII.«s4»
noncomputable abbrev x4 : Sec := States.OR.Const.TVIII.«s5»
noncomputable abbrev x5 : Sec := States.OR.Const.TVIII.«s7»
noncomputable abbrev x6 : Sec := States.OR.Const.TVIII.«s8»

noncomputable def c_s1 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.effect, "Governor", "superintendent of public instruction", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Legislative Assembly", "provide election and duties of superintendent", [], [], "after five years", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s2 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.effect, "educational land grant proceeds", "sources of Common School Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.effect, "escheat moneys and proceeds", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/c", some 3⟩, [⟨.effect, "common school gifts and devises", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/d", some 4⟩, [⟨.effect, "unspecified state grant proceeds", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/e", some 5⟩, [⟨.effect, "1841 land grant proceeds", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/f", some 6⟩, [⟨.effect, "five percent public land proceeds", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/g", some 7⟩, [⟨.effect, "net oil and gas tax proceeds", "= |", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Legislative Assembly", "impose oil/gas tax exceeding six percent", [], [], "", "max 6 percent", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 8⟩, [⟨.effect, "specified source revenues", "become part of Common School Fund", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Land Board", "expend Common School Fund moneys", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State", "invest unexpended Common School Fund moneys", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Land Board", "apply investment income to operating expenses", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State", "apply remaining investment income to education", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s3 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.duty, "Legislative Assembly", "establish uniform and general common school system", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s4 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.duty, "Legislative Assembly", "provide income distribution by proportion of children", [], [], "", "ages 4 to 20 years", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s5 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.establishment, "Governor, Secretary of State, Treasurer", "constitute State Land Board", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Land Board", "dispose and manage designated lands", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "powers and duties", "prescribed by law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.duty, "State Land Board", "manage lands for greatest public benefit", [], [], "", "", "consistent with conservation under sound management", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s7 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.prohibition, "State Land Board", "authorize sale or export of timber", [], ["timber will be processed in Oregon", "timber surplus to domestic needs"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.prohibition, "Legislative Assembly", "authorize sale or export of timber", [], ["timber will be processed in Oregon", "timber surplus to domestic needs"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.procedure, "section", "first becomes operative", ["federal law enacts authority or court/AG determines lawful"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s8 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.appropriation, "Legislative Assembly", "appropriate sufficient funds for public education", [], [], "each biennium", "", "", [], ""⟩,
        ⟨.duty, "Legislative Assembly", "publish report on appropriation sufficiency", [], [], "each biennium", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "Legislative Assembly", "establish system of Equalization Grants", ["voters approve local option taxes"], [], "", "", "", [], ""⟩,
        ⟨.power, "Legislative Assembly", "determine amount of Grants and criteria", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s1, c_s2, c_s3, c_s4, c_s5, c_s7, c_s8]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s1, c_s2, c_s3, c_s4, c_s5, c_s7, c_s8].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Const.TVIII.N0
