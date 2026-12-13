import UsLaw.Kernel.Norm
import States.OR.Const.TVI.S0

namespace States.OR.Rules.Const.TVI.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Const.TVI.«s1»
noncomputable abbrev x1 : Sec := States.OR.Const.TVI.«s10»
noncomputable abbrev x2 : Sec := States.OR.Const.TVI.«s2»
noncomputable abbrev x3 : Sec := States.OR.Const.TVI.«s3»
noncomputable abbrev x4 : Sec := States.OR.Const.TVI.«s4»
noncomputable abbrev x5 : Sec := States.OR.Const.TVI.«s5»
noncomputable abbrev x6 : Sec := States.OR.Const.TVI.«s6»
noncomputable abbrev x7 : Sec := States.OR.Const.TVI.«s7»
noncomputable abbrev x8 : Sec := States.OR.Const.TVI.«s8»
noncomputable abbrev x9 : Sec := States.OR.Const.TVI.«s9»

noncomputable def c_s1 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.duty, "qualified electors", "elect Secretary and Treasurer of State", [], [], "times of choosing legislators", "", "", [], ""⟩,
        ⟨.effect, "Secretary and Treasurer of State", "hold office for four years", [], [], "", "4 years", "", [], ""⟩,
        ⟨.prohibition, "any person", "serve over 8 in 12 years", [], [], "", "max 8 in 12 years", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s10 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.duty, "Legislative Assembly", "provide method for county charter adoption", [], [], "", "", "", [], ""⟩,
        ⟨.power, "county charter", "provide county authority over county concerns", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "local improvements", "financed only by taxes on benefited property", [], ["otherwise provided by law or charter"], "", "", "", [], ""⟩,
        ⟨.duty, "county charter", "prescribe organization and county officers", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county officers", "exercise powers and duties distributed by charter", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "county charter", "affect judicial officers or district attorneys", [], ["expressly provided by general law"], "", "", "", [], ""⟩,
        ⟨.right, "legal voters of county", "exercise initiative and referendum on charter", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "county", "require referendum petitions filed under 90 days", [], [], "under 90 days", "", "", [], ""⟩,
        ⟨.procedure, "petitioners", "set forth full provisions to circulate petitions", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "referendum petitions", "not required to include ballot title", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "referendum petition", "requires signatures equal to four percent votes", [], [], "", "up to 4 percent", "", [], ""⟩,
        ⟨.effect, "initiative ordinance petition", "requires signatures equal to six percent votes", [], [], "", "up to 6 percent", "", [], ""⟩,
        ⟨.effect, "charter amendment petition", "requires signatures equal to eight percent votes", [], [], "", "up to 8 percent", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s2 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.duty, "Secretary of State", "keep fair record of official acts", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "lay records before Legislative Assembly chamber", ["when required"], [], "", "", "", [], ""⟩,
        ⟨.effect, "Secretary of State", "Auditor of Public Accounts by holding office", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "perform other duties assigned by law", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s3 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.establishment, "State of Oregon", "seal of State", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "keep seal of State for official purposes", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "The seal of the State of Oregon", "seal of State", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s4 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.power, "Treasurer of State", "powers and duties prescribed by law", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s5 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.duty, "Governor, Secretary, Treasurer", "keep public records at seat of government", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s6 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.duty, "qualified electors", "elect county clerk, treasurer, and sheriff", [], [], "at general elections", "", "each county", [], ""⟩,
        ⟨.effect, "county clerk, treasurer, sheriff", "hold offices for term of four years", [], [], "", "4 years", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s7 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.procedure, "Legislative Assembly", "provide election or appointment of other officers", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s8 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.duty, "county officer", "be elector of county", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "assessor, sheriff, coroner, surveyor", "possess qualifications prescribed by law", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county and city officers", "keep offices at places prescribed by law", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county and city officers", "perform duties prescribed by law", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s9 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.procedure, "State", "fill county, township, precinct, city vacancies", [], [], "", "", "as prescribed by law", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s1, c_s10, c_s2, c_s3, c_s4, c_s5, c_s6, c_s7, c_s8, c_s9]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s1, c_s10, c_s2, c_s3, c_s4, c_s5, c_s6, c_s7, c_s8, c_s9].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Const.TVI.N0
