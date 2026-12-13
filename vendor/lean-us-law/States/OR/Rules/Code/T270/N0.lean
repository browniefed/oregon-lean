import UsLaw.Kernel.Norm
import States.OR.Code.T270.S0

namespace States.OR.Rules.Code.T270.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T270.«s270.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T270.«s270.010»
noncomputable abbrev x2 : Sec := States.OR.Code.T270.«s270.015»
noncomputable abbrev x3 : Sec := States.OR.Code.T270.«s270.020»
noncomputable abbrev x4 : Sec := States.OR.Code.T270.«s270.025»
noncomputable abbrev x5 : Sec := States.OR.Code.T270.«s270.030»
noncomputable abbrev x6 : Sec := States.OR.Code.T270.«s270.100»
noncomputable abbrev x7 : Sec := States.OR.Code.T270.«s270.105»
noncomputable abbrev x8 : Sec := States.OR.Code.T270.«s270.110»
noncomputable abbrev x9 : Sec := States.OR.Code.T270.«s270.120»
noncomputable abbrev x10 : Sec := States.OR.Code.T270.«s270.130»
noncomputable abbrev x11 : Sec := States.OR.Code.T270.«s270.135»
noncomputable abbrev x12 : Sec := States.OR.Code.T270.«s270.140»
noncomputable abbrev x13 : Sec := States.OR.Code.T270.«s270.150»
noncomputable abbrev x14 : Sec := States.OR.Code.T270.«s270.155»
noncomputable abbrev x15 : Sec := States.OR.Code.T270.«s270.165»
noncomputable abbrev x16 : Sec := States.OR.Code.T270.«s270.180»
noncomputable abbrev x17 : Sec := States.OR.Code.T270.«s270.190»

