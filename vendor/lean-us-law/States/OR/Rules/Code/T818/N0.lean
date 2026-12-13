import UsLaw.Kernel.Norm
import States.OR.Code.T818.S0

namespace States.OR.Rules.Code.T818.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T818.«s818.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T818.«s818.012»
noncomputable abbrev x2 : Sec := States.OR.Code.T818.«s818.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T818.«s818.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T818.«s818.050»
noncomputable abbrev x5 : Sec := States.OR.Code.T818.«s818.060»
noncomputable abbrev x6 : Sec := States.OR.Code.T818.«s818.070»
noncomputable abbrev x7 : Sec := States.OR.Code.T818.«s818.080»
noncomputable abbrev x8 : Sec := States.OR.Code.T818.«s818.090»
noncomputable abbrev x9 : Sec := States.OR.Code.T818.«s818.100»
noncomputable abbrev x10 : Sec := States.OR.Code.T818.«s818.105»
noncomputable abbrev x11 : Sec := States.OR.Code.T818.«s818.110»
noncomputable abbrev x12 : Sec := States.OR.Code.T818.«s818.120»
noncomputable abbrev x13 : Sec := States.OR.Code.T818.«s818.130»
noncomputable abbrev x14 : Sec := States.OR.Code.T818.«s818.140»
noncomputable abbrev x15 : Sec := States.OR.Code.T818.«s818.150»
noncomputable abbrev x16 : Sec := States.OR.Code.T818.«s818.160»
noncomputable abbrev x17 : Sec := States.OR.Code.T818.«s818.170»
noncomputable abbrev x18 : Sec := States.OR.Code.T818.«s818.200»
noncomputable abbrev x19 : Sec := States.OR.Code.T818.«s818.205»
noncomputable abbrev x20 : Sec := States.OR.Code.T818.«s818.210»
noncomputable abbrev x21 : Sec := States.OR.Code.T818.«s818.220»
noncomputable abbrev x22 : Sec := States.OR.Code.T818.«s818.225»
noncomputable abbrev x23 : Sec := States.OR.Code.T818.«s818.230»
noncomputable abbrev x24 : Sec := States.OR.Code.T818.«s818.235»
noncomputable abbrev x25 : Sec := States.OR.Code.T818.«s818.240»
noncomputable abbrev x26 : Sec := States.OR.Code.T818.«s818.250»
noncomputable abbrev x27 : Sec := States.OR.Code.T818.«s818.260»
noncomputable abbrev x28 : Sec := States.OR.Code.T818.«s818.270»
noncomputable abbrev x29 : Sec := States.OR.Code.T818.«s818.300»
noncomputable abbrev x30 : Sec := States.OR.Code.T818.«s818.310»
noncomputable abbrev x31 : Sec := States.OR.Code.T818.«s818.320»
noncomputable abbrev x32 : Sec := States.OR.Code.T818.«s818.330»
noncomputable abbrev x33 : Sec := States.OR.Code.T818.«s818.340»
noncomputable abbrev x34 : Sec := States.OR.Code.T818.«s818.350»
noncomputable abbrev x35 : Sec := States.OR.Code.T818.«s818.400»
noncomputable abbrev x36 : Sec := States.OR.Code.T818.«s818.410»
noncomputable abbrev x37 : Sec := States.OR.Code.T818.«s818.420»
noncomputable abbrev x38 : Sec := States.OR.Code.T818.«s818.430»
noncomputable abbrev x39 : Sec := States.OR.Code.T818.«s818.440»
noncomputable abbrev x40 : Sec := States.OR.Code.T818.«s818.450»

