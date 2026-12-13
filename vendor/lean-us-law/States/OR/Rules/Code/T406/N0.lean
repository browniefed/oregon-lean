import UsLaw.Kernel.Norm
import States.OR.Code.T406.S0

namespace States.OR.Rules.Code.T406.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T406.«s406.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T406.«s406.010»
noncomputable abbrev x2 : Sec := States.OR.Code.T406.«s406.020»
noncomputable abbrev x3 : Sec := States.OR.Code.T406.«s406.030»
noncomputable abbrev x4 : Sec := States.OR.Code.T406.«s406.040»
noncomputable abbrev x5 : Sec := States.OR.Code.T406.«s406.050»
noncomputable abbrev x6 : Sec := States.OR.Code.T406.«s406.055»
noncomputable abbrev x7 : Sec := States.OR.Code.T406.«s406.060»
noncomputable abbrev x8 : Sec := States.OR.Code.T406.«s406.070»
noncomputable abbrev x9 : Sec := States.OR.Code.T406.«s406.072»
noncomputable abbrev x10 : Sec := States.OR.Code.T406.«s406.073»
noncomputable abbrev x11 : Sec := States.OR.Code.T406.«s406.074»
noncomputable abbrev x12 : Sec := States.OR.Code.T406.«s406.075»
noncomputable abbrev x13 : Sec := States.OR.Code.T406.«s406.076»
noncomputable abbrev x14 : Sec := States.OR.Code.T406.«s406.077»
noncomputable abbrev x15 : Sec := States.OR.Code.T406.«s406.079»
noncomputable abbrev x16 : Sec := States.OR.Code.T406.«s406.081»
noncomputable abbrev x17 : Sec := States.OR.Code.T406.«s406.082»
noncomputable abbrev x18 : Sec := States.OR.Code.T406.«s406.083»
noncomputable abbrev x19 : Sec := States.OR.Code.T406.«s406.085»
noncomputable abbrev x20 : Sec := States.OR.Code.T406.«s406.087»
noncomputable abbrev x21 : Sec := States.OR.Code.T406.«s406.090»
noncomputable abbrev x22 : Sec := States.OR.Code.T406.«s406.100»
noncomputable abbrev x23 : Sec := States.OR.Code.T406.«s406.110»
noncomputable abbrev x24 : Sec := States.OR.Code.T406.«s406.120»
noncomputable abbrev x25 : Sec := States.OR.Code.T406.«s406.130»
noncomputable abbrev x26 : Sec := States.OR.Code.T406.«s406.140»
noncomputable abbrev x27 : Sec := States.OR.Code.T406.«s406.141»
noncomputable abbrev x28 : Sec := States.OR.Code.T406.«s406.142»
noncomputable abbrev x29 : Sec := States.OR.Code.T406.«s406.144»
noncomputable abbrev x30 : Sec := States.OR.Code.T406.«s406.146»
noncomputable abbrev x31 : Sec := States.OR.Code.T406.«s406.210»
noncomputable abbrev x32 : Sec := States.OR.Code.T406.«s406.215»
noncomputable abbrev x33 : Sec := States.OR.Code.T406.«s406.217»
noncomputable abbrev x34 : Sec := States.OR.Code.T406.«s406.220»
noncomputable abbrev x35 : Sec := States.OR.Code.T406.«s406.230»
noncomputable abbrev x36 : Sec := States.OR.Code.T406.«s406.310»
noncomputable abbrev x37 : Sec := States.OR.Code.T406.«s406.320»
noncomputable abbrev x38 : Sec := States.OR.Code.T406.«s406.330»
noncomputable abbrev x39 : Sec := States.OR.Code.T406.«s406.340»
noncomputable abbrev x40 : Sec := States.OR.Code.T406.«s406.448»
noncomputable abbrev x41 : Sec := States.OR.Code.T406.«s406.450»
noncomputable abbrev x42 : Sec := States.OR.Code.T406.«s406.452»
noncomputable abbrev x43 : Sec := States.OR.Code.T406.«s406.454»
noncomputable abbrev x44 : Sec := States.OR.Code.T406.«s406.456»
noncomputable abbrev x45 : Sec := States.OR.Code.T406.«s406.458»
noncomputable abbrev x46 : Sec := States.OR.Code.T406.«s406.460»
noncomputable abbrev x47 : Sec := States.OR.Code.T406.«s406.462»
noncomputable abbrev x48 : Sec := States.OR.Code.T406.«s406.464»
noncomputable abbrev x49 : Sec := States.OR.Code.T406.«s406.505»
noncomputable abbrev x50 : Sec := States.OR.Code.T406.«s406.510»
noncomputable abbrev x51 : Sec := States.OR.Code.T406.«s406.520»
noncomputable abbrev x52 : Sec := States.OR.Code.T406.«s406.530»

