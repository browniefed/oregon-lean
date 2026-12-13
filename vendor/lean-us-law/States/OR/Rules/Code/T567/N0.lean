import UsLaw.Kernel.Norm
import States.OR.Code.T567.S0

namespace States.OR.Rules.Code.T567.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T567.«s567.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T567.«s567.010»
noncomputable abbrev x2 : Sec := States.OR.Code.T567.«s567.015»
noncomputable abbrev x3 : Sec := States.OR.Code.T567.«s567.020»
noncomputable abbrev x4 : Sec := States.OR.Code.T567.«s567.205»
noncomputable abbrev x5 : Sec := States.OR.Code.T567.«s567.210»
noncomputable abbrev x6 : Sec := States.OR.Code.T567.«s567.215»
noncomputable abbrev x7 : Sec := States.OR.Code.T567.«s567.220»
noncomputable abbrev x8 : Sec := States.OR.Code.T567.«s567.230»
noncomputable abbrev x9 : Sec := States.OR.Code.T567.«s567.235»
noncomputable abbrev x10 : Sec := States.OR.Code.T567.«s567.240»
noncomputable abbrev x11 : Sec := States.OR.Code.T567.«s567.325»
noncomputable abbrev x12 : Sec := States.OR.Code.T567.«s567.330»
noncomputable abbrev x13 : Sec := States.OR.Code.T567.«s567.355»
noncomputable abbrev x14 : Sec := States.OR.Code.T567.«s567.360»
noncomputable abbrev x15 : Sec := States.OR.Code.T567.«s567.405»
noncomputable abbrev x16 : Sec := States.OR.Code.T567.«s567.410»
noncomputable abbrev x17 : Sec := States.OR.Code.T567.«s567.430»
noncomputable abbrev x18 : Sec := States.OR.Code.T567.«s567.435»
noncomputable abbrev x19 : Sec := States.OR.Code.T567.«s567.455»
noncomputable abbrev x20 : Sec := States.OR.Code.T567.«s567.475»
noncomputable abbrev x21 : Sec := States.OR.Code.T567.«s567.480»
noncomputable abbrev x22 : Sec := States.OR.Code.T567.«s567.505»
noncomputable abbrev x23 : Sec := States.OR.Code.T567.«s567.510»
noncomputable abbrev x24 : Sec := States.OR.Code.T567.«s567.515»
noncomputable abbrev x25 : Sec := States.OR.Code.T567.«s567.520»
noncomputable abbrev x26 : Sec := States.OR.Code.T567.«s567.575»
noncomputable abbrev x27 : Sec := States.OR.Code.T567.«s567.580»

noncomputable def c_s567_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.power, "Oregon State University", "construct greenhouse facilities for seed potato testing", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "experiment station", "control and manage greenhouse facilities", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s567_010 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.establishment, "General Fund", "separate account for ORS 567.005 greenhouse facilities", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Higher Education Coordinating Commission", "moneys continuously appropriated for university distribution", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s567_015 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.duty, "individual growers", "pay greenhouse operating costs in agreed amounts", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Oregon State University", "grower payments deposited and used for operations", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s567_020 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.permission, "Oregon State University", "use greenhouse facilities for advantageous agricultural purposes", ["not being used for seed potato testing"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s567_205 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.establishment, "experiment station", "established to investigate useful plants on dry lands", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.duty, "Oregon State University and USDA", "locate station on selected dry lands", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s567_210 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.duty, "Oregon State University", "manage and control station as branch station", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s567_215 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], true⟩,
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "persons in charge of farm", "secure seeds and record growth yield composition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "persons in charge of farm", "investigate soil treatment methods for water conservation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.duty, "persons in charge of farm", "investigate grazing possibilities on seeded dry lands", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [⟨.power, "persons in charge of farm", "undertake other experiments for dry land reclamation", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s567_220 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.duty, "Oregon State University", "prepare publish and distribute free annual reports", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "cost of publication and distribution", "deemed part of general station expense", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s567_230 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.power, "county court", "acquire site for station by purchase or lease", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "county court", "pay purchase price from general county funds", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "county court", "lease site to Oregon and pay rent", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s567_235 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.duty, "county court", "place required buildings and improvements on land", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "county court", "pay improvement expenses like purchase or rent", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s567_240 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.power, "county court", "sell station property upon discontinuance", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county court", "return sale proceeds to county general fund", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s567_325 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.power, "Oregon State University", "cooperate and contract with federal government", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s567_330 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.duty, "Oregon State University", "prepare publish and distribute free biennial reports", [], [], "at least once every two years", "", "", [], ""⟩,
        ⟨.effect, "cost of publication and distribution", "deemed part of general station expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s567_355 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.power, "director of experiment stations", "conduct experimental and demonstration work east of Cascades", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "director of experiment stations", "conduct work through nurseries and proper means", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s567_360 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.power, "director of experiment stations", "conduct crop rotation experiments in Umatilla County", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s567_405 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.establishment, "agricultural experiment station", "established and located in Harney County", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s567_410 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.duty, "Oregon State University", "control and manage Harney County station", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s567_430 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.duty, "Oregon State University", "prepare publish and distribute free biennial reports", [], [], "at least once every two years", "", "", [], ""⟩,
        ⟨.effect, "cost of publication and distribution", "deemed part of general station expense", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s567_435 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.power, "director of experiment station", "cooperate and enter agreements for Harney station", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s567_455 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.establishment, "Mid-Columbia Experiment Station", "established in Hood River and Wasco Counties", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s567_475 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.duty, "Oregon State University", "prepare publish and distribute free biennial reports", [], [], "once every two years", "", "", [], ""⟩,
        ⟨.effect, "cost of publication and distribution", "deemed part of general station expense", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s567_480 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.power, "Oregon State University", "cooperate and contract with USDA for station", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s567_505 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.establishment, "branch agricultural experiment station", "established in southern Oregon", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s567_510 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.duty, "Oregon State University", "manage and control southern Oregon station", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s567_515 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.duty, "Oregon State University", "prepare publish and distribute free biennial reports", [], [], "at least once every two years", "", "", [], ""⟩,
        ⟨.effect, "cost of publication and distribution", "deemed part of general station expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s567_520 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.power, "Oregon State University", "cooperate and contract with federal government", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s567_575 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.power, "Oregon State University", "use station revenues for improvements and experiments", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s567_580 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.duty, "Oregon State University", "exclusively manage and control station", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s567_005, c_s567_010, c_s567_015, c_s567_020, c_s567_205, c_s567_210, c_s567_215, c_s567_220, c_s567_230, c_s567_235, c_s567_240, c_s567_325, c_s567_330, c_s567_355, c_s567_360, c_s567_405, c_s567_410, c_s567_430, c_s567_435, c_s567_455, c_s567_475, c_s567_480, c_s567_505, c_s567_510, c_s567_515, c_s567_520, c_s567_575, c_s567_580]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s567_005, c_s567_010, c_s567_015, c_s567_020, c_s567_205, c_s567_210, c_s567_215, c_s567_220, c_s567_230, c_s567_235, c_s567_240, c_s567_325, c_s567_330, c_s567_355, c_s567_360, c_s567_405, c_s567_410, c_s567_430, c_s567_435, c_s567_455, c_s567_475, c_s567_480, c_s567_505, c_s567_510, c_s567_515, c_s567_520, c_s567_575, c_s567_580].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T567.N0
