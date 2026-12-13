import UsLaw.Kernel.Norm
import States.OR.Code.T321.S0

namespace States.OR.Rules.Code.T321.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T321.«s321.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T321.«s321.011»
noncomputable abbrev x2 : Sec := States.OR.Code.T321.«s321.012»
noncomputable abbrev x3 : Sec := States.OR.Code.T321.«s321.015»
noncomputable abbrev x4 : Sec := States.OR.Code.T321.«s321.017»
noncomputable abbrev x5 : Sec := States.OR.Code.T321.«s321.035»
noncomputable abbrev x6 : Sec := States.OR.Code.T321.«s321.045»
noncomputable abbrev x7 : Sec := States.OR.Code.T321.«s321.145»
noncomputable abbrev x8 : Sec := States.OR.Code.T321.«s321.152»
noncomputable abbrev x9 : Sec := States.OR.Code.T321.«s321.185»
noncomputable abbrev x10 : Sec := States.OR.Code.T321.«s321.201»
noncomputable abbrev x11 : Sec := States.OR.Code.T321.«s321.204»
noncomputable abbrev x12 : Sec := States.OR.Code.T321.«s321.207»
noncomputable abbrev x13 : Sec := States.OR.Code.T321.«s321.210»
noncomputable abbrev x14 : Sec := States.OR.Code.T321.«s321.213»
noncomputable abbrev x15 : Sec := States.OR.Code.T321.«s321.216»
noncomputable abbrev x16 : Sec := States.OR.Code.T321.«s321.219»
noncomputable abbrev x17 : Sec := States.OR.Code.T321.«s321.222»
noncomputable abbrev x18 : Sec := States.OR.Code.T321.«s321.257»
noncomputable abbrev x19 : Sec := States.OR.Code.T321.«s321.259»
noncomputable abbrev x20 : Sec := States.OR.Code.T321.«s321.262»
noncomputable abbrev x21 : Sec := States.OR.Code.T321.«s321.267»
noncomputable abbrev x22 : Sec := States.OR.Code.T321.«s321.272»
noncomputable abbrev x23 : Sec := States.OR.Code.T321.«s321.347»
noncomputable abbrev x24 : Sec := States.OR.Code.T321.«s321.348»
noncomputable abbrev x25 : Sec := States.OR.Code.T321.«s321.349»
noncomputable abbrev x26 : Sec := States.OR.Code.T321.«s321.354»
noncomputable abbrev x27 : Sec := States.OR.Code.T321.«s321.358»
noncomputable abbrev x28 : Sec := States.OR.Code.T321.«s321.359»
noncomputable abbrev x29 : Sec := States.OR.Code.T321.«s321.362»
noncomputable abbrev x30 : Sec := States.OR.Code.T321.«s321.366»
noncomputable abbrev x31 : Sec := States.OR.Code.T321.«s321.367»
noncomputable abbrev x32 : Sec := States.OR.Code.T321.«s321.390»
noncomputable abbrev x33 : Sec := States.OR.Code.T321.«s321.550»
noncomputable abbrev x34 : Sec := States.OR.Code.T321.«s321.560»
noncomputable abbrev x35 : Sec := States.OR.Code.T321.«s321.570»
noncomputable abbrev x36 : Sec := States.OR.Code.T321.«s321.580»
noncomputable abbrev x37 : Sec := States.OR.Code.T321.«s321.600»
noncomputable abbrev x38 : Sec := States.OR.Code.T321.«s321.609»
noncomputable abbrev x39 : Sec := States.OR.Code.T321.«s321.682»
noncomputable abbrev x40 : Sec := States.OR.Code.T321.«s321.684»
noncomputable abbrev x41 : Sec := States.OR.Code.T321.«s321.686»
noncomputable abbrev x42 : Sec := States.OR.Code.T321.«s321.700»
noncomputable abbrev x43 : Sec := States.OR.Code.T321.«s321.703»
noncomputable abbrev x44 : Sec := States.OR.Code.T321.«s321.706»
noncomputable abbrev x45 : Sec := States.OR.Code.T321.«s321.709»
noncomputable abbrev x46 : Sec := States.OR.Code.T321.«s321.712»
noncomputable abbrev x47 : Sec := States.OR.Code.T321.«s321.716»
noncomputable abbrev x48 : Sec := States.OR.Code.T321.«s321.719»
noncomputable abbrev x49 : Sec := States.OR.Code.T321.«s321.722»
noncomputable abbrev x50 : Sec := States.OR.Code.T321.«s321.726»
noncomputable abbrev x51 : Sec := States.OR.Code.T321.«s321.733»
noncomputable abbrev x52 : Sec := States.OR.Code.T321.«s321.741»
noncomputable abbrev x53 : Sec := States.OR.Code.T321.«s321.746»
noncomputable abbrev x54 : Sec := States.OR.Code.T321.«s321.751»
noncomputable abbrev x55 : Sec := States.OR.Code.T321.«s321.754»
noncomputable abbrev x56 : Sec := States.OR.Code.T321.«s321.805»
noncomputable abbrev x57 : Sec := States.OR.Code.T321.«s321.808»
noncomputable abbrev x58 : Sec := States.OR.Code.T321.«s321.817»
noncomputable abbrev x59 : Sec := States.OR.Code.T321.«s321.824»
noncomputable abbrev x60 : Sec := States.OR.Code.T321.«s321.829»
noncomputable abbrev x61 : Sec := States.OR.Code.T321.«s321.833»
noncomputable abbrev x62 : Sec := States.OR.Code.T321.«s321.839»
noncomputable abbrev x63 : Sec := States.OR.Code.T321.«s321.842»
noncomputable abbrev x64 : Sec := States.OR.Code.T321.«s321.845»
noncomputable abbrev x65 : Sec := States.OR.Code.T321.«s321.848»
noncomputable abbrev x66 : Sec := States.OR.Code.T321.«s321.855»
noncomputable abbrev x67 : Sec := States.OR.Code.T321.«s321.991»

