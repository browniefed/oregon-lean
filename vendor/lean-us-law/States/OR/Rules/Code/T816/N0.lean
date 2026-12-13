import UsLaw.Kernel.Norm
import States.OR.Code.T816.S0

namespace States.OR.Rules.Code.T816.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T816.«s816.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T816.«s816.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T816.«s816.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T816.«s816.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T816.«s816.050»
noncomputable abbrev x5 : Sec := States.OR.Code.T816.«s816.060»
noncomputable abbrev x6 : Sec := States.OR.Code.T816.«s816.070»
noncomputable abbrev x7 : Sec := States.OR.Code.T816.«s816.080»
noncomputable abbrev x8 : Sec := States.OR.Code.T816.«s816.090»
noncomputable abbrev x9 : Sec := States.OR.Code.T816.«s816.100»
noncomputable abbrev x10 : Sec := States.OR.Code.T816.«s816.110»
noncomputable abbrev x11 : Sec := States.OR.Code.T816.«s816.120»
noncomputable abbrev x12 : Sec := States.OR.Code.T816.«s816.130»
noncomputable abbrev x13 : Sec := States.OR.Code.T816.«s816.140»
noncomputable abbrev x14 : Sec := States.OR.Code.T816.«s816.150»
noncomputable abbrev x15 : Sec := States.OR.Code.T816.«s816.160»
noncomputable abbrev x16 : Sec := States.OR.Code.T816.«s816.170»
noncomputable abbrev x17 : Sec := States.OR.Code.T816.«s816.180»
noncomputable abbrev x18 : Sec := States.OR.Code.T816.«s816.190»
noncomputable abbrev x19 : Sec := States.OR.Code.T816.«s816.200»
noncomputable abbrev x20 : Sec := States.OR.Code.T816.«s816.210»
noncomputable abbrev x21 : Sec := States.OR.Code.T816.«s816.220»
noncomputable abbrev x22 : Sec := States.OR.Code.T816.«s816.230»
noncomputable abbrev x23 : Sec := States.OR.Code.T816.«s816.240»
noncomputable abbrev x24 : Sec := States.OR.Code.T816.«s816.250»
noncomputable abbrev x25 : Sec := States.OR.Code.T816.«s816.260»
noncomputable abbrev x26 : Sec := States.OR.Code.T816.«s816.270»
noncomputable abbrev x27 : Sec := States.OR.Code.T816.«s816.280»
noncomputable abbrev x28 : Sec := States.OR.Code.T816.«s816.285»
noncomputable abbrev x29 : Sec := States.OR.Code.T816.«s816.290»
noncomputable abbrev x30 : Sec := States.OR.Code.T816.«s816.300»
noncomputable abbrev x31 : Sec := States.OR.Code.T816.«s816.310»
noncomputable abbrev x32 : Sec := States.OR.Code.T816.«s816.320»
noncomputable abbrev x33 : Sec := States.OR.Code.T816.«s816.330»
noncomputable abbrev x34 : Sec := States.OR.Code.T816.«s816.340»
noncomputable abbrev x35 : Sec := States.OR.Code.T816.«s816.350»
noncomputable abbrev x36 : Sec := States.OR.Code.T816.«s816.360»
noncomputable abbrev x37 : Sec := States.OR.Code.T816.«s816.370»

