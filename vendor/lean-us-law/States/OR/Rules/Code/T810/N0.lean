import UsLaw.Kernel.Norm
import States.OR.Code.T810.S0

namespace States.OR.Rules.Code.T810.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T810.«s810.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T810.«s810.012»
noncomputable abbrev x2 : Sec := States.OR.Code.T810.«s810.020»
noncomputable abbrev x3 : Sec := States.OR.Code.T810.«s810.022»
noncomputable abbrev x4 : Sec := States.OR.Code.T810.«s810.030»
noncomputable abbrev x5 : Sec := States.OR.Code.T810.«s810.040»
noncomputable abbrev x6 : Sec := States.OR.Code.T810.«s810.045»
noncomputable abbrev x7 : Sec := States.OR.Code.T810.«s810.050»
noncomputable abbrev x8 : Sec := States.OR.Code.T810.«s810.060»
noncomputable abbrev x9 : Sec := States.OR.Code.T810.«s810.070»
noncomputable abbrev x10 : Sec := States.OR.Code.T810.«s810.080»
noncomputable abbrev x11 : Sec := States.OR.Code.T810.«s810.090»
noncomputable abbrev x12 : Sec := States.OR.Code.T810.«s810.100»
noncomputable abbrev x13 : Sec := States.OR.Code.T810.«s810.110»
noncomputable abbrev x14 : Sec := States.OR.Code.T810.«s810.120»
noncomputable abbrev x15 : Sec := States.OR.Code.T810.«s810.130»
noncomputable abbrev x16 : Sec := States.OR.Code.T810.«s810.140»
noncomputable abbrev x17 : Sec := States.OR.Code.T810.«s810.150»
noncomputable abbrev x18 : Sec := States.OR.Code.T810.«s810.160»
noncomputable abbrev x19 : Sec := States.OR.Code.T810.«s810.170»
noncomputable abbrev x20 : Sec := States.OR.Code.T810.«s810.180»
noncomputable abbrev x21 : Sec := States.OR.Code.T810.«s810.200»
noncomputable abbrev x22 : Sec := States.OR.Code.T810.«s810.210»
noncomputable abbrev x23 : Sec := States.OR.Code.T810.«s810.212»
noncomputable abbrev x24 : Sec := States.OR.Code.T810.«s810.214»
noncomputable abbrev x25 : Sec := States.OR.Code.T810.«s810.220»
noncomputable abbrev x26 : Sec := States.OR.Code.T810.«s810.230»
noncomputable abbrev x27 : Sec := States.OR.Code.T810.«s810.240»
noncomputable abbrev x28 : Sec := States.OR.Code.T810.«s810.243»
noncomputable abbrev x29 : Sec := States.OR.Code.T810.«s810.245»
noncomputable abbrev x30 : Sec := States.OR.Code.T810.«s810.247»
noncomputable abbrev x31 : Sec := States.OR.Code.T810.«s810.250»
noncomputable abbrev x32 : Sec := States.OR.Code.T810.«s810.260»
noncomputable abbrev x33 : Sec := States.OR.Code.T810.«s810.300»
noncomputable abbrev x34 : Sec := States.OR.Code.T810.«s810.310»
noncomputable abbrev x35 : Sec := States.OR.Code.T810.«s810.320»
noncomputable abbrev x36 : Sec := States.OR.Code.T810.«s810.330»
noncomputable abbrev x37 : Sec := States.OR.Code.T810.«s810.340»
noncomputable abbrev x38 : Sec := States.OR.Code.T810.«s810.350»
noncomputable abbrev x39 : Sec := States.OR.Code.T810.«s810.365»
noncomputable abbrev x40 : Sec := States.OR.Code.T810.«s810.370»
noncomputable abbrev x41 : Sec := States.OR.Code.T810.«s810.375»
noncomputable abbrev x42 : Sec := States.OR.Code.T810.«s810.400»
noncomputable abbrev x43 : Sec := States.OR.Code.T810.«s810.410»
noncomputable abbrev x44 : Sec := States.OR.Code.T810.«s810.412»
noncomputable abbrev x45 : Sec := States.OR.Code.T810.«s810.415»
noncomputable abbrev x46 : Sec := States.OR.Code.T810.«s810.420»
noncomputable abbrev x47 : Sec := States.OR.Code.T810.«s810.425»
noncomputable abbrev x48 : Sec := States.OR.Code.T810.«s810.430»
noncomputable abbrev x49 : Sec := States.OR.Code.T810.«s810.434»
noncomputable abbrev x50 : Sec := States.OR.Code.T810.«s810.435»
noncomputable abbrev x51 : Sec := States.OR.Code.T810.«s810.436»
noncomputable abbrev x52 : Sec := States.OR.Code.T810.«s810.437»
noncomputable abbrev x53 : Sec := States.OR.Code.T810.«s810.438»
noncomputable abbrev x54 : Sec := States.OR.Code.T810.«s810.441»
noncomputable abbrev x55 : Sec := States.OR.Code.T810.«s810.442»
noncomputable abbrev x56 : Sec := States.OR.Code.T810.«s810.444»
noncomputable abbrev x57 : Sec := States.OR.Code.T810.«s810.448»
noncomputable abbrev x58 : Sec := States.OR.Code.T810.«s810.450»
noncomputable abbrev x59 : Sec := States.OR.Code.T810.«s810.460»
noncomputable abbrev x60 : Sec := States.OR.Code.T810.«s810.480»
noncomputable abbrev x61 : Sec := States.OR.Code.T810.«s810.490»
noncomputable abbrev x62 : Sec := States.OR.Code.T810.«s810.500»
noncomputable abbrev x63 : Sec := States.OR.Code.T810.«s810.510»
noncomputable abbrev x64 : Sec := States.OR.Code.T810.«s810.520»
noncomputable abbrev x65 : Sec := States.OR.Code.T810.«s810.530»
noncomputable abbrev x66 : Sec := States.OR.Code.T810.«s810.540»
noncomputable abbrev x67 : Sec := States.OR.Code.T810.«s810.550»
noncomputable abbrev x68 : Sec := States.OR.Code.T810.«s810.560»