noncomputable def c_s406_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.establishment, "Department of Veterans' Affairs", "established", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.effect, "Department of Veterans' Affairs", "under supervision and control of director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.duty, "Department of Veterans' Affairs", "administer veterans' federal and state laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.power, "Department of Veterans' Affairs", "adopt rules to carry out specified laws", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s406_010 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.definition, "director", "Director of Veterans' Affairs", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s406_020 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.duty, "Governor", "appoint Director of Veterans' Affairs", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Governor", "obtain written approval of Advisory Committee", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "director", "subject to Senate confirmation; must be veteran", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s406_030 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "Director of Veterans' Affairs", "organize and coordinate administration of veterans' laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.definition, "survivor", "spouse and dependents of deceased veteran", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s406_040 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.power, "Department of Veterans' Affairs", "exercise all state veterans' powers and authority", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Veterans' Affairs", "supervise administration of veterans' affairs laws", [], ["subject to ORS 406.090"], "", "", "", [], ""⟩,
        ⟨.power, "Department of Veterans' Affairs", "employ necessary personnel and prescribe their duties", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s406_050 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], true⟩,
    ⟨⟨x5, "1", some 0⟩, [⟨.power, "Department of Veterans' Affairs", "cooperate with federal officers and agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.power, "Department of Veterans' Affairs", "accept monetary and nonmonetary grants and gifts", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Veterans' Affairs", "deposit monetary gifts with State Treasurer", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "State Treasurer", "credit deposits to continuously appropriated trust fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.power, "Department of Veterans' Affairs", "expend monetary gift for specified purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.power, "Department of Veterans' Affairs", "expend trust fund moneys for department purposes", ["subsections 4/a or 4/b"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4/a", some 4⟩, [], false⟩,
    ⟨⟨x5, "4/b", some 5⟩, [], false⟩,
    ⟨⟨x5, "5", some 6⟩, [⟨.power, "Department of Veterans' Affairs", "sell or convert nonmonetary gifts into moneys", [], ["inconsistent with specified limitation"], "", "", "", [], ""⟩,
        ⟨.power, "Department of Veterans' Affairs", "convert nonmonetary gifts notwithstanding limitation", ["limitation satisfied, expired, or not feasible"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Veterans' Affairs", "deposit conversion moneys into trust fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6", some 7⟩, [⟨.power, "Department of Veterans' Affairs", "transfer nonmonetary gifts to veterans' entities", ["department use or sale not feasible"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6/a", some 8⟩, [], false⟩,
    ⟨⟨x5, "6/b", some 9⟩, [], false⟩,
    ⟨⟨x5, "7", some 10⟩, [⟨.power, "Department of Veterans' Affairs", "act as agent or attorney in fact", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8", some 11⟩, [⟨.power, "Department of Veterans' Affairs", "act without bond as VA-appointed fiduciary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8/a", some 12⟩, [], true⟩,
    ⟨⟨x5, "8/b", some 13⟩, [], true⟩,
    ⟨⟨x5, "9", some 14⟩, [⟨.power, "Department of Veterans' Affairs", "act without bond as SSA representative payee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "10", some 15⟩, [⟨.power, "Department of Veterans' Affairs", "act without bond as estate conservator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "10/a", some 16⟩, [], true⟩,
    ⟨⟨x5, "10/b", some 17⟩, [], true⟩,
    ⟨⟨x5, "11", some 18⟩, [⟨.power, "Department of Veterans' Affairs", "extend assistance to veterans prosecuting claims", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "12", some 19⟩, [⟨.power, "Department of Veterans' Affairs", "require and collect reasonable service charges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "13", some 20⟩, [⟨.power, "Department of Veterans' Affairs", "adopt administrative rules and regulations", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s406_055 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.power, "Director of Veterans' Affairs", "require fingerprints for criminal records check", ["applicant or contractor under subsection (2)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x6, "2", some 3⟩, [⟨.power, "Director of Veterans' Affairs", "request fingerprints for positions listed in 2/a-2/j", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/a", some 4⟩, [], true⟩,
    ⟨⟨x6, "2/b", some 5⟩, [], true⟩,
    ⟨⟨x6, "2/c", some 6⟩, [], true⟩,
    ⟨⟨x6, "2/d", some 7⟩, [], true⟩,
    ⟨⟨x6, "2/e", some 8⟩, [], true⟩,
    ⟨⟨x6, "2/f", some 9⟩, [], true⟩,
    ⟨⟨x6, "2/g", some 10⟩, [], true⟩,
    ⟨⟨x6, "2/h", some 11⟩, [], true⟩,
    ⟨⟨x6, "2/i", some 12⟩, [], true⟩,
    ⟨⟨x6, "2/j", some 13⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s406_060 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.power, "Department of Veterans' Affairs", "utilize services and facilities of state agencies", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "state agencies", "cooperate fully and furnish services and facilities", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "all agencies", "impair efficient administration of state agency laws", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s406_070 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.duty, "Director of Veterans' Affairs", "qualify and furnish fidelity bond", [], [], "", "", "", [], ""⟩,
        ⟨.right, "Director of Veterans' Affairs", "reimbursement for necessary expenses incurred", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director of Veterans' Affairs", "maintain main office at state capital", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s406_072 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], true⟩,
    ⟨⟨x9, "1/a", some 1⟩, [⟨.definition, "Uniformed service", "designated armed and public health forces", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [⟨.definition, "Written information", "written form including electronic communications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/a", some 4⟩, [⟨.duty, "Director of Human Services", "notify Director of Veterans' Affairs", ["electronic system implemented", "veteran authorized"], [], "within 30 days of receipt", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/a/A", some 5⟩, [], true⟩,
    ⟨⟨x9, "2/a/B", some 6⟩, [], true⟩,
    ⟨⟨x9, "2/a/C", some 7⟩, [], true⟩,
    ⟨⟨x9, "2/a/D", some 8⟩, [], true⟩,
    ⟨⟨x9, "2/a/E", some 9⟩, [], true⟩,
    ⟨⟨x9, "2/a/F", some 10⟩, [], true⟩,
    ⟨⟨x9, "2/b", some 11⟩, [⟨.duty, "Early Learning System Director", "notify Director of Veterans' Affairs", ["veteran authorized"], [], "within 30 days of receipt", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/c", some 12⟩, [⟨.effect, "notification required under subsection", "limited to name and contact address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/d", some 13⟩, [⟨.effect, "veteran authorization", "contained in information or provided separately", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 14⟩, [⟨.prohibition, "directors", "notify without uniformed service member's authorization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 15⟩, [⟨.power, "Department and Council", "adopt rules to implement section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s406_073 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [⟨.definition, "Uniformed service", "designated armed and public health forces", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [⟨.definition, "Written information", "written form including electronic communications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/a", some 4⟩, [⟨.duty, "Director of Transportation", "notify Director of Veterans' Affairs", ["veteran authorized in writing"], [], "at least once monthly", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/a/A", some 5⟩, [], true⟩,
    ⟨⟨x10, "2/a/B", some 6⟩, [], true⟩,
    ⟨⟨x10, "2/a/C", some 7⟩, [], true⟩,
    ⟨⟨x10, "2/a/D", some 8⟩, [], true⟩,
    ⟨⟨x10, "2/b", some 9⟩, [⟨.effect, "notification required under subsection", "limited to name and contact address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/c", some 10⟩, [⟨.effect, "veteran authorization", "contained in information or provided separately", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 11⟩, [⟨.prohibition, "Director of Transportation", "notify without written authorization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 12⟩, [⟨.power, "Department of Transportation", "adopt rules to implement section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s406_074 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "Director of Veterans' Affairs", "provide aid to federally recognized tribes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [⟨.procedure, "Director of Veterans' Affairs", "aid tribal programs for Native veterans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [⟨.procedure, "Director of Veterans' Affairs", "aid VA accreditation of tribal representatives", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 3⟩, [⟨.duty, "director", "ensure consultation and cultural understanding beforehand", [], [], "prior to providing aid", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s406_075 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.establishment, "Department of Veterans' Affairs", "creates Oregon Women Veterans Coordinator position", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "Women Veterans Coordinator", "conduct outreach and assist women veterans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.duty, "Women Veterans Coordinator", "assist with veterans' benefits and appeals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.duty, "Women Veterans Coordinator", "develop and distribute informational materials", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s406_076 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.establishment, "Department of Veterans' Affairs", "creates Veteran Volunteer Coordinator position", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "Veteran Volunteer Coordinator", "develop statewide Veterans Volunteer Program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.duty, "Veteran Volunteer Coordinator", "develop and implement training program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.duty, "Veteran Volunteer Coordinator", "manage volunteer recruitment and coordinate services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 3⟩, [⟨.duty, "Veteran Volunteer Coordinator", "create electronic records tracking volunteer activities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 4⟩, [⟨.duty, "Veteran Volunteer Coordinator", "educate and coordinate volunteers and partners", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s406_077 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.establishment, "Department of Veterans' Affairs", "creates LGBT Coordinator position", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [], true⟩,
    ⟨⟨x14, "2/a", some 2⟩, [⟨.duty, "LGBT Coordinator", "conduct outreach and provide assistance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/b", some 3⟩, [⟨.duty, "LGBT Coordinator", "assist with discharge upgrades and changes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/c", some 4⟩, [⟨.duty, "LGBT Coordinator", "assist in obtaining veterans' benefits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/d", some 5⟩, [⟨.duty, "LGBT Coordinator", "assist with benefits applications and appeals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/e", some 6⟩, [⟨.duty, "LGBT Coordinator", "develop and distribute informational materials", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s406_079 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.duty, "Director of Veterans' Affairs", "provide health care navigation assistance", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s406_081 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "Department of Veterans' Affairs", "create suicide prevention information campaign", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [], true⟩,
    ⟨⟨x16, "2/a", some 2⟩, [⟨.definition, "Public agencies", "State, political subdivisions, and public entities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/b", some 3⟩, [⟨.definition, "Veteran", "meaning given in ORS 408.225", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s406_082 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.establishment, "Department of Veterans' Affairs", "creates Suicide Prevention and Outreach Program", [], [], "", "", "", [], ""⟩,
        ⟨.purpose, "Department of Veterans' Affairs", "publicize benefits, outreach, implement ORS 406.081", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.power, "Department of Veterans' Affairs", "adopt rules to implement section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s406_083 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.establishment, "State Treasury", "establishes Suicide Prevention Outreach Program Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [⟨.appropriation, "fund", "consists of legislative appropriations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [⟨.appropriation, "fund", "consists of credited tax checkoff amounts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/c", some 3⟩, [⟨.appropriation, "fund", "consists of vehicle registration amounts credited", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/d", some 4⟩, [⟨.appropriation, "fund", "consists of gifts, grants and donations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/e", some 5⟩, [⟨.appropriation, "fund", "credited with interest earned", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 6⟩, [⟨.appropriation, "moneys in fund", "continuously appropriated to department", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s406_085 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.establishment, "State Treasury", "creates Conservatorship Revolving Account", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "Department of Veterans' Affairs", "disburse funds to Conservatorship Services Account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Conservatorship Revolving Account", "consists of moneys received as fiduciary", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Veterans' Affairs", "disburse from Conservatorship Revolving Account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Conservatorship Revolving Account", "credited with interest earned", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s406_087 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [], true⟩,
    ⟨⟨x20, "1/a", some 1⟩, [⟨.definition, "County veterans' service officer", "officer appointed under ORS 408.410", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/b", some 2⟩, [⟨.definition, "Veterans' organization", "organization accredited by federal VA", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 3⟩, [⟨.duty, "Department of Veterans' Affairs", "prepare apprenticeship opportunities material annually", [], [], "at least once per year", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 4⟩, [⟨.duty, "Department of Veterans' Affairs", "publish material online and distribute", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/a", some 5⟩, [⟨.procedure, "Department of Veterans' Affairs", "distribute to county veterans' service officers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/b", some 6⟩, [⟨.procedure, "Department of Veterans' Affairs", "distribute to Bureau of Labor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/c", some 7⟩, [⟨.procedure, "Department of Veterans' Affairs", "distribute to Employment Department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/d", some 8⟩, [⟨.procedure, "Department of Veterans' Affairs", "distribute to Oregon Military Department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/e", some 9⟩, [⟨.procedure, "Department of Veterans' Affairs", "distribute to Oregon National Guard", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/f", some 10⟩, [⟨.procedure, "Department of Veterans' Affairs", "distribute to identified veterans' organizations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 11⟩, [⟨.duty, "Department of Veterans' Affairs", "provide annual apprenticeship training", [], [], "annually", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s406_090 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.exemption, "specified statutes", "not affected by specified chapter provisions", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Veterans' Affairs", "cooperate and render requested assistance", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s406_100 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.right, "Department of Veterans' Affairs", "claim against estate of protected person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1", some 0⟩, [⟨.effect, "Department of Veterans' Affairs", "claim includes reasonable estate administration expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.effect, "Department of Veterans' Affairs", "claim includes reasonable conservator compensation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [⟨.effect, "Department of Veterans' Affairs", "claim includes personal representative compensation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 3⟩, [⟨.effect, "Department of Veterans' Affairs", "claim includes approved Attorney General fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5", some 4⟩, [⟨.effect, "Department of Veterans' Affairs", "claim includes federal VA fiduciary compensation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "6", some 5⟩, [⟨.effect, "Department of Veterans' Affairs", "claim includes Social Security representative compensation", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s406_110 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.power, "Director of Veterans' Affairs", "waive claim arising under ORS 406.100", ["claim poses hardship or depletes estate"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.power, "Director of Veterans' Affairs", "retract waiver of claim", ["hardship or depletion no longer exists"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 2⟩, [⟨.procedure, "statute of limitations", "tolled during period of waiver", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s406_120 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.establishment, "Oregon War Veterans' Fund", "establishes Conservatorship Services Account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Conservatorship Services Account", "consists of moneys from ORS 406.100", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.appropriation, "Conservatorship Services Account", "continuously appropriated for fiduciary expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [⟨.procedure, "department", "hold account moneys separate from fund", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s406_130 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.establishment, "General Fund", "establishes Veterans' Services Account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Veterans' Services Account", "continuously appropriated for grants and services", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s406_140 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.establishment, "State Treasury", "establishes Veterans' Services Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Veterans' Services Fund", "credited with interest earned", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Veterans' Services Fund", "receives 1.5% lottery net proceeds", [], [], "", "1.5 percent", "", [], ""⟩,
        ⟨.appropriation, "all transferred moneys", "continuously appropriated for veterans' services", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s406_141 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.appropriation, "unspent statutory allocations", "revert to Veterans' Services Fund", [], [], "December 31 each odd-numbered year", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.exemption, "designated allocations", "exempt from biennial reversion", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s406_142 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.establishment, "State Treasury", "establishes Veteran Services Grant Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Veteran Services Grant Fund", "credited with interest earned", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Veteran Services Grant Fund", "consists of dedicated lottery transfers", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Veteran Services Grant Fund", "continuously appropriated for section purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.power, "Department of Veterans' Affairs", "award grants for specified purposes", [], [], "", "$25,000 to $250,000 per recipient", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/a", some 2⟩, [⟨.procedure, "Department of Veterans' Affairs", "award grants expanding outreach", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/b", some 3⟩, [⟨.procedure, "Department of Veterans' Affairs", "award grants expanding services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/c", some 4⟩, [⟨.procedure, "Department of Veterans' Affairs", "award grants promoting mental health care", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/d", some 5⟩, [⟨.procedure, "Department of Veterans' Affairs", "award grants promoting physical health care", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/e", some 6⟩, [⟨.procedure, "Department of Veterans' Affairs", "award grants promoting housing security", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/f", some 7⟩, [⟨.procedure, "Department of Veterans' Affairs", "award grants promoting employment opportunities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/g", some 8⟩, [⟨.procedure, "Department of Veterans' Affairs", "award grants promoting education and training", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/h", some 9⟩, [⟨.procedure, "Department of Veterans' Affairs", "award grants promoting transportation accessibility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/i", some 10⟩, [⟨.procedure, "Department of Veterans' Affairs", "award grants promoting critical veterans' organizations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/j", some 11⟩, [⟨.procedure, "Department of Veterans' Affairs", "award grants supporting Advisory Committee programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 12⟩, [⟨.power, "department", "adopt rules for grant eligibility", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s406_144 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.establishment, "State Treasury", "establishes dedicated lottery fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "dedicated lottery fund", "consists of Veterans' Services Fund transfers", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "dedicated lottery fund", "continuously appropriated to department for services", [], [], "", "", "", [], ""⟩,
        ⟨.purpose, "dedicated lottery fund", "used only for constitutional services purposes", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s406_146 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.establishment, "State Treasury", "establishes OHCS dedicated lottery fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "OHCS dedicated lottery fund", "consists of transferred lottery funds", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "OHCS dedicated lottery fund", "continuously appropriated to OHCS for services", [], [], "", "", "", [], ""⟩,
        ⟨.purpose, "OHCS dedicated lottery fund", "used only for constitutional services purposes", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s406_210 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.duty, "Governor", "appoint nine veteran Advisory Committee members", [], [], "", "9 members", "", [], ""⟩,
        ⟨.duty, "Advisory Committee", "act in advisory capacity to Director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.duty, "Governor", "make appointments to fill committee vacancies", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Governor", "solicit and consider nominations from organizations", ["vacancy occurs"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "executive committees", "submit nomination list of up to three", [], [], "within 30 days or before", "up to 3 persons", "", [], ""⟩,
        ⟨.duty, "participating organizations", "report headquarters address to Director", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director of Veterans’ Affairs", "notify organizations of vacancies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 2⟩, [⟨.effect, "member term of office", "four years", [], [], "", "4 years", "", [], ""⟩,
        ⟨.permission, "Governor", "reappoint member upon term expiration", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "member of Advisory Committee", "serve more than two consecutive terms", [], [], "", "2 terms", "", [], ""⟩], true⟩,
    ⟨⟨x31, "4", some 3⟩, [⟨.duty, "Advisory Committee", "select committee chairperson", [], [], "", "", "subject to Governor approval", [], ""⟩], true⟩,
    ⟨⟨x31, "5", some 4⟩, [⟨.duty, "participating organization", "furnish director copy of Congressional Charter", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s406_215 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [], true⟩,
    ⟨⟨x32, "1", some 0⟩, [⟨.duty, "Advisory Committee", "work with Director to recognize needs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [⟨.duty, "Advisory Committee", "review veteran issues and make recommendations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3", some 2⟩, [⟨.duty, "Advisory Committee", "review operations and make recommendations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "4", some 3⟩, [⟨.duty, "Advisory Committee", "make recommendations for programs and entitlements", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s406_217 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [], true⟩,
    ⟨⟨x33, "1", some 0⟩, [⟨.duty, "Director of Veterans’ Affairs", "solicit recommendations from Advisory Committee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [⟨.duty, "Director of Veterans’ Affairs", "instruct Advisory Committee members on operations", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s406_220 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [⟨.duty, "Advisory Committee", "meet within state quarterly", [], [], "at least once each 3 months", "", "within this state", [], ""⟩,
        ⟨.duty, "Director of Veterans’ Affairs", "report on administration and request advice", [], [], "at each meeting", "", "", [], ""⟩,
        ⟨.duty, "Advisory Committee", "report to Governor on specified matters", [], [], "each August", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s406_230 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [⟨.right, "member of Advisory Committee", "compensation and expenses under ORS 292.495", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s406_310 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.power, "Director of Veterans’ Affairs", "aid accredited veterans’ organizations and counties", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s406_320 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [⟨.duty, "applying organizations", "submit expenditure statements to Director", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "veterans' organization", "benefits under ORS 406.310", [], ["rehabilitation work for two years"], "", "at least 2 years", "Oregon", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s406_330 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "", none⟩, [⟨.power, "Director of Veterans’ Affairs", "adopt procedural rules for distributing funds", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director of Veterans’ Affairs", "establish uniform policy for aided work", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director of Veterans’ Affairs", "give primary consideration to veteran rehabilitation", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director of Veterans’ Affairs", "eliminate duplication of effort and inefficiency", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s406_340 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "", none⟩, [⟨.permission, "Director of Veterans’ Affairs", "accept voluntary services", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "Director of Veterans’ Affairs", "cooperate with established service agencies", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director of Veterans’ Affairs", "avoid duplicating efforts of voluntary agencies", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s406_448 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "", none⟩, [], true⟩,
    ⟨⟨x40, "1", some 0⟩, [⟨.definition, "Survivor of a veteran", "spouse or dependent of deceased veteran", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2", some 1⟩, [⟨.definition, "Veteran", "meaning given in ORS 408.225", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s406_450 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "1", some 0⟩, [⟨.duty, "Director of Veterans’ Affairs", "establish program to expand officer services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2", some 1⟩, [], true⟩,
    ⟨⟨x41, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x41, "2/a/A", some 3⟩, [⟨.duty, "program", "conduct outreach and provide benefit information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2/a/B", some 4⟩, [⟨.duty, "program", "provide certified application and appeal assistance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2/b", some 5⟩, [⟨.duty, "program", "offer informational materials and training opportunities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2/c", some 6⟩, [⟨.duty, "program", "develop statewide information and referral network", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2/d", some 7⟩, [⟨.duty, "program", "ensure veteran aid receipt does not harm", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2/e", some 8⟩, [⟨.duty, "program", "facilitate coordination of computer systems", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s406_452 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "", none⟩, [⟨.power, "Director of Veterans’ Affairs", "establish state certification program by rule", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director of Veterans’ Affairs", "provide required training and education curriculum", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1", some 0⟩, [], true⟩,
    ⟨⟨x42, "2", some 1⟩, [], true⟩,
    ⟨⟨x42, "3", some 2⟩, [], true⟩,
    ⟨⟨x42, "4", some 3⟩, [], true⟩,
    ⟨⟨x42, "5", some 4⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s406_454 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "1", some 0⟩, [⟨.duty, "Director of Veterans’ Affairs", "adopt rule formula distributing county funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x43, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x43, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x43, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x43, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x43, "2/a", some 7⟩, [⟨.duty, "Department of Veterans’ Affairs", "use retained funds for county services", [], ["county appoints or reinstates officer"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2/b", some 8⟩, [], true⟩,
    ⟨⟨x43, "2/b/A", some 9⟩, [⟨.permission, "Director of Veterans’ Affairs", "spend retained funds on training costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2/b/B", some 10⟩, [⟨.permission, "Director of Veterans’ Affairs", "spend retained funds on veterans' services", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s406_456 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "", none⟩, [⟨.duty, "Director of Veterans’ Affairs", "adopt rules implementing specified statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "1", some 0⟩, [], true⟩,
    ⟨⟨x44, "2", some 1⟩, [], true⟩,
    ⟨⟨x44, "3", some 2⟩, [], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s406_458 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "1", some 0⟩, [⟨.duty, "Director of Veterans’ Affairs", "carry out statutes consulting Counties Association", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "2", some 1⟩, [⟨.duty, "Department of Veterans’ Affairs", "conduct outreach and coordinate alternative services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "3", some 2⟩, [⟨.duty, "Department of Veterans’ Affairs", "make informational materials and training available", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s406_460 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "1", some 0⟩, [⟨.prohibition, "county governing body", "supplant county officer appropriations with funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2/a", some 2⟩, [⟨.permission, "county governing body", "reduce officer appropriations proportionally", ["county programs appropriations reduced"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2/b", some 3⟩, [⟨.duty, "county governing body", "certify officer reduction equals general reduction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "3", some 4⟩, [⟨.permission, "county governing body", "reduce officer appropriations if state distribution decreased", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4]⟩

noncomputable def c_s406_462 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "1", some 0⟩, [⟨.duty, "Director of Veterans’ Affairs", "distribute appropriated moneys to county bodies", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Director of Veterans’ Affairs", "use appropriated moneys to supplant budgeted moneys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "2", some 1⟩, [⟨.power, "Director of Veterans’ Affairs", "reduce moneys distributed to county bodies", ["General Fund revenues decrease"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s406_464 : Coverage :=
  ⟨x48, [
    ⟨⟨x48, "1/a", some 1⟩, [⟨.power, "county governing body", "appoint volunteer veterans' guides", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "1/b", some 2⟩, [⟨.power, "Department of Veterans’ Affairs", "appoint volunteer veterans' guides", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "2", some 3⟩, [], true⟩,
    ⟨⟨x48, "2/a", some 4⟩, [⟨.duty, "volunteer veterans' guide", "serve under direction of county officers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "2/b", some 5⟩, [⟨.duty, "volunteer veterans' guide", "serve under direction of department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "3", some 6⟩, [], true⟩,
    ⟨⟨x48, "3/a", some 7⟩, [⟨.permission, "volunteer veterans' guide", "develop relationships with community and providers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "3/b", some 8⟩, [⟨.permission, "volunteer veterans' guide", "refer veterans to support service providers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "3/c", some 9⟩, [⟨.permission, "volunteer veterans' guide", "assist service officers with local outreach", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "3/d", some 10⟩, [⟨.permission, "volunteer veterans' guide", "assist service officers providing administrative services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "4", some 11⟩, [], true⟩,
    ⟨⟨x48, "4/a", some 12⟩, [⟨.duty, "county governing body or department", "conduct criminal records check on applicant", [], [], "prior to appointment", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "4/b", some 13⟩, [⟨.duty, "county governing body or department", "require signed confidentiality oath from guide", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "5", some 14⟩, [⟨.duty, "volunteer veterans' guide", "serve without compensation", [], [], "", "", "", [], ""⟩,
        ⟨.power, "county or department", "reimburse expenses and provide materials, equipment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "6", some 15⟩, [⟨.power, "Department of Veterans’ Affairs", "provide training for guides and officers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "7", some 16⟩, [], false⟩,
    ⟨⟨x48, "7/a", some 17⟩, [⟨.definition, "Survivor", "spouse or dependent of deceased veteran", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "7/b", some 18⟩, [⟨.definition, "Veteran", "meaning given in ORS 408.225", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s406_505 : Coverage :=
  ⟨x49, [
    ⟨⟨x49, "1", some 0⟩, [⟨.effect, "World War II memorial", "outright permitted use without land exception", [], [], "", "", "Capitol Mall in Salem", [], ""⟩], true⟩,
    ⟨⟨x49, "2", some 1⟩, [], false⟩,
    ⟨⟨x49, "2/a", some 2⟩, [⟨.duty, "Department of Veterans’ Affairs", "maintain finished memorial", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "2/b", some 3⟩, [⟨.duty, "Department of Veterans’ Affairs", "make modifications to keep memorial current", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "2/c", some 4⟩, [⟨.duty, "Department of Veterans’ Affairs", "develop and maintain accessible educational tool", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "3", some 5⟩, [], true⟩,
    ⟨⟨x49, "3/a", some 6⟩, [⟨.permission, "Department of Veterans’ Affairs", "add qualifying service members' names", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "3/b", some 7⟩, [⟨.permission, "Department of Veterans’ Affairs", "make Director-approved improvements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "4/a", some 9⟩, [⟨.permission, "Department of Veterans’ Affairs", "add service member killed in action", ["Oregon birth, enlistment, or residency"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "4/b", some 10⟩, [⟨.effect, "service member", "considered killed in action", ["died in theater under specified circumstances"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "4/b/A", some 11⟩, [], true⟩,
    ⟨⟨x49, "4/b/B", some 12⟩, [], true⟩,
    ⟨⟨x49, "4/b/C", some 13⟩, [], true⟩,
    ⟨⟨x49, "4/b/D", some 14⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s406_510 : Coverage :=
  ⟨x50, [
    ⟨⟨x50, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "veterans facilities and memorials clean and repaired", [], [], "Memorial Day and Veterans Day", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "2", some 1⟩, [⟨.duty, "Director of Veterans’ Affairs", "communicate cleanliness expectations to state agencies", [], [], "in advance of holidays", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s406_520 : Coverage :=
  ⟨x51, [
    ⟨⟨x51, "1", some 0⟩, [⟨.duty, "state government", "hold official commemoration on legal holiday", [], [], "", "", "Memorial Day or Veterans Day", [], ""⟩], true⟩,
    ⟨⟨x51, "2", some 1⟩, [⟨.duty, "Department of Veterans’ Affairs", "ensure public access to official commemorations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "3", some 2⟩, [⟨.duty, "Director of Veterans’ Affairs", "notify legislative presiding officers of date change", ["event held on other day"], [], "at least 30 days prior", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s406_530 : Coverage :=
  ⟨x52, [
    ⟨⟨x52, "1", some 0⟩, [], true⟩,
    ⟨⟨x52, "1/a", some 1⟩, [⟨.definition, "Community college", "meaning given in ORS 341.005", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "1/b", some 2⟩, [⟨.definition, "Public university", "public university listed in ORS 352.002", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "1/c", some 3⟩, [⟨.definition, "Veteran", "meaning given in ORS 408.225", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "2", some 4⟩, [⟨.duty, "Department of Veterans' Affairs", "implement grant programs expanding campus centers", [], [], "", "", "", [], ""⟩,
        ⟨.purpose, "Department of Veterans' Affairs", "augment campus programs helping veterans transition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "3/a", some 6⟩, [⟨.duty, "Department of Veterans' Affairs", "award multiple one-time grants competitively", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "3/a/A", some 7⟩, [⟨.procedure, "proposal", "expand campus veteran resource centers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "3/a/B", some 8⟩, [⟨.procedure, "proposal", "recruit and employ resource coordinators", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "3/a/C", some 9⟩, [⟨.procedure, "proposal", "attract veterans to enroll and attend", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "3/a/D", some 10⟩, [⟨.procedure, "proposal", "provide assistance completing educational goals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "3/a/E", some 11⟩, [⟨.procedure, "proposal", "provide resources facilitating understanding of veterans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "3/a/F", some 12⟩, [⟨.procedure, "proposal", "refer campus veterans to county officers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "3/a/G", some 13⟩, [⟨.procedure, "proposal", "connect veterans with workforce resources", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "3/a/H", some 14⟩, [⟨.procedure, "proposal", "provide resources and matching funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "3/b", some 15⟩, [⟨.permission, "grant recipients", "use funds expanding existing center programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "3/c", some 16⟩, [⟨.permission, "grant recipient", "use funds for coordinator salary", ["recipient commits 50 percent match"], [], "", "up to $35,000", "", [], ""⟩], true⟩,
    ⟨⟨x52, "3/d", some 17⟩, [⟨.prohibition, "grant recipients", "duplicate county veterans' service officer services", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "grant recipients", "provide additional unavailable information and aid", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "4", some 18⟩, [⟨.right, "community college or university", "submit grant proposal", ["meeting subsection (4) requirements"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "4/a", some 19⟩, [⟨.procedure, "community college or university", "be located in Oregon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "4/b", some 20⟩, [⟨.procedure, "community college or university", "have center or coordinator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "4/c", some 21⟩, [⟨.procedure, "community college or university", "meet majority of criteria", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "4/d", some 22⟩, [⟨.procedure, "community college or university", "demonstrate capacity to administer funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "5", some 23⟩, [⟨.permission, "qualifying college or university", "apply for grant funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "6", some 24⟩, [], true⟩,
    ⟨⟨x52, "6/a", some 25⟩, [⟨.power, "department", "give priority to transition-focused proposals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "6/b", some 26⟩, [⟨.power, "department", "concentrate funds in high-need areas", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "7/a", some 28⟩, [⟨.duty, "department", "award grant equal to least amount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "7/a/A", some 29⟩, [⟨.effect, "grant amount", "amount supported by applicant's application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "7/a/B", some 30⟩, [⟨.effect, "grant amount", "one hundred thousand dollars", [], [], "", "$100,000", "", [], ""⟩], true⟩,
    ⟨⟨x52, "7/a/C", some 31⟩, [⟨.effect, "grant amount", "amount determined by department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "7/b", some 32⟩, [⟨.duty, "department", "issue grant award letter with terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "7/c", some 33⟩, [⟨.prohibition, "grant recipient", "use funds for undesignated purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "8", some 34⟩, [⟨.duty, "each grant recipient", "provide quarterly program report to department", [], [], "within 30 days of quarter", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "8/a", some 35⟩, [⟨.procedure, "quarterly report", "include summary of program activities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "8/b", some 36⟩, [⟨.procedure, "quarterly report", "include description of program successes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "8/c", some 37⟩, [⟨.procedure, "quarterly report", "discuss implementation challenges encountered", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "8/d", some 38⟩, [⟨.procedure, "quarterly report", "include accounting of fund usage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "8/e", some 39⟩, [⟨.procedure, "quarterly report", "include other information department requires", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "9", some 40⟩, [⟨.power, "department", "collaborate with Higher Education Commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "10", some 41⟩, [⟨.power, "department", "solicit and accept gifts and donations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "11", some 42⟩, [], true⟩,
    ⟨⟨x52, "11/a", some 43⟩, [⟨.power, "department", "adopt rules for application process", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "11/b", some 44⟩, [⟨.power, "department", "adopt rules for reporting requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "11/c", some 45⟩, [⟨.power, "department", "adopt rules for goals and outcomes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "11/d", some 46⟩, [⟨.power, "department", "adopt rules for allowable uses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "11/e", some 47⟩, [⟨.power, "department", "adopt rules for fund disbursement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "11/f", some 48⟩, [⟨.power, "department", "adopt rules for recordkeeping requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "11/g", some 49⟩, [⟨.power, "department", "adopt rules necessary to implement section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49]⟩

noncomputable def all : List Coverage := [c_s406_005, c_s406_010, c_s406_020, c_s406_030, c_s406_040, c_s406_050, c_s406_055, c_s406_060, c_s406_070, c_s406_072, c_s406_073, c_s406_074, c_s406_075, c_s406_076, c_s406_077, c_s406_079, c_s406_081, c_s406_082, c_s406_083, c_s406_085, c_s406_087, c_s406_090, c_s406_100, c_s406_110, c_s406_120, c_s406_130, c_s406_140, c_s406_141, c_s406_142, c_s406_144, c_s406_146, c_s406_210, c_s406_215, c_s406_217, c_s406_220, c_s406_230, c_s406_310, c_s406_320, c_s406_330, c_s406_340, c_s406_448, c_s406_450, c_s406_452, c_s406_454, c_s406_456, c_s406_458, c_s406_460, c_s406_462, c_s406_464, c_s406_505, c_s406_510, c_s406_520, c_s406_530]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s406_005, c_s406_010, c_s406_020, c_s406_030, c_s406_040, c_s406_050, c_s406_055, c_s406_060, c_s406_070, c_s406_072, c_s406_073, c_s406_074, c_s406_075, c_s406_076, c_s406_077, c_s406_079, c_s406_081, c_s406_082, c_s406_083, c_s406_085, c_s406_087, c_s406_090, c_s406_100, c_s406_110, c_s406_120, c_s406_130, c_s406_140, c_s406_141, c_s406_142, c_s406_144, c_s406_146, c_s406_210, c_s406_215, c_s406_217, c_s406_220, c_s406_230, c_s406_310, c_s406_320, c_s406_330, c_s406_340, c_s406_448, c_s406_450, c_s406_452, c_s406_454, c_s406_456, c_s406_458, c_s406_460, c_s406_462, c_s406_464, c_s406_505, c_s406_510, c_s406_520, c_s406_530].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T406.N0
