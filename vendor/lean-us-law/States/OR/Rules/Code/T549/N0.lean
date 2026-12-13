import UsLaw.Kernel.Norm
import States.OR.Code.T549.S0

namespace States.OR.Rules.Code.T549.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T549.«s549.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T549.«s549.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T549.«s549.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T549.«s549.110»
noncomputable abbrev x4 : Sec := States.OR.Code.T549.«s549.120»
noncomputable abbrev x5 : Sec := States.OR.Code.T549.«s549.130»
noncomputable abbrev x6 : Sec := States.OR.Code.T549.«s549.140»
noncomputable abbrev x7 : Sec := States.OR.Code.T549.«s549.150»
noncomputable abbrev x8 : Sec := States.OR.Code.T549.«s549.160»
noncomputable abbrev x9 : Sec := States.OR.Code.T549.«s549.170»
noncomputable abbrev x10 : Sec := States.OR.Code.T549.«s549.180»
noncomputable abbrev x11 : Sec := States.OR.Code.T549.«s549.190»
noncomputable abbrev x12 : Sec := States.OR.Code.T549.«s549.310»
noncomputable abbrev x13 : Sec := States.OR.Code.T549.«s549.320»
noncomputable abbrev x14 : Sec := States.OR.Code.T549.«s549.330»
noncomputable abbrev x15 : Sec := States.OR.Code.T549.«s549.340»
noncomputable abbrev x16 : Sec := States.OR.Code.T549.«s549.350»
noncomputable abbrev x17 : Sec := States.OR.Code.T549.«s549.360»
noncomputable abbrev x18 : Sec := States.OR.Code.T549.«s549.370»
noncomputable abbrev x19 : Sec := States.OR.Code.T549.«s549.380»
noncomputable abbrev x20 : Sec := States.OR.Code.T549.«s549.390»
noncomputable abbrev x21 : Sec := States.OR.Code.T549.«s549.400»
noncomputable abbrev x22 : Sec := States.OR.Code.T549.«s549.510»
noncomputable abbrev x23 : Sec := States.OR.Code.T549.«s549.520»
noncomputable abbrev x24 : Sec := States.OR.Code.T549.«s549.530»
noncomputable abbrev x25 : Sec := States.OR.Code.T549.«s549.540»
noncomputable abbrev x26 : Sec := States.OR.Code.T549.«s549.605»
noncomputable abbrev x27 : Sec := States.OR.Code.T549.«s549.610»
noncomputable abbrev x28 : Sec := States.OR.Code.T549.«s549.615»
noncomputable abbrev x29 : Sec := States.OR.Code.T549.«s549.620»
noncomputable abbrev x30 : Sec := States.OR.Code.T549.«s549.625»
noncomputable abbrev x31 : Sec := States.OR.Code.T549.«s549.630»
noncomputable abbrev x32 : Sec := States.OR.Code.T549.«s549.635»
noncomputable abbrev x33 : Sec := States.OR.Code.T549.«s549.640»
noncomputable abbrev x34 : Sec := States.OR.Code.T549.«s549.645»
noncomputable abbrev x35 : Sec := States.OR.Code.T549.«s549.710»
noncomputable abbrev x36 : Sec := States.OR.Code.T549.«s549.720»
noncomputable abbrev x37 : Sec := States.OR.Code.T549.«s549.730»
noncomputable abbrev x38 : Sec := States.OR.Code.T549.«s549.990»

