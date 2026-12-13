import UsLaw.Kernel.Norm
import States.OR.Code.T201.S0

namespace States.OR.Rules.Code.T201.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T201.«s201.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T201.«s201.010»
noncomputable abbrev x2 : Sec := States.OR.Code.T201.«s201.020»
noncomputable abbrev x3 : Sec := States.OR.Code.T201.«s201.030»
noncomputable abbrev x4 : Sec := States.OR.Code.T201.«s201.040»
noncomputable abbrev x5 : Sec := States.OR.Code.T201.«s201.050»
noncomputable abbrev x6 : Sec := States.OR.Code.T201.«s201.060»
noncomputable abbrev x7 : Sec := States.OR.Code.T201.«s201.070»
noncomputable abbrev x8 : Sec := States.OR.Code.T201.«s201.080»
noncomputable abbrev x9 : Sec := States.OR.Code.T201.«s201.090»
noncomputable abbrev x10 : Sec := States.OR.Code.T201.«s201.100»
noncomputable abbrev x11 : Sec := States.OR.Code.T201.«s201.105»
noncomputable abbrev x12 : Sec := States.OR.Code.T201.«s201.110»
noncomputable abbrev x13 : Sec := States.OR.Code.T201.«s201.120»
noncomputable abbrev x14 : Sec := States.OR.Code.T201.«s201.130»
noncomputable abbrev x15 : Sec := States.OR.Code.T201.«s201.140»
noncomputable abbrev x16 : Sec := States.OR.Code.T201.«s201.150»
noncomputable abbrev x17 : Sec := States.OR.Code.T201.«s201.160»
noncomputable abbrev x18 : Sec := States.OR.Code.T201.«s201.170»
noncomputable abbrev x19 : Sec := States.OR.Code.T201.«s201.180»
noncomputable abbrev x20 : Sec := States.OR.Code.T201.«s201.190»
noncomputable abbrev x21 : Sec := States.OR.Code.T201.«s201.200»
noncomputable abbrev x22 : Sec := States.OR.Code.T201.«s201.210»
noncomputable abbrev x23 : Sec := States.OR.Code.T201.«s201.220»
noncomputable abbrev x24 : Sec := States.OR.Code.T201.«s201.230»
noncomputable abbrev x25 : Sec := States.OR.Code.T201.«s201.240»
noncomputable abbrev x26 : Sec := States.OR.Code.T201.«s201.250»
noncomputable abbrev x27 : Sec := States.OR.Code.T201.«s201.260»
noncomputable abbrev x28 : Sec := States.OR.Code.T201.«s201.270»
noncomputable abbrev x29 : Sec := States.OR.Code.T201.«s201.280»
noncomputable abbrev x30 : Sec := States.OR.Code.T201.«s201.290»
noncomputable abbrev x31 : Sec := States.OR.Code.T201.«s201.300»
noncomputable abbrev x32 : Sec := States.OR.Code.T201.«s201.310»
noncomputable abbrev x33 : Sec := States.OR.Code.T201.«s201.320»
noncomputable abbrev x34 : Sec := States.OR.Code.T201.«s201.330»
noncomputable abbrev x35 : Sec := States.OR.Code.T201.«s201.340»
noncomputable abbrev x36 : Sec := States.OR.Code.T201.«s201.350»
noncomputable abbrev x37 : Sec := States.OR.Code.T201.«s201.360»
noncomputable abbrev x38 : Sec := States.OR.Code.T201.«s201.370»

