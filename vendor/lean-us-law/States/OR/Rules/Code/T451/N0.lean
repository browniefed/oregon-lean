import UsLaw.Kernel.Norm
import States.OR.Code.T451.S0

namespace States.OR.Rules.Code.T451.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T451.«s451.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T451.«s451.110»
noncomputable abbrev x2 : Sec := States.OR.Code.T451.«s451.120»
noncomputable abbrev x3 : Sec := States.OR.Code.T451.«s451.130»
noncomputable abbrev x4 : Sec := States.OR.Code.T451.«s451.140»
noncomputable abbrev x5 : Sec := States.OR.Code.T451.«s451.410»
noncomputable abbrev x6 : Sec := States.OR.Code.T451.«s451.420»
noncomputable abbrev x7 : Sec := States.OR.Code.T451.«s451.435»
noncomputable abbrev x8 : Sec := States.OR.Code.T451.«s451.440»
noncomputable abbrev x9 : Sec := States.OR.Code.T451.«s451.445»
noncomputable abbrev x10 : Sec := States.OR.Code.T451.«s451.472»
noncomputable abbrev x11 : Sec := States.OR.Code.T451.«s451.485»
noncomputable abbrev x12 : Sec := States.OR.Code.T451.«s451.487»
noncomputable abbrev x13 : Sec := States.OR.Code.T451.«s451.490»
noncomputable abbrev x14 : Sec := States.OR.Code.T451.«s451.492»
noncomputable abbrev x15 : Sec := States.OR.Code.T451.«s451.495»
noncomputable abbrev x16 : Sec := States.OR.Code.T451.«s451.500»
noncomputable abbrev x17 : Sec := States.OR.Code.T451.«s451.510»
noncomputable abbrev x18 : Sec := States.OR.Code.T451.«s451.520»
noncomputable abbrev x19 : Sec := States.OR.Code.T451.«s451.540»
noncomputable abbrev x20 : Sec := States.OR.Code.T451.«s451.542»
noncomputable abbrev x21 : Sec := States.OR.Code.T451.«s451.545»
noncomputable abbrev x22 : Sec := States.OR.Code.T451.«s451.547»
noncomputable abbrev x23 : Sec := States.OR.Code.T451.«s451.550»
noncomputable abbrev x24 : Sec := States.OR.Code.T451.«s451.555»
noncomputable abbrev x25 : Sec := States.OR.Code.T451.«s451.560»
noncomputable abbrev x26 : Sec := States.OR.Code.T451.«s451.570»
noncomputable abbrev x27 : Sec := States.OR.Code.T451.«s451.572»
noncomputable abbrev x28 : Sec := States.OR.Code.T451.«s451.573»
noncomputable abbrev x29 : Sec := States.OR.Code.T451.«s451.575»
noncomputable abbrev x30 : Sec := States.OR.Code.T451.«s451.577»
noncomputable abbrev x31 : Sec := States.OR.Code.T451.«s451.580»
noncomputable abbrev x32 : Sec := States.OR.Code.T451.«s451.585»
noncomputable abbrev x33 : Sec := States.OR.Code.T451.«s451.590»
noncomputable abbrev x34 : Sec := States.OR.Code.T451.«s451.600»
noncomputable abbrev x35 : Sec := States.OR.Code.T451.«s451.605»
noncomputable abbrev x36 : Sec := States.OR.Code.T451.«s451.610»
noncomputable abbrev x37 : Sec := States.OR.Code.T451.«s451.620»
noncomputable abbrev x38 : Sec := States.OR.Code.T451.«s451.990»

