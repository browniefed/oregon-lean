import UsLaw.Kernel.Norm
import States.OR.Code.T54.S0

namespace States.OR.Rules.Code.T54.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T54.«s54.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T54.«s54.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T54.«s54.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T54.«s54.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T54.«s54.050»
noncomputable abbrev x5 : Sec := States.OR.Code.T54.«s54.060»
noncomputable abbrev x6 : Sec := States.OR.Code.T54.«s54.070»
noncomputable abbrev x7 : Sec := States.OR.Code.T54.«s54.090»
noncomputable abbrev x8 : Sec := States.OR.Code.T54.«s54.100»
noncomputable abbrev x9 : Sec := States.OR.Code.T54.«s54.110»
noncomputable abbrev x10 : Sec := States.OR.Code.T54.«s54.120»
noncomputable abbrev x11 : Sec := States.OR.Code.T54.«s54.130»
noncomputable abbrev x12 : Sec := States.OR.Code.T54.«s54.140»
noncomputable abbrev x13 : Sec := States.OR.Code.T54.«s54.150»
noncomputable abbrev x14 : Sec := States.OR.Code.T54.«s54.160»

noncomputable def c_s54_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.definition, "trial jury", "six persons sworn to try fact issue", [], [], "", "6 persons", "justice courts", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s54_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.duty, "justice", "order officer to summon six prospective jurors", ["jury demanded", "list drawing not required"], [], "", "6 persons", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s54_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.duty, "serving officer", "impartially select qualified persons for jury order", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "serving officer", "serve order with notice of time, place", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "serving officer", "return order with verified certificate of names", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s54_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.duty, "justice", "order officer to summon additional qualified persons", ["insufficient jurors appear or challenges sustained"], [], "", "", "", [], ""⟩,
        ⟨.right, "each party", "exercise three peremptory challenges", [], [], "", "maximum 3 challenges", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s54_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.duty, "prospective juror", "be district inhabitant for three preceding months", [], [], "3 months preceding summons", "", "justice court", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s54_060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "justice of peace", "make annual jury list for district", [], [], "in January or as soon possible", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "justice of peace", "make preliminary jury list by lot", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "jury list sources", "elector registration, transportation records, and representative sources", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.prohibition, "jury list sources", "contain Address Confidentiality Program participant info", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "justice of peace", "need not obtain Address Confidentiality info", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.duty, "justice of peace", "delete known unqualified persons from preliminary list", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "remaining names on preliminary list", "constitute jury list", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "justice of peace", "make preliminary and jury lists electronically", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s54_070 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], true⟩,
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "jury list", "contain names of at least 50 persons", [], [], "", "at least 50 persons", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "jury list", "contain first name, surname, and residence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.duty, "justice of peace", "certify jury list and file in office", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s54_090 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.duty, "justice of peace", "procure and file certified jury list copy", ["not in office when list made"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s54_100 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.duty, "justice of peace", "keep jury box in office", [], ["jury drawn electronically"], "", "", "", [], ""⟩,
        ⟨.duty, "justice of peace", "destroy remaining ballots and deposit new ballots", [], ["jury drawn electronically"], "after jury list is filed", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s54_110 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.duty, "justice court", "draw jury from district jury list", ["jury demanded", "either party requires it"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s54_120 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.duty, "justice", "draw or electronically select 12 ballots", [], [], "", "12 ballots or names", "", [], ""⟩,
        ⟨.duty, "justice", "make and sign list of 12 drawn", [], [], "", "12 names", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s54_130 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.duty, "justice", "destroy ballot or delete name", ["person drawn is dead or nonresident"], [], "", "", "", [], ""⟩,
        ⟨.duty, "justice", "set aside and return ballot or name", ["person absent, unwell, or greatly inconvenienced"], [], "", "", "", [], ""⟩,
        ⟨.effect, "person whose name is drawn", "deemed able to attend and entered", [], ["provided in this section"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s54_140 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.duty, "parties", "select jury by alternately striking three names", [], [], "", "3 names each", "", [], ""⟩,
        ⟨.duty, "justice court", "summon remaining six persons as jurors", [], [], "", "6 jurors", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s54_150 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.duty, "justice court", "insert six jurors' names in summons order", [], [], "", "6 jurors", "", [], ""⟩,
        ⟨.procedure, "justice court", "conduct summoning and formation under statutory manner", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "parties", "take peremptory challenge against selected six jurors", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s54_160 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [], true⟩,
    ⟨⟨x14, "1", some 0⟩, [⟨.penalty, "prospective juror", "punished as for contempt of court", ["fails to attend without valid excuse"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.penalty, "prospective juror", "punished as for contempt of court", ["fails to give attention to matters"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.penalty, "prospective juror", "punished as for contempt of court", ["leaves court without permission in session"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 3⟩, [⟨.penalty, "prospective juror", "punished as for contempt of court", ["fails to complete required jury service"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def all : List Coverage := [c_s54_010, c_s54_020, c_s54_030, c_s54_040, c_s54_050, c_s54_060, c_s54_070, c_s54_090, c_s54_100, c_s54_110, c_s54_120, c_s54_130, c_s54_140, c_s54_150, c_s54_160]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s54_010, c_s54_020, c_s54_030, c_s54_040, c_s54_050, c_s54_060, c_s54_070, c_s54_090, c_s54_100, c_s54_110, c_s54_120, c_s54_130, c_s54_140, c_s54_150, c_s54_160].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T54.N0
