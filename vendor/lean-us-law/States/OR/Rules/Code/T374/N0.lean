import UsLaw.Kernel.Norm
import States.OR.Code.T374.S0

namespace States.OR.Rules.Code.T374.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T374.«s374.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T374.«s374.010»
noncomputable abbrev x2 : Sec := States.OR.Code.T374.«s374.015»
noncomputable abbrev x3 : Sec := States.OR.Code.T374.«s374.020»
noncomputable abbrev x4 : Sec := States.OR.Code.T374.«s374.025»
noncomputable abbrev x5 : Sec := States.OR.Code.T374.«s374.030»
noncomputable abbrev x6 : Sec := States.OR.Code.T374.«s374.035»
noncomputable abbrev x7 : Sec := States.OR.Code.T374.«s374.040»
noncomputable abbrev x8 : Sec := States.OR.Code.T374.«s374.045»
noncomputable abbrev x9 : Sec := States.OR.Code.T374.«s374.050»
noncomputable abbrev x10 : Sec := States.OR.Code.T374.«s374.055»
noncomputable abbrev x11 : Sec := States.OR.Code.T374.«s374.060»
noncomputable abbrev x12 : Sec := States.OR.Code.T374.«s374.065»
noncomputable abbrev x13 : Sec := States.OR.Code.T374.«s374.070»
noncomputable abbrev x14 : Sec := States.OR.Code.T374.«s374.075»
noncomputable abbrev x15 : Sec := States.OR.Code.T374.«s374.080»
noncomputable abbrev x16 : Sec := States.OR.Code.T374.«s374.085»
noncomputable abbrev x17 : Sec := States.OR.Code.T374.«s374.090»
noncomputable abbrev x18 : Sec := States.OR.Code.T374.«s374.095»
noncomputable abbrev x19 : Sec := States.OR.Code.T374.«s374.300»
noncomputable abbrev x20 : Sec := States.OR.Code.T374.«s374.302»
noncomputable abbrev x21 : Sec := States.OR.Code.T374.«s374.305»
noncomputable abbrev x22 : Sec := States.OR.Code.T374.«s374.307»
noncomputable abbrev x23 : Sec := States.OR.Code.T374.«s374.308»
noncomputable abbrev x24 : Sec := States.OR.Code.T374.«s374.309»
noncomputable abbrev x25 : Sec := States.OR.Code.T374.«s374.310»
noncomputable abbrev x26 : Sec := States.OR.Code.T374.«s374.311»
noncomputable abbrev x27 : Sec := States.OR.Code.T374.«s374.312»
noncomputable abbrev x28 : Sec := States.OR.Code.T374.«s374.313»
noncomputable abbrev x29 : Sec := States.OR.Code.T374.«s374.314»
noncomputable abbrev x30 : Sec := States.OR.Code.T374.«s374.315»
noncomputable abbrev x31 : Sec := States.OR.Code.T374.«s374.317»
noncomputable abbrev x32 : Sec := States.OR.Code.T374.«s374.320»
noncomputable abbrev x33 : Sec := States.OR.Code.T374.«s374.325»
noncomputable abbrev x34 : Sec := States.OR.Code.T374.«s374.326»
noncomputable abbrev x35 : Sec := States.OR.Code.T374.«s374.328»
noncomputable abbrev x36 : Sec := States.OR.Code.T374.«s374.329»
noncomputable abbrev x37 : Sec := States.OR.Code.T374.«s374.330»
noncomputable abbrev x38 : Sec := States.OR.Code.T374.«s374.331»
noncomputable abbrev x39 : Sec := States.OR.Code.T374.«s374.334»
noncomputable abbrev x40 : Sec := States.OR.Code.T374.«s374.335»
noncomputable abbrev x41 : Sec := States.OR.Code.T374.«s374.340»
noncomputable abbrev x42 : Sec := States.OR.Code.T374.«s374.345»
noncomputable abbrev x43 : Sec := States.OR.Code.T374.«s374.350»
noncomputable abbrev x44 : Sec := States.OR.Code.T374.«s374.355»
noncomputable abbrev x45 : Sec := States.OR.Code.T374.«s374.360»
noncomputable abbrev x46 : Sec := States.OR.Code.T374.«s374.405»
noncomputable abbrev x47 : Sec := States.OR.Code.T374.«s374.410»
noncomputable abbrev x48 : Sec := States.OR.Code.T374.«s374.415»
noncomputable abbrev x49 : Sec := States.OR.Code.T374.«s374.420»
noncomputable abbrev x50 : Sec := States.OR.Code.T374.«s374.425»
noncomputable abbrev x51 : Sec := States.OR.Code.T374.«s374.430»
noncomputable abbrev x52 : Sec := States.OR.Code.T374.«s374.990»

