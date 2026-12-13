import UsLaw.Kernel.Norm
import States.OR.Code.T272.S0

namespace States.OR.Rules.Code.T272.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T272.«s272.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T272.«s272.015»
noncomputable abbrev x2 : Sec := States.OR.Code.T272.«s272.020»
noncomputable abbrev x3 : Sec := States.OR.Code.T272.«s272.030»
noncomputable abbrev x4 : Sec := States.OR.Code.T272.«s272.033»
noncomputable abbrev x5 : Sec := States.OR.Code.T272.«s272.036»
noncomputable abbrev x6 : Sec := States.OR.Code.T272.«s272.040»
noncomputable abbrev x7 : Sec := States.OR.Code.T272.«s272.050»
noncomputable abbrev x8 : Sec := States.OR.Code.T272.«s272.060»
noncomputable abbrev x9 : Sec := States.OR.Code.T272.«s272.070»
noncomputable abbrev x10 : Sec := States.OR.Code.T272.«s272.075»
noncomputable abbrev x11 : Sec := States.OR.Code.T272.«s272.085»

noncomputable def c_s272_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.power, "United States agent", "enter examine and select land", ["necessary for Congressional public improvement"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "United States agent", "condemn land under ORS chapter 35", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s272_015 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.power, "officers of this state", "execute state civil or criminal process", [], [], "", "", "lands acquired by United States", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s272_020 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.power, "Governor", "convey title and cede jurisdiction", [], [], "", "maximum 10 acres per tract", "aid to navigation site", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s272_030 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.permission, "United States", "acquire lands for public buildings", [], [], "", "", "", [], ""⟩,
        ⟨.power, "United States", "enter and occupy acquired lands", [], [], "", "", "", [], ""⟩,
        ⟨.right, "United States", "exclusive jurisdiction over acquired lands", [], ["subject to ORS 272.015"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s272_033 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.effect, "exclusive jurisdiction over Fort Stevens", "ceded to United States", [], ["subject to ORS 272.015"], "", "", "Fort Stevens, Clatsop County", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s272_036 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.permission, "United States", "acquire Oregon City canal premises", [], [], "", "", "", [], ""⟩,
        ⟨.power, "United States", "enter, use and occupy premises", [], [], "", "", "", [], ""⟩,
        ⟨.right, "United States", "exclusive jurisdiction over premises", [], ["subject to ORS 272.015"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s272_040 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.permission, "United States", "acquire lands for national forests", [], ["ORS 272.050"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [], true⟩,
    ⟨⟨x6, "2/a", some 2⟩, [⟨.effect, "State of Oregon", "retains concurrent jurisdiction to execute process", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b", some 3⟩, [⟨.effect, "State of Oregon", "retains concurrent jurisdiction to tax persons, corporations, property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/c", some 4⟩, [⟨.effect, "State of Oregon", "retains concurrent jurisdiction for ORS 376.505-540", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s272_050 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.effect, "ORS 272.040 acquisition", "contingent on county governing body consent", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "county governing body", "give consent by order in records", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county governing body", "transmit certified copy to State Forester", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s272_060 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.permission, "United States", "acquire lands and waters for bird refuges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.effect, "State of Oregon", "retains civil and criminal jurisdiction", [], ["punishment of offenses against US"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.purpose, "section 272.060", "not interfere with state bird laws", [], ["laws permitting what federal forbids"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s272_070 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.effect, "exclusive jurisdiction over park", "ceded to United States", [], [], "", "", "Crater Lake National Park", [], ""⟩], true⟩,
    ⟨⟨x9, "1", some 0⟩, [⟨.right, "State of Oregon", "serve civil or criminal process in park", [], [], "", "", "actions outside park", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.right, "State of Oregon", "tax persons, corporations, franchises and property", [], [], "", "", "lands included in park", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s272_075 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.effect, "jurisdiction over correctional institution", "ceded to United States", [], [], "", "", "Sheridan Federal Correctional Institution", [], ""⟩,
        ⟨.effect, "State of Oregon", "reserves concurrent criminal and civil jurisdiction", [], [], "", "", "within correctional institution", [], ""⟩,
        ⟨.right, "State of Oregon", "serve civil or criminal process", [], [], "", "", "within correctional institution", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s272_085 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "State Treasurer", "credit federal land sale proceeds to fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Five Percent US Land Sales Fund", "continuously appropriated except county distribution charge", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Department of Administrative Services", "distribute net amount to counties", [], [], "", "deduct 60 cents per county", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.duty, "recipient county", "use distributed moneys for roads and bridges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.appropriation, "distribution charges", "continuously appropriated to department for administration", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def all : List Coverage := [c_s272_010, c_s272_015, c_s272_020, c_s272_030, c_s272_033, c_s272_036, c_s272_040, c_s272_050, c_s272_060, c_s272_070, c_s272_075, c_s272_085]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s272_010, c_s272_015, c_s272_020, c_s272_030, c_s272_033, c_s272_036, c_s272_040, c_s272_050, c_s272_060, c_s272_070, c_s272_075, c_s272_085].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T272.N0
