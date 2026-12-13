import UsLaw.Kernel.Norm
import States.OR.Code.T117.S0

namespace States.OR.Rules.Code.T117.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T117.«s117.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T117.«s117.015»
noncomputable abbrev x2 : Sec := States.OR.Code.T117.«s117.025»
noncomputable abbrev x3 : Sec := States.OR.Code.T117.«s117.035»
noncomputable abbrev x4 : Sec := States.OR.Code.T117.«s117.045»
noncomputable abbrev x5 : Sec := States.OR.Code.T117.«s117.055»
noncomputable abbrev x6 : Sec := States.OR.Code.T117.«s117.065»
noncomputable abbrev x7 : Sec := States.OR.Code.T117.«s117.075»
noncomputable abbrev x8 : Sec := States.OR.Code.T117.«s117.085»
noncomputable abbrev x9 : Sec := States.OR.Code.T117.«s117.095»

noncomputable def c_s117_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.permission, "court", "administer estate of absentee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.duty, "petitioner", "state absentee resident status when heard from", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.duty, "petitioner", "state absentee last-known domicile address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/a", some 3⟩, [⟨.duty, "petitioner", "state unknown whereabouts over one year", ["petitioner believes absentee is dead"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/b", some 4⟩, [⟨.duty, "petitioner", "state probable death and unrecovered remains", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/c", some 5⟩, [⟨.duty, "petitioner", "state presumption of death under ORS 176.740", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 3, some 4, some 5]⟩

noncomputable def c_s117_015 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.duty, "clerk of court", "set hearing date at least 30 days", [], ["court sets earlier date", "t:not less than 30 days"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.duty, "petitioner", "send notice copy by registered/certified mail", [], [], "", "", "absentee last-known address", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.duty, "petitioner", "send notice copy by ordinary mail", [], [], "", "", "devisees and heirs", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 3⟩, [⟨.power, "court", "order additional notice by publication or otherwise", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "petitioner", "file proof of mailing or other notice", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s117_025 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.power, "court", "appoint disinterested person as guardian ad litem", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "direct petitioner or guardian to search", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.procedure, "petitioner or guardian", "publish notice requesting information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.procedure, "petitioner or guardian", "notify officers of justice and welfare agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.procedure, "petitioner or guardian", "engage services of investigation agency", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s117_035 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.power, "court", "determine if absentee died, date, testacy", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "grant letters of administration", ["court finds absentee has died"], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "deny petition", ["no finding of death"], [], "", "", "", [], ""⟩,
        ⟨.right, "party", "appeal order of court", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s117_045 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.effect, "court finding of death", "conclusive as to estate of absentee", ["notice given", "diligent search found"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1", some 0⟩, [], true⟩,
    ⟨⟨x4, "2", some 1⟩, [], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s117_055 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.procedure, "personal representative", "administer estate as other decedents", [], ["otherwise provided in chapter"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s117_065 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.duty, "court", "revoke letters granted", ["proof that absentee is alive"], [], "", "", "", [], ""⟩,
        ⟨.effect, "prior acts of personal representative", "remain valid", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "personal representative", "exercise power after revocation", [], ["as provided in section"], "", "", "", [], ""⟩,
        ⟨.duty, "personal representative", "pay claims allowed and proved", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "personal representative", "file account and transfer property", [], [], "within 30 days after revocation", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s117_075 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.exemption, "absentee", "no interest in sold property", [], [], "", "", "", [], ""⟩,
        ⟨.right, "absentee", "proceeds remaining upon estate closing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.right, "absentee", "recover property from distributees", [], [], "five years after distribution; u:purchasers of property", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s117_085 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.permission, "absentee", "be substituted as plaintiff in actions", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "absentee", "be substituted as defendant in actions", ["application by absentee or plaintiff"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s117_095 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.effect, "costs, expenses and charges", "paid out of absentee estate", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "petitioner", "pay costs, expenses and charges", ["petition for administration not granted"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s117_005, c_s117_015, c_s117_025, c_s117_035, c_s117_045, c_s117_055, c_s117_065, c_s117_075, c_s117_085, c_s117_095]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s117_005, c_s117_015, c_s117_025, c_s117_035, c_s117_045, c_s117_055, c_s117_065, c_s117_075, c_s117_085, c_s117_095].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T117.N0