noncomputable def c_s549_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Federal agency", "United States, President, or authorized agency", [], [], "", "", "ORS 549.020 and 549.030", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Board of commissioners", "county governing body", [], [], "", "", "ORS 549.020 and 549.030", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "Contract", "contracts, agreements, or federal agency commitments", [], [], "", "", "ORS 549.020 and 549.030", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "Flood control project", "plan for controlling floodwaters or protection", [], [], "", "", "ORS 549.020 and 549.030", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s549_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.power, "county", "contract with federal agency for flood control", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s549_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.power, "two or more counties", "contract jointly or severally with federal agency", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s549_110 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.power, "person or city", "apply to county court for drainage privilege", ["adjacent owners object to drainage"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.power, "person or municipal corporation", "apply to county court to alter stream", ["land injured by floodwaters"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s549_120 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.duty, "county court", "appoint three householders as commission", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county court", "issue order directing commission meeting", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "commissioners", "subscribe to oath before meeting", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county court", "give notice of meeting to affected persons", [], [], "at least three days' notice", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s549_130 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.power, "commissioners", "administer oath to each other", ["authorized officer absent"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s549_140 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.duty, "commissioners", "locate ditch route or stream work", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "commissioners", "assess damages to landowner", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s549_150 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.duty, "commissioners", "consider benefits in assessing damages", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s549_160 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.duty, "commissioners", "report to county court at next session", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county court", "record report", ["court satisfied", "applicant pays costs"], [], "", "", "", [], ""⟩,
        ⟨.power, "applicant", "construct ditch or stream improvement", ["costs and damages paid"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s549_170 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.right, "aggrieved person", "appeal damage assessment to circuit court", [], [], "within 20 days", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s549_180 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.prohibition, "person", "tap or bring water into ditch", [], ["paying compensation and securing written permission"], "", "", "", [], ""⟩,
        ⟨.effect, "criminal penalty", "does not relieve defendant of civil liability", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s549_190 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.exemption, "mining, manufacturing, or watering towns", "not interfered with by drainage provisions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s549_310 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.effect, "ORS 549.320 to 549.400", "applies only west of Cascade Mountains", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "drainage ditch rights under other statutes", "not affected by ORS 549.320-549.400", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s549_320 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.power, "60 percent of contiguous landowners", "petition county court for drainage improvement", [], [], "", "60 percent or more", "", [], ""⟩,
        ⟨.duty, "county court", "ascertain and find if requisite signers signed", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s549_330 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.duty, "county court", "direct surveyor or engineer to make survey", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county court", "assess damages considering benefits", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county surveyor or engineer", "file plats, plans, estimates, damage assessments", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county court", "hold hearing with published notice", [], [], "30 to 60 days after filing; a:at least 10 days' notice", "", "", [], ""⟩,
        ⟨.power, "county court", "determine whether to grant petition", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s549_340 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.procedure, "county surveyor or engineer", "direct and supervise authorized improvement", [], [], "", "", "", [], ""⟩,
        ⟨.power, "landowner", "perform construction work at own expense", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county", "perform construction work", [], ["owner elects to perform"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s549_350 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.duty, "county surveyor or engineer", "file completion report with county clerk", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county court", "assess cost against land owner", [], [], "", "", "", [], ""⟩,
        ⟨.power, "county court", "record unpaid assessment in County Clerk Lien Record", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s549_360 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.permission, "county", "extend drainage across highway, railroad, or tramway", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "highway authority", "construct and maintain crossing at its expense", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "railroad or tramway owner", "construct and maintain crossing at its expense", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s549_370 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.duty, "county court member", "inspect improvements each fall", [], [], "fall of each year", "", "", [], ""⟩,
        ⟨.duty, "county court", "give written notice to noncompliant landowner", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county court", "order work and assess cost against land", ["owner fails to comply"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s549_380 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.duty, "county court", "declare condemnation intention by resolution", ["condemnation necessary"], [], "", "", "", [], ""⟩,
        ⟨.duty, "district attorney", "prosecute condemnation proceeding in court", ["unable to agree with owner"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "county", "follow corporate condemnation procedure", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "county", "need not tender compensation prior to taking", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s549_390 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.permission, "person aggrieved by order or assessment", "appeal to circuit court", [], [], "within 20 days from approval", "", "", [], ""⟩,
        ⟨.right, "person aggrieved by order or assessment", "appeal circuit court judgment to Court of Appeals", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s549_400 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.prohibition, "person", "dump rubbish in ditch, canal, or conduit", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "person", "befoul or pollute ditch, canal, or conduit", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s549_510 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.permission, "owners of other contiguous tracts", "attempt to agree with owner on repairs", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "owners of other contiguous tracts", "repair broken dike; recover expenses and costs", ["owner refuses to repair"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "action to recover expenses", "prosecuted by owners against delinquent party", [], [], "", "", "", [], ""⟩,
        ⟨.right, "any party to action", "jury trial", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s549_520 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.permission, "owners of contiguous tracts", "complain to county judge of neglect", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county judge", "examine premises after due notice", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county judge", "serve finding and direct repairs within time", ["judge makes required statutory findings"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s549_530 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.permission, "complainants", "enter premises and repair or rebuild dike", ["dike not repaired accordingly"], [], "", "", "", [], ""⟩,
        ⟨.right, "complainants", "recover value or cost of repair", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s549_540 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.exemption, "dikes constructed under agreement", "ORS 549.510 to 549.530 do not apply", ["agreement provides for maintenance"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s549_605 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [], true⟩,
    ⟨⟨x26, "1", some 0⟩, [⟨.definition, "Commission", "Water Resources Commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.definition, "Federal flood control projects", "authorized beneficial federal projects in state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [⟨.definition, "Federal government", "US or designated agency for flood control", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s549_610 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.duty, "Water Resources Commission", "carry out state participation in federal projects", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Water Resources Commission", "sign agreements; integrate features; relocate facilities", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "Water Resources Commission", "carry out work by contract or forces", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Water Resources Commission", "agree with public or other bodies", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Water Resources Commission", "comply with federal legislation and rules", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s549_615 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.power, "Water Resources Commission and agents", "enter upon lands to gather information", ["necessary for performance of duties"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s549_620 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.power, "Water Resources Commission", "acquire property by purchase, donation, condemnation", ["necessary to carry out ORS 549.610"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s549_625 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.power, "Water Resources Commission", "sell, donate, exchange, lease, grant easements", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Water Resources Commission", "execute and deliver instruments of conveyance", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "leases, deeds, and instruments", "contain reservations protecting state flood control interests", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s549_630 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.power, "Water Resources Commission", "operate and maintain completed flood control projects", [], [], "after completion or turnover", "", "", [], ""⟩,
        ⟨.power, "Water Resources Commission", "agree with public or other bodies", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s549_635 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.power, "Water Resources Commission", "enter into agreements for joint participation", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Water Resources Commission", "aid entity not meeting obligations satisfactorily", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s549_640 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [⟨.duty, "Water Resources Commission", "turn over received moneys to State Treasurer", [], ["ORS 536.500"], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "credit turned over moneys to General Fund", [], ["ORS 536.500"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s549_645 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [⟨.right, "plaintiff", "maintain suit against state through commission", [], ["contracts providing for arbitration under ORS"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s549_710 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [], true⟩,
    ⟨⟨x35, "1", some 0⟩, [⟨.power, "county court or commissioners", "survey, plan, and engage in projects", ["county population exceeds 50,000"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [⟨.power, "county court or commissioners", "contract and cooperate with public agencies", ["county population exceeds 50,000"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 2⟩, [⟨.power, "county court or commissioners", "provide lands, rights of way, operate projects", ["county population exceeds 50,000"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "4", some 3⟩, [⟨.power, "county court or commissioners", "remove or destroy drifts and drifting material", ["county population exceeds 50,000"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s549_720 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [], true⟩,
    ⟨⟨x36, "1", some 0⟩, [⟨.right, "county", "enter upon land for inspection and removal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 1⟩, [⟨.duty, "county", "give reasonable notice to salvable material owners", [], [], "", "", "", [], ""⟩,
        ⟨.power, "county", "dispose of unclaimed property by sale", [], [], "after 30 days", "", "", [], ""⟩,
        ⟨.duty, "county", "hold sale balance for owner for year", [], [], "one year", "", "", [], ""⟩,
        ⟨.duty, "county", "place unclaimed balance in county general fund", [], [], "after one year", "", "", [], ""⟩,
        ⟨.power, "county", "hold salvable material until removal reimbursed", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s549_730 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [⟨.power, "county court", "budget and appropriate from county general fund", [], [], "", "", "", [], ""⟩,
        ⟨.power, "county court", "set aside emergency fund from appropriation", [], [], "", "at most one-half of appropriation", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s549_990 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [⟨.penalty, "violator of ORS 549.180", "Class D violation; compelled to restore drainage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [⟨.penalty, "violator of ORS 549.400", "Class C misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s549_010, c_s549_020, c_s549_030, c_s549_110, c_s549_120, c_s549_130, c_s549_140, c_s549_150, c_s549_160, c_s549_170, c_s549_180, c_s549_190, c_s549_310, c_s549_320, c_s549_330, c_s549_340, c_s549_350, c_s549_360, c_s549_370, c_s549_380, c_s549_390, c_s549_400, c_s549_510, c_s549_520, c_s549_530, c_s549_540, c_s549_605, c_s549_610, c_s549_615, c_s549_620, c_s549_625, c_s549_630, c_s549_635, c_s549_640, c_s549_645, c_s549_710, c_s549_720, c_s549_730, c_s549_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s549_010, c_s549_020, c_s549_030, c_s549_110, c_s549_120, c_s549_130, c_s549_140, c_s549_150, c_s549_160, c_s549_170, c_s549_180, c_s549_190, c_s549_310, c_s549_320, c_s549_330, c_s549_340, c_s549_350, c_s549_360, c_s549_370, c_s549_380, c_s549_390, c_s549_400, c_s549_510, c_s549_520, c_s549_530, c_s549_540, c_s549_605, c_s549_610, c_s549_615, c_s549_620, c_s549_625, c_s549_630, c_s549_635, c_s549_640, c_s549_645, c_s549_710, c_s549_720, c_s549_730, c_s549_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T549.N0
