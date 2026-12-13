import UsLaw.Kernel.Norm
import States.OR.Code.T193.S0

namespace States.OR.Rules.Code.T193.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T193.«s193.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T193.«s193.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T193.«s193.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T193.«s193.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T193.«s193.050»
noncomputable abbrev x5 : Sec := States.OR.Code.T193.«s193.060»
noncomputable abbrev x6 : Sec := States.OR.Code.T193.«s193.070»
noncomputable abbrev x7 : Sec := States.OR.Code.T193.«s193.080»
noncomputable abbrev x8 : Sec := States.OR.Code.T193.«s193.090»
noncomputable abbrev x9 : Sec := States.OR.Code.T193.«s193.100»
noncomputable abbrev x10 : Sec := States.OR.Code.T193.«s193.310»
noncomputable abbrev x11 : Sec := States.OR.Code.T193.«s193.320»
noncomputable abbrev x12 : Sec := States.OR.Code.T193.«s193.330»
noncomputable abbrev x13 : Sec := States.OR.Code.T193.«s193.340»
noncomputable abbrev x14 : Sec := States.OR.Code.T193.«s193.350»
noncomputable abbrev x15 : Sec := States.OR.Code.T193.«s193.360»

noncomputable def c_s193_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "bona fide subscriber", "paid subscriber for 12 uninterrupted months", [], [], "12 months", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "digital newspaper", "online newspaper similarly formatted and archivable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [], true⟩,
    ⟨⟨x0, "3/a", some 3⟩, [⟨.definition, "newspaper", "circulated in print or digital format", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/b", some 4⟩, [⟨.definition, "newspaper", "consistent coverage with 25 percent local news", [], [], "", "at least 25 percent", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/c", some 5⟩, [⟨.definition, "newspaper", "published in English for local legal news", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/d", some 6⟩, [⟨.definition, "newspaper", "four pages five columns 14 inches deep", [], [], "", "4 pages; 5 columns; 14 inches", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/e/A", some 8⟩, [⟨.definition, "newspaper", "bona fide subscribers exceed half total distribution", [], ["subparagraph B"], "", "more than half", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/e/B", some 9⟩, [⟨.exemption, "newspaper", "subparagraph A does not apply", [], [], "up to 12 months; cessation of suit. paper", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/f/A", some 11⟩, [⟨.definition, "newspaper", "published uninterruptedly weekly for 12 months", [], ["subparagraph B", "disruptions up to 120 days"], "12 consecutive months; 120 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/f/B", some 12⟩, [⟨.exemption, "newspaper", "subparagraph A does not apply", [], [], "up to 12 months; cessation of suit. paper", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 8, some 9, some 11, some 12]⟩

noncomputable def c_s193_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.duty, "party giving notice", "publish public notice in qualified newspaper", [], [], "", "", "county, city, or jurisdiction of proceeding", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.duty, "party giving notice", "publish in newspaper best suited for notice", ["only one newspaper required", "multiple qualify"], [], "", "", "", [], ""⟩,
        ⟨.permission, "moving party", "publish notice in multiple newspapers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [], true⟩,
    ⟨⟨x1, "3/a", some 3⟩, [⟨.duty, "party giving notice", "publish in newspaper nearest jurisdiction", ["no newspaper published in jurisdiction"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/b", some 4⟩, [⟨.duty, "party giving notice", "publish in qualified periodic local publication", ["no newspaper published in jurisdiction"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 5⟩, [⟨.duty, "moving party", "publish in paper or publication most effective", ["multiple qualify under subsection (3)"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s193_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.duty, "irrigation or road district", "publish legal notices in newspaper within district", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "irrigation or road district", "publish in nearest newspaper to district", ["no newspaper in district"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s193_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.effect, "weekday publication", "complies fully with statutory daily publication requirement", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s193_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.permission, "person giving notice", "give notice by telegraph", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "telegraph company", "deliver dispatch to entitled person or agent", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "notice by telegraph", "constitutes actual notice", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s193_060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.procedure, "person giving notice", "compute publication time excluding first day", [], [], "", "", "include event day or completion day", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s193_070 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.permission, "specified newspaper agent", "make proof of publication by affidavit", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "specified newspaper agent", "use ORCP 7 F(2)(b) form and annex copy", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s193_080 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.permission, "party", "file affidavit with clerk of court", ["proceeding pending in court"], [], "", "", "", [], ""⟩,
        ⟨.permission, "party", "file affidavit with county clerk", ["not made in court proceeding"], [], "", "", "", [], ""⟩,
        ⟨.effect, "original or certified copy", "primary evidence of stated facts", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s193_090 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.effect, "publication rate", "capped at open display advertising rate", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "newspaper", "grant customary discounts or contractual rates", ["jurisdiction fulfills qualifying requirements"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "person authorizing publication", "determine published size for reasonable ease in reading", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "newspaper", "typeset notice in regular classified size or larger", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s193_100 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.procedure, "state", "pay publication charges under ORS 293.295 to 293.462", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Administrative Services", "draw warrant on State Treasurer specifying account", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "pay warrant like other appropriations", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s193_310 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [], true⟩,
    ⟨⟨x10, "1", some 0⟩, [⟨.definition, "Broadcast", "transmission of information by radio or television", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.definition, "Notice", "notice required by law to be published", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.definition, "Station", "commercial radio or television station FCC-licensed", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s193_320 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.power, "public officer", "supplement notice with radio or television broadcast", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.duty, "public agency", "broadcast only via stations covering required county", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s193_330 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.prohibition, "station", "name candidate for elective office in broadcast", [], [], "at time of broadcast", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.duty, "station", "retain copy or transcription of broadcast text", [], [], "six months after broadcast", "", "", [], ""⟩,
        ⟨.right, "public", "inspect broadcast copy or transcript at reasonable times", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s193_340 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.procedure, "specified station personnel", "prove broadcast by statutory form affidavit", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s193_350 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.duty, "public officials", "select stations best assuring effective publicity", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s193_360 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.procedure, "state", "pay broadcast charges under ORS 293.295 to 293.462", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Administrative Services", "draw warrant on State Treasurer specifying account", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "pay warrant like other state amounts", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s193_010, c_s193_020, c_s193_030, c_s193_040, c_s193_050, c_s193_060, c_s193_070, c_s193_080, c_s193_090, c_s193_100, c_s193_310, c_s193_320, c_s193_330, c_s193_340, c_s193_350, c_s193_360]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s193_010, c_s193_020, c_s193_030, c_s193_040, c_s193_050, c_s193_060, c_s193_070, c_s193_080, c_s193_090, c_s193_100, c_s193_310, c_s193_320, c_s193_330, c_s193_340, c_s193_350, c_s193_360].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T193.N0
