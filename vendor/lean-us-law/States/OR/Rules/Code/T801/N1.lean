import UsLaw.Kernel.Norm
import States.OR.Code.T801.S0

namespace States.OR.Rules.Code.T801.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T801.«s801.450»
noncomputable abbrev x1 : Sec := States.OR.Code.T801.«s801.451»
noncomputable abbrev x2 : Sec := States.OR.Code.T801.«s801.454»
noncomputable abbrev x3 : Sec := States.OR.Code.T801.«s801.455»
noncomputable abbrev x4 : Sec := States.OR.Code.T801.«s801.460»
noncomputable abbrev x5 : Sec := States.OR.Code.T801.«s801.462»
noncomputable abbrev x6 : Sec := States.OR.Code.T801.«s801.465»
noncomputable abbrev x7 : Sec := States.OR.Code.T801.«s801.470»
noncomputable abbrev x8 : Sec := States.OR.Code.T801.«s801.475»
noncomputable abbrev x9 : Sec := States.OR.Code.T801.«s801.480»
noncomputable abbrev x10 : Sec := States.OR.Code.T801.«s801.485»
noncomputable abbrev x11 : Sec := States.OR.Code.T801.«s801.490»
noncomputable abbrev x12 : Sec := States.OR.Code.T801.«s801.495»
noncomputable abbrev x13 : Sec := States.OR.Code.T801.«s801.500»
noncomputable abbrev x14 : Sec := States.OR.Code.T801.«s801.505»
noncomputable abbrev x15 : Sec := States.OR.Code.T801.«s801.507»
noncomputable abbrev x16 : Sec := States.OR.Code.T801.«s801.510»
noncomputable abbrev x17 : Sec := States.OR.Code.T801.«s801.513»
noncomputable abbrev x18 : Sec := States.OR.Code.T801.«s801.515»
noncomputable abbrev x19 : Sec := States.OR.Code.T801.«s801.520»
noncomputable abbrev x20 : Sec := States.OR.Code.T801.«s801.522»
noncomputable abbrev x21 : Sec := States.OR.Code.T801.«s801.524»
noncomputable abbrev x22 : Sec := States.OR.Code.T801.«s801.525»
noncomputable abbrev x23 : Sec := States.OR.Code.T801.«s801.526»
noncomputable abbrev x24 : Sec := States.OR.Code.T801.«s801.527»
noncomputable abbrev x25 : Sec := States.OR.Code.T801.«s801.529»
noncomputable abbrev x26 : Sec := States.OR.Code.T801.«s801.530»
noncomputable abbrev x27 : Sec := States.OR.Code.T801.«s801.540»
noncomputable abbrev x28 : Sec := States.OR.Code.T801.«s801.545»
noncomputable abbrev x29 : Sec := States.OR.Code.T801.«s801.555»
noncomputable abbrev x30 : Sec := States.OR.Code.T801.«s801.557»
noncomputable abbrev x31 : Sec := States.OR.Code.T801.«s801.560»
noncomputable abbrev x32 : Sec := States.OR.Code.T801.«s801.562»
noncomputable abbrev x33 : Sec := States.OR.Code.T801.«s801.565»
noncomputable abbrev x34 : Sec := States.OR.Code.T801.«s801.575»
noncomputable abbrev x35 : Sec := States.OR.Code.T801.«s801.580»
noncomputable abbrev x36 : Sec := States.OR.Code.T801.«s801.585»
noncomputable abbrev x37 : Sec := States.OR.Code.T801.«s801.590»
noncomputable abbrev x38 : Sec := States.OR.Code.T801.«s801.592»
noncomputable abbrev x39 : Sec := States.OR.Code.T801.«s801.595»
noncomputable abbrev x40 : Sec := States.OR.Code.T801.«s801.600»
noncomputable abbrev x41 : Sec := States.OR.Code.T801.«s801.605»
noncomputable abbrev x42 : Sec := States.OR.Code.T801.«s801.608»
noncomputable abbrev x43 : Sec := States.OR.Code.T801.«s801.610»

