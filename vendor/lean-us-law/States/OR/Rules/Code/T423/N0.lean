import UsLaw.Kernel.Norm
import States.OR.Code.T423.S0

namespace States.OR.Rules.Code.T423.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T423.«s423.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T423.«s423.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T423.«s423.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T423.«s423.035»
noncomputable abbrev x4 : Sec := States.OR.Code.T423.«s423.045»
noncomputable abbrev x5 : Sec := States.OR.Code.T423.«s423.055»
noncomputable abbrev x6 : Sec := States.OR.Code.T423.«s423.070»
noncomputable abbrev x7 : Sec := States.OR.Code.T423.«s423.075»
noncomputable abbrev x8 : Sec := States.OR.Code.T423.«s423.076»
noncomputable abbrev x9 : Sec := States.OR.Code.T423.«s423.077»
noncomputable abbrev x10 : Sec := States.OR.Code.T423.«s423.078»
noncomputable abbrev x11 : Sec := States.OR.Code.T423.«s423.085»
noncomputable abbrev x12 : Sec := States.OR.Code.T423.«s423.090»
noncomputable abbrev x13 : Sec := States.OR.Code.T423.«s423.093»
noncomputable abbrev x14 : Sec := States.OR.Code.T423.«s423.097»
noncomputable abbrev x15 : Sec := States.OR.Code.T423.«s423.100»
noncomputable abbrev x16 : Sec := States.OR.Code.T423.«s423.105»
noncomputable abbrev x17 : Sec := States.OR.Code.T423.«s423.110»
noncomputable abbrev x18 : Sec := States.OR.Code.T423.«s423.120»
noncomputable abbrev x19 : Sec := States.OR.Code.T423.«s423.150»
noncomputable abbrev x20 : Sec := States.OR.Code.T423.«s423.160»
noncomputable abbrev x21 : Sec := States.OR.Code.T423.«s423.400»
noncomputable abbrev x22 : Sec := States.OR.Code.T423.«s423.405»
noncomputable abbrev x23 : Sec := States.OR.Code.T423.«s423.410»
noncomputable abbrev x24 : Sec := States.OR.Code.T423.«s423.415»
noncomputable abbrev x25 : Sec := States.OR.Code.T423.«s423.420»
noncomputable abbrev x26 : Sec := States.OR.Code.T423.«s423.425»
noncomputable abbrev x27 : Sec := States.OR.Code.T423.«s423.430»
noncomputable abbrev x28 : Sec := States.OR.Code.T423.«s423.435»
noncomputable abbrev x29 : Sec := States.OR.Code.T423.«s423.440»
noncomputable abbrev x30 : Sec := States.OR.Code.T423.«s423.445»
noncomputable abbrev x31 : Sec := States.OR.Code.T423.«s423.450»
noncomputable abbrev x32 : Sec := States.OR.Code.T423.«s423.475»
noncomputable abbrev x33 : Sec := States.OR.Code.T423.«s423.478»
noncomputable abbrev x34 : Sec := States.OR.Code.T423.«s423.480»
noncomputable abbrev x35 : Sec := States.OR.Code.T423.«s423.483»
noncomputable abbrev x36 : Sec := States.OR.Code.T423.«s423.486»
noncomputable abbrev x37 : Sec := States.OR.Code.T423.«s423.490»
noncomputable abbrev x38 : Sec := States.OR.Code.T423.«s423.497»
noncomputable abbrev x39 : Sec := States.OR.Code.T423.«s423.500»
noncomputable abbrev x40 : Sec := States.OR.Code.T423.«s423.505»
noncomputable abbrev x41 : Sec := States.OR.Code.T423.«s423.520»
noncomputable abbrev x42 : Sec := States.OR.Code.T423.«s423.525»
noncomputable abbrev x43 : Sec := States.OR.Code.T423.«s423.530»
noncomputable abbrev x44 : Sec := States.OR.Code.T423.«s423.535»
noncomputable abbrev x45 : Sec := States.OR.Code.T423.«s423.540»
noncomputable abbrev x46 : Sec := States.OR.Code.T423.«s423.549»
noncomputable abbrev x47 : Sec := States.OR.Code.T423.«s423.555»
noncomputable abbrev x48 : Sec := States.OR.Code.T423.«s423.557»
noncomputable abbrev x49 : Sec := States.OR.Code.T423.«s423.560»
noncomputable abbrev x50 : Sec := States.OR.Code.T423.«s423.565»
noncomputable abbrev x51 : Sec := States.OR.Code.T423.«s423.569»
noncomputable abbrev x52 : Sec := States.OR.Code.T423.«s423.600»
noncomputable abbrev x53 : Sec := States.OR.Code.T423.«s423.605»
noncomputable abbrev x54 : Sec := States.OR.Code.T423.«s423.610»
noncomputable abbrev x55 : Sec := States.OR.Code.T423.«s423.615»