noncomputable def c_s374_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.purpose, "Legislature", "highway designing, regulation and safeguards program needed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.purpose, "Legislature", "ORS 374.005 to 374.095 necessary for safety", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s374_010 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.definition, "throughway", "highway or street designed for through traffic", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s374_015 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.power, "Department of Transportation", "establish, construct, maintain and supervise throughways", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.power, "Department of Transportation", "designate and construct throughways", ["relocated or under 10 abutting businesses"], [], "", "fewer than 10 businesses per mile", "", [], ""⟩,
        ⟨.definition, "relocated", "highway requiring entirely new right of way", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.power, "Department of Transportation", "throughway powers include state highways in cities", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "extend throughway powers to city streets", ["with municipal authorities approval"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s374_020 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.prohibition, "Department of Transportation", "establish throughway interfering with railroad facilities", [], ["department and railroad agree on project"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s374_025 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.power, "Department of Transportation", "change throughway to ordinary highway", ["action will best serve public needs"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s374_030 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.power, "Department of Transportation", "design throughway and regulate, restrict, prohibit access", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "separate throughway into roadways or lanes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.prohibition, "any person", "ingress or egress across highway to abutting lands", [], ["points designated by department"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s374_035 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.power, "Department of Transportation", "acquire real property or easements for throughway", [], [], "", "", "agreement, donation or eminent domain", [], ""⟩,
        ⟨.procedure, "Department of Transportation", "specify in resolution property required for throughway", ["acquisition is by eminent domain"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.effect, "resolution by department", "conclusive evidence that highway is throughway", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s374_040 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.power, "Department of Transportation", "acquire entire tract of land for throughway", ["interests of owner and state best served"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s374_045 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.appropriation, "Department of Transportation", "pay land acquisition costs from highway funds", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s374_050 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.procedure, "Department of Transportation", "bring eminent domain proceedings alone or jointly", ["agreement under ORS 374.080 entered"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s374_055 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [], true⟩,
    ⟨⟨x10, "1", some 0⟩, [⟨.effect, "entire plan of improvement", "evidence admissible to determine property value", [], [], "", "", "eminent domain proceeding", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.effect, "entire plan of improvement", "evidence admissible to determine access damages", [], [], "", "", "eminent domain proceeding", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.effect, "entire plan of improvement", "evidence admissible to determine severance damages", [], [], "", "", "eminent domain proceeding", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s374_060 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [], true⟩,
    ⟨⟨x11, "1", some 0⟩, [⟨.power, "Department of Transportation", "close intersecting street or road", ["approved by municipal authorities or county"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.power, "Department of Transportation", "carry street or road over or under throughway", ["approved by municipal authorities or county"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.power, "Department of Transportation", "provide connection through service or utility road", ["approved by municipal authorities or county"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 3⟩, [⟨.power, "Department of Transportation", "perform necessary work on street or road", ["approved by municipal authorities or county"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s374_065 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "Department of Transportation", "provide for intersection of throughways by county roads", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.permission, "county court or commissioners", "close county road intersecting throughway", ["consent of county court first obtained"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.prohibition, "any person", "construct county road intersecting throughway", [], ["plans submitted and approved in writing", "after establishment of throughway"], "", "", "", [], ""⟩,
        ⟨.duty, "department and county court", "make approval a matter of record", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s374_070 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "municipal authorities", "designate throughway access points from existing streets", ["throughway within corporate limits"], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "designate throughway access points", ["municipal authorities fail within 60 days"], [], "within 60 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.prohibition, "any person", "construct street turning into throughway", [], ["plans approved in writing and recorded", "after throughway establishment"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.power, "municipal authorities", "close street intersecting throughway as provided by law", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s374_075 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.power, "municipal authorities or county court", "cooperate with Department of Transportation on throughways", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s374_080 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.power, "Department of Transportation", "enter cooperative agreements for throughways", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "agree on costs, maintenance and relevant matters", [], [], "", "", "in cooperative agreements", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s374_085 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.duty, "Department of Transportation", "provide crossing or pay severance compensation", ["throughway severs agricultural land in one ownership"], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "terminate road crossings", ["tracts cease to be under one ownership"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "any person", "use connecting-road crossing for roadside business", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "any person", "use crossing solely for passage between tracts", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s374_090 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.duty, "Department of Transportation", "provide access to throughway", ["throughway destroys reasonable ingress and egress", "u:access waived or acquired by state"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s374_095 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.duty, "Department of Transportation", "provide parallel utility or service road", ["converted throughway affects dependent abutting properties"], [], "", "", "", [], ""⟩,
        ⟨.duty, "state", "construct and maintain road at state expense", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "state", "impair abutting owner's right of reasonable view", [], [], "after service or utility road constructed", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s374_300 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.purpose, "Department of Transportation and local governments", "work collaboratively for balanced transportation system", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s374_302 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [], true⟩,
    ⟨⟨x20, "1", some 0⟩, [⟨.definition, "approach road", "includes private road crossing highway or county road", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.definition, "channelization", "roadway configuration safely accommodating turning movements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.definition, "district highway", "state highway classified by commission as district highway", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 3⟩, [⟨.definition, "expressway", "state highway designated by commission as expressway", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5", some 4⟩, [⟨.definition, "interstate highway", "state highway classified by commission as interstate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "6", some 5⟩, [⟨.definition, "move in the direction of", "change bringing approach closer to highway standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "7", some 6⟩, [⟨.definition, "peak hour", "hour of highest property traffic during week", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "8", some 7⟩, [⟨.definition, "private approach", "approach serving properties that is not public approach", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "9", some 8⟩, [⟨.definition, "private road crossing", "privately owned road for prohibited trucks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "10", some 9⟩, [⟨.definition, "public approach", "street or road connection providing highway vehicular access", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "11", some 10⟩, [⟨.definition, "regional highway", "state highway classified by commission as regional", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "12", some 11⟩, [⟨.definition, "sight distance", "length of highway driver can clearly see", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "13", some 12⟩, [⟨.definition, "state highway", "highway under jurisdiction of Department of Transportation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "14", some 13⟩, [⟨.definition, "statewide highway", "state highway classified by commission as statewide", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "15", some 14⟩, [⟨.definition, "trip", "one-way vehicular movement entering or exiting property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "16", some 15⟩, [⟨.definition, "unincorporated community", "settlement not incorporated outside urban growth boundary", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s374_305 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.prohibition, "person", "place, build, alter facility on right-of-way", [], ["first obtaining written permission"], "", "", "", [], ""⟩,
        ⟨.prohibition, "department or county court", "discriminate against or favor renewable energy facility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.power, "department or county court", "abolish or alter private road crossing", ["public safety, convenience, welfare require"], [], "after 10 days written notice", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s374_307 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.duty, "department or county governing body", "remove, reconstruct or repair unauthorized installation", [], [], "after 30 days written notice", "", "", [], ""⟩,
        ⟨.right, "state or county", "recover removal or maintenance expenses in court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [], true⟩,
    ⟨⟨x22, "2/a", some 2⟩, [⟨.power, "department or county governing body", "order hazard removed, repaired or maintained", ["hazard causes imminent danger of injury"], [], "within 24 hours of written notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/b", some 3⟩, [⟨.power, "department or county governing body", "remove hazard and recover expenses in court", ["hazard not removed within 24 hours"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s374_308 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1/a", some 1⟩, [⟨.effect, "owner of abutting property", "presumed to have written permission for approach", ["project documentation shows approach built or intended"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b", some 2⟩, [⟨.duty, "Department of Transportation", "establish factual basis for presumption does not exist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/a", some 4⟩, [⟨.effect, "owner of abutting property", "presumed to have written permission for approach", ["approach existed before April 1, 2000"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/a/A", some 5⟩, [], true⟩,
    ⟨⟨x23, "2/a/B", some 6⟩, [], true⟩,
    ⟨⟨x23, "2/a/C", some 7⟩, [], true⟩,
    ⟨⟨x23, "2/b", some 8⟩, [⟨.duty, "department", "establish factual basis does not exist", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "rebut presumption by showing insufficient documentation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 9⟩, [⟨.effect, "subsections (1) and (2)", "apply only where right of access exists", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 12⟩, [⟨.effect, "prior use of approach road", "determined by use on January 1, 2014", [], [], "", "", "ORS 374.312 (4) and (5)", [], ""⟩], true⟩,
    ⟨⟨x23, "5", some 13⟩, [⟨.effect, "approach road without written permission", "subject to removal or reconstruction under ORS 374.307", [], ["as provided in this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "6", some 14⟩, [⟨.effect, "presumption of written permission", "deemed approach permit issued under ORS 374.310", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 4, some 5, some 6, some 7, some 8, some 9, some 12, some 13, some 14]⟩

noncomputable def c_s374_309 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.duty, "county court or commissioners", "adopt reasonable rules for county right-of-way use", [], [], "", "", "", [], ""⟩,
        ⟨.power, "county court or commissioners", "issue permits for county right-of-way use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [], true⟩,
    ⟨⟨x24, "2/a", some 2⟩, [⟨.power, "county court or commissioners", "include culvert, fill and channelization provisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/b", some 3⟩, [⟨.power, "county court or commissioners", "include private road crossing safety provisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x24, "2/c/A", some 5⟩, [⟨.power, "county court or commissioners", "require applicant to furnish liability insurance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/c/B", some 6⟩, [⟨.power, "county court or commissioners", "require applicant to furnish indemnity insurance or bond", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 7⟩, [⟨.prohibition, "county court or commissioners", "exercise powers to deny reasonable access", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3/a", some 8⟩, [⟨.duty, "county court or commissioners", "ensure access sufficient for authorized uses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3/b", some 9⟩, [⟨.duty, "county court or commissioners", "ensure approaches adequate for anticipated traffic", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s374_310 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.duty, "Department of Transportation", "adopt rules governing approach road permit applications", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Department of Transportation", "issue permit where no right of access exists", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [], true⟩,
    ⟨⟨x25, "2/a", some 2⟩, [⟨.power, "Department of Transportation", "include culvert, fill and channelization provisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/b", some 3⟩, [⟨.power, "Department of Transportation", "include private road crossing safety provisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x25, "2/c/A", some 5⟩, [⟨.power, "Department of Transportation", "require applicant to furnish liability insurance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/c/B", some 6⟩, [⟨.power, "Department of Transportation", "require applicant to furnish indemnity insurance or bond", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 7⟩, [⟨.prohibition, "Department of Transportation", "exercise powers to deny reasonable access", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3/a", some 8⟩, [⟨.duty, "Department of Transportation", "ensure access sufficient for authorized uses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3/b", some 9⟩, [⟨.duty, "Department of Transportation", "ensure approaches adequate for anticipated traffic", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4", some 10⟩, [⟨.duty, "Department of Transportation", "base access adequacy determinations on economic development", [], [], "", "", "subject to safety and highway operations", [], ""⟩,
        ⟨.duty, "Department of Transportation", "establish safety and highway operations concerns", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "5", some 11⟩, [⟨.exemption, "public approach", "approach permit is not required", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "6", some 12⟩, [⟨.prohibition, "department", "charge fee for approach road permit", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s374_311 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [], true⟩,
    ⟨⟨x26, "1", some 0⟩, [⟨.duty, "Department of Transportation", "apply Table 1 spacing standards", [], [], "", "", "AADT <= 5,000 motor vehicles", [], ""⟩], true⟩,
    ⟨⟨x26, "1/a", some 1⟩, [⟨.procedure, "Department of Transportation", "measure private-to-private and private-to-public spacing", [], [], "", "", "Table 1", [], ""⟩], true⟩,
    ⟨⟨x26, "1/b", some 2⟩, [⟨.effect, "spacing standards", "half Table 2 standards", [], [], "", "", "one-way or nontraversable median highways", [], ""⟩], true⟩,
    ⟨⟨x26, "1/c", some 3⟩, [⟨.effect, "commission-designated special area standards", "take precedence over Table 1 standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/d", some 4⟩, [⟨.effect, "department signal spacing standards", "supersede Table 1 standards", [], [], "", "", "signalized private approach", [], ""⟩], true⟩,
    ⟨⟨x26, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x26, "1/e/A", some 6⟩, [⟨.duty, "Department of Transportation", "apply Table 1 spacing standards", ["new or changed use permit required"], ["pre-2012 approach"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/e/B", some 7⟩, [⟨.duty, "Department of Transportation", "apply Table 1 spacing standards", ["infill development improves spacing or safety"], ["pre-2012 approach"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/e/C", some 8⟩, [⟨.duty, "Department of Transportation", "apply Table 1 spacing standards", ["highway/interchange project improves spacing/safety"], ["pre-2012 approach"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/f", some 9⟩, [⟨.effect, "Tables 2 to 4 spacing standards", "apply to designated expressways", [], [], "", "", "AADT <= 5,000 motor vehicles", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 10⟩, [⟨.duty, "department", "apply Table 2 spacing standards", [], [], "", "", "statewide highways, AADT > 5,000", [], ""⟩], true⟩,
    ⟨⟨x26, "2/a", some 11⟩, [⟨.procedure, "department", "measure private-to-private and private-to-public spacing", [], [], "", "", "Table 2", [], ""⟩], true⟩,
    ⟨⟨x26, "2/b", some 12⟩, [⟨.effect, "spacing standards", "half Table 2 standards", [], [], "", "", "one-way or nontraversable median highways", [], ""⟩], true⟩,
    ⟨⟨x26, "2/c", some 13⟩, [⟨.effect, "commission-designated special area standards", "take precedence over Table 2 standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/d", some 14⟩, [⟨.effect, "department signal spacing standards", "supersede Table 2 standards", [], [], "", "", "signalized private approach", [], ""⟩], true⟩,
    ⟨⟨x26, "2/e", some 15⟩, [], true⟩,
    ⟨⟨x26, "2/e/A", some 16⟩, [⟨.duty, "department", "apply Table 2 spacing standards", ["new or changed use permit required"], ["pre-2012 approach"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/e/B", some 17⟩, [⟨.duty, "department", "apply Table 2 spacing standards", ["infill development improves spacing and safety"], ["pre-2012 approach"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/e/C", some 18⟩, [⟨.duty, "department", "apply Table 2 spacing standards", ["highway/interchange project improves spacing/safety"], ["pre-2012 approach"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/f", some 19⟩, [⟨.effect, "Table 2 expressway standards", "apply to statewide expressways", [], [], "", "", "AADT <= 5,000 motor vehicles", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 20⟩, [⟨.duty, "department", "apply Table 3 spacing standards", [], [], "", "", "regional highways, AADT > 5,000", [], ""⟩], true⟩,
    ⟨⟨x26, "3/a", some 21⟩, [⟨.procedure, "department", "measure private-to-private and private-to-public spacing", [], [], "", "", "Table 3", [], ""⟩], true⟩,
    ⟨⟨x26, "3/b", some 22⟩, [⟨.effect, "spacing standards", "half Table 3 standards", [], [], "", "", "one-way or nontraversable median highways", [], ""⟩], true⟩,
    ⟨⟨x26, "3/c", some 23⟩, [⟨.effect, "commission-designated special area standards", "take precedence over Table 3 standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3/d", some 24⟩, [⟨.effect, "department signal spacing standards", "supersede Table 3 standards", [], [], "", "", "signalized private approach", [], ""⟩], true⟩,
    ⟨⟨x26, "3/e", some 25⟩, [], true⟩,
    ⟨⟨x26, "3/e/A", some 26⟩, [⟨.duty, "department", "apply Table 3 spacing standards", ["new or changed use permit required"], ["pre-2012 approach"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3/e/B", some 27⟩, [⟨.duty, "department", "apply Table 3 spacing standards", ["infill development improves spacing and safety"], ["pre-2012 approach"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3/e/C", some 28⟩, [⟨.duty, "department", "apply Table 3 spacing standards", ["highway/interchange project improves spacing/safety"], ["pre-2012 approach"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3/f", some 29⟩, [⟨.effect, "Table 3 expressway standards", "apply to regional expressways", [], [], "", "", "AADT <= 5,000 motor vehicles", [], ""⟩], true⟩,
    ⟨⟨x26, "4", some 30⟩, [⟨.duty, "department", "apply Table 4 spacing standards", [], [], "", "", "district highways, AADT > 5,000", [], ""⟩], true⟩,
    ⟨⟨x26, "4/a", some 31⟩, [⟨.procedure, "department", "measure private-to-private and private-to-public spacing", [], [], "", "", "Table 4", [], ""⟩], true⟩,
    ⟨⟨x26, "4/b", some 32⟩, [⟨.effect, "spacing standards", "half Table 4 standards", [], [], "", "", "one-way or nontraversable median highways", [], ""⟩], true⟩,
    ⟨⟨x26, "4/c", some 33⟩, [⟨.effect, "commission-designated special area standards", "take precedence over Table 4 standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4/d", some 34⟩, [⟨.effect, "department signal spacing standards", "supersede Table 4 standards", [], [], "", "", "signalized private approach", [], ""⟩], true⟩,
    ⟨⟨x26, "4/e", some 35⟩, [], true⟩,
    ⟨⟨x26, "4/e/A", some 36⟩, [⟨.duty, "department", "apply Table 4 spacing standards", ["new or changed use permit required"], ["pre-2012 approach"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4/e/B", some 37⟩, [⟨.duty, "department", "apply Table 4 spacing standards", ["infill development improves spacing and safety"], ["pre-2012 approach"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4/e/C", some 38⟩, [⟨.duty, "department", "apply Table 4 spacing standards", ["highway/interchange project improves spacing/safety"], ["pre-2012 approach"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4/f", some 39⟩, [⟨.effect, "Table 4 expressway standards", "apply to district expressways", [], [], "", "", "AADT <= 5,000 motor vehicles", [], ""⟩], true⟩,
    ⟨⟨x26, "5/a", some 41⟩, [], true⟩,
    ⟨⟨x26, "5/a/A", some 42⟩, [⟨.power, "department", "require highway channelization as permit condition", ["ADTs > 400 on 2-lane with AADT >= 5,000"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "5/a/B", some 43⟩, [⟨.power, "department", "require highway channelization as permit condition", ["ADTs > 400 on 4-lane with AADT >= 10,000"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "5/a/C", some 44⟩, [⟨.power, "department", "require highway channelization as permit condition", ["product of ADT and AADT >= Table 5"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "5/b", some 45⟩, [⟨.procedure, "department", "determine average daily trips by TIA or national standards", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "entering and exiting vehicle", "has made two trips", [], [], "", "2 trips", "", [], ""⟩], true⟩,
    ⟨⟨x26, "5/c", some 46⟩, [⟨.procedure, "department", "determine AADT from recent transportation volume tables", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "post transportation volume tables on website", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "6", some 47⟩, [⟨.power, "department", "adopt sight distance standard by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "7", some 48⟩, [], true⟩,
    ⟨⟨x26, "7/a", some 49⟩, [⟨.definition, "Infill development", "development of vacant or remnant land passed over", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "7/b", some 50⟩, [⟨.definition, "Infill redevelopment", "changing existing development to accommodate new development", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "7/c", some 51⟩, [⟨.definition, "Rural", "area outside UGB, outside special/urban unincorporated community", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "7/d", some 52⟩, [⟨.definition, "Speed", "speed limit or designated speed posted", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "7/e", some 53⟩, [⟨.definition, "Urban", "area within UGB, special area, or urban unincorporated community", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53]⟩

noncomputable def c_s374_312 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "develop objective highway access management system", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "comply with directives; adopt rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.duty, "Department of Transportation", "decide approach permit within 120 days", [], ["applicant and department agree to extension"], "within 120 days of complete application", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 2⟩, [⟨.procedure, "Department of Transportation", "decide approach permit based on criteria", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4", some 3⟩, [], true⟩,
    ⟨⟨x27, "4/a/A/i", some 6⟩, [⟨.effect, "change of use approach permit", "required for private approach", ["peak hour trips increase by 50+", "represents 20% or greater increase"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4/a/A/ii", some 7⟩, [⟨.effect, "change of use approach permit", "required for private approach", ["daily trips increase by 500+", "represents 20% or greater increase"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4/a/B", some 8⟩, [], true⟩,
    ⟨⟨x27, "4/b", some 9⟩, [⟨.effect, "change of use approach permit", "required for private approach", ["daily use increases by 10+ heavy vehicles"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4/c", some 10⟩, [⟨.effect, "change of use approach permit", "required for private approach", ["department demonstrates safety or operational problems"], [], "", "", "", [], ""⟩,
        ⟨.effect, "mitigation measures", "limited to addressing identified problems", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4/d", some 11⟩, [⟨.effect, "change of use approach permit", "required for private approach", ["approach fails stopping sight distance standards"], [], "", "", "", [], ""⟩,
        ⟨.permission, "permit holder", "perform study to determine 85th percentile speed", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "permit holder", "perform sight distance measurement and study", [], [], "", "", "by or under registered Oregon engineer", [], ""⟩], true⟩,
    ⟨⟨x27, "5/a", some 13⟩, [⟨.duty, "department", "approve approach moving toward conforming standards", ["change of use permit required"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "5/b", some 14⟩, [⟨.procedure, "department and applicant", "establish conforming direction using collaborative process", [], [], "within 30 days of complete application", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "5/c", some 15⟩, [⟨.exemption, "applications moving toward conforming standards", "no separate deviations from standards required", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "5/d", some 16⟩, [], true⟩,
    ⟨⟨x27, "5/d/A", some 17⟩, [⟨.definition, "moves toward conforming standards", "eliminating or combining existing highway approaches", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "5/d/B", some 18⟩, [⟨.definition, "moves toward conforming standards", "improving distance between approaches", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "5/d/C", some 19⟩, [⟨.definition, "moves toward conforming standards", "improving sight distance between approaches", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "5/d/D", some 20⟩, [⟨.definition, "moves toward conforming standards", "widening driveways for truck turning radius", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "5/d/E", some 21⟩, [⟨.definition, "moves toward conforming standards", "widening driveways for additional exit lanes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "5/d/F", some 22⟩, [⟨.definition, "moves toward conforming standards", "narrowing driveways for appropriate lanes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "5/d/G", some 23⟩, [⟨.definition, "moves toward conforming standards", "developing throat on approach entrance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "6", some 24⟩, [⟨.duty, "department", "approve applications meeting standards", [], ["safety, operations, traffic impact analysis"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "7", some 25⟩, [], true⟩,
    ⟨⟨x27, "7/a", some 26⟩, [⟨.permission, "applicant", "request deviations in private approach application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "7/b", some 27⟩, [⟨.duty, "applicant", "include traffic impact analysis in deviation request", [], ["waived by department"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "7/c", some 28⟩, [⟨.power, "engineer assigned by department", "approve deviation addressing safety and operations concerns", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "7/d", some 29⟩, [⟨.power, "department", "grant deviation based on lower 85th percentile speed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "8", some 30⟩, [⟨.exemption, "approach without alternate access", "no deviation needed if agreed location optimizes safety", ["property has right of access"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "9", some 31⟩, [], true⟩,
    ⟨⟨x27, "9/a", some 32⟩, [⟨.duty, "department", "determine if application is complete", [], [], "within 30 days of receipt", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "9/b", some 33⟩, [], true⟩,
    ⟨⟨x27, "9/b/A", some 34⟩, [⟨.duty, "department", "decide application meeting standards", [], [], "within 30 days of complete application", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "9/b/B", some 35⟩, [⟨.duty, "department", "decide all other approach applications", [], [], "within 60 days of complete application", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "9/c", some 36⟩, [⟨.power, "department", "impose reasonable conditions to mitigate concerns", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "9/d", some 37⟩, [⟨.duty, "department", "notify applicant and offer collaborative process", ["proposing denial or conditional approval"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "9/e", some 38⟩, [⟨.duty, "department", "issue specific written decision", ["offer of collaborative process declined"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "9/f", some 39⟩, [⟨.duty, "department", "advise applicant of dispute resolution rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "10", some 40⟩, [], true⟩,
    ⟨⟨x27, "10/a", some 41⟩, [⟨.duty, "all applications", "meet sight distance standards", [], ["otherwise provided or deviation approved"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "10/b", some 42⟩, [⟨.prohibition, "department", "use alternate access to deny application", [], ["interstates, expressways, or rural second approaches"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "10/c", some 43⟩, [⟨.prohibition, "department", "impose nontraversable medians as mitigation", [], ["no other mitigation effective or available"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "10/d", some 44⟩, [⟨.exemption, "turning movements from private approaches", "mobility standards do not apply", [], ["volume to capacity ratio 1.0 or greater"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "10/e", some 45⟩, [⟨.prohibition, "department", "require traffic impact analysis", [], ["as provided in ORS 374.314"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "10/f", some 46⟩, [⟨.duty, "department", "utilize experienced engineer to review expert evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "10/g", some 47⟩, [⟨.duty, "department", "prove relied-upon safety or operations concerns", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "10/g/A", some 48⟩, [⟨.effect, "safety or operations concerns", "regular queuing impeding approach turning movements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "10/g/B", some 49⟩, [⟨.effect, "safety or operations concerns", "offset approaches creating overlapping turning movements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "10/g/C", some 50⟩, [⟨.effect, "safety or operations concerns", "insufficient distance for multi-lane weave movements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "10/g/D", some 51⟩, [⟨.effect, "safety or operations concerns", "segment crash rate 20 percent above statewide average", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "10/g/E", some 52⟩, [⟨.effect, "safety or operations concerns", "segment in top 5 percent of safety index", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "10/g/F", some 53⟩, [⟨.effect, "safety or operations concerns", "inadequate intersection sight distance on high-speed highways", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "11", some 54⟩, [⟨.duty, "department", "use ORS 374.310 reasonable access criteria", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "12", some 55⟩, [⟨.duty, "department", "decide permit on record; adopt record rules", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "issue findings specifying decision basis", ["denial or conditional approval"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "13", some 56⟩, [⟨.power, "department and local government", "enter agreement delegating approach permits", [], [], "", "", "regional and district state highways", [], ""⟩,
        ⟨.duty, "department", "adopt rules for delegating permit authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "14", some 57⟩, [⟨.power, "department", "develop program for affected persons to comment", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "affected persons", "no standing to appeal permit decision", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 6, some 7, some 8, some 9, some 10, some 11, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56, some 57]⟩

noncomputable def c_s374_313 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.right, "person holding interest in property", "file claim for relief as contested case", ["approach road closed or permit denied"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.power, "Director of Transportation", "provide opportunity for mediation", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Director of Transportation", "authorize administrative remedies in dispute resolution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 2⟩, [⟨.right, "any party", "cause appraisal of subject property", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "director", "provide simplified claim resolution procedure", ["difference in value under $30,000"], [], "", "<$30,000", "", [], ""⟩,
        ⟨.permission, "parties", "share cost of conducting appraisal", ["mutually acceptable appraiser identified"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s374_314 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.power, "Department of Transportation", "require applicant to submit traffic impact analysis", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [], true⟩,
    ⟨⟨x29, "2/a", some 2⟩, [⟨.prohibition, "Department of Transportation", "require traffic impact analysis", ["average daily volume is 400 or fewer trips"], [], "", "<=400 trips", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x29, "2/b/A", some 4⟩, [⟨.prohibition, "Department of Transportation", "require traffic impact analysis", ["401-1000 trips", "two-lane highway under 5,000 AADT"], [], "", "401-1000 trips; <5000 AADT", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/b/B", some 5⟩, [⟨.prohibition, "Department of Transportation", "require traffic impact analysis", ["401-1000 trips", "three-lane highway under 15,000 AADT"], [], "", "401-1000 trips; <15000 AADT", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/b/C", some 6⟩, [⟨.prohibition, "Department of Transportation", "require traffic impact analysis", ["401-1000 trips", "four-lane highway under 10,000 AADT"], [], "", "401-1000 trips; <10000 AADT", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/b/D", some 7⟩, [⟨.prohibition, "Department of Transportation", "require traffic impact analysis", ["401-1000 trips", "five-lane highway under 25,000 AADT"], [], "", "401-1000 trips; <25000 AADT", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 8⟩, [⟨.procedure, "department", "determine property average daily trips by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 9⟩, [⟨.procedure, "department or applicant", "determine annual average daily traffic from volume tables", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "post transportation volume tables on website", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s374_315 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.duty, "applicant", "perform construction under supervision at own expense", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "applicant", "maintain completed approach road at own expense", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s374_317 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.duty, "abutting property owner", "maintain approach road at own expense", [], [], "", "", "from highway edge to property line", [], ""⟩,
        ⟨.duty, "abutting property owner", "maintain approach road on owner property", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s374_320 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.duty, "Department or county governing body", "remove, reconstruct or repair noncomplying installation", [], [], "after 30 days written notice", "", "", [], ""⟩,
        ⟨.power, "state or county", "recover removal or repair expenses in court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [], true⟩,
    ⟨⟨x32, "2/a", some 2⟩, [⟨.power, "department or county governing body", "order hazard removed, repaired or maintained", ["traffic or pedestrian imminent danger"], [], "within 24 hours of notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2/b", some 3⟩, [⟨.power, "department or county governing body", "remove hazard and recover expenses in court", ["hazard not removed within time set"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s374_325 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [], true⟩,
    ⟨⟨x33, "1", some 0⟩, [⟨.effect, "ORS 374.305 to 374.325", "does not affect ORS 758.010 and 758.020 powers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [⟨.effect, "ORS 374.305 to 374.325", "does not grant highway right-of-way construction rights", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s374_326 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.duty, "Department of Transportation", "work collaboratively with highway users on barriers", [], [], "", "", "two-lane segments of state highways", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [⟨.definition, "highway users", "freight representatives, automobile users, and local government", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s374_328 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [⟨.duty, "Oregon Transportation Commission", "periodically review state highway classifications", [], [], "not less often than every 6 years", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s374_329 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [⟨.power, "department and city", "enter agreement transferring highway segment jurisdiction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 1⟩, [⟨.power, "department", "agree to provide annual highway funds to city", [], [], "", "", "State Highway Fund", [], ""⟩], true⟩,
    ⟨⟨x36, "3", some 2⟩, [⟨.duty, "agreement", "contain provisions protecting freight movement", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "city", "may take emergency safety or weight action", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s374_330 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [⟨.exemption, "approach road, structure or facility", "unaffected by 1957 amendments and 374.309", ["placed on highway before August 20, 1957"], [], "before August 20, 1957", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/a", some 2⟩, [⟨.exemption, "approach road, structure or facility", "unaffected by 1967 amendments and 374.309", ["placed on highway before September 13, 1967"], [], "before September 13, 1967", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/b", some 3⟩, [⟨.effect, "private road crossings authorized by PUC", "subject to ORS 374.302 to 374.334", [], ["paragraph (a)"], "after September 13, 1967", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3]⟩

noncomputable def c_s374_331 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [⟨.definition, "facility plan", "includes interchange area, corridor, refinement, access plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [⟨.duty, "department or planner", "include methodology balancing economic and safety objectives", [], [], "", "", "facility plan and strategy", [], ""⟩], true⟩,
    ⟨⟨x38, "3", some 2⟩, [], true⟩,
    ⟨⟨x38, "3/a", some 3⟩, [⟨.duty, "department and local governments", "determine road locations by agreement and document", [], [], "", "", "area in facility plan", [], ""⟩], true⟩,
    ⟨⟨x38, "3/b", some 4⟩, [⟨.duty, "department", "develop key principles to evaluate access", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3/b/A", some 5⟩, [⟨.duty, "department", "weigh project benefits against local plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3/b/B", some 6⟩, [⟨.duty, "department", "weigh project benefits against economic objectives", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3/c", some 7⟩, [⟨.duty, "department", "include key principles for managing access", ["plan modifies, relocates or closes approaches"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3/d", some 8⟩, [⟨.duty, "department", "include implementation timeline in facility plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3/e", some 9⟩, [⟨.duty, "department", "include long term safety and operational needs", [], [], "", "", "facility plan", [], ""⟩], true⟩,
    ⟨⟨x38, "3/f/A", some 11⟩, [], true⟩,
    ⟨⟨x38, "3/f/A/i", some 12⟩, [⟨.right, "affected real property owner", "request review via collaborative discussion", [], [], "before plan adopted or finalized", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3/f/A/ii", some 13⟩, [⟨.right, "affected real property owner", "request review through dispute review board", [], [], "before plan adopted or finalized", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3/f/B", some 14⟩, [⟨.effect, "board recommendation", "not appealable land use decision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "4", some 15⟩, [⟨.duty, "department", "provide notice by mail and hearing opportunity", [], [], "prior to adopting key principles", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "5", some 16⟩, [⟨.duty, "department and local governments", "adopt key principles for facility plan", [], [], "20 days after notice sent", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s374_334 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [], true⟩,
    ⟨⟨x39, "1/a", some 1⟩, [⟨.definition, "access management strategy", "project delivery strategy identifying approach locations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "1/b", some 2⟩, [⟨.definition, "project", "highway improvement or modernization project in STIP", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 3⟩, [], true⟩,
    ⟨⟨x39, "2/a", some 4⟩, [⟨.duty, "department", "engage affected owners establishing methodology", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2/b", some 5⟩, [⟨.duty, "department", "engage affected owners when acquiring access rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "3", some 6⟩, [], true⟩,
    ⟨⟨x39, "3/a", some 7⟩, [⟨.right, "affected real property owner", "request methodology review via collaborative discussion", [], [], "within 21 days after finalization", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "3/b", some 8⟩, [⟨.right, "affected real property owner", "request methodology review through dispute board", [], [], "within 21 days after finalization", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "4", some 9⟩, [⟨.duty, "department", "identify location of affected private approaches", ["facility plan created for project"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "5", some 10⟩, [], true⟩,
    ⟨⟨x39, "5/a", some 11⟩, [⟨.duty, "department", "work with locals and owners identifying deficiencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "5/b", some 12⟩, [⟨.duty, "department", "work with locals and owners establishing vision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "6", some 13⟩, [], true⟩,
    ⟨⟨x39, "6/a", some 14⟩, [⟨.duty, "department and local governments", "keep road locations consistent or agree collaboratively", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "6/b", some 15⟩, [⟨.duty, "department", "determine private approach locations with owners", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s374_335 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "", none⟩, [⟨.exemption, "motor vehicle operator", "specified statutes and chapter 825 do not apply", ["vehicle operated across highway within 1200 feet", "under permit, authorized, tractor or implement"], [], "", "not more than 1,200 feet", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1", some 0⟩, [], true⟩,
    ⟨⟨x40, "2", some 1⟩, [], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s374_340 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "", none⟩, [⟨.right, "landowner on both road sides", "privilege of making cattle crossing under road", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "landowner on both road sides", "install crossing pursuant to ORS 374.302-374.334", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s374_345 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "", none⟩, [⟨.power, "Department of Transportation", "adopt rules regulating approach turning restrictions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s374_350 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "", none⟩, [⟨.duty, "Department of Transportation", "establish access decision appeal process", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s374_355 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "", none⟩, [⟨.establishment, "legislature", "set of dispute resolution procedures created", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "1", some 0⟩, [⟨.right, "applicant or permit holder", "appeal decision and request contested case hearing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "2", some 1⟩, [], true⟩,
    ⟨⟨x44, "2/a", some 2⟩, [⟨.permission, "applicant or permit holder", "request collaborative discussion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "2/b", some 3⟩, [⟨.permission, "applicant or permit holder", "request review by dispute review board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "2/c", some 4⟩, [⟨.permission, "applicant or permit holder", "request both collaborative discussion and board review", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "3", some 5⟩, [⟨.effect, "dispute resolution time", "in addition to 120 days deadline", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "4/a", some 7⟩, [⟨.duty, "department", "conduct collaborative discussion within 45 days", [], ["parties agree to longer time"], "within 45 days of request", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "4/b", some 8⟩, [⟨.duty, "department", "conduct dispute review within 45 days", [], ["parties agree to longer time"], "within 45 days of request", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "5", some 9⟩, [⟨.effect, "request for dispute resolution", "stays deadline for contested case decision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "6", some 10⟩, [⟨.duty, "Director of Transportation", "issue written decision on collaborative agreement", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "written decision on agreement", "binding on department and applicant or holder", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "7", some 11⟩, [⟨.effect, "dispute resolution decision", "is settlement offer and not appealable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "8", some 12⟩, [⟨.power, "department", "adopt rules for dispute resolution procedures", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s374_360 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "1", some 0⟩, [⟨.duty, "Department of Transportation", "appoint Access Management Dispute Review Board", ["review requested under ORS 374.355"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x45, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x45, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x45, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x45, "2", some 5⟩, [⟨.duty, "Access Management Dispute Review Board", "consider information and notify director and applicant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "3", some 6⟩, [⟨.power, "director", "review findings and decide on original decision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "4", some 7⟩, [⟨.duty, "director", "notify applicant or permit holder in writing", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s374_405 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "", none⟩, [⟨.prohibition, "abutting real property", "no access rights accrue from abutting highway", ["highway constructed on right-of-way acquired post-1951"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s374_410 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "", none⟩, [⟨.duty, "Department of Transportation", "prescribe and define right of access", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s374_415 : Coverage :=
  ⟨x48, [
    ⟨⟨x48, "", none⟩, [⟨.power, "Department of Transportation", "commence suit to enjoin unauthorized highway access", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s374_420 : Coverage :=
  ⟨x49, [
    ⟨⟨x49, "1", some 0⟩, [⟨.power, "county court or commissioners", "acquire property or easements for throughway", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "2", some 1⟩, [⟨.prohibition, "real property", "no throughway rights accrue merely by abutting", ["right of way acquired after 1965"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "3", some 2⟩, [⟨.definition, "Throughway", "county road designated by resolution as throughway", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s374_425 : Coverage :=
  ⟨x50, [
    ⟨⟨x50, "", none⟩, [⟨.power, "county court or commissioners", "prescribe access rights for throughway right-of-way", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s374_430 : Coverage :=
  ⟨x51, [
    ⟨⟨x51, "", none⟩, [⟨.power, "county court or commissioners", "commence suit enjoining unauthorized throughway access", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s374_990 : Coverage :=
  ⟨x52, [
    ⟨⟨x52, "", none⟩, [⟨.penalty, "violator", "misdemeanor", ["violating ORS 374.305 or designated rules"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s374_005, c_s374_010, c_s374_015, c_s374_020, c_s374_025, c_s374_030, c_s374_035, c_s374_040, c_s374_045, c_s374_050, c_s374_055, c_s374_060, c_s374_065, c_s374_070, c_s374_075, c_s374_080, c_s374_085, c_s374_090, c_s374_095, c_s374_300, c_s374_302, c_s374_305, c_s374_307, c_s374_308, c_s374_309, c_s374_310, c_s374_311, c_s374_312, c_s374_313, c_s374_314, c_s374_315, c_s374_317, c_s374_320, c_s374_325, c_s374_326, c_s374_328, c_s374_329, c_s374_330, c_s374_331, c_s374_334, c_s374_335, c_s374_340, c_s374_345, c_s374_350, c_s374_355, c_s374_360, c_s374_405, c_s374_410, c_s374_415, c_s374_420, c_s374_425, c_s374_430, c_s374_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s374_005, c_s374_010, c_s374_015, c_s374_020, c_s374_025, c_s374_030, c_s374_035, c_s374_040, c_s374_045, c_s374_050, c_s374_055, c_s374_060, c_s374_065, c_s374_070, c_s374_075, c_s374_080, c_s374_085, c_s374_090, c_s374_095, c_s374_300, c_s374_302, c_s374_305, c_s374_307, c_s374_308, c_s374_309, c_s374_310, c_s374_311, c_s374_312, c_s374_313, c_s374_314, c_s374_315, c_s374_317, c_s374_320, c_s374_325, c_s374_326, c_s374_328, c_s374_329, c_s374_330, c_s374_331, c_s374_334, c_s374_335, c_s374_340, c_s374_345, c_s374_350, c_s374_355, c_s374_360, c_s374_405, c_s374_410, c_s374_415, c_s374_420, c_s374_425, c_s374_430].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s374_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T374.N0