noncomputable def c_s801_450 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.definition, "roadway", "portion of highway for vehicular travel excluding shoulder", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "term roadway", "refers separately to each roadway in highway", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s801_451 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.definition, "roundabout", "intersection with circulatory roadway channelized approaches yield control", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "roundabout", "encompasses area bounded by outermost curb or pavement", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s801_454 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.definition, "salvage title certificate", "document issued under ORS 803.140 for ownership", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "salvage title certificate", "not a certificate of title under vehicle code", [], ["context clearly requires otherwise"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s801_455 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.definition, "school activity vehicle", "non-school bus used to transport students", [], ["described by subsections 1 through 4"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1", some 0⟩, [], true⟩,
    ⟨⟨x3, "2", some 1⟩, [], true⟩,
    ⟨⟨x3, "3", some 2⟩, [], true⟩,
    ⟨⟨x3, "4", some 3⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s801_460 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], true⟩,
    ⟨⟨x4, "1", some 0⟩, [⟨.definition, "school bus", "motor vehicle marked school bus", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.definition, "school bus", "motor vehicle transporting students to school or activities", [], ["described by paragraphs 2a through 2d"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x4, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x4, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x4, "2/d", some 5⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s801_462 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [⟨.definition, "school zone", "highway segment adjacent to school grounds marked properly", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [⟨.definition, "school zone", "marked crosswalk not adjacent to school grounds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 3⟩, [⟨.permission, "road authority", "include words or symbols giving school zone notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 4⟩, [⟨.definition, "school", "qualifying K-12 institution or early childhood program", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s801_465 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.definition, "security interest", "interest in vehicle securing payment or performance", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s801_470 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.definition, "self-supporting trailer", "non-pole trailer with no weight resting on towing vehicle", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "self-supporting trailer", "does not prohibit classification based on use", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s801_475 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.definition, "semitrailer", "trailer with weight resting on another vehicle via fifth wheel", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "semitrailer", "does not prohibit classification based on use", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s801_480 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.definition, "shoulder", "highway portion contiguous to roadway for stops emergencies pedestrians", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s801_485 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [], true⟩,
    ⟨⟨x10, "1", some 0⟩, [⟨.definition, "sidewalk", "portion between shoulder line and property line", [], [], "", "", "highway with shoulder", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.definition, "sidewalk", "portion between roadway line and property line", [], [], "", "", "highway with no shoulder", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s801_490 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.definition, "snowmobile", "self-propelled vehicle meeting four snow operation criteria", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1", some 0⟩, [], true⟩,
    ⟨⟨x11, "2", some 1⟩, [], true⟩,
    ⟨⟨x11, "3", some 2⟩, [], true⟩,
    ⟨⟨x11, "4", some 3⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s801_495 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.definition, "special mobile equipment", "incidental highway vehicle used primarily on farm or specified work", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s801_500 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], true⟩,
    ⟨⟨x13, "1/a", some 1⟩, [⟨.definition, "special use trailer", "narrow commercial or business trailer", [], ["travel trailer"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b", some 2⟩, [⟨.definition, "special use trailer", "temporary construction site office trailer", [], ["travel trailer"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/c", some 3⟩, [⟨.definition, "special use trailer", "mobile modular unit", [], ["travel trailer"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 4⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s801_505 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.definition, "stand or standing", "halting of vehicle", [], ["temporarily receiving or discharging passengers"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s801_507 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.definition, "stinger-steered", "coupling device located back of last axle tire tread", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s801_510 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [], true⟩,
    ⟨⟨x16, "1", some 0⟩, [⟨.definition, "stop", "complete cessation from movement", ["when required"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.definition, "stop", "any halting of vehicle", ["when prohibited", "u:avoiding conflict or obeying officer device"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s801_513 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.definition, "street rod", "qualifying pre-1949 style motor vehicle meeting criteria", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1", some 0⟩, [], true⟩,
    ⟨⟨x17, "2", some 1⟩, [], true⟩,
    ⟨⟨x17, "3", some 2⟩, [], true⟩,
    ⟨⟨x17, "4", some 3⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s801_515 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.definition, "suspend", "temporary withdrawal of card, driving privileges or registration", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s801_520 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.definition, "tandem axles", "consecutive axles spaced 40 to 96 inches meeting attachment criteria", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1", some 0⟩, [], true⟩,
    ⟨⟨x19, "2", some 1⟩, [], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s801_522 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.definition, "tank vehicle", "commercial motor vehicle designed with specified liquid gaseous tanks", [], [], "", "over 119 gal; 1000 aggregate", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.exemption, "empty non-transportation storage container on flatbed", "exempted from tank vehicle definition", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s801_524 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.definition, "throughway", "highway where access is controlled by road authority", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s801_525 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.definition, "tire", "band on wheel track or runner contacting road", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "tire", "tread or runner of sled", ["no band is used"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s801_526 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.definition, "title", "ownership interest in vehicle evidenced by jurisdiction record", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "State of Oregon", "issues titles under ORS 803.045, 821.060, 803.140", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s801_527 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [], true⟩,
    ⟨⟨x24, "1", some 0⟩, [⟨.definition, "totaled vehicle or totaled", "vehicle declared total loss by insurer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.definition, "totaled vehicle or totaled", "stolen vehicle unrecovered within 30 days without insurance", [], [], "within 30 days of theft", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [⟨.definition, "totaled vehicle or totaled", "uninsured damaged vehicle where repairs equal at least 80% market value", [], [], "", "80 percent", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s801_529 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.definition, "tow dolly", "auxiliary axle assembly equipped with tow bar", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s801_530 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.definition, "tow vehicle", "motor vehicle equipped and used for towing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1", some 0⟩, [], true⟩,
    ⟨⟨x26, "2", some 1⟩, [], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s801_540 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [], true⟩,
    ⟨⟨x27, "1", some 0⟩, [⟨.definition, "traffic control device", "device placed under ORS 810.210 regulating traffic", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.definition, "traffic control device", "remote control device operating ORS 810.210 traffic devices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 2⟩, [⟨.definition, "traffic control device", "compliant stop sign held by highway crew", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s801_545 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.definition, "traffic crime", "traffic offense punishable by jail sentence", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s801_555 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [], true⟩,
    ⟨⟨x29, "1", some 0⟩, [⟨.definition, "traffic offense", "violation of municipal traffic ordinance", [], ["parking violations"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.definition, "traffic offense", "provision of law with vehicle code penalty", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s801_557 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.definition, "traffic violation", "traffic offense punishable by fine not imprisonment", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "penalties for traffic violations", "provided generally in ORS chapter 153", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s801_560 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.definition, "trailer", "vehicle without motive power designed to be drawn", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1", some 0⟩, [], true⟩,
    ⟨⟨x31, "2", some 1⟩, [], true⟩,
    ⟨⟨x31, "3", some 2⟩, [], true⟩,
    ⟨⟨x31, "4", some 3⟩, [], true⟩,
    ⟨⟨x31, "5", some 4⟩, [], true⟩,
    ⟨⟨x31, "6", some 5⟩, [], true⟩,
    ⟨⟨x31, "7", some 6⟩, [], true⟩,
    ⟨⟨x31, "8", some 7⟩, [], true⟩,
    ⟨⟨x31, "9", some 8⟩, [], true⟩,
    ⟨⟨x31, "10", some 9⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s801_562 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.definition, "transitional ownership record", "record containing specified title and security interest details", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1", some 0⟩, [], true⟩,
    ⟨⟨x32, "2", some 1⟩, [], true⟩,
    ⟨⟨x32, "3", some 2⟩, [], true⟩,
    ⟨⟨x32, "4", some 3⟩, [], true⟩,
    ⟨⟨x32, "5", some 4⟩, [], true⟩,
    ⟨⟨x32, "6", some 5⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s801_565 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [], true⟩,
    ⟨⟨x33, "1", some 0⟩, [⟨.definition, "travel trailer", "qualifying recreational vehicle without motive power", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [⟨.definition, "travel trailer", "qualifying prefabricated structure eight and one-half feet or less", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s801_575 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [⟨.definition, "truck tractor", "motor vehicle primarily for drawing vehicles carrying minimal load", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s801_580 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [⟨.definition, "truck trailer", "trailer designed primarily for carrying non-passenger loads", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s801_585 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.definition, "unloaded weight", "weight of vehicle fully equipped exclusive of load", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s801_590 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [⟨.definition, "vehicle", "device in or by which persons or property transported", [], ["manufactured structure"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s801_592 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "", none⟩, [⟨.definition, "vehicle appraiser", "certified individual issuing vehicle valuation opinions for consideration", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s801_595 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "", none⟩, [⟨.definition, "vehicle code", "Oregon Vehicle Code", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s801_600 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "", none⟩, [⟨.definition, "vehicle identification number", "distinguishing number assigned and affixed for vehicle identification", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s801_605 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "", none⟩, [], true⟩,
    ⟨⟨x41, "1", some 0⟩, [⟨.definition, "vehicle of special interest", "collector vehicle that is a street rod", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2", some 1⟩, [⟨.definition, "vehicle of special interest", "collector military high-mobility multipurpose wheeled vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "3", some 2⟩, [], true⟩,
    ⟨⟨x41, "3/a", some 3⟩, [⟨.definition, "vehicle of special interest", "collector vehicle meeting age or sanction criteria", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "3/a/A", some 4⟩, [], true⟩,
    ⟨⟨x41, "3/a/B", some 5⟩, [], true⟩,
    ⟨⟨x41, "3/b", some 6⟩, [⟨.duty, "Department of Transportation", "determine reconstructed collector vehicle has substantially original parts", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s801_608 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "", none⟩, [⟨.definition, "vulnerable user of a public way", "pedestrian, highway worker, animal rider or specified operator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1", some 0⟩, [], true⟩,
    ⟨⟨x42, "2", some 1⟩, [], true⟩,
    ⟨⟨x42, "3", some 2⟩, [], true⟩,
    ⟨⟨x42, "4", some 3⟩, [], true⟩,
    ⟨⟨x42, "5", some 4⟩, [], true⟩,
    ⟨⟨x42, "6", some 5⟩, [], true⟩,
    ⟨⟨x42, "7", some 6⟩, [], true⟩,
    ⟨⟨x42, "8", some 7⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s801_610 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "", none⟩, [⟨.definition, "worker transport bus", "vehicle under ORS 820.010 seating 12 or more", [], [], "", "12 or more passengers", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s801_450, c_s801_451, c_s801_454, c_s801_455, c_s801_460, c_s801_462, c_s801_465, c_s801_470, c_s801_475, c_s801_480, c_s801_485, c_s801_490, c_s801_495, c_s801_500, c_s801_505, c_s801_507, c_s801_510, c_s801_513, c_s801_515, c_s801_520, c_s801_522, c_s801_524, c_s801_525, c_s801_526, c_s801_527, c_s801_529, c_s801_530, c_s801_540, c_s801_545, c_s801_555, c_s801_557, c_s801_560, c_s801_562, c_s801_565, c_s801_575, c_s801_580, c_s801_585, c_s801_590, c_s801_592, c_s801_595, c_s801_600, c_s801_605, c_s801_608, c_s801_610]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s801_450, c_s801_451, c_s801_454, c_s801_455, c_s801_460, c_s801_462, c_s801_465, c_s801_470, c_s801_475, c_s801_480, c_s801_485, c_s801_490, c_s801_495, c_s801_500, c_s801_505, c_s801_507, c_s801_510, c_s801_513, c_s801_515, c_s801_520, c_s801_522, c_s801_524, c_s801_525, c_s801_526, c_s801_527, c_s801_529, c_s801_530, c_s801_540, c_s801_545, c_s801_555, c_s801_557, c_s801_560, c_s801_562, c_s801_565, c_s801_575, c_s801_580, c_s801_585, c_s801_590, c_s801_592, c_s801_595, c_s801_600, c_s801_605, c_s801_608, c_s801_610].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T801.N1
