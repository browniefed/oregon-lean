import UsLaw.Kernel.Norm
import States.OR.Code.T601.S0

namespace States.OR.Rules.Code.T601.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T601.«s601.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T601.«s601.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T601.«s601.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T601.«s601.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T601.«s601.050»
noncomputable abbrev x5 : Sec := States.OR.Code.T601.«s601.060»
noncomputable abbrev x6 : Sec := States.OR.Code.T601.«s601.070»
noncomputable abbrev x7 : Sec := States.OR.Code.T601.«s601.080»
noncomputable abbrev x8 : Sec := States.OR.Code.T601.«s601.090»
noncomputable abbrev x9 : Sec := States.OR.Code.T601.«s601.100»
noncomputable abbrev x10 : Sec := States.OR.Code.T601.«s601.110»
noncomputable abbrev x11 : Sec := States.OR.Code.T601.«s601.120»
noncomputable abbrev x12 : Sec := States.OR.Code.T601.«s601.130»
noncomputable abbrev x13 : Sec := States.OR.Code.T601.«s601.140»
noncomputable abbrev x14 : Sec := States.OR.Code.T601.«s601.990»

noncomputable def c_s601_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.definition, "department", "State Department of Agriculture", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s601_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.effect, "person obtaining dead animals or parts", "deemed engaged in animal disposal business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [], true⟩,
    ⟨⟨x1, "2/a", some 2⟩, [⟨.exemption, "human consumption slaughtering or scientific dissection", "ORS 601.010 to 601.130", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 3⟩, [⟨.exemption, "small animal disposal in regular garbage business", "ORS 601.010 to 601.130", [], [], "", "", "cities and towns", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s601_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.duty, "person disposing of animal bodies", "procure license from department", [], [], "before engaging in business", "", "", [], ""⟩,
        ⟨.effect, "animal disposal license", "expires June 30 or rule date", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s601_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "applicant for disposal license", "file application with department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "applicant", "pay $50 license fee", [], [], "at time of filing", "$50", "", [], ""⟩,
        ⟨.duty, "department", "remit fees to State Treasurer", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "State Treasurer", "place fees in Service Fund", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s601_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "State Department of Agriculture", "inspect applicant's proposed place of business", [], [], "immediately upon receiving application", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.procedure, "department", "ascertain applicant is responsible and suitable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.procedure, "department", "ascertain place is suitable and sanitary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/c", some 3⟩, [⟨.procedure, "department", "ascertain place conforms to department rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 4⟩, [⟨.duty, "department", "issue disposal license", ["applicant meets requirements"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s601_060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.effect, "licenses under 601.050 or 601.080", "nontransferable and limited to one place", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "licensee operating multiple places", "obtain separate license for each", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s601_070 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.power, "department", "revoke or refuse to issue license", ["licensee or applicant violates requirements"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s601_080 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "person transporting dead animals for hire", "obtain conveyance license from department", [], ["holding animal disposal license"], "before transporting", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.duty, "applicant for conveyance license", "pay $10 annual fee per conveyance", [], [], "", "$10 per year", "", [], ""⟩,
        ⟨.effect, "conveyance license", "expires June 30 or rule date", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "applicant", "apply on department forms", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s601_090 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], true⟩,
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "person in animal disposal business", "maintain sanitary buildings with drained concrete floors", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "person in animal disposal business", "construct buildings fly-tight and rodent-proof", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "person in animal disposal business", "situate place without interfering with enjoyment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.duty, "person in animal disposal business", "use airtight rendering vats with vented steam", ["disposing by rendering"], [], "", "", "", [], ""⟩,
        ⟨.duty, "person in animal disposal business", "release steam without creating nuisance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 3⟩, [⟨.duty, "person in animal disposal business", "store, skin, and dismember within building", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 4⟩, [⟨.prohibition, "person in animal disposal business", "skin, butcher, or dismember elsewhere", [], [], "", "", "place where disposal is completed", [], ""⟩], true⟩,
    ⟨⟨x8, "6", some 5⟩, [⟨.duty, "person in animal disposal business", "burn dead animals without interfering with enjoyment", ["disposing by burning"], [], "", "", "", [], ""⟩,
        ⟨.duty, "person in animal disposal business", "bury unconsumed parts under section or directions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "7", some 6⟩, [⟨.duty, "person in animal disposal business", "bury animal at least four feet deep", ["disposing by burying"], [], "", "at least four feet", "", [], ""⟩,
        ⟨.duty, "person in animal disposal business", "cover buried animal with quicklime and earth", [], [], "", "at least four feet earth", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s601_100 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "licensees under 601.050 or 601.080", "transport animal bodies in covered watertight conveyance", [], ["subsection (3)"], "", "", "", [], ""⟩,
        ⟨.prohibition, "licensees under 601.050 or 601.080", "remove bodies from conveyance except at destination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.power, "licensees under 601.050 or 601.080", "establish refrigerated assembly plant", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "licensees under 601.050 or 601.080", "keep assembly plant sanitary under department regulations", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "licensees under 601.050 or 601.080", "pay $10 annual assembly plant fee", [], [], "", "$10 annual fee", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.permission, "licensee", "transport large unobnoxious bodies in open conveyance", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "licensee", "suitably cover and conceal body", ["transported in open conveyance"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 3⟩, [⟨.duty, "person transporting offal or parts", "use tight covers and keep containers sanitary", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s601_110 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.power, "State Department of Agriculture", "inspect licensed place or conveyance", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Department of Agriculture", "inspect each disposal place annually", [], [], "at least once per license year", "", "", [], ""⟩,
        ⟨.right, "authorized department personnel", "free access to all licensed premises", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s601_120 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.power, "State Department of Agriculture", "administer and enforce ORS 601.010 to 601.130", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Department of Agriculture", "make and enforce rules and regulations", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Department of Agriculture", "publish rules and regulations in pamphlet form", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s601_130 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.effect, "justice, municipal, and circuit courts", "concurrent jurisdiction over ORS 601.010 to 601.130", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.power, "circuit court", "restrain violations of ORS 601.010 to 601.130", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "district attorney or Attorney General", "represent department in suit", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s601_140 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.prohibition, "person", "leave domestic animal carcass unburned or unburied", [], [], "longer than 15 hours", "", "near dwelling or stream", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s601_990 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.penalty, "violator of ORS 601.010 to 601.130", "Class B violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.penalty, "violator of ORS 601.140", "Class D violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s601_010, c_s601_020, c_s601_030, c_s601_040, c_s601_050, c_s601_060, c_s601_070, c_s601_080, c_s601_090, c_s601_100, c_s601_110, c_s601_120, c_s601_130, c_s601_140, c_s601_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s601_010, c_s601_020, c_s601_030, c_s601_040, c_s601_050, c_s601_060, c_s601_070, c_s601_080, c_s601_090, c_s601_100, c_s601_110, c_s601_120, c_s601_130, c_s601_140, c_s601_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T601.N0