noncomputable def c_s816_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.duty, "Department of Transportation", "adopt and enforce vehicle lighting standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.power, "Department of Transportation", "adopt standards considering amended federal regulations", ["practicable, objective, meets safety need"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.power, "Department of Transportation", "have lighting device tested by laboratory", ["reason to believe device noncompliant"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.duty, "Department of Transportation", "adopt standards consistent with federal or SAE", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.effect, "adopted department standards", "supersede conflicting vehicle code equipment provisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 5⟩, [⟨.duty, "Department of Transportation", "adopt standards under other vehicle code sections", ["no standards under this section"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 6⟩, [⟨.power, "Department of Transportation", "purchase lighting equipment for laboratory testing", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "enforce penalties if equipment fails testing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8", some 7⟩, [⟨.effect, "prohibitions and penalties", "set forth in ORS 816.030 to 816.300", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s816_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.power, "Department of Transportation", "adopt variance lighting standards for motor carriers", ["FMCSA standard specifications are different"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "conform adopted standards to FMCSA specifications", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s816_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.penalty, "person", "selling noncomplying lighting equipment", ["sells noncomplying vehicle lighting equipment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.penalty, "offense", "Class D traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s816_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.effect, "ORS 816.040 to 816.290", "establish requirements for ORS 816.300", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "noncomplying vehicle lighting", "violates ORS 816.300 and subject to penalty", [], ["ORS 816.310 exemption provides otherwise"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1", some 0⟩, [], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.procedure, "Department of Transportation", "determine visibility distance under normal atmospheric conditions", [], ["different condition expressly stated"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.procedure, "Department of Transportation", "determine visibility distance between sunset and sunrise", [], ["different condition expressly stated"], "", "1,000 feet", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/c", some 3⟩, [⟨.procedure, "Department of Transportation", "determine visibility distance on unlighted highway", [], ["different condition expressly stated"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 4⟩, [⟨.procedure, "Department of Transportation", "determine mounted height from center to ground", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 5⟩, [⟨.effect, "lighting equipment standard", "subject to supersession by department rule", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s816_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], true⟩,
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "vehicle with multiple headlights", "distribute headlights equally on front sides", [], ["motorcycles and mopeds"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.duty, "headlights", "show continuously burning light", [], ["exceptions in paragraphs a and b"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/a", some 2⟩, [⟨.permission, "motorcycles or mopeds", "modulate upper beam high and low", ["permitted under ORS 814.320"], [], "", "200 to 280 pulses per minute", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b", some 3⟩, [⟨.permission, "emergency vehicles", "use federally approved flashing system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 4⟩, [⟨.duty, "headlights", "show white light under FMVSS 108", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 5⟩, [⟨.duty, "headlights", "show light forward", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 6⟩, [⟨.power, "Department of Transportation", "adopt rules establishing minimum headlight standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6", some 7⟩, [⟨.duty, "multiple or auxiliary headlights", "allow driver selection or automatic selection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "7", some 8⟩, [⟨.duty, "headlights", "be aimed in accordance with department rules", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "unsupplemented single beam headlights", "aim so light meets elevation limits", ["vehicle not loaded"], [], "", "25 feet and 75 feet", "", [], ""⟩], true⟩,
    ⟨⟨x4, "8", some 9⟩, [⟨.duty, "unsupplemented single beam headlights", "reveal persons and vehicles at 200 feet", [], [], "", "at least 200 feet", "", [], ""⟩], true⟩,
    ⟨⟨x4, "9", some 10⟩, [⟨.duty, "required headlights", "be mounted adjusted and aimed under standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "10", some 11⟩, [⟨.duty, "required headlights and parts", "comply with standards under ORS 816.010", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "11", some 12⟩, [⟨.permission, "motor vehicle", "use single beam headlights instead of multiple", ["single beam complies with section requirements"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s816_060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.definition, "auxiliary lights", "low beam auxiliary lights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "auxiliary and headlight combination", "allow driver selection or automatic selection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.duty, "auxiliary lights", "be wired under department rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.duty, "auxiliary lights", "be mounted adjusted aimed under department rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 4⟩, [⟨.duty, "auxiliary lights", "be mounted at 54 inches or less", [], [], "", "54 inches or less", "highway use", [], ""⟩,
        ⟨.effect, "auxiliary lights mounted over 54 inches", "subject to limitations under vehicle code", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6", some 5⟩, [⟨.duty, "auxiliary lights and parts", "comply with standards under ORS 816.010", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "7", some 6⟩, [⟨.duty, "auxiliary lights", "show white light forward", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s816_070 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.definition, "passing lights", "high beam auxiliary lights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "passing and headlight combination", "allow driver selection or automatic selection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.duty, "passing lights", "be wired under department rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [⟨.duty, "passing lights", "be aimed under department rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 4⟩, [⟨.duty, "passing lights", "show white light forward", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s816_080 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "taillights", "be mounted on rear of vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.duty, "taillights", "emit red light when lighted", [], ["otherwise provided in section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.duty, "taillights", "emit light plainly visible from 500 feet", [], [], "", "500 feet", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 3⟩, [⟨.permission, "taillights", "include registration plate lights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 4⟩, [⟨.duty, "taillights", "light whenever headlights or auxiliary lights lighted", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6", some 5⟩, [⟨.duty, "required taillights", "be mounted adjusted and aimed under standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "7", some 6⟩, [⟨.duty, "required taillights and parts", "comply with standards under ORS 816.010", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "8", some 7⟩, [⟨.permission, "pre-1959 motor vehicle taillight", "contain blue or purple insert", [], [], "", "not more than 1 inch diameter", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s816_090 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], true⟩,
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "registration plate light", "illuminate rear registration plate of vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.permission, "registration plate light", "be separate light or part of taillight", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.duty, "registration plate light", "show white light", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 3⟩, [⟨.duty, "registration plate light", "render rear plate legible from 50 feet", [], [], "", "50 feet", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 4⟩, [⟨.duty, "registration plate light", "light whenever headlights or auxiliary lights lighted", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s816_100 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [], true⟩,
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "vehicle", "place brake lights on rear", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "vehicle", "place brake light on each rear side", ["more than one light required"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.duty, "vehicle", "construct and locate brake lights to signal stopping", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.duty, "brake lights", "emit red light", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "taillight assembly", "contain insert under ORS 816.080", ["pre-1959 vehicle", "combined with taillight"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 3⟩, [⟨.duty, "brake lights", "emit steady burning light", [], ["subsection (11)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5", some 4⟩, [⟨.duty, "brake lights", "be visible from 500 feet rearward", [], [], "", "", "normal daylight", [], ""⟩], true⟩,
    ⟨⟨x9, "6", some 5⟩, [⟨.duty, "brake lights required under 816.320/816.330", "mount to reduce mud or dust hazard", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "7", some 6⟩, [⟨.prohibition, "brake lights", "project glaring or dazzling light", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "8", some 7⟩, [⟨.permission, "brake lights", "be incorporated with taillight", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "9", some 8⟩, [⟨.duty, "brake lights", "activate upon applying service brake", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "10", some 9⟩, [⟨.duty, "brake lights and parts", "comply with DOT standards under 816.010", ["required under 816.320 and 816.330"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "11", some 10⟩, [⟨.permission, "brake lights for motorcycles", "flash intermittently", [], ["overrides rear turn signal function"], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s816_110 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.permission, "back-up lights", "be constructed separately or in combination", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s816_120 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [], true⟩,
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "turn signals", "signal intention to turn right or left", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [], true⟩,
    ⟨⟨x11, "2/a", some 2⟩, [⟨.duty, "front turn signal lights", "show light to vehicle front", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/b", some 3⟩, [⟨.duty, "rear turn signal lights", "show light to vehicle rear", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 4⟩, [], true⟩,
    ⟨⟨x11, "3/a", some 5⟩, [⟨.permission, "front turn signal lights", "be white or amber", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/b", some 6⟩, [⟨.permission, "rear turn signal lights", "be red, amber or yellow", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "taillight assembly", "contain insert under ORS 816.080", ["red light", "pre-1959", "combined with taillight"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 7⟩, [⟨.duty, "turn signals", "be understandable in sunlight and at 500ft", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 8⟩, [⟨.duty, "turn signals required under 816.320/816.330", "mount, adjust and aim per DOT standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6", some 9⟩, [⟨.duty, "required turn signals and parts", "comply with DOT standards under 816.010", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s816_130 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [], true⟩,
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "parking lights", "be on roadway side of parked vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.duty, "parking lights", "exhibit white/amber forward, red rearward", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.duty, "parking lights", "be visible from 500 feet front/rear", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s816_140 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.duty, "cowl or fender lights", "emit amber or white light without glare", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s816_150 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [], true⟩,
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "high beam indicator", "light only when uppermost headlight beams used", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.duty, "high beam indicator", "be readily visible to driver", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.prohibition, "high beam indicator", "glare to driver", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s816_160 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [], true⟩,
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "rear mounted lighting system", "have green, yellow and red light", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [], true⟩,
    ⟨⟨x15, "2/a", some 2⟩, [⟨.duty, "rear mounted lighting system", "actuate green light when accelerator depressed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/b", some 3⟩, [⟨.duty, "rear mounted lighting system", "actuate yellow light when idling or unpowered", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/c", some 4⟩, [⟨.duty, "rear mounted lighting system", "actuate red light when vehicle is braked", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 5⟩, [⟨.permission, "rear mounted lighting system", "illuminate red and green lights simultaneously", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "rear mounted lighting system", "illuminate one light, or yellow/green when unbraked", [], ["red and green illuminated simultaneously"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 6⟩, [⟨.duty, "rear mounted lighting system", "distinguishable from 500 feet during daylight", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5", some 7⟩, [⟨.prohibition, "rear mounted lighting system", "project glaring or dazzling light", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s816_170 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [], true⟩,
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "spotlights", "mount, adjust, aim per DOT standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.duty, "spotlights and altering parts", "comply with DOT standards under ORS 816.010", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s816_180 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [], true⟩,
    ⟨⟨x17, "1", some 0⟩, [], true⟩,
    ⟨⟨x17, "1/a", some 1⟩, [⟨.duty, "rear and rearward side reflectors", "be red", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b", some 2⟩, [⟨.duty, "forward and intermediate side reflectors", "be amber", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 3⟩, [], true⟩,
    ⟨⟨x17, "2/a", some 4⟩, [⟨.duty, "rear reflectors", "be mounted on vehicle rear", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "rear reflectors", "mount at least one per rear side", ["multiple required under 816.320/816.330"], [], "", "", "", [], ""⟩,
        ⟨.permission, "pole trailers", "mount rear reflectors on bolster or load", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/b", some 5⟩, [⟨.duty, "forward side reflectors", "mount on vehicle side near front", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/c", some 6⟩, [⟨.duty, "intermediate side reflectors", "mount on side near midpoint", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/d", some 7⟩, [⟨.duty, "rearward side reflectors", "mount on vehicle side near rear", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 8⟩, [⟨.duty, "reflectors", "mount between 15 and 60 inches height", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 9⟩, [⟨.duty, "reflectors", "be visible at night within 500-50ft", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5", some 10⟩, [⟨.duty, "reflectors", "reflect required color to sides or rear", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6", some 11⟩, [⟨.duty, "reflectors required under 816.320/816.330", "mount to reduce mud or dust hazard", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "7", some 12⟩, [⟨.duty, "reflectors required under 816.320/816.330", "mount, adjust, aim per DOT standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "8", some 13⟩, [⟨.duty, "required reflectors and altering parts", "comply with DOT standards under ORS 816.010", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "9", some 14⟩, [⟨.permission, "rear reflectors", "be separate or incorporated with taillights", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s816_190 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [], true⟩,
    ⟨⟨x18, "1", some 0⟩, [], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [⟨.duty, "forward side marker lights", "mount on side at or near front", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [⟨.duty, "intermediate side marker lights", "mount on side near midpoint", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/c", some 3⟩, [⟨.duty, "rearward side marker lights", "mount on side at or near rear", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 4⟩, [], true⟩,
    ⟨⟨x18, "2/a", some 5⟩, [⟨.duty, "rearward side marker lights", "be red", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/b", some 6⟩, [⟨.duty, "forward and intermediate marker lights", "be amber", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 7⟩, [⟨.permission, "side marker lights", "be mounted with clearance lights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 8⟩, [⟨.duty, "marker lights required under 816.320/816.330", "mount to reduce mud or dust hazard", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5", some 9⟩, [⟨.duty, "marker lights", "be visible from 500 feet directly", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s816_200 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [], true⟩,
    ⟨⟨x19, "1", some 0⟩, [], true⟩,
    ⟨⟨x19, "1/a", some 1⟩, [⟨.duty, "front clearance lights", "be placed on front of vehicle", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "front clearance lights", "place at least one each front side", ["multiple front clearance lights required"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b", some 2⟩, [⟨.duty, "rear clearance lights", "be placed on rear of vehicle", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "rear clearance lights", "place at least one each rear side", ["multiple rear clearance lights required"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 3⟩, [], true⟩,
    ⟨⟨x19, "2/a", some 4⟩, [⟨.duty, "front clearance lights", "be amber", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/b", some 5⟩, [⟨.duty, "rear clearance lights", "be red", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 6⟩, [⟨.duty, "clearance lights", "mount near top indicating extreme vehicle width", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 7⟩, [⟨.permission, "clearance lights", "mount in combination with side markers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "5", some 8⟩, [⟨.duty, "clearance lights required under 816.320/816.330", "mount to reduce mud or dust hazard", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6", some 9⟩, [⟨.duty, "clearance lights", "be visible from 500 feet directly", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s816_210 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [], true⟩,
    ⟨⟨x20, "1", some 0⟩, [⟨.definition, "identification light", "group of three lights spaced 6-12 inches", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [], true⟩,
    ⟨⟨x20, "2/a", some 2⟩, [⟨.duty, "front identification lights", "be placed on vehicle front", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/b", some 3⟩, [⟨.duty, "rear identification lights", "be placed on vehicle rear", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 4⟩, [⟨.duty, "identification lights", "mount as close as practicable to top", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 5⟩, [⟨.duty, "identification lights", "mount as close to vertical centerline", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5", some 6⟩, [⟨.duty, "front identification lights", "be amber", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "rear identification lights", "be red", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "6", some 7⟩, [⟨.duty, "identification lights required under 816.320/816.330", "mount to reduce mud or dust hazard", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "7", some 8⟩, [⟨.duty, "identification lights", "be visible from 500 feet directly", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s816_220 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [], true⟩,
    ⟨⟨x21, "1", some 0⟩, [⟨.duty, "exempt-vehicle safety lighting equipment", "consist of at least two lights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [], true⟩,
    ⟨⟨x21, "2/a", some 2⟩, [⟨.duty, "exempt-vehicle safety lighting equipment", "exhibit white light to front", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/b", some 3⟩, [⟨.duty, "exempt-vehicle safety lighting equipment", "exhibit red light to rear", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 4⟩, [⟨.duty, "exempt-vehicle safety lighting equipment", "exhibit at least one light front/rear", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 5⟩, [⟨.duty, "exempt-vehicle safety lighting equipment", "be visible from 500 feet", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s816_230 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [], true⟩,
    ⟨⟨x22, "1", some 0⟩, [⟨.duty, "fog lights", "mount, aim, adjust per DOT standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.duty, "fog lights and altering parts", "comply with DOT standards under ORS 816.010", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [⟨.duty, "forward mounted fog lights", "show white, amber or yellow light", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 3⟩, [⟨.duty, "rear mounted fog lights", "show red light", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s816_240 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [], true⟩,
    ⟨⟨x23, "1", some 0⟩, [⟨.duty, "vehicle", "mount at least two hazard lights front/rear", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.duty, "hazard lights", "mount at same level front and rear", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 2⟩, [⟨.duty, "hazard lights", "be spaced laterally as widely as practicable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 3⟩, [⟨.duty, "hazard lights", "flash simultaneously with each other", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5", some 4⟩, [⟨.permission, "front hazard lights", "be white or amber lights", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "rear hazard lights", "be amber or red lights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "6", some 5⟩, [⟨.duty, "hazard lights", "be visible from at least 500 feet", [], [], "", "", "night, normal atmospheric conditions", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s816_250 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [], true⟩,
    ⟨⟨x24, "1", some 0⟩, [⟨.permission, "police lights", "be blue, red, yellow, amber, white", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.permission, "police lights", "be revolving or stationary-type flashing lights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [⟨.duty, "police lights", "be visible from at least 1,000 feet", [], [], "", "", "night, normal atmospheric conditions", [], ""⟩], true⟩,
    ⟨⟨x24, "4", some 3⟩, [⟨.permission, "police lights", "include one or more lights", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s816_260 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [], true⟩,
    ⟨⟨x25, "1", some 0⟩, [⟨.duty, "bus safety lights", "include two lights per color front/rear", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.duty, "bus safety lights", "include red and amber lights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 2⟩, [⟨.duty, "each bus safety light", "alternately flash with same-color same-end lights", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s816_270 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [], true⟩,
    ⟨⟨x26, "1/a", some 1⟩, [⟨.duty, "mail delivery lights", "include two lights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/b", some 2⟩, [⟨.duty, "mail delivery lights", "flash simultaneously", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/c", some 3⟩, [⟨.permission, "mail delivery lights", "flash continuously or actuate by service brake", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/d", some 4⟩, [⟨.duty, "mail delivery lights", "have 12+ square inches illuminated surface", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/e", some 5⟩, [⟨.duty, "mail delivery lights", "be double face or two-way type", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/f", some 6⟩, [⟨.duty, "mail delivery lights", "project amber to front and red rearward", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/g", some 7⟩, [⟨.duty, "mail delivery lights", "be visible from 100+ feet front/rear", [], [], "", "", "normal sunlight", [], ""⟩], true⟩,
    ⟨⟨x26, "1/h", some 8⟩, [⟨.duty, "mail delivery lights", "mount at highest top spaced laterally", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/i", some 9⟩, [⟨.duty, "vehicle", "mount 22x7 U.S. Mail sign between lights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/j", some 10⟩, [⟨.duty, "vehicle", "install sign and lights to lower/extinguish", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/k", some 11⟩, [⟨.duty, "mail delivery equipment", "meet standards adopted by DOT", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 12⟩, [⟨.permission, "mail carrier", "use magnetically attached strobe mail delivery lights", [], ["visibility requirements of (1)(g) and (h)"], "", "", "", [], ""⟩,
        ⟨.duty, "mail delivery strobe lights", "be amber", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s816_280 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [], true⟩,
    ⟨⟨x27, "1", some 0⟩, [], true⟩,
    ⟨⟨x27, "1/a", some 1⟩, [⟨.duty, "public, pilot, commercial warning lights", "be amber", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/b", some 2⟩, [⟨.permission, "tow vehicle warning lights", "be amber or red", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/c", some 3⟩, [⟨.duty, "weighmaster and motor carrier lights", "be red", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/d", some 4⟩, [⟨.permission, "hazardous materials warning lights", "be red or amber", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/e", some 5⟩, [⟨.permission, "medical examiner warning lights", "be red", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 6⟩, [⟨.duty, "warning lights", "provide intermittent revolving or flashing light", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 7⟩, [⟨.duty, "warning lights", "be visible from at least 500 feet", [], [], "", "", "night, normal atmospheric conditions", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s816_285 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [], true⟩,
    ⟨⟨x28, "1", some 0⟩, [⟨.permission, "fire department vehicle warning lights", "be red or red and white", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.permission, "fire department vehicles", "use approved headlight flashing system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 2⟩, [⟨.permission, "fire department vehicles", "have forward facing flashing white light", [], [], "", "", "operating traffic signal preemption device", [], ""⟩], true⟩,
    ⟨⟨x28, "4", some 3⟩, [⟨.permission, "fire department vehicles", "show flashing or revolving green light", [], [], "", "", "operating as emergency command post", [], ""⟩], true⟩,
    ⟨⟨x28, "5", some 4⟩, [⟨.permission, "fire emergency response vehicle lights", "be any color allowed under ORS 816.250", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s816_290 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [], true⟩,
    ⟨⟨x29, "1", some 0⟩, [⟨.duty, "end load lights", "be red in color", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.duty, "end load lights", "be lighted light or lantern", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 2⟩, [⟨.duty, "end load lights", "be placed at extreme rear of load", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 3⟩, [⟨.duty, "end load lights", "be visible from at least 500 feet", [], [], "", "", "sides and rear of vehicle", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s816_300 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [], true⟩,
    ⟨⟨x30, "1/a", some 1⟩, [⟨.prohibition, "person", "drive vehicle with nonstandard lighting equipment", [], [], "", "", "on any highway", [], ""⟩], true⟩,
    ⟨⟨x30, "1/b", some 2⟩, [⟨.prohibition, "owner", "cause or permit nonstandard lighted vehicle driving", [], [], "", "", "on any highway", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 3⟩, [⟨.effect, "ORS 816.300", "subject to exemptions under ORS 816.310", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 4⟩, [⟨.penalty, "operation with nonstandard lighting equipment", "Class C traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s816_310 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [], true⟩,
    ⟨⟨x31, "1", some 0⟩, [⟨.effect, "ORS 816.040 to 816.300", "does not prohibit consistent additional parts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.effect, "special interest vehicle lighting", "deemed compliant with ORS 816.040 to 816.300", ["safe original equipment or equivalent"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 2⟩, [], true⟩,
    ⟨⟨x31, "3/a", some 3⟩, [⟨.exemption, "road machinery", "ORS 816.040 to 816.300", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3/b", some 4⟩, [⟨.exemption, "road rollers", "ORS 816.040 to 816.300", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3/c", some 5⟩, [⟨.exemption, "farm tractors", "ORS 816.040 to 816.300", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3/d", some 6⟩, [⟨.exemption, "collector antique vehicles", "ORS 816.040 to 816.300", [], ["used primarily for transporting persons/property"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3/e", some 7⟩, [⟨.exemption, "permitted motorized wheelchairs", "ORS 816.040 to 816.300", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "4", some 8⟩, [⟨.duty, "combination of vehicles", "rearmost vehicle lighting visible per distances", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "5", some 9⟩, [⟨.duty, "lighting on bicycles", "meet requirements under ORS 815.280", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "6", some 10⟩, [⟨.effect, "emergency vehicle lighting requirements", "governed by ORS 820.350", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "7", some 11⟩, [⟨.duty, "assistive mobility device lighting", "meet requirements in ORS 815.284", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s816_320 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.effect, "noncompliant vehicle", "violates ORS 816.330", [], ["exemption under ORS 816.340"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1", some 0⟩, [], true⟩,
    ⟨⟨x32, "1/a", some 1⟩, [⟨.duty, "motor vehicle", "equipped with required headlights", [], [], "", "at least 2; mopeds/motorcycles 1", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/b", some 2⟩, [⟨.duty, "motor vehicle", "equipped with required taillights", [], [], "", "2 taillights; motorcycles 1", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/c", some 3⟩, [⟨.duty, "motor vehicle", "equipped with registration plate light", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/d", some 4⟩, [⟨.duty, "motor vehicle", "equipped with required brake lights", [], [], "", "at least 2; mopeds/motorcycles 1", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/e", some 5⟩, [⟨.duty, "motor vehicle", "equipped with turn signal lights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/f", some 6⟩, [⟨.duty, "motor vehicle", "equipped with rear reflectors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 7⟩, [], true⟩,
    ⟨⟨x32, "2/a", some 8⟩, [⟨.duty, "trailers", "equipped with two taillights", [], [], "", "2 taillights", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2/b", some 9⟩, [⟨.duty, "trailers", "equipped with registration plate lights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2/c", some 10⟩, [⟨.duty, "trailers", "equipped with two brake lights", [], [], "", "2 brake lights", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2/d", some 11⟩, [⟨.duty, "trailers", "equipped with turn signal lights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2/e", some 12⟩, [⟨.duty, "trailers", "equipped with two rear reflectors", [], [], "", "2 rear reflectors", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3", some 13⟩, [⟨.duty, "specified motor vehicle", "equipped with side reflectors and markers", [], [], "", "", "each side of vehicle", [], ""⟩], true⟩,
    ⟨⟨x32, "3/a", some 14⟩, [], true⟩,
    ⟨⟨x32, "3/b", some 15⟩, [], true⟩,
    ⟨⟨x32, "3/c", some 16⟩, [], true⟩,
    ⟨⟨x32, "3/d", some 17⟩, [], true⟩,
    ⟨⟨x32, "3/e", some 18⟩, [], true⟩,
    ⟨⟨x32, "3/f", some 19⟩, [], true⟩,
    ⟨⟨x32, "4", some 20⟩, [⟨.duty, "wide motor truck, bus, trailer", "equipped with clearance and identification lights", ["over 8,000 lbs, 80+ in, <30 ft"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "4/a", some 21⟩, [⟨.duty, "wide motor truck, bus, trailer", "equipped with four clearance lights", [], [], "", "2 front and 2 rear", "", [], ""⟩], true⟩,
    ⟨⟨x32, "4/b", some 22⟩, [⟨.duty, "wide motor truck, bus, trailer", "equipped with identification lights", [], [], "", "", "front and rear", [], ""⟩], true⟩,
    ⟨⟨x32, "5", some 23⟩, [⟨.duty, "long motor truck, bus, trailer", "equipped with lights and reflectors", ["over 8,000 lbs, >30 ft"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "5/a", some 24⟩, [⟨.duty, "long motor truck, bus, trailer", "equipped with four clearance lights", [], [], "", "2 front and 2 rear", "", [], ""⟩], true⟩,
    ⟨⟨x32, "5/b", some 25⟩, [⟨.duty, "long motor truck, bus, trailer", "equipped with identification lights", [], [], "", "", "front and rear", [], ""⟩], true⟩,
    ⟨⟨x32, "5/c", some 26⟩, [⟨.duty, "long motor truck, bus, trailer", "equipped with intermediate markers and reflectors", [], [], "", "", "each side of vehicle", [], ""⟩], true⟩,
    ⟨⟨x32, "6", some 27⟩, [⟨.duty, "motor vehicle with multiple-beam lighting", "equipped with high beam indicator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "7", some 28⟩, [⟨.duty, "tow vehicles", "equipped with tow vehicle warning lights", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28]⟩

noncomputable def c_s816_330 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [], true⟩,
    ⟨⟨x33, "1/a", some 1⟩, [⟨.prohibition, "person", "drive vehicle lacking required lighting equipment", [], [], "", "", "highway", [], ""⟩], true⟩,
    ⟨⟨x33, "1/b", some 2⟩, [⟨.prohibition, "owner", "permit driving vehicle lacking lighting equipment", [], [], "", "", "highway", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 3⟩, [⟨.effect, "this section", "subject to exemptions under ORS 816.340", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 4⟩, [⟨.penalty, "offender", "Class C traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s816_340 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [⟨.purpose, "this section", "establishes exemptions from lighting requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1", some 0⟩, [⟨.effect, "ORS 816.320 and 816.330", "do not prohibit consistent additional parts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [⟨.effect, "registered vehicles of special interest", "deemed compliant with lighting requirements", ["condition in 2/a or 2/b"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/a", some 2⟩, [⟨.effect, "registered vehicles of special interest", "equipped with original or equivalent equipment", ["maintained in safe operating condition"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/b", some 3⟩, [⟨.effect, "registered vehicles of special interest", "street rods conforming to ORS 815.107", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 4⟩, [], true⟩,
    ⟨⟨x34, "3/a", some 5⟩, [⟨.exemption, "road machinery", "ORS 816.320 and 816.330", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3/b", some 6⟩, [⟨.exemption, "road rollers", "ORS 816.320 and 816.330", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3/c", some 7⟩, [⟨.exemption, "farm tractors, implements, trailers", "ORS 816.320 and 816.330", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3/d", some 8⟩, [⟨.exemption, "antique collector vehicles", "ORS 816.320 and 816.330", [], ["used primarily for transportation"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "4", some 9⟩, [⟨.exemption, "motorcycles manufactured before 1973", "turn signals not required", [], ["limited visibility conditions"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "5", some 10⟩, [⟨.exemption, "truck tractors", "rear reflectors not required", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "6", some 11⟩, [⟨.exemption, "pole trailers", "side and clearance lights not required", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "7", some 12⟩, [⟨.exemption, "motor vehicles registered by 1940", "high-beam indicator not required", [], [], "registered on or before 1940-01-01", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "8", some 13⟩, [⟨.duty, "bicycles", "equipped as required under ORS 815.280", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "9", some 14⟩, [⟨.other, "warning lights on ambulances", "provided under ORS 820.350 and 820.360", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "10", some 15⟩, [⟨.duty, "electric personal assistive mobility devices", "equipped as required under ORS 815.284", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s816_350 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [⟨.effect, "noncompliant vehicle", "violates ORS 816.360", [], ["allowed or ORS 816.370 exemption"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/a", some 1⟩, [⟨.prohibition, "motorcycle", "equipped with over three headlights", [], [], "", "max 3", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/b", some 2⟩, [⟨.prohibition, "moped", "equipped with over two headlights", [], [], "", "max 2", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 3⟩, [⟨.prohibition, "vehicle", "rear lighting displaying other than red", [], ["blue/purple inserts or 2/a-2/d"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/a", some 4⟩, [⟨.exemption, "turn signal lights", "rear color restriction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/b", some 5⟩, [⟨.exemption, "rear mounted lighting systems", "rear color restriction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/c", some 6⟩, [⟨.exemption, "registration plate lights", "rear color restriction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/d", some 7⟩, [⟨.exemption, "back-up lights", "rear color restriction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 8⟩, [⟨.prohibition, "vehicle", "equipped with public vehicle warning lights", [], ["vehicles listed in 3/a and 3/b"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3/a", some 9⟩, [⟨.permission, "government highway maintenance vehicle", "equipped with public vehicle warning lights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3/b", some 10⟩, [⟨.permission, "public utility maintenance vehicle", "equipped with public vehicle warning lights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "4", some 11⟩, [⟨.permission, "police officer vehicle", "equipped with police lights", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "vehicle not used by police", "equipped with blue lights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5", some 12⟩, [⟨.prohibition, "vehicle", "equipped with weighmaster warning lights", [], ["weighmaster or motor carrier officer"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "6", some 13⟩, [⟨.prohibition, "vehicle", "equipped with tow vehicle warning lights", [], ["tow vehicles"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "7", some 14⟩, [⟨.prohibition, "vehicle", "equipped with pilot vehicle warning light", [], ["escort vehicle for oversize load"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "8", some 15⟩, [⟨.prohibition, "vehicle", "equipped with bus safety lights", [], ["vehicles listed in 8/a to 8/c"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "8/a", some 16⟩, [⟨.permission, "school buses", "equipped with bus safety lights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "8/b", some 17⟩, [⟨.permission, "worker transport buses", "equipped with bus safety lights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "8/c", some 18⟩, [⟨.permission, "permitted vehicles under ORS 818.260", "equipped with bus safety lights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "9", some 19⟩, [⟨.prohibition, "vehicle", "equipped with mail delivery lights", [], ["transporting United States Mail"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "10", some 20⟩, [⟨.prohibition, "vehicle", "use fire company warning lights", [], ["vehicles listed in 10/a to 10/c"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "10/a", some 21⟩, [⟨.permission, "emergency vehicle", "use fire company warning lights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "10/b", some 22⟩, [⟨.permission, "vehicle permitted under ORS 818.250", "use fire company warning lights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "10/c", some 23⟩, [⟨.permission, "funeral lead and escort vehicles", "use fire company warning lights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "11", some 24⟩, [⟨.prohibition, "vehicle or equipment", "display forward-facing red light", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "12", some 25⟩, [⟨.prohibition, "motor vehicle", "flashing lights on street or highway", [], ["turn signals, hazard, headlight flashers"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "13", some 26⟩, [⟨.prohibition, "motor vehicle", "equipped with multiple spotlights", [], ["emergency vehicle"], "", "max 1 spotlight", "", [], ""⟩], true⟩,
    ⟨⟨x35, "14", some 27⟩, [⟨.prohibition, "motor vehicle", "equipped with over two cowl/fender lights", [], [], "", "max 2 lights", "", [], ""⟩], true⟩,
    ⟨⟨x35, "15", some 28⟩, [⟨.permission, "vehicle at hazardous materials release", "equipped with warning lights under ORS 816.280(1)(d)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "16", some 29⟩, [⟨.permission, "medical examiner vehicle", "equipped with warning lights under ORS 816.280(1)(e)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "17", some 30⟩, [⟨.permission, "vehicle", "equipped with light covers", ["removed when lights required"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "17/a", some 31⟩, [], true⟩,
    ⟨⟨x35, "17/b", some 32⟩, [], true⟩,
    ⟨⟨x35, "17/c", some 33⟩, [], true⟩,
    ⟨⟨x35, "17/d", some 34⟩, [], true⟩,
    ⟨⟨x35, "17/e", some 35⟩, [], true⟩,
    ⟨⟨x35, "18", some 36⟩, [⟨.permission, "commercial vehicle", "equipped with commercial vehicle warning lights", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36]⟩

noncomputable def c_s816_360 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [], true⟩,
    ⟨⟨x36, "1/a", some 1⟩, [⟨.prohibition, "person", "drive vehicle with disallowed lighting equipment", [], [], "", "", "highway", [], ""⟩], true⟩,
    ⟨⟨x36, "1/b", some 2⟩, [⟨.prohibition, "owner", "permit driving vehicle with disallowed lighting", [], [], "", "", "highway", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 3⟩, [⟨.effect, "this section", "subject to exemptions under ORS 816.370", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3", some 4⟩, [⟨.penalty, "offender", "Class C traffic violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s816_370 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [⟨.purpose, "this section", "establishes exemptions from lighting prohibitions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1", some 0⟩, [⟨.effect, "ORS 816.350 and 816.360", "do not prohibit consistent additional parts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 1⟩, [⟨.effect, "registered vehicles of special interest", "deemed compliant with lighting prohibitions", ["original/equivalent maintained safe"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3", some 2⟩, [], true⟩,
    ⟨⟨x37, "3/a", some 3⟩, [⟨.exemption, "road machinery", "equipment prohibitions under ORS 816.350/816.360", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3/b", some 4⟩, [⟨.exemption, "road rollers", "equipment prohibitions under ORS 816.350/816.360", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3/c", some 5⟩, [⟨.exemption, "farm tractors", "equipment prohibitions under ORS 816.350/816.360", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3/d", some 6⟩, [⟨.exemption, "antique collector vehicles", "equipment prohibitions under ORS 816.350/816.360", [], ["used primarily for transportation"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "4", some 7⟩, [⟨.other, "ambulances and emergency vehicles", "subject to ORS 820.350 and 820.360", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def all : List Coverage := [c_s816_010, c_s816_020, c_s816_030, c_s816_040, c_s816_050, c_s816_060, c_s816_070, c_s816_080, c_s816_090, c_s816_100, c_s816_110, c_s816_120, c_s816_130, c_s816_140, c_s816_150, c_s816_160, c_s816_170, c_s816_180, c_s816_190, c_s816_200, c_s816_210, c_s816_220, c_s816_230, c_s816_240, c_s816_250, c_s816_260, c_s816_270, c_s816_280, c_s816_285, c_s816_290, c_s816_300, c_s816_310, c_s816_320, c_s816_330, c_s816_340, c_s816_350, c_s816_360, c_s816_370]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s816_010, c_s816_020, c_s816_030, c_s816_040, c_s816_050, c_s816_060, c_s816_070, c_s816_080, c_s816_090, c_s816_100, c_s816_110, c_s816_120, c_s816_130, c_s816_140, c_s816_150, c_s816_160, c_s816_170, c_s816_180, c_s816_190, c_s816_200, c_s816_210, c_s816_220, c_s816_230, c_s816_240, c_s816_250, c_s816_260, c_s816_270, c_s816_280, c_s816_285, c_s816_290, c_s816_300, c_s816_310, c_s816_320, c_s816_330, c_s816_340, c_s816_350].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s816_360, c_s816_370].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T816.N0