noncomputable def c_s818_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.effect, "loaded weight exceeding tables", "exceeds maximum weight limitations", [], ["subsections (4), (5)", "ORS 818.030"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.effect, "vehicle", "exceeds weight if exceeding Table I formula", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "_1", some 1⟩, [⟨.procedure, "Department of Transportation", "determine tire width by tread cross section", [], ["elastic solid or pneumatic tires"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "_1/a", some 2⟩, [⟨.procedure, "Department of Transportation", "measure cross section between wheel flanges", [], [], "", "", "solid tires", [], ""⟩], true⟩,
    ⟨⟨x0, "_1/b", some 3⟩, [⟨.procedure, "Department of Transportation", "tire width is diameter of cross section", [], [], "", "", "pneumatic tires", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 4⟩, [⟨.effect, "vehicle or combination", "exceeds weight if exceeding Table II limits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 5⟩, [⟨.effect, "vehicle or group of axles", "exceeds weight if exceeding lower Table III", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "_2", some 6⟩, [⟨.procedure, "Department of Transportation", "measure distance between axles to nearest foot", [], [], "", "", "Table III Method B", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 7⟩, [⟨.effect, "registered farm vehicle", "exceeds weight if exceeding subsection table", ["field-loaded agricultural products in Malheur County"], ["Interstate 84 or US 95"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "_3", some 8⟩, [⟨.effect, "farm vehicle at unlisted weight", "must comply with subsection (1)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 9⟩, [⟨.effect, "curbside waste or recycling vehicle", "maximum wheel load is sidewall limit", ["front axle", "12.5+ in", "approved"], [], "", "up to 10,000 pounds", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s818_012 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.power, "Department of Transportation", "adopt rules approving tires under ORS 818.010(5)", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "consider damage; reject tires causing excessive damage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "a", some 0⟩, [⟨.prohibition, "person", "drive vehicle exceeding weight limits", [], [], "", "", "highway", [], ""⟩], true⟩,
    ⟨⟨x1, "b", some 1⟩, [⟨.prohibition, "owner", "permit driving vehicle exceeding weight limits", [], [], "", "", "highway", [], ""⟩,
        ⟨.effect, "operation in violation", "prima facie evidence owner caused operation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "b/2", some 2⟩, [⟨.effect, "this section", "subject to exemptions under ORS 818.030", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "b/3", some 3⟩, [⟨.penalty, "violator", "subject to civil liability under ORS 818.410", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "b/4", some 4⟩, [], true⟩,
    ⟨⟨x1, "b/4/a", some 5⟩, [⟨.penalty, "violator", "Class A traffic violation", ["vehicle eligible for variance permit"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "b/4/b", some 6⟩, [⟨.penalty, "violator", "penalties under ORS 818.430 Schedule I", [], ["circumstances in paragraph (a)"], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s818_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.exemption, "vehicle", "ORS 818.020 penalties do not apply", ["operating under section exemption"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.exemption, "any vehicle", "weight limits do not apply", [], [], "", "", "district or corporation property", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.exemption, "any vehicle", "weight limits do not apply", [], [], "", "", "private property or federal agreement road", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.exemption, "government equipment", "weight limits do not apply", ["used in highway repair at site"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.exemption, "mass transit vehicles", "weight limits do not apply", ["weight approved by road authority"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 4⟩, [⟨.permission, "garbage single-axle vehicle", "have single-axle weight up to 22,000 pounds", [], [], "", "22000 lbs", "", [], ""⟩,
        ⟨.duty, "garbage single-axle vehicle", "comply with Table II weight limits", ["unladen or on interstate highway"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6", some 5⟩, [⟨.exemption, "any vehicle", "weight limitations not applicable", [], [], "", "", "modified under ORS 810.060", [], ""⟩], true⟩,
    ⟨⟨x2, "7", some 6⟩, [⟨.duty, "variance permit holder", "comply with terms of permit", [], [], "", "", "", [], ""⟩,
        ⟨.right, "person charged", "variance permit is defense to violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "8/a", some 8⟩, [⟨.permission, "two tandem axle sets", "have loaded weight of 34,000 pounds each", ["distance 30 to 36 feet"], [], "", "34000 lbs each", "", [], ""⟩], true⟩,
    ⟨⟨x2, "8/b", some 9⟩, [⟨.permission, "two tandem axle sets", "have loaded weight of 34,000 pounds each", ["overall distance 36 feet or more"], [], "", "34000 lbs each", "", [], ""⟩], true⟩,
    ⟨⟨x2, "9", some 10⟩, [⟨.permission, "four axle group", "loaded weight over 65,500 up to 70,000", ["group distance 35 feet or more"], [], "", "65500 to 70000 lbs", "", [], ""⟩], true⟩,
    ⟨⟨x2, "10", some 11⟩, [⟨.exemption, "idle reduction vehicle", "maximum weight limitations do not apply", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "idle reduction vehicle", "exceed ORS 818.010 weight by 550 pounds", [], [], "", "550 lbs", "", [], ""⟩], true⟩,
    ⟨⟨x2, "11", some 12⟩, [⟨.exemption, "natural gas or electric battery vehicle", "maximum weight limitations do not apply", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "natural gas or electric battery vehicle", "exceed ORS 818.010 weight by 2,000 pounds", [], [], "", "2000 lbs", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s818_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.prohibition, "person", "drive vehicle exceeding posted weight limits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.prohibition, "owner", "permit vehicle to exceed posted weight limits", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "operation in violation", "prima facie evidence owner permitted operation", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "owner", "liable for penalties under subsection (5)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 3⟩, [⟨.power, "road authority", "establish and change weight limits", [], [], "", "", "ORS 810.030", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 4⟩, [⟨.exemption, "any person", "exempt from section under ORS 818.050", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 5⟩, [⟨.effect, "violation of section", "subject to civil liability under ORS 818.410", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 6⟩, [⟨.penalty, "violator", "punishable under Schedule III of ORS 818.430", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s818_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.exemption, "vehicle", "not subject to ORS 818.040", ["operating under section exemption"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1", some 0⟩, [⟨.exemption, "any vehicle", "posted weight limits do not apply", [], [], "", "", "district or corporation property", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.exemption, "any vehicle", "posted weight limits do not apply", [], [], "", "", "private property or federal agreement road", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.exemption, "government equipment", "posted weight limits do not apply", ["used in highway repair at site"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 3⟩, [⟨.exemption, "mass transit vehicles", "posted weight limits do not apply", ["weight approved by road authority"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 4⟩, [⟨.duty, "variance permit holder", "comply with terms of permit", [], [], "", "", "", [], ""⟩,
        ⟨.right, "person charged", "variance permit is defense to violation", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s818_060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [⟨.prohibition, "person", "drive vehicle exceeding administratively imposed limits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [⟨.prohibition, "owner", "permit vehicle to exceed administratively imposed limits", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "operation in violation", "prima facie evidence owner permitted operation", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "owner", "liable for penalties under subsection (4)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 3⟩, [⟨.exemption, "any person", "exempt from section under ORS 818.070", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 4⟩, [⟨.effect, "violation of section", "subject to civil liability under ORS 818.410", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 5⟩, [], true⟩,
    ⟨⟨x5, "4/a", some 6⟩, [⟨.penalty, "violator", "size limit penalty under ORS 818.420", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4/b", some 7⟩, [⟨.penalty, "violator", "weight limit penalty under ORS 818.430", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s818_070 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.exemption, "vehicle", "exempt from ORS 818.060", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1", some 0⟩, [⟨.exemption, "any vehicle", "exempt from administratively imposed limits", [], [], "", "", "district or corporation property", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.exemption, "any vehicle", "exempt from administratively imposed limits", [], [], "", "", "private property or federal agreement road", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.exemption, "government equipment", "exempt from administratively imposed limits", ["used in highway repair at site"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [⟨.exemption, "mass transit district vehicles", "exempt from administratively imposed limits", ["weight or size approved"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 4⟩, [⟨.duty, "variance permit holder", "comply with terms of permit", [], [], "", "", "", [], ""⟩,
        ⟨.right, "person charged", "variance permit is defense to violation", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s818_080 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.effect, "vehicle or load", "exceeds size limits if exceeding tables", [], ["ORS 818.100 exemption"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1", some 0⟩, [⟨.effect, "vehicle or combination", "exceeds maximum size if exceeding Table I", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "_1", some 1⟩, [], true⟩,
    ⟨⟨x7, "_1/1", some 2⟩, [⟨.effect, "any vehicle", "maximum total outside width 8.5 feet", [], [], "", "8.5 feet", "", [], ""⟩], true⟩,
    ⟨⟨x7, "_1/2", some 3⟩, [⟨.effect, "any vehicle", "maximum height including load 14 feet", [], [], "", "14 feet", "", [], ""⟩,
        ⟨.effect, "vehicle or combination", "exceeds maximum size if exceeding Table II", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "_1/3", some 4⟩, [⟨.effect, "vehicle or combination", "maximum lengths under Table I", [], [], "", "40, 60, or 65 feet", "", [], ""⟩], true⟩,
    ⟨⟨x7, "_1/4", some 5⟩, [⟨.effect, "vehicle or combination unit", "maximum length of load 40 feet", [], [], "", "40 feet", "", [], ""⟩,
        ⟨.duty, "owner or driver", "exercise due care regarding vertical clearance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "_2", some 7⟩, [], true⟩,
    ⟨⟨x7, "_2/1", some 8⟩, [⟨.effect, "passenger vehicle load", "no allowable extension beyond left fender", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "_2/2", some 9⟩, [⟨.effect, "passenger vehicle load", "maximum 6 inch extension beyond right fender", [], [], "", "6 inches", "", [], ""⟩], true⟩,
    ⟨⟨x7, "_2/3", some 10⟩, [⟨.effect, "vehicle or combination load", "maximum 4 foot extension beyond front", [], [], "", "4 feet", "", [], ""⟩], true⟩,
    ⟨⟨x7, "_2/4", some 11⟩, [⟨.effect, "single vehicle or load", "maximum extension 3/4 of wheelbase length", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "_2/5", some 12⟩, [⟨.effect, "combination or load", "maximum extension 1/3 of wheelbase length", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s818_090 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], true⟩,
    ⟨⟨x8, "_1", some 1⟩, [], true⟩,
    ⟨⟨x8, "_1/a", some 2⟩, [⟨.prohibition, "person", "drive vehicle exceeding ORS 818.080 limits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "_1/b", some 3⟩, [⟨.prohibition, "owner", "permit vehicle to exceed ORS 818.080 limits", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "operation in violation", "prima facie evidence owner permitted operation", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "owner", "liable for penalties under subsection (4)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 4⟩, [⟨.exemption, "any person", "exempt from section under ORS 818.100", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 5⟩, [⟨.effect, "violation of section", "subject to civil liability under ORS 818.410", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 6⟩, [⟨.penalty, "violator", "punishable according to ORS 818.420", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s818_100 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.exemption, "vehicle", "not subject to ORS 818.090", ["operating under section exemption"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1", some 0⟩, [⟨.exemption, "any vehicle", "maximum size limits do not apply", [], [], "", "", "district or corporation property", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.exemption, "any vehicle", "maximum size limits do not apply", [], [], "", "", "private property or federal agreement road", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.exemption, "government equipment", "maximum size limits do not apply", ["used in highway repair at site"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 3⟩, [⟨.exemption, "mass transit district vehicles", "maximum size limits do not apply", ["size approved by road authority"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5", some 4⟩, [⟨.exemption, "any vehicle", "size limits not applicable", [], [], "", "", "modified under ORS 810.060", [], ""⟩], true⟩,
    ⟨⟨x9, "6", some 5⟩, [⟨.duty, "variance permit holder", "comply with terms of permit", [], [], "", "", "", [], ""⟩,
        ⟨.right, "person charged", "variance permit is defense to violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "7", some 6⟩, [⟨.permission, "pneumatic tires and accessories", "exceed Table I width by two inches", [], [], "", "2 inches per side", "", [], ""⟩], true⟩,
    ⟨⟨x9, "8", some 7⟩, [⟨.permission, "rearview mirrors", "exceed Table I maximum allowable width", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "9", some 8⟩, [⟨.permission, "utilities and carriers", "operate combination with load up to 80 feet", [], ["emergency exists"], "", "80 feet", "", [], ""⟩,
        ⟨.definition, "emergency", "unplanned service disruption outside normal business hours", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "10", some 9⟩, [], true⟩,
    ⟨⟨x9, "10/a", some 10⟩, [⟨.permission, "semitrailer load", "extend up to five feet beyond rear", [], [], "", "5 feet", "", [], ""⟩], true⟩,
    ⟨⟨x9, "10/b", some 11⟩, [⟨.prohibition, "semitrailer load", "extend forward of cab rear", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "10/c", some 12⟩, [⟨.duty, "semitrailer load", "not exceed length permitted under ORS 810.060", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "11", some 13⟩, [⟨.permission, "truck tractor and pole trailer", "exceed length if within ORS 810.060", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "12", some 14⟩, [⟨.exemption, "implements of husbandry", "exempt from size limits except rear extension", ["movement incidental to farming"], [], "", "", "non-interstate highways", [], ""⟩], true⟩,
    ⟨⟨x9, "13", some 15⟩, [⟨.permission, "motor vehicle towing specified trailer", "have rear overhang up to 1/2 wheelbase", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "13/a", some 16⟩, [], true⟩,
    ⟨⟨x9, "13/b", some 17⟩, [], true⟩,
    ⟨⟨x9, "14", some 18⟩, [⟨.permission, "motor vehicle towing manufactured structure", "have rear overhang up to 1/2 wheelbase", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "15", some 19⟩, [⟨.permission, "recreational vehicle", "exceed width if appurtenance meets limits", [], [], "", "4 or 6 inches", "", [], ""⟩,
        ⟨.definition, "appurtenance", "integral appendage installed by factory or dealer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "16/a", some 21⟩, [⟨.permission, "recreational vehicle", "exceed length if 45 feet or less", [], [], "", "45 feet", "", [], ""⟩], true⟩,
    ⟨⟨x9, "16/b", some 22⟩, [⟨.permission, "combination with recreational vehicle", "exceed length if 65 feet or less", [], [], "", "65 feet", "Group 1 or Group 2 highways", [], ""⟩], true⟩,
    ⟨⟨x9, "17", some 23⟩, [⟨.permission, "motor vehicle transporter", "exceed lengths if vehicle or load <= 45 feet", [], [], "", "45 feet", "", [], ""⟩], true⟩,
    ⟨⟨x9, "18", some 24⟩, [⟨.permission, "motor vehicle transporter towing vehicle", "exceed length if combination <= 65 feet", [], [], "", "65 feet", "Group 1 or Group 2 highways", [], ""⟩], true⟩,
    ⟨⟨x9, "19", some 25⟩, [⟨.permission, "school bus or activity vehicle", "exceed length if 45 feet or less", [], [], "", "45 feet", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 21, some 22, some 23, some 24, some 25]⟩

noncomputable def c_s818_105 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.right, "transporter of property", "request unrestricted access for overlength combinations", [], [], "", "", "highway within road authority jurisdiction; not city", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [], true⟩,
    ⟨⟨x10, "2/a", some 2⟩, [⟨.power, "road authority", "grant overlength access request by rule or ordinance", [], [], "within 60 days of receipt", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/b", some 3⟩, [⟨.duty, "road authority", "complete evaluation on highway accommodation", [], [], "within 60 days of receipt", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/c", some 4⟩, [⟨.power, "road authority", "produce applicable previous evaluation and determination", [], [], "within 60 days of receipt", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 5⟩, [], true⟩,
    ⟨⟨x10, "3/a", some 6⟩, [⟨.duty, "requesting party", "provide combination for test run", [], [], "", "equal to or longer than requested", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/b", some 7⟩, [⟨.duty, "road authority", "issue single trip variance permit for test", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/c", some 8⟩, [⟨.duty, "road authority staff", "precede and follow test combination to observe", [], [], "during test run", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/c/A", some 9⟩, [], true⟩,
    ⟨⟨x10, "3/c/B", some 10⟩, [], true⟩,
    ⟨⟨x10, "4", some 11⟩, [], true⟩,
    ⟨⟨x10, "4/a", some 12⟩, [⟨.duty, "road authority", "examine average daily traffic flow", [], [], "", "", "highway evaluation", [], ""⟩], true⟩,
    ⟨⟨x10, "4/b", some 13⟩, [⟨.duty, "road authority", "examine accident rate", [], [], "", "", "highway evaluation", [], ""⟩], true⟩,
    ⟨⟨x10, "4/c", some 14⟩, [⟨.duty, "road authority", "examine pavement and shoulder conditions", [], [], "", "", "highway evaluation", [], ""⟩], true⟩,
    ⟨⟨x10, "4/d", some 15⟩, [⟨.duty, "road authority", "examine proposed improvements or highway peculiarities", [], [], "", "", "highway evaluation", [], ""⟩], true⟩,
    ⟨⟨x10, "5", some 16⟩, [⟨.duty, "road authority", "analyze gathered information to determine safe accommodation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "6", some 17⟩, [⟨.duty, "road authority", "give written notice of evaluation results", [], [], "", "", "person requesting access", [], ""⟩], true⟩,
    ⟨⟨x10, "7", some 18⟩, [⟨.power, "road authority", "require variance permit stating operating conditions", ["highway safely accommodates only with conditions"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "8", some 19⟩, [⟨.right, "requesting person", "ask for further evaluation", ["highway cannot safely accommodate"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "9", some 20⟩, [⟨.duty, "road authority", "conduct detailed investigation of proposed operation", ["further evaluation requested"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "9/a", some 21⟩, [], true⟩,
    ⟨⟨x10, "9/b", some 22⟩, [], true⟩,
    ⟨⟨x10, "9/c", some 23⟩, [], true⟩,
    ⟨⟨x10, "9/d", some 24⟩, [], true⟩,
    ⟨⟨x10, "9/e", some 25⟩, [], true⟩,
    ⟨⟨x10, "9/f", some 26⟩, [], true⟩,
    ⟨⟨x10, "9/g", some 27⟩, [], true⟩,
    ⟨⟨x10, "9/h", some 28⟩, [], true⟩,
    ⟨⟨x10, "9/i", some 29⟩, [], true⟩,
    ⟨⟨x10, "10", some 30⟩, [⟨.power, "road authority", "require variance permit stating operating conditions", ["detailed investigation requires conditions"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "11", some 31⟩, [⟨.prohibition, "road authority", "conduct further evaluation", ["cannot accommodate safely", "improvements not made"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31]⟩

noncomputable def c_s818_110 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [⟨.prohibition, "any person", "drive vehicle combination of over two vehicles", [], [], "", "", "on highway", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [⟨.prohibition, "vehicle owner", "cause or permit combination over two vehicles", [], [], "", "", "on highway", [], ""⟩,
        ⟨.effect, "operation in violation", "prima facie evidence owner caused operation", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "owner", "pay penalties under subsection (4)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 3⟩, [⟨.effect, "section application", "subject to exemptions under ORS 818.120", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 4⟩, [⟨.penalty, "violator", "civil liability under ORS 818.410", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 5⟩, [⟨.penalty, "violator", "Class D traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s818_120 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.exemption, "exempted operations", "exempt from ORS 818.110", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1", some 0⟩, [⟨.exemption, "combination limits", "do not apply on specified district property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.exemption, "combination limits", "do not apply on private or federal-agreement roads", [], ["state highway or county road"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.exemption, "combination limits", "do not apply to government road equipment", [], [], "", "", "immediate construction or repair site", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 3⟩, [⟨.exemption, "combination limits", "do not apply to authorized transit vehicles", ["approved by road authority"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5", some 4⟩, [⟨.duty, "variance permit holder", "comply with permit terms", [], [], "", "", "", [], ""⟩,
        ⟨.right, "person charged", "variance permit is defense to violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "6", some 5⟩, [⟨.permission, "drive-away operator", "couple three or four vehicles in saddle-mount", [], [], "", "up to 4 vehicles", "", [], ""⟩], true⟩,
    ⟨⟨x12, "7", some 6⟩, [⟨.permission, "any person", "operate combinations of implements of husbandry", [], [], "", "up to 3 implements", "", [], ""⟩], true⟩,
    ⟨⟨x12, "8", some 7⟩, [⟨.permission, "any person", "operate truck tractor semitrailer drawing trailer or dolly", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "9", some 8⟩, [⟨.permission, "any person", "operate truck tractor semitrailer drawing balance trailer", [], [], "", "length <= 15ft, weight <= 8,000 lbs", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s818_130 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], true⟩,
    ⟨⟨x13, "1/a", some 1⟩, [⟨.prohibition, "any person", "drive vehicle exceeding posted use limits", [], [], "", "", "on highway", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b", some 2⟩, [⟨.prohibition, "vehicle owner", "permit vehicle exceeding posted use limits", [], [], "", "", "on highway", [], ""⟩,
        ⟨.effect, "operation in violation", "prima facie evidence owner caused operation", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "owner", "pay penalties under subsection (5)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 3⟩, [⟨.power, "road authority", "establish use limits under ORS 810.030", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 4⟩, [⟨.effect, "section application", "subject to exemptions under ORS 818.140", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 5⟩, [⟨.penalty, "violator", "civil liability under ORS 818.410", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 6⟩, [⟨.penalty, "violator", "Class D traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s818_140 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.exemption, "exempted operations", "exempt from ORS 818.130", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1", some 0⟩, [⟨.exemption, "posted use limits", "do not apply on specified district property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.exemption, "posted use limits", "do not apply on private or federal-agreement roads", [], ["state highway or county road"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.exemption, "posted use limits", "do not apply to government road equipment", [], [], "", "", "immediate construction or repair site", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 3⟩, [⟨.exemption, "posted use limits", "do not apply to authorized transit vehicles", ["approved by road authority"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5", some 4⟩, [⟨.duty, "variance permit holder", "comply with permit terms", [], [], "", "", "", [], ""⟩,
        ⟨.right, "person charged", "variance permit is defense to violation", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s818_150 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.duty, "person towing", "comply with towing safety requirements", [], ["exemption under ORS 818.170"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "person towing", "provide connections holding towed vehicle weight", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.duty, "person towing", "mount connections with suitable play and lock", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.duty, "person towing", "display 12-inch red flag on flexible connection", ["connection is chain, rope, or cable"], [], "", "at least 12 inches square", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 3⟩, [⟨.duty, "person towing", "prevent towed vehicle from whipping or swerving", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5", some 4⟩, [], true⟩,
    ⟨⟨x15, "5/a", some 5⟩, [⟨.duty, "person towing", "connect safety chains preventing tow bar drop", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5/b", some 6⟩, [⟨.duty, "person towing", "provide safety chains equal to loaded weight", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5/c", some 7⟩, [⟨.duty, "person towing", "attach safety chains with minimum necessary slack", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "6", some 8⟩, [⟨.duty, "person towing", "firmly attach coupling device to frame", ["towed loaded weight exceeds 5,000 pounds"], [], "", "> 5,000 pounds", "", [], ""⟩], true⟩,
    ⟨⟨x15, "7", some 9⟩, [⟨.duty, "person towing", "comply with department connecting device standards", ["loaded weight <= 10,000 pounds"], [], "", "loaded weight <= 10,000 pounds", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "adopt standards for vehicle connecting devices", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s818_160 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [⟨.prohibition, "any person", "drive vehicle violating towing safety requirements", [], [], "", "", "on highway", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b", some 2⟩, [⟨.prohibition, "vehicle owner", "cause or permit towing safety violation", [], [], "", "", "on highway", [], ""⟩,
        ⟨.effect, "operation in violation", "prima facie evidence owner caused operation", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "owner", "pay penalties under subsection (4)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 3⟩, [⟨.effect, "section application", "subject to exemptions under ORS 818.170", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 4⟩, [⟨.penalty, "violator", "civil liability under ORS 818.410", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 5⟩, [⟨.penalty, "violator", "Class B traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s818_170 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.exemption, "exempted operations", "exempt from ORS 818.160", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1", some 0⟩, [⟨.exemption, "towing connections requirements", "do not apply to temporarily disabled vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [], true⟩,
    ⟨⟨x17, "2/a", some 2⟩, [⟨.exemption, "safety chains requirements", "do not apply to temporarily disabled vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/b", some 3⟩, [⟨.exemption, "safety chains requirements", "do not apply to dolly without tow bar", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/c", some 4⟩, [⟨.exemption, "safety chains requirements", "do not apply to specified fifth wheel assembly", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/d", some 5⟩, [⟨.exemption, "safety chains requirements", "do not apply to specified booster axle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 6⟩, [⟨.duty, "variance permit holder", "comply with permit terms", [], [], "", "", "", [], ""⟩,
        ⟨.right, "person charged", "variance permit is defense to violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 7⟩, [⟨.exemption, "towing safety requirements", "do not apply on specified district property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5", some 8⟩, [⟨.exemption, "towing safety requirements", "do not apply on private or federal-agreement roads", [], ["state highway or county road"], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s818_200 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.power, "road authority or authorized contractor", "issue variance permit if public interest served", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [⟨.exemption, "variance permit", "allows exceeding maximum weight limits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [⟨.exemption, "variance permit", "allows exceeding posted weight limits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/c", some 3⟩, [⟨.exemption, "variance permit", "allows exceeding administratively imposed limits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/d", some 4⟩, [⟨.exemption, "variance permit", "allows exceeding maximum size limits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/e", some 5⟩, [⟨.exemption, "variance permit", "allows exceeding vehicle combination limits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/f", some 6⟩, [⟨.exemption, "variance permit", "allows exceeding posted use limits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/g", some 7⟩, [⟨.exemption, "variance permit", "allows exceeding towing safety requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/h", some 8⟩, [⟨.exemption, "variance permit", "allows using devices without wheels", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/i", some 9⟩, [⟨.exemption, "variance permit", "allows using metal objects on tires", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/j", some 10⟩, [⟨.exemption, "variance permit", "allows operating without pneumatic tires", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/k", some 11⟩, [⟨.exemption, "variance permit", "allows misuse of special left turn lane", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/L", some 12⟩, [⟨.exemption, "variance permit", "allows improper use of three-lane center", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/m", some 13⟩, [⟨.exemption, "variance permit", "allows operating motor vehicle on bicycle trail", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/n", some 14⟩, [⟨.exemption, "variance permit", "allows failure to drive within lane", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 15⟩, [⟨.effect, "variance permit fee", "fee established under ORS 818.270", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "road authority", "charge permit fee to governments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 16⟩, [⟨.effect, "variance permit", "subject to ORS 818.210 and 818.220", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 17⟩, [⟨.penalty, "violator", "prohibitions and penalties under 818.340, 818.350", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5", some 18⟩, [⟨.penalty, "violator", "civil penalties under ORS 818.410", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s818_205 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.duty, "Department of Transportation", "develop and implement continuous variance permit system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.power, "Department of Transportation", "develop statewide standards for continuous variance permits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.duty, "Department of Transportation", "contract to allow road authority distribution", ["requested by another road authority"], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "contract with private contractors to distribute", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 3⟩, [⟨.prohibition, "other road authority", "issue continuous operation permit without participating", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "5", some 4⟩, [⟨.effect, "continuous operation permit", "treated as permit under ORS 818.200", [], ["contradicts specific provision of section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6", some 5⟩, [⟨.power, "Department of Transportation", "determine multi-jurisdiction permit fee by rule", [], [], "", "max $8 base plus $8 per jurisdiction", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s818_210 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.prohibition, "road authority", "issue variance permit for readily dismantlable load", [], ["ORS 818.220", "listed exceptions"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1", some 0⟩, [⟨.exemption, "specified motor truck combination", "variance permit dismantlable load limit", [], [], "", "under 105 feet", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.exemption, "overlength vehicles or combinations", "variance permit dismantlable load limit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.exemption, "self-loading log truck", "variance permit dismantlable load limit", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "granting authority", "observe specified maximum loaded weights", [], [], "", "", "self-loading log trucks", [], ""⟩], true⟩,
    ⟨⟨x20, "3/a", some 3⟩, [⟨.prohibition, "person", "exceed wheel, axle, tandem axle weights", [], [], "", "", "ORS 818.010 Tables I, II", [], ""⟩], true⟩,
    ⟨⟨x20, "3/b", some 4⟩, [⟨.prohibition, "person", "exceed specified weight for 18-foot wheelbase", [], [], "", "lesser of table or sum", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/_1", some 5⟩, [], true⟩,
    ⟨⟨x20, "3/c", some 6⟩, [⟨.prohibition, "person", "exceed specified weight for over 18-foot", [], [], "", "lesser of table or sum", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/_2", some 7⟩, [], true⟩,
    ⟨⟨x20, "3/_3", some 8⟩, [], true⟩,
    ⟨⟨x20, "4", some 9⟩, [], true⟩,
    ⟨⟨x20, "4/a", some 10⟩, [], true⟩,
    ⟨⟨x20, "4/b", some 11⟩, [⟨.exemption, "highway construction equipment not federally or locally used", "variance permit dismantlable load limit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5", some 12⟩, [⟨.exemption, "overweight vehicle combinations under ORS 818.010 Table III", "variance permit dismantlable load limit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "6", some 13⟩, [⟨.permission, "road authority", "issue overlength permit for secondary wood products", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "secondary wood products", "laminated wood products and wooden I-beams", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "6/a", some 14⟩, [], true⟩,
    ⟨⟨x20, "6/b", some 15⟩, [], true⟩,
    ⟨⟨x20, "6/c", some 16⟩, [⟨.permission, "secondary wood products transporter", "transport overlength divisible load", ["load complies with 6/a, 6/b, 6/c"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "7", some 17⟩, [⟨.permission, "road authority", "issue overwidth permit for lumber, veneer, plywood", [], [], "", "divisible load up to 9 feet", "", [], ""⟩], true⟩,
    ⟨⟨x20, "8", some 18⟩, [⟨.exemption, "vehicle transporting overheight marine container", "variance permit dismantlable load limit", [], [], "", "", "to or from marine port", [], ""⟩], true⟩,
    ⟨⟨x20, "9", some 19⟩, [⟨.permission, "road authority", "issue one-year overheight straw or hay permit", [], [], "one year", "up to 14 feet 6 inches", "", [], ""⟩], true⟩,
    ⟨⟨x20, "10", some 20⟩, [⟨.exemption, "permitted vehicle carrying related items without size increase", "variance permit dismantlable load limit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "11", some 21⟩, [⟨.permission, "road authority", "issue annual overwidth poplar log permit", [], [], "one year", "combined width up to 12 feet", "Morrow County roads", [], ""⟩], true⟩,
    ⟨⟨x20, "12", some 22⟩, [⟨.permission, "road authority", "issue one-year overwidth seed or mint permit", [], [], "one year", "up to 9 feet 6 inches", "", [], ""⟩], true⟩,
    ⟨⟨x20, "13", some 23⟩, [], true⟩,
    ⟨⟨x20, "13/a", some 24⟩, [], true⟩,
    ⟨⟨x20, "13/b", some 25⟩, [], true⟩,
    ⟨⟨x20, "13/c", some 26⟩, [⟨.exemption, "sugar beet truck tractor combination", "variance permit dismantlable load limit", ["complies with 13/a, 13/b, 13/c"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26]⟩

noncomputable def c_s818_220 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [], true⟩,
    ⟨⟨x21, "1", some 0⟩, [], true⟩,
    ⟨⟨x21, "1/a", some 1⟩, [⟨.permission, "road authority", "grant permit for single trip or continuously", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/b", some 2⟩, [⟨.permission, "road authority", "establish seasonal or time limitations on permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/c", some 3⟩, [⟨.permission, "road authority", "establish additional necessary terms, limits or conditions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/d", some 4⟩, [⟨.permission, "road authority", "require applicant furnish public liability and property insurance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x21, "1/e/A", some 6⟩, [⟨.permission, "road authority", "require indemnity insurance or bond for road damage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/e/B", some 7⟩, [⟨.permission, "road authority", "require indemnity insurance or bond against claims", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/f", some 8⟩, [], true⟩,
    ⟨⟨x21, "1/f/A", some 9⟩, [], true⟩,
    ⟨⟨x21, "1/f/B", some 10⟩, [⟨.permission, "road authority", "require demonstration showing safe movement in opposing lane", ["vehicle stays right of center"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 11⟩, [], true⟩,
    ⟨⟨x21, "2/a", some 12⟩, [], true⟩,
    ⟨⟨x21, "2/b", some 13⟩, [], true⟩,
    ⟨⟨x21, "2/c", some 14⟩, [⟨.duty, "road authority", "specify in writing valid highways, vehicles, dimensions, weights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 15⟩, [], true⟩,
    ⟨⟨x21, "3/a", some 16⟩, [⟨.prohibition, "road authority", "issue permit valid longer than one year", [], [], "maximum one year", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/b", some 17⟩, [⟨.prohibition, "road authority", "issue permit until required insurance or bond accepted", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/c", some 18⟩, [⟨.prohibition, "road authority", "issue permit until investigating application representations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/d", some 19⟩, [⟨.prohibition, "road authority", "issue permit solely to specify prohibited highways", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 20⟩, [], true⟩,
    ⟨⟨x21, "4/a", some 21⟩, [], true⟩,
    ⟨⟨x21, "4/b", some 22⟩, [], true⟩,
    ⟨⟨x21, "4/c", some 23⟩, [⟨.duty, "applicant", "apply in writing specifying vehicles, highways, trips", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "5", some 24⟩, [], true⟩,
    ⟨⟨x21, "5/a", some 25⟩, [⟨.prohibition, "permit holder", "operate contrary to vehicle code", [], ["except as specified in permit"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "5/b", some 26⟩, [⟨.prohibition, "person", "move or operate vehicle or load until permit issued", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "6", some 27⟩, [⟨.power, "road authority", "appoint officers, employees or agents to monitor movement", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "appointed person presence or interference", "not supervision; does not relieve permit holder liability", [], [], "", "", "", [], ""⟩,
        ⟨.power, "appointed person", "order movement stopped", ["permit terms not being complied with"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "7", some 28⟩, [], true⟩,
    ⟨⟨x21, "7/a", some 29⟩, [], true⟩,
    ⟨⟨x21, "7/b", some 30⟩, [], true⟩,
    ⟨⟨x21, "7/c", some 31⟩, [⟨.power, "road authority", "cancel permit upon violation, misrepresentation or public interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "8", some 32⟩, [], true⟩,
    ⟨⟨x21, "8/a", some 33⟩, [], true⟩,
    ⟨⟨x21, "8/b", some 34⟩, [], true⟩,
    ⟨⟨x21, "8/c", some 35⟩, [], true⟩,
    ⟨⟨x21, "8/d", some 36⟩, [], true⟩,
    ⟨⟨x21, "8/e", some 37⟩, [⟨.power, "road authority", "establish permit program exempt from section requirements", [], [], "", "", "by rule or resolution", [], ""⟩], true⟩,
    ⟨⟨x21, "9", some 38⟩, [⟨.duty, "nonstate road authority", "issue one-year continuous permit for divisible load", ["weight over 80,000 pounds"], [], "one year", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "10", some 39⟩, [⟨.power, "Department of Transportation", "adopt rules for uniform overlength permit conditions", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39]⟩

noncomputable def c_s818_225 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.definition, "equivalent single-axle load", "relationship between weight and 18,000 pound load", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/a", some 2⟩, [⟨.penalty, "permittee or operator", "pay road use assessment fee", [], [], "", "10.9 cents per ESAL mile", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/b", some 3⟩, [⟨.duty, "department", "bill permittee if fee not collected at issuance", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "unpaid account", "delinquent if not paid within 60 days", [], [], "within 60 days of billing", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/c", some 4⟩, [⟨.exemption, "miles authorized by permit", "exempt from ORS chapter 825 taxation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 5⟩, [], true⟩,
    ⟨⟨x22, "3/a", some 6⟩, [⟨.power, "department", "adopt rules to standardize ESAL computation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/b", some 7⟩, [⟨.power, "department", "adopt rules for fee payment, collection and enforcement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s818_230 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.definition, "sifting or leaking load permit", "permit authorizing vehicle operation otherwise violating ORS 818.300", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "road authority", "grant permits for its own highways", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1", some 0⟩, [⟨.duty, "road authority", "issue permit in writing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [], true⟩,
    ⟨⟨x23, "2/a", some 2⟩, [⟨.permission, "road authority", "issue permit for food processing plant by-products", ["used for feed or fertilizer"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/b", some 3⟩, [⟨.permission, "road authority", "issue permit for agricultural products with fluid leakage", [], [], "", "", "en route from harvest", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 4⟩, [⟨.effect, "permit", "issued for maximum period of one year", [], [], "up to one year", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 5⟩, [⟨.power, "road authority", "revoke permit if leakage endangers other vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5", some 6⟩, [⟨.effect, "permit fee", "as provided under ORS 818.270", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "6", some 7⟩, [⟨.exemption, "federal, state, county, or city government", "exempt from permit fee", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s818_235 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.power, "granting authority", "issue variance permit for wide hay bales", ["load up to 10 feet wide"], [], "", "up to 10 feet", "", [], ""⟩,
        ⟨.permission, "person", "temporarily extend vehicle width to qualify for permit", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s818_240 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.definition, "dragging permit", "permit authorizing dragging something without violating ORS 818.320", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "road authority", "grant permits for its own highways", [], ["otherwise provided in this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1", some 0⟩, [⟨.duty, "road authority", "issue permit in writing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.power, "Department of Transportation", "issue permits on routed city streets", [], [], "", "", "under ORS 373.010", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 2⟩, [⟨.effect, "permit fee", "as provided under ORS 818.270", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4", some 3⟩, [⟨.exemption, "federal, state, county, or city government", "exempt from dragging permit fee", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s818_250 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.power, "fire protection district or department", "issue written authorization for fire warning lights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1", some 0⟩, [], true⟩,
    ⟨⟨x26, "1/a", some 1⟩, [⟨.permission, "fire protection district or department", "authorize fire warning lights for district firefighters", [], [], "", "", "ORS chapter 478 district", [], ""⟩], true⟩,
    ⟨⟨x26, "1/b", some 2⟩, [⟨.permission, "fire protection district or department", "authorize fire warning lights for municipal firefighters", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 3⟩, [⟨.duty, "fire warning lights", "remain property of fire district or municipality", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s818_260 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.duty, "Department of Transportation", "issue bus safety lights permit to religious organization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [], true⟩,
    ⟨⟨x27, "2/a", some 2⟩, [⟨.power, "Department of Transportation", "establish standards for permit application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/b", some 3⟩, [⟨.power, "Department of Transportation", "require permit fee under ORS 818.270", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/c", some 4⟩, [⟨.power, "Department of Transportation", "revoke permit if lights used in unauthorized circumstances", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/d", some 5⟩, [⟨.duty, "Department of Transportation", "adopt rules requiring school bus manner of operation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/e", some 6⟩, [⟨.duty, "Department of Transportation", "require alternating flashing amber and red safety lights", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s818_270 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.power, "road authority", "determine variance permit fee up to $8", [], [], "", "up to $8", "", [], ""⟩,
        ⟨.power, "private contractor", "charge additional permit fee not exceeding $5", [], [], "", "up to $5", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.effect, "sifting or leaking load permit fee", "$8", [], [], "", "$8", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 2⟩, [⟨.effect, "dragging permit fee", "$8", [], [], "", "$8", "", [], ""⟩], true⟩,
    ⟨⟨x28, "4", some 3⟩, [⟨.power, "Department of Transportation", "establish bus safety lights permit fee by rule", [], [], "", "not exceeding actual costs", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s818_300 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [], true⟩,
    ⟨⟨x29, "1/a", some 1⟩, [⟨.prohibition, "person", "drive vehicle allowing contents to sifting or leak", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/b", some 2⟩, [⟨.prohibition, "owner", "permit vehicle to be driven while leaking contents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 3⟩, [⟨.effect, "ORS 818.300", "subject to exemptions under ORS 818.310", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 4⟩, [⟨.penalty, "violator", "civil liability under ORS 818.410", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 5⟩, [⟨.penalty, "violator", "Class B traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s818_310 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.purpose, "section", "establishes exemptions from ORS 818.300", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1", some 0⟩, [⟨.exemption, "district-owned ways, thoroughfares or places", "exempt from ORS 818.300", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.exemption, "private property or non-highway federal agreement roads", "exempt from ORS 818.300", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 2⟩, [⟨.duty, "permittee", "comply with terms of ORS 818.230 permit", [], [], "", "", "", [], ""⟩,
        ⟨.right, "person charged", "raise defense by producing valid ORS 818.230 permit", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s818_320 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [], true⟩,
    ⟨⟨x31, "1/a", some 1⟩, [⟨.prohibition, "person", "drive vehicle dragging objects on highway", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/b", some 2⟩, [⟨.prohibition, "owner", "permit vehicle to be driven dragging objects", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "operation in violation", "prima facie evidence owner permitted operation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 3⟩, [⟨.effect, "ORS 818.320", "subject to exemptions under ORS 818.330", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 4⟩, [⟨.penalty, "violator", "civil liability under ORS 818.410", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "4", some 5⟩, [⟨.penalty, "violator", "Class D traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s818_330 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.purpose, "section", "establishes exemptions from ORS 818.320", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1", some 0⟩, [⟨.duty, "permittee", "comply with terms of ORS 818.240 permit", [], [], "", "", "", [], ""⟩,
        ⟨.right, "person charged", "raise defense by producing valid ORS 818.240 permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [⟨.exemption, "district-owned ways, thoroughfares or places", "exempt from ORS 818.320", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3", some 2⟩, [⟨.exemption, "private property or non-highway federal agreement roads", "exempt from ORS 818.320", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s818_340 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [], true⟩,
    ⟨⟨x33, "1/a", some 1⟩, [⟨.prohibition, "variance permit holder", "drive or move anything violating permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/b", some 2⟩, [⟨.prohibition, "owner of anything", "cause or permit operation violating permit", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "operation violating section", "prima facie evidence owner permitted it", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "owner", "liable for penalties under subsection (5)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 3⟩, [⟨.effect, "misrepresenting size or weight when applying", "violates permit terms for this section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 4⟩, [⟨.right, "person charged", "defense by producing prior valid permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4", some 5⟩, [], true⟩,
    ⟨⟨x33, "4/a", some 6⟩, [⟨.exemption, "person driving under variance permit", "not guilty of offense", ["permit authorizes exceeding maximum weight", "fully functional idle reduction system operated", "vehicle weight <= 550 pounds over permit"], [], "", "<= 550 pounds", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4/b", some 7⟩, [], true⟩,
    ⟨⟨x33, "4/c", some 8⟩, [], true⟩,
    ⟨⟨x33, "5", some 9⟩, [⟨.penalty, "violator of section", "civil liability under ORS 818.410", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "6", some 10⟩, [], true⟩,
    ⟨⟨x33, "6/a", some 11⟩, [⟨.penalty, "violator of permit provision", "Class D violation", [], ["violations under (b), (c), (d)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "6/b", some 12⟩, [⟨.penalty, "violator of permit weight provision", "ORS 818.430 Schedule II penalty", ["vehicle authorized to exceed axle weights"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "6/c", some 15⟩, [⟨.penalty, "violator of permit weight provision", "ORS 818.430 Schedule I penalty", ["vehicle listed in ORS 818.210"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "6/d", some 16⟩, [⟨.penalty, "violator of pilot or route terms", "Class A traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 15, some 16]⟩

noncomputable def c_s818_350 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [], true⟩,
    ⟨⟨x34, "1/a", some 1⟩, [⟨.duty, "driver of permitted vehicle", "carry permit or card in possession", [], [], "", "", "public highway, road, or street", [], ""⟩], true⟩,
    ⟨⟨x34, "1/b", some 2⟩, [⟨.duty, "driver of permitted vehicle", "display permit or card upon demand", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 3⟩, [⟨.effect, "producing prior valid variance permit", "not a defense under this section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 4⟩, [⟨.penalty, "driver failing to carry or display", "Class D traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s818_400 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [], true⟩,
    ⟨⟨x35, "1/a", some 1⟩, [⟨.duty, "driver or owner", "stop and submit at open scale", ["directed by \"OPEN\" sign"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/b", some 2⟩, [⟨.duty, "driver or owner", "stop and submit to enforcement", ["directed by authorized sign or officer"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/c", some 3⟩, [⟨.duty, "driver or owner", "move into right lane for scale", ["instructed by weigh-in-motion sign"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/d", some 4⟩, [⟨.duty, "driver or owner", "comply with authorized officer directions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 5⟩, [], true⟩,
    ⟨⟨x35, "2/a", some 6⟩, [⟨.exemption, "empty log truck and pole trailer", "subsection (1)(a) does not apply", ["trailer bunked, no other load"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/b", some 7⟩, [], true⟩,
    ⟨⟨x35, "2/b/A", some 8⟩, [⟨.exemption, "vehicle or combination", "subsection (1)(a) does not apply", ["normal route turns off before scale", "en route to business"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/b/B", some 9⟩, [], true⟩,
    ⟨⟨x35, "3", some 10⟩, [⟨.effect, "operation in violation of section", "prima facie evidence owner permitted operation", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "owner of vehicle", "liable for penalties under section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "4", some 11⟩, [⟨.penalty, "violator of (1)(a) or (c)", "Class A traffic violation", [], ["provided in subsection (5)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5", some 12⟩, [⟨.penalty, "violator of (1)(b) or (d)", "Class B misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "6", some 13⟩, [⟨.effect, "penalties under this section", "in addition to other weight/size penalties", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s818_410 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.effect, "owner and driver violating sections", "jointly and severally liable for damages", [], [], "", "", "state, county or city highway", [], ""⟩], true⟩,
    ⟨⟨x36, "1", some 0⟩, [⟨.effect, "ORS 818.020 violation", "subject to civil liability under section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 1⟩, [⟨.effect, "ORS 818.040 violation", "subject to civil liability under section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3", some 2⟩, [⟨.effect, "ORS 818.090 violation", "subject to civil liability under section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "4", some 3⟩, [⟨.effect, "ORS 818.110 violation", "subject to civil liability under section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "5", some 4⟩, [⟨.effect, "ORS 818.130 violation", "subject to civil liability under section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "6", some 5⟩, [⟨.effect, "ORS 818.160 violation", "subject to civil liability under section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "7", some 6⟩, [⟨.effect, "ORS 818.300 violation", "subject to civil liability under section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "8", some 7⟩, [⟨.effect, "ORS 818.320 violation", "subject to civil liability under section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "9", some 8⟩, [⟨.effect, "ORS 815.155 violation", "subject to civil liability under section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "10", some 9⟩, [⟨.effect, "ORS 815.160 violation", "subject to civil liability under section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "11", some 10⟩, [⟨.effect, "ORS 815.170 violation", "subject to civil liability under section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "12", some 11⟩, [⟨.effect, "ORS 818.340 violation", "subject to civil liability under section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "13", some 12⟩, [⟨.effect, "ORS 810.180 violation", "subject to civil liability under section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "14", some 13⟩, [⟨.effect, "ORS 810.140 violation", "subject to civil liability under section", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s818_420 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [], true⟩,
    ⟨⟨x37, "1/a", some 1⟩, [⟨.penalty, "first offender of height/width limits", "Class D traffic violation", [], ["otherwise provided in section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/b", some 2⟩, [⟨.penalty, "second offender within one year", "Class C traffic violation", [], [], "within one year of first", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/c", some 3⟩, [⟨.penalty, "third offender within one year", "Class B traffic violation", [], [], "within one year of first", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 4⟩, [⟨.penalty, "other offender under 818.060/818.090", "Class D traffic violation", [], ["punishable under subsection (1)"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s818_430 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "", none⟩, [⟨.effect, "presumptive fine schedules", "apply to maximum weight violations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "1", some 0⟩, [], true⟩,
    ⟨⟨x38, "1/a", some 1⟩, [⟨.penalty, "violator under Schedule I", "$100 presumptive fine", ["excess weight <= 1,000 lbs"], [], "", "$100", "", [], ""⟩], true⟩,
    ⟨⟨x38, "1/b", some 2⟩, [⟨.penalty, "violator under Schedule I", "presumptive fine is $150", ["excess weight 1,001 to 2,000 lbs"], [], "", "$150", "", [], ""⟩], true⟩,
    ⟨⟨x38, "1/c", some 3⟩, [⟨.penalty, "violator under Schedule I", "presumptive fine is $200", ["excess weight 2,001 to 3,000 lbs"], [], "", "$200", "", [], ""⟩], true⟩,
    ⟨⟨x38, "1/d", some 4⟩, [⟨.penalty, "violator under Schedule I", "presumptive fine is $300", ["excess weight 3,001 to 5,000 lbs"], [], "", "$300", "", [], ""⟩], true⟩,
    ⟨⟨x38, "1/e", some 5⟩, [⟨.penalty, "violator under Schedule I", "presumptive fine 15 cents per pound", ["excess weight 5,001 to 7,500 lbs"], [], "", "15 cents/lb", "", [], ""⟩], true⟩,
    ⟨⟨x38, "1/f", some 6⟩, [⟨.penalty, "violator under Schedule I", "presumptive fine 16 cents per pound", ["excess weight 7,501 to 10,000 lbs"], [], "", "16 cents/lb", "", [], ""⟩], true⟩,
    ⟨⟨x38, "1/g", some 7⟩, [⟨.penalty, "violator under Schedule I", "presumptive fine 20 cents per pound", ["excess weight 10,001 to 12,500 lbs"], [], "", "20 cents/lb", "", [], ""⟩], true⟩,
    ⟨⟨x38, "1/h", some 8⟩, [⟨.penalty, "violator under Schedule I", "presumptive fine 24 cents per pound", ["excess weight > 12,500 lbs"], [], "", "24 cents/lb", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 9⟩, [], true⟩,
    ⟨⟨x38, "2/a", some 10⟩, [⟨.penalty, "violator under Schedule II", "$200 plus 10 cents per pound", ["excess weight 100 to 5,000 lbs"], [], "", "$200 + 10 cents/lb", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/b", some 11⟩, [⟨.penalty, "violator under Schedule II", "presumptive fine $350 plus 15 cents/lb", ["excess weight 5,001 to 10,000 lbs"], [], "", "$350 + 15 cents/lb", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/c", some 12⟩, [⟨.penalty, "violator under Schedule II", "presumptive fine $600 plus 30 cents/lb", ["excess weight > 10,000 lbs"], [], "", "$600 + 30 cents/lb", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3", some 13⟩, [⟨.penalty, "Schedule II offender with valid permit", "fine not more than $100", ["produces valid permit covering actual weight"], [], "", "<= $100", "", [], ""⟩], true⟩,
    ⟨⟨x38, "4", some 14⟩, [], true⟩,
    ⟨⟨x38, "4/a", some 15⟩, [⟨.penalty, "violator under Schedule III", "$200 plus 15 cents per pound", ["excess weight 100 to 5,000 lbs"], [], "", "$200 + 15 cents/lb", "", [], ""⟩], true⟩,
    ⟨⟨x38, "4/b", some 16⟩, [⟨.penalty, "violator under Schedule III", "presumptive fine $350 plus 20 cents/lb", ["excess weight 5,001 to 10,000 lbs"], [], "", "$350 + 20 cents/lb", "", [], ""⟩], true⟩,
    ⟨⟨x38, "4/c", some 17⟩, [⟨.penalty, "violator under Schedule III", "presumptive fine $500 plus 30 cents/lb", ["excess weight > 10,000 lbs"], [], "", "$500 + 30 cents/lb", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s818_440 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "", none⟩, [⟨.penalty, "person procuring, aiding or abetting", "subject to penalty for principal violator", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s818_450 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "", none⟩, [⟨.penalty, "violator of chapter", "civil penalty under ORS 825.950", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s818_010, c_s818_012, c_s818_030, c_s818_040, c_s818_050, c_s818_060, c_s818_070, c_s818_080, c_s818_090, c_s818_100, c_s818_105, c_s818_110, c_s818_120, c_s818_130, c_s818_140, c_s818_150, c_s818_160, c_s818_170, c_s818_200, c_s818_205, c_s818_210, c_s818_220, c_s818_225, c_s818_230, c_s818_235, c_s818_240, c_s818_250, c_s818_260, c_s818_270, c_s818_300, c_s818_310, c_s818_320, c_s818_330, c_s818_340, c_s818_350, c_s818_400, c_s818_410, c_s818_420, c_s818_430, c_s818_440, c_s818_450]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s818_010, c_s818_012, c_s818_030, c_s818_040, c_s818_050, c_s818_060, c_s818_070, c_s818_080, c_s818_090, c_s818_100, c_s818_105, c_s818_110, c_s818_120, c_s818_130, c_s818_140, c_s818_150, c_s818_160, c_s818_170, c_s818_200, c_s818_205, c_s818_210, c_s818_220, c_s818_225, c_s818_230].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s818_235, c_s818_240, c_s818_250, c_s818_260, c_s818_270, c_s818_300, c_s818_310, c_s818_320, c_s818_330, c_s818_340, c_s818_350, c_s818_400, c_s818_410, c_s818_420, c_s818_430, c_s818_440, c_s818_450].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T818.N0
