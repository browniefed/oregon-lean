import UsLaw.Kernel.Norm
import States.OR.Code.T811.S0

namespace States.OR.Rules.Code.T811.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T811.«s811.513»
noncomputable abbrev x1 : Sec := States.OR.Code.T811.«s811.514»
noncomputable abbrev x2 : Sec := States.OR.Code.T811.«s811.515»
noncomputable abbrev x3 : Sec := States.OR.Code.T811.«s811.520»
noncomputable abbrev x4 : Sec := States.OR.Code.T811.«s811.525»
noncomputable abbrev x5 : Sec := States.OR.Code.T811.«s811.526»
noncomputable abbrev x6 : Sec := States.OR.Code.T811.«s811.530»
noncomputable abbrev x7 : Sec := States.OR.Code.T811.«s811.535»
noncomputable abbrev x8 : Sec := States.OR.Code.T811.«s811.540»
noncomputable abbrev x9 : Sec := States.OR.Code.T811.«s811.550»
noncomputable abbrev x10 : Sec := States.OR.Code.T811.«s811.555»
noncomputable abbrev x11 : Sec := States.OR.Code.T811.«s811.560»
noncomputable abbrev x12 : Sec := States.OR.Code.T811.«s811.562»
noncomputable abbrev x13 : Sec := States.OR.Code.T811.«s811.565»
noncomputable abbrev x14 : Sec := States.OR.Code.T811.«s811.570»
noncomputable abbrev x15 : Sec := States.OR.Code.T811.«s811.575»
noncomputable abbrev x16 : Sec := States.OR.Code.T811.«s811.580»
noncomputable abbrev x17 : Sec := States.OR.Code.T811.«s811.585»
noncomputable abbrev x18 : Sec := States.OR.Code.T811.«s811.587»
noncomputable abbrev x19 : Sec := States.OR.Code.T811.«s811.590»
noncomputable abbrev x20 : Sec := States.OR.Code.T811.«s811.595»
noncomputable abbrev x21 : Sec := States.OR.Code.T811.«s811.600»
noncomputable abbrev x22 : Sec := States.OR.Code.T811.«s811.602»
noncomputable abbrev x23 : Sec := States.OR.Code.T811.«s811.603»
noncomputable abbrev x24 : Sec := States.OR.Code.T811.«s811.604»
noncomputable abbrev x25 : Sec := States.OR.Code.T811.«s811.605»
noncomputable abbrev x26 : Sec := States.OR.Code.T811.«s811.606»
noncomputable abbrev x27 : Sec := States.OR.Code.T811.«s811.607»
noncomputable abbrev x28 : Sec := States.OR.Code.T811.«s811.609»
noncomputable abbrev x29 : Sec := States.OR.Code.T811.«s811.611»
noncomputable abbrev x30 : Sec := States.OR.Code.T811.«s811.612»
noncomputable abbrev x31 : Sec := States.OR.Code.T811.«s811.613»
noncomputable abbrev x32 : Sec := States.OR.Code.T811.«s811.615»
noncomputable abbrev x33 : Sec := States.OR.Code.T811.«s811.616»
noncomputable abbrev x34 : Sec := States.OR.Code.T811.«s811.617»
noncomputable abbrev x35 : Sec := States.OR.Code.T811.«s811.620»
noncomputable abbrev x36 : Sec := States.OR.Code.T811.«s811.625»
noncomputable abbrev x37 : Sec := States.OR.Code.T811.«s811.627»
noncomputable abbrev x38 : Sec := States.OR.Code.T811.«s811.628»
noncomputable abbrev x39 : Sec := States.OR.Code.T811.«s811.630»
noncomputable abbrev x40 : Sec := States.OR.Code.T811.«s811.632»
noncomputable abbrev x41 : Sec := States.OR.Code.T811.«s811.635»
noncomputable abbrev x42 : Sec := States.OR.Code.T811.«s811.637»
noncomputable abbrev x43 : Sec := States.OR.Code.T811.«s811.700»
noncomputable abbrev x44 : Sec := States.OR.Code.T811.«s811.705»
noncomputable abbrev x45 : Sec := States.OR.Code.T811.«s811.706»
noncomputable abbrev x46 : Sec := States.OR.Code.T811.«s811.707»
noncomputable abbrev x47 : Sec := States.OR.Code.T811.«s811.710»
noncomputable abbrev x48 : Sec := States.OR.Code.T811.«s811.715»
noncomputable abbrev x49 : Sec := States.OR.Code.T811.«s811.717»
noncomputable abbrev x50 : Sec := States.OR.Code.T811.«s811.720»
noncomputable abbrev x51 : Sec := States.OR.Code.T811.«s811.725»
noncomputable abbrev x52 : Sec := States.OR.Code.T811.«s811.730»
noncomputable abbrev x53 : Sec := States.OR.Code.T811.«s811.735»
noncomputable abbrev x54 : Sec := States.OR.Code.T811.«s811.740»
noncomputable abbrev x55 : Sec := States.OR.Code.T811.«s811.745»
noncomputable abbrev x56 : Sec := States.OR.Code.T811.«s811.747»
noncomputable abbrev x57 : Sec := States.OR.Code.T811.«s811.748»
noncomputable abbrev x58 : Sec := States.OR.Code.T811.«s811.750»
noncomputable abbrev x59 : Sec := States.OR.Code.T811.«s811.800»
noncomputable abbrev x60 : Sec := States.OR.Code.T811.«s811.802»
noncomputable abbrev x61 : Sec := States.OR.Code.T811.«s811.804»
noncomputable abbrev x62 : Sec := States.OR.Code.T811.«s811.806»
noncomputable abbrev x63 : Sec := States.OR.Code.T811.«s811.808»
noncomputable abbrev x64 : Sec := States.OR.Code.T811.«s811.810»
noncomputable abbrev x65 : Sec := States.OR.Code.T811.«s811.812»

