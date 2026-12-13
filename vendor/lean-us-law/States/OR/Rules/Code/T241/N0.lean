import UsLaw.Kernel.Norm
import States.OR.Code.T241.S0

namespace States.OR.Rules.Code.T241.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T241.«s241.002»
noncomputable abbrev x1 : Sec := States.OR.Code.T241.«s241.004»
noncomputable abbrev x2 : Sec := States.OR.Code.T241.«s241.006»
noncomputable abbrev x3 : Sec := States.OR.Code.T241.«s241.009»
noncomputable abbrev x4 : Sec := States.OR.Code.T241.«s241.016»
noncomputable abbrev x5 : Sec := States.OR.Code.T241.«s241.020»
noncomputable abbrev x6 : Sec := States.OR.Code.T241.«s241.025»
noncomputable abbrev x7 : Sec := States.OR.Code.T241.«s241.055»
noncomputable abbrev x8 : Sec := States.OR.Code.T241.«s241.065»
noncomputable abbrev x9 : Sec := States.OR.Code.T241.«s241.070»
noncomputable abbrev x10 : Sec := States.OR.Code.T241.«s241.075»
noncomputable abbrev x11 : Sec := States.OR.Code.T241.«s241.080»
noncomputable abbrev x12 : Sec := States.OR.Code.T241.«s241.085»
noncomputable abbrev x13 : Sec := States.OR.Code.T241.«s241.090»
noncomputable abbrev x14 : Sec := States.OR.Code.T241.«s241.095»
noncomputable abbrev x15 : Sec := States.OR.Code.T241.«s241.100»
noncomputable abbrev x16 : Sec := States.OR.Code.T241.«s241.105»
noncomputable abbrev x17 : Sec := States.OR.Code.T241.«s241.110»
noncomputable abbrev x18 : Sec := States.OR.Code.T241.«s241.115»
noncomputable abbrev x19 : Sec := States.OR.Code.T241.«s241.120»
noncomputable abbrev x20 : Sec := States.OR.Code.T241.«s241.125»
noncomputable abbrev x21 : Sec := States.OR.Code.T241.«s241.130»
noncomputable abbrev x22 : Sec := States.OR.Code.T241.«s241.135»
noncomputable abbrev x23 : Sec := States.OR.Code.T241.«s241.140»
noncomputable abbrev x24 : Sec := States.OR.Code.T241.«s241.145»
noncomputable abbrev x25 : Sec := States.OR.Code.T241.«s241.150»
noncomputable abbrev x26 : Sec := States.OR.Code.T241.«s241.155»
noncomputable abbrev x27 : Sec := States.OR.Code.T241.«s241.205»
noncomputable abbrev x28 : Sec := States.OR.Code.T241.«s241.210»
noncomputable abbrev x29 : Sec := States.OR.Code.T241.«s241.215»
noncomputable abbrev x30 : Sec := States.OR.Code.T241.«s241.220»
noncomputable abbrev x31 : Sec := States.OR.Code.T241.«s241.225»
noncomputable abbrev x32 : Sec := States.OR.Code.T241.«s241.230»
noncomputable abbrev x33 : Sec := States.OR.Code.T241.«s241.235»
noncomputable abbrev x34 : Sec := States.OR.Code.T241.«s241.240»
noncomputable abbrev x35 : Sec := States.OR.Code.T241.«s241.245»
noncomputable abbrev x36 : Sec := States.OR.Code.T241.«s241.250»
noncomputable abbrev x37 : Sec := States.OR.Code.T241.«s241.255»
noncomputable abbrev x38 : Sec := States.OR.Code.T241.«s241.260»
noncomputable abbrev x39 : Sec := States.OR.Code.T241.«s241.265»
noncomputable abbrev x40 : Sec := States.OR.Code.T241.«s241.270»
noncomputable abbrev x41 : Sec := States.OR.Code.T241.«s241.275»
noncomputable abbrev x42 : Sec := States.OR.Code.T241.«s241.280»
noncomputable abbrev x43 : Sec := States.OR.Code.T241.«s241.285»
noncomputable abbrev x44 : Sec := States.OR.Code.T241.«s241.290»
noncomputable abbrev x45 : Sec := States.OR.Code.T241.«s241.295»
noncomputable abbrev x46 : Sec := States.OR.Code.T241.«s241.300»
noncomputable abbrev x47 : Sec := States.OR.Code.T241.«s241.405»
noncomputable abbrev x48 : Sec := States.OR.Code.T241.«s241.410»
noncomputable abbrev x49 : Sec := States.OR.Code.T241.«s241.415»
noncomputable abbrev x50 : Sec := States.OR.Code.T241.«s241.420»
noncomputable abbrev x51 : Sec := States.OR.Code.T241.«s241.425»
noncomputable abbrev x52 : Sec := States.OR.Code.T241.«s241.430»
noncomputable abbrev x53 : Sec := States.OR.Code.T241.«s241.435»
noncomputable abbrev x54 : Sec := States.OR.Code.T241.«s241.440»
noncomputable abbrev x55 : Sec := States.OR.Code.T241.«s241.445»
noncomputable abbrev x56 : Sec := States.OR.Code.T241.«s241.450»
noncomputable abbrev x57 : Sec := States.OR.Code.T241.«s241.455»
noncomputable abbrev x58 : Sec := States.OR.Code.T241.«s241.460»
noncomputable abbrev x59 : Sec := States.OR.Code.T241.«s241.505»
noncomputable abbrev x60 : Sec := States.OR.Code.T241.«s241.525»
noncomputable abbrev x61 : Sec := States.OR.Code.T241.«s241.530»
noncomputable abbrev x62 : Sec := States.OR.Code.T241.«s241.990»