noncomputable def c_s810_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.effect, "ORS 810.010", "designates road authorities exercising highway jurisdiction", [], ["maintenance responsibility not included"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.effect, "Department of Transportation", "road authority for state and interstate highways", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.effect, "county governing body", "road authority for county roads outside cities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.effect, "city governing body", "road authority for non-state highways in city", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.effect, "other municipal or local body", "road authority for non-state highways within boundaries", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.effect, "federal authority", "road authority for highways on federal lands", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s810_012 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.power, "Oregon Transportation Commission", "establish procedures and certify C.F.R. compliance", [], [], "", "", "roads under city/county authority", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s810_020 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.power, "road authority", "prohibit or restrict throughway use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.other, "road authority", "prohibit or restrict parades on throughway", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.other, "road authority", "prohibit or restrict nonmotorized traffic on throughway", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c", some 3⟩, [⟨.other, "road authority", "prohibit or restrict motorcycles or mopeds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 4⟩, [⟨.effect, "throughway regulation", "effective when appropriate signs erected", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 5⟩, [⟨.penalty, "violator of restriction", "penalties provided under ORS 811.445", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 6⟩, [⟨.effect, "Oregon Transportation Commission", "acts as road authority under section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s810_022 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.power, "road authority", "allow operation of otherwise prohibited vehicle", ["conditions in (1) to (3) met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1", some 0⟩, [⟨.other, "road authority", "vehicle operated in parade", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.other, "road authority", "operated with road authority approval and conditions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.other, "road authority", "complies with size and weight limits", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s810_030 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.power, "road authority", "impose highway restrictions on own highways", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.purpose, "road authority", "protect highway from undue damage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.purpose, "road authority", "protect general public interest and safety", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 3⟩, [], true⟩,
    ⟨⟨x4, "2/a", some 4⟩, [⟨.power, "road authority", "prohibit operation of any vehicle class", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b", some 5⟩, [⟨.power, "road authority", "impose weight or dimension limits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/c", some 6⟩, [⟨.power, "road authority", "impose other necessary restrictions", [], ["no authority to impose speed restrictions"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 7⟩, [⟨.procedure, "road authority", "impose restrictions or limitations by proper order", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "restrictions or limitations", "effective when appropriate signs erected", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "road authority", "erect and conspicuously maintain signs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 8⟩, [⟨.penalty, "violator of restrictions", "penalties provided under ORS 818.130", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s810_040 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.power, "road authority", "designate truck routes and prohibit heavy vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1", some 0⟩, [], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [⟨.prohibition, "incorporated city governing body", "designate or prohibit on state highway", [], ["written consent of ODOT"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [⟨.prohibition, "incorporated city governing body", "designate or prohibit on county road", [], ["written consent of county governing body"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 3⟩, [⟨.procedure, "road authority", "impose designation or prohibition by official act", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 4⟩, [⟨.duty, "road authority", "erect and maintain conspicuous signs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 5⟩, [⟨.effect, "prohibition or designation", "effective when signs posted", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 6⟩, [⟨.penalty, "violator of requirements", "penalties provided under ORS 811.450", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s810_045 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.power, "board of county commissioners", "designate segment as safety corridor", [], [], "", "maximum 2 at one time", "county roads where county is road authority", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "board of county commissioners", "satisfy criteria established by board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/a", some 2⟩, [⟨.duty, "board of county commissioners", "establish objective safety corridor criteria", [], [], "before designating safety corridor", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b", some 3⟩, [⟨.duty, "board of county commissioners", "establish regular community engagement requirements", [], [], "before designating safety corridor", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 4⟩, [⟨.duty, "counties", "post signs indicating fines are doubled", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/a", some 6⟩, [⟨.penalty, "person charged with specified violation", "presumptive fine under ORS 153.020", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/b", some 7⟩, [⟨.penalty, "person convicted of specified misdemeanor", "minimum fine 20 percent of maximum", [], [], "", "20 percent of maximum fine", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/c", some 8⟩, [⟨.penalty, "person convicted of specified felony", "minimum fine two percent of maximum", [], [], "", "2 percent of maximum fine", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/d", some 9⟩, [], true⟩,
    ⟨⟨x6, "4/d/A", some 10⟩, [⟨.other, "board", "apply fine rules to specified violations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/d/B", some 11⟩, [⟨.other, "board", "apply fine rules to speeding violations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/d/C", some 12⟩, [⟨.other, "board", "apply fine rules to reckless driving", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/d/D", some 13⟩, [⟨.other, "board", "apply fine rules to DUII", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/d/E", some 14⟩, [⟨.other, "board", "apply fine rules to collision duty failure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/d/F", some 15⟩, [⟨.other, "board", "apply fine rules to suspended/revoked driving", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/d/G", some 16⟩, [⟨.other, "board", "apply fine rules to fleeing police officer", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s810_050 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.power, "Department of Transportation", "authorize excess size or weight movement", ["federal law permits excess limits"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [⟨.duty, "Department of Transportation", "establish limits necessary for federal funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [⟨.procedure, "Department of Transportation", "exercise authority by rule, resolution or permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 3⟩, [⟨.power, "Department of Transportation", "prohibit movement by rule to qualify funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 4⟩, [⟨.power, "other road authorities", "increase or decrease limits on own highways", ["department exercises authority under section"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/a", some 5⟩, [⟨.prohibition, "other road authorities", "exceed department maximum or prohibit permitted vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/b", some 6⟩, [⟨.procedure, "other road authorities", "exercise authority by rule, resolution, ordinance, permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 7⟩, [⟨.penalty, "violator of established limits", "penalties under ORS 818.060 and 818.340", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s810_060 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.duty, "road authority", "adopt rule/ordinance allowing excess weight/size", ["highway capable of carrying excess"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1", some 0⟩, [⟨.procedure, "road authority", "exercise authority by rule, resolution, ordinance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.prohibition, "road authority", "authorize vehicle exceeding statutory height limits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.power, "road authority", "amend, rescind or repeal rule/ordinance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 3⟩, [⟨.effect, "rule, resolution or ordinance", "subject to limits under ORS 810.050", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 4⟩, [⟨.duty, "road authority", "fix maximum weight, dimensions, vehicle types", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "6", some 5⟩, [⟨.procedure, "road authority", "file duplicate rule/resolution with Secretary", [], [], "", "", "Department of Transportation only", [], ""⟩], true⟩,
    ⟨⟨x8, "7", some 6⟩, [⟨.exemption, "excess-limit vehicle operator", "variance permit under ORS 818.200 not required", [], [], "after effective date", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "8", some 7⟩, [⟨.penalty, "violator of established limits", "penalties provided under ORS 818.060", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s810_070 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.power, "road authority", "permit golf carts on adjacent highways", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1", some 0⟩, [⟨.procedure, "road authority", "exercise authority by ordinance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.duty, "road authority", "exercise only where combined operation safe", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.power, "road authority", "prescribe rules and regulate combined operation", [], ["no vehicle equipment law requirement"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 3⟩, [⟨.effect, "designation and rules", "effective when appropriate signs posted", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5", some 4⟩, [⟨.exemption, "qualifying golf carts", "qualify for exemptions under ORS 820.210", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "6", some 5⟩, [⟨.effect, "ORS 810.070", "applies only to specified residential developments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "7", some 6⟩, [⟨.effect, "ORS 810.070", "neither grants nor limits ODOT authority", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s810_080 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.power, "road authorities", "regulate pedestrian movement upon highways", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [⟨.power, "road authorities", "establish and mark crosswalks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [⟨.power, "road authorities", "close crosswalk and prohibit crossing by signs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/c", some 3⟩, [⟨.power, "road authorities", "prohibit pedestrian crossing outside crosswalks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 4⟩, [⟨.effect, "ORS 810.080", "neither grants nor limits ODOT authority", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s810_090 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.permission, "bicycle racing participants", "race on highway", ["approved by road authority", "under imposed conditions"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s810_100 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.power, "incorporated community", "regulate animal traffic on streets; designate bridle paths", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s810_110 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], true⟩,
    ⟨⟨x13, "1/a", some 1⟩, [⟨.power, "road authority", "designate through highway by traffic control devices", [], [], "", "", "own highways", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b", some 2⟩, [⟨.power, "road authority", "designate yield or stop intersections or junctions", [], [], "", "", "own highways", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 3⟩, [⟨.effect, "Oregon Transportation Commission", "act as road authority in lieu of ODOT", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s810_120 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], true⟩,
    ⟨⟨x14, "1/a", some 1⟩, [⟨.power, "road authority", "determine hazardous passing or left-driving locations", [], [], "", "", "own highways", [], ""⟩], true⟩,
    ⟨⟨x14, "1/b", some 2⟩, [⟨.power, "road authority", "establish no passing zones", [], [], "", "", "own highways", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 3⟩, [], true⟩,
    ⟨⟨x14, "2/a", some 4⟩, [⟨.duty, "road authority", "determine need per ODOT standards and procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/b", some 5⟩, [⟨.duty, "road authority", "mark zone by signs or yellow unbroken line", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 6⟩, [⟨.penalty, "violator", "penalties under ORS 811.420", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s810_130 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.effect, "Oregon Transportation Commission", "act as road authority in lieu of ODOT", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1", some 0⟩, [⟨.power, "road authority", "designate one-way highway, section or specific lane", [], [], "", "", "own highways", [], ""⟩], true⟩,
    ⟨⟨x15, "1/a", some 1⟩, [⟨.prohibition, "local authority", "designate commission highway as one-way", [], ["prior written consent of commission"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/b", some 2⟩, [⟨.prohibition, "city", "designate county highway as one-way", [], ["prior written consent of county"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 3⟩, [⟨.power, "road authority", "designate safety zones and regulate traffic", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 4⟩, [⟨.power, "road authority", "prohibit intersection turns or U-turns", ["traffic conditions warrant"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 5⟩, [⟨.power, "road authority", "require different course at intersections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5", some 6⟩, [⟨.power, "road authority", "designate public transit counter-flow locations", ["engineering study indicates safety"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s810_140 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.power, "road authority", "designate exclusive bus or HOV lanes", [], [], "", "", "own highways", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.procedure, "road authority", "impose restriction by proper order", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "road authority", "maintain signs at affected ends and necessary places", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [⟨.penalty, "violator", "penalties under ORS 811.265", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s810_150 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "road authority or installer", "design and install bicycle-safe grates and covers", [], [], "", "", "traffic openings on bike-accessible ways", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.power, "Department of Transportation", "adopt public way construction guidelines", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s810_160 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.power, "road authority", "exclusive authority to regulate stopping, standing, parking", [], ["otherwise provided in section", "s:own highways"], "", "", "", [], ""⟩,
        ⟨.effect, "Oregon Transportation Commission", "act as road authority in lieu of ODOT", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1", some 0⟩, [], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [⟨.power, "Oregon Transportation Commission", "exclusive authority over stopping, standing, parking", [], ["highway routed over city street", "s:state highways in city"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [⟨.power, "Oregon Transportation Commission", "exclusive authority over stopping, standing, parking", ["access restricted before city inclusion", "s:state highways in city"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 3⟩, [⟨.power, "road authorities other than commission", "permit angle parking under their jurisdiction", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "road authority", "permit angle parking on state highway", ["commission determines insufficient width"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 4⟩, [⟨.duty, "Oregon Transportation Commission", "impose parking regulations by resolution or order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 5⟩, [⟨.duty, "Oregon Transportation Commission", "place and maintain notice signs or markings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5", some 6⟩, [⟨.penalty, "violator", "penalties under ORS 811.575", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s810_170 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.duty, "Oregon Transportation Commission", "designate winter recreation parking locations", [], [], "after consultation", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.duty, "Oregon Transportation Commission", "establish priorities for plowing designated locations", [], [], "after consultation", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "remove snow according to commission priorities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/a", some 2⟩, [⟨.permission, "Department of Transportation", "perform snow removal itself", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/b", some 3⟩, [⟨.permission, "Department of Transportation", "contract for snow removal", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Department of Transportation", "pay contracts from ORS 802.110 funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 4⟩, [⟨.power, "Oregon Transportation Commission", "agree with law enforcement to enforce 811.590", [], [], "after consultation", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s810_180 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [], true⟩,
    ⟨⟨x20, "1/a", some 1⟩, [⟨.definition, "Designated speed", "speed designated as maximum permissible speed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/b", some 2⟩, [⟨.definition, "Statutory speed", "speed established under ORS 811.111 or 811.105", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/a", some 4⟩, [⟨.effect, "designated speed", "is speed limit", ["highway subject to ORS 811.111 statutory limit"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/b", some 5⟩, [⟨.effect, "speed exceeding designated speed", "prima facie evidence of basic rule violation", ["no limit other than 811.111(1)(b)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 6⟩, [⟨.power, "Department of Transportation", "establish interstate designated speeds by rule", ["statutory speed not reasonable or safe"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/a", some 7⟩, [], true⟩,
    ⟨⟨x20, "3/a/A", some 8⟩, [⟨.prohibition, "Department of Transportation", "establish designated speed over 65 mph", [], [], "", "65 mph; s:vehicles in 811.111(1)(b)", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/a/B", some 9⟩, [⟨.prohibition, "Department of Transportation", "establish designated speed over 70 mph", [], [], "", "70 mph; s:all other vehicles", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/b", some 10⟩, [⟨.duty, "Department of Transportation", "set truck speed at least 5 mph lower", ["designated speed exceeds 65 mph", "a:5 mph lower"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/c", some 11⟩, [⟨.duty, "Department of Transportation", "act only after engineering and traffic investigation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/d", some 12⟩, [⟨.procedure, "Department of Transportation", "effective upon posting notice signs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4/a", some 14⟩, [⟨.power, "Department of Transportation", "establish designated speed outside city by rule", [], [], "", "", "state highway outside city", [], ""⟩,
        ⟨.prohibition, "Department of Transportation", "exceed ORS 811.111 limits or 55 mph", [], [], "", "55 mph limit", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4/b", some 15⟩, [⟨.duty, "Department of Transportation", "act only after engineering and traffic investigation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4/c", some 16⟩, [⟨.procedure, "Department of Transportation", "effective upon posting notice signs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5", some 17⟩, [⟨.power, "Department of Transportation", "establish designated speed upon road authority request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5/a", some 18⟩, [⟨.duty, "requesting road authority", "state recommended designated speed in written request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5/b", some 19⟩, [⟨.duty, "Department of Transportation", "act only after engineering and traffic investigation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5/c", some 20⟩, [⟨.duty, "Department of Transportation", "provide affected road authorities notice and hearing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5/d", some 21⟩, [⟨.right, "road authority", "file written objection to proposed speed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5/e", some 22⟩, [⟨.procedure, "Department of Transportation", "effective upon posting notice signs", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "road authority with jurisdiction", "bear expense of erecting signs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5/f", some 23⟩, [⟨.power, "Department of Transportation", "delegate authority for low-volume or unpaved highways", ["criteria adopted by department"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5/g", some 24⟩, [⟨.power, "Department of Transportation", "delegate authority to specified counties or city", ["criteria adopted by department"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Clackamas, Marion, Multnomah or city", "provide written notice to department", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "delegated designated speed", "effective 30 days after department notice", [], [], "30 days after notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "6", some 25⟩, [⟨.power, "Department of Transportation", "override ocean shore speed below 25 mph", [], [], "", "less than 25 mph; s:ocean shores", "", [], ""⟩], true⟩,
    ⟨⟨x20, "6/a", some 26⟩, [⟨.duty, "Department of Transportation", "act only on basis of investigation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "6/b", some 27⟩, [⟨.procedure, "Department of Transportation", "effective upon posting signs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "7", some 28⟩, [⟨.power, "road authority", "adopt designated speed in parks", [], [], "", "", "parks", [], ""⟩,
        ⟨.duty, "road authority", "post and maintain signs at park entrances", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "8", some 29⟩, [⟨.power, "road authority", "establish temporary designated speed by ordinance or order", ["protect highway or public and worker safety"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "8/a", some 30⟩, [], true⟩,
    ⟨⟨x20, "8/a/A", some 31⟩, [⟨.procedure, "road authority", "apply for specific period for all vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "8/a/B", some 32⟩, [⟨.procedure, "road authority", "apply for specified period for damaging vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "8/b", some 33⟩, [⟨.prohibition, "road authority", "establish permanent speed under subsection (8)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "8/c", some 34⟩, [], true⟩,
    ⟨⟨x20, "8/c/A", some 35⟩, [⟨.duty, "road authority", "specify hazard, damage or condition in ordinance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "8/c/B", some 36⟩, [⟨.duty, "road authority", "limit effective time to specified hazard duration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "8/d", some 37⟩, [⟨.duty, "road authority", "impose by written ordinance; post notice signs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "9", some 38⟩, [⟨.power, "road authority", "establish emergency speed on highway", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "9/a", some 39⟩, [⟨.procedure, "road authority", "effective upon posting signs complying with 810.200", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "9/b", some 40⟩, [⟨.duty, "road authority", "bear expense of posting emergency speed signs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "9/c", some 41⟩, [⟨.effect, "emergency speed", "effective for not more than 120 days", [], [], "maximum 120 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "10", some 42⟩, [⟨.power, "road authority", "establish designated speed 5 mph lower by ordinance", [], [], "", "5 mph lower", "", [], ""⟩], true⟩,
    ⟨⟨x20, "10/a", some 43⟩, [⟨.effect, "highway", "must be located in residence district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "10/b", some 44⟩, [], true⟩,
    ⟨⟨x20, "10/b/A", some 45⟩, [⟨.other, "road authority", "determines volume under 2000 vehicles per day", [], [], "", "under 2000 vehicles per day", "", [], ""⟩], true⟩,
    ⟨⟨x20, "10/b/B", some 46⟩, [⟨.other, "traffic control device", "indicates presence of pedestrians or bicyclists", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "10/c", some 47⟩, [⟨.duty, "road authority", "post signs at ends and necessary places", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "11", some 48⟩, [⟨.power, "city", "establish speed up to 10 mph lower", [], [], "", "up to 10 mph lower; not below 20 mph", "", [], ""⟩], true⟩,
    ⟨⟨x20, "11/a", some 49⟩, [⟨.effect, "highway", "must be located in residence district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "11/b", some 50⟩, [⟨.prohibition, "city", "establish speed under subsection on arterial highway", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "11/c", some 51⟩, [⟨.procedure, "city", "effective upon posting notice signs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "12", some 52⟩, [⟨.definition, "residence district", "includes non-business territory with alley dwelling access", [], [], "", "", "subsection (11)", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52]⟩

noncomputable def c_s810_200 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], true⟩,
    ⟨⟨x21, "1/a", some 1⟩, [⟨.duty, "Oregon Transportation Commission", "adopt uniform standards manual for devices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/b", some 2⟩, [⟨.power, "Oregon Transportation Commission", "provide uniform marking and signing system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/c", some 3⟩, [⟨.power, "Oregon Transportation Commission", "determine character or type of devices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 4⟩, [], true⟩,
    ⟨⟨x21, "2/a", some 5⟩, [⟨.duty, "Oregon Transportation Commission", "correlate marking and signing with other states", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/b", some 6⟩, [⟨.duty, "Oregon Transportation Commission", "make traffic control devices uniform as practicable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/c", some 7⟩, [⟨.duty, "any person", "conform devices to commission-approved specifications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/d", some 8⟩, [⟨.duty, "installer of devices", "illuminate stop and yield signs at night", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s810_210 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.power, "Oregon Transportation Commission", "exclusive jurisdiction over railroad-highway crossing devices", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Transportation Commission", "determine character of crossing warning device", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.duty, "road authority", "place, maintain and control traffic devices", [], [], "", "", "its own highway", [], ""⟩,
        ⟨.duty, "commission", "act as road authority under section", [], [], "", "", "state highways", [], ""⟩], true⟩,
    ⟨⟨x22, "2/a", some 2⟩, [⟨.duty, "road authority", "conform traffic control devices to manual", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/b", some 3⟩, [⟨.power, "commission", "supervise placing and operating traffic devices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/c", some 4⟩, [⟨.power, "commission", "exclusive authority over state highway traffic devices", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "other authority", "erect, maintain or operate device", [], ["written approval of commission", "s:state highway"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/d", some 5⟩, [⟨.duty, "city governing body", "submit findings and recommendations to director", ["device on selected state highway"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director of Transportation", "notify city and place device", ["director approves"], [], "", "", "", [], ""⟩,
        ⟨.effect, "findings and recommendations", "considered approved", [], [], "after 90 days without notice", "", "", [], ""⟩,
        ⟨.duty, "Director of Transportation", "place device per findings and recommendations", [], [], "after 90 days without notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/e", some 6⟩, [⟨.power, "commission", "classify, designate and mark state highways", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s810_212 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.duty, "road authority", "show speed limit in mph", ["sign expresses speed in km/h"], [], "", "", "", [], ""⟩,
        ⟨.duty, "road authority", "print mph limit above km/h limit", ["sign expresses speed in km/h"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s810_214 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.duty, "Oregon Transportation Commission", "adopt uniform standards for signs", [], [], "", "", "prohibiting unmuffled engine brakes", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.power, "Oregon Transportation Commission", "provide uniform system of posting signs", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "road authority", "inform unmuffled engine braking prohibited; fine", [], [], "", "", "posted sign", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [⟨.duty, "road authority", "conform signs to commission-approved specifications", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "commission", "use signs with internationally recognized symbols", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s810_220 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.exemption, "road authorities", "pre-1975 official traffic devices exempt from specs", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "official traffic control devices", "post-1975 new specs do not apply", ["device in place June 27 1975"], [], "", "", "", [], ""⟩,
        ⟨.duty, "road authorities", "alter or relocate devices to comply", [], [], "reasonable period after June 27 1975", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s810_230 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [], true⟩,
    ⟨⟨x26, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x26, "1/a/A", some 2⟩, [⟨.prohibition, "any person", "place or display imitating traffic device", [], ["authority under ORS 810.200 or 810.210"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/a/B", some 3⟩, [⟨.prohibition, "any person", "place device attempting to direct traffic", [], ["authority under ORS 810.200 or 810.210"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/a/C", some 4⟩, [⟨.prohibition, "any person", "place device hiding or interfering effectiveness", [], ["authority under ORS 810.200 or 810.210"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/b", some 5⟩, [⟨.prohibition, "any person", "place traffic sign bearing commercial advertising", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 6⟩, [⟨.exemption, "authorized organization", "place authorized signs bearing organization name", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 7⟩, [⟨.effect, "prohibited sign, signal, device", "public nuisance", [], [], "", "", "", [], ""⟩,
        ⟨.power, "road authority", "remove prohibited device without notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4", some 8⟩, [⟨.penalty, "violator", "Class B traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s810_240 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.prohibition, "any person", "alter, deface, injure, remove device", ["with criminal negligence, without authority"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.penalty, "violator", "Class A traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s810_243 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.permission, "road authority", "operate school flashing light", [], ["subsection (2)", "t:times children scheduled to arrive/leave"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.permission, "road authority", "operate school flashing light", ["conditions in 2/a and 2/b", "t:7 a.m. to 5 p.m."], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x28, "2/b", some 3⟩, [], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s810_245 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.power, "road authority", "post signs giving notice of 811.235", [], [], "", "", "", [], ""⟩,
        ⟨.power, "road authority", "develop petition and payment procedures", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s810_247 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.duty, "road authority", "place signs before multilane roundabout", [], [], "", "", "multilane roundabout under jurisdiction", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s810_250 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.exemption, "accused person", "no conviction if device missing/illegible", ["device required for vehicle offense"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.effect, "vehicle code section", "effective though no devices erected", ["section does not require devices"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 2⟩, [⟨.effect, "traffic control device", "presumed placed by lawful authority", [], ["contrary established by competent evidence"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "4", some 3⟩, [⟨.effect, "traffic control device", "presumed compliant with vehicle code", [], ["contrary established by competent evidence"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s810_260 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.power, "Department of Transportation", "adopt standards for signal operating devices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x32, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x32, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x32, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x32, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x32, "2", some 6⟩, [⟨.power, "Department of Transportation", "adopt rules on priorities and preemption", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2/a", some 7⟩, [], true⟩,
    ⟨⟨x32, "2/b", some 8⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s810_300 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [⟨.duty, "court", "release person on adequate appearance undertaking", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "accept or require appearance security", [], [], "", "", "traffic crime", [], ""⟩], true⟩,
    ⟨⟨x33, "1/a", some 1⟩, [⟨.permission, "court", "accept automobile membership card as security", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/b", some 2⟩, [⟨.permission, "court", "accept guaranteed arrest bond certificate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/c", some 3⟩, [⟨.permission, "court", "accept driver license as security", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/d", some 4⟩, [⟨.permission, "court", "require sum as security", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 5⟩, [⟨.power, "magistrate or clerk", "accept security for traffic crime appearance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2/a", some 6⟩, [⟨.duty, "court", "return security upon delivery of amount", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "apply deposited moneys against security amount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2/b", some 7⟩, [⟨.duty, "magistrate", "forward security and documents to court", ["magistrate lacks jurisdiction"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s810_310 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [⟨.effect, "current valid state license", "acceptable as security deposit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1", some 0⟩, [⟨.duty, "magistrate or authorized clerk", "issue court bail driver permit", [], [], "upon acceptance of license", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [⟨.duty, "court", "return license to person", ["person appears at fixed time", "u:taken up under ORS 809.275"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 2⟩, [⟨.duty, "court", "forward license and failure notifications", ["person fails to appear"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "take action on license and notice", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s810_320 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [⟨.effect, "unexpired arrest bond certificate", "acceptable as security deposit", [], ["felony", "a:not exceeding $1,000"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1", some 0⟩, [⟨.effect, "unexpired arrest bond certificate", "must have qualified surety company", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [⟨.effect, "surety for certificate", "subject to forfeiture or enforcement provisions", ["individual does not appear"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s810_330 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.effect, "unexpired membership card", "acceptable as security deposit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1", some 0⟩, [], true⟩,
    ⟨⟨x36, "1/a", some 1⟩, [⟨.effect, "unexpired membership card", "usable for state/city traffic offenses", [], [], "", "amount not exceeding $1,000", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/b", some 2⟩, [⟨.effect, "unexpired membership card", "usable when authorized under specified statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 3⟩, [⟨.effect, "unexpired membership card", "must be from association maintaining deposit", [], [], "", "$2,000 in cash or bonds", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3", some 4⟩, [⟨.duty, "magistrate or officer", "notify association of forfeiture by mail", [], [], "upon declaring forfeiture", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "4", some 5⟩, [⟨.duty, "association", "remit forfeited security amount", [], [], "within five days of notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "4/a", some 6⟩, [⟨.duty, "State Treasurer", "pay security amount to officer", ["association fails to remit"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "4/b", some 7⟩, [⟨.duty, "State Treasurer", "deduct amount from association deposit", ["association fails to remit"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "4/c", some 8⟩, [⟨.duty, "State Treasurer", "notify association to deposit like sum", ["association fails to remit"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "5", some 9⟩, [⟨.prohibition, "court", "accept association membership cards as security", ["association defaults for 10 days"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "6", some 10⟩, [⟨.duty, "officer", "return membership card to association", [], [], "upon payment of security amount", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s810_340 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [⟨.duty, "court", "conform traffic offense proceedings to code", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 1⟩, [⟨.power, "courts and justices of peace", "concurrent jurisdiction over financial responsibility offenses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s810_350 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [], true⟩,
    ⟨⟨x38, "1/a", some 1⟩, [⟨.duty, "court or judicial officer", "make vehicle owner or lessee codefendant", [], [], "appearance not made within 15 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "1/b", some 2⟩, [⟨.power, "court or judicial officer", "dismiss charges against driver", ["conditions in 1/b/A and 1/b/B"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "1/b/A", some 3⟩, [], true⟩,
    ⟨⟨x38, "1/b/B", some 4⟩, [], true⟩,
    ⟨⟨x38, "2", some 5⟩, [⟨.effect, "provisions of section", "apply to enumerated offenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/a", some 6⟩, [], true⟩,
    ⟨⟨x38, "2/b", some 7⟩, [], true⟩,
    ⟨⟨x38, "2/c", some 8⟩, [], true⟩,
    ⟨⟨x38, "2/d", some 9⟩, [], true⟩,
    ⟨⟨x38, "2/e", some 10⟩, [], true⟩,
    ⟨⟨x38, "2/f", some 11⟩, [], true⟩,
    ⟨⟨x38, "2/g", some 12⟩, [], true⟩,
    ⟨⟨x38, "2/h", some 13⟩, [], true⟩,
    ⟨⟨x38, "2/i", some 14⟩, [], true⟩,
    ⟨⟨x38, "2/j", some 15⟩, [], true⟩,
    ⟨⟨x38, "2/k", some 16⟩, [], true⟩,
    ⟨⟨x38, "2/L", some 17⟩, [], true⟩,
    ⟨⟨x38, "2/m", some 18⟩, [], true⟩,
    ⟨⟨x38, "2/n", some 19⟩, [], true⟩,
    ⟨⟨x38, "2/o", some 20⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s810_365 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "", none⟩, [⟨.power, "court and department", "take authorized failure-to-appear actions", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "court or prosecutor", "issue warrant or prosecute failure to appear", [], ["10-day notice letter sent by certified", "i:owner appears within 10 days"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s810_370 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "1", some 0⟩, [⟨.duty, "court", "forward record of traffic conviction to department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x40, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x40, "2", some 3⟩, [⟨.duty, "court", "forward record within 24 hours of sentencing", [], [], "within 24 hours of sentencing", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3", some 4⟩, [⟨.exemption, "court", "forwarding record of conviction for enumerated offenses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s810_375 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "1", some 0⟩, [], true⟩,
    ⟨⟨x41, "1/a", some 1⟩, [⟨.duty, "judge or clerk", "keep full record of traffic offense cases", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "1/b", some 2⟩, [⟨.duty, "judge or clerk", "send department abstract of conviction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "1/c", some 3⟩, [⟨.duty, "judge or clerk", "send department mandatory suspension/revocation judgment copy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "1/d", some 4⟩, [⟨.duty, "judge or clerk", "send department guilty except for insanity copy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2", some 5⟩, [⟨.duty, "Department of Transportation", "keep records open to public inspection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "3", some 6⟩, [], true⟩,
    ⟨⟨x41, "3/a", some 7⟩, [⟨.duty, "judge or clerk", "send information within required time", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "3/b", some 8⟩, [⟨.prohibition, "judge or clerk", "send information concerning excluded convictions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s810_400 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "", none⟩, [⟨.duty, "police officer", "be in uniform or display identification", [], [], "", "", "attempting to enforce traffic laws", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s810_410 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "1", some 0⟩, [⟨.power, "police officer", "arrest or cite for traffic crime", [], [], "", "", "within or outside jurisdiction", [], ""⟩], true⟩,
    ⟨⟨x43, "2", some 1⟩, [], true⟩,
    ⟨⟨x43, "2/a", some 2⟩, [⟨.power, "police officer", "issue citation for traffic violation", ["committed in officer's presence", "s:within or outside jurisdiction"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2/b", some 3⟩, [⟨.power, "police officer", "issue citation for traffic violation", ["probable cause from observing officer", "s:within or outside jurisdiction"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "3", some 4⟩, [], true⟩,
    ⟨⟨x43, "3/a", some 5⟩, [⟨.prohibition, "police officer", "arrest person for traffic violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "3/b", some 6⟩, [⟨.power, "police officer", "stop and detain for violation investigation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "3/c", some 7⟩, [⟨.power, "police officer", "inquire into reasonable suspicion criminal activity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "3/d", some 8⟩, [⟨.power, "police officer", "inquire to ensure safety or weapons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "3/e", some 9⟩, [⟨.power, "police officer", "request consent to search", ["officer informs of right to refuse"], ["implied consent searches"], "", "", "", [], ""⟩,
        ⟨.duty, "police officer", "ensure recorded informed voluntary consent", ["consent obtained"], ["implied consent searches"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "3/f", some 10⟩, [⟨.power, "police officer", "use reasonable force for stop safety", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "3/g", some 11⟩, [⟨.power, "police officer", "arrest person under ORS 133.310 (2)", ["person stopped and detained under section"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "4", some 12⟩, [⟨.power, "police officer", "issue citation for accident traffic offense", ["reasonable grounds from personal investigation"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s810_412 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "1", some 0⟩, [], true⟩,
    ⟨⟨x44, "1/a", some 1⟩, [⟨.prohibition, "police officer", "stop vehicle for improper headlight", ["vehicle has compliant headlight"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "1/b", some 2⟩, [⟨.prohibition, "police officer", "stop vehicle for improper taillight", ["vehicle has compliant taillight"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "1/c", some 3⟩, [⟨.prohibition, "police officer", "stop vehicle for improper brake light", ["vehicle has compliant brake light"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "1/d", some 4⟩, [⟨.prohibition, "police officer", "stop vehicle for taillight non-red", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "1/e", some 5⟩, [⟨.prohibition, "police officer", "stop vehicle for improper registration light", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "2", some 6⟩, [⟨.power, "police officer", "cite for light offense under (1)", ["driver already stopped for separate offense"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s810_415 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "", none⟩, [⟨.power, "law enforcement officer", "remove or direct removal of vehicle/cargo/debris", [], [], "", "", "at ORS 811.700 collision scene", [], ""⟩,
        ⟨.exemption, "person acting under section", "not liable for reasonable removal damage", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s810_420 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "1", some 0⟩, [], true⟩,
    ⟨⟨x46, "1/a", some 1⟩, [⟨.power, "uniformed police officer", "stop detain and cite speeding driver", ["officer observed speed recording"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "1/b", some 2⟩, [⟨.power, "uniformed police officer", "stop detain and cite speeding driver", ["probable cause from observing officer"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2", some 3⟩, [⟨.prohibition, "police officer", "issue citation from speed measuring device", [], ["passed approved device training course"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s810_425 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "1", some 0⟩, [], true⟩,
    ⟨⟨x47, "1/a", some 1⟩, [⟨.procedure, "police officer", "charge parking defendant via unsworn notice", ["notice states date place nature"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "1/b", some 2⟩, [⟨.procedure, "police officer", "=", ["notice states appearance time place"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "1/c", some 3⟩, [⟨.procedure, "police officer", "=", ["notice states issuing officer name"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "1/d", some 4⟩, [⟨.procedure, "police officer", "=", ["notice states vehicle license number"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "2", some 5⟩, [⟨.procedure, "police officer", "deliver notice or place on vehicle", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "filed duplicate original notice", "serves as complaint in case", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "court", "follow standard legal procedure otherwise", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "issuing officer", "need not observe act of parking", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "3", some 6⟩, [⟨.power, "circuit court and justice court", "concurrent jurisdiction over county parking offenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "4", some 7⟩, [⟨.exemption, "section", "does not apply to city ordinances", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "ORS 221.333", "applies to city ordinance prosecutions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s810_430 : Coverage :=
  ⟨x48, [
    ⟨⟨x48, "", none⟩, [⟨.power, "police officer", "move or require moving illegal vehicle", [], [], "", "", "parked or standing upon highway", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s810_434 : Coverage :=
  ⟨x49, [
    ⟨⟨x49, "1", some 0⟩, [], true⟩,
    ⟨⟨x49, "1/a", some 1⟩, [⟨.power, "city", "operate cameras photographing traffic device violators", [], [], "", "", "at own cost", [], ""⟩], true⟩,
    ⟨⟨x49, "1/b", some 2⟩, [⟨.power, "city", "operate cameras photographing speeding violators", [], [], "", "", "at own cost; a:11 mph or greater", [], ""⟩], true⟩,
    ⟨⟨x49, "2", some 3⟩, [⟨.power, "city", "mount cameras on street lights/places", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "3", some 4⟩, [], true⟩,
    ⟨⟨x49, "3/a", some 5⟩, [⟨.duty, "operating city", "provide public information campaign", [], [], "before citations issued", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "3/b", some 6⟩, [], true⟩,
    ⟨⟨x49, "3/b/A", some 7⟩, [⟨.duty, "operating city", "conduct evaluation on traffic safety effect", [], [], "once each biennium", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "3/b/B", some 8⟩, [⟨.duty, "operating city", "conduct evaluation on public acceptance degree", [], [], "once each biennium", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "3/b/C", some 9⟩, [⟨.duty, "operating city", "conduct evaluation on administration process", [], [], "once each biennium", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "4", some 10⟩, [⟨.duty, "operating city", "present evaluation to Legislative Assembly", [], [], "by March 1 odd-numbered years", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s810_435 : Coverage :=
  ⟨x50, [
    ⟨⟨x50, "1", some 0⟩, [⟨.permission, "party", "submit photographs into evidence in criminal proceeding", [], ["subsection (2)", "s:proving felony or Class A"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "2", some 1⟩, [], true⟩,
    ⟨⟨x50, "2/a", some 2⟩, [⟨.prohibition, "prosecution", "use photographs in violation criminal proceeding", [], ["proving violation of ORS 811.265"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "2/b", some 3⟩, [⟨.prohibition, "prosecution", "use photographs in violation criminal proceeding", [], ["proving ORS 811.111 by 11+ mph"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "2/c", some 4⟩, [⟨.prohibition, "prosecution", "use photographs in violation criminal proceeding", [], ["proving posted speed by 11+ mph"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s810_436 : Coverage :=
  ⟨x51, [
    ⟨⟨x51, "1", some 0⟩, [], true⟩,
    ⟨⟨x51, "1/a", some 1⟩, [⟨.power, "city", "issue ORS 811.265 citation from photographs", ["major entry route warning signs posted"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "1/b", some 2⟩, [⟨.power, "city", "=", ["device warning signs posted near device"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "1/c", some 3⟩, [⟨.power, "city", "=", ["yellow light duration meets ITE standard"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "1/d", some 4⟩, [⟨.power, "city", "=", ["citation mailed within 10 business days", "t:within 10 business days"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "1/e", some 5⟩, [⟨.power, "city", "=", ["owner given 30 days to respond", "t:30 days from mailing"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "1/f", some 6⟩, [⟨.power, "city", "=", ["officer or agent signs citation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "2", some 7⟩, [⟨.prohibition, "city", "issue ORS 811.265 photo red light citation", ["ORS 810.437 citation issued same episode"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "3", some 8⟩, [⟨.power, "court", "enter default judgment against registered owner", ["owner fails to respond after notice"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "4", some 9⟩, [⟨.effect, "registered owner of vehicle", "rebuttably presumed driver of vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "5", some 10⟩, [⟨.right, "person issued citation", "respond via certificate or legal response", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "6", some 11⟩, [⟨.procedure, "city", "deliver citation by mail or otherwise", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "7/a", some 13⟩, [⟨.right, "registered owner", "respond by mail submitting certificate and license", [], [], "within 30 days from mailing", "", "", [], ""⟩,
        ⟨.duty, "jurisdiction", "dismiss citation without court appearance", ["certificate of innocence received"], [], "", "", "", [], ""⟩,
        ⟨.power, "jurisdiction", "reissue citation only once to owner", ["verified owner appeared to be driver"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "registered owner", "submit certificate responding to reissued citation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "7/b", some 14⟩, [⟨.duty, "jurisdiction", "dismiss citation against business or agency", ["qualifying certificate of nonliability submitted", "t:within 30 days from mailing"], [], "", "", "", [], ""⟩,
        ⟨.power, "jurisdiction", "reissue citation to identified custodian", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "8", some 15⟩, [⟨.effect, "ORS 811.265 camera violations", "penalties and consequences same as otherwise", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "9", some 16⟩, [⟨.right, "owner employee renter lessee", "move for relief from default judgment", ["due to mistake inadvertence neglect"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "10/a", some 18⟩, [], true⟩,
    ⟨⟨x51, "10/a/A", some 19⟩, [⟨.definition, "duly authorized traffic enforcement agent", "sworn employee/appointee of city governing body", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "10/a/B", some 20⟩, [⟨.definition, "duly authorized traffic enforcement agent", "=; trained to review photos and cite", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "10/b", some 21⟩, [⟨.effect, "duly authorized traffic enforcement agents", "are not police officers", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 13, some 14, some 15, some 16, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s810_437 : Coverage :=
  ⟨x52, [
    ⟨⟨x52, "1", some 0⟩, [], true⟩,
    ⟨⟨x52, "1/a", some 1⟩, [⟨.power, "city", "issue speeding citation from automated technology", ["major route warning signs posted"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "1/b", some 2⟩, [⟨.power, "city", "=", ["device warning signs posted near device"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "1/c", some 3⟩, [⟨.power, "city", "=", ["citation mailed within 10 business days", "t:within 10 business days"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "1/d", some 4⟩, [⟨.power, "city", "=", ["owner given 30 days to respond", "t:30 days from delivery"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "1/e", some 5⟩, [⟨.power, "city", "=", ["officer or agent signs citation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "1/f", some 6⟩, [⟨.power, "city", "=", ["speed exceeded by 11+ mph", "a:11 mph or greater"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "2", some 7⟩, [⟨.power, "court", "enter default judgment against registered owner", ["owner fails to respond after notice"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "3", some 8⟩, [⟨.effect, "registered owner of vehicle", "rebuttably presumed driver of vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "4", some 9⟩, [⟨.right, "person issued citation", "respond via certificate or legal response", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "5", some 10⟩, [⟨.procedure, "city", "deliver citation by mail or otherwise", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "6/a", some 12⟩, [⟨.right, "registered owner", "respond by mail submitting certificate and license", [], [], "within 30 days from delivery", "", "", [], ""⟩,
        ⟨.duty, "jurisdiction", "dismiss citation without court appearance", ["certificate of innocence received"], [], "", "", "", [], ""⟩,
        ⟨.power, "jurisdiction", "reissue citation only once to owner", ["verified owner appeared to be driver"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "registered owner", "submit certificate responding to reissued citation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "6/b", some 13⟩, [⟨.duty, "jurisdiction", "dismiss citation against business or agency", ["qualifying certificate of nonliability submitted", "t:within 30 days from delivery"], [], "", "", "", [], ""⟩,
        ⟨.power, "jurisdiction", "reissue citation to identified custodian", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "7", some 14⟩, [⟨.effect, "automated speeding violations", "penalties and consequences same as otherwise", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "8", some 15⟩, [⟨.right, "owner employee renter lessee", "move for relief from default judgment", ["due to mistake inadvertence neglect"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "9/a", some 17⟩, [], true⟩,
    ⟨⟨x52, "9/a/A", some 18⟩, [⟨.definition, "duly authorized traffic enforcement agent", "sworn employee/appointee of city governing body", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "9/a/B", some 19⟩, [⟨.definition, "duly authorized traffic enforcement agent", "=; trained to review data and cite", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "9/b", some 20⟩, [⟨.effect, "duly authorized traffic enforcement agents", "are not police officers", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 12, some 13, some 14, some 15, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s810_438 : Coverage :=
  ⟨x53, [
    ⟨⟨x53, "1", some 0⟩, [⟨.power, "city", "operate photo radar", [], [], "", "", "at own cost", [], ""⟩], true⟩,
    ⟨⟨x53, "2", some 1⟩, [], true⟩,
    ⟨⟨x53, "2/a", some 2⟩, [⟨.power, "city", "use photo radar in residential/school zones", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "2/b", some 3⟩, [⟨.power, "city", "use photo radar in other areas", ["city finds speeding harms safety"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "2/c", some 4⟩, [⟨.prohibition, "city", "use photo radar on controlled access highways", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "2/d", some 5⟩, [], true⟩,
    ⟨⟨x53, "2/d/A", some 6⟩, [⟨.prohibition, "city", "use photo radar without warning sign; sign on photo radar street", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "2/d/B", some 7⟩, [⟨.prohibition, "city", "use photo radar without warning sign; sign 100 to 400 yards before; a:100 to 400 yards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "2/d/C", some 8⟩, [⟨.prohibition, "city", "use photo radar without warning sign; sign 2+ feet above ground; a:at least 2 feet", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "2/d/D", some 9⟩, [⟨.prohibition, "city", "use photo radar without warning sign; sign indicates school session; s:in unlit school zones", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "3", some 10⟩, [], true⟩,
    ⟨⟨x53, "3/a", some 11⟩, [⟨.duty, "operating city", "conduct evaluation on traffic safety effect", [], [], "once each biennium", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "3/b", some 12⟩, [⟨.duty, "operating city", "conduct evaluation on public acceptance degree", [], [], "once each biennium", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "3/c", some 13⟩, [⟨.duty, "operating city", "conduct evaluation on administration process", [], [], "once each biennium", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "4", some 14⟩, [⟨.duty, "operating city", "present evaluation to Legislative Assembly", [], [], "by March 1 odd-numbered years", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s810_441 : Coverage :=
  ⟨x54, [
    ⟨⟨x54, "1", some 0⟩, [], true⟩,
    ⟨⟨x54, "1/a", some 1⟩, [⟨.power, "Department of Transportation", "operate work zone photo radar", ["workers present within 100 yards", "a:within 100 yards", "s:state highway"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "1/b", some 2⟩, [⟨.power, "Department of Transportation", "operate work zone photo radar", ["configuration changed within 100 yards", "a:within 100 yards", "s:state highway"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "2", some 3⟩, [⟨.power, "Department of Transportation", "request authorized jurisdiction/police operate unit", [], [], "", "", "at own cost", [], ""⟩], true⟩,
    ⟨⟨x54, "3", some 4⟩, [], true⟩,
    ⟨⟨x54, "3/a", some 5⟩, [⟨.prohibition, "Department of Transportation", "use photo radar without sign on highway", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "3/b", some 6⟩, [⟨.prohibition, "Department of Transportation", "use photo radar without sign positioned; a:100 to 400 yards before", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "4", some 7⟩, [], true⟩,
    ⟨⟨x54, "4/a", some 8⟩, [⟨.duty, "Department of Transportation", "conduct evaluation on traffic safety effect", [], [], "once each biennium", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "4/b", some 9⟩, [⟨.duty, "Department of Transportation", "conduct evaluation on public acceptance degree", [], [], "once each biennium", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "4/c", some 10⟩, [⟨.duty, "Department of Transportation", "conduct evaluation on administration process", [], [], "once each biennium", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "5", some 11⟩, [⟨.duty, "Department of Transportation", "report to Legislative Assembly", [], [], "by March 1 odd-numbered years", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "6", some 12⟩, [⟨.definition, "highway work zone", "meaning given in ORS 811.230", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s810_442 : Coverage :=
  ⟨x55, [
    ⟨⟨x55, "1", some 0⟩, [], true⟩,
    ⟨⟨x55, "1/a", some 1⟩, [⟨.power, "jurisdiction or State Police", "issue citation for speeding via photo radar", [], [], "", "", "highway work zone", [], ""⟩], true⟩,
    ⟨⟨x55, "1/a/A", some 2⟩, [⟨.duty, "jurisdiction or State Police", "operate photo radar by uniformed officer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "1/a/B", some 3⟩, [⟨.duty, "jurisdiction or State Police", "operate photo radar from marked police vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "1/a/C", some 4⟩, [⟨.duty, "jurisdiction or State Police", "display vehicle's actual speed within 150 feet", [], [], "", "150 feet", "", [], ""⟩], true⟩,
    ⟨⟨x55, "1/a/D", some 5⟩, [⟨.duty, "jurisdiction or State Police", "mail citation to owner within 6 days", [], [], "within 6 business days", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "1/a/E", some 6⟩, [⟨.duty, "jurisdiction or State Police", "give owner 30 days to respond", [], [], "30 days from mailing", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "1/a/F/i", some 8⟩, [⟨.duty, "jurisdiction or State Police", "operate within 100 yards of workers", [], [], "", "within 100 yards", "", [], ""⟩], true⟩,
    ⟨⟨x55, "1/a/F/ii", some 9⟩, [⟨.duty, "jurisdiction or State Police", "operate within 100 yards of change", [], [], "", "within 100 yards", "", [], ""⟩], true⟩,
    ⟨⟨x55, "1/a/G", some 10⟩, [⟨.duty, "jurisdiction or State Police", "comply with ORS 810.441 requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "1/b", some 11⟩, [⟨.effect, "registered owner of vehicle", "presumed driver when citation delivered", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "1/c", some 12⟩, [⟨.right, "person issued citation", "respond via certificate of innocence or nonliability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "2", some 13⟩, [⟨.permission, "jurisdiction or State Police", "deliver citation by mail or otherwise", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "jurisdiction or State Police", "prepare citation digitally with electronic signature", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "3/a", some 15⟩, [⟨.right, "registered owner", "respond by mail submitting certificate of innocence", [], [], "within 30 days", "", "", [], ""⟩,
        ⟨.duty, "jurisdiction", "dismiss citation upon receiving certificate of innocence", [], [], "", "", "", [], ""⟩,
        ⟨.power, "jurisdiction", "reissue citation once to owner only", ["jurisdiction verifies owner was driver"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "registered owner", "submit certificate of innocence to reissued citation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "3/b", some 16⟩, [⟨.duty, "jurisdiction", "dismiss citation against business or public agency", ["submits timely certificate of nonliability"], [], "", "", "", [], ""⟩,
        ⟨.power, "jurisdiction", "issue citation to identified employee or lessee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "4", some 17⟩, [⟨.effect, "court", "may enter default judgment against registered owner", ["registered owner fails to respond"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "5", some 18⟩, [⟨.effect, "speeding violation via photo radar", "same penalties and consequences as other speeding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "6", some 19⟩, [⟨.right, "owner, employee or lessee", "move for relief from default judgment", ["mistake, inadvertence, surprise or neglect"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "7", some 20⟩, [⟨.definition, "highway work zone", "meaning given in ORS 811.230", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 8, some 9, some 10, some 11, some 12, some 13, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s810_444 : Coverage :=
  ⟨x56, [
    ⟨⟨x56, "1", some 0⟩, [], true⟩,
    ⟨⟨x56, "1/a", some 1⟩, [⟨.power, "city operating photo radar", "issue citation for speeding via photo radar", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "1/a/A", some 2⟩, [⟨.duty, "city operating photo radar", "post speed sign 100-400 yards before unit", [], [], "", "100 to 400 yards", "", [], ""⟩], true⟩,
    ⟨⟨x56, "1/a/B", some 3⟩, [⟨.duty, "city operating photo radar", "have officer or agent review photos", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "1/a/C", some 4⟩, [⟨.duty, "city operating photo radar", "police officer signs and issues citation", [], ["Portland agent may sign and issue"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "1/b", some 5⟩, [⟨.effect, "registered owner of vehicle", "presumed driver when citation delivered", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "1/c", some 6⟩, [⟨.right, "individual issued citation", "respond by submitting certificate of innocence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "1/d", some 7⟩, [⟨.right, "business or public agency", "respond by submitting affidavit of nonliability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "2", some 8⟩, [⟨.permission, "city operating photo radar", "deliver citation by mail or otherwise", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "city operating photo radar", "prepare citation digitally with electronic signature", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "3/a", some 10⟩, [⟨.right, "individual registered owner", "respond by mail submitting certificate of innocence", [], [], "within 30 days", "", "", [], ""⟩,
        ⟨.duty, "city", "dismiss citation upon receiving certificate of innocence", [], [], "", "", "", [], ""⟩,
        ⟨.power, "city", "reissue citation once to owner only", ["city verifies owner was driver"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "registered owner", "submit certificate of innocence to reissued citation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "3/b", some 11⟩, [⟨.duty, "city", "dismiss citation against business or agency", ["submits timely affidavit of nonliability"], [], "", "", "", [], ""⟩,
        ⟨.power, "city", "issue citation to identified employee or lessee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "4", some 12⟩, [⟨.effect, "court", "may enter default judgment against nonresponding person", ["failure to respond after notice"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "5", some 13⟩, [⟨.effect, "speeding violation via photo radar", "same penalties and consequences as other speeding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "6", some 14⟩, [⟨.right, "owner, employee or lessee", "move for relief from default judgment", ["mistake, inadvertence, surprise or neglect"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "7", some 15⟩, [], true⟩,
    ⟨⟨x56, "7/a/A", some 17⟩, [⟨.definition, "duly authorized traffic enforcement agent", "individual sworn by city and trained", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "7/a/A/i", some 18⟩, [], true⟩,
    ⟨⟨x56, "7/a/A/ii", some 19⟩, [], true⟩,
    ⟨⟨x56, "7/a/A/ii/I", some 20⟩, [], true⟩,
    ⟨⟨x56, "7/a/A/ii/II", some 21⟩, [], true⟩,
    ⟨⟨x56, "7/a/B", some 22⟩, [⟨.effect, "duly authorized traffic enforcement agents", "are not police officers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "7/b", some 23⟩, [⟨.definition, "police officer", "includes reserve officers under ORS 133.005", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 10, some 11, some 12, some 13, some 14, some 15, some 17, some 18, some 19, some 20, some 21, some 22, some 23]⟩

noncomputable def c_s810_448 : Coverage :=
  ⟨x57, [
    ⟨⟨x57, "", none⟩, [⟨.power, "police officer", "take security for appearance of arrestee", ["arrested person might fail to appear"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "1", some 0⟩, [⟨.prohibition, "police officer", "take security", [], ["no accessible magistrate or authorized clerk"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "2", some 1⟩, [⟨.power, "police officer", "accept as security only specified items", [], ["otherwise provided in section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "2/a", some 2⟩, [⟨.effect, "unexpired automobile membership card", "acceptable as security under ORS 810.330", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "2/b", some 3⟩, [⟨.effect, "unexpired guaranteed arrest bond certificate", "acceptable as security under ORS 810.320", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "3", some 4⟩, [⟨.power, "police officer", "take security regardless of accessible magistrate", ["specified offenses with jail sentence"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "3/a", some 5⟩, [⟨.effect, "commercial vehicle enforcement failure", "offense eligible for security under subsection 3", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "3/b", some 6⟩, [⟨.effect, "violation of posted weight limits", "offense eligible for security under subsection 3", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "4", some 7⟩, [⟨.duty, "officer taking security", "give receipt and issue court citation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "5", some 8⟩, [⟨.duty, "officer taking security", "promptly deliver accepted security to court", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s810_450 : Coverage :=
  ⟨x58, [
    ⟨⟨x58, "", none⟩, [⟨.power, "police officer", "accept security for appearance of citee", [], [], "", "", "offenses described in this section", [], ""⟩], true⟩,
    ⟨⟨x58, "1", some 0⟩, [⟨.power, "police officer", "accept security only for eligible offenses", [], [], "", "", "ORS 810.530", [], ""⟩], true⟩,
    ⟨⟨x58, "1/a", some 1⟩, [⟨.exemption, "manufactured structure trip permit violation", "officer cannot accept security under section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "1/b", some 2⟩, [⟨.exemption, "ORS chapter 825 violation", "=", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "1/c", some 3⟩, [⟨.exemption, "commercial vehicle enforcement failure", "=", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "1/d", some 4⟩, [⟨.exemption, "posted weight limits violation", "=", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "2", some 5⟩, [⟨.duty, "officer accepting security", "give receipt and citation to appear", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "3", some 6⟩, [⟨.duty, "officer accepting security", "promptly deliver security to court", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s810_460 : Coverage :=
  ⟨x59, [
    ⟨⟨x59, "1", some 0⟩, [], true⟩,
    ⟨⟨x59, "1/a", some 1⟩, [⟨.duty, "police officer", "submit report to department", ["investigates accident required to be reported"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x59, "1/b", some 2⟩, [⟨.duty, "police officer", "submit report to department", ["prepares accident report from investigation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x59, "2", some 3⟩, [⟨.duty, "police officer", "submit report within 10 days", [], [], "within 10 days of investigation", "", "", [], ""⟩], true⟩,
    ⟨⟨x59, "3", some 4⟩, [⟨.effect, "police accident reports", "subject to release or use under ORS 802.240", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s810_480 : Coverage :=
  ⟨x60, [
    ⟨⟨x60, "1", some 0⟩, [⟨.power, "police officer", "inspect records and vehicles of dealer", [], [], "during normal business hours", "", "", [], ""⟩], true⟩,
    ⟨⟨x60, "2", some 1⟩, [⟨.power, "police officer", "inspect records and premises of dismantler", [], [], "at any time", "", "", [], ""⟩,
        ⟨.duty, "police officer or agency", "inspect dismantler not less than twice yearly", [], [], "", "not less than 2 times", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s810_490 : Coverage :=
  ⟨x61, [
    ⟨⟨x61, "1", some 0⟩, [⟨.power, "police officer", "stop, measure and weigh vehicles", [], [], "", "", "", [], ""⟩,
        ⟨.power, "police officer", "require vehicle driven to scales within 5 miles", ["reason to believe weight unlawful", "scales within 5 miles"], [], "", "", "", [], ""⟩,
        ⟨.duty, "police officer", "assist driver safely turning toward scales", ["vehicle must reverse direction"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x61, "2", some 1⟩, [⟨.duty, "police officer", "require driver move and remain standing", ["vehicle dimensions or weight unauthorized"], [], "", "", "", [], ""⟩,
        ⟨.duty, "driver, chauffeur or owner", "remove and care for removed load", ["excess load required to be removed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x61, "3", some 2⟩, [⟨.power, "police officer", "permit driver proceed without removing excess", ["excess weight within specified limits"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x61, "4", some 3⟩, [⟨.effect, "driver, chauffeur and owner", "not relieved of liability by officer discretion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x61, "5", some 4⟩, [⟨.penalty, "violator of officer directions", "subject to penalty under ORS 818.400", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s810_500 : Coverage :=
  ⟨x62, [
    ⟨⟨x62, "1", some 0⟩, [], true⟩,
    ⟨⟨x62, "1/a", some 1⟩, [⟨.power, "police officer", "stop vehicle and test for equipment violations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x62, "1/b", some 2⟩, [⟨.power, "police officer", "stop vehicle and test for unsafe condition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x62, "2", some 3⟩, [⟨.duty, "police officer", "have reasonable cause to stop and test", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s810_510 : Coverage :=
  ⟨x63, [
    ⟨⟨x63, "1", some 0⟩, [⟨.power, "state police officer", "stop driver and inspect mechanical condition", ["testing conducted and signs displayed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x63, "2", some 1⟩, [⟨.power, "state police officer", "issue vehicle repair warning to driver", ["vehicle in violation of code"], [], "", "", "", [], ""⟩,
        ⟨.power, "state police officer", "issue citation or written warning", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s810_520 : Coverage :=
  ⟨x64, [
    ⟨⟨x64, "1", some 0⟩, [], true⟩,
    ⟨⟨x64, "1/a", some 1⟩, [⟨.duty, "issuing officer", "issue vehicle repair warning in writing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x64, "1/b", some 2⟩, [⟨.duty, "issuing officer", "require safe condition and proper equipment repair", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x64, "1/c", some 3⟩, [⟨.duty, "issuing officer", "specify required particulars of condition or repair", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x64, "1/d", some 4⟩, [⟨.duty, "issuing officer", "require approval of repair within 15 days", [], [], "within 15 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x64, "2", some 5⟩, [⟨.procedure, "owner or driver", "obtain approval by presenting proof to State Police", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x64, "3", some 6⟩, [], true⟩,
    ⟨⟨x64, "3/a", some 7⟩, [⟨.duty, "owner or driver", "bring vehicle into compliance within 15 days", [], [], "within 15 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x64, "3/b", some 8⟩, [⟨.prohibition, "owner or driver", "operate vehicle on state highways", ["warning not complied with"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x64, "4", some 9⟩, [⟨.power, "police officer", "issue citations for unperfected equipment violations", [], [], "after 15 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x64, "5", some 10⟩, [⟨.prohibition, "owner or driver", "operate vehicle on state highways", [], ["compliance with this section"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s810_530 : Coverage :=
  ⟨x65, [
    ⟨⟨x65, "1", some 0⟩, [⟨.power, "weighmaster or officer", "arrest or cite for specified offenses", [], [], "", "", "committed in presence", [], ""⟩], true⟩,
    ⟨⟨x65, "1/a", some 1⟩, [⟨.other, "specified offense", "violation of maximum weight limits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "1/b", some 2⟩, [⟨.other, "specified offense", "violation of posted weight limits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "1/c", some 3⟩, [⟨.other, "specified offense", "violation of administrative weight or size", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "1/d", some 4⟩, [⟨.other, "specified offense", "violation of maximum size limits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "1/e", some 5⟩, [⟨.other, "specified offense", "exceeding maximum vehicle combination number", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "1/f", some 6⟩, [⟨.other, "specified offense", "violation of posted road limits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "1/g", some 7⟩, [⟨.other, "specified offense", "violation of towing safety requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "1/h", some 8⟩, [⟨.other, "specified offense", "operating with sifting or leaking load", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "1/i", some 9⟩, [⟨.other, "specified offense", "dragging objects on highway", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "1/j", some 10⟩, [⟨.other, "specified offense", "unlawful use of wheelless devices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "1/k", some 11⟩, [⟨.other, "specified offense", "unlawful use of metal tire objects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "1/L", some 12⟩, [⟨.other, "specified offense", "operation without pneumatic tires", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "1/m", some 13⟩, [⟨.other, "specified offense", "violating vehicle variance permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "1/n", some 14⟩, [⟨.other, "specified offense", "failure to carry and display permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "1/o", some 15⟩, [⟨.other, "specified offense", "failing commercial vehicle enforcement requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "1/p", some 16⟩, [⟨.other, "specified offense", "violation of ORS chapter 825", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "1/q", some 17⟩, [⟨.other, "specified offense", "operating without proper fenders or mudguards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "1/r", some 18⟩, [⟨.other, "specified offense", "operating vehicle without driving privileges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "1/r/A", some 19⟩, [⟨.other, "specified offense", "commercial motor vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "1/r/B", some 20⟩, [], true⟩,
    ⟨⟨x65, "1/r/B/i", some 21⟩, [⟨.other, "specified offense", "commercial vehicle GVWR 10,001+ lbs", [], [], "", "10,001 lbs or more", "", [], ""⟩], true⟩,
    ⟨⟨x65, "1/r/B/ii", some 22⟩, [⟨.other, "specified offense", "commercial vehicle GCWR 10,001+ lbs", [], [], "", "10,001 lbs or more", "", [], ""⟩], true⟩,
    ⟨⟨x65, "1/r/B/iii", some 23⟩, [⟨.other, "specified offense", "commercial vehicle GVW 10,001+ lbs", [], [], "", "10,001 lbs or more", "", [], ""⟩], true⟩,
    ⟨⟨x65, "1/r/B/iv", some 24⟩, [⟨.other, "specified offense", "commercial vehicle GCW 10,001+ lbs", [], [], "", "10,001 lbs or more", "", [], ""⟩], true⟩,
    ⟨⟨x65, "1/s", some 25⟩, [⟨.other, "specified offense", "driving while suspended or revoked", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "1/s/A", some 26⟩, [⟨.other, "specified offense", "commercial motor vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "1/s/B", some 27⟩, [], true⟩,
    ⟨⟨x65, "1/s/B/i", some 28⟩, [⟨.other, "specified offense", "commercial vehicle GVWR 10,001+ lbs", [], [], "", "10,001 lbs or more", "", [], ""⟩], true⟩,
    ⟨⟨x65, "1/s/B/ii", some 29⟩, [⟨.other, "specified offense", "commercial vehicle GCWR 10,001+ lbs", [], [], "", "10,001 lbs or more", "", [], ""⟩], true⟩,
    ⟨⟨x65, "1/s/B/iii", some 30⟩, [⟨.other, "specified offense", "commercial vehicle GVW 10,001+ lbs", [], [], "", "10,001 lbs or more", "", [], ""⟩], true⟩,
    ⟨⟨x65, "1/s/B/iv", some 31⟩, [⟨.other, "specified offense", "commercial vehicle GCW 10,001+ lbs", [], [], "", "10,001 lbs or more", "", [], ""⟩], true⟩,
    ⟨⟨x65, "1/t", some 32⟩, [⟨.other, "specified offense", "failure to use traction tires or chains", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "1/u", some 33⟩, [⟨.other, "specified offense", "failure to carry traction tires or chains", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "1/v", some 34⟩, [⟨.other, "specified offense", "illegally altering or displaying registration plate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "2", some 35⟩, [⟨.power, "weighmaster or officer", "issue citation for specified offenses", [], [], "", "", "committed in presence", [], ""⟩,
        ⟨.power, "weighmaster or officer", "issue citation for specified offenses", ["officer finds evidence of offense"], [], "", "", "", [], ""⟩,
        ⟨.effect, "citation issued under subsection (2)", "considered issued to owning motor carrier", [], ["operator is owner"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "2/a", some 36⟩, [⟨.penalty, "violator", "Class A traffic violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "2/b", some 37⟩, [⟨.penalty, "violator", "Class A traffic violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "2/c", some 38⟩, [⟨.penalty, "violator", "Class A traffic violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "2/d", some 39⟩, [⟨.penalty, "violator", "Class A traffic violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "2/e", some 40⟩, [⟨.penalty, "violator", "Class A traffic violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "2/f", some 41⟩, [⟨.penalty, "violator", "Class A traffic violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "2/g", some 42⟩, [⟨.penalty, "violator", "Class A traffic violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "2/h", some 43⟩, [⟨.penalty, "violator", "Class A traffic violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "2/i", some 44⟩, [⟨.penalty, "violator", "Class A traffic violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "3", some 45⟩, [], true⟩,
    ⟨⟨x65, "3/a", some 46⟩, [⟨.other, "covered vehicle", "commercial motor vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "3/b", some 47⟩, [], true⟩,
    ⟨⟨x65, "3/b/A", some 48⟩, [⟨.other, "covered vehicle", "commercial vehicle GVWR 10,001+ lbs", [], [], "", "10,001 lbs or more", "", [], ""⟩], true⟩,
    ⟨⟨x65, "3/b/B", some 49⟩, [⟨.other, "covered vehicle", "commercial vehicle GCWR 10,001+ lbs", [], [], "", "10,001 lbs or more", "", [], ""⟩], true⟩,
    ⟨⟨x65, "3/b/C", some 50⟩, [⟨.other, "covered vehicle", "commercial vehicle GVW 10,001+ lbs", [], [], "", "10,001 lbs or more", "", [], ""⟩], true⟩,
    ⟨⟨x65, "3/b/D", some 51⟩, [⟨.other, "covered vehicle", "commercial vehicle GCW 10,001+ lbs", [], [], "", "10,001 lbs or more", "", [], ""⟩], true⟩,
    ⟨⟨x65, "4", some 52⟩, [⟨.power, "weighmaster or officer", "issue citation for unpaid registration fee", ["evidence vehicle operator committed offense"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "5", some 53⟩, [⟨.effect, "authority to cite or arrest", "subject to ORS chapter 153", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "6/a", some 55⟩, [⟨.definition, "weighmaster", "county weighmaster or police officer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "6/b", some 56⟩, [⟨.definition, "motor carrier enforcement officer", "person duly authorized by ODOT", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "7", some 57⟩, [⟨.power, "weighmaster or officer", "accept security including presumptive fine sum", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "8", some 58⟩, [⟨.power, "weighmaster or officer", "arrest person for failure to appear", ["citation from (1) or (4)", "u:(1)(p) citation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x65, "9", some 59⟩, [⟨.power, "weighmaster or officer", "enforce vehicle requirements and detain vehicles", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "noncompliant person", "penalty under ORS 818.400", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 55, some 56, some 57, some 58, some 59]⟩

noncomputable def c_s810_540 : Coverage :=
  ⟨x66, [
    ⟨⟨x66, "", none⟩, [⟨.duty, "game wardens and law officers", "enforce snowmobile and ATV provisions", [], [], "", "", "within their respective jurisdictions", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s810_550 : Coverage :=
  ⟨x67, [
    ⟨⟨x67, "", none⟩, [⟨.power, "railroad police officer", "move or order moved parked vehicle", [], [], "", "7.5 feet", "on tracks or within 7.5 feet", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s810_560 : Coverage :=
  ⟨x68, [
    ⟨⟨x68, "", none⟩, [⟨.duty, "enforcement official", "be trained and certified by ODOT", [], [], "before conducting commercial vehicle inspections", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s810_010, c_s810_012, c_s810_020, c_s810_022, c_s810_030, c_s810_040, c_s810_045, c_s810_050, c_s810_060, c_s810_070, c_s810_080, c_s810_090, c_s810_100, c_s810_110, c_s810_120, c_s810_130, c_s810_140, c_s810_150, c_s810_160, c_s810_170, c_s810_180, c_s810_200, c_s810_210, c_s810_212, c_s810_214, c_s810_220, c_s810_230, c_s810_240, c_s810_243, c_s810_245, c_s810_247, c_s810_250, c_s810_260, c_s810_300, c_s810_310, c_s810_320, c_s810_330, c_s810_340, c_s810_350, c_s810_365, c_s810_370, c_s810_375, c_s810_400, c_s810_410, c_s810_412, c_s810_415, c_s810_420, c_s810_425, c_s810_430, c_s810_434, c_s810_435, c_s810_436, c_s810_437, c_s810_438, c_s810_441, c_s810_442, c_s810_444, c_s810_448, c_s810_450, c_s810_460, c_s810_480, c_s810_490, c_s810_500, c_s810_510, c_s810_520, c_s810_530, c_s810_540, c_s810_550, c_s810_560]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s810_010, c_s810_012, c_s810_020, c_s810_022, c_s810_030, c_s810_040, c_s810_045, c_s810_050, c_s810_060, c_s810_070, c_s810_080, c_s810_090, c_s810_100, c_s810_110, c_s810_120, c_s810_130, c_s810_140, c_s810_150, c_s810_160, c_s810_170, c_s810_180, c_s810_200, c_s810_210, c_s810_212, c_s810_214, c_s810_220, c_s810_230, c_s810_240, c_s810_243, c_s810_245, c_s810_247, c_s810_250, c_s810_260, c_s810_300, c_s810_310, c_s810_320, c_s810_330, c_s810_340, c_s810_350, c_s810_365, c_s810_370, c_s810_375, c_s810_400, c_s810_410].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s810_412, c_s810_415, c_s810_420, c_s810_425, c_s810_430, c_s810_434, c_s810_435, c_s810_436, c_s810_437, c_s810_438, c_s810_441, c_s810_442, c_s810_444, c_s810_448, c_s810_450, c_s810_460, c_s810_480, c_s810_490, c_s810_500, c_s810_510, c_s810_520, c_s810_530, c_s810_540, c_s810_550, c_s810_560].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T810.N0
