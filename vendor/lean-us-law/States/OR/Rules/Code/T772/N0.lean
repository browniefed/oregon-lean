import UsLaw.Kernel.Norm
import States.OR.Code.T772.S0

namespace States.OR.Rules.Code.T772.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T772.«s772.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T772.«s772.015»
noncomputable abbrev x2 : Sec := States.OR.Code.T772.«s772.020»
noncomputable abbrev x3 : Sec := States.OR.Code.T772.«s772.025»
noncomputable abbrev x4 : Sec := States.OR.Code.T772.«s772.030»
noncomputable abbrev x5 : Sec := States.OR.Code.T772.«s772.035»
noncomputable abbrev x6 : Sec := States.OR.Code.T772.«s772.040»
noncomputable abbrev x7 : Sec := States.OR.Code.T772.«s772.045»
noncomputable abbrev x8 : Sec := States.OR.Code.T772.«s772.050»
noncomputable abbrev x9 : Sec := States.OR.Code.T772.«s772.055»
noncomputable abbrev x10 : Sec := States.OR.Code.T772.«s772.060»
noncomputable abbrev x11 : Sec := States.OR.Code.T772.«s772.065»
noncomputable abbrev x12 : Sec := States.OR.Code.T772.«s772.070»
noncomputable abbrev x13 : Sec := States.OR.Code.T772.«s772.105»
noncomputable abbrev x14 : Sec := States.OR.Code.T772.«s772.205»
noncomputable abbrev x15 : Sec := States.OR.Code.T772.«s772.210»
noncomputable abbrev x16 : Sec := States.OR.Code.T772.«s772.215»
noncomputable abbrev x17 : Sec := States.OR.Code.T772.«s772.305»
noncomputable abbrev x18 : Sec := States.OR.Code.T772.«s772.310»
noncomputable abbrev x19 : Sec := States.OR.Code.T772.«s772.405»
noncomputable abbrev x20 : Sec := States.OR.Code.T772.«s772.410»
noncomputable abbrev x21 : Sec := States.OR.Code.T772.«s772.415»
noncomputable abbrev x22 : Sec := States.OR.Code.T772.«s772.420»
noncomputable abbrev x23 : Sec := States.OR.Code.T772.«s772.505»
noncomputable abbrev x24 : Sec := States.OR.Code.T772.«s772.510»
noncomputable abbrev x25 : Sec := States.OR.Code.T772.«s772.515»
noncomputable abbrev x26 : Sec := States.OR.Code.T772.«s772.520»
noncomputable abbrev x27 : Sec := States.OR.Code.T772.«s772.610»
noncomputable abbrev x28 : Sec := States.OR.Code.T772.«s772.615»
noncomputable abbrev x29 : Sec := States.OR.Code.T772.«s772.620»
noncomputable abbrev x30 : Sec := States.OR.Code.T772.«s772.625»

