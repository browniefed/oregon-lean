import UsLaw.Kernel.Norm
import States.OR.Code.T5.S0

namespace States.OR.Rules.Code.T5.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T5.«s5.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T5.«s5.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T5.«s5.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T5.«s5.060»
noncomputable abbrev x4 : Sec := States.OR.Code.T5.«s5.080»
noncomputable abbrev x5 : Sec := States.OR.Code.T5.«s5.090»
noncomputable abbrev x6 : Sec := States.OR.Code.T5.«s5.100»
noncomputable abbrev x7 : Sec := States.OR.Code.T5.«s5.105»
noncomputable abbrev x8 : Sec := States.OR.Code.T5.«s5.110»
noncomputable abbrev x9 : Sec := States.OR.Code.T5.«s5.120»
noncomputable abbrev x10 : Sec := States.OR.Code.T5.«s5.125»

noncomputable def c_s5_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.procedure, "county judge", "hold county court", [], ["transacting county business"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s5_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.effect, "county court", "has juvenile court jurisdiction", [], ["jurisdiction transferred by law"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s5_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.duty, "county court judge", "grant preliminary injunctions or orders", [], [], "", "", "circuit court suit in county", [], ""⟩,
        ⟨.procedure, "county court judge", "make injunction returnable to circuit court", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s5_060 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.procedure, "county court", "hold term on first Monday monthly", [], [], "first Monday monthly; 10 a.m.", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s5_080 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.procedure, "county court", "certify proceeding where judge interested", [], ["ORS 111.115"], "", "", "", [], ""⟩,
        ⟨.procedure, "circuit court", "proceed as upon appeal", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s5_090 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.power, "circuit judge", "perform county judge judicial functions", ["county judge incapacitated, absent, or vacant"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.power, "county judge", "exercise judicial powers in another county", ["vacancy, absence, incapacity or disqualification"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x5, "2/b", some 3⟩, [], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s5_100 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [⟨.procedure, "county court", "docket and dispose judicial business first", [], [], "each term", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [⟨.procedure, "county court", "docket and dispose county business second", [], [], "each term", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 3⟩, [⟨.duty, "county court", "keep proceedings and records in separate books", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s5_105 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.definition, "records of the county courts", "a register and a judgment docket", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s5_110 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.definition, "county court trial jury", "six persons drawn by lot and sworn", [], [], "", "6 persons", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s5_120 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.right, "party to judicial proceeding", "appeal county court judgment to circuit court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.right, "party", "appeal circuit court determinative order to Court of Appeals", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s5_125 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [], true⟩,
    ⟨⟨x10, "1", some 0⟩, [⟨.appropriation, "county clerk", "charge $4 for judgment docket transcription", [], [], "", "$4", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.appropriation, "county clerk", "charge $4 for filing judgment transcript", [], [], "", "$4", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.appropriation, "county clerk", "charge $25 for foreign judgment filing", [], [], "", "$25", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 3⟩, [⟨.appropriation, "county clerk", "charge $3 per execution or garnishment writ", [], [], "", "$3", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5", some 4⟩, [⟨.appropriation, "county clerk", "charge $3.75 for satisfaction certificate", [], [], "", "$3.75", "", [], ""⟩], true⟩,
    ⟨⟨x10, "6", some 5⟩, [⟨.appropriation, "county clerk", "charge fees under ORS 205.320", [], [], "", "", "services not enumerated", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def all : List Coverage := [c_s5_010, c_s5_020, c_s5_030, c_s5_060, c_s5_080, c_s5_090, c_s5_100, c_s5_105, c_s5_110, c_s5_120, c_s5_125]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s5_010, c_s5_020, c_s5_030, c_s5_060, c_s5_080, c_s5_090, c_s5_100, c_s5_105, c_s5_110, c_s5_120, c_s5_125].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T5.N0