noncomputable def c_s451_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.permission, "county", "establish master plans and districts for sewage", [], [], "", "", "ORS chapter 451", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.permission, "county", "establish master plans and districts for drainage", [], [], "", "", "ORS chapter 451", [], ""⟩], true⟩,
    ⟨⟨x0, "1/c", some 3⟩, [⟨.permission, "county", "establish master plans and districts for lighting", [], [], "", "", "ORS chapter 451", [], ""⟩], true⟩,
    ⟨⟨x0, "1/d", some 4⟩, [⟨.permission, "county", "establish master plans and districts for parks", [], [], "", "", "ORS chapter 451", [], ""⟩], true⟩,
    ⟨⟨x0, "1/e", some 5⟩, [⟨.permission, "county", "establish master plans and districts for diking", [], [], "", "", "ORS chapter 451", [], ""⟩], true⟩,
    ⟨⟨x0, "1/f", some 6⟩, [⟨.permission, "county", "establish master plans and districts for water", [], [], "", "", "ORS chapter 451", [], ""⟩], true⟩,
    ⟨⟨x0, "1/g", some 7⟩, [⟨.permission, "county", "establish master plans and districts for waste", [], ["Clackamas Multnomah and Washington Counties", "s:ORS chapter 451"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/h", some 8⟩, [⟨.permission, "county", "establish master plans and districts for transit", [], [], "", "", "ORS chapter 451", [], ""⟩], true⟩,
    ⟨⟨x0, "1/i", some 9⟩, [⟨.permission, "county", "establish master plans and districts for extension", [], [], "", "", "ORS chapter 451", [], ""⟩], true⟩,
    ⟨⟨x0, "1/j", some 10⟩, [⟨.permission, "county", "establish master plans and districts for EMS", [], [], "", "", "ORS chapter 451", [], ""⟩], true⟩,
    ⟨⟨x0, "1/k", some 11⟩, [⟨.permission, "county", "establish master plans and districts for libraries", [], [], "", "", "ORS chapter 451", [], ""⟩], true⟩,
    ⟨⟨x0, "1/L", some 12⟩, [⟨.permission, "county", "establish master plans and districts for roads", [], [], "", "", "ORS chapter 451", [], ""⟩], true⟩,
    ⟨⟨x0, "1/m", some 13⟩, [⟨.permission, "county", "establish master plans and districts for 911", [], [], "", "", "ORS chapter 451", [], ""⟩], true⟩,
    ⟨⟨x0, "1/n", some 14⟩, [⟨.permission, "county", "establish master plans and districts for police", [], [], "", "", "ORS chapter 451", [], ""⟩], true⟩,
    ⟨⟨x0, "1/o", some 15⟩, [⟨.permission, "county", "establish master plans and districts for human-services", [], [], "", "", "ORS chapter 451", [], ""⟩], true⟩,
    ⟨⟨x0, "1/p", some 16⟩, [⟨.permission, "county", "establish master plans and districts for cemeteries", [], [], "", "", "ORS chapter 451", [], ""⟩], true⟩,
    ⟨⟨x0, "1/q", some 17⟩, [⟨.permission, "county", "establish master plans and districts for animals", [], [], "", "", "ORS chapter 451", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 18⟩, [], true⟩,
    ⟨⟨x0, "2/a", some 19⟩, [⟨.permission, "county", "establish boundary commission district for fire", [], [], "", "", "boundary commission jurisdiction", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b", some 20⟩, [⟨.permission, "county", "establish boundary commission district for hospital", [], [], "", "", "boundary commission jurisdiction", [], ""⟩], true⟩,
    ⟨⟨x0, "2/c", some 21⟩, [⟨.permission, "county", "establish boundary commission district for vectors", [], [], "", "", "boundary commission jurisdiction", [], ""⟩], true⟩,
    ⟨⟨x0, "2/d", some 22⟩, [⟨.permission, "county", "establish boundary commission district for weather", [], [], "", "", "boundary commission jurisdiction", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 23⟩, [], true⟩,
    ⟨⟨x0, "3/a", some 24⟩, [⟨.permission, "county", "establish subdivision district for fire", [], [], "", "", "subdivision boundaries", [], ""⟩], true⟩,
    ⟨⟨x0, "3/b", some 25⟩, [⟨.permission, "county", "establish subdivision district for security services", [], [], "", "", "subdivision boundaries", [], ""⟩], true⟩,
    ⟨⟨x0, "3/c", some 26⟩, [⟨.permission, "county", "establish subdivision district for law enforcement", [], [], "", "", "subdivision boundaries", [], ""⟩], true⟩,
    ⟨⟨x0, "3/d", some 27⟩, [⟨.permission, "county", "establish subdivision district for hospital ambulance", [], [], "", "", "subdivision boundaries", [], ""⟩], true⟩,
    ⟨⟨x0, "3/e", some 28⟩, [⟨.permission, "county", "establish subdivision district for vector control", [], [], "", "", "subdivision boundaries", [], ""⟩], true⟩,
    ⟨⟨x0, "3/f", some 29⟩, [⟨.permission, "county", "establish subdivision district for specified services", [], [], "", "", "subdivision boundaries", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 30⟩, [⟨.definition, "subdivision", "ORS 92.010 subdivision meeting statutory conditions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/a", some 31⟩, [], true⟩,
    ⟨⟨x0, "4/b", some 32⟩, [], true⟩,
    ⟨⟨x0, "4/c", some 33⟩, [], true⟩,
    ⟨⟨x0, "5", some 34⟩, [⟨.permission, "Washington County", "establish master plans and districts for water", [], [], "", "", "Washington County", [], ""⟩], true⟩,
    ⟨⟨x0, "5/a", some 35⟩, [⟨.definition, "water resource management services", "planning and providing multiple water facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/b", some 36⟩, [⟨.definition, "water resource management services", "ancillary activities including integrated energy facilities", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36]⟩

noncomputable def c_s451_110 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], true⟩,
    ⟨⟨x1, "1", some 0⟩, [⟨.definition, "county court", "includes board of county commissioners", [], [], "", "", "ORS 451.110 to 451.140", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.definition, "service facilities", "public service installations for ORS 451.010 purposes", [], [], "", "", "ORS 451.110 to 451.140", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s451_120 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.power, "county court", "adopt master plans for unincorporated areas", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.power, "county court", "adopt master plans for governed service districts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 3⟩, [⟨.duty, "county court", "coordinate master plans with comprehensive plans", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s451_130 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.power, "county court", "require facility plans conform to master plan", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s451_140 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], true⟩,
    ⟨⟨x4, "1", some 0⟩, [⟨.power, "county court", "conduct surveys and investigations for master plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.power, "county court", "provide for administration and enforcement of plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.power, "county court", "contract for cooperative financing of master plans", [], [], "not to exceed 30 years", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 3⟩, [⟨.power, "county court", "levy and collect taxes for master plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 4⟩, [⟨.power, "county court", "expend funds for surveys and plan preparation", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s451_410 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], true⟩,
    ⟨⟨x5, "1", some 0⟩, [⟨.definition, "change of organization", "meaning given in ORS 198.705", [], [], "", "", "ORS 451.410 to 451.610", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.definition, "county", "meaning given in ORS 198.705", [], [], "", "", "ORS 451.410 to 451.610", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.definition, "county court", "includes board of county commissioners", [], [], "", "", "ORS 451.410 to 451.610", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.definition, "district", "county service district under ORS 451.410-451.610", [], [], "", "", "ORS 451.410 to 451.610", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 4⟩, [⟨.definition, "formation", "meaning given in ORS 198.705", [], [], "", "", "ORS 451.410 to 451.610", [], ""⟩], true⟩,
    ⟨⟨x5, "6", some 5⟩, [⟨.definition, "owner", "record owner or recorded purchase contract holder", [], [], "", "", "ORS 451.410 to 451.610", [], ""⟩], true⟩,
    ⟨⟨x5, "7", some 6⟩, [⟨.definition, "service facilities", "public installations works services under ORS 451.010", [], [], "", "", "ORS 451.410 to 451.610", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s451_420 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.power, "district", "construct, maintain and operate ORS 451.010 facilities", ["authorized under ORS 451.410 to 451.610"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s451_435 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.procedure, "district", "initiate and complete proceedings under ORS chapter 198", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "district", "include multi-county territory without county consent", [], ["sewage district adding drainage works"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.duty, "county court", "initiate formation or annexation upon emergency certification", ["emergency certified by EQC or officer"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.duty, "initiating petition or order", "state authorized ORS 451.010 service facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 3⟩, [⟨.duty, "final order", "state authorized ORS 451.010 service facilities", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s451_440 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.power, "county court", "cause engineering and program plans prepared", [], [], "prior to initiating formation", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [⟨.permission, "engineering and program plans", "include preliminary service facility plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.permission, "engineering and program plans", "include estimated costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/c", some 3⟩, [⟨.permission, "engineering and program plans", "include boundary recommendations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/d", some 4⟩, [⟨.permission, "engineering and program plans", "include recommendations on future outside use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/e", some 5⟩, [⟨.permission, "engineering and program plans", "include recommendations on facility integration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 6⟩, [⟨.power, "county court", "require district reimburse county planning costs", ["district formed or given added authority"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s451_445 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "county court", "form district and enter ORS 451.485 order", ["certified health findings filed under ORS 431"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.duty, "county court", "prepare facility plans, specifications, construct on schedule", [], [], "within one year of order", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.exemption, "county court order", "not subject to referendum under ORS 451.487", ["adopted pursuant to health hazard findings"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 3⟩, [⟨.exemption, "general assessment ordinance", "ORS 451.495 (1)(c) does not apply", ["service facilities remove public health danger"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s451_472 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.power, "district", "construct and operate only authorized facilities", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "district", "receive additional facility authority via formation proceedings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.permission, "county court", "form district containing territory of existing district", ["for unauthorized facilities of existing district"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.duty, "sewage district", "obtain consent of 70 percent of cities", ["to provide drainage works", "a:at least 70%"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s451_485 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.establishment, "county court", "governing body of county service district", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "district", "known and exercises powers by formation name", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "governing body", "order facilities constructed and immediate work", [], [], "before constructing or providing facilities", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.duty, "governing body", "determine manner of financing facilities", [], [], "before constructing or providing facilities", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.duty, "governing body", "determine method district bears apportioned cost share", [], [], "before constructing or providing facilities", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 3⟩, [⟨.duty, "governing body", "determine fair share borne for outside areas", [], [], "before constructing or providing facilities; i:facilities will serve outside areas", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 4⟩, [⟨.duty, "governing body", "determine fair share for integrated facilities", [], [], "before constructing or providing facilities; i:facilities to be integrated", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6", some 5⟩, [⟨.duty, "governing body", "determine fair share between total and immediate", [], [], "before constructing or providing facilities; i:sewage works have differential charges", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "7", some 6⟩, [⟨.duty, "governing body", "describe portions not financed by assessment", [], [], "before constructing or providing facilities; i:cost assessed against benefited property", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s451_487 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.right, "electors within district", "referendum vote on ORS 451.485 order", [], [], "", "", "", [], ""⟩,
        ⟨.power, "governing body of district", "order referendum on ORS 451.485 order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.procedure, "referendum petition", "follow ORS 255.135-255.205 submitted within 60 days", [], [], "within 60 days of order", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.duty, "governing body of district", "declare approval by order entered in journal", ["majority of voters approve order"], [], "", "", "", [], ""⟩,
        ⟨.duty, "governing body of district", "enter results in journal", ["majority of voters disapprove order"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s451_490 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [], true⟩,
    ⟨⟨x13, "1", some 0⟩, [⟨.permission, "district", "finance facilities using funds under ORS 280/451", [], [], "", "", "in accordance with ORS 451.485", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.permission, "district", "finance facilities by property assessments and bonds", [], [], "", "", "in accordance with ORS 451.485", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.permission, "district", "finance facilities by service or user charges", [], [], "", "", "in accordance with ORS 451.485", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 3⟩, [⟨.permission, "district", "finance facilities by connection charges", [], [], "", "", "in accordance with ORS 451.485", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 4⟩, [⟨.permission, "district", "finance facilities by ad valorem taxes", [], [], "", "", "in accordance with ORS 451.485", [], ""⟩], true⟩,
    ⟨⟨x13, "6", some 5⟩, [⟨.permission, "district", "finance facilities by sale of bonds", [], [], "", "", "in accordance with ORS 451.485", [], ""⟩], true⟩,
    ⟨⟨x13, "7", some 6⟩, [⟨.permission, "district", "finance facilities using funds under ORS 280", [], [], "", "", "in accordance with ORS 451.485", [], ""⟩,
        ⟨.prohibition, "district", "authorize local option tax past dissolution year", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "8", some 7⟩, [⟨.permission, "district", "finance facilities using combination of financing methods", [], [], "", "", "in accordance with ORS 451.485", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s451_492 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.effect, "city assessment financing laws", "apply to district connection charge excess", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.power, "governing body of district", "make connection charge financing a second lien", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "governing body of district", "issue connection charge bonds separately", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s451_495 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "governing body of district", "adopt general assessment ordinance", [], [], "before attempting to implement facilities; i:cost assessed against benefited property", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/a", some 1⟩, [⟨.duty, "general assessment ordinance", "contain notice of intention to implement facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/b", some 2⟩, [⟨.duty, "general assessment ordinance", "provide hearing for affected owner objections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/c", some 3⟩, [⟨.duty, "general assessment ordinance", "provide facilities stopped upon majority written objections", [], [], "", ">50% owners and property", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/d", some 4⟩, [⟨.duty, "general assessment ordinance", "provide notice and hearing on proposed assessments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/e", some 7⟩, [⟨.duty, "general assessment ordinance", "provide general assessment, lien, and rebate methods", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/f", some 8⟩, [⟨.duty, "general assessment ordinance", "provide for establishing assessment district boundaries", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 9⟩, [⟨.duty, "district", "apportion assessments in accordance with special benefit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 10⟩, [⟨.power, "governing body of district", "defer assessments on undeveloped parcels", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s451_500 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.power, "district", "impose user charges on served property", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "district", "use revolving fund moneys for maintenance operation", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "district", "base charges and fees on facility costs", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s451_510 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.power, "district", "contract with water serving agency for collections", [], [], "", "", "", [], ""⟩,
        ⟨.power, "water serving agency", "cut off water for nonpayment of charges", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "district", "pay water serving agency reasonable collection charge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.permission, "district", "collect assessments under $25 and charges", [], [], "", "<$25; s:ORS 454.225", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s451_520 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.duty, "county clerk", "enter assessments in permanent lien docket", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.power, "district", "foreclose delinquent assessment lien", [], [], "", "", "", [], ""⟩,
        ⟨.power, "district", "provide by ordinance general lien collection procedure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [⟨.effect, "ORS 223.405 to 223.485 reassessments", "available to district for assessments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 3⟩, [⟨.effect, "ORS 372.170 and 372.180 procedures", "available to district for assessments", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s451_540 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.power, "county court", "levy ad valorem tax for revolving fund", [], [], "max 5 years", "max 50 cents per $1,000", "", [], ""⟩,
        ⟨.duty, "county treasurer", "deposit tax revenues into revolving fund", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county treasurer", "disburse moneys on county court order", [], [], "", "", "purposes authorized in ORS 451.410-451.610", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.duty, "county court", "determine territory boundaries after public hearing", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county court", "direct clerk to publish hearing notice", [], [], "weekly for 2 weeks prior", "", "", [], ""⟩,
        ⟨.right, "elector or property owner", "appear at hearing to protest inclusion", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "county court", "exclude land served by master plan facilities", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s451_542 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.procedure, "boundary change", "be filed in final approved form", [], [], "", "", "county assessor and Department of Revenue", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s451_545 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.power, "district", "issue general obligation bonds for facilities", ["authorized by majority of votes cast"], [], "", "", "", [], ""⟩,
        ⟨.effect, "general obligation bonds", "are district general obligations; paid by assessments/taxes", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "district", "issue bonds in accordance with ORS 287A", [], ["otherwise provided in this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.power, "district", "sell revenue bonds; pledge unobligated net revenue", ["authorized at properly called election"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "district", "issue revenue bonds under ORS chapter 287A", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "revenue bonds", "payable solely from net operating revenues", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "district", "include operating-revenue-only clause in revenue bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.prohibition, "district", "exceed 13% of assessable real market value", [], [], "", "13% limit", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s451_547 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.power, "district", "vote to establish permanent rate limit", ["not previously imposed property taxes"], [], "", "", "", [], ""⟩,
        ⟨.power, "district", "levy ad valorem property taxes", ["permanent rate limit established"], [], "", "", "", [], ""⟩,
        ⟨.effect, "ORS 294.305 to 294.565", "apply to district", ["permanent rate limit established"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s451_550 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [], true⟩,
    ⟨⟨x23, "1", some 0⟩, [⟨.power, "district", "supervise, manage, control, operate, maintain service facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.power, "district", "compel sewage or drainage connections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 2⟩, [⟨.power, "district", "acquire real and personal property and rights-of-way", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 3⟩, [⟨.power, "district", "make and accept contracts, deeds, releases, documents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5", some 4⟩, [⟨.power, "district", "employ and pay agents, employees, assistants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "6", some 5⟩, [⟨.power, "district", "construct service facilities in streets and roads", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "district", "first obtain consent of authorities and comply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "7", some 6⟩, [⟨.power, "district", "exercise authority under ORS 549.710 to 549.990", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "8", some 7⟩, [⟨.power, "district", "exercise authority under ORS 264.306 to 264.330", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "9", some 8⟩, [⟨.power, "district", "adopt storm/surface water plans and study quality", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "10", some 9⟩, [⟨.power, "district", "do acts necessary to complete exercise of powers", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s451_555 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.establishment, "county service districts", "formation for comprehensive planning", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.power, "district", "adopt comprehensive plans in accordance with ORS 215", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "ORS 451.120-451.140, 451.485, 451.550-451.560", "apply to comprehensive planning district", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "district", "activities financed under ORS 451.490, 451.520-451.547", [], [], "", "", "", [], ""⟩,
        ⟨.power, "district", "enforce plans under ORS 451.130", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [⟨.duty, "district governing body", "appoint advisory committee of at least 11", [], [], "", "at least 11 members", "", [], ""⟩,
        ⟨.duty, "advisory committee", "advise governing body and meet jointly", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s451_560 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.power, "district", "enter cooperative financing agreements for facilities", [], [], "period not exceeding 30 years", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.power, "district", "enter agreements for use, lease, joint operation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s451_570 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [], true⟩,
    ⟨⟨x26, "1/a", some 1⟩, [⟨.power, "district", "adopt and enforce sewage disposal regulations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/b", some 2⟩, [⟨.power, "district", "adopt regulations for solid wastes", ["supplemental to EQC and locally necessary"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/c", some 3⟩, [⟨.power, "district", "adopt regulations for road and street cleanliness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/d", some 4⟩, [⟨.power, "district", "adopt storm and surface water discharge management", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/e", some 5⟩, [⟨.power, "district", "adopt regulations consistent with authorized facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 6⟩, [⟨.procedure, "district", "adopt regulations in accordance with ORS 198.510-198.600", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s451_572 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.prohibition, "proposed service district", "include territory of existing water district", [], ["affected districts approve by resolution"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s451_573 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [], true⟩,
    ⟨⟨x28, "1", some 0⟩, [⟨.definition, "District", "includes county service district under county charter", [], [], "", "", "ORS 451.573 to 451.577", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [], true⟩,
    ⟨⟨x28, "2/a", some 2⟩, [⟨.definition, "Special district", "drainage district under ORS chapter 547", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/b", some 3⟩, [⟨.definition, "Special district", "park and recreation district under chapter 266", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/c", some 4⟩, [⟨.definition, "Special district", "highway lighting district under chapter 372", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/d", some 5⟩, [⟨.definition, "Special district", "sanitary district under ORS chapter 450", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/e", some 6⟩, [⟨.definition, "Special district", "diking district under ORS chapter 551", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/f", some 7⟩, [⟨.definition, "Special district", "special road district under 371.305-371.360", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/g", some 8⟩, [⟨.definition, "Special district", "road assessment district under 371.405-371.535", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 9⟩, [], true⟩,
    ⟨⟨x28, "3/a", some 10⟩, [⟨.definition, "Special district", "domestic water supply district under chapter 264", [], [], "", "", "within boundary commission jurisdiction", [], ""⟩], true⟩,
    ⟨⟨x28, "3/b", some 11⟩, [⟨.definition, "Special district", "cemetery maintenance district under chapter 265", [], [], "", "", "within boundary commission jurisdiction", [], ""⟩], true⟩,
    ⟨⟨x28, "3/c", some 12⟩, [⟨.definition, "Special district", "health district under 440.305 to 440.410", [], [], "", "", "within boundary commission jurisdiction", [], ""⟩], true⟩,
    ⟨⟨x28, "3/d", some 13⟩, [⟨.definition, "Special district", "vector control district under 452.020-452.170", [], [], "", "", "within boundary commission jurisdiction", [], ""⟩], true⟩,
    ⟨⟨x28, "3/e", some 14⟩, [⟨.definition, "Special district", "rural fire protection district under chapter 478", [], [], "", "", "within boundary commission jurisdiction", [], ""⟩], true⟩,
    ⟨⟨x28, "3/f", some 15⟩, [⟨.definition, "Special district", "weather modification district under 558.200-558.440", [], [], "", "", "within boundary commission jurisdiction", [], ""⟩], true⟩,
    ⟨⟨x28, "3/g", some 16⟩, [⟨.definition, "Special district", "geothermal heating district under chapter 523", [], [], "", "", "within boundary commission jurisdiction", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s451_575 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [], true⟩,
    ⟨⟨x29, "1", some 0⟩, [⟨.prohibition, "district", "include or annex special district area", ["special district files withdrawal resolution"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.duty, "governing boards", "meet to agree on debt distribution plan", ["incorporation/annexation includes entire special district"], [], "", "", "", [], ""⟩,
        ⟨.power, "governing boards", "allocate indebtedness between district and special district", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "district governing body", "act as ex officio board for taxes", ["no agreement or area remains liable"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 2⟩, [⟨.duty, "district", "obtain consent of known creditors or provide", [], [], "", "", "debt distribution plan", [], ""⟩,
        ⟨.effect, "special district area", "not relieved from previous contracted liabilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 3⟩, [⟨.duty, "special district officers", "deliver assets and records to district governing body", [], [], "forthwith on effective date", "", "", [], ""⟩,
        ⟨.effect, "uncollected special district taxes", "become district property credited upon collection", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s451_577 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.effect, "special district", "extinguished and dissolved; district succeeds to assets/liabilities", [], ["subject to ORS 451.575"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [], true⟩,
    ⟨⟨x30, "2/a", some 2⟩, [⟨.effect, "dissolution of special district", "applies if entire area incorporated or annexed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/b", some 3⟩, [⟨.effect, "dissolution of special district", "applies if district provides same service", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s451_580 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.duty, "district", "pay moneys to county treasurer for deposit", [], ["except as otherwise provided"], "", "", "", [], ""⟩,
        ⟨.duty, "county treasurer", "establish separate accounts or funds as ordered", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "district", "use moneys except for ORS 451.410-451.610", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county", "charge used funds, facilities, personnel to district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.power, "county governing body", "order district to manage own deposited moneys", ["county treasurer consents if elected"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county governing body", "provide for transfer of district moneys", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "district", "designate officer or employee for treasurer duties", ["ordered to manage own moneys"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 2⟩, [⟨.prohibition, "district", "withdraw or pay moneys without proper order/check", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3/a", some 3⟩, [⟨.procedure, "withdrawal order", "specify payee name", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3/b", some 4⟩, [⟨.procedure, "withdrawal order", "specify paying fund or account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3/c", some 5⟩, [⟨.procedure, "withdrawal order", "state purpose for payment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3/d", some 6⟩, [⟨.procedure, "withdrawal order", "be entered in record of proceedings", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s451_585 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.effect, "district", "extinguished; city succeeds to assets and liabilities", ["entire district incorporated/annexed into city"], [], "", "", "", [], ""⟩,
        ⟨.duty, "district officers", "deliver district assets and records to city", [], [], "forthwith", "", "", [], ""⟩,
        ⟨.duty, "county treasurer", "deliver uncollected district taxes to city upon collection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [⟨.permission, "district", "continue services after incorporation", ["proposed by petition and approved by voters"], [], "", "", "", [], ""⟩,
        ⟨.power, "city", "extinguish district at any time after incorporation", ["conditions in (2)(a)-(c) met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2/a", some 2⟩, [⟨.duty, "city governing body", "hold public hearing and adopt extinguishing ordinance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2/b", some 3⟩, [⟨.duty, "city governing body", "refer extinguishing ordinance to electors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2/c", some 4⟩, [⟨.effect, "district extinguishment", "takes effect if majority vote in favor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3", some 5⟩, [⟨.duty, "city governing body", "publish notice weekly for two weeks and post", [], [], "prior to hearing", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "4", some 6⟩, [⟨.power, "city", "withdraw partial incorporated/annexed area under 222.524", [], [], "", "", "", [], ""⟩,
        ⟨.right, "district or city", "petition circuit court to determine division", ["cannot agree upon division"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s451_590 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [⟨.permission, "county or district personnel", "enter privately owned lands to survey facilities", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county court or governing body", "give written notice to each occupant", [], [], "at least 5 days before entry", "", "", [], ""⟩,
        ⟨.prohibition, "entering personnel", "damage or destroy property without owner consent", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s451_600 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [], true⟩,
    ⟨⟨x34, "1", some 0⟩, [⟨.duty, "person", "obtain permission and pay required fees", [], [], "before undertaking work", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [⟨.duty, "person", "comply with ORS 447.010-447.156 and 447.992", ["appropriate"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s451_605 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.effect, "emergency communications district", "consists of 9-1-1 service area", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "emergency communications district", "include more than one city and county", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [⟨.duty, "petitioners", "obtain endorsement of 2/3 agencies and population", [], [], "before petition filed", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 2⟩, [⟨.prohibition, "county governing body", "adopt formation order without 2/3 written approval", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "4", some 3⟩, [⟨.definition, "public or private safety agency", "meaning given by ORS 403.105", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s451_610 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [⟨.duty, "district governing body", "appoint advisory committee for emergency communications", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "advisory committee", "consists of one representative per agency", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "advisory committee member", "reside within district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 1⟩, [⟨.effect, "advisory committee member", "term is two years", [], [], "", "2 years", "", [], ""⟩,
        ⟨.effect, "first appointed members", "one-half serve one-year term determined by lot", [], [], "", "1-year term for half", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3", some 2⟩, [⟨.duty, "advisory committee", "meet jointly with governing body", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "4", some 3⟩, [⟨.power, "advisory committee", "adopt rules for conduct of proceedings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "5", some 4⟩, [⟨.power, "advisory committee", "propose rule, policy, or practice changes", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "advisory committee", "review annual budget and assessments; recommend", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s451_620 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [⟨.duty, "board of directors", "make findings and adopt liquidation dissolution plan", [], ["board adopts order under subsection 2"], "within 45 days of fiscal year start", "", "", [], ""⟩,
        ⟨.effect, "dissolution", "effective at end of fiscal year", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "board of directors", "dissolution governed by ORS 198.945 to 198.955", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 1⟩, [], true⟩,
    ⟨⟨x37, "2/a", some 2⟩, [⟨.power, "district board", "order district continue", ["liquidation cannot protect nonassenting creditors", "public hearing held"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/b", some 3⟩, [⟨.power, "district board", "order district continue", ["services needed", "efficient", "won't discourage boundary proposals", "public hearing held"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3", some 4⟩, [⟨.procedure, "district board", "publish notice at least 14 days before", [], [], "", "at least 14 days", "newspaper within district", [], ""⟩,
        ⟨.duty, "district board", "mail hearing notice to cities and commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "4", some 5⟩, [⟨.duty, "district board", "specify dissolution fiscal year within 10 years", [], [], "", "not later than 10th fiscal year", "", [], ""⟩], true⟩,
    ⟨⟨x37, "5", some 6⟩, [⟨.duty, "district board", "forward continuation order to boundary commission", [], [], "within 10 days", "", "", [], ""⟩,
        ⟨.right, "interested party", "contest order under ORS 198.785 (2)", ["district not within boundary commission jurisdiction"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s451_990 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "", none⟩, [⟨.penalty, "violator", "misdemeanor", [], [], "", "", "ORS 451.600 or ORS 451.570 regulation", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s451_010, c_s451_110, c_s451_120, c_s451_130, c_s451_140, c_s451_410, c_s451_420, c_s451_435, c_s451_440, c_s451_445, c_s451_472, c_s451_485, c_s451_487, c_s451_490, c_s451_492, c_s451_495, c_s451_500, c_s451_510, c_s451_520, c_s451_540, c_s451_542, c_s451_545, c_s451_547, c_s451_550, c_s451_555, c_s451_560, c_s451_570, c_s451_572, c_s451_573, c_s451_575, c_s451_577, c_s451_580, c_s451_585, c_s451_590, c_s451_600, c_s451_605, c_s451_610, c_s451_620, c_s451_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s451_010, c_s451_110, c_s451_120, c_s451_130, c_s451_140, c_s451_410, c_s451_420, c_s451_435, c_s451_440, c_s451_445, c_s451_472, c_s451_485, c_s451_487, c_s451_490, c_s451_492, c_s451_495, c_s451_500, c_s451_510, c_s451_520, c_s451_540, c_s451_542, c_s451_545, c_s451_547, c_s451_550, c_s451_555, c_s451_560, c_s451_570, c_s451_572, c_s451_573, c_s451_575, c_s451_577, c_s451_580, c_s451_585, c_s451_590, c_s451_600, c_s451_605, c_s451_610, c_s451_620, c_s451_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T451.N0