noncomputable def c_s772_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.right, "specified utility corporation", "enter land to survey proposed right of way", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "specified utility corporation", "do no unnecessary damage thereby", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.duty, "person intending entry", "provide written notice by first class mail", [], [], "prior to entry", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s772_015 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.power, "specified utility corporation", "condemn necessary land for right of way", [], [], "", "up to 100 feet wide", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s772_020 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.power, "railway corporation", "condemn additional land for stations and tracks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.power, "railway corporation", "cross, intersect, and unite with other railways", [], [], "", "", "", [], ""⟩,
        ⟨.power, "railway corporation", "condemn land to make railroad crossings", [], [], "", "", "", [], ""⟩,
        ⟨.power, "intersected railway", "unite in forming intersection and grant facilities", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s772_025 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.power, "railroad corporation", "apply to Department of Transportation regarding crossing", ["unable to agree with owner"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "Department of Transportation", "determine crossing rights, manner, and compensation", [], [], "after notice and hearing", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.effect, "railroad crossing agreement", "invalid without department approval", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s772_030 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.prohibition, "railroad company", "prevent another railroad from using canyon pass", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.power, "railroad company", "commence condemnation action for pass right of way", ["pass already occupied by railroad"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.procedure, "court", "conduct proceedings under railroad condemnation laws", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "enter judgment authorizing joint use of right of way", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s772_035 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.power, "canal ditch or flume corporation", "condemn or acquire necessary water rights", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s772_040 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.power, "water pipe corporation", "condemn necessary land use and make excavations", [], ["in cities"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s772_045 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.power, "railway corporation", "cut standing timber in danger of falling", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "railway corporation", "make compensation for cut timber under 772.055", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s772_050 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], true⟩,
    ⟨⟨x8, "1", some 0⟩, [⟨.power, "railway-related corporation", "condemn riparian rights in lake or stream", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.power, "railway-related corporation", "condemn land for reservoirs, feeders, and waterways", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s772_055 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.prohibition, "condemning corporation", "condemn private property before paying owner compensation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s772_060 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.permission, "corporation", "change grade or location of facilities", [], [], "", "", "avoiding annoyances, curves, unsafe grounds", [], ""⟩,
        ⟨.right, "corporation", "enter, survey and appropriate lands and materials", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s772_065 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.permission, "ORS 772.010 corporation", "appropriate necessary road for right of way", ["necessary"], [], "", "", "", [], ""⟩,
        ⟨.permission, "ORS 772.010 corporation", "condemn or acquire contiguous or adjacent property", ["necessary"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.effect, "corporation", "becomes owner and entitled to possession", ["constructed, accepted and conveyed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.exemption, "ORS 772.065 and 772.070", "roads within platted or incorporated city", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s772_070 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "parties", "refer dispute to Public Utility Commission", ["county and corporation cannot agree"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.duty, "Public Utility Commission", "determine terms and conditions by order", [], [], "after notice and hearing", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s772_105 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.power, "county court", "agree on terms of road appropriation", [], [], "", "", "outside municipal corporation limits", [], ""⟩,
        ⟨.permission, "corporation constructing road", "appropriate necessary road or public grounds", ["parties unable to agree"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.duty, "private corporation", "locate road upon designated public grounds", [], [], "", "", "within town limits", [], ""⟩,
        ⟨.permission, "private corporation", "appropriate without reference to designation", ["authorities fail to designate timely"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s772_205 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [], true⟩,
    ⟨⟨x14, "1", some 0⟩, [⟨.definition, "Electrical cooperative association", "cooperative association subject to tax under ORS 308.805", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.definition, "Public utility", "has meaning given in ORS 757.005", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.definition, "Service facilities", "facilities reasonably necessary to public utility business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 3⟩, [⟨.definition, "Transmission company", "has meaning given in ORS 758.015", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s772_210 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], true⟩,
    ⟨⟨x15, "1/a", some 1⟩, [⟨.permission, "utility, cooperative or transmission company", "enter lands to examine, locate, survey", [], [], "", "", "in manner provided by ORS 35.220", [], ""⟩], true⟩,
    ⟨⟨x15, "1/b", some 2⟩, [⟨.permission, "utility, cooperative or transmission company", "condemn lands up to 100 feet wide", [], [], "", "not exceeding 100 feet", "", [], ""⟩,
        ⟨.permission, "electric lighting or power utility", "condemn hazardous trees up to 300 feet", [], [], "", "not exceeding 300 feet", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 3⟩, [⟨.permission, "utility, cooperative or transmission company", "condemn land up to 300 feet wide", ["lines exceeding 330,000 volts", "a:not to exceed 300 feet"], [], "", "", "", [], ""⟩,
        ⟨.permission, "electric utility or transmission company", "condemn hazardous trees up to 100 feet", ["lines exceeding 330,000 volts", "a:not exceeding 100 feet"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 4⟩, [⟨.permission, "water or gas public utility", "condemn lands up to 50 feet wide", [], [], "", "not exceeding 50 feet", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 5⟩, [⟨.procedure, "condemnor", "follow ORS chapter 35 condemnation proceedings", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "condemnation award", "include timber and forest growth damages", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s772_215 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.power, "county court or commissioners", "agree upon terms of appropriation", [], [], "", "", "outside municipal corporation limits", [], ""⟩,
        ⟨.permission, "utility or electrical cooperative association", "condemn necessary road or public grounds", ["parties unable to agree"], [], "", "", "", [], ""⟩,
        ⟨.effect, "ORS chapter 35", "applicable to condemnations under this section", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s772_305 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.right, "US, state, person or entity", "right of way across lands for water", ["upon payment of just compensation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.duty, "US, state, person or entity", "construct right of way properly and economically", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 2⟩, [⟨.permission, "US, state, person or entity", "acquire right of way by condemnation", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "person, firm, cooperative, association, corporation", "acquire right of way before permit approval", ["water right permit required"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 3⟩, [⟨.duty, "court or finder of fact", "consider parcel access, timber, silviculture effects", [], [], "", "", "determining just compensation across forestlands", [], ""⟩], true⟩,
    ⟨⟨x17, "4/a", some 4⟩, [], true⟩,
    ⟨⟨x17, "4/b", some 5⟩, [], true⟩,
    ⟨⟨x17, "4/c", some 6⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s772_310 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.power, "US, state, person or entity", "enlarge already constructed canal or ditch", ["compensating owner for damages"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.permission, "US, state, person or entity", "enlarge canal between October 1 and March", [], ["upon agreement in writing with owner"], "between October 1 and March 1", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [⟨.prohibition, "person, firm, cooperative, association, corporation", "acquire enlargement before permit approval", ["water right permit required"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s772_405 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.permission, "ore reduction corporation", "condemn lands for smoke, fumes and dust", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.effect, "smoke, fumes, dust discharge use", "public use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [], true⟩,
    ⟨⟨x19, "3/a", some 3⟩, [⟨.prohibition, "ore reduction corporation", "exercise eminent domain beyond four-mile radius", [], [], "", "beyond 4 miles", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/b", some 4⟩, [⟨.prohibition, "ore reduction corporation", "exercise eminent domain within five miles city", [], [], "", "within 5 miles", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/c", some 5⟩, [⟨.prohibition, "ore reduction corporation", "exercise eminent domain before acquiring 50 percent", [], [], "", "before acquiring 50 percent", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s772_410 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [], true⟩,
    ⟨⟨x20, "1", some 0⟩, [⟨.permission, "mining, quarrying or lumber corporation", "construct and operate specified transport facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.permission, "mining, quarrying or lumber corporation", "enter land to examine, locate, survey", [], [], "", "", "in manner provided by ORS 35.220", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.permission, "mining, quarrying or lumber corporation", "condemn necessary land up to 60 feet", [], [], "", "not exceeding 60 feet wide", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s772_415 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.effect, "ORS 772.410 transport facilities", "deemed to be for public benefit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.duty, "railroad under ORS 772.410", "afford equal facilities for freight transportation", ["upon payment of reasonable compensation"], [], "", "", "", [], ""⟩,
        ⟨.exemption, "railroad under ORS 772.410", "not required to carry passengers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.duty, "specified ORS 772.410 facilities", "afford equal facilities in use thereof", ["upon payment of reasonable compensation"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s772_420 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.permission, "person requiring mineral transport land", "acquire land under ORS 376.505 to 376.540", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.effect, "lands acquired under section", "do not revert until use ceases 5 years", [], [], "", "5 years", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s772_505 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [], true⟩,
    ⟨⟨x23, "1", some 0⟩, [⟨.definition, "Pipeline", "pipes, mains and appurtenances for transporting fluids", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.definition, "Pipeline company", "entity transporting fluids or gases by pipeline", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s772_510 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.permission, "regulated common carrier pipeline company", "enter lands outside incorporated cities", [], [], "", "", "in manner provided by ORS 35.220", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.procedure, "regulated common carrier pipeline company", "exercise right without creating unnecessary damage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [⟨.permission, "common carrier pipeline company", "appropriate and condemn lands or easements", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s772_515 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.duty, "pipeline company", "place pipeline along road outside edge", [], [], "", "", "when laid along public road", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.prohibition, "pipeline company", "pass pipes or pipelines under any building", [], ["pumping, compressor, regulator, meter buildings"], "", "", "", [], ""⟩,
        ⟨.prohibition, "pipeline company", "pass through or under any cemetery", [], ["by consent of owner"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 2⟩, [⟨.duty, "pipeline company", "bury pipelines and promptly restore surface", [], [], "", "", "when cultivated lands are appropriated", [], ""⟩], true⟩,
    ⟨⟨x25, "4", some 3⟩, [⟨.duty, "pipeline company", "bury pipelines within reasonable time", ["appropriated lands later cultivated or improved", "t:within reasonable time after notice"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s772_520 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.duty, "pipeline company", "adopt resolution showing route and termini", [], [], "prior to filing condemnation action", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.duty, "pipeline company", "file certified copy of resolution", [], [], "", "", "Secretary of State, county clerks, PUC", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s772_610 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [], true⟩,
    ⟨⟨x27, "1", some 0⟩, [⟨.definition, "Natural gas company", "entity authorized and engaged in natural gas", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.definition, "Pipeline", "has meaning given in ORS 772.505 (1)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 2⟩, [⟨.definition, "Underground reservoir", "subsurface formation suitable for injection and storage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4", some 3⟩, [⟨.definition, "Underground storage", "injecting, storing and withdrawing gas from reservoir", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s772_615 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.permission, "natural gas company", "condemn property for underground reservoir and storage", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "ORS chapter 35, 520.340, 520.350", "applicable to condemnation under this section", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s772_620 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.duty, "natural gas company", "place pipeline along road outside edge", [], [], "", "", "when laid along public road", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.prohibition, "natural gas company", "locate pipeline under cemetery, church, school, building", [], ["by consent of owner"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 2⟩, [⟨.duty, "natural gas company", "bury pipelines 20 inches and restore surface", [], ["otherwise consented to by owner", "a:at least 20 inches", "s:cultivated lands"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 3⟩, [⟨.duty, "natural gas company", "bury pipelines within reasonable time", ["appropriated lands later cultivated", "t:within reasonable time after notice"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s772_625 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.duty, "natural gas company", "adopt resolution showing route, termini, reservoir", [], [], "prior to filing condemnation action", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.duty, "natural gas company", "file resolution copy and publish in newspaper", [], [], "", "", "Secretary of State, county clerk, newspaper", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s772_010, c_s772_015, c_s772_020, c_s772_025, c_s772_030, c_s772_035, c_s772_040, c_s772_045, c_s772_050, c_s772_055, c_s772_060, c_s772_065, c_s772_070, c_s772_105, c_s772_205, c_s772_210, c_s772_215, c_s772_305, c_s772_310, c_s772_405, c_s772_410, c_s772_415, c_s772_420, c_s772_505, c_s772_510, c_s772_515, c_s772_520, c_s772_610, c_s772_615, c_s772_620, c_s772_625]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s772_010, c_s772_015, c_s772_020, c_s772_025, c_s772_030, c_s772_035, c_s772_040, c_s772_045, c_s772_050, c_s772_055, c_s772_060, c_s772_065, c_s772_070, c_s772_105, c_s772_205, c_s772_210, c_s772_215, c_s772_305, c_s772_310, c_s772_405, c_s772_410, c_s772_415, c_s772_420, c_s772_505, c_s772_510, c_s772_515, c_s772_520, c_s772_610, c_s772_615, c_s772_620, c_s772_625].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T772.N0