noncomputable def c_s241_002 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.effect, "approved civil service system", "applies to county", ["majority electors approve proposal"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "board of county commissioners", "county court without county commissioners", [], [], "", "", "ORS 241.016 to 241.990", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "governing body", "board of commissioners or county court", [], [], "", "", "ORS 242.702 to 242.824", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s241_004 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.effect, "ORS 241.002 to 241.009", "not exclusive method to approve system", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s241_006 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.permission, "county electors", "be submitted proposal applying ORS 241", [], [], "", "", "at general election", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.permission, "county electors", "be submitted proposal applying ORS 242", [], [], "", "", "at general election", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.permission, "county electors", "be submitted proposal establishing civil service", [], [], "", "", "at general election", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.permission, "county electors", "be submitted proposal amending civil service", [], [], "", "", "at general election", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s241_009 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.procedure, "county electors", "receive proposal by initiative procedure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.procedure, "county electors", "receive proposal by referral", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 3⟩, [⟨.effect, "ORS 250.165 to 250.235", "govern manner of exercising initiative", [], ["ORS 250.155 applies"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s241_016 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], true⟩,
    ⟨⟨x4, "1", some 0⟩, [⟨.definition, "Appointing power", "authorized person or group appointing employees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.definition, "Appointment", "all means of selecting civil employees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.definition, "Commission", "civil service commission created under chapter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 3⟩, [⟨.definition, "Commissioner", "member of civil service commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 4⟩, [⟨.definition, "Position", "any office, place or employment", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s241_020 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.effect, "ORS 241.016 to 241.990", "apply to counties of 500,000+", [], ["as provided in ORS 241.002"], "", "500000 persons", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s241_025 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.effect, "all county public service appointees", "subject to civil service", [], ["subsections 1 to 13"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1", some 0⟩, [⟨.exemption, "elected officer or elected officer replacement", "exempt from civil service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.exemption, "court-appointed reporter, bailiff, or crier", "exempt from civil service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.exemption, "manual laborer on county property", "exempt from civil service", [], ["road, bridge, electrical, permanent laborers"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [⟨.exemption, "uncompensated special deputy sheriff or constable", "exempt from civil service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 4⟩, [⟨.exemption, "county civil service commission member", "exempt from civil service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6", some 5⟩, [⟨.exemption, "deputy district attorney", "exempt from civil service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "7", some 6⟩, [⟨.exemption, "hospital, poor farm, or juvenile staff", "exempt from civil service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "8", some 7⟩, [⟨.exemption, "county roadmaster", "exempt from civil service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "9", some 8⟩, [⟨.exemption, "temporary, part-time or seasonal employee", "exempt from civil service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "10", some 9⟩, [⟨.exemption, "person under ORS 242.706 commission jurisdiction", "exempt from civil service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "11", some 10⟩, [⟨.exemption, "chief examiner under ORS 242.716", "exempt from civil service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "12", some 11⟩, [⟨.exemption, "assistant to county commissioners board", "exempt from civil service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "13", some 12⟩, [⟨.exemption, "undersheriff, deputy undersheriff, administrative aide", "exempt from civil service", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s241_055 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.effect, "ORS 241.016 to 241.990", "liberally construed", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s241_065 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.establishment, "board of county commissioners", "create civil service commission", [], [], "", "3 members", "", [], ""⟩,
        ⟨.prohibition, "commission members", "receive compensation", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "commission members", "devote due time and attention", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s241_070 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.prohibition, "appointing authority", "appoint non-citizen, non-resident, non-elector", [], [], "resident at least 3 years", "", "", [], ""⟩,
        ⟨.prohibition, "commissioners", "hold other public or official position", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s241_075 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.effect, "commissioner term of office", "six years, staggered every two years", [], [], "", "6 years", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.power, "board of county commissioners", "remove commissioner for cause", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s241_080 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.effect, "two commission members", "constitute quorum", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "concurring votes of two commissioners", "sufficient for decision", [], ["matters requiring unanimous consent"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s241_085 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.duty, "commission", "appoint secretary to keep records", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "secretary", "holds office during pleasure of commission", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board of county commissioners", "fix salary of commission secretary", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s241_090 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.duty, "board of county commissioners", "provide suitable rooms, supplies, and equipment", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board of county commissioners", "provide clerical assistance to commission", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s241_095 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.duty, "county officers and employees", "aid commission in carrying out laws", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county officers and employees", "provide access to records and testify", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s241_100 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.duty, "district attorney", "be legal adviser and prosecute violations", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board of county commissioners", "employ special counsel", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s241_105 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "commission", "keep examination papers and documents on file", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "commission reports and files", "are public records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.power, "commission", "destroy files not under four years", [], [], "", "4 years", "", [], ""⟩,
        ⟨.power, "commission", "destroy recorded files under four years", ["photographed and evidentially valueless"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x16, "2/b", some 3⟩, [], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s241_110 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "commission", "make regulations governing examinations and appointments", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "commission", "print regulations and changes for distribution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.duty, "commission", "give 10 days newspaper notice", [], [], "10 days prior", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s241_115 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.procedure, "commission", "publish notices in daily newspaper", [], [], "", "at least 6 days weekly", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s241_120 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.duty, "commission", "investigate enforcement and inspect county departments", [], [], "", "", "", [], ""⟩,
        ⟨.power, "commission", "designate commissioner to conduct investigation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s241_125 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.power, "commission or designated commissioner", "administer oaths, subpoena witnesses and records", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "commission or designated commissioner", "compel witness attendance without local service", [], [], "", "", "within county", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.power, "circuit court", "compel attendance, records and punish contempt", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s241_130 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.power, "commission or designated commissioner", "cause deposition of witnesses to be taken", [], [], "", "", "", [], ""⟩,
        ⟨.power, "commission", "compel attendance of witnesses and records", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s241_135 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.procedure, "hearings and investigations", "governed by statute and commission rules", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "commission or designated commissioner", "not bound by technical evidence rules", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s241_140 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.effect, "informality in proceeding", "does not invalidate commission order", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "order of sole designated commissioner", "has no effect until concurred in", [], [], "", "two other members", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s241_145 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.right, "person served with subpoena", "fees and mileage under ORS 44.415", [], ["county public service employee"], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "draw warrant for certified witness fees", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s241_150 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [], true⟩,
    ⟨⟨x25, "1", some 0⟩, [⟨.duty, "appointing power", "report appointee details to commission forthwith", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.duty, "appointing power", "report separations and changes from time to time", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 2⟩, [⟨.duty, "appointing power", "furnish information required for roster", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s241_155 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.duty, "commission", "keep official roster of civil positions", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "commission", "keep roster readily accessible for inspection", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s241_205 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.effect, "appointments and promotions", "based solely on merit, efficiency, fitness", [], ["as expressly provided"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s241_210 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.power, "board of county commissioners", "create positions and fix compensation", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board of county commissioners", "consider recommendations of commission and appointer", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s241_215 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.duty, "commission", "classify positions to ensure like compensation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.duty, "commission", "establish salary limits and promotion rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 2⟩, [⟨.power, "commission", "amend, add, consolidate, or abolish classifications", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "commission", "deprive employee of classification benefits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 3⟩, [⟨.definition, "classified civil service", "positions classified and graded by commission", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s241_220 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.duty, "commission", "hold public competitive examinations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.duty, "commission", "publish examination notice two consecutive weeks", [], [], "two consecutive weeks", "", "", [], ""⟩,
        ⟨.duty, "commission", "post notices in three public places", [], [], "at least two weeks prior", "3 public places", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s241_225 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.prohibition, "commission", "examine non-citizens or non-English literate applicants", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s241_230 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.effect, "examinations", "practical and fairly test relative fitness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [⟨.prohibition, "examiner", "ask political or religious questions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s241_235 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [⟨.duty, "commission", "control examinations and designate examiners", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "county employee acting examiner", "receive extra compensation", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "commissioner", "act as examiner", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s241_240 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [⟨.duty, "commission", "provide credit for similar work experience", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s241_245 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.effect, "promotional examinations", "confined to lower classifications in department", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "commission", "follow original appointment examination regulations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [⟨.duty, "commission", "prescribe weight for appointing power recommendation", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "commission", "give efficiency record equal examination value", ["record regularly kept in good faith"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s241_250 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.duty, "commission", "prepare and keep eligible candidates register", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "candidates", "ranked by relative excellence, then filing", [], [], "", "", "", [], ""⟩,
        ⟨.power, "commission", "strike candidates and limit certification frequency", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s241_255 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [⟨.duty, "commission", "provide by regulation vacancies filled promotionally", ["wherever practicable"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s241_260 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "", none⟩, [⟨.duty, "appointing power", "notify commission immediately of classified vacancy", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "commission", "certify three highest eligible candidates", [], ["fewer than three candidates"], "", "", "", [], ""⟩,
        ⟨.duty, "commission", "certify all candidates on register", ["fewer than three candidates"], [], "", "", "", [], ""⟩,
        ⟨.duty, "commission", "certify at least two highest candidates per position", ["multiple same-classification vacancies"], [], "", "", "", [], ""⟩,
        ⟨.power, "appointing power", "require certified candidates appear; inspect examination papers", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "commission", "follow original appointment regulations for promotional certification", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s241_265 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [⟨.duty, "appointing power", "appoint one certified candidate to vacant position", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "appointed person", "serve probation fixed by regulations", [], [], "", "max 1 year or 6 months", "", [], ""⟩,
        ⟨.power, "appointing power", "discharge probationer and appoint another candidate", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "appointing power", "file written discharge reasons with commission", [], [], "", "", "", [], ""⟩,
        ⟨.right, "discharged candidate", "retain eligible list rank", ["commission deems reasons insufficient"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [⟨.right, "promoted probationer failing to qualify", "retain seniority in lower classification", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "appointing power", "reinstate failed promoted probationer to lower position", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s241_270 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "", none⟩, [⟨.right, "person on eligible list", "waive appointment and retain rank", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s241_275 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "", none⟩, [⟨.duty, "appointing power", "make permanent appointments from certified candidates", [], ["commission consents to new list"], "", "", "", [], ""⟩,
        ⟨.effect, "undischarged probationer", "appointment deemed permanent", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s241_280 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "", none⟩, [⟨.power, "appointing power", "fill position by temporary appointment", ["no eligible list", "commission consents"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "appointing power", "continue temporary appointment over three months", [], [], "", "max 3 months", "", [], ""⟩,
        ⟨.prohibition, "appointing power", "make successive temporary appointments without commission consent", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "any person", "hold temporary appointment over six months", [], ["unanimous commission consent", "a:max 6 months"], "", "", "", [], ""⟩,
        ⟨.duty, "appointing power", "make leave-of-absence temporary appointments from eligible list", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s241_285 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "", none⟩, [⟨.duty, "commission", "make rules for emergency appointments; fix duration", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "ORS 241.016 to 241.990", "does not impair officer's power to command assistance", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s241_290 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "1", some 0⟩, [⟨.duty, "county government departments", "establish and keep individual efficiency records", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "appointing power", "make efficiency records per commission regulations", [], ["commission directs otherwise"], "", "", "", [], ""⟩,
        ⟨.duty, "appointing power", "file efficiency record copies with commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "2", some 1⟩, [⟨.duty, "commission", "investigate efficiency records; rate merit for promotions", [], [], "", "", "", [], ""⟩,
        ⟨.power, "commission", "make own efficiency records", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "commission", "regulate efficiency-based reductions, removals, and discharges", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s241_295 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "", none⟩, [⟨.prohibition, "appointing power", "appoint or promote except under ORS 241.016-241.990", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s241_300 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "1", some 0⟩, [⟨.effect, "person under civil service", "eligible for undersheriff, deputy undersheriff, aide", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "deputy sheriff in law enforcement", "sole deputy sheriff eligible as deputy undersheriff", ["deputies under civil service"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2", some 1⟩, [⟨.right, "former undersheriff, deputy, or aide", "reinstatement to previous rank or last position", [], [], "upon termination of appointment", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s241_405 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "1", some 0⟩, [⟨.power, "appointing power", "grant unpaid leave up to 30 days", [], [], "", "max 30 days", "", [], ""⟩,
        ⟨.duty, "appointing power", "give immediate notice of leave to commission", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "appointing power", "grant leave exceeding 30 days without permission", [], ["express commission permission"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "2", some 1⟩, [⟨.duty, "appointing power", "grant regular employees unpaid Peace Corps leave", [], [], "", "at least 2 years", "", [], ""⟩,
        ⟨.right, "returning Peace Corps employee", "reinstatement without loss of seniority or rights", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "failure to report within 90 days", "cause for dismissal", [], [], "", "90 days", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s241_410 : Coverage :=
  ⟨x48, [
    ⟨⟨x48, "", none⟩, [⟨.prohibition, "appointing power", "reinstate, transfer, suspend or discharge contrary to statutes", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s241_415 : Coverage :=
  ⟨x49, [
    ⟨⟨x49, "1", some 0⟩, [⟨.power, "commission", "authorize transfer to similar position in same grade", [], [], "", "", "", [], ""⟩,
        ⟨.power, "commission", "provide for reinstatement within one year", ["separation without fault", "need exists", "t:within 1 year"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "2", some 1⟩, [⟨.prohibition, "appointing power", "transfer or reinstate across classifications or grades", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "appointing power", "transfer or reinstate requiring different or higher examination", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s241_420 : Coverage :=
  ⟨x50, [
    ⟨⟨x50, "", none⟩, [⟨.power, "appointing power", "preemptorily suspend subordinate for cause without hearing", [], [], "", "max 30 days", "", [], ""⟩,
        ⟨.duty, "appointing power", "serve written charges on accused; file with commission", [], [], "before suspension", "", "", [], ""⟩,
        ⟨.right, "accused subordinate", "serve written answer and explanation", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "suspension under this section", "not subject to tribunal review", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "appointing power", "suspend same subordinate over twice or 45 days", [], [], "", "max 2 times, max 45 days; s:in any one year", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s241_425 : Coverage :=
  ⟨x51, [
    ⟨⟨x51, "", none⟩, [⟨.effect, "civil service employee", "tenure continues only during good behavior", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "1", some 0⟩, [⟨.effect, "cause for dismissal", "incompetency, inefficiency, inattention or dereliction of duty", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "2", some 1⟩, [⟨.effect, "cause for dismissal", "dishonesty, intemperance, immorality, insubordination, discourteous treatment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "3", some 2⟩, [⟨.effect, "cause for dismissal", "other willful failure tending to injure public service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "4", some 3⟩, [⟨.effect, "cause for dismissal", "willful violation of ORS 241.016-241.990 or rules", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s241_430 : Coverage :=
  ⟨x52, [
    ⟨⟨x52, "", none⟩, [⟨.prohibition, "appointing power or commission", "dismiss permanent employee without cause and written accusation", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "appointing power or commission", "serve written accusation statement; file duplicate", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s241_435 : Coverage :=
  ⟨x53, [
    ⟨⟨x53, "", none⟩, [⟨.permission, "appointing authority", "dismiss employees without previous hearing", [], ["continuous employment for five years"], "", "", "", [], ""⟩,
        ⟨.duty, "appointing authority", "dismiss five-year continuous employees only after hearing", [], [], "", "5 or more years", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s241_440 : Coverage :=
  ⟨x54, [
    ⟨⟨x54, "", none⟩, [⟨.right, "dismissed employee", "file written demand for investigation", [], [], "within 10 days of dismissal", "", "", [], ""⟩,
        ⟨.duty, "commission", "investigate alleged improper dismissal", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "commission", "confine investigation to unlawful reasons or bad faith", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "dismissed person", "bear burden of proof in dismissal investigation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s241_445 : Coverage :=
  ⟨x55, [
    ⟨⟨x55, "", none⟩, [⟨.duty, "commission", "conduct investigations by public hearing after reasonable notice", [], [], "", "", "", [], ""⟩,
        ⟨.right, "accused", "appear in person and counsel, present defense", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "preliminary hearing before accusing authority", "public hearing and counsel rights do not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s241_450 : Coverage :=
  ⟨x56, [
    ⟨⟨x56, "", none⟩, [⟨.power, "commission", "affirm dismissal after investigation", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "commission", "order immediate retroactive reinstatement", ["dismissal improper", "bad faith"], [], "", "", "", [], ""⟩,
        ⟨.power, "commission", "modify dismissal to unpaid suspension or demotion", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "commission", "certify findings in writing to appointing power", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "appointing power", "enforce certified findings forthwith", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s241_455 : Coverage :=
  ⟨x57, [
    ⟨⟨x57, "", none⟩, [⟨.exemption, "unanimous commission order under 241.450", "not subject to review by any tribunal", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s241_460 : Coverage :=
  ⟨x58, [
    ⟨⟨x58, "1", some 0⟩, [⟨.right, "accused", "appeal to county circuit court", ["order concurred by only two commissioners"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "2", some 1⟩, [⟨.procedure, "accused", "serve written notice of appeal within 30 days", [], [], "within 30 days", "", "", [], ""⟩,
        ⟨.duty, "commission", "make, certify, and file transcript with court", [], [], "within 10 days of notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "3", some 2⟩, [⟨.duty, "circuit court", "hear and determine appeal summarily; decision final", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "circuit court", "confine hearing to unlawful grounds or bad faith", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "accused", "appeal except on statutory grounds", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s241_505 : Coverage :=
  ⟨x59, [
    ⟨⟨x59, "", none⟩, [], true⟩,
    ⟨⟨x59, "1", some 0⟩, [⟨.prohibition, "any person", "defeat, deceive or obstruct examination or registration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x59, "2", some 1⟩, [⟨.prohibition, "any person", "falsely mark, grade, estimate, report or misrepresent examination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x59, "3", some 2⟩, [⟨.prohibition, "any person", "furnish secret information to affect candidate chances", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x59, "4", some 3⟩, [⟨.prohibition, "any person", "impersonate another or permit impersonation in examination", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s241_525 : Coverage :=
  ⟨x60, [
    ⟨⟨x60, "", none⟩, [⟨.prohibition, "public officer or candidate", "corruptly use or promise official influence", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "public officer or employee", "corruptly coerce political action or personnel changes", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "public officer", "all public officials within the county", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "public employee", "every non-officer paid from public treasury", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s241_530 : Coverage :=
  ⟨x61, [
    ⟨⟨x61, "1", some 0⟩, [⟨.prohibition, "any person", "give or consider unauthorized applicant recommendations", [], ["residence, character, or permitted ability"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x61, "2", some 1⟩, [⟨.prohibition, "any person", "give recommendation relating to religious or political opinions", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "appointing power", "allow political or religious opinions to affect personnel", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s241_990 : Coverage :=
  ⟨x62, [
    ⟨⟨x62, "1", some 0⟩, [⟨.penalty, "willful violator of provisions", "Class A misdemeanor", [], ["otherwise provided in this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x62, "2", some 1⟩, [⟨.penalty, "person willfully falsely swearing", "perjury penalties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x62, "3", some 2⟩, [⟨.penalty, "violator of ORS 241.525", "Class A misdemeanor; deprivation of office", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def all : List Coverage := [c_s241_002, c_s241_004, c_s241_006, c_s241_009, c_s241_016, c_s241_020, c_s241_025, c_s241_055, c_s241_065, c_s241_070, c_s241_075, c_s241_080, c_s241_085, c_s241_090, c_s241_095, c_s241_100, c_s241_105, c_s241_110, c_s241_115, c_s241_120, c_s241_125, c_s241_130, c_s241_135, c_s241_140, c_s241_145, c_s241_150, c_s241_155, c_s241_205, c_s241_210, c_s241_215, c_s241_220, c_s241_225, c_s241_230, c_s241_235, c_s241_240, c_s241_245, c_s241_250, c_s241_255, c_s241_260, c_s241_265, c_s241_270, c_s241_275, c_s241_280, c_s241_285, c_s241_290, c_s241_295, c_s241_300, c_s241_405, c_s241_410, c_s241_415, c_s241_420, c_s241_425, c_s241_430, c_s241_435, c_s241_440, c_s241_445, c_s241_450, c_s241_455, c_s241_460, c_s241_505, c_s241_525, c_s241_530, c_s241_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s241_002, c_s241_004, c_s241_006, c_s241_009, c_s241_016, c_s241_020, c_s241_025, c_s241_055, c_s241_065, c_s241_070, c_s241_075, c_s241_080, c_s241_085, c_s241_090, c_s241_095, c_s241_100, c_s241_105, c_s241_110, c_s241_115, c_s241_120, c_s241_125, c_s241_130, c_s241_135, c_s241_140, c_s241_145, c_s241_150, c_s241_155, c_s241_205, c_s241_210, c_s241_215, c_s241_220, c_s241_225, c_s241_230, c_s241_235, c_s241_240, c_s241_245, c_s241_250, c_s241_255, c_s241_260, c_s241_265, c_s241_270, c_s241_275, c_s241_280, c_s241_285, c_s241_290, c_s241_295, c_s241_300, c_s241_405, c_s241_410, c_s241_415, c_s241_420, c_s241_425, c_s241_430, c_s241_435, c_s241_440, c_s241_445, c_s241_450, c_s241_455, c_s241_460, c_s241_505, c_s241_525, c_s241_530, c_s241_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T241.N0