noncomputable def c_s811_513 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.effect, "person", "commits unlawfully operating medium-speed vehicle", ["posted speed over 45 mph"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.power, "city or county", "allow medium-speed vehicles over 45 mph", [], [], "", "", "city streets or county roads", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.penalty, "offense under this section", "Class B traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s811_514 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.effect, "person", "commits unlawfully operating racing activity vehicle", ["speed limit over 55 mph"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.penalty, "offense under this section", "Class B traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s811_515 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.effect, "vehicle not complying", "in violation of ORS 811.520", [], ["exemption under ORS 811.525"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "driver", "display required lighting equipment", ["limited visibility conditions exist"], [], "", "", "highway within this state", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.prohibition, "driver", "light front parking or non-clearance lights", ["driving during limited visibility"], ["turn signals", "headlights also lighted"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x2, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x2, "3", some 4⟩, [⟨.duty, "driver", "display parking lights", ["parked or stopped during limited visibility"], [], "", "", "roadway or adjacent shoulder", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 5⟩, [⟨.duty, "driver of non-required vehicle", "display exempt-vehicle safety lighting equipment", ["limited visibility conditions exist"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 6⟩, [⟨.duty, "tow vehicle operator", "activate warning lights", ["connecting, drawing, or servicing disabled vehicles"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6", some 7⟩, [⟨.duty, "driver", "use light revealing persons and vehicles", ["limited visibility conditions exist"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/a", some 8⟩, [⟨.duty, "driver", "use light not projecting glaring rays", ["approaching oncoming vehicle within 500 feet"], [], "", "500 feet", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/b", some 9⟩, [⟨.duty, "driver", "use low beam headlights", ["following vehicle within 350 feet"], ["overtaking or passing"], "", "350 feet", "", [], ""⟩], true⟩,
    ⟨⟨x2, "7", some 10⟩, [⟨.prohibition, "person", "light more than four front lights", ["each greater than 300 candlepower"], [], "", "max 4 lights; >300 candlepower", "upon a highway", [], ""⟩], true⟩,
    ⟨⟨x2, "8/a", some 12⟩, [], true⟩,
    ⟨⟨x2, "8/a/A", some 13⟩, [⟨.prohibition, "person", "operate non-headlight light over 300 candlepower", [], ["high intensity strikes within 75 feet"], "", ">300 candlepower; 75 feet", "", [], ""⟩], true⟩,
    ⟨⟨x2, "8/a/B", some 14⟩, [⟨.prohibition, "person", "operate non-headlight light over 300 candlepower", ["low beams required under subsection (6)"], ["paragraph (b) of this subsection"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "8/b", some 15⟩, [⟨.permission, "motorcycle operator", "light non-headlight light", ["intensity not exceeding low beams"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "motorcycle operator", "operate with over two non-headlight lights", [], [], "", "max 2 lights", "", [], ""⟩], true⟩,
    ⟨⟨x2, "9", some 16⟩, [⟨.prohibition, "driver", "light spotlight approaching another vehicle", [], ["aimed right of left prolongation"], "", "100 feet ahead", "", [], ""⟩], true⟩,
    ⟨⟨x2, "10", some 17⟩, [⟨.prohibition, "driver", "light auxiliary lights higher than 54 inches", ["vehicle used on highway"], [], "", "54 inches", "", [], ""⟩], true⟩,
    ⟨⟨x2, "11", some 18⟩, [⟨.prohibition, "driver", "light back-up light", ["vehicle in forward motion"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "12", some 19⟩, [], true⟩,
    ⟨⟨x2, "12/a", some 20⟩, [⟨.permission, "bus operator", "operate bus safety lights", ["stopping or stopped for student transport"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "12/b", some 21⟩, [⟨.permission, "bus operator", "operate bus safety lights", ["stopping or stopped for worker transport"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "12/c", some 22⟩, [⟨.permission, "bus operator", "operate bus safety lights", ["stopping or stopped for religious transport"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "12/d", some 23⟩, [⟨.permission, "bus operator", "operate bus safety lights", ["stopping or stopped obstructing other lights"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "12/e", some 24⟩, [⟨.prohibition, "bus operator", "operate bus safety lights", ["at controlled intersection"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "12/f", some 25⟩, [⟨.prohibition, "bus operator", "operate bus safety lights", ["completely off the roadway"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "13/a", some 27⟩, [⟨.duty, "vehicle operator", "use hazard lights", ["vehicular traffic hazard requiring unusual care"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "13/b", some 28⟩, [⟨.duty, "first and last procession vehicles", "use hazard lights", [], [], "", "", "funeral procession", [], ""⟩], true⟩,
    ⟨⟨x2, "14", some 29⟩, [⟨.permission, "mail delivery vehicle", "use mail delivery lights", ["active service transporting US mail"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "15", some 30⟩, [⟨.permission, "pilot vehicle operator", "activate warning light", ["escorting prohibited oversized load"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "16", some 31⟩, [⟨.permission, "permitted person", "use fire company warning lights", ["responding to fire alarm"], [], "", "", "", [], ""⟩,
        ⟨.permission, "funeral escort or lead driver", "use fire company warning lights", [], [], "", "", "funeral procession", [], ""⟩,
        ⟨.duty, "driver", "cover or conceal fire warning lights", ["not displayed as authorized"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "17", some 32⟩, [⟨.duty, "driver", "dim lighted headlights", ["upon a parked vehicle"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "18", some 33⟩, [], true⟩,
    ⟨⟨x2, "18/a", some 34⟩, [⟨.permission, "commercial vehicle operator", "use warning lights", ["traffic hazard requiring unusual care"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "18/b", some 35⟩, [], true⟩,
    ⟨⟨x2, "18/b/A", some 36⟩, [⟨.permission, "commercial vehicle operator", "use warning lights", ["stopped or parked at work site"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "18/b/B", some 37⟩, [⟨.permission, "commercial vehicle operator", "use warning lights", ["in highway work zone"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37]⟩

noncomputable def c_s811_520 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.effect, "person", "commits unlawful use of lights", ["operating or failing under ORS 811.515"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.effect, "vehicle owner", "commits unlawful use of lights", ["permitting noncompliant operation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/c", some 3⟩, [⟨.effect, "driver", "commits unlawful use of lights", ["in funeral procession without low beams"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 4⟩, [⟨.effect, "this section", "subject to exemptions in ORS 811.525", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 5⟩, [⟨.penalty, "violator", "Class B traffic violation", [], ["Class D for specified violations"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s811_525 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.effect, "this section", "establishes exemptions from ORS 811.515, 811.520", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1", some 0⟩, [⟨.exemption, "vehicle", "use of consistent additional parts permitted", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.exemption, "specified equipment", "ORS 811.515 and 811.520 do not apply", [], ["exempt-vehicle safety lighting equipment"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x4, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x4, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x4, "2/d", some 5⟩, [], true⟩,
    ⟨⟨x4, "3", some 6⟩, [⟨.exemption, "combination of vehicles", "obscured lighting equipment need not light", [], ["taillight", "front clearance", "rear lights"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 7⟩, [⟨.procedure, "bicycles", "light equipment as required under 815.280", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 8⟩, [⟨.exemption, "parked or stopped vehicles", "displaying parking lights not required", ["road authority ordinance", "500-foot visibility"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6", some 9⟩, [⟨.exemption, "vehicle operator", "use specified warning lights with other lights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a", some 10⟩, [], true⟩,
    ⟨⟨x4, "6/b", some 11⟩, [], true⟩,
    ⟨⟨x4, "6/c", some 12⟩, [], true⟩,
    ⟨⟨x4, "6/d", some 13⟩, [], true⟩,
    ⟨⟨x4, "6/e", some 14⟩, [], true⟩,
    ⟨⟨x4, "6/f", some 15⟩, [], true⟩,
    ⟨⟨x4, "6/g", some 16⟩, [], true⟩,
    ⟨⟨x4, "7", some 17⟩, [⟨.procedure, "motorcycles and mopeds", "headlight requirements under ORS 814.320", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "8", some 18⟩, [⟨.procedure, "assistive mobility devices", "lighting requirements under ORS 815.284", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s811_526 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.duty, "Department of Transportation", "conduct headlight safety campaign", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s811_530 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.effect, "driver or person in charge", "commits failure to post warnings", ["disabled during limited visibility"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.effect, "this section", "applies only to specified vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x6, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x6, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x6, "2/d", some 5⟩, [], true⟩,
    ⟨⟨x6, "2/e", some 6⟩, [], true⟩,
    ⟨⟨x6, "2/f", some 7⟩, [], true⟩,
    ⟨⟨x6, "2/g", some 8⟩, [], true⟩,
    ⟨⟨x6, "2/h", some 9⟩, [], true⟩,
    ⟨⟨x6, "3", some 10⟩, [⟨.procedure, "vehicles", "warning device equipment requirements in 815.285", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 11⟩, [⟨.penalty, "offense under this section", "Class B traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s811_535 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.effect, "person", "commits failing to obey police officer", ["refuses or fails lawful order"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x7, "2", some 3⟩, [⟨.penalty, "offense under this section", "Class B traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s811_540 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x8, "1/b/A", some 3⟩, [⟨.effect, "person", "commits fleeing or attempting to elude", ["knowingly flees while in vehicle"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b/B", some 4⟩, [⟨.effect, "person", "commits fleeing or attempting to elude", ["exits vehicle and knowingly flees"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 5⟩, [⟨.right, "accused person", "affirmative defense", ["proceeded reasonably after unmarked police signal"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 6⟩, [], true⟩,
    ⟨⟨x8, "3/a", some 7⟩, [⟨.penalty, "offense under (1)(b)(A)", "Class C felony", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/b", some 8⟩, [⟨.penalty, "offense under (1)(b)(B)", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s811_550 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.effect, "person", "violates ORS 811.555", ["parking, stopping, standing in prohibited places"], ["exemption in ORS 811.560"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1", some 0⟩, [⟨.prohibition, "person", "park, stop, leave standing on roadway", ["outside business/residence district", "practicable off"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.prohibition, "person", "park, stop, leave standing on shoulder", [], ["unobstructed roadway", "200-ft visibility or warning"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.prohibition, "person", "stop or park on roadway side", [], [], "", "", "adjacent to stopped or parked vehicle", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 3⟩, [⟨.prohibition, "person", "park, stop, leave standing on sidewalk", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5", some 4⟩, [⟨.prohibition, "person", "park, stop, leave standing within intersection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "6", some 5⟩, [⟨.prohibition, "person", "park, stop, leave standing on crosswalk", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "7", some 6⟩, [⟨.prohibition, "person", "park, stop, leave standing near safety zone", [], ["different length indicated by signs"], "", "within 30 feet of curb points", "", [], ""⟩], true⟩,
    ⟨⟨x9, "8", some 7⟩, [⟨.prohibition, "person", "stop, stand, park by street excavation", ["stopping, standing, parking would obstruct traffic"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "9", some 8⟩, [⟨.prohibition, "person", "park, stop, leave standing on bridge", [], [], "", "", "bridge or elevated highway structure", [], ""⟩], true⟩,
    ⟨⟨x9, "10", some 9⟩, [⟨.prohibition, "person", "park, stop, leave standing within tunnel", [], [], "", "", "highway tunnel", [], ""⟩], true⟩,
    ⟨⟨x9, "11", some 10⟩, [⟨.prohibition, "person", "park, stop, leave standing on tracks", ["conflicts with track operations or repair"], [], "", "within 7.5 feet of nearest rail", "", [], ""⟩], true⟩,
    ⟨⟨x9, "12", some 11⟩, [⟨.prohibition, "person", "park, stop, leave standing on throughway", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "13", some 12⟩, [⟨.prohibition, "person", "stop, stand, park between divided roadways", [], [], "", "", "including crossovers", [], ""⟩], true⟩,
    ⟨⟨x9, "14", some 13⟩, [⟨.prohibition, "person", "stop, stand, park where prohibited", [], [], "", "", "where traffic control devices prohibit stopping", [], ""⟩], true⟩,
    ⟨⟨x9, "15", some 14⟩, [⟨.prohibition, "person", "park, stop, leave standing by driveway", [], [], "", "", "in front of public/private driveway", [], ""⟩], true⟩,
    ⟨⟨x9, "16", some 15⟩, [⟨.prohibition, "person", "park, stop, leave standing near hydrant", [], [], "", "within 10 feet of fire hydrant", "", [], ""⟩], true⟩,
    ⟨⟨x9, "17", some 16⟩, [⟨.prohibition, "person", "park, stop, leave standing near crosswalk", [], [], "", "within 20 feet at intersection", "", [], ""⟩], true⟩,
    ⟨⟨x9, "18", some 17⟩, [⟨.prohibition, "person", "stand or park near traffic device", ["standing or parking will obstruct view"], [], "", "within 50 feet", "", [], ""⟩], true⟩,
    ⟨⟨x9, "19", some 18⟩, [⟨.prohibition, "person", "park, stop, leave standing near firehouse", [], [], "", "within 15 feet; opposite within 75", "", [], ""⟩], true⟩,
    ⟨⟨x9, "20", some 19⟩, [⟨.prohibition, "person", "park, stop, leave standing where prohibited", [], [], "", "", "where traffic control devices prohibit standing", [], ""⟩], true⟩,
    ⟨⟨x9, "21", some 20⟩, [⟨.prohibition, "person", "park, stop, leave standing near crossing", [], [], "", "within 50 feet of rail crossing", "", [], ""⟩], true⟩,
    ⟨⟨x9, "22", some 21⟩, [⟨.prohibition, "person", "park, stop, leave standing where prohibited", [], [], "", "", "where traffic control devices prohibit parking", [], ""⟩], true⟩,
    ⟨⟨x9, "23", some 22⟩, [⟨.prohibition, "person", "park, stop, leave standing on bike lane", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "24", some 23⟩, [⟨.prohibition, "person", "park, stop, leave standing on bike path", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23]⟩

noncomputable def c_s811_555 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [⟨.prohibition, "person", "stop park leave standing vehicle", [], [], "", "", "prohibited under ORS 811.550", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [⟨.prohibition, "owner of unattended vehicle", "permit parking where prohibited", [], [], "", "", "prohibited under ORS 811.550", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 3⟩, [⟨.effect, "ORS 811.560", "establishes exemptions from this section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 4⟩, [⟨.power, "police officer", "move or require moving vehicle", [], [], "", "", "vehicle in violation of section", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 5⟩, [⟨.effect, "unauthorized vehicle use", "is affirmative defense for owner", ["prosecution under subsection (1)(b)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5", some 6⟩, [⟨.penalty, "violator", "Class D traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s811_560 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.purpose, "this section", "provides exemptions from parking prohibitions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1", some 0⟩, [⟨.exemption, "school bus or worker bus", "exempt when loading or unloading", ["safety lights operating"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.exemption, "vehicle", "exempt momentarily to pick up passenger", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.exemption, "vehicle", "exempt momentarily to load passengers, property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 3⟩, [⟨.exemption, "government vehicle", "exempt when roadway work necessary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 4⟩, [⟨.exemption, "vehicle", "exempt when necessary to avoid conflict", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6", some 5⟩, [⟨.exemption, "vehicle", "exempt when complying with law or direction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "7", some 6⟩, [⟨.exemption, "driver of disabled vehicle", "exempt when unavoidable to stop", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "8", some 7⟩, [⟨.exemption, "Fish and Wildlife vehicle", "exempt when necessary to release fish", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "9", some 8⟩, [⟨.exemption, "vehicle", "exempt momentarily before turn or exit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "10", some 9⟩, [⟨.exemption, "commercial waste vehicle", "exempt when collecting solid waste", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "11", some 10⟩, [⟨.exemption, "natural gas utility vehicle", "exempt to investigate natural gas leak", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "11/a", some 11⟩, [⟨.duty, "natural gas utility vehicle", "investigation must be immediately necessary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "11/b", some 12⟩, [⟨.duty, "natural gas utility vehicle", "display sign denoting emergency responder status", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "12/a", some 14⟩, [⟨.exemption, "electric utility vehicle", "exempt to respond to emergency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "12/a/A", some 15⟩, [⟨.duty, "electric utility vehicle", "emergency vehicle also present at location", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "12/a/B", some 16⟩, [⟨.duty, "electric utility vehicle", "investigating downed or arcing utility line", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "12/b", some 17⟩, [⟨.definition, "electric utility", "distributor of electricity to retail consumers", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s811_562 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [⟨.permission, "person", "park vehicle at out-of-service meter", ["space otherwise allowed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [⟨.permission, "person", "park for maximum time allowed", ["space otherwise allowed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/c", some 3⟩, [⟨.permission, "person", "park without payment of parking fee", ["space otherwise allowed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 4⟩, [⟨.exemption, "subsection (1)", "does not apply if notice posted", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 5⟩, [⟨.prohibition, "enforcement official", "cite lawfully parked vehicle", ["parking subsequently becomes prohibited"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s811_565 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.prohibition, "person", "move stopped standing parked vehicle", [], ["movement made with reasonable safety"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.penalty, "violator", "Class B traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s811_570 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], true⟩,
    ⟨⟨x14, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x14, "1/a/A", some 2⟩, [⟨.duty, "person parking parallel", "right wheels within 12 inches of curb", [], [], "", "within 12 inches; s:two-way highway", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/a/B", some 3⟩, [⟨.duty, "person parking parallel", "position vehicle parallel on right or left", [], [], "", "within 12 inches; s:one-way highway", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/a/C", some 4⟩, [⟨.duty, "person parking parallel", "face traffic direction and within markings", [], [], "", "", "marked parking spaces", [], ""⟩], true⟩,
    ⟨⟨x14, "1/b", some 5⟩, [⟨.prohibition, "owner of unattended vehicle", "park in violation of paragraph (a)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 6⟩, [⟨.exemption, "driver of disabled vehicle", "section does not apply", ["cannot avoid prohibited position"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 7⟩, [⟨.power, "police officer", "move or require moving vehicle", [], [], "", "", "vehicle parked in violation", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 8⟩, [⟨.effect, "unauthorized vehicle use", "is affirmative defense for owner", ["prosecution under subsection (1)(b)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5", some 9⟩, [⟨.penalty, "violator", "Class D traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s811_575 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], true⟩,
    ⟨⟨x15, "1/a", some 1⟩, [⟨.prohibition, "person", "park stop stand on state highway", ["notice posted", "in violation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/b", some 2⟩, [⟨.prohibition, "owner of unattended vehicle", "park on state highway", ["notice posted", "in violation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 3⟩, [⟨.effect, "ORS 810.160", "establishes authority to impose restrictions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 4⟩, [⟨.effect, "unauthorized vehicle use", "is affirmative defense for owner", ["prosecution under subsection (1)(b)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 5⟩, [⟨.penalty, "violator", "Class D traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s811_580 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.prohibition, "driver", "park vehicle on highway for vending", [], ["written agreement with DOT"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.penalty, "violator", "Class D traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s811_585 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], true⟩,
    ⟨⟨x17, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x17, "1/a/A", some 2⟩, [⟨.duty, "driver or person in charge", "stop engine before leaving vehicle unattended", [], [], "", "", "highway", [], ""⟩], true⟩,
    ⟨⟨x17, "1/a/B", some 3⟩, [⟨.duty, "driver or person in charge", "turn front wheels to curb", [], [], "", "", "standing upon any grade", [], ""⟩], true⟩,
    ⟨⟨x17, "1/a/C", some 4⟩, [⟨.duty, "driver or person in charge", "lock ignition before leaving vehicle unattended", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/a/D", some 5⟩, [⟨.duty, "driver or person in charge", "remove key from ignition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/a/E", some 6⟩, [⟨.duty, "driver or person in charge", "effectively set brake on vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b", some 7⟩, [⟨.prohibition, "owner of unattended vehicle", "park in violation of paragraph (a)", [], [], "", "", "highway", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 8⟩, [⟨.effect, "unauthorized vehicle use", "is affirmative defense for owner", ["prosecution under subsection (1)(b)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 9⟩, [⟨.penalty, "violator", "Class D traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s811_587 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.definition, "alternative fuel vehicle", "meaning in ORS 469B.100 regardless of registration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.prohibition, "person", "park not engaged in refueling", [], [], "", "", "space reserved for alternative fuel", [], ""⟩], true⟩,
    ⟨⟨x18, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x18, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x18, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x18, "3", some 5⟩, [⟨.penalty, "violator", "Class D traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s811_590 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.prohibition, "person", "park without winter recreation permit", [], [], "November 1 to April 30; s:designated winter recreation parking area", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.effect, "registered owner", "rebuttably presumed to have parked vehicle", [], ["police officer witnesses parking"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [], true⟩,
    ⟨⟨x19, "3/a", some 3⟩, [⟨.exemption, "government vehicle", "exempt from winter recreation parking prohibition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/b", some 4⟩, [⟨.exemption, "state or local vehicle", "exempt from winter recreation parking prohibition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/c", some 5⟩, [⟨.exemption, "out-of-state vehicle", "exempt if displaying reciprocal permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 6⟩, [⟨.penalty, "violator", "specific fine traffic violation", [], [], "", "$30 presumptive fine", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s811_595 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.duty, "Department of Transportation", "establish winter recreation parking permit program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1", some 0⟩, [⟨.power, "Department of Transportation", "adopt rules for permits", [], [], "", "", "under ORS chapter 183", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [], true⟩,
    ⟨⟨x20, "2/a", some 2⟩, [⟨.duty, "Department of Transportation", "include permit type in rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/b", some 3⟩, [⟨.duty, "Department of Transportation", "include issuance manner in rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/c", some 4⟩, [⟨.duty, "Department of Transportation", "include display manner in rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/d", some 5⟩, [⟨.duty, "Department of Transportation", "include third-party issuance procedures in rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 6⟩, [⟨.effect, "permits issued under section", "transferable from vehicle to vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 7⟩, [⟨.effect, "permit issuance fees", "as provided under ORS 811.600", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s811_600 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.power, "Oregon Transportation Commission", "set permit fees by rule", [], [], "", "", "to cover enforcement and snow removal", [], ""⟩], true⟩,
    ⟨⟨x21, "1", some 0⟩, [⟨.effect, "one-day permit fee", "maximum $5", [], [], "", "$5 max", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.effect, "three-day permit fee", "maximum $10", [], [], "", "$10 max", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.effect, "one-year permit fee", "maximum $30", [], [], "", "$30 max", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s811_602 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], true⟩,
    ⟨⟨x22, "1/a", some 1⟩, [⟨.definition, "disabled person parking permit", "special decal for golf carts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/b", some 2⟩, [⟨.definition, "disabled person parking permit", "individual placard described in ORS 811.605", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/c", some 3⟩, [⟨.definition, "disabled person parking permit", "program placard issued under ORS 811.607", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/d", some 4⟩, [⟨.definition, "disabled person parking permit", "family placard issued under ORS 811.609", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/e", some 5⟩, [⟨.definition, "disabled person parking permit", "foreign visitor placard under ORS 811.611", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/f", some 6⟩, [⟨.definition, "disabled person parking permit", "Wheelchair User placard or decal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/g", some 7⟩, [⟨.definition, "disabled person parking permit", "Oregon Wounded Warrior placard or decal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 8⟩, [⟨.duty, "Department of Transportation", "issue decal or placard to applicant", ["application complies with ORS 811.604"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 9⟩, [⟨.prohibition, "Department of Transportation", "issue more than one individual placard", [], ["as otherwise provided in subsection"], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "issue replacement placard", ["proof of loss satisfactory"], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "issue temporary duplicate permit for travel", [], [], "valid for up to 120 days", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "adopt rules for temporary duplicate permits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 10⟩, [⟨.procedure, "Department of Transportation", "issue program permits under ORS 811.607", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5", some 11⟩, [⟨.power, "Department of Transportation", "determine form and adopt issuance rules", [], ["subsection (6)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "6/a", some 13⟩, [⟨.prohibition, "Department of Transportation", "require identifying information on placard", [], ["paragraph (b)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "6/a/A", some 14⟩, [], true⟩,
    ⟨⟨x22, "6/a/B", some 15⟩, [], true⟩,
    ⟨⟨x22, "6/a/C", some 16⟩, [], true⟩,
    ⟨⟨x22, "6/a/D", some 17⟩, [], true⟩,
    ⟨⟨x22, "6/a/E", some 18⟩, [], true⟩,
    ⟨⟨x22, "6/a/F", some 19⟩, [], true⟩,
    ⟨⟨x22, "6/a/G", some 20⟩, [], true⟩,
    ⟨⟨x22, "6/a/H", some 21⟩, [], true⟩,
    ⟨⟨x22, "6/a/I", some 22⟩, [], true⟩,
    ⟨⟨x22, "6/b", some 23⟩, [⟨.power, "Department of Transportation", "require up to four identification digits", [], [], "", "not more than 4 digits", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23]⟩

noncomputable def c_s811_603 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.duty, "Department of Transportation", "issue photo-less parking identification card", ["qualifying statement from physician submitted"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.power, "Department of Transportation", "determine terms of parking ID card", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Department of Transportation", "require in-person appearance or photograph", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s811_604 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [], true⟩,
    ⟨⟨x24, "1", some 0⟩, [⟨.duty, "applicant", "submit certificate from healthcare provider", [], [], "signed within six months", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.duty, "applicant", "submit state licensing number of certifier", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [⟨.duty, "applicant", "submit number of state-issued ID", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s811_605 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.duty, "applicant", "possess state-issued identification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.duty, "Department of Transportation", "include visible expiration date on placard", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 2⟩, [⟨.effect, "placard or decal", "valid for eight years", [], [], "", "8 years", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "determine renewal manner by rule", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s811_606 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.power, "Department of Transportation", "issue temporary disability placard", [], [], "valid up to six months", "", "", [], ""⟩,
        ⟨.exemption, "temporary permit applicant", "driver license or ID not required", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s811_607 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.duty, "Department of Transportation", "issue program placards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1", some 0⟩, [⟨.power, "Department of Transportation", "determine form size and content", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "require program name and expiration date", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.effect, "program placards", "valid for eight years", [], [], "", "8 years", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "determine renewal manner by rule", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "authorize renewal by mail", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 2⟩, [⟨.power, "Department of Transportation", "determine program qualification rules", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s811_609 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.duty, "Department of Transportation", "issue family placards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x28, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x28, "2", some 3⟩, [], true⟩,
    ⟨⟨x28, "2/a", some 4⟩, [⟨.power, "Department of Transportation", "determine form size and content", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "require expiration date visible", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/b", some 5⟩, [⟨.effect, "family placards", "valid for eight years", [], [], "", "8 years", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "determine renewal manner by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/c", some 6⟩, [⟨.prohibition, "Department of Transportation", "issue or renew without physician certification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/c/A", some 7⟩, [], true⟩,
    ⟨⟨x28, "2/c/B", some 8⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s811_611 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.power, "Department of Transportation", "issue placard to foreign visitor", ["presents foreign credentials and permit/certificate"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x29, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x29, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x29, "2", some 4⟩, [⟨.effect, "foreign visitor parking permit", "valid for 30 days", [], [], "", "30 days", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s811_612 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.duty, "person relocating to Oregon", "obtain Oregon disabled person permit", [], [], "", "", "pursuant to ORS 811.602", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s811_613 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.duty, "Department of Transportation", "issue Wheelchair User parking permit placard/decal", ["for person using wheelchair or vehicle"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [], true⟩,
    ⟨⟨x31, "2/a", some 2⟩, [⟨.duty, "Department of Transportation", "include words Wheelchair User on placard/decal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/b", some 3⟩, [⟨.duty, "Department of Transportation", "require visible expiration date on placard/decal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 4⟩, [⟨.power, "Department of Transportation", "determine wheelchair user placard qualification by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "4", some 5⟩, [⟨.duty, "applicant", "have department-issued license, permit or ID card", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "5", some 6⟩, [⟨.effect, "placard or decal", "valid for eight years from issue", [], [], "", "8 years", "", [], ""⟩,
        ⟨.permission, "holder", "renew placard or decal per rules", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s811_615 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [], true⟩,
    ⟨⟨x32, "1/a", some 1⟩, [⟨.prohibition, "person", "park without disabled parking permit conspicuously displayed", [], [], "", "", "disabled parking space", [], ""⟩], true⟩,
    ⟨⟨x32, "1/b", some 2⟩, [⟨.prohibition, "person", "park vehicle in required aisle", [], [], "", "", "aisle required by ORS 447.233", [], ""⟩], true⟩,
    ⟨⟨x32, "1/c", some 3⟩, [⟨.prohibition, "person", "park without Wheelchair User placard/decal conspicuously displayed", [], [], "", "", "Wheelchair User Only space", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 4⟩, [], true⟩,
    ⟨⟨x32, "2/a", some 5⟩, [⟨.exemption, "driver", "momentarily park to pick up disabled person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2/b", some 6⟩, [⟨.exemption, "driver", "space subject to posted city/county ordinance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3", some 7⟩, [⟨.effect, "registered owner", "presumed to have parked vehicle illegally", [], ["police officer witnesses parking"], "", "", "", [], ""⟩,
        ⟨.penalty, "vehicle operator", "violates section if witnessed by officer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "4", some 8⟩, [⟨.effect, "penalties", "apply regardless of sign text/symbol", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "4/a", some 9⟩, [⟨.effect, "violating vehicle", "subject to removal, lien, sale under 98.812", [], [], "", "", "on private property", [], ""⟩], true⟩,
    ⟨⟨x32, "4/b", some 10⟩, [⟨.effect, "violating vehicle", "may be removed and sold under 811.620", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "5/a", some 12⟩, [⟨.penalty, "violator", "Class C traffic violation", [], ["subsequent conviction"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "5/b", some 13⟩, [⟨.penalty, "violator", "Class A traffic violation", ["second or subsequent conviction"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 12, some 13]⟩

noncomputable def c_s811_616 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [⟨.duty, "Department of Transportation", "issue Oregon Wounded Warrior placard/decal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [], true⟩,
    ⟨⟨x33, "2/a", some 2⟩, [⟨.duty, "person", "submit written proof of VA disability rating", [], [], "", "at least 50 percent", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2/b", some 3⟩, [⟨.duty, "person", "receive other than dishonorable discharge/release", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 4⟩, [], true⟩,
    ⟨⟨x33, "3/a", some 5⟩, [⟨.duty, "Department of Transportation", "include words Oregon Wounded Warrior on placard/decal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3/b", some 6⟩, [⟨.duty, "Department of Transportation", "require visible expiration date on placard/decal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4", some 7⟩, [⟨.power, "Department of Transportation", "determine application process by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "5", some 8⟩, [⟨.duty, "applicant", "have department-issued license, permit or ID card", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "6", some 9⟩, [⟨.effect, "placard or decal", "valid for eight years from issue", [], [], "", "8 years", "", [], ""⟩,
        ⟨.permission, "holder", "renew placard or decal per rules", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s811_617 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [], true⟩,
    ⟨⟨x34, "1/a", some 1⟩, [⟨.prohibition, "person", "stop or park vehicle blocking disabled space", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1/b", some 2⟩, [⟨.prohibition, "person", "place object blocking disabled parking space", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/a", some 4⟩, [⟨.effect, "registered owner", "presumed to have parked blocking space", [], ["officer witnesses", "operator in vehicle"], "", "", "", [], ""⟩,
        ⟨.penalty, "vehicle operator", "violates section if witnessed or in vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/b", some 5⟩, [⟨.effect, "owner or manager", "presumed to place object blocking space", [], ["officer witnesses person placing object"], "", "", "", [], ""⟩,
        ⟨.power, "officer or authorized person", "issue citation to person seen placing object", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 6⟩, [⟨.definition, "parking space", "includes adjacent access aisle under ORS 447.233", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "4", some 7⟩, [⟨.penalty, "violator", "Class D traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s811_620 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [⟨.effect, "illegally parked vehicle", "subject to removal and storage costs", ["notice required under subsection 3 given"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1", some 0⟩, [⟨.power, "owner of private property", "have vehicle removed under ORS 98.812", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [], true⟩,
    ⟨⟨x35, "2/a", some 2⟩, [⟨.power, "state agency or political subdivision", "require payment of costs before vehicle release", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/b", some 3⟩, [⟨.effect, "state agency or political subdivision", "lien attaches for removal and storage costs", [], [], "within 30 days of removal", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 4⟩, [], true⟩,
    ⟨⟨x35, "3/a", some 5⟩, [⟨.duty, "tower", "notify local law enforcement of vehicle location", [], [], "within one hour after storage", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3/b", some 6⟩, [⟨.duty, "tower", "give notice to owner/interested person", [], ["vehicle claimed"], "within 10 days after storage", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s811_625 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [], true⟩,
    ⟨⟨x36, "1/a", some 1⟩, [⟨.prohibition, "person", "use disabled permit without qualifying or transporting", [], [], "", "", "ORS 811.635 privileges", [], ""⟩], true⟩,
    ⟨⟨x36, "1/b", some 2⟩, [⟨.prohibition, "person", "use permit to exercise ORS 811.635 privileges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 3⟩, [⟨.penalty, "violator", "Class C traffic violation", [], ["second or subsequent conviction"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3", some 4⟩, [⟨.penalty, "violator", "Class A traffic violation", ["second or subsequent conviction"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s811_627 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [], true⟩,
    ⟨⟨x37, "1/a", some 1⟩, [⟨.prohibition, "person", "use permit previously reported lost or stolen", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/b", some 2⟩, [⟨.prohibition, "person", "use altered permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/c", some 3⟩, [⟨.prohibition, "person", "use permit issued to deceased person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/d", some 4⟩, [⟨.prohibition, "person", "use permit not issued under ORS 811.602", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/e", some 5⟩, [⟨.prohibition, "person", "use reproduction or photocopy of permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/f", some 6⟩, [⟨.prohibition, "person", "use mutilated or illegible permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 7⟩, [⟨.effect, "registered owner", "presumed to have parked vehicle illegally", [], ["police officer witnesses parking"], "", "", "", [], ""⟩,
        ⟨.penalty, "vehicle operator", "violates section if witnessed by officer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3", some 8⟩, [⟨.penalty, "violator", "Class A traffic violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "4", some 9⟩, [⟨.duty, "court", "collect permit and return for destruction", [], ["claimed lost, destroyed, or collected"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "5", some 10⟩, [⟨.power, "court", "assess fine up to maximum allowable", ["mutilated or illegible permit used"], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "dismiss citation if replaced by department", ["mutilated or illegible permit"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s811_628 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "", none⟩, [], true⟩,
    ⟨⟨x38, "1", some 0⟩, [⟨.duty, "Department of Transportation", "invalidate disabled parking permit", ["holder obtains out-of-state driver credentials"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [⟨.duty, "Department of Transportation", "invalidate disabled parking permit", ["department receives notice holder deceased"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3", some 2⟩, [⟨.duty, "Department of Transportation", "invalidate disabled parking permit", ["permit issued under fraudulent circumstances"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "4", some 3⟩, [⟨.duty, "Department of Transportation", "invalidate disabled parking permit", ["holder no longer qualifies for permit"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s811_630 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [], true⟩,
    ⟨⟨x39, "1/a", some 1⟩, [⟨.prohibition, "driver", "misuse program placard on program vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "1/b", some 2⟩, [⟨.prohibition, "driver", "use placard for unauthorized purpose", [], [], "", "", "ORS 811.637", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 3⟩, [⟨.penalty, "violator", "Class C traffic violation", [], ["second or subsequent conviction"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "3", some 4⟩, [⟨.penalty, "violator", "Class A traffic violation", ["second or subsequent conviction"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s811_632 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "1", some 0⟩, [⟨.power, "law enforcement agency", "appoint volunteers to issue parking citations", ["volunteer at least 21 years old"], [], "", "", "", [], ""⟩,
        ⟨.power, "law enforcement agency", "establish other volunteer qualifications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2", some 1⟩, [⟨.duty, "law enforcement agency", "provide training before authorizing citation issuance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3", some 2⟩, [⟨.effect, "volunteer citation", "same force and effect as officer citation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s811_635 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "", none⟩, [], true⟩,
    ⟨⟨x41, "1", some 0⟩, [⟨.effect, "privileges granted under permit", "exercisable notwithstanding restrictions or local laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2", some 1⟩, [], true⟩,
    ⟨⟨x41, "2/a", some 2⟩, [⟨.right, "placard holder or transporter", "park overtime in public parking zone", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2/b", some 3⟩, [⟨.right, "placard holder or transporter", "park in metered space without paying fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "3", some 4⟩, [⟨.power, "city or county", "allow permit holders same parking rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "4", some 5⟩, [], true⟩,
    ⟨⟨x41, "4/a", some 6⟩, [⟨.exemption, "placard holder or transporter", "privileges exclude zones prohibiting all vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "4/b", some 7⟩, [⟨.exemption, "placard holder or transporter", "privileges exclude prohibited overnight parking zones", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "4/c", some 8⟩, [⟨.exemption, "placard holder or transporter", "privileges exclude zones for special vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "4/d", some 9⟩, [⟨.exemption, "placard holder or transporter", "privileges exclude parking zones of 30-minutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "4/e", some 10⟩, [⟨.exemption, "placard holder or transporter", "Wheelchair User Only spaces without placard", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "5", some 11⟩, [], true⟩,
    ⟨⟨x41, "5/a", some 12⟩, [⟨.right, "permit holder or transporter", "park in disabled space without violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "5/b", some 13⟩, [⟨.right, "permit holder or transporter", "park in space reserved for residents", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s811_637 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "1", some 0⟩, [], true⟩,
    ⟨⟨x42, "1/a", some 1⟩, [⟨.right, "driver of program vehicle", "park for up to three hours overtime", [], [], "", "3 hours or less", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/b", some 2⟩, [⟨.right, "driver of program vehicle", "park up to three hours without meter-fee", [], [], "", "3 hours or less", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/c", some 3⟩, [⟨.right, "driver of program vehicle", "park up to three hours in disabled-space", ["vehicle conspicuously displays permit"], [], "", "3 hours or less", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2", some 4⟩, [], true⟩,
    ⟨⟨x42, "2/a", some 5⟩, [⟨.exemption, "driver of program vehicle", "privileges exclude zones prohibiting all vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2/b", some 6⟩, [⟨.exemption, "driver of program vehicle", "privileges exclude prohibited overnight parking zones", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2/c", some 7⟩, [⟨.exemption, "driver of program vehicle", "privileges exclude zones for special vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2/d", some 8⟩, [⟨.exemption, "driver of program vehicle", "privileges exclude parking zones of 30-minutes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s811_700 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "1", some 0⟩, [], true⟩,
    ⟨⟨x43, "1/a", some 1⟩, [⟨.duty, "driver involved in collision", "stop vehicle and investigate what struck", [], [], "immediately", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x43, "1/b/A", some 3⟩, [⟨.duty, "driver involved in collision", "remain at scene until fulfilling requirements", ["damage only to attended vehicle"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/b/B", some 4⟩, [], true⟩,
    ⟨⟨x43, "1/b/B/i", some 5⟩, [⟨.duty, "driver involved in collision", "give name/address of driver/owner/occupants to other", ["damage only to attended vehicle"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/b/B/ii", some 6⟩, [⟨.duty, "driver involved in collision", "give registration, insurer, policy number, phone", ["damage only to attended vehicle"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/b/C", some 7⟩, [⟨.duty, "driver involved in collision", "exhibit/give driving privilege document number upon request", ["damage only to attended vehicle"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/c", some 8⟩, [], true⟩,
    ⟨⟨x43, "1/c/A", some 9⟩, [], true⟩,
    ⟨⟨x43, "1/c/A/i", some 10⟩, [⟨.duty, "driver involved in collision", "locate unattended vehicle owner; give names/addresses", ["damage to unattended vehicle"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/c/A/ii", some 11⟩, [⟨.duty, "driver involved in collision", "give registration, insurer, policy number, phone", ["damage to unattended vehicle"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/c/B", some 12⟩, [], true⟩,
    ⟨⟨x43, "1/c/B/i", some 13⟩, [⟨.duty, "driver involved in collision", "leave conspicuous written notice of collision", ["damage to unattended vehicle"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/c/B/ii", some 14⟩, [⟨.duty, "driver involved in collision", "include registration, insurer, policy number, phone", ["damage to unattended vehicle"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/d", some 15⟩, [], true⟩,
    ⟨⟨x43, "1/d/A", some 16⟩, [⟨.duty, "driver involved in collision", "notify fixture owner of contact/insurance info", ["damage only to fixtures/property"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/d/B", some 17⟩, [⟨.duty, "driver involved in collision", "exhibit driving privilege document upon request", ["damage only to fixtures/property"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/e", some 18⟩, [⟨.duty, "driver involved in collision", "make good faith compliance effort", ["believes collision only after leaving"], [], "as soon as reasonably possible", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2", some 19⟩, [⟨.definition, "reason to believe", "awareness of circumstances showing substantial collision risk", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "3", some 20⟩, [⟨.penalty, "driver failing to perform duties", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s811_705 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "1", some 0⟩, [], true⟩,
    ⟨⟨x44, "1/a", some 1⟩, [⟨.duty, "involved driver", "stop immediately, investigate strike without unnecessary obstruction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "1/b", some 2⟩, [⟨.duty, "involved driver", "remain at scene until fulfilling requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x44, "1/c/A", some 4⟩, [⟨.duty, "involved driver", "give name, address, owner/occupant info", [], [], "", "", "to other driver, survivor, injured", [], ""⟩], true⟩,
    ⟨⟨x44, "1/c/B", some 5⟩, [⟨.duty, "involved driver", "give registration, insurance carrier, policy, phone number", ["vehicle is motor vehicle", "to other driver, survivor, injured"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "1/d", some 6⟩, [⟨.duty, "involved driver", "exhibit, give official driving privileges document", ["upon request and if available", "to injured, occupant, attendant"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "1/e", some 7⟩, [⟨.duty, "involved driver", "render reasonable medical assistance or conveyance", ["apparent necessary or requested"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "1/f", some 8⟩, [⟨.duty, "involved driver", "remain at scene until officer arrives", ["all info recipients killed or incapable"], ["urgent medical care or reporting"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "1/g", some 9⟩, [⟨.duty, "involved driver", "make good-faith effort to comply", ["reason to believe discovered after leaving"], [], "as soon as reasonably possible", "", "", [], ""⟩,
        ⟨.duty, "involved driver", "contact 9-1-1 immediately and provide info", ["reason to believe discovered after leaving"], [], "immediately", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "2", some 10⟩, [⟨.definition, "reason to believe", "awareness causing reasonable awareness of risk", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "3/a", some 12⟩, [⟨.penalty, "driver failing duties to injured", "Class C felony", [], ["paragraph (b)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "3/b", some 13⟩, [⟨.penalty, "driver failing duties to injured", "Class B felony", ["serious physical injury or death"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 12, some 13]⟩

noncomputable def c_s811_706 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "", none⟩, [⟨.power, "court", "order defendant pay resulting damages", ["convicted of ORS 811.700/811.705"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s811_707 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "", none⟩, [⟨.duty, "Oregon Criminal Justice Commission", "classify crime as crime category 8", ["serious physical injury or death"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s811_710 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "1", some 0⟩, [], true⟩,
    ⟨⟨x47, "1/a", some 1⟩, [⟨.duty, "involved driver", "stop immediately, investigate strike without unnecessary obstruction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "1/b", some 2⟩, [⟨.duty, "involved driver", "make reasonable effort determining animal injuries", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "1/c", some 3⟩, [⟨.duty, "involved driver", "give reasonable attention to animal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "1/d", some 4⟩, [⟨.duty, "involved driver", "report injury immediately to owner", [], [], "immediately", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "1/e", some 5⟩, [⟨.duty, "involved driver", "notify police officer", ["unable to contact owner"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "1/f", some 6⟩, [⟨.duty, "involved driver", "make good-faith effort to comply", ["reason to believe discovered after leaving"], [], "as soon as reasonably possible", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "2", some 7⟩, [⟨.effect, "driver stop and attend duty", "depends on existing traffic hazards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "3", some 8⟩, [⟨.definition, "reason to believe", "awareness causing reasonable awareness of risk", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "4", some 9⟩, [⟨.penalty, "driver failing duties to animal", "Class B traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s811_715 : Coverage :=
  ⟨x48, [
    ⟨⟨x48, "1", some 0⟩, [], true⟩,
    ⟨⟨x48, "1/a", some 1⟩, [⟨.duty, "witness to accident", "furnish true name and address", [], [], "", "", "to driver, occupant, or injured", [], ""⟩], true⟩,
    ⟨⟨x48, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x48, "2", some 3⟩, [⟨.penalty, "witness failing to furnish info", "Class B traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s811_717 : Coverage :=
  ⟨x49, [
    ⟨⟨x49, "1", some 0⟩, [], true⟩,
    ⟨⟨x49, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x49, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x49, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x49, "1/d", some 4⟩, [⟨.duty, "motor vehicle driver", "move vehicle off roadway near scene", ["no injury", "operable", "safe to drive"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "2", some 5⟩, [⟨.penalty, "driver failing to remove vehicle", "Class C traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s811_720 : Coverage :=
  ⟨x50, [
    ⟨⟨x50, "1", some 0⟩, [], true⟩,
    ⟨⟨x50, "1/a", some 1⟩, [⟨.duty, "driver", "report collision under ORS 811.725", ["collision causes injury or death"], ["subsection (4)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "1/b", some 2⟩, [⟨.duty, "vehicle occupant", "report collision under ORS 811.735", ["collision causes injury or death"], ["subsection (4)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "1/c", some 3⟩, [⟨.duty, "vehicle owner", "report collision under ORS 811.730", ["collision causes injury or death"], ["subsection (4)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "2", some 4⟩, [], true⟩,
    ⟨⟨x50, "2/a", some 5⟩, [⟨.duty, "driver of damaged vehicle", "report collision under ORS 811.725", ["damage exceeds $2,500"], ["subsection (4)"], "", ">$2,500", "", [], ""⟩], true⟩,
    ⟨⟨x50, "2/b", some 6⟩, [⟨.duty, "owner of damaged vehicle", "report collision under ORS 811.730", ["damage exceeds $2,500"], ["subsection (4)"], "", ">$2,500", "", [], ""⟩], true⟩,
    ⟨⟨x50, "2/c", some 7⟩, [⟨.duty, "each driver and owner", "report collision under ORS 811.725/811.730", ["non-vehicle property damage >$2,500"], ["subsection (4)"], "", ">$2,500", "", [], ""⟩], true⟩,
    ⟨⟨x50, "2/d", some 8⟩, [⟨.duty, "each driver and owner", "report collision under ORS 811.725/811.730", ["vehicle damaged requiring towing", ">$2,500"], ["subsection (4)"], "", ">$2,500", "", [], ""⟩], true⟩,
    ⟨⟨x50, "3", some 9⟩, [⟨.power, "Department of Transportation", "increase dollar amount every five years", [], [], "", "", "CPI-U West Region rounded nearest $100", [], ""⟩], true⟩,
    ⟨⟨x50, "4", some 10⟩, [], true⟩,
    ⟨⟨x50, "4/a", some 11⟩, [⟨.exemption, "certain operators", "exempt from collision reporting requirements", [], [], "", "", "snowmobiles, Class I/III ATVs", [], ""⟩], true⟩,
    ⟨⟨x50, "4/b", some 12⟩, [⟨.exemption, "law enforcement official", "exempt from collision reporting requirements", ["official duty", "lawful intervention or crime"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "4/b/A", some 13⟩, [⟨.definition, "law enforcement official", "person responsible for enforcing criminal laws", [], [], "", "", "specified agencies", [], ""⟩], true⟩,
    ⟨⟨x50, "4/b/A/i", some 14⟩, [], true⟩,
    ⟨⟨x50, "4/b/A/ii", some 15⟩, [], true⟩,
    ⟨⟨x50, "4/b/A/iii", some 16⟩, [], true⟩,
    ⟨⟨x50, "4/b/A/iv", some 17⟩, [], true⟩,
    ⟨⟨x50, "4/b/B", some 18⟩, [⟨.definition, "lawful intervention technique", "method using motor vehicle stopping another", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s811_725 : Coverage :=
  ⟨x51, [
    ⟨⟨x51, "1", some 0⟩, [], true⟩,
    ⟨⟨x51, "1/a", some 1⟩, [⟨.duty, "involved driver", "submit written collision report to department", [], [], "within 72 hours of collision", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "1/b", some 2⟩, [⟨.duty, "involved driver", "submit required supplemental reports to department", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "request supplemental collision report", ["original report insufficient"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "1/c", some 3⟩, [⟨.duty, "involved driver", "provide proof of financial responsibility compliance", [], [], "within 72 hours of collision", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "2", some 4⟩, [⟨.effect, "proof of compliance", "subject to false certification penalties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "3", some 5⟩, [⟨.effect, "collision reports", "governed by ORS 802.220 and 802.240", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "4", some 6⟩, [⟨.duty, "driver", "file additional collision reports with city", ["required under ORS 801.040"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "5", some 7⟩, [⟨.penalty, "driver failing to report collision", "Class B traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s811_730 : Coverage :=
  ⟨x52, [
    ⟨⟨x52, "1", some 0⟩, [], true⟩,
    ⟨⟨x52, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x52, "1/a/A", some 2⟩, [], true⟩,
    ⟨⟨x52, "1/a/B", some 3⟩, [], true⟩,
    ⟨⟨x52, "1/a/C", some 4⟩, [⟨.duty, "vehicle owner", "report collision to department", ["reportable collision", "non-owner driving", "driver failed"], [], "as soon as owner learns", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "1/b", some 5⟩, [⟨.duty, "vehicle owner", "submit additional reports required by department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "2", some 6⟩, [⟨.penalty, "owner failing to report collision", "Class B traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s811_735 : Coverage :=
  ⟨x53, [
    ⟨⟨x53, "1", some 0⟩, [], true⟩,
    ⟨⟨x53, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x53, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x53, "1/c", some 3⟩, [⟨.duty, "vehicle occupant", "make or cause collision report", ["reportable collision", "driver physically incapable"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "2", some 4⟩, [⟨.exemption, "vehicle occupant non-driver", "exempt from financial responsibility proof", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "3", some 5⟩, [⟨.penalty, "occupant failing to report collision", "Class B traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s811_740 : Coverage :=
  ⟨x54, [
    ⟨⟨x54, "1", some 0⟩, [⟨.prohibition, "any person", "give known false collision report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "2", some 1⟩, [⟨.penalty, "person giving false collision report", "Class B misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s811_745 : Coverage :=
  ⟨x55, [
    ⟨⟨x55, "1", some 0⟩, [], true⟩,
    ⟨⟨x55, "1/a", some 1⟩, [⟨.duty, "driver", "report collision under ORS 811.748", ["collision causes injury or death"], ["subsection (4)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "1/b", some 2⟩, [⟨.duty, "vehicle occupant", "report collision under ORS 811.750", ["collision causes injury or death"], ["subsection (4)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "2", some 3⟩, [], true⟩,
    ⟨⟨x55, "2/a", some 4⟩, [⟨.duty, "driver of damaged vehicle", "report collision under ORS 811.748", ["damage exceeds $2,500"], ["subsection (4)"], "", ">$2,500", "", [], ""⟩], true⟩,
    ⟨⟨x55, "2/b", some 5⟩, [⟨.duty, "each involved driver", "report collision under ORS 811.748", ["non-vehicle property damage >$2,500"], ["subsection (4)"], "", ">$2,500", "", [], ""⟩], true⟩,
    ⟨⟨x55, "2/c", some 6⟩, [⟨.duty, "each involved driver", "report collision under ORS 811.748", ["vehicle damaged requiring towing", ">$2,500"], ["subsection (4)"], "", ">$2,500", "", [], ""⟩], true⟩,
    ⟨⟨x55, "3", some 7⟩, [⟨.power, "Department of Transportation", "increase dollar amount every five years", [], [], "", "", "CPI-U West Region rounded nearest $100", [], ""⟩], true⟩,
    ⟨⟨x55, "4", some 8⟩, [], true⟩,
    ⟨⟨x55, "4/a", some 9⟩, [⟨.exemption, "certain operators", "exempt from collision reporting requirements", [], [], "", "", "snowmobiles, Class I/III/IV ATVs", [], ""⟩], true⟩,
    ⟨⟨x55, "4/b", some 10⟩, [⟨.exemption, "law enforcement official", "exempt from collision reporting requirements", ["official duty", "lawful intervention or crime"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "4/b/A", some 11⟩, [⟨.definition, "law enforcement official", "person responsible for enforcing criminal laws", [], [], "", "", "specified agencies", [], ""⟩], true⟩,
    ⟨⟨x55, "4/b/A/i", some 12⟩, [], true⟩,
    ⟨⟨x55, "4/b/A/ii", some 13⟩, [], true⟩,
    ⟨⟨x55, "4/b/A/iii", some 14⟩, [], true⟩,
    ⟨⟨x55, "4/b/B", some 15⟩, [⟨.definition, "lawful intervention technique", "method using motor vehicle stopping another", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "5", some 16⟩, [⟨.effect, "reporting requirements", "in addition to ORS 811.720 requirements", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s811_747 : Coverage :=
  ⟨x56, [
    ⟨⟨x56, "", none⟩, [], true⟩,
    ⟨⟨x56, "1", some 0⟩, [⟨.definition, "emergency communications system", "meaning given that term in ORS 403.105", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "2", some 1⟩, [⟨.definition, "law enforcement agency", "agency employing specified police officers", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s811_748 : Coverage :=
  ⟨x57, [
    ⟨⟨x57, "1", some 0⟩, [⟨.duty, "involved driver", "notify police or agency immediately", ["physically capable"], ["subsection (2)"], "immediately by quickest means", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "2", some 1⟩, [⟨.exemption, "involved driver", "exempt from violation", ["serious injury/death", "immediate 911 notice"], [], "immediately by quickest means", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x57, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x57, "3", some 4⟩, [⟨.penalty, "driver failing to report collision", "Class A traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s811_750 : Coverage :=
  ⟨x58, [
    ⟨⟨x58, "1", some 0⟩, [], true⟩,
    ⟨⟨x58, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x58, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x58, "1/c", some 3⟩, [⟨.duty, "vehicle occupant", "notify police or agency immediately", ["reportable collision", "driver physically incapable"], ["subsection (2)"], "immediately by quickest means", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "2", some 4⟩, [⟨.exemption, "vehicle occupant", "exempt from violation", ["serious injury/death", "immediate 911 notice"], [], "immediately by quickest means", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "2/a", some 5⟩, [], true⟩,
    ⟨⟨x58, "2/b", some 6⟩, [], true⟩,
    ⟨⟨x58, "3", some 7⟩, [⟨.penalty, "occupant failing to report collision", "Class A traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s811_800 : Coverage :=
  ⟨x59, [
    ⟨⟨x59, "1", some 0⟩, [], true⟩,
    ⟨⟨x59, "1/a", some 1⟩, [⟨.duty, "person", "equip funeral vehicle with warning light", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x59, "1/b", some 2⟩, [⟨.prohibition, "person", "use warning light except funeral procession", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x59, "2", some 3⟩, [⟨.prohibition, "local authority", "prohibit funeral warning lights during procession", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x59, "3", some 4⟩, [⟨.penalty, "violator of funeral light rules", "Class D traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s811_802 : Coverage :=
  ⟨x60, [
    ⟨⟨x60, "1", some 0⟩, [], true⟩,
    ⟨⟨x60, "1/a", some 1⟩, [⟨.duty, "person in funeral path", "yield right of way to procession", [], ["subsection (2)", "subsection (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x60, "1/b", some 2⟩, [⟨.duty, "person in funeral path", "stop before intersection until procession passes", [], ["subsection (2)", "subsection (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x60, "1/c", some 3⟩, [⟨.duty, "person in funeral path", "obey directions of funeral escort driver", [], ["subsection (2)", "subsection (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x60, "2", some 4⟩, [⟨.exemption, "emergency/police vehicles", "exempt from funeral procession yield duties", [], ["directed by police officer"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x60, "3", some 5⟩, [⟨.effect, "funeral right of way section", "applies only if person knew procession", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x60, "4", some 6⟩, [⟨.penalty, "person failing to yield procession", "Class D traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s811_804 : Coverage :=
  ⟨x61, [
    ⟨⟨x61, "1", some 0⟩, [⟨.permission, "funeral procession vehicles", "enter intersection without stopping", ["lead vehicle lawfully entered", "exercising care"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x61, "2", some 1⟩, [], true⟩,
    ⟨⟨x61, "2/a", some 2⟩, [⟨.duty, "funeral procession vehicles", "yield right of way to emergency vehicle", ["emergency vehicle signaling"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x61, "2/b", some 3⟩, [⟨.duty, "funeral procession vehicles", "yield right of way per police direction", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s811_806 : Coverage :=
  ⟨x62, [
    ⟨⟨x62, "1", some 0⟩, [], true⟩,
    ⟨⟨x62, "1/a", some 1⟩, [⟨.duty, "person driving funeral procession", "not exceed speed limit minus 5mph", [], [], "", "", "speed limit under 50 mph", [], ""⟩], true⟩,
    ⟨⟨x62, "1/b", some 2⟩, [⟨.duty, "person driving funeral procession", "not exceed 45 miles per hour", [], [], "", "", "speed limit over 50 mph", [], ""⟩], true⟩,
    ⟨⟨x62, "2", some 3⟩, [⟨.penalty, "person violating section", "Class D traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s811_808 : Coverage :=
  ⟨x63, [
    ⟨⟨x63, "", none⟩, [⟨.permission, "funeral escort vehicle", "exceed speed limit by 10 mph", ["overtaking to direct next intersection"], [], "", "", "", [], ""⟩,
        ⟨.permission, "funeral escort vehicle", "cross center line of divided roadway", ["overtaking to direct next intersection"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s811_810 : Coverage :=
  ⟨x64, [
    ⟨⟨x64, "1", some 0⟩, [], true⟩,
    ⟨⟨x64, "1/a", some 1⟩, [⟨.prohibition, "driver not in funeral procession", "drive between vehicles in funeral procession", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x64, "1/b", some 2⟩, [⟨.prohibition, "driver not in funeral procession", "join funeral procession to evade rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x64, "2", some 3⟩, [⟨.exemption, "emergency or police vehicle", "section does not apply", ["performing emergency or police duties"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x64, "3", some 4⟩, [⟨.penalty, "violator of section", "Class D traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s811_812 : Coverage :=
  ⟨x65, [
    ⟨⟨x65, "", none⟩, [⟨.right, "person or funeral procession vehicle", "pass free through tollgates, bridges, ferries", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s811_513, c_s811_514, c_s811_515, c_s811_520, c_s811_525, c_s811_526, c_s811_530, c_s811_535, c_s811_540, c_s811_550, c_s811_555, c_s811_560, c_s811_562, c_s811_565, c_s811_570, c_s811_575, c_s811_580, c_s811_585, c_s811_587, c_s811_590, c_s811_595, c_s811_600, c_s811_602, c_s811_603, c_s811_604, c_s811_605, c_s811_606, c_s811_607, c_s811_609, c_s811_611, c_s811_612, c_s811_613, c_s811_615, c_s811_616, c_s811_617, c_s811_620, c_s811_625, c_s811_627, c_s811_628, c_s811_630, c_s811_632, c_s811_635, c_s811_637, c_s811_700, c_s811_705, c_s811_706, c_s811_707, c_s811_710, c_s811_715, c_s811_717, c_s811_720, c_s811_725, c_s811_730, c_s811_735, c_s811_740, c_s811_745, c_s811_747, c_s811_748, c_s811_750, c_s811_800, c_s811_802, c_s811_804, c_s811_806, c_s811_808, c_s811_810, c_s811_812]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s811_513, c_s811_514, c_s811_515, c_s811_520, c_s811_525, c_s811_526, c_s811_530, c_s811_535, c_s811_540, c_s811_550, c_s811_555, c_s811_560, c_s811_562, c_s811_565, c_s811_570, c_s811_575, c_s811_580, c_s811_585, c_s811_587, c_s811_590, c_s811_595, c_s811_600, c_s811_602, c_s811_603, c_s811_604, c_s811_605, c_s811_606, c_s811_607, c_s811_609, c_s811_611, c_s811_612, c_s811_613, c_s811_615, c_s811_616, c_s811_617, c_s811_620].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s811_625, c_s811_627, c_s811_628, c_s811_630, c_s811_632, c_s811_635, c_s811_637, c_s811_700, c_s811_705, c_s811_706, c_s811_707, c_s811_710, c_s811_715, c_s811_717, c_s811_720, c_s811_725, c_s811_730, c_s811_735, c_s811_740, c_s811_745, c_s811_747, c_s811_748, c_s811_750, c_s811_800, c_s811_802, c_s811_804, c_s811_806, c_s811_808, c_s811_810, c_s811_812].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T811.N1
