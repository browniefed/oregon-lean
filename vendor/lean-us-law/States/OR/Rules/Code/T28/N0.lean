import UsLaw.Kernel.Norm
import States.OR.Code.T28.S0

namespace States.OR.Rules.Code.T28.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T28.«s28.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T28.«s28.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T28.«s28.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T28.«s28.050»
noncomputable abbrev x4 : Sec := States.OR.Code.T28.«s28.060»
noncomputable abbrev x5 : Sec := States.OR.Code.T28.«s28.070»
noncomputable abbrev x6 : Sec := States.OR.Code.T28.«s28.080»
noncomputable abbrev x7 : Sec := States.OR.Code.T28.«s28.090»
noncomputable abbrev x8 : Sec := States.OR.Code.T28.«s28.100»
noncomputable abbrev x9 : Sec := States.OR.Code.T28.«s28.110»
noncomputable abbrev x10 : Sec := States.OR.Code.T28.«s28.120»
noncomputable abbrev x11 : Sec := States.OR.Code.T28.«s28.130»
noncomputable abbrev x12 : Sec := States.OR.Code.T28.«s28.140»
noncomputable abbrev x13 : Sec := States.OR.Code.T28.«s28.150»
noncomputable abbrev x14 : Sec := States.OR.Code.T28.«s28.160»
noncomputable abbrev x15 : Sec := States.OR.Code.T28.«s28.200»
noncomputable abbrev x16 : Sec := States.OR.Code.T28.«s28.205»
noncomputable abbrev x17 : Sec := States.OR.Code.T28.«s28.210»
noncomputable abbrev x18 : Sec := States.OR.Code.T28.«s28.215»
noncomputable abbrev x19 : Sec := States.OR.Code.T28.«s28.220»
noncomputable abbrev x20 : Sec := States.OR.Code.T28.«s28.225»
noncomputable abbrev x21 : Sec := States.OR.Code.T28.«s28.230»
noncomputable abbrev x22 : Sec := States.OR.Code.T28.«s28.235»
noncomputable abbrev x23 : Sec := States.OR.Code.T28.«s28.240»
noncomputable abbrev x24 : Sec := States.OR.Code.T28.«s28.245»
noncomputable abbrev x25 : Sec := States.OR.Code.T28.«s28.250»
noncomputable abbrev x26 : Sec := States.OR.Code.T28.«s28.255»

noncomputable def c_s28_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.power, "courts of record", "declare rights status and legal relations", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "action or proceeding", "not objectionable because declaratory judgment sought", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "declarations", "have force and effect of judgment", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s28_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.right, "interested or affected person", "obtain declaration of rights status relations", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s28_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.permission, "court", "construe contract before or after breach", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s28_050 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.effect, "ORS 28.010 28.020 28.030", "does not restrict general declaratory powers", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s28_060 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.power, "court", "refuse declaratory judgment not terminating controversy", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s28_070 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.right, "party", "appeal or review orders and judgments", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s28_080 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.power, "court", "grant further relief based on declaration", ["necessary or proper"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "party", "apply by petition for further relief", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "require adverse party to show cause", ["application deemed sufficient"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s28_090 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.procedure, "court", "try issue of fact as in actions", ["fact issue involved"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s28_100 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.power, "court", "award costs as equitable and just", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s28_110 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.duty, "party", "make all interested persons parties", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "declaration", "shall not prejudice nonparties", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "party", "make affected municipality a party", ["validity of municipal enactment involved"], [], "", "", "", [], ""⟩,
        ⟨.duty, "party", "serve Attorney General with proceeding copy", ["enactment alleged unconstitutional"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s28_120 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.purpose, "chapter", "settle and afford relief from uncertainty", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "chapter", "is remedial and liberally construed", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s28_130 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.definition, "person", "individual partnership company association or corporation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s28_140 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.effect, "provisions of chapter", "independent and severable", [], ["ORS 28.010 and 28.020"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s28_150 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.effect, "chapter", "interpreted to make uniform state laws", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s28_160 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.other, "chapter", "cited as Uniform Declaratory Judgments Act", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s28_200 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.power, "Supreme Court", "answer certified questions of law", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s28_205 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.procedure, "certifying courts", "invoke ORS 28.200 to 28.255", [], [], "", "", "own motion or party motion", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s28_210 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [], true⟩,
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "certifying court", "set forth questions to be answered", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.duty, "certifying court", "set forth relevant facts showing controversy", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s28_215 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.duty, "certifying court", "prepare sign and forward certification order", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Supreme Court", "require filing of record or portions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s28_220 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.effect, "fees and costs", "same as in civil appeals", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "parties", "equally divide fees and costs", [], ["certifying court orders otherwise"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s28_225 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.procedure, "Supreme Court", "follow appellate rules and brief statutes", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s28_230 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.duty, "clerk of Supreme Court", "send written opinion under seal", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s28_235 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.power, "Supreme Court or Court Appeals", "certify questions to highest sister court", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s28_240 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.procedure, "certifying court", "follow receiving state's certification laws", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s28_245 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.effect, "ORS 28.200 to 28.255", "severable if any provision held invalid", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s28_250 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.effect, "ORS 28.200 to 28.255", "construed to make uniform state laws", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s28_255 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.other, "ORS 28.200 to 28.255", "cited as Uniform Certification Questions Act", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s28_010, c_s28_020, c_s28_030, c_s28_050, c_s28_060, c_s28_070, c_s28_080, c_s28_090, c_s28_100, c_s28_110, c_s28_120, c_s28_130, c_s28_140, c_s28_150, c_s28_160, c_s28_200, c_s28_205, c_s28_210, c_s28_215, c_s28_220, c_s28_225, c_s28_230, c_s28_235, c_s28_240, c_s28_245, c_s28_250, c_s28_255]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s28_010, c_s28_020, c_s28_030, c_s28_050, c_s28_060, c_s28_070, c_s28_080, c_s28_090, c_s28_100, c_s28_110, c_s28_120, c_s28_130, c_s28_140, c_s28_150, c_s28_160, c_s28_200, c_s28_205, c_s28_210, c_s28_215, c_s28_220, c_s28_225, c_s28_230, c_s28_235, c_s28_240, c_s28_245, c_s28_250, c_s28_255].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T28.N0