noncomputable def c_s321_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Consumer Price Index", "Consumer Price Index for All Urban Consumers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Forestland", "any land producing forest products", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "Forest products", "products from harvested timber", [], ["short rotation fiber", "western juniper"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "Harvest", "point cut timber is first measured", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.definition, "Merchantable stand of timber", "forestland stand containing harvestable timber", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 5⟩, [⟨.definition, "Owner of timber", "person holding title to harvested timber", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/a", some 6⟩, [], true⟩,
    ⟨⟨x0, "6/b", some 7⟩, [], true⟩,
    ⟨⟨x0, "6/c", some 8⟩, [], true⟩,
    ⟨⟨x0, "7", some 9⟩, [⟨.definition, "Taxes", "taxes provided for in ORS 321.015", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8", some 10⟩, [⟨.definition, "Taxpayer", "owner of timber at harvest time", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "9", some 11⟩, [⟨.definition, "Timber", "measurable logs and other forest products", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s321_011 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.purpose, "State of Oregon", "prevent and suppress forest fires", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "recognize tree species differences by region", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.purpose, "Legislative Assembly", "recognize fire protection and logging differences", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.purpose, "Legislative Assembly", "establish forestland classifications", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s321_012 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.purpose, "Legislative Assembly", "share public responsibility for fire suppression", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s321_015 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "taxpayers", "pay 90 cents privilege tax per MBF", [], [], "calendar years 2026 and 2027", "90.00 cents per MBF", "", [], ""⟩,
        ⟨.duty, "Department of Revenue", "transfer proceeds to Research and Experiment Account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/a", some 2⟩, [⟨.duty, "taxpayers", "pay one dollar harvest tax per MBF", [], [], "", "one dollar per MBF", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b/A", some 4⟩, [⟨.procedure, "Department of Revenue", "adjust rate by Consumer Price Index percentage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b/B", some 5⟩, [⟨.procedure, "Department of Revenue", "round adjusted rate to nearest tenth cent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 6⟩, [⟨.duty, "taxpayers", "pay 265.44 cents privilege tax per MBF", [], [], "calendar years 2026 and 2027", "265.44 cents per MBF", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 9⟩, [⟨.duty, "taxpayers", "pay 21 cents privilege tax per MBF", [], [], "calendar years 2026 and 2027", "21 cents per MBF", "", [], ""⟩,
        ⟨.duty, "Department of Revenue", "transfer proceeds to ORS 350.520 subaccount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 10⟩, [⟨.procedure, "Department of Revenue", "measure taxes by log scale in board-feet", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Revenue", "require taxpayer to adopt another log scale", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "6", some 11⟩, [⟨.exemption, "taxpayer", "first 25,000 board feet harvested annually", [], [], "", "first 25,000 feet", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7/a", some 13⟩, [⟨.procedure, "Legislative Assembly", "begin considering biennial harvest tax rates", [], [], "by March 10 odd-numbered years", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7/b", some 14⟩, [⟨.duty, "State Forestry Department", "provide timber harvest data upon request", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 4, some 5, some 6, some 9, some 10, some 11, some 13, some 14]⟩

noncomputable def c_s321_017 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.effect, "ORS 321.015(1)-(4)", "additional privilege tax levied upon taxpayers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 3⟩, [⟨.power, "board of directors", "establish annual tax rate up to 75c", [], [], "beginning of calendar year", "maximum 75 cents adjusted", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 4⟩, [⟨.procedure, "Department of Revenue", "measure tax under ORS 321.015(5) and (6)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 5⟩, [⟨.duty, "taxpayer", "pay tax to Department of Revenue", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 6⟩, [⟨.duty, "taxpayer", "remit tax revenue to State Treasurer", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "deposit revenue in suspense account", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "deposit balance in Resources Institute Fund", [], [], "after payment of refunds", "", "", [], ""⟩], true⟩],
    [some 0, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s321_035 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.effect, "Department of Revenue", "calculate moneys available in Protection Fund", [], [], "as of February 16", "", "ORS 477.750", [], ""⟩], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x5, "2", some 3⟩, [⟨.purpose, "Legislative Assembly", "recognize insurance principle for fire control", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s321_045 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "taxpayers", "pay taxes levied under ORS 321.015", [], [], "annually on or before April 15", "", "", [], ""⟩,
        ⟨.effect, "unpaid tax", "delinquent if not paid by due date", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "taxpayer", "file verified return with tax remittance", [], [], "on or before April 15", "", "", [], ""⟩,
        ⟨.power, "Department of Revenue", "allow filing extension up to 30 days", ["good cause", "written application"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.procedure, "Department of Revenue", "credit payments first to penalty, then tax", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [⟨.duty, "taxpayer", "file quarterly estimate and pay estimated tax", ["liability over $1,500"], [], "last day of month following quarter", "", "", [], ""⟩,
        ⟨.duty, "taxpayer", "remit balance of estimated tax", [], [], "on or before January 31", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 4⟩, [⟨.exemption, "taxpayer", "no penalty or interest on estimated tax", ["timely remittance meets statutory minimum"], [], "", "", "", [], ""⟩,
        ⟨.penalty, "taxpayer", "interest assessed on estimated tax underpayment", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "taxpayer", "ORS chapters 305 and 314 penalties", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s321_145 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "taxpayers", "remit tax revenue to State Treasurer", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "deposit revenue in suspense account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.appropriation, "Department of Revenue", "appropriated moneys for audited approved refunds", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Department of Revenue", "apply delinquent amounts against refund", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Revenue", "charge refund against tax revenue on records", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s321_152 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "Department of Revenue", "transfer quarterly suspense balances to accounts", [], [], "quarterly on 10th", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "Department of Revenue", "transfer ORS 321.015(1) moneys to Experiment Account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.duty, "Department of Revenue", "transfer ORS 321.015(3) moneys to Forestry Department", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "State Forester", "appropriated continuously for Oregon Forest Practices Act", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 3⟩, [⟨.duty, "Department of Revenue", "transfer ORS 321.015(2) moneys to Protection Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 4⟩, [⟨.duty, "Department of Revenue", "transfer ORS 321.015(4) moneys to subaccount", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s321_185 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.establishment, "State Treasury", "Forest Research and Experiment Account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Higher Education Coordinating Commission", "appropriated continuously for Oregon State University", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.appropriation, "Forest Research and Experiment Account", "consists of harvest tax allocations", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s321_201 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.definition, "forestland", "western forestland or eastern forestland", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s321_204 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.purpose, "Legislative Assembly", "annually determine forestland values", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s321_207 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.power, "Department of Revenue", "develop valuation models by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.permission, "Department of Revenue", "consider sales, stumpage, log prices, market factors", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s321_210 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "Department of Revenue", "give notice of proposed assessed values", [], [], "on or before April 1", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.duty, "Department of Revenue", "propose values for western and eastern classes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.duty, "Department of Revenue", "give notice of proposed assessed values", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/a", some 3⟩, [], true⟩,
    ⟨⟨x13, "3/b", some 4⟩, [], true⟩,
    ⟨⟨x13, "4", some 5⟩, [⟨.duty, "Department of Revenue", "include values, model, data, hearing info", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4/a", some 6⟩, [], true⟩,
    ⟨⟨x13, "4/b", some 7⟩, [], true⟩,
    ⟨⟨x13, "4/c", some 8⟩, [], true⟩,
    ⟨⟨x13, "4/d", some 9⟩, [], true⟩,
    ⟨⟨x13, "5", some 10⟩, [⟨.right, "members of public", "submit written comments on proposed values", [], [], "on or before May 1", "", "", [], ""⟩,
        ⟨.duty, "Department of Revenue", "consider timely comments before certifying values", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "6", some 11⟩, [⟨.duty, "Department of Revenue", "conduct public hearing on proposed values", [], [], "", "", "", [], ""⟩,
        ⟨.right, "any person", "provide testimony on proposed values at hearing", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s321_213 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.power, "Department of Revenue", "convene forestland value advisory committee", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director of Department of Revenue", "appoint members representing diverse forestland interests", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.duty, "Department of Revenue", "provide staff and administrative support", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s321_216 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "Department of Revenue", "adopt and certify specially assessed values", [], [], "on or before June 1", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.effect, "certified specially assessed values", "constitute real market value and assessed values", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x15, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x15, "3", some 4⟩, [⟨.duty, "county assessors", "develop tables expressing values per acre", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s321_219 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.right, "five or more taxpayers", "appeal certified specially assessed values", ["own at least five percent forestland"], [], "after certification, before July 1", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.procedure, "taxpayers", "appeal by joint petition to Tax Court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [⟨.duty, "taxpayers", "give notice of appeal per department rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 3⟩, [⟨.effect, "certified values", "entered on tax roll despite appeal", [], ["appeal resolved before September 15"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 4⟩, [], true⟩,
    ⟨⟨x16, "5/a", some 5⟩, [⟨.effect, "tax refund from value decrease", "made by reducing following year tax", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5/b", some 6⟩, [⟨.effect, "additional taxes from value increase", "payable without interest if paid timely", [], [], "before 16th of following month", "", "", [], ""⟩,
        ⟨.penalty, "taxpayer", "delinquency interest on unpaid additional taxes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s321_222 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.procedure, "appellant of forestland value", "appeal to property value appeals board", [], ["appeal of certified specially assessed value"], "", "", "manner in ORS 309.100", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s321_257 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [], true⟩,
    ⟨⟨x18, "1", some 0⟩, [⟨.definition, "Department", "Department of Revenue", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.definition, "Forestland", "designated forestland or land with that highest use", [], [], "", "", "western Oregon", [], ""⟩,
        ⟨.effect, "isolated openings necessary for sound management", "deemed forestland", [], [], "", "", "western Oregon", [], ""⟩,
        ⟨.definition, "Forestland", "excludes buildings, structures, machinery, equipment, fixtures", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "Forestland", "includes roads described in ORS 308.236", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [⟨.definition, "Land class or land classes", "one of eight department forestland classifications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 3⟩, [⟨.definition, "State Forester", "State Forester or authorized representative", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5", some 4⟩, [⟨.definition, "Sustained yield management", "growing and harvesting continuous timber crops", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "6", some 5⟩, [⟨.definition, "Taxing district or district", "corporation vested with property tax power", [], [], "", "", "western Oregon", [], ""⟩], true⟩,
    ⟨⟨x18, "7", some 6⟩, [⟨.definition, "Timber", "measurable logs and determined forest products", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "8", some 7⟩, [⟨.definition, "Western Oregon", "Oregon portion west of defined boundary line", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s321_259 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [], true⟩,
    ⟨⟨x19, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "multiple yearly taxation on timber discourages conservation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.purpose, "Legislative Assembly", "state interests best served by sustained yield", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.purpose, "Legislative Assembly", "timber should be treated as crop", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 3⟩, [⟨.purpose, "Legislative Assembly", "forestland should be taxed on production value", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s321_262 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [], true⟩,
    ⟨⟨x20, "1", some 0⟩, [⟨.purpose, "ORS 321.257 to 321.390", "impose western Oregon special assessment program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [], true⟩,
    ⟨⟨x20, "2/a", some 2⟩, [⟨.purpose, "ORS 321.257 to 321.390", "foster public policy encouraging growing and harvesting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/b", some 3⟩, [⟨.purpose, "ORS 321.257 to 321.390", "protect public welfare through continuous timber production", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/c", some 4⟩, [⟨.purpose, "ORS 321.257 to 321.390", "promote forestry and restocking for statewide benefits", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s321_267 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [], true⟩,
    ⟨⟨x21, "1", some 0⟩, [⟨.prohibition, "assessor", "assess department-assessed forestland under ORS 321.257-321.390", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.prohibition, "assessor", "assess intensive Christmas tree land under provisions", [], ["ORS 321.347"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.prohibition, "assessor", "assess qualifying intensive hardwood timberland under provisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/a", some 3⟩, [], true⟩,
    ⟨⟨x21, "3/b", some 4⟩, [], true⟩,
    ⟨⟨x21, "3/c", some 5⟩, [], true⟩,
    ⟨⟨x21, "3/d", some 6⟩, [], true⟩,
    ⟨⟨x21, "4", some 7⟩, [⟨.prohibition, "assessor", "assess qualified small tract forestland under provisions", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s321_272 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.exemption, "all timber in western Oregon", "ad valorem property taxation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s321_347 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [], true⟩,
    ⟨⟨x23, "1", some 0⟩, [⟨.effect, "western Oregon forestland valued on 1977-01-01", "retains forestland classification", [], ["specifically excluded", "removed", "use changed"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.effect, "land designated under 1975 ORS 321.605-321.680", "retains original designation date", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 2⟩, [⟨.effect, "lands classified as reforestation lands", "designated as forestland from classification date", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "reforestation lands classified before 1972-02-01", "presumed designated not earlier than 1972-02-01", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 3⟩, [⟨.effect, "land designated under 2001 ORS 321.705-321.765", "designated as forestland from original date", ["owner elected under 1977 c.892 s.45"], [], "", "", "", [], ""⟩,
        ⟨.effect, "such land designated before 1972-01-01", "presumed designated not earlier than 1972-01-01", [], [], "", "", "ORS 308A.700 to 308A.733", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s321_348 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.duty, "Department of Revenue", "assign forestland to land classes", [], [], "for each tax year", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.power, "Department of Revenue", "change assigned land classes upon investigation", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Revenue", "certify redetermination immediately to county assessor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s321_349 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.effect, "land changed from farm use assessment", "valued under farm use special assessment", ["owner elected", "criteria in 1/a-1/d met", "subsection 2"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x25, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x25, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x25, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x25, "2", some 5⟩, [⟨.effect, "timber reaching average age 40", "valued under ORS 308.205, 308.232, 321.257-321.390", ["timber reaches 40 years or more"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 6⟩, [⟨.procedure, "Department of Revenue or assessor", "include total western Oregon forestland ownership", [], [], "", "", "for 2,000 acre computation", [], ""⟩], true⟩,
    ⟨⟨x25, "4/a", some 8⟩, [⟨.prohibition, "owner with disqualified relative", "have forestland valued under subsection 1", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4/b", some 9⟩, [⟨.power, "county assessor", "grant exceptions to paragraph 4/a", ["ownership arose from bona fide reasons"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "5", some 10⟩, [], true⟩,
    ⟨⟨x25, "5/a", some 11⟩, [⟨.definition, "total ownership", "forestland owned individually", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "5/b", some 12⟩, [⟨.definition, "total ownership", "entity forestland if owner has 10% interest", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s321_354 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1/a", some 1⟩, [⟨.duty, "Department of Revenue", "identify forestland in common ownership 5,000+ acres", [], [], "assessment date for each tax year", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/b", some 2⟩, [⟨.effect, "identified small tract forestland", "disqualified and specially assessed under this section", [], [], "first tax year held 5,000+ acres", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/c", some 3⟩, [⟨.definition, "forestland", "includes forestland under ORS 321.805", [], [], "", "", "subsection 1", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 4⟩, [⟨.effect, "forestland assessed under section", "specially assessed value per acre certified under 321.216", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 5⟩, [⟨.effect, "forestland maximum assessed value", "equals greater of 103% prior or 100% prior MAV", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4/a", some 7⟩, [⟨.procedure, "assessor", "multiply acreage by lesser of SAV or MAV", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4/a/A", some 8⟩, [], true⟩,
    ⟨⟨x26, "4/a/B", some 9⟩, [], true⟩,
    ⟨⟨x26, "4/b", some 10⟩, [⟨.effect, "assessed value of multiple classes", "sum of assessed values computed per class", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "5", some 11⟩, [⟨.effect, "forestland with lower real market value", "assessed under ORS 308.232", ["real market value is less"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "6", some 12⟩, [], true⟩,
    ⟨⟨x26, "6/a", some 13⟩, [⟨.duty, "Department of Revenue", "certify identified property tax accounts to assessor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "6/b", some 14⟩, [⟨.definition, "common ownership", "owned directly or through majority-owned entity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "6/c", some 15⟩, [⟨.prohibition, "county assessor", "impose additional taxes for subsection 1 disqualification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "6/d", some 16⟩, [⟨.exemption, "county assessor", "disqualification notification requirements and procedures", [], [], "", "", "subsection 1 disqualification", [], ""⟩], true⟩,
    ⟨⟨x26, "6/e", some 17⟩, [⟨.duty, "Department of Revenue", "notify county assessor of identified county forestland", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s321_358 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.permission, "owner of land", "apply to assessor for forestland designation", [], [], "on or before April 1; within 30 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.permission, "owner of land", "apply for forestland designation by December 15", ["prior year highest/best use, current not"], [], "by December 15", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x27, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x27, "3", some 4⟩, [⟨.duty, "applicant", "apply on department forms containing listed information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3/a", some 5⟩, [], true⟩,
    ⟨⟨x27, "3/b", some 6⟩, [], true⟩,
    ⟨⟨x27, "3/c", some 7⟩, [], true⟩,
    ⟨⟨x27, "3/d", some 8⟩, [], true⟩,
    ⟨⟨x27, "3/e", some 9⟩, [], true⟩,
    ⟨⟨x27, "3/f", some 10⟩, [], true⟩,
    ⟨⟨x27, "3/g", some 11⟩, [], true⟩,
    ⟨⟨x27, "3/h", some 12⟩, [], true⟩,
    ⟨⟨x27, "3/i", some 13⟩, [], true⟩,
    ⟨⟨x27, "3/j", some 14⟩, [], true⟩,
    ⟨⟨x27, "3/k", some 15⟩, [], true⟩,
    ⟨⟨x27, "3/L", some 16⟩, [], true⟩,
    ⟨⟨x27, "3/m", some 17⟩, [], true⟩,
    ⟨⟨x27, "4", some 18⟩, [⟨.duty, "county assessor", "approve application for forestland designation", ["land is properly classifiable"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4/a", some 19⟩, [⟨.prohibition, "county assessor", "find land properly classifiable", ["held for other than growing marketable trees"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4/b", some 20⟩, [⟨.prohibition, "county assessor", "find land properly classifiable", ["land fails stocking or acreage rules"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "5", some 21⟩, [⟨.effect, "application", "deemed approved", [], ["assessor gives denial notice within deadline"], "within 3 months or August 15", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s321_359 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1/a", some 1⟩, [⟨.effect, "designated forestland", "valued as forestland until designation removed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x28, "1/b/A", some 3⟩, [⟨.duty, "county assessor", "remove forestland designation", ["taxpayer notifies assessor to remove"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/b/B", some 4⟩, [⟨.duty, "county assessor", "remove forestland designation", ["sale or transfer to tax-exempt owner"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/b/C", some 5⟩, [⟨.duty, "county assessor", "remove forestland designation", ["assessor discovers land no longer forestland"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/b/D", some 6⟩, [⟨.duty, "county assessor", "remove forestland designation", ["subdivision plat recorded under ORS chapter 92"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 7⟩, [⟨.right, "taxpayer", "appeal denial or removal to tax court", [], [], "", "", "ORS 305.404 to 305.560", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 8⟩, [⟨.permission, "owner", "requalify platted land for forestland designation", ["criteria in 3/a to 3/d met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3/a", some 9⟩, [], true⟩,
    ⟨⟨x28, "3/b", some 10⟩, [], true⟩,
    ⟨⟨x28, "3/c", some 11⟩, [], true⟩,
    ⟨⟨x28, "3/d", some 12⟩, [], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s321_362 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.duty, "tax collector", "note potential additional tax liability on roll", ["parcel designated upon application or 321.347"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "tax collector", "make notation on undesignated forestland parcels", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s321_366 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.effect, "disqualification of forestland for nonuse", "effective January 1 of discovery year", ["notice mailed prior to August 15"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.effect, "section", "applies only if notice mailed before August 15", [], [], "prior to August 15 of tax year", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s321_367 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.duty, "State Forester", "identify underproductive forestlands failing minimum stocking", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.duty, "State Forester", "review management plan and inspect property", ["reason to believe land not managed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x31, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x31, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x31, "2/d", some 5⟩, [], true⟩,
    ⟨⟨x31, "3/a", some 7⟩, [⟨.duty, "State Forester", "advise owner to develop plan within year", [], [], "within one year after advisement", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3/b", some 8⟩, [⟨.duty, "State Forester", "assign forester or provide forester listing", ["owner requests assistance"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3/c", some 9⟩, [⟨.duty, "State Forester", "view land to determine management compliance", [], [], "after advisement time has expired", "", "", [], ""⟩,
        ⟨.duty, "State Forester", "notify owner and county assessor", ["land not being managed under plan"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "4", some 10⟩, [⟨.duty, "county assessor", "cease forestland treatment and value under statutes", ["receipt of notice from State Forester"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "5", some 11⟩, [⟨.duty, "State Forester", "notify new owner under subsection 3", ["change in ownership has occurred"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "6", some 12⟩, [⟨.duty, "State Forester", "indicate deficiency correction to county assessor", ["owner provides satisfactory information or plan"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county assessor", "assess land under ORS 321.257 to 321.390", ["State Forester indicates deficiency correction"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "7", some 13⟩, [⟨.power, "State Forester", "adopt rules to carry out section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s321_390 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.effect, "hardwood timberland in 321.267(3)", "assessed as farm use land", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x32, "2/a/A", some 3⟩, [⟨.duty, "owner of unzoned hardwood land", "apply for farm use special valuation", ["use change on or after July 1"], [], "on or before following April 1", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2/a/B", some 4⟩, [⟨.duty, "owner of unzoned hardwood land", "apply for farm use special valuation", ["use change prior to July 1"], [], "on or before August 1 same year", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2/b", some 5⟩, [⟨.right, "owner of unzoned hardwood land", "seven years to meet income requirements", ["application filed under subsection"], [], "", "", "", [], ""⟩,
        ⟨.exemption, "owner of unzoned hardwood land", "two-year farm use requirements of 308A.068", ["application filed under subsection"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s321_550 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [⟨.prohibition, "person", "harvest timber from Oregon land without written notice", [], [], "", "", "Oregon", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [⟨.duty, "person harvesting", "specify harvest details and include required maps", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Revenue", "establish procedures by rule to assure return receipt", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Revenue", "conduct audits to ascertain return correctness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3/a", some 3⟩, [⟨.duty, "Department of Revenue", "notify person failing to file harvest notice", ["harvest over 5,000 board feet"], [], "", "", "", [], ""⟩,
        ⟨.penalty, "person failing notice", "delinquency penalty of $250 per violation", ["notified", "subsequent harvest over 5,000 board feet"], [], "", "$250 per violation", "", [], ""⟩,
        ⟨.duty, "Department of Revenue", "collect penalty in same manner as taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3/b", some 4⟩, [⟨.exemption, "person failing notice", "no penalty under subsection", ["penalty imposed under ORS 527.992"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3/c", some 5⟩, [⟨.effect, "delinquency penalty", "added first to severance tax if applicable", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "delinquency penalty", "added to forest products harvest tax", [], ["severance tax applicable"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5]⟩

noncomputable def c_s321_560 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.effect, "ORS chapters 305 and 314", "apply to timber taxes penalties interest", [], ["context requires otherwise"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [⟨.penalty, "taxpayer", "delinquency penalty of five percent of tax", ["fails to file return or pay tax"], [], "", "5%", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 2⟩, [⟨.penalty, "taxpayer", "failure to file penalty of 20 percent", ["failure continues over three months"], [], "", "20%", "", [], ""⟩], true⟩,
    ⟨⟨x34, "4", some 3⟩, [⟨.penalty, "taxpayer", "penalty of 100 percent plus interest", ["delinquency or deficiency due to fraud"], [], "from return due date", "100% plus interest", "", [], ""⟩], true⟩,
    ⟨⟨x34, "5", some 4⟩, [⟨.effect, "tax required on return", "reduced by timely payments and lawful credits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "6", some 5⟩, [⟨.effect, "delinquent tax or deficiency", "bears interest at ORS 305.220 rate", [], [], "from return due date", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s321_570 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.power, "Department of Revenue", "issue warrant for unpaid tax penalties costs", ["tax unpaid 30 days after notice"], [], "within 30 days after notice", "", "", [], ""⟩,
        ⟨.duty, "Department of Revenue", "mail or deliver warrant copy to taxpayer", [], [], "", "", "taxpayer last-known address", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [⟨.power, "Department of Revenue", "record warrant in County Clerk Lien Record", [], [], "any time after issuing warrant", "", "", [], ""⟩,
        ⟨.effect, "recording of warrant", "has effect described in ORS 205.125", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Revenue", "direct sheriff to levy and sell property", [], [], "after recording warrant", "", "", [], ""⟩,
        ⟨.procedure, "sheriff", "proceed on warrant as judgment execution", [], [], "", "", "", [], ""⟩,
        ⟨.right, "sheriff", "fees provided for executions under judgment", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "fees of sheriff", "added to warrant liability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 2⟩, [⟨.power, "Department of Revenue", "direct warrant to authorized agent", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "authorized agent", "has sheriff powers without fees above expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "4", some 3⟩, [⟨.effect, "Department of Revenue", "has judgment-recovery enforcement remedies", [], [], "until warrant satisfied in full", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s321_580 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.power, "Department of Revenue", "determine tax due from possessed information", ["taxpayer neglects or refuses return"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Revenue", "give taxpayer written notice of tax charges", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "tax and delinquency charges", "lien from time of severance", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Revenue", "collect tax under ORS 321.570", ["charges not paid within 30 days"], [], "within 30 days from notice", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s321_600 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [⟨.effect, "unpaid taxes interest and penalties", "constitute debt due to State of Oregon", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State of Oregon", "collect debt by judicial proceeding", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "State of Oregon", "institute collection proceeding after six years", [], [], "after six years from due date", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s321_609 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [⟨.duty, "Department of Revenue", "enforce statutes and collect timber taxes", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Revenue", "prescribe forms and adopt rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [], true⟩,
    ⟨⟨x38, "2/a", some 2⟩, [⟨.power, "Department of Revenue", "require person to furnish necessary information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/b", some 3⟩, [⟨.power, "Department of Revenue", "examine books records and files of person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/c", some 4⟩, [⟨.power, "Department of Revenue", "subpoena and examine witnesses; administer oaths", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/d", some 5⟩, [⟨.power, "Department of Revenue", "enter and inspect land of owner", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s321_682 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [⟨.prohibition, "Department of Revenue or personnel", "divulge tax amount particulars or appraisal data", [], ["specifically provided by law"], "", "", "", [], ""⟩,
        ⟨.prohibition, "recipient of information", "divulge or use information for unauthorized purpose", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "court", "issue subpoena compelling disclosure of information", [], ["adjudicating taxpayer timber tax liability"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [⟨.definition, "officer employee or person", "includes authorized representative or former personnel", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s321_684 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "1", some 0⟩, [], true⟩,
    ⟨⟨x40, "1/a", some 1⟩, [⟨.power, "Department of Revenue", "furnish taxpayer copy of harvest tax return", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/b", some 2⟩, [⟨.power, "Department of Revenue", "publish list of unclaimed tax refund recipients", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/c", some 3⟩, [⟨.power, "Department of Revenue", "publish classified statistics preventing individual identification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/d", some 4⟩, [⟨.power, "Department of Revenue", "disclose identifying info for form processing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/e", some 5⟩, [⟨.power, "Department of Revenue", "disclose producer names to State Forester", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/f", some 6⟩, [⟨.power, "Department of Revenue", "disclose appraisal data to advisory committee member", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2", some 7⟩, [⟨.power, "Department of Revenue", "disclose tax information to specified entities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2/a", some 8⟩, [], true⟩,
    ⟨⟨x40, "2/b", some 9⟩, [], true⟩,
    ⟨⟨x40, "2/c", some 10⟩, [], true⟩,
    ⟨⟨x40, "2/d", some 11⟩, [], true⟩,
    ⟨⟨x40, "2/e", some 12⟩, [], true⟩,
    ⟨⟨x40, "2/f", some 13⟩, [], true⟩,
    ⟨⟨x40, "3", some 14⟩, [⟨.duty, "department or specified employer", "advise personnel in writing of penalty provisions", [], [], "prior to employment or duties", "", "", [], ""⟩,
        ⟨.duty, "covered personnel", "execute certificate of understanding of penalty provisions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s321_686 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "", none⟩, [⟨.penalty, "violator of ORS 321.682", "fine up to $5,000 dismissal or both", [], [], "", "up to $5,000", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s321_700 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "", none⟩, [], true⟩,
    ⟨⟨x42, "1", some 0⟩, [⟨.definition, "Common ownership", "direct individual ownership or majority entity ownership", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2", some 1⟩, [⟨.definition, "Contiguous", "having common boundary greater than single point", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "3", some 2⟩, [], true⟩,
    ⟨⟨x42, "3/a", some 3⟩, [⟨.definition, "Contiguous parcels", "includes parcels separated by roads or nonnavigable streams", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "3/b", some 4⟩, [⟨.definition, "Contiguous parcels", "excludes parcels separated by interstate or navigable river", [], ["direct access underpass or bridge exists"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "4", some 5⟩, [⟨.definition, "Department", "Department of Revenue", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "5", some 6⟩, [⟨.definition, "Eastern Oregon", "portion of Oregon east of described line", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "6", some 7⟩, [⟨.definition, "Forestland", "ORS 321.257 or ORS 321.805 defined forestland", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "7", some 8⟩, [⟨.definition, "Harvest", "point cut timber is first measured commercially", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "8", some 9⟩, [⟨.definition, "Land class", "forestland class under ORS 321.210 or eastern", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "9", some 10⟩, [⟨.definition, "Owner of timber", "meaning given in ORS 321.005", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "10", some 11⟩, [⟨.definition, "Parcel", "quantity of land described by single traverse", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "11", some 12⟩, [⟨.definition, "Small tract forestland", "forestland subject to ORS 321.700 assessment taxation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "12", some 13⟩, [⟨.definition, "Taxpayer", "owner of timber at time of harvest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "13", some 14⟩, [⟨.definition, "Timber", "measurable logs meeting sawmill grade and forest products", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "14", some 15⟩, [⟨.definition, "Unit of proper measurement", "commonly used timber industry measurement unit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "15", some 16⟩, [⟨.definition, "Western Oregon", "portion of Oregon west of described line", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s321_703 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "1", some 0⟩, [], true⟩,
    ⟨⟨x43, "1/a", some 1⟩, [⟨.purpose, "Legislative Assembly", "find Oregon forests provide vital ecosystem benefits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/b", some 2⟩, [⟨.purpose, "Legislative Assembly", "find healthy forests provide sustainable resources", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/c", some 3⟩, [⟨.purpose, "Legislative Assembly", "find private forestlands contribute to economy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/d", some 4⟩, [⟨.purpose, "Legislative Assembly", "find private forestlands provide valuable forest diversity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/e", some 5⟩, [⟨.purpose, "Legislative Assembly", "find stream components flow through private forestlands", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/f", some 6⟩, [⟨.purpose, "Legislative Assembly", "find public interests served by sustainable practices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/g", some 7⟩, [⟨.purpose, "Legislative Assembly", "find private timber managed sustainably is crop", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/h", some 8⟩, [⟨.purpose, "Legislative Assembly", "find harvest tax coincides with cash flow", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2", some 9⟩, [], true⟩,
    ⟨⟨x43, "2/a", some 10⟩, [⟨.purpose, "Legislative Assembly", "declare purpose to impose property taxes annually", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2/b", some 11⟩, [], true⟩,
    ⟨⟨x43, "2/b/A", some 12⟩, [⟨.purpose, "Legislative Assembly", "declare purpose to encourage growing and harvesting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2/b/B", some 13⟩, [⟨.purpose, "Legislative Assembly", "declare purpose to protect public welfare", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2/b/C", some 14⟩, [⟨.purpose, "Legislative Assembly", "declare purpose to encourage forestry and restocking", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2/b/D", some 15⟩, [⟨.purpose, "Legislative Assembly", "declare purpose to produce local taxing revenues", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2/b/E", some 16⟩, [⟨.purpose, "Legislative Assembly", "declare purpose to match tax with benefits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2/b/F", some 17⟩, [⟨.purpose, "Legislative Assembly", "declare purpose to encourage new forest establishment", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s321_706 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "1", some 0⟩, [⟨.duty, "forestland owner", "apply to county assessor for small-tract qualification", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "forestland owner", "apply to county assessor of each county", ["forestland located in multiple counties"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "2", some 1⟩, [⟨.duty, "forestland owner", "apply on Department of Revenue prescribed form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x44, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x44, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x44, "2/d", some 5⟩, [], true⟩,
    ⟨⟨x44, "2/e", some 6⟩, [], true⟩,
    ⟨⟨x44, "2/f", some 7⟩, [], true⟩,
    ⟨⟨x44, "2/g", some 8⟩, [], true⟩,
    ⟨⟨x44, "2/h", some 9⟩, [], true⟩,
    ⟨⟨x44, "2/i", some 10⟩, [], true⟩,
    ⟨⟨x44, "3", some 11⟩, [], true⟩,
    ⟨⟨x44, "3/a", some 12⟩, [⟨.procedure, "applicant", "file application on or before April 1", [], [], "by April 1 of assessment year", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "3/b", some 13⟩, [⟨.procedure, "applicant", "file within 30 days of omitted-property notice", [], [], "within 30 days of notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "3/c", some 14⟩, [⟨.procedure, "applicant", "file by December 15 of assessment year", ["circumstances in 3/c/A and 3/c/B"], [], "by December 15", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "3/c/A", some 15⟩, [], true⟩,
    ⟨⟨x44, "3/c/B", some 16⟩, [], true⟩,
    ⟨⟨x44, "4", some 17⟩, [⟨.duty, "county assessor", "qualify land meeting ORS 321.709 requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "5", some 18⟩, [⟨.effect, "qualified small tract forestland", "disqualified from other special assessment programs", [], [], "as of first qualifying tax year", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "6", some 19⟩, [⟨.effect, "application", "deemed approved", [], ["assessor gives written denial notice timely"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "7", some 20⟩, [⟨.right, "taxpayer", "appeal small tract qualification denial to tax-court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "8", some 21⟩, [⟨.duty, "county assessor", "send written notification and application to department", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s321_709 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "1", some 0⟩, [], true⟩,
    ⟨⟨x45, "1/a", some 1⟩, [⟨.duty, "applicant owner", "own 10 to 4,999 Oregon forestland acres", [], [], "", "10 to 4,999 acres", "", [], ""⟩], true⟩,
    ⟨⟨x45, "1/b", some 2⟩, [⟨.duty, "applicant owner", "include all forestland in parcel or contiguous", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "1/c", some 3⟩, [⟨.duty, "forestland", "meet minimal stocking and species rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "2/a", some 5⟩, [⟨.procedure, "county assessor", "determine qualification as of January 1", [], [], "January 1", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "2/b", some 6⟩, [⟨.effect, "disqualified land", "assessed under ORS 308.146 or law", ["disqualified prior to July 1"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "2/c", some 7⟩, [⟨.effect, "land ceasing to qualify", "assessed as small tract forestland", ["ceases to qualify on or after July 1"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "2/d", some 8⟩, [⟨.prohibition, "land", "not have been disqualified within preceding 5 years", [], [], "", "5 tax years", "", [], ""⟩], true⟩,
    ⟨⟨x45, "3", some 9⟩, [⟨.duty, "county assessor", "enter potential additional tax liability notation", [], [], "", "", "assessment and tax roll", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s321_712 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "1", some 0⟩, [], true⟩,
    ⟨⟨x46, "1/a", some 1⟩, [⟨.duty, "small tract forestland owner", "notify county assessor of contiguous lot acquisition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "1/b", some 2⟩, [⟨.duty, "small tract forestland owner", "notify assessor if ownership exceeds 5,000 acres", [], [], "", ">5,000 acres", "", [], ""⟩], true⟩,
    ⟨⟨x46, "1/c", some 3⟩, [⟨.duty, "small tract forestland owner", "notify assessor if ownership drops below 10 acres", [], [], "", "<10 acres", "", [], ""⟩], true⟩,
    ⟨⟨x46, "1/d", some 4⟩, [⟨.duty, "small tract forestland owner", "notify assessor of non-forestland use change", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2", some 5⟩, [⟨.duty, "small tract forestland owner", "make notification in writing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "3", some 6⟩, [⟨.power, "county assessor", "disqualify land for failure to give notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "4", some 7⟩, [⟨.duty, "county assessor", "send copy of notification to Department", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s321_716 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "1", some 0⟩, [], true⟩,
    ⟨⟨x47, "1/a", some 1⟩, [⟨.duty, "county assessor", "disqualify land upon sale or transfer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "1/b", some 2⟩, [⟨.duty, "county assessor", "disqualify land upon discovery not forestland", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "1/c", some 3⟩, [⟨.duty, "county assessor", "disqualify land upon ownership exceeding 5,000 acres", [], [], "", ">5,000 acres", "", [], ""⟩], true⟩,
    ⟨⟨x47, "1/d", some 4⟩, [⟨.duty, "county assessor", "disqualify land upon ownership below 10 acres", [], [], "", "<10 acres", "", [], ""⟩], true⟩,
    ⟨⟨x47, "1/e", some 5⟩, [⟨.duty, "county assessor", "disqualify land upon Forestry Department stocking notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "1/f", some 6⟩, [⟨.duty, "county assessor", "disqualify land upon other special assessment qualification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "1/g", some 7⟩, [⟨.duty, "county assessor", "disqualify land upon subdivision plat recording", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "2", some 8⟩, [], true⟩,
    ⟨⟨x47, "2/a", some 9⟩, [⟨.duty, "landowner", "pay additional tax and interest to requalify", ["disqualified under subsection (1)(g)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "2/b", some 10⟩, [⟨.duty, "landowner", "submit application under ORS 321.706 to requalify", ["disqualified under subsection (1)(g)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "2/c", some 11⟩, [⟨.duty, "landowner", "comply with local minimum acreage ordinances", ["disqualified under subsection (1)(g)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "3/a", some 13⟩, [⟨.prohibition, "county assessor", "disqualify land until 30 days after notice", ["sale or transfer", "t:within 15 months of sale"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "3/b", some 14⟩, [⟨.effect, "transferred land", "automatically qualifies for other special assessment", [], ["assessor determines land not forestland"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "4", some 15⟩, [⟨.procedure, "county assessor", "determine additional taxes under ORS 308A.700-308A.733", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 13, some 14, some 15]⟩

noncomputable def c_s321_719 : Coverage :=
  ⟨x48, [
    ⟨⟨x48, "1", some 0⟩, [⟨.permission, "sold or transferred forestland", "remain small tract forestland", ["owner has 10 to 4,999 acres"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "1/a", some 1⟩, [⟨.duty, "purchaser or transferee", "apply for continued qualification within 30 days", [], [], "within 30 days of notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "1/b", some 2⟩, [⟨.duty, "purchaser or transferee", "be otherwise eligible owner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x48, "1/c/A", some 4⟩, [⟨.duty, "contiguous parcel", "be qualified or subject of application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "1/c/B", some 5⟩, [⟨.duty, "contiguous parcel", "be included in continued qualification application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "2/a", some 7⟩, [⟨.duty, "purchaser or transferee", "apply to county assessor of each county", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "2/b", some 8⟩, [⟨.duty, "purchaser or transferee", "submit prescribed application form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "2/b/A", some 9⟩, [⟨.duty, "purchaser or transferee", "include seller name and address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "2/b/B", some 10⟩, [⟨.duty, "purchaser or transferee", "include purchaser identity and tax number", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "2/b/C", some 11⟩, [⟨.duty, "purchaser or transferee", "include county and description of forestland", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "2/b/D", some 12⟩, [⟨.duty, "purchaser or transferee", "include contiguous parcels statement and description", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "2/b/E", some 13⟩, [⟨.duty, "purchaser or transferee", "include total Oregon forestland acreage owned", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "2/b/F", some 14⟩, [⟨.duty, "purchaser or transferee", "include potential tax liability statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "2/b/G", some 15⟩, [⟨.duty, "purchaser or transferee", "include affirmation of truth", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "2/b/H", some 16⟩, [⟨.duty, "purchaser or transferee", "include other prescribed relevant information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "3", some 17⟩, [⟨.duty, "county assessor", "grant continued qualification if requirements met", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "4/a", some 19⟩, [⟨.procedure, "county assessor", "process application filed prior to July 1", [], [], "for tax year beginning July 1", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "4/b", some 20⟩, [⟨.procedure, "county assessor", "process application for next succeeding year", ["notice issued on or after June 1"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "4/c", some 21⟩, [⟨.effect, "application", "deemed approved unless assessor timely gives notice", [], [], "later of 3 months or August 15", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "5", some 22⟩, [⟨.right, "purchaser or transferee", "appeal denial to tax court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "6", some 23⟩, [⟨.duty, "county assessor", "send approval notification and application copy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "7", some 24⟩, [⟨.effect, "requalified forestland", "considered assessed without interruption under 308A.707", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "8", some 25⟩, [⟨.permission, "purchaser or transferee", "file late application for continued qualification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "8/a", some 26⟩, [⟨.duty, "purchaser or transferee", "file application on or before December 15", [], [], "on or before December 15", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "8/b", some 27⟩, [⟨.duty, "purchaser or transferee", "pay $200 late filing fee", [], [], "", "$200", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27]⟩

noncomputable def c_s321_722 : Coverage :=
  ⟨x49, [
    ⟨⟨x49, "1", some 0⟩, [], true⟩,
    ⟨⟨x49, "1/a", some 1⟩, [⟨.effect, "western Oregon land", "specially assessed at 20 percent of 321.354", [], [], "", "20%", "", [], ""⟩], true⟩,
    ⟨⟨x49, "1/b", some 2⟩, [⟨.effect, "eastern Oregon land", "specially assessed at 20 percent of 321.833", [], [], "", "20%", "", [], ""⟩], true⟩,
    ⟨⟨x49, "2", some 3⟩, [⟨.effect, "small tract forestland", "maximum assessed value equals greater of formulas", [], [], "", "greater of 103% or 100%", "", [], ""⟩], true⟩,
    ⟨⟨x49, "3", some 4⟩, [], true⟩,
    ⟨⟨x49, "3/a", some 5⟩, [⟨.procedure, "county assessor", "compute value using specially assessed per acre", ["lesser than maximum assessed value"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "3/b", some 6⟩, [⟨.procedure, "county assessor", "compute value using maximum assessed per acre", ["lesser than specially assessed value"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "4", some 7⟩, [⟨.procedure, "county assessor", "sum assessed values of each land class", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s321_726 : Coverage :=
  ⟨x50, [
    ⟨⟨x50, "1", some 0⟩, [⟨.effect, "timber harvest", "imposes severance tax", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "2", some 1⟩, [⟨.duty, "timber owner", "pay severance tax", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "3", some 2⟩, [], true⟩,
    ⟨⟨x50, "3/a", some 3⟩, [⟨.effect, "western Oregon harvest", "tax rate is $3.89 per MBF", [], [], "", "$3.89 per MBF", "", [], ""⟩], true⟩,
    ⟨⟨x50, "3/b", some 4⟩, [⟨.effect, "eastern Oregon harvest", "tax rate is $3.03 per MBF", [], [], "", "$3.03 per MBF", "", [], ""⟩], true⟩,
    ⟨⟨x50, "4", some 5⟩, [⟨.procedure, "Department of Revenue", "impose tax on net volume harvested", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "5", some 6⟩, [], true⟩,
    ⟨⟨x50, "5/a", some 7⟩, [⟨.procedure, "Department of Revenue", "index western Oregon tax rate by formula", [], [], "annually from January 1, 2005", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "5/b", some 8⟩, [⟨.procedure, "Department of Revenue", "index eastern Oregon tax rate by formula", [], [], "annually from January 1, 2005", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "6", some 9⟩, [⟨.exemption, "large forestland owner acquiring land", "exempt from severance tax on acquired land", ["owns 5,000+ acres", "acquires post-July 1", "a:5,000+ acres"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s321_733 : Coverage :=
  ⟨x51, [
    ⟨⟨x51, "1", some 0⟩, [], true⟩,
    ⟨⟨x51, "1/a", some 1⟩, [⟨.duty, "Department of Revenue", "notify timber owner that return is required", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "1/b", some 2⟩, [⟨.duty, "Department of Revenue", "make severance tax return form available", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "2", some 3⟩, [⟨.duty, "Department of Revenue", "provide notice by mail", [], ["owner elects alternative notification method"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "3", some 4⟩, [⟨.duty, "timber owner", "complete and submit return under ORS 321.741", ["notice received"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s321_741 : Coverage :=
  ⟨x52, [
    ⟨⟨x52, "1", some 0⟩, [⟨.effect, "severance tax", "due and payable annually by April 15", [], [], "on or before April 15", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "2", some 1⟩, [⟨.duty, "taxpayer", "file certified annual return and remittance", [], [], "on or before April 15", "", "", [], ""⟩,
        ⟨.power, "Department of Revenue", "grant extension of time up to 30 days", [], [], "application by April 15; a:up to 30 days", "", "", [], ""⟩,
        ⟨.effect, "unpaid severance tax", "delinquent if not paid by April 15", [], [], "April 15", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "3", some 2⟩, [⟨.procedure, "unpaid severance tax", "credit payments to penalty, interest, then tax", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "4", some 3⟩, [⟨.exemption, "taxpayer under $10 liability", "excused from payment but must file return", [], [], "", "<$10", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s321_746 : Coverage :=
  ⟨x53, [
    ⟨⟨x53, "1", some 0⟩, [⟨.duty, "Department of Revenue", "pay western tax to suspense account", [], [], "", "", "ORS 293.445", [], ""⟩,
        ⟨.procedure, "State Treasurer", "transfer net balance to Western Oregon Fund", [], [], "", "", "ORS 321.751", [], ""⟩], true⟩,
    ⟨⟨x53, "2", some 1⟩, [⟨.duty, "Department of Revenue", "pay eastern tax to suspense account", [], [], "", "", "ORS 293.445", [], ""⟩,
        ⟨.procedure, "State Treasurer", "transfer net balance to Eastern Oregon Fund", [], [], "", "", "ORS 321.754", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s321_751 : Coverage :=
  ⟨x54, [
    ⟨⟨x54, "1", some 0⟩, [⟨.establishment, "Western Oregon Severance Tax Fund", "fund established in State Treasury", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "Western Oregon Severance Tax Fund", "retains earned interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "2", some 1⟩, [⟨.appropriation, "Western Oregon Severance Tax Fund", "continuously appropriated for General Fund reimbursement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "3", some 2⟩, [⟨.permission, "State Treasurer", "retain working balance for collection expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "3/a", some 3⟩, [⟨.procedure, "State Treasurer", "distribute 60.5 percent to School Fund", [], [], "on or before June 15; a:60.5%", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "3/b", some 4⟩, [⟨.procedure, "State Treasurer", "distribute 4.5 percent to College Fund", [], [], "on or before June 15; a:4.5%", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "3/c", some 5⟩, [⟨.appropriation, "Department of Revenue", "35 percent continuously appropriated for county distribution", [], [], "on or before August 15; a:35%", "", "", [], ""⟩,
        ⟨.procedure, "county", "deposit distribution into county general fund", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s321_754 : Coverage :=
  ⟨x55, [
    ⟨⟨x55, "1", some 0⟩, [⟨.establishment, "Eastern Oregon Severance Tax Fund", "fund established in State Treasury", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "Eastern Oregon Severance Tax Fund", "retains earned interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "2", some 1⟩, [⟨.appropriation, "Eastern Oregon Severance Tax Fund", "continuously appropriated for General Fund reimbursement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "3", some 2⟩, [⟨.permission, "State Treasurer", "retain working balance for collection expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "3/a", some 3⟩, [⟨.procedure, "State Treasurer", "distribute 60.5 percent to School Fund", [], [], "on or before June 15; a:60.5%", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "3/b", some 4⟩, [⟨.procedure, "State Treasurer", "distribute 4.5 percent to College Fund", [], [], "on or before June 15; a:4.5%", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "3/c", some 5⟩, [⟨.appropriation, "Department of Revenue", "35 percent continuously appropriated for county distribution", [], [], "on or before August 15; a:35%", "", "", [], ""⟩,
        ⟨.procedure, "county", "deposit distribution into county general fund", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s321_805 : Coverage :=
  ⟨x56, [
    ⟨⟨x56, "", none⟩, [], true⟩,
    ⟨⟨x56, "1", some 0⟩, [⟨.definition, "Cultured Christmas trees", "trees meeting culture and marketing standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x56, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x56, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x56, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x56, "2", some 5⟩, [⟨.definition, "Department", "Department of Revenue", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "3", some 6⟩, [⟨.definition, "Eastern Oregon", "portion of state east of described line", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "4", some 7⟩, [⟨.definition, "Forestland", "eastern Oregon land held for growing trees", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "necessary natural openings", "deemed forestland", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "5", some 8⟩, [⟨.definition, "State Forester", "State Forester or authorized representative", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "6", some 9⟩, [⟨.definition, "Summit of the Cascade Mountains", "line along western Wasco, Jefferson, Deschutes, Klamath", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "7", some 10⟩, [⟨.definition, "Timber", "board feet logs and forest products", [], ["western juniper"], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s321_808 : Coverage :=
  ⟨x57, [
    ⟨⟨x57, "", none⟩, [], true⟩,
    ⟨⟨x57, "1", some 0⟩, [⟨.purpose, "ORS 321.805 to 321.855", "impose special assessment program on forestland", [], [], "", "", "eastern Oregon", [], ""⟩], true⟩,
    ⟨⟨x57, "2", some 1⟩, [], true⟩,
    ⟨⟨x57, "2/a", some 2⟩, [⟨.purpose, "ORS 321.805 to 321.855", "recognize findings without regional discrimination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "2/b", some 3⟩, [⟨.purpose, "ORS 321.805 to 321.855", "recognize forest crop; foster timber growing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "2/c", some 4⟩, [⟨.purpose, "ORS 321.805 to 321.855", "protect public welfare via forest products", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "2/d", some 5⟩, [⟨.purpose, "ORS 321.805 to 321.855", "promote forestry, restocking, water supply, habitat", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s321_817 : Coverage :=
  ⟨x58, [
    ⟨⟨x58, "", none⟩, [], true⟩,
    ⟨⟨x58, "1", some 0⟩, [⟨.purpose, "Legislature", "find yearly ad valorem levy discourages conservation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "2", some 1⟩, [⟨.purpose, "Legislature", "find sustained yield practices serve state interests", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "3", some 2⟩, [⟨.purpose, "Legislature", "find timber should be treated as crop", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "4", some 3⟩, [⟨.purpose, "Legislature", "find eastern Oregon forest conditions differ greatly", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "5", some 4⟩, [⟨.purpose, "Legislature", "find eastern and western forest species predominate", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s321_824 : Coverage :=
  ⟨x59, [
    ⟨⟨x59, "1", some 0⟩, [⟨.prohibition, "Department of Revenue", "assess specified centrally assessed lands under statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x59, "2", some 1⟩, [⟨.prohibition, "Department of Revenue", "assess land used for cultured Christmas trees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x59, "3", some 2⟩, [⟨.prohibition, "Department of Revenue", "assess specified hardwood timberland under statutes", ["3/a to 3/d conditions met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x59, "3/a", some 3⟩, [], true⟩,
    ⟨⟨x59, "3/b", some 4⟩, [], true⟩,
    ⟨⟨x59, "3/c", some 5⟩, [], true⟩,
    ⟨⟨x59, "3/d", some 6⟩, [], true⟩,
    ⟨⟨x59, "4", some 7⟩, [], true⟩,
    ⟨⟨x59, "4/a", some 8⟩, [⟨.effect, "ORS 321.805 to 321.855", "does not prevent collecting pre-1962 liens", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x59, "4/b", some 9⟩, [⟨.effect, "ORS 321.805 to 321.855", "does not prevent collecting forest protection charges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x59, "4/c", some 10⟩, [⟨.effect, "ORS 321.805 to 321.855", "does not prevent collecting specified timber taxes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s321_829 : Coverage :=
  ⟨x60, [
    ⟨⟨x60, "", none⟩, [⟨.exemption, "timber in eastern Oregon", "ad valorem property taxation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s321_833 : Coverage :=
  ⟨x61, [
    ⟨⟨x61, "1/a", some 1⟩, [⟨.duty, "Department of Revenue", "identify commonly owned forestland >= 5000 acres", [], [], "as of assessment date", "", "", [], ""⟩], true⟩,
    ⟨⟨x61, "1/b", some 2⟩, [⟨.effect, "identified forestland", "disqualified from small tract; specially assessed", [], [], "first tax year >= 5000 acres", "", "", [], ""⟩], true⟩,
    ⟨⟨x61, "1/c", some 3⟩, [⟨.definition, "forestland", "includes land under ORS 321.257", [], [], "", "", "subsection (1)", [], ""⟩], true⟩,
    ⟨⟨x61, "2", some 4⟩, [⟨.effect, "assessed forestland", "specially assessed value certified under ORS 321.216", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x61, "3", some 5⟩, [⟨.effect, "assessed forestland", "maximum assessed value = greater of formulas", [], [], "", "103% or 100% of prior year", "", [], ""⟩], true⟩,
    ⟨⟨x61, "4/a", some 7⟩, [⟨.duty, "assessor", "compute assessed value = acreage * lesser value", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x61, "4/a/A", some 8⟩, [], true⟩,
    ⟨⟨x61, "4/a/B", some 9⟩, [], true⟩,
    ⟨⟨x61, "4/b", some 10⟩, [⟨.effect, "forestland", "assessed under ORS 308.232", ["real market value is less"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x61, "5", some 11⟩, [], true⟩,
    ⟨⟨x61, "5/a", some 12⟩, [⟨.duty, "Department of Revenue", "certify identified property tax accounts list", [], [], "", "", "to county assessor", [], ""⟩], true⟩,
    ⟨⟨x61, "5/b", some 13⟩, [⟨.definition, "common ownership", "owned directly or majority interest in entity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x61, "5/c", some 14⟩, [⟨.prohibition, "county assessor", "impose additional taxes on subsection 1 disqualification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x61, "5/d", some 15⟩, [⟨.exemption, "county assessor", "notification and procedures for subsection 1 disqualification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x61, "5/e", some 16⟩, [⟨.duty, "Department of Revenue", "notify assessor of identified forestland in county", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s321_839 : Coverage :=
  ⟨x62, [
    ⟨⟨x62, "1", some 0⟩, [⟨.right, "landowner", "apply for forestland designation", [], [], "on or before April 1", "", "", [], ""⟩,
        ⟨.permission, "landowner", "apply within 30 days of omitted notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x62, "2", some 1⟩, [⟨.permission, "landowner", "apply by December 15 for designation", ["prior forestland changed use current year"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x62, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x62, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x62, "3", some 4⟩, [⟨.procedure, "landowner", "make application on state forms containing items", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x62, "3/a", some 5⟩, [], true⟩,
    ⟨⟨x62, "3/b", some 6⟩, [], true⟩,
    ⟨⟨x62, "3/c", some 7⟩, [], true⟩,
    ⟨⟨x62, "3/d", some 8⟩, [], true⟩,
    ⟨⟨x62, "3/e", some 9⟩, [], true⟩,
    ⟨⟨x62, "3/f", some 10⟩, [], true⟩,
    ⟨⟨x62, "3/g", some 11⟩, [], true⟩,
    ⟨⟨x62, "3/h", some 12⟩, [], true⟩,
    ⟨⟨x62, "3/i", some 13⟩, [], true⟩,
    ⟨⟨x62, "3/j", some 14⟩, [], true⟩,
    ⟨⟨x62, "3/k", some 15⟩, [], true⟩,
    ⟨⟨x62, "3/L", some 16⟩, [], true⟩,
    ⟨⟨x62, "3/m", some 17⟩, [], true⟩,
    ⟨⟨x62, "3/n", some 18⟩, [], true⟩,
    ⟨⟨x62, "4", some 19⟩, [⟨.duty, "county assessor", "approve application if properly classifiable", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "county assessor", "find classifiable if not for tree growing", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "county assessor", "determine classification with due regard to evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x62, "5", some 20⟩, [⟨.effect, "application", "considered approved", [], ["denial notice mailed by deadline"], "3 months or August 15", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s321_842 : Coverage :=
  ⟨x63, [
    ⟨⟨x63, "1/a", some 1⟩, [⟨.effect, "designated forestland", "valued as forestland until designation removed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x63, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x63, "1/b/A", some 3⟩, [⟨.duty, "county assessor", "remove forestland designation", ["taxpayer notifies assessor"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x63, "1/b/B", some 4⟩, [⟨.duty, "county assessor", "remove forestland designation", ["transferred to tax-exempt ownership"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x63, "1/b/C", some 5⟩, [⟨.duty, "county assessor", "remove forestland designation", ["discovered land is no longer forestland"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x63, "1/b/D", some 6⟩, [⟨.duty, "county assessor", "remove forestland designation", ["subdivision plat recorded under chapter 92"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x63, "2", some 7⟩, [⟨.right, "taxpayer", "appeal denial or removal to Tax Court", [], [], "", "", "ORS 305.404 to 305.560", [], ""⟩], true⟩,
    ⟨⟨x63, "3", some 8⟩, [⟨.permission, "landowner", "requalify land for forestland designation", ["3/a to 3/d conditions met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x63, "3/a", some 9⟩, [], true⟩,
    ⟨⟨x63, "3/b", some 10⟩, [], true⟩,
    ⟨⟨x63, "3/c", some 11⟩, [], true⟩,
    ⟨⟨x63, "3/d", some 12⟩, [], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s321_845 : Coverage :=
  ⟨x64, [
    ⟨⟨x64, "1", some 0⟩, [⟨.effect, "disqualification on discovery", "deemed to occur January 1 assessment date", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x64, "2", some 1⟩, [⟨.effect, "section", "applies only if notice mailed before August 15", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s321_848 : Coverage :=
  ⟨x65, [
    ⟨⟨x65, "", none⟩, [⟨.effect, "ORS 308A.700 to 308A.733", "apply when designated forestland becomes disqualified", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s321_855 : Coverage :=
  ⟨x66, [
    ⟨⟨x66, "1", some 0⟩, [⟨.effect, "ORS 321.824 (3) land", "assessed as farm use land", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x66, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x66, "2/a/A", some 3⟩, [⟨.duty, "owner of unzoned land", "file application on or before April 1", ["use change on or after July 1"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x66, "2/a/B", some 4⟩, [⟨.duty, "owner of unzoned land", "file application on or before August 1", ["use change prior to July 1"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x66, "2/b", some 5⟩, [⟨.right, "applicant", "seven years to meet income requirements", [], [], "", "7 years", "", [], ""⟩,
        ⟨.exemption, "applicant", "two-year farm use requirements of ORS 308A.068", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s321_991 : Coverage :=
  ⟨x67, [
    ⟨⟨x67, "", none⟩, [⟨.penalty, "violator of specified statutes", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s321_005, c_s321_011, c_s321_012, c_s321_015, c_s321_017, c_s321_035, c_s321_045, c_s321_145, c_s321_152, c_s321_185, c_s321_201, c_s321_204, c_s321_207, c_s321_210, c_s321_213, c_s321_216, c_s321_219, c_s321_222, c_s321_257, c_s321_259, c_s321_262, c_s321_267, c_s321_272, c_s321_347, c_s321_348, c_s321_349, c_s321_354, c_s321_358, c_s321_359, c_s321_362, c_s321_366, c_s321_367, c_s321_390, c_s321_550, c_s321_560, c_s321_570, c_s321_580, c_s321_600, c_s321_609, c_s321_682, c_s321_684, c_s321_686, c_s321_700, c_s321_703, c_s321_706, c_s321_709, c_s321_712, c_s321_716, c_s321_719, c_s321_722, c_s321_726, c_s321_733, c_s321_741, c_s321_746, c_s321_751, c_s321_754, c_s321_805, c_s321_808, c_s321_817, c_s321_824, c_s321_829, c_s321_833, c_s321_839, c_s321_842, c_s321_845, c_s321_848, c_s321_855, c_s321_991]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s321_005, c_s321_011, c_s321_012, c_s321_015, c_s321_017, c_s321_035, c_s321_045, c_s321_145, c_s321_152, c_s321_185, c_s321_201, c_s321_204, c_s321_207, c_s321_210, c_s321_213, c_s321_216, c_s321_219, c_s321_222, c_s321_257, c_s321_259, c_s321_262, c_s321_267, c_s321_272, c_s321_347, c_s321_348, c_s321_349, c_s321_354, c_s321_358, c_s321_359, c_s321_362, c_s321_366, c_s321_367, c_s321_390, c_s321_550, c_s321_560, c_s321_570, c_s321_580, c_s321_600, c_s321_609, c_s321_682, c_s321_684, c_s321_686, c_s321_700, c_s321_703, c_s321_706].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s321_709, c_s321_712, c_s321_716, c_s321_719, c_s321_722, c_s321_726, c_s321_733, c_s321_741, c_s321_746, c_s321_751, c_s321_754, c_s321_805, c_s321_808, c_s321_817, c_s321_824, c_s321_829, c_s321_833, c_s321_839, c_s321_842, c_s321_845, c_s321_848, c_s321_855, c_s321_991].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T321.N0