noncomputable def c_s270_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Department", "Oregon Department of Administrative Services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Improvements", "structures on state-owned real property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "Real property", "real property with improvements thereon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "Rural community", "unincorporated community with dwellings and uses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.definition, "Surplus real property", "state-owned real property surplus to need", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 5⟩, [⟨.definition, "Urban growth boundary", "meaning given in ORS 197.015", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 6⟩, [⟨.definition, "Urban reserve", "land designated under ORS 197A.245", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8", some 7⟩, [⟨.definition, "Urban unincorporated community", "meaning given in ORS 197.015", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s270_010 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.purpose, "State of Oregon", "hold no more real property necessary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [], true⟩,
    ⟨⟨x1, "2/a", some 2⟩, [⟨.right, "lessee of the land", "first refusal to purchase property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x1, "2/b/A", some 4⟩, [⟨.right, "adjacent landowners", "second priority refusal to purchase", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b/B", some 5⟩, [⟨.right, "residents within region", "third priority refusal to purchase", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b/C", some 6⟩, [⟨.right, "persons outside region", "fourth priority refusal to purchase", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s270_015 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.effect, "statutory power", "vested in State and self-operating", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.duty, "state", "act through board, commission or agency", [], [], "", "", "", [], ""⟩,
        ⟨.power, "state or agency", "provide necessary rules", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s270_020 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.duty, "state agency", "hold land title in state's name", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s270_025 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.power, "State of Oregon", "enter transmission line agreements with US", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "transmission line agreement", "shall not affect private constitutional rights", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s270_030 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.power, "state agency", "transfer real property to Indian tribe", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.power, "agency", "convey mineral and geothermal resource rights", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s270_100 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1/a", some 1⟩, [⟨.duty, "state agency", "report intended sale or transfer to department", [], [], "before offering real property for sale", "", "", [], ""⟩,
        ⟨.duty, "department or designee", "notify other state agencies of intended sale", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b/A", some 3⟩, [⟨.duty, "department", "give first opportunity after agencies to entities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b/A/i", some 4⟩, [], true⟩,
    ⟨⟨x6, "1/b/A/i/I", some 5⟩, [], true⟩,
    ⟨⟨x6, "1/b/A/i/II", some 6⟩, [], true⟩,
    ⟨⟨x6, "1/b/A/ii", some 7⟩, [], true⟩,
    ⟨⟨x6, "1/b/B", some 8⟩, [⟨.power, "state agency", "require public purpose and prohibit resale", [], [], "", "", "political subdivision sales or transfers", [], ""⟩], true⟩,
    ⟨⟨x6, "1/c", some 9⟩, [⟨.duty, "state agency", "cause real property appraisal under department rules", ["property not disposed under (a)/(b)"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "state agency", "sell property exceeding $5,000 without notice", [], ["ORS 273.825"], "", "exceeding $5,000", "private person sales", [], ""⟩], true⟩,
    ⟨⟨x6, "1/d", some 12⟩, [⟨.duty, "department", "adopt rules to carry out section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 13⟩, [⟨.duty, "state agency", "report intended property acquisition to department", [], ["specified highway, park, campus exceptions"], "before acquiring real property", "", "", [], ""⟩,
        ⟨.duty, "department", "notify other agencies owning land of acquisition", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "state agency", "acquire real property consistent with law", ["no other agency desires sale/transfer"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 14⟩, [⟨.duty, "state agency", "secure department approval before terminal disposition", [], [], "before terminal disposition", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 15⟩, [], true⟩,
    ⟨⟨x6, "4/a", some 16⟩, [⟨.exemption, "property controlled by Fish and Wildlife", "exempt from subsection (3) terminal disposition approval", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/b", some 17⟩, [⟨.exemption, "state forestlands", "exempt from subsection (3) terminal disposition approval", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/c", some 18⟩, [⟨.exemption, "property controlled by Transportation", "exempt from subsection (3) terminal disposition approval", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/d", some 19⟩, [⟨.exemption, "property controlled by State Lands", "exempt from subsection (3) terminal disposition approval", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/e", some 20⟩, [⟨.exemption, "property controlled by public universities", "exempt from subsection (3) terminal disposition approval", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/f", some 21⟩, [⟨.exemption, "property controlled by legislative branch", "exempt from subsection (3) terminal disposition approval", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/g", some 22⟩, [⟨.exemption, "property controlled by judicial branch", "exempt from subsection (3) terminal disposition approval", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/h", some 23⟩, [⟨.exemption, "property controlled by Parks and Recreation", "exempt from subsection (3) terminal disposition approval", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 24⟩, [⟨.duty, "state agency", "obtain department prior approval", ["terminal disposition below fair market value"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6", some 25⟩, [], true⟩,
    ⟨⟨x6, "6/a", some 26⟩, [⟨.exemption, "Department of Veterans' Affairs acquisitions/sales", "exempt from specified state property statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6/b", some 27⟩, [⟨.exemption, "Housing and Community Services transactions", "exempt from specified state property statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6/c", some 28⟩, [⟨.exemption, "OHA or DHS acquisitions/sales", "exempt from specified state property statutes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28]⟩

noncomputable def c_s270_105 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [], true⟩,
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "disposing agency", "consider values including habitat and access", [], [], "before terminal disposition", "value $100,000 or less", "disposition to non-state agency", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.duty, "disposing agency", "invite public comment and consider values", [], [], "before terminal disposition", "value greater than $100,000", "disposition to non-state agency", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s270_110 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [⟨.permission, "state or agency", "sell, exchange, convey or lease property", [], ["subsection (2)"], "", "not exceeding 99 years", "", [], ""⟩,
        ⟨.effect, "consideration for transfer or lease", "may be cash or real property", [], ["exchanging real property"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x8, "1/b/A", some 3⟩, [⟨.duty, "state or agency", "offer real property for sale", ["conditions in 1/b/A to 1/b/C met"], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b/B", some 4⟩, [], true⟩,
    ⟨⟨x8, "1/b/C", some 5⟩, [], true⟩,
    ⟨⟨x8, "1/c", some 6⟩, [⟨.exemption, "Transportation or State Lands", "exempt from paragraph (b) sale requirement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/d", some 7⟩, [⟨.other, "state", "authority to relinquish title not limited", [], [], "", "", "pursuant to ORS 458.445", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 8⟩, [⟨.procedure, "state or agency", "file complaint in circuit court", ["burial ground property with restricted use"], [], "", "", "", [], ""⟩,
        ⟨.effect, "resolution", "prima facie evidence of public interest", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "circuit court", "determine judgment considering restrictions and resolution", [], [], "", "", "burial ground property", [], ""⟩,
        ⟨.prohibition, "court or party", "recover costs or disbursements against defendant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 9⟩, [⟨.power, "state", "lease property not yet owned", [], [], "", "", "conditioned upon subsequent acquisition", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 10⟩, [⟨.duty, "state agency", "secure advance department lease approval", [], ["subsections 4/a to 4/d"], "", "lease exceeding 5 years", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4/a", some 11⟩, [⟨.exemption, "leases by Department of Aviation", "exempt from department approval", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4/b", some 12⟩, [⟨.exemption, "leases of state forestlands", "exempt from department approval", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4/c", some 13⟩, [⟨.exemption, "leases by State Lands, Transportation, universities", "exempt from department approval", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4/d", some 14⟩, [⟨.exemption, "leases by legislative or judicial branches", "exempt from department approval", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s270_120 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.establishment, "advisory committee", "advises department on state property functions", [], [], "", "7 members", "", [], ""⟩,
        ⟨.power, "Governor", "appoint seven advisory committee members", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.effect, "advisory committee", "composition specified by statutory criteria", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.power, "advisory committee", "meet, elect officers and make rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 3⟩, [⟨.right, "non-legislator committee members", "compensation under ORS 292.495", [], [], "", "", "", [], ""⟩,
        ⟨.right, "legislator committee members", "compensation and reimbursement under ORS 171.072", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5", some 4⟩, [⟨.appropriation, "department appropriated funds", "pay expenses of advisory committee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "6/a", some 6⟩, [⟨.duty, "advisory committee", "advise department on property transactions", [], [], "", "valued at $100,000 or more", "", [], ""⟩], true⟩,
    ⟨⟨x9, "6/b", some 7⟩, [⟨.power, "department", "request committee advice on smaller transactions", [], [], "", "valued less than $100,000", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 6, some 7]⟩

noncomputable def c_s270_130 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.duty, "state agency", "publish notice of proposed sale", [], [], "weekly for three successive weeks", "", "", [], ""⟩,
        ⟨.duty, "state agency", "include property description and asking price", [], [], "", "", "", [], ""⟩,
        ⟨.power, "state agency", "reserve right to accept/reject proposals", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s270_135 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.effect, "state agency decision on proposal", "final, conclusive and not court-reviewable", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s270_140 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.power, "state agency", "offer property for sale appropriately", ["prior statutes met", "no proposal received"], [], "within 18 months after notice completion", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.prohibition, "state agency", "resume sale without renewed compliance", ["efforts discontinued for 12+ months"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.power, "department", "adopt rules to carry out section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s270_150 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.appropriation, "department", "credit sale proceeds to specified accounts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.appropriation, "state agency", "credit sale proceeds to cultural account", [], [], "", "", "", [], ""⟩,
        ⟨.right, "state agency", "retain selling costs and original cost", ["proceeds credited to cultural account"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.appropriation, "department", "deposit surplus lease revenue to operating fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 3⟩, [⟨.power, "agency", "negotiate to apply proceeds to acquisition", [], [], "", "", "surplus real property", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s270_155 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.power, "department", "undertake management of state agency property", [], [], "", "", "pursuant to ORS 190.110 agreement", [], ""⟩,
        ⟨.duty, "state agency", "reimburse department costs under agreement terms", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s270_165 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.power, "department", "grant easement or right of way", ["in the public interest"], [], "", "", "property under its control", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s270_180 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "department", "maintain inventory and classify state-owned property", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "establish property management categories", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "land owning agencies", "provide status information requested by department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.duty, "state agency", "submit updated surplus property inventory", [], [], "on or before October 1 even-years", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [⟨.power, "department", "apportion inventory maintenance costs to agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 5⟩, [⟨.appropriation, "apportioned contributions", "continuously appropriated to department for inventory costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 6⟩, [⟨.duty, "department", "adopt rules assessing agencies for program administration", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 5, some 6]⟩

noncomputable def c_s270_190 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.duty, "department", "transfer unexpended rental/lease revenue to fund", [], [], "at end of each biennium", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s270_005, c_s270_010, c_s270_015, c_s270_020, c_s270_025, c_s270_030, c_s270_100, c_s270_105, c_s270_110, c_s270_120, c_s270_130, c_s270_135, c_s270_140, c_s270_150, c_s270_155, c_s270_165, c_s270_180, c_s270_190]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s270_005, c_s270_010, c_s270_015, c_s270_020, c_s270_025, c_s270_030, c_s270_100, c_s270_105, c_s270_110, c_s270_120, c_s270_130, c_s270_135, c_s270_140, c_s270_150, c_s270_155, c_s270_165, c_s270_180, c_s270_190].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T270.N0