noncomputable def c_s423_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Department", "Department of Corrections", [], [], "", "", "ORS 423.010 to 423.070", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Department of Corrections institutions", "meaning in ORS 421.005", [], [], "", "", "ORS 423.010 to 423.070", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "Director", "Director of Department of Corrections", [], [], "", "", "ORS 423.010 to 423.070", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s423_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.establishment, "state", "Department of Corrections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.duty, "Department of Corrections", "supervise institutions, parole, probation, corrections functions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.duty, "Department of Corrections", "carry out legally mandated sanctions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/c", some 3⟩, [⟨.duty, "Department of Corrections", "exercise custody over sentenced persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/d", some 4⟩, [⟨.duty, "Department of Corrections", "provide food, clothing, medical, sanitation, security", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/e", some 5⟩, [⟨.duty, "Department of Corrections", "provide self-improvement and work opportunities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/f", some 6⟩, [⟨.duty, "Department of Corrections", "conduct investigations and prepare release reports", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/g", some 7⟩, [⟨.duty, "Department of Corrections", "supervise sentenced or community-placed persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 8⟩, [⟨.permission, "Department of Corrections", "provide or initiate criminal justice consultation", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "DOC and DHS", "jointly develop social and rehabilitative services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 9⟩, [⟨.appropriation, "Department of Corrections", "recipient of federal corrections funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 10⟩, [⟨.power, "Department of Corrections", "charge reasonable health care fee", ["conditions 4/a to 4/d met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/a", some 11⟩, [⟨.duty, "Department of Corrections", "provide necessary medical care regardless of payment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/b", some 12⟩, [⟨.duty, "Department of Corrections", "provide equal treatment regardless of payment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/c", some 13⟩, [⟨.duty, "Department of Corrections", "establish system notifying person of fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/d", some 14⟩, [⟨.duty, "Department of Corrections", "establish grievance system challenging fee deductions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 15⟩, [⟨.power, "Department of Corrections", "provide medical care to minor confined", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Corrections", "authorize emergency surgery or extraordinary care", ["safety urgently requires"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s423_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.effect, "ORS 423.020", "does not limit Department powers", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s423_035 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.effect, "ORS 411.171(1)", "applies to Department of Corrections", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s423_045 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.effect, "handgun or ammunition presence", "not unsafe workplace failure alone", [], [], "", "", "pursuant to ORS 166.375", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [], true⟩,
    ⟨⟨x4, "2/a", some 2⟩, [⟨.exemption, "department, board, OCE, agents", "no duty to patrol employee parking", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b", some 3⟩, [⟨.exemption, "department, board, OCE, agents", "no duty to investigate staff firearms compliance", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s423_055 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.duty, "Department of Corrections institutions", "make vaginal discharge products available free", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Corrections", "maintain sufficient sanitary supply of products", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "Department of Corrections", "include regular and super absorbent tampons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "Department of Corrections", "include regular and super sanitary pads", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.duty, "Department of Corrections", "include postpartum pads", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.duty, "Department of Corrections", "include regular absorbent panty liners", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s423_070 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.procedure, "state or DOC", "pay Interstate Compact funds to Treasury", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director of DOC", "expend funds in compliance with contract", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s423_075 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.establishment, "Department of Corrections", "supervision and control of director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.power, "Governor", "appoint director for four-year term", [], [], "", "4-year term", "", [], ""⟩,
        ⟨.power, "Governor", "remove director at pleasure", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Senate", "confirm appointment of director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.right, "director", "receive salary and necessary expense reimbursement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 3⟩, [⟨.power, "director", "appoint deputy director with Governor approval", [], [], "", "", "", [], ""⟩,
        ⟨.power, "deputy director", "act fully for director", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "director", "file deputy appointment with Secretary State", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 4⟩, [], true⟩,
    ⟨⟨x7, "5/a", some 5⟩, [⟨.power, "director", "organize and reorganize department", ["approved by Governor"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5/b", some 6⟩, [⟨.power, "director", "appoint employees, prescribe duties, fix compensation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5/c", some 7⟩, [⟨.power, "director", "delegate responsibilities and authority to employees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5/d", some 8⟩, [⟨.duty, "director", "provide for safety of all prisoners", [], [], "", "", "", [], ""⟩,
        ⟨.power, "director", "adopt rules for department government", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s423_076 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.power, "Director of DOC", "grant corrections officer peace officer powers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [], true⟩,
    ⟨⟨x8, "2/a", some 2⟩, [⟨.power, "authorized corrections officer", "prevent escape from correctional facility grounds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x8, "2/b/A", some 4⟩, [⟨.power, "authorized corrections officer", "pursue escaping adult beyond grounds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b/B", some 5⟩, [⟨.power, "authorized corrections officer", "search for escaping adult beyond grounds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b/C", some 6⟩, [⟨.power, "authorized corrections officer", "recapture escaping adult beyond grounds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 7⟩, [⟨.effect, "corrections officer peace powers", "retained until jurisdictional law enforcement assumes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 8⟩, [⟨.duty, "Department of Corrections", "inform law enforcement of escape promptly", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 9⟩, [⟨.definition, "adult in custody", "person sentenced to incarceration until released", [], [], "", "", "this section", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s423_077 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.power, "Department of Corrections", "certify employees providing mental health services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.definition, "Department of Corrections institutions", "meaning given in ORS 421.005", [], [], "", "", "this section", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s423_078 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.power, "Department of Corrections", "adopt rules for visiting status review", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Corrections", "include central administration final review opportunity", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s423_085 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "Director of DOC", "appoint Administrator of Correctional Education", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.duty, "Administrator of Correctional Education", "be employed full-time over corrections education", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/a", some 2⟩, [⟨.duty, "Administrator of Correctional Education", "plan, design, implement correctional education system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/b", some 3⟩, [⟨.power, "Administrator of Correctional Education", "recommend rules to Director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/a", some 5⟩, [⟨.power, "Department of Corrections", "negotiate contracts for correctional education", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Corrections", "honor existing collective bargaining contracting-out provisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/b", some 6⟩, [⟨.appropriation, "Department of Corrections", "expend education instruction appropriations only therefor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6]⟩

noncomputable def c_s423_090 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.power, "Department of Corrections", "establish or designate diagnostic facilities", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Department of Corrections", "assign person to facility over 60-days", [], [], "over 60 days", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s423_093 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.prohibition, "DOC, city or county", "seek prisoner maintenance reimbursement via counterclaim", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s423_097 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.establishment, "General Fund", "Department of Corrections Account established", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Department of Corrections", "pay received moneys into State Treasury", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Department of Corrections", "account moneys continuously appropriated to department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.duty, "Department of Corrections", "record deposits, cumulative sources, program withdrawals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.power, "Department of Corrections", "accept gifts, grants and donations", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s423_100 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "Department of Administrative Services", "establish DOC revolving fund up to $15,000", [], [], "", "up to $15,000", "", [], ""⟩,
        ⟨.power, "Department of Corrections", "draw checks against revolving fund account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [], true⟩,
    ⟨⟨x15, "2/a", some 2⟩, [⟨.appropriation, "Department of Corrections", "pay travel expenses and advances", [], [], "", "", "revolving fund", [], ""⟩], true⟩,
    ⟨⟨x15, "2/b", some 3⟩, [⟨.appropriation, "Department of Corrections", "pay purchases not exceeding $100", [], [], "", "up to $100", "revolving fund", [], ""⟩], true⟩,
    ⟨⟨x15, "2/c", some 4⟩, [⟨.appropriation, "Department of Corrections", "receive or disburse federal funds", [], [], "", "", "revolving fund", [], ""⟩], true⟩,
    ⟨⟨x15, "2/d", some 5⟩, [⟨.appropriation, "Department of Corrections", "pay emergency expenses of indigent adults", [], [], "", "", "revolving fund", [], ""⟩], true⟩,
    ⟨⟨x15, "2/e", some 6⟩, [⟨.appropriation, "Department of Corrections", "pay immediate settlements of legal claims", [], [], "", "", "revolving fund", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 7⟩, [⟨.procedure, "Department of Administrative Services", "reimburse revolving fund by drawing warrants", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s423_105 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [⟨.definition, "Adult in custody", "person at least 18 in DOC custody", [], [], "", "", "this section", [], ""⟩], true⟩,
    ⟨⟨x16, "1/a/A", some 2⟩, [⟨.exemption, "person on leave or transitional leave", "excluded from adult in custody definition", [], [], "", "", "this section", [], ""⟩], true⟩,
    ⟨⟨x16, "1/a/B", some 3⟩, [⟨.exemption, "person transferred under interstate compact", "excluded from adult in custody definition", [], [], "", "", "this section", [], ""⟩], true⟩,
    ⟨⟨x16, "1/a/C", some 4⟩, [⟨.exemption, "person in Youth Authority custody", "excluded from adult in custody definition", [], [], "", "", "this section", [], ""⟩], true⟩,
    ⟨⟨x16, "1/a/D", some 5⟩, [⟨.exemption, "person in county jail custody", "excluded from adult in custody definition", [], [], "", "", "this section", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b", some 6⟩, [⟨.definition, "collected moneys", "moneys collected from trust account under section", [], [], "", "", "this section", [], ""⟩], true⟩,
    ⟨⟨x16, "1/c", some 7⟩, [⟨.definition, "court-ordered financial obligation", "obligations described in 1/c/A through 1/c/D", [], [], "", "", "this section", [], ""⟩], true⟩,
    ⟨⟨x16, "1/c/A", some 8⟩, [⟨.other, "court-ordered financial obligation", "criminal fines, restitution and attorney fees", [], [], "", "", "this section", [], ""⟩], true⟩,
    ⟨⟨x16, "1/c/B", some 9⟩, [⟨.other, "court-ordered financial obligation", "child support obligation", [], [], "", "", "this section", [], ""⟩], true⟩,
    ⟨⟨x16, "1/c/C", some 10⟩, [⟨.other, "court-ordered financial obligation", "civil judgment DOJ is creditor", [], [], "", "", "this section", [], ""⟩], true⟩,
    ⟨⟨x16, "1/c/D", some 11⟩, [⟨.other, "court-ordered financial obligation", "civil judgment for DOC/OCE assault", [], [], "", "", "this section", [], ""⟩], true⟩,
    ⟨⟨x16, "1/d", some 12⟩, [⟨.definition, "criminal action", "meaning given in ORS 131.005", [], [], "", "", "this section", [], ""⟩], true⟩,
    ⟨⟨x16, "1/e", some 13⟩, [⟨.definition, "eligible moneys", "moneys in trust account subject collection", [], ["protected moneys"], "", "", "this section", [], ""⟩], true⟩,
    ⟨⟨x16, "1/f", some 14⟩, [⟨.definition, "protected moneys", "trust account moneys not subject collection", [], [], "", "", "this section", [], ""⟩], true⟩,
    ⟨⟨x16, "1/f/A", some 15⟩, [⟨.other, "protected moneys", "disability benefits for veterans", [], [], "", "", "this section", [], ""⟩], true⟩,
    ⟨⟨x16, "1/f/B", some 16⟩, [⟨.other, "protected moneys", "moneys from Native American tribe", [], [], "", "", "this section", [], ""⟩], true⟩,
    ⟨⟨x16, "1/f/C", some 17⟩, [⟨.other, "protected moneys", "moneys for medical expenses, emergency trips", [], [], "", "", "this section", [], ""⟩], true⟩,
    ⟨⟨x16, "1/f/D", some 18⟩, [⟨.other, "protected moneys", "railroad retirement benefits", [], [], "", "", "this section", [], ""⟩], true⟩,
    ⟨⟨x16, "1/f/E", some 19⟩, [⟨.other, "protected moneys", "prison work program compensation under PIECP", [], [], "", "", "this section", [], ""⟩], true⟩,
    ⟨⟨x16, "2/a", some 21⟩, [⟨.duty, "Department of Corrections", "collect eligible moneys for financial obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/b", some 22⟩, [⟨.power, "Department of Corrections", "deduct fixed percentage for victims fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/a", some 24⟩, [⟨.duty, "Judicial Department", "provide accounting of criminal obligations", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Justice", "provide accounting of support and judgments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/b", some 25⟩, [], true⟩,
    ⟨⟨x16, "3/b/A", some 26⟩, [⟨.duty, "Department of Corrections", "collect 10% for obligations, 5% transitional", ["transitional fund under $500"], [], "", "10%; 5%", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/b/B", some 27⟩, [⟨.duty, "Department of Corrections", "collect 15% for court-ordered obligations", ["transitional >= $500 or death/life"], [], "", "15%", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/b/C", some 28⟩, [⟨.right, "adult in custody", "transfer 5% into transitional fund", ["obligations paid", "not death/life"], [], "", "5%", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/c", some 29⟩, [⟨.exemption, "moneys in transitional fund", "not assignable or subject legal process", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 30⟩, [], true⟩,
    ⟨⟨x16, "4/a", some 31⟩, [⟨.effect, "Level I obligations", "compensatory fines, restitution, and criminal fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/b", some 32⟩, [⟨.effect, "Level II obligations", "civil judgments with DOJ as creditor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/c", some 33⟩, [⟨.effect, "Level III obligations", "child support obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/d", some 34⟩, [⟨.effect, "Level IV obligations", "civil judgments for assault of employee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5/a", some 36⟩, [⟨.duty, "Department of Corrections", "disburse collected moneys to DOJ, Judicial", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5/b", some 37⟩, [⟨.duty, "DOJ and Judicial Department", "apply collected moneys by priority levels", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "6/a", some 39⟩, [⟨.power, "Department of Justice", "create subaccount for collected moneys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "6/b", some 40⟩, [⟨.power, "Judicial Department", "create subaccount for collected moneys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "6/c", some 41⟩, [⟨.power, "Department of Corrections", "create subaccounts for storing collected moneys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "7", some 42⟩, [⟨.power, "DOC, DOJ and Judicial", "adopt rules to implement section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 21, some 22, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 36, some 37, some 39, some 40, some 41, some 42]⟩

noncomputable def c_s423_110 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.power, "Department of Corrections", "accept grants or moneys for reentry", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.establishment, "DOC Account", "subaccount for reentry moneys established", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Department of Corrections", "subaccount moneys continuously appropriated for reentry", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 2⟩, [⟨.power, "Department of Corrections", "make grants to counties for reentry", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 3⟩, [], true⟩,
    ⟨⟨x17, "4/a", some 4⟩, [⟨.definition, "Offender", "person sentenced to DOC custody", [], [], "", "", "this section", [], ""⟩], true⟩,
    ⟨⟨x17, "4/b", some 5⟩, [⟨.definition, "Reentry support and services", "aid, assistance, transportation, treatment and supervision", [], [], "", "", "this section", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s423_120 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.power, "Department of Corrections", "enter agreements funding county reentry support", ["offenders released under 25"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x18, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x18, "2", some 4⟩, [⟨.duty, "Department of Corrections", "provide supplemental funding using appropriated funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 5⟩, [⟨.definition, "offender", "meaning given in ORS 423.110", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "reentry support and services", "meaning given in ORS 423.110", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s423_150 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], true⟩,
    ⟨⟨x19, "1/a", some 1⟩, [⟨.duty, "Department of Corrections", "provide substance treatment to custodial persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b", some 2⟩, [⟨.duty, "Department of Corrections", "determine eligible persons using actuarial tool", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 3⟩, [], true⟩,
    ⟨⟨x19, "2/a", some 4⟩, [⟨.effect, "section", "creates no claim or civil liability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/b", some 5⟩, [⟨.effect, "section", "requires no treatment of supervised individuals", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s423_160 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [], true⟩,
    ⟨⟨x20, "1/a", some 1⟩, [⟨.duty, "Department of Corrections", "develop guidelines using bill of rights", [], [], "", "", "cooperation with public body", [], ""⟩], true⟩,
    ⟨⟨x20, "1/b", some 2⟩, [⟨.duty, "Department of Corrections", "develop policy and funding recommendations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 3⟩, [], true⟩,
    ⟨⟨x20, "2/a", some 4⟩, [⟨.right, "child of incarcerated parent", "protected from trauma at arrest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/b", some 5⟩, [⟨.right, "child of incarcerated parent", "informed of arrest age-appropriately", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/c", some 6⟩, [⟨.right, "child of incarcerated parent", "heard and respected by decision makers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/d", some 7⟩, [⟨.right, "child of incarcerated parent", "considered when parent decisions made", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/e", some 8⟩, [⟨.right, "child of incarcerated parent", "cared for prioritizing child needs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/f", some 9⟩, [⟨.right, "child of incarcerated parent", "speak with, see and touch parent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/g", some 10⟩, [⟨.right, "child of incarcerated parent", "informed about local support services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/h", some 11⟩, [⟨.right, "child of incarcerated parent", "not judged, labeled or blamed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/i", some 12⟩, [⟨.right, "child of incarcerated parent", "lifelong relationship with parent", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s423_400 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.establishment, "office of Corrections Ombudsman", "established in office of Governor", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Governor", "appoint Corrections Ombudsman", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s423_405 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.duty, "Corrections Ombudsman", "meet qualifications of judgment and experience", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [], true⟩,
    ⟨⟨x22, "2/a", some 2⟩, [⟨.prohibition, "Corrections Ombudsman", "actively involved in political party activities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/b", some 3⟩, [⟨.prohibition, "Corrections Ombudsman", "candidate for or hold public office", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/c", some 4⟩, [⟨.prohibition, "Corrections Ombudsman", "engage in other full-time occupation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s423_410 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.duty, "Corrections Ombudsman", "serve at Governor's pleasure", [], [], "", "4 years", "", [], ""⟩,
        ⟨.power, "Governor", "reappoint Corrections Ombudsman for additional terms", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s423_415 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.power, "Corrections Ombudsman", "appoint Deputy Ombudsman and subordinate employees", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Corrections Ombudsman", "prescribe duties and fix compensation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s423_420 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [], true⟩,
    ⟨⟨x25, "1", some 0⟩, [⟨.power, "Corrections Ombudsman", "investigate Department of Corrections actions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.power, "Corrections Ombudsman", "adopt rules for discharge of duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 2⟩, [⟨.power, "Corrections Ombudsman", "examine records by subpoena", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4", some 3⟩, [⟨.power, "Corrections Ombudsman", "enter and inspect department premises without notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "5", some 4⟩, [⟨.power, "Corrections Ombudsman", "subpoena persons and evidence for inquiry", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "6", some 5⟩, [⟨.power, "Corrections Ombudsman", "participate in conferences, inquiries, meetings, studies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "7", some 6⟩, [⟨.power, "Corrections Ombudsman", "sue in Marion County Circuit Court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "8", some 7⟩, [⟨.power, "Corrections Ombudsman", "establish and administer budget", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "9", some 8⟩, [⟨.power, "Corrections Ombudsman", "strengthen procedures lessening objectionable actions", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s423_425 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.duty, "Corrections Ombudsman", "investigate alleged improper corrections actions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x26, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x26, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x26, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x26, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x26, "2", some 6⟩, [⟨.power, "Corrections Ombudsman", "decide not to investigate", ["alternative remedy, frivolous, or delayed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/a", some 7⟩, [], true⟩,
    ⟨⟨x26, "2/b", some 8⟩, [], true⟩,
    ⟨⟨x26, "2/c", some 9⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s423_430 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [], true⟩,
    ⟨⟨x27, "1", some 0⟩, [⟨.duty, "Corrections Ombudsman", "prioritize actions not otherwise reviewable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.duty, "Corrections Ombudsman", "treat matters and identities confidentially", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 2⟩, [⟨.prohibition, "Corrections Ombudsman", "levy fees for complaints", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s423_435 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.duty, "Corrections Ombudsman", "state recommendations and reasons after investigation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x28, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x28, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x28, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x28, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x28, "1/f", some 6⟩, [], true⟩,
    ⟨⟨x28, "2", some 7⟩, [⟨.duty, "Department of Corrections", "inform ombudsman of action taken", ["ombudsman requests"], [], "within time specified", "", "", [], ""⟩,
        ⟨.power, "Corrections Ombudsman", "issue report", [], [], "after reasonable period", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 8⟩, [⟨.duty, "Corrections Ombudsman", "bring desirable statutory changes to legislature", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s423_440 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.procedure, "custodial facility", "forward custodial letter to ombudsman unopened", [], [], "immediately", "", "", [], ""⟩,
        ⟨.procedure, "custodial facility", "deliver ombudsman letter to person unopened", [], [], "immediately", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.right, "complainant", "free from penalties or sanctions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 2⟩, [⟨.right, "Corrections Ombudsman and staff", "same immunities as state judge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 3⟩, [⟨.exemption, "Corrections Ombudsman and staff", "not compelled to testify or produce", [], ["necessary to enforce ORS 423.400-423.450"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s423_445 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.right, "witness", "same privileges, immunities, fees, penalties", [], [], "", "", "ORS 183.440", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.procedure, "State Treasurer", "pay fees upon ombudsman certificate", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "witness", "advance tender of fees unnecessary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 2⟩, [⟨.right, "state agency representative", "actual necessary traveling expenses only", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s423_450 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.duty, "Marion County Circuit Court", "compel obedience by contempt proceedings", ["person willfully obstructs ombudsman"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s423_475 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.purpose, "Legislative Assembly", "partnership between state and counties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1", some 0⟩, [], true⟩,
    ⟨⟨x32, "2", some 1⟩, [], true⟩,
    ⟨⟨x32, "3", some 2⟩, [], true⟩,
    ⟨⟨x32, "4", some 3⟩, [], true⟩,
    ⟨⟨x32, "5", some 4⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s423_478 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [], true⟩,
    ⟨⟨x33, "1/a", some 1⟩, [⟨.duty, "Department of Corrections", "operate prisons for over 12 months", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/b", some 2⟩, [⟨.duty, "Department of Corrections", "provide central data tracking services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/b/A", some 3⟩, [], true⟩,
    ⟨⟨x33, "1/b/B", some 4⟩, [], true⟩,
    ⟨⟨x33, "1/c", some 5⟩, [⟨.duty, "Department of Corrections", "provide compact administration and jail inspections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 6⟩, [⟨.duty, "each county", "assume community supervision responsibilities", [], ["ORS 423.483"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2/a", some 7⟩, [], true⟩,
    ⟨⟨x33, "2/b", some 8⟩, [], true⟩,
    ⟨⟨x33, "2/c", some 9⟩, [], true⟩,
    ⟨⟨x33, "2/d", some 10⟩, [], true⟩,
    ⟨⟨x33, "2/e", some 11⟩, [], true⟩,
    ⟨⟨x33, "2/f", some 12⟩, [], true⟩,
    ⟨⟨x33, "3", some 13⟩, [⟨.power, "county supervisory authority", "execute sentence by non-incarceration sanctions", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county supervisory authority", "order sex offender to report", ["released under subsection"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3/a", some 14⟩, [⟨.procedure, "sex offender", "report upon release", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3/b", some 15⟩, [⟨.procedure, "sex offender", "report within 10 days of residence change", [], [], "within 10 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3/c", some 16⟩, [⟨.procedure, "sex offender", "report annually within 10 days of birthday", [], [], "within 10 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3/d", some 17⟩, [⟨.procedure, "sex offender", "report within 10 days of starting higher education", [], [], "within 10 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3/e", some 18⟩, [⟨.procedure, "sex offender", "report within 10 days of status change", [], [], "within 10 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4", some 19⟩, [], true⟩,
    ⟨⟨x33, "4/a", some 20⟩, [⟨.definition, "attends", "meaning given in ORS 163A.005", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "institution of higher education", "meaning given in ORS 163A.005", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "works", "meaning given in ORS 163A.005", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "carries on a vocation", "meaning given in ORS 163A.005", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4/b", some 21⟩, [⟨.definition, "designated drug-related misdemeanor", "enumerated drug misdemeanors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4/b/A", some 22⟩, [], true⟩,
    ⟨⟨x33, "4/b/B", some 23⟩, [], true⟩,
    ⟨⟨x33, "4/b/C", some 24⟩, [], true⟩,
    ⟨⟨x33, "4/b/D", some 25⟩, [], true⟩,
    ⟨⟨x33, "4/b/E", some 26⟩, [], true⟩,
    ⟨⟨x33, "4/b/F", some 27⟩, [], true⟩,
    ⟨⟨x33, "4/b/G", some 28⟩, [], true⟩,
    ⟨⟨x33, "4/b/H", some 29⟩, [], true⟩,
    ⟨⟨x33, "4/b/I", some 30⟩, [], true⟩,
    ⟨⟨x33, "4/b/J", some 31⟩, [], true⟩,
    ⟨⟨x33, "4/b/K", some 32⟩, [], true⟩,
    ⟨⟨x33, "4/b/L", some 33⟩, [], true⟩,
    ⟨⟨x33, "4/b/M", some 34⟩, [], true⟩,
    ⟨⟨x33, "4/b/N", some 35⟩, [], true⟩,
    ⟨⟨x33, "4/b/O", some 36⟩, [], true⟩,
    ⟨⟨x33, "4/b/P", some 37⟩, [], true⟩,
    ⟨⟨x33, "4/b/Q", some 38⟩, [], true⟩,
    ⟨⟨x33, "4/b/R", some 39⟩, [], true⟩,
    ⟨⟨x33, "4/b/S", some 40⟩, [], true⟩,
    ⟨⟨x33, "4/b/T", some 41⟩, [], true⟩,
    ⟨⟨x33, "4/b/U", some 42⟩, [], true⟩,
    ⟨⟨x33, "4/b/V", some 43⟩, [], true⟩,
    ⟨⟨x33, "4/c", some 44⟩, [⟨.definition, "designated person misdemeanor", "enumerated person misdemeanors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4/c/A", some 45⟩, [], true⟩,
    ⟨⟨x33, "4/c/B", some 46⟩, [], true⟩,
    ⟨⟨x33, "4/c/C", some 47⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47]⟩

noncomputable def c_s423_480 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [⟨.power, "Department of Corrections", "adopt rules for supervision visit standards", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s423_483 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1/a", some 1⟩, [⟨.effect, "baseline funding", "current service level for offender management", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/b", some 2⟩, [⟨.prohibition, "Legislative Assembly", "decrease baseline funding under ORS 137.633", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 3⟩, [⟨.power, "county", "discontinue participation by written notice", ["appropriation less than baseline"], [], "180 days prior", "", "", [], ""⟩,
        ⟨.effect, "correctional services responsibility", "reverts to department upon discontinuance", [], ["misdemeanor offenders not drug/person"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 4⟩, [], true⟩,
    ⟨⟨x35, "3/a", some 5⟩, [⟨.definition, "current service level", "calculated cost of continuing programs adjusted", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3/b", some 6⟩, [⟨.definition, "designated drug-related misdemeanor", "meaning given in ORS 423.478", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3/c", some 7⟩, [⟨.definition, "designated person misdemeanor", "meaning given in ORS 423.478", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s423_486 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [⟨.duty, "Department of Corrections", "conduct study of actual county costs", [], [], "every six years from 2012", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 1⟩, [⟨.power, "Department of Corrections", "adopt rules to carry out section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s423_490 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [], true⟩,
    ⟨⟨x37, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x37, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x37, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x37, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x37, "2", some 5⟩, [⟨.duty, "Department of Corrections", "reimburse counties for ORS 813.011 incarceration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3", some 6⟩, [⟨.power, "Department of Corrections", "adopt rules prescribing claim submission manner", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Department of Corrections", "calculate reimbursement at ORS 423.530 rate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "4", some 7⟩, [⟨.appropriation, "Department of Corrections", "reimbursements made from appropriated moneys", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s423_497 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [⟨.duty, "each county", "conduct national criminal history check", [], [], "", "", "during intake process", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [⟨.duty, "each county", "develop procedures ensuring results before release", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3", some 2⟩, [⟨.duty, "state", "reimburse county for criminal checks", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s423_500 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "", none⟩, [], true⟩,
    ⟨⟨x39, "1", some 0⟩, [⟨.definition, "Director", "Director of Department of Corrections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [⟨.definition, "Department", "Department of Corrections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "3", some 2⟩, [⟨.definition, "Plan", "biennial community corrections plan", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s423_505 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "", none⟩, [⟨.purpose, "Legislative Assembly", "state-county partnership for community corrections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1", some 0⟩, [], true⟩,
    ⟨⟨x40, "2", some 1⟩, [], true⟩,
    ⟨⟨x40, "3", some 2⟩, [], true⟩,
    ⟨⟨x40, "4", some 3⟩, [], true⟩,
    ⟨⟨x40, "5", some 4⟩, [], true⟩,
    ⟨⟨x40, "6", some 5⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s423_520 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "", none⟩, [⟨.duty, "Department of Corrections", "make grants for community corrections programs", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Corrections", "require grant recipients to share data", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s423_525 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "1", some 0⟩, [⟨.duty, "county, group or entity", "apply to Director for funding", [], [], "", "", "prescribed manner and form", [], ""⟩,
        ⟨.duty, "county, group or entity", "include community corrections plan in application", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Corrections", "provide consultation and technical assistance to counties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2/a", some 2⟩, [⟨.permission, "county, group or entity", "apply for correctional facility funding", [], [], "July 1, 1995 to June 30, 1999", "", "", [], ""⟩,
        ⟨.duty, "Department of Corrections", "review correctional facility funding application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2/b/A", some 4⟩, [⟨.duty, "Department of Corrections", "present approved application with financing request", ["application approved"], [], "", "", "", [], ""⟩,
        ⟨.permission, "Department of Corrections", "finance facility with financing agreements", ["Treasurer and Director DAS approve"], ["subparagraph (B)"], "", "", "", [], ""⟩,
        ⟨.effect, "financing decisions under section", "final and not subject to judicial review", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2/b/B", some 5⟩, [⟨.effect, "requests to finance facility projects", "subject to approval of Legislative Assembly", ["submitted after February 22, 1996", "unapproved when session convenes"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2/c", some 6⟩, [⟨.duty, "county, group or entity and department", "enter into written construction administration agreement", [], [], "after approval, before soliciting bids", "", "", [], ""⟩,
        ⟨.power, "Governor", "decide terms of written agreement", ["parties unable to agree"], [], "", "", "", [], ""⟩,
        ⟨.effect, "Governor's decision", "final", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2/d", some 7⟩, [⟨.duty, "administering entity", "conduct project administration pursuant to agreement", [], [], "after approval of construction project", "", "", [], ""⟩,
        ⟨.duty, "county, group or entity", "submit capacity-reducing or material change orders", [], [], "", "", "required by agreement", [], ""⟩,
        ⟨.effect, "change order or alteration", "not effective until approved by department", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Corrections", "consider material adverse impact of change order", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "Department of Corrections", "rely on opinions of DOJ, bond counsel, advisers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "3", some 8⟩, [⟨.definition, "financing agreement", "lease purchase, installment sale, loan or other agreement", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "state", "need not own or operate facility to finance", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "state, entity, county or group", "enter into agreements to acquire or secure financing", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "property rights", "includes leasehold mortgages under leases from counties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "4", some 9⟩, [⟨.power, "county", "convey or lease property to state to finance facility", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "state", "reconvey interest or terminate leasehold to county", ["satisfaction of financing agreement"], [], "", "", "", [], ""⟩,
        ⟨.power, "state", "grant leases, subleases, security interests to trustees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "5", some 10⟩, [⟨.power, "Director of DAS", "bill Department of Corrections for facility financing", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Corrections", "pay amounts billed", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Corrections and DAS", "include due amounts in Governor's budget", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "amounts payable by state", "limited to available funds", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "lender, trustee, holder or county", "claim recourse against state funds other than available", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "6", some 11⟩, [⟨.power, "Director of Department of Corrections", "adopt rules to administer and implement statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "7", some 12⟩, [⟨.duty, "county and department", "enter into intergovernmental agreement with plan", ["county assumes responsibility under statutes"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county and department", "include reducing future criminal conduct in objectives", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county and department", "include data collection and analysis evaluating conduct", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "8", some 13⟩, [⟨.duty, "community corrections plans", "comply with rules adopted pursuant to statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "8/a", some 14⟩, [⟨.duty, "community corrections plans", "include structure and sanctions for qualifying parolees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "8/b", some 15⟩, [⟨.duty, "community corrections plans", "include structure and sanctions for qualifying probationers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "8/c", some 16⟩, [⟨.duty, "community corrections plans", "include structure and sanctions for post-prison supervision offenders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "8/d", some 17⟩, [⟨.duty, "community corrections plans", "include structure and sanctions for short-term incarceration offenders", [], [], "sentenced on or after January 1, 1997", "12 months or less", "", [], ""⟩], true⟩,
    ⟨⟨x42, "8/e", some 18⟩, [⟨.duty, "community corrections plans", "include structure and sanctions for short-term sanctioned violators", [], [], "sanctioned on or after January 1, 1997", "12 months or less", "", [], ""⟩], true⟩,
    ⟨⟨x42, "8/f", some 19⟩, [⟨.duty, "community corrections plans", "include structure and sanctions for conditional releasees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "9", some 20⟩, [⟨.duty, "community corrections plans", "designate community corrections manager", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "10", some 21⟩, [⟨.prohibition, "county", "effect amendment to plan without notice to director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "11", some 22⟩, [⟨.effect, "state funding obligation and scheduling", "dependent on ability to access public security markets", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "12", some 23⟩, [], true⟩,
    ⟨⟨x42, "12/a", some 24⟩, [⟨.duty, "Department of Corrections", "evaluate community corrections policy", [], [], "by January 1 of odd-numbered years", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "12/b", some 25⟩, [⟨.duty, "Department of Corrections", "assess effectiveness of local revocation options", [], [], "by January 1 of odd-numbered years", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "13", some 26⟩, [⟨.definition, "designated drug-related misdemeanor", "meaning given in ORS 423.478", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "designated person misdemeanor", "meaning given in ORS 423.478", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26]⟩

noncomputable def c_s423_530 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "1", some 0⟩, [⟨.appropriation, "Department of Corrections", "Grant-in-Aid Program appropriated for management, support, supervision", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Corrections", "determine each county's percentage share", [], [], "prior to July 1 of odd-numbered years", "", "", [], ""⟩,
        ⟨.procedure, "Department of Corrections", "share based on weighted formula adopted by rule", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Corrections", "consult broad based committee when adopting rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2", some 1⟩, [⟨.prohibition, "Department of Corrections", "reduce county corrections funding", [], ["Legislative Assembly or Emergency Board action"], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Corrections", "make reductions proportionately using applicable formula", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s423_535 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "1", some 0⟩, [⟨.duty, "county", "have biennial community corrections plan", [], [], "prior to receiving funds", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "2", some 1⟩, [⟨.duty, "county and Department of Corrections", "enter into intergovernmental agreement referring to plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "3", some 2⟩, [⟨.power, "county", "contract with public or private agencies for services", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s423_540 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "", none⟩, [⟨.duty, "Director of Department of Corrections", "biennially review county's compliance with agreement", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county", "substantially comply with intergovernmental agreement and plan", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director of Department of Corrections", "contact county and offer technical assistance", ["reasonable grounds of noncompliance exist"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director of Department of Corrections", "conduct compliance hearing on 30 days' notice", ["county does not resolve noncompliance"], [], "at least 30 days' notice", "", "", [], ""⟩,
        ⟨.power, "Director of Department of Corrections", "suspend county funding until compliance occurs", [], [], "after technical assistance and hearing", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s423_549 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "1", some 0⟩, [⟨.effect, "state community corrections branch positions", "abolished", [], [], "on January 1, 1997", "", "", [], ""⟩,
        ⟨.power, "counties", "sole discretion in operations, wages and hiring", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "section implementation", "does not give rise to bargaining obligation", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Corrections", "first offer affected employees vacant branch positions", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "hiring preference for affected employees", "lapses 90 days after operative date", [], [], "after 90 days", "", "", [], ""⟩,
        ⟨.power, "Department of Corrections", "sole discretion in selecting and filling positions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2", some 1⟩, [⟨.duty, "county", "pay affected employee previous state salary or wage", [], [], "January 1, 1997 through June 30, 1997", "", "", [], ""⟩,
        ⟨.duty, "county", "pay nonsupervisory employee top step state wage", ["former state supervisor hired in nonsupervisory position"], [], "January 1, 1997 through June 30, 1997", "", "", [], ""⟩,
        ⟨.duty, "county", "provide same benefits as existing county employees", [], [], "January 1, 1997 through June 30, 1997", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s423_555 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "", none⟩, [⟨.duty, "Department of Corrections", "establish and operate evaluation and information system", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Corrections", "permit ongoing evaluation of services and conduct", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s423_557 : Coverage :=
  ⟨x48, [
    ⟨⟨x48, "1", some 0⟩, [⟨.definition, "recidivism", "arrest, conviction, or incarceration for new crime", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "1/a", some 1⟩, [⟨.definition, "recidivism", "new crime within three years of previous conviction", [], [], "", "3 years or less", "", [], ""⟩], true⟩,
    ⟨⟨x48, "1/b", some 2⟩, [⟨.definition, "recidivism", "new crime within three years of release", [], [], "", "3 years or less", "", [], ""⟩], true⟩,
    ⟨⟨x48, "2", some 3⟩, [⟨.duty, "public body", "include defined recidivism in statistical evaluation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s423_560 : Coverage :=
  ⟨x49, [
    ⟨⟨x49, "1", some 0⟩, [⟨.duty, "board of county commissioners", "convene local public safety coordinating council", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "1/a", some 1⟩, [⟨.duty, "police chiefs in county", "select police chief for council", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "1/b", some 2⟩, [⟨.duty, "county sheriff or sheriffs", "serve on or select sheriff for council", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "1/c", some 3⟩, [⟨.duty, "district attorney or district attorneys", "serve on or select DA for council", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "1/d", some 4⟩, [⟨.duty, "presiding judge of judicial district", "appoint state court judge and defense attorney", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "1/e", some 5⟩, [⟨.duty, "county commissioners", "appoint corrections, health, victim, and citizen members", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "1/f", some 6⟩, [⟨.duty, "cities in county", "select city councilor or mayor and manager", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "1/g", some 7⟩, [⟨.duty, "Superintendent of State Police", "select nonvoting State Police representative", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "1/h", some 8⟩, [⟨.duty, "Director of Oregon Youth Authority", "select nonvoting Oregon Youth Authority representative", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "2", some 9⟩, [⟨.power, "boards of county commissioners", "jointly convene single regional council by agreement", [], [], "", "", "", [], ""⟩,
        ⟨.power, "local officials", "combine council with local criminal justice advisory council", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "3", some 10⟩, [], true⟩,
    ⟨⟨x49, "3/a", some 11⟩, [], true⟩,
    ⟨⟨x49, "3/a/A", some 12⟩, [⟨.duty, "local public safety coordinating council", "recommend plan for state resources for local offenders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "3/a/B", some 13⟩, [⟨.duty, "local public safety coordinating council", "recommend plan for resources for juvenile offenders", [], [], "", "age 15 through 17", "", [], ""⟩], true⟩,
    ⟨⟨x49, "3/b", some 14⟩, [⟨.duty, "local public safety coordinating council", "coordinate local criminal justice policy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "4", some 15⟩, [⟨.prohibition, "local public safety coordinating council", "count nonvoting members in determining quorum", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "5", some 16⟩, [⟨.power, "council", "act by majority vote of quorum", ["quorum is present"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "6", some 17⟩, [⟨.duty, "appointing authorities", "fill vacancy within three months or soonest", [], [], "within 3 months", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s423_565 : Coverage :=
  ⟨x50, [
    ⟨⟨x50, "", none⟩, [], true⟩,
    ⟨⟨x50, "1", some 0⟩, [⟨.duty, "local public safety coordinating council", "recommend plan for state resources for adjudicated youth", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "2", some 1⟩, [⟨.duty, "local public safety coordinating council", "coordinate local juvenile justice policy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "3", some 2⟩, [⟨.duty, "local public safety coordinating council", "recommend plan to prevent criminal involvement by youth", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "4", some 3⟩, [⟨.duty, "local public safety coordinating council", "create facility advisory subcommittee", ["provided information described in ORS 169.690"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "4/a", some 4⟩, [⟨.duty, "local public safety coordinating council", "include affected law enforcement officer on subcommittee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "4/b", some 5⟩, [⟨.duty, "local public safety coordinating council", "include district attorney on subcommittee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "4/c", some 6⟩, [⟨.duty, "local public safety coordinating council", "include mental health director on subcommittee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "4/d", some 7⟩, [⟨.duty, "local public safety coordinating council", "include city council or county board designee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "4/e", some 8⟩, [⟨.duty, "local public safety coordinating council", "include mental illness advocate on subcommittee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "4/f", some 9⟩, [⟨.duty, "local public safety coordinating council", "include consumer on subcommittee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "5", some 10⟩, [⟨.duty, "local public safety coordinating council", "annually review plan and make recommendations to DA", ["written plan provided under ORS 165.127"], [], "annually", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s423_569 : Coverage :=
  ⟨x51, [
    ⟨⟨x51, "1", some 0⟩, [⟨.duty, "board or boards of county commissioners", "publish annual summary of response changes", [], [], "annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "2", some 1⟩, [⟨.duty, "board or boards of county commissioners", "provide summary to coordinating council and CJC", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s423_600 : Coverage :=
  ⟨x52, [
    ⟨⟨x52, "", none⟩, [], true⟩,
    ⟨⟨x52, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "restorative justice programs promote healing and rehabilitation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "2", some 1⟩, [⟨.purpose, "Legislative Assembly", "open communication essential to restorative justice programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "3", some 2⟩, [⟨.purpose, "Legislative Assembly", "facilitated dialogue and letter bank communications confidential", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s423_605 : Coverage :=
  ⟨x53, [
    ⟨⟨x53, "", none⟩, [⟨.definition, "facilitated dialogue and responsibility letter bank program communications", "all communications in program under department rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "1", some 0⟩, [⟨.definition, "facilitated dialogue and responsibility letter bank program communications", "memoranda, forms, documents, and letters prepared", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "2", some 1⟩, [⟨.definition, "facilitated dialogue and responsibility letter bank program communications", "communications during intake, preparation, meetings, and post-dialogue", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "3", some 2⟩, [⟨.definition, "facilitated dialogue and responsibility letter bank program communications", "materials or recordings submitted in letter bank program", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s423_610 : Coverage :=
  ⟨x54, [
    ⟨⟨x54, "1", some 0⟩, [⟨.exemption, "facilitators, committee members and staff", "compelled to testify or produce evidence", [], ["rules under ORS 423.615"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "2", some 1⟩, [⟨.exemption, "facilitators, committee members and staff", "civilly liable for assistance efforts", [], ["bad faith, malice, or willful disregard"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "3", some 2⟩, [⟨.duty, "any person", "keep communications confidential; not disclose", [], ["rules under ORS 423.615"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "4", some 3⟩, [⟨.prohibition, "any person", "admit communications as evidence in proceedings", [], ["rules under ORS 423.615"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s423_615 : Coverage :=
  ⟨x55, [
    ⟨⟨x55, "", none⟩, [⟨.duty, "Department of Corrections", "adopt rules to carry out provisions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s423_010, c_s423_020, c_s423_030, c_s423_035, c_s423_045, c_s423_055, c_s423_070, c_s423_075, c_s423_076, c_s423_077, c_s423_078, c_s423_085, c_s423_090, c_s423_093, c_s423_097, c_s423_100, c_s423_105, c_s423_110, c_s423_120, c_s423_150, c_s423_160, c_s423_400, c_s423_405, c_s423_410, c_s423_415, c_s423_420, c_s423_425, c_s423_430, c_s423_435, c_s423_440, c_s423_445, c_s423_450, c_s423_475, c_s423_478, c_s423_480, c_s423_483, c_s423_486, c_s423_490, c_s423_497, c_s423_500, c_s423_505, c_s423_520, c_s423_525, c_s423_530, c_s423_535, c_s423_540, c_s423_549, c_s423_555, c_s423_557, c_s423_560, c_s423_565, c_s423_569, c_s423_600, c_s423_605, c_s423_610, c_s423_615]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s423_010, c_s423_020, c_s423_030, c_s423_035, c_s423_045, c_s423_055, c_s423_070, c_s423_075, c_s423_076, c_s423_077, c_s423_078, c_s423_085, c_s423_090, c_s423_093, c_s423_097, c_s423_100, c_s423_105, c_s423_110, c_s423_120, c_s423_150, c_s423_160, c_s423_400, c_s423_405, c_s423_410, c_s423_415, c_s423_420, c_s423_425, c_s423_430, c_s423_435, c_s423_440, c_s423_445, c_s423_450, c_s423_475, c_s423_478, c_s423_480, c_s423_483, c_s423_486, c_s423_490, c_s423_497, c_s423_500, c_s423_505, c_s423_520, c_s423_525].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s423_530, c_s423_535, c_s423_540, c_s423_549, c_s423_555, c_s423_557, c_s423_560, c_s423_565, c_s423_569, c_s423_600, c_s423_605, c_s423_610, c_s423_615].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T423.N0