noncomputable def c_s201_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.definition, "boundary of the state", "boundary described in 1859 Act and compact", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s201_010 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], true⟩,
    ⟨⟨x1, "1", some 0⟩, [⟨.effect, "Baker County", "boundary set by described channel and lines", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.effect, "Baker County", "boundary set by described township lines", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s201_020 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.effect, "Benton County boundary", "defined by course from Willamette River", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.effect, "Benton County boundary", "defined by course from Lincoln boundary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c", some 3⟩, [⟨.effect, "Benton County boundary", "southern boundary defined by specified course", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 4⟩, [⟨.definition, "middle of Willamette River", "middle as existing on January 8, 2003", [], [], "", "", "Linn and Benton boundary", [], ""⟩,
        ⟨.power, "affected county surveyors", "further identify boundary using coordinates", [], [], "", "", "Linn and Benton boundary", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s201_030 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], true⟩,
    ⟨⟨x3, "1", some 0⟩, [⟨.effect, "Clackamas County boundary", "includes described territory and Washington County part", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.effect, "Clackamas County boundary", "includes described Yamhill County territory", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.effect, "Clackamas County boundary", "boundary with Marion County described", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s201_040 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], true⟩,
    ⟨⟨x4, "1", some 0⟩, [⟨.effect, "Clatsop County boundary", "defined by specified courses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.effect, "Tillamook and Clatsop boundary", "is south boundary line of Clatsop", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s201_050 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.effect, "Columbia County boundary", "defined by specified courses", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s201_060 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], true⟩,
    ⟨⟨x6, "1", some 0⟩, [⟨.effect, "Coos and Curry boundary", "defined by specified courses to southeast corner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.effect, "Coos and Douglas boundary", "defined by specified courses to southeast corner", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s201_070 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.effect, "Crook County boundary", "defined by specified courses", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s201_080 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.effect, "Curry County boundary", "defined by specified courses", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s201_090 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.effect, "Deschutes County boundary", "defined by specified courses", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s201_100 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.effect, "Douglas County", "southern boundary defined", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s201_105 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.effect, "Douglas County", "transfers described Coos County parcel into county", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s201_110 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.effect, "Gilliam County", "county boundary defined", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s201_120 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.effect, "Grant County", "county boundary defined", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s201_130 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.effect, "Harney County", "county boundary defined", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s201_140 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.effect, "Hood River County", "county boundary defined", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s201_150 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [], true⟩,
    ⟨⟨x16, "1", some 0⟩, [⟨.effect, "Jackson County", "boundary defined under original act", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.effect, "Jackson County", "boundary defined under subsequent act", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s201_160 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.effect, "Jefferson County", "county boundary defined", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s201_170 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.effect, "Josephine County", "county boundary defined", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s201_180 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.effect, "Klamath County", "county boundary defined", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s201_190 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.effect, "Lake County", "county boundary defined", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s201_200 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], true⟩,
    ⟨⟨x21, "1/a", some 1⟩, [⟨.definition, "Lane County boundary", "area south of Linn, east of Umpqua", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/b", some 2⟩, [⟨.definition, "Lane County southern boundary", "surveyed line to Pacific Ocean", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/c", some 3⟩, [⟨.definition, "Lane County boundary segment", "surveyed tract containing 120 acres", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 4⟩, [⟨.definition, "Willamette River", "middle of river on January 8, 2003", [], [], "", "", "Linn and Lane County boundary", [], ""⟩,
        ⟨.permission, "county surveyors", "further identify boundary using coordinates", [], [], "", "", "Linn and Lane County boundary", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s201_210 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.definition, "Lincoln County boundary", "surveyed line from Siletz Reservation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s201_220 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], true⟩,
    ⟨⟨x23, "1/a", some 1⟩, [⟨.definition, "Linn County boundary", "portion south of Marion, east of Benton", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b", some 2⟩, [⟨.definition, "Linn County southern boundary", "surveyed line to Cascade summit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 3⟩, [⟨.definition, "Willamette River", "middle of river on January 8, 2003", [], [], "", "", "Linn and Lane County boundary", [], ""⟩,
        ⟨.permission, "county surveyors", "further identify boundary using coordinates", [], [], "", "", "Linn and Lane County boundary", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s201_230 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.definition, "Malheur County boundary", "surveyed line from state south boundary", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s201_240 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [], true⟩,
    ⟨⟨x25, "1/a", some 1⟩, [⟨.definition, "Marion and Yamhill boundary", "channel of Willamette River on June 22, 1981", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "east side land", "part of Marion County", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/b", some 2⟩, [⟨.definition, "Marion and Linn boundary", "Santiam, north fork, Whitewater to Cascades", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 3⟩, [⟨.definition, "rivers or creeks", "middle of waterway on January 8, 2003", [], [], "", "", "Linn and Marion County boundary", [], ""⟩,
        ⟨.permission, "county surveyors", "further identify boundary using coordinates", [], [], "", "", "Linn and Marion County boundary", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s201_250 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.definition, "Morrow County boundary", "surveyed line from state boundary to beginning", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s201_260 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [], true⟩,
    ⟨⟨x27, "1", some 0⟩, [⟨.effect, "Multnomah County boundary", "runs as described in subsection (1)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.effect, "Multnomah County boundary", "includes territory described in subsection (2)", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s201_270 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.effect, "Polk County boundary", "runs as described in subsection (1)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.definition, "reference to Willamette River", "center of main channel on 2003-01-08", [], [], "", "", "between Linn and Polk Counties", [], ""⟩,
        ⟨.permission, "affected county surveyors", "further identify river boundary with coordinates", [], [], "", "", "between Linn and Polk Counties", [], ""⟩,
        ⟨.duty, "appropriate counties", "file boundary coordinates with assessors and DOR", [], [], "", "", "between Linn and Polk Counties", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s201_280 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.effect, "Sherman County boundary", "runs as described in section", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s201_290 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.effect, "Tillamook County boundary", "runs as described in section", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s201_300 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [], true⟩,
    ⟨⟨x31, "1", some 0⟩, [⟨.effect, "Umatilla County boundary", "runs from state boundary to Union County", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.effect, "boundary between Umatilla, Wallowa, Union", "runs as described in subsection (2)", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s201_310 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.effect, "Union County boundary", "runs as described in section", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s201_320 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [], true⟩,
    ⟨⟨x33, "1", some 0⟩, [⟨.effect, "Wallowa County boundary", "runs as described in subsection (1)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [⟨.effect, "Wallowa County western and southern boundaries", "are eastern and northern adjacent county boundaries", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s201_330 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [⟨.effect, "Wasco County boundary", "described by metes and bounds", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s201_340 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [⟨.effect, "Washington County boundary", "described by metes and bounds", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s201_350 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.effect, "Wheeler County boundary", "described by metes and bounds", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s201_360 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [], true⟩,
    ⟨⟨x37, "1", some 0⟩, [⟨.effect, "Yamhill County boundary", "described by metes and bounds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 1⟩, [⟨.effect, "Yamhill and Washington Counties boundary", "described by survey lines", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3", some 2⟩, [⟨.effect, "Yamhill and Tillamook Counties boundary", "described by survey lines", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s201_370 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [⟨.effect, "ocean-bordering counties", "boundaries extend to state western boundary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [⟨.procedure, "counties and state", "ocean resources planning follows ORS 196.405-196.515", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s201_005, c_s201_010, c_s201_020, c_s201_030, c_s201_040, c_s201_050, c_s201_060, c_s201_070, c_s201_080, c_s201_090, c_s201_100, c_s201_105, c_s201_110, c_s201_120, c_s201_130, c_s201_140, c_s201_150, c_s201_160, c_s201_170, c_s201_180, c_s201_190, c_s201_200, c_s201_210, c_s201_220, c_s201_230, c_s201_240, c_s201_250, c_s201_260, c_s201_270, c_s201_280, c_s201_290, c_s201_300, c_s201_310, c_s201_320, c_s201_330, c_s201_340, c_s201_350, c_s201_360, c_s201_370]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s201_005, c_s201_010, c_s201_020, c_s201_030, c_s201_040, c_s201_050, c_s201_060, c_s201_070, c_s201_080, c_s201_090, c_s201_100, c_s201_105, c_s201_110, c_s201_120, c_s201_130, c_s201_140, c_s201_150, c_s201_160, c_s201_170, c_s201_180, c_s201_190, c_s201_200, c_s201_210, c_s201_220, c_s201_230, c_s201_240, c_s201_250, c_s201_260, c_s201_270, c_s201_280, c_s201_290, c_s201_300, c_s201_310, c_s201_320, c_s201_330, c_s201_340, c_s201_350, c_s201_360, c_s201_370].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T201.N0
