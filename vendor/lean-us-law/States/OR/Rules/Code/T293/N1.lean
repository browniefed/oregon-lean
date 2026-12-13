import UsLaw.Kernel.Norm
import States.OR.Code.T293.S0

namespace States.OR.Rules.Code.T293.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T293.«s293.736»
noncomputable abbrev x1 : Sec := States.OR.Code.T293.«s293.741»
noncomputable abbrev x2 : Sec := States.OR.Code.T293.«s293.746»
noncomputable abbrev x3 : Sec := States.OR.Code.T293.«s293.751»
noncomputable abbrev x4 : Sec := States.OR.Code.T293.«s293.756»
noncomputable abbrev x5 : Sec := States.OR.Code.T293.«s293.761»
noncomputable abbrev x6 : Sec := States.OR.Code.T293.«s293.766»
noncomputable abbrev x7 : Sec := States.OR.Code.T293.«s293.771»
noncomputable abbrev x8 : Sec := States.OR.Code.T293.«s293.776»
noncomputable abbrev x9 : Sec := States.OR.Code.T293.«s293.778»
noncomputable abbrev x10 : Sec := States.OR.Code.T293.«s293.780»
noncomputable abbrev x11 : Sec := States.OR.Code.T293.«s293.790»
noncomputable abbrev x12 : Sec := States.OR.Code.T293.«s293.793»
noncomputable abbrev x13 : Sec := States.OR.Code.T293.«s293.796»
noncomputable abbrev x14 : Sec := States.OR.Code.T293.«s293.798»
noncomputable abbrev x15 : Sec := States.OR.Code.T293.«s293.799»
noncomputable abbrev x16 : Sec := States.OR.Code.T293.«s293.800»
noncomputable abbrev x17 : Sec := States.OR.Code.T293.«s293.801»
noncomputable abbrev x18 : Sec := States.OR.Code.T293.«s293.803»
noncomputable abbrev x19 : Sec := States.OR.Code.T293.«s293.809»
noncomputable abbrev x20 : Sec := States.OR.Code.T293.«s293.811»
noncomputable abbrev x21 : Sec := States.OR.Code.T293.«s293.812»
noncomputable abbrev x22 : Sec := States.OR.Code.T293.«s293.813»
noncomputable abbrev x23 : Sec := States.OR.Code.T293.«s293.819»
noncomputable abbrev x24 : Sec := States.OR.Code.T293.«s293.825»
noncomputable abbrev x25 : Sec := States.OR.Code.T293.«s293.828»
noncomputable abbrev x26 : Sec := States.OR.Code.T293.«s293.832»
noncomputable abbrev x27 : Sec := States.OR.Code.T293.«s293.837»
noncomputable abbrev x28 : Sec := States.OR.Code.T293.«s293.839»
noncomputable abbrev x29 : Sec := States.OR.Code.T293.«s293.841»
noncomputable abbrev x30 : Sec := States.OR.Code.T293.«s293.843»
noncomputable abbrev x31 : Sec := States.OR.Code.T293.«s293.847»
noncomputable abbrev x32 : Sec := States.OR.Code.T293.«s293.857»
noncomputable abbrev x33 : Sec := States.OR.Code.T293.«s293.861»
noncomputable abbrev x34 : Sec := States.OR.Code.T293.«s293.863»
noncomputable abbrev x35 : Sec := States.OR.Code.T293.«s293.875»
noncomputable abbrev x36 : Sec := States.OR.Code.T293.«s293.880»
noncomputable abbrev x37 : Sec := States.OR.Code.T293.«s293.990»

noncomputable def c_s293_736 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.duty, "investment officer", "invest moneys and manage investments per council policies", [], ["ORS 293.741"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.duty, "investment officer", "invest Deferred Compensation Fund moneys in mutual funds", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Investment Council", "approve all mutual funds for Deferred Compensation Fund", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s293_741 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.power, "Oregon Investment Council", "contract with qualified persons to perform officer functions", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "state", "pay contract functions from gross investment income", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Investment Council", "require fidelity bond from contracted person", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "contracts and functions", "not subject to ORS chapter 240 or 279A.140", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s293_746 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.permission, "investment officer", "require legal opinion on bonds from attorney", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.power, "Oregon Investment Council", "arrange investment counseling services for investment officer", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "investment counseling services", "not subject to State Personnel Relations Law/279A.140", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.power, "investment officer", "arrange mortgage services with council approval", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "state", "pay mortgage services from gross mortgage interest", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "mortgage services", "not subject to State Personnel Relations Law/279A.140", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s293_751 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "investment officer", "retain custody of title instruments of investments", [], ["ORS 293.741 and this subsection"], "", "", "", [], ""⟩,
        ⟨.permission, "investment officer", "deposit title instruments with custodial agents or banks", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "instruments of title", "evidence of title secure under modern practices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "investment officer", "collect due principal and income into appropriate fund", [], ["ORS 293.741, 293.746(3), (1), (3)"], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "pay unneeded investment income into General Fund", [], ["otherwise provided by law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [], true⟩,
    ⟨⟨x3, "3/a", some 3⟩, [⟨.power, "investment officer", "institute proceedings to collect defaulted principal or income", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/b", some 4⟩, [⟨.power, "investment officer", "accept refunding bonds or evidences of indebtedness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/c", some 5⟩, [⟨.power, "investment officer", "compromise or adjust defaulted principal or income", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/d", some 6⟩, [⟨.power, "investment officer", "compromise or adjust future payments of investment", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s293_756 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.duty, "investment officer", "keep separate investment account for each fund", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s293_761 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "investment officer", "follow GAAP and provide financial reporting information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "investment officer", "separately identify Oregon Growth Account investments", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s293_766 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.duty, "investment officer", "submit monthly investment report to council", [], [], "within 15 days after month-end", "", "", [], ""⟩,
        ⟨.permission, "investment officer", "send report copies to recommended bankers and brokers", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s293_771 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.duty, "Oregon Investment Council", "report on investment program to Governor and legislature", [], [], "odd-numbered year regular session", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s293_776 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.duty, "Oregon Investment Council", "provide for examination, audit and report of program", [], [], "at least once every 4 years", "", "", [], ""⟩,
        ⟨.duty, "Oregon Investment Council", "make audit report or summary available to interested persons", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s293_778 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.power, "investment officer", "authorize establishment of investment holding companies", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "investment holding company", "has powers granted by governing jurisdiction laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.permission, "qualified person", "serve as officer, director, member, or manager", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "Treasury officers and employees", "serve as directors, officers, or members", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Treasury officers and employees", "abstain from acting on conflict of interest", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Treasury officers and employees", "resign immediately if conflict cannot be avoided", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s293_780 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.power, "Oregon Investment Council", "enter into group annuity contracts for PERS", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Investment Council", "pay available PERF investment moneys under contracts", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "group annuity contracts", "not subject to ORS 279A.140", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s293_790 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.power, "state", "hold and dispose of donated or bequeathed stock", [], [], "", "", "", [], ""⟩,
        ⟨.power, "state", "invest Public University Fund moneys in stock", [], [], "", "", "behalf of public university governing board", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.duty, "state and agencies", "follow ORS 130.750 to 130.775 for stock", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "state", "continuously appropriates stock disposition moneys and interest", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "state and agencies", "purchase stock", [], ["specifically authorized by law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.exemption, "specified state funds", "section does not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s293_793 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [⟨.definition, "related agency", "has meaning given in ORS 286A.001", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [⟨.definition, "state government", "has meaning given in ORS 174.111", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 3⟩, [⟨.effect, "purchase of state bonds", "does not cancel or extinguish the bonds", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s293_796 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], true⟩,
    ⟨⟨x13, "1/a", some 1⟩, [⟨.purpose, "Legislative Assembly", "venture capital critical to Oregon economic growth", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b", some 2⟩, [⟨.purpose, "Legislative Assembly", "venture capital resource gap exists in Oregon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/c", some 3⟩, [⟨.purpose, "Legislative Assembly", "early-stage and diverse business investments produce positive returns", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/d", some 4⟩, [⟨.purpose, "Legislative Assembly", "pension funds may prudently invest in start-ups", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 5⟩, [], true⟩,
    ⟨⟨x13, "2/a", some 6⟩, [⟨.definition, "emerging growth business", "entity generating significant high-skill high-wage employment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b", some 7⟩, [⟨.definition, "minority-owned, woman-owned, veteran-owned business", "have meanings given in ORS 200.005", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s293_798 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [], true⟩,
    ⟨⟨x14, "1", some 0⟩, [⟨.definition, "clean energy", "meaning of nonemitting electricity in ORS 469A.400", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.definition, "company", "entity existing for profit or economic advantage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.definition, "investment", "commitment of funds, loan, equity, or debt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 3⟩, [⟨.definition, "subject investment funds", "the Public Employees Retirement Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5", some 4⟩, [], true⟩,
    ⟨⟨x14, "5/a", some 5⟩, [⟨.definition, "thermal coal company", "company deriving at least 20% revenue from coal", [], [], "", "at least 20 percent", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5/b", some 6⟩, [⟨.definition, "thermal coal company", "company accounting for over 1% global coal", [], [], "", "more than 1 percent", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5/c", some 7⟩, [⟨.definition, "thermal coal company", "company whose reserves contain over 0.3 gigatons CO2", [], [], "", "more than 0.3 gigatons", "", [], ""⟩], true⟩,
    ⟨⟨x14, "6", some 8⟩, [⟨.definition, "Urgewald Global Coal Exit List", "list of coal industry participants by Urgewald", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s293_799 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "council and State Treasurer", "try to avoid investing in thermal coal companies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.duty, "council and State Treasurer", "accomplish divestment and reinvestment without monetary loss", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s293_800 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "council and State Treasurer", "investigate whether invested companies are thermal coal companies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.duty, "State Treasurer", "give notice of withdrawal to public coal company", ["subject funds invested in company"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [⟨.permission, "State Treasurer", "use Urgewald Global Coal Exit List", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/a", some 4⟩, [⟨.permission, "State Treasurer", "retain investment in transitioning thermal coal company", ["company demonstrates reasonable clean energy transition"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/b", some 5⟩, [⟨.power, "Oregon Investment Council", "adopt rules defining reasonable clean energy transition timeline", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/c", some 6⟩, [⟨.duty, "State Treasurer", "monitor transitioning companies for emissions reduction targets", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 7⟩, [⟨.permission, "State Treasurer", "consult with California and New York pension managers", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s293_801 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.duty, "State Treasurer", "report annually to Legislative Assembly on coal divestment", [], [], "on or before January 15", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "make coal divestment reports publicly available online", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s293_803 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.effect, "ORS 293.800(2)-(5) and 293.801", "apply only if sufficient independent appropriation provided", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.prohibition, "State Treasurer", "pay administration costs from subject investment funds", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s293_809 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], true⟩,
    ⟨⟨x19, "1/a", some 1⟩, [⟨.definition, "Just transition", "transition to low-carbon economy fair and inclusive", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b", some 2⟩, [⟨.definition, "Scope 1 emissions", "emissions from firm owned or controlled sources", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/c", some 3⟩, [⟨.definition, "Scope 2 emissions", "emissions from production of firm used energy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 4⟩, [], true⟩,
    ⟨⟨x19, "2/a", some 5⟩, [⟨.duty, "Council and State Treasurer", "manage PERF climate change risks actively", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/b", some 6⟩, [⟨.duty, "Council and State Treasurer", "analyze climate change analysis for return objectives", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/c", some 7⟩, [⟨.duty, "Council and State Treasurer", "pursue PERF carbon intensity reduction goal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/d", some 8⟩, [⟨.duty, "Council and State Treasurer", "report biennially to Legislative Assembly", [], [], "each biennium", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/d/A", some 9⟩, [⟨.permission, "Council and State Treasurer", "report on carbon intensity investment goals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/d/B", some 10⟩, [⟨.permission, "Council and State Treasurer", "report on public equity just transition investments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/d/C", some 11⟩, [⟨.permission, "Council and State Treasurer", "incorporate advancements in measuring progress", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 12⟩, [⟨.right, "Council, Treasurer and employees", "indemnified and held harmless by Oregon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 13⟩, [⟨.duty, "Council or State Treasurer", "act only if consistent with fiduciary responsibilities", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s293_811 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.definition, "Oregon Human Rights and Anti-Genocide Act", "ORS 293.811 to 293.832", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s293_812 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [], true⟩,
    ⟨⟨x21, "1", some 0⟩, [⟨.definition, "Company", "entity existing for profit or economic advantage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.definition, "Fund of funds", "funds functioning by secondary investment in portfolios", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.definition, "Index funds", "passively managed pooled investments tracking market index", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 3⟩, [⟨.definition, "Invest", "commit funds or other assets to company", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "5", some 4⟩, [⟨.definition, "Investment", "commitment of funds to company for interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "6", some 5⟩, [⟨.definition, "Scrutinized company", "company with Sudan investment divestable under federal law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "7", some 6⟩, [⟨.definition, "Sudan", "Republic of Sudan and administered territory", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s293_813 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.purpose, "people of Oregon", "condemn human rights abuses in Sudan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [], true⟩,
    ⟨⟨x22, "2/a", some 2⟩, [⟨.purpose, "Legislative Assembly", "finds Congress declared Darfur genocide", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/b", some 3⟩, [⟨.purpose, "Legislative Assembly", "finds NBCSL declared Darfur genocide", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/c", some 4⟩, [⟨.purpose, "Legislative Assembly", "finds UN reported Darfur attacks and violations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/d", some 5⟩, [⟨.purpose, "Legislative Assembly", "finds coordinated Sudanese ethnic cleansing policy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/e", some 6⟩, [⟨.purpose, "Legislative Assembly", "finds over 2.2 million affected in Sudan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/f", some 7⟩, [⟨.purpose, "Legislative Assembly", "finds 60 percent Northern Darfur villages destroyed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/g", some 8⟩, [⟨.purpose, "Legislative Assembly", "finds scorched earth policy around oil pipeline", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/h", some 9⟩, [⟨.purpose, "Legislative Assembly", "finds 14,000 Dinka women and children abducted", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/i", some 10⟩, [⟨.purpose, "Legislative Assembly", "finds CSI reports Sudan revived slavery", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/j", some 11⟩, [⟨.purpose, "Legislative Assembly", "finds Methodist Church reports rapes and genocide", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/k", some 12⟩, [⟨.purpose, "Legislative Assembly", "finds USHMM declared Sudan genocide emergency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/L", some 13⟩, [⟨.purpose, "Legislative Assembly", "finds atrocities repugnant to Oregon Bill of Rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/m", some 14⟩, [⟨.purpose, "Legislative Assembly", "finds PERF scrutinized company investment inconsistent values", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s293_819 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.duty, "Council and State Treasurer", "act to ensure managers avoid scrutinized companies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.exemption, "indirect investments", "subsection (1) does not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s293_825 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.duty, "State Treasurer", "adopt engagement policy for scrutinized company managers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x24, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x24, "2", some 3⟩, [⟨.duty, "State Treasurer", "require identification and written notice to managers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/a", some 4⟩, [⟨.procedure, "State Treasurer", "encourage managers to notify scrutinized companies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/b", some 5⟩, [⟨.procedure, "State Treasurer", "encourage managers to end scrutinized company investments", [], [], "within 90 days after notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 6⟩, [⟨.duty, "manager", "advise company it may dispute identification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "4", some 7⟩, [⟨.duty, "State Treasurer", "notify manager if company not scrutinized", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "5", some 8⟩, [⟨.duty, "State Treasurer", "advise Council if manager has not divested", [], [], "within 180 days after notice", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s293_828 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.duty, "State Treasurer", "post annual summary of actions on website", [], [], "on or before March 15", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s293_832 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.effect, "ORS 293.825 and 293.828", "apply only if Legislature appropriates sufficient moneys", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s293_837 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [], true⟩,
    ⟨⟨x27, "1", some 0⟩, [⟨.definition, "Company", "entity existing for profit or economic advantage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.definition, "Fund of funds", "funds functioning by secondary investment in portfolios", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 2⟩, [⟨.definition, "Index funds", "passively managed pooled investments tracking market index", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4/a", some 4⟩, [⟨.definition, "Invest", "commit funds or other assets to company", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4/b", some 5⟩, [⟨.definition, "Investment", "commitment of funds to company for interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "5", some 6⟩, [⟨.definition, "Iran", "Islamic Republic of Iran", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "6", some 7⟩, [⟨.definition, "Scrutinized company", "company invested in Iran's energy sector", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s293_839 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.duty, "Council and State Treasurer", "act to ensure managers avoid scrutinized companies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.exemption, "indirect investments", "subsection (1) does not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s293_841 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.duty, "State Treasurer", "adopt engagement policy for scrutinized company managers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x29, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x29, "2", some 3⟩, [⟨.duty, "State Treasurer", "require identification and written notice to managers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/a", some 4⟩, [⟨.procedure, "State Treasurer", "encourage managers to notify scrutinized companies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/b", some 5⟩, [⟨.procedure, "State Treasurer", "encourage managers to end scrutinized company investments", [], [], "within 90 days after notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 6⟩, [⟨.duty, "manager", "advise company it may dispute identification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 7⟩, [⟨.duty, "State Treasurer", "notify manager if company not scrutinized", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "5", some 8⟩, [⟨.duty, "State Treasurer", "advise Council if manager has not divested", [], [], "within 180 days after notice", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s293_843 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.duty, "State Treasurer", "post annual summary of actions on website", [], [], "on or before March 15", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s293_847 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.effect, "ORS 293.841 and 293.843", "apply only if Legislature appropriates sufficient moneys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.prohibition, "State Treasurer", "pay administration costs from investment funds", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s293_857 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.duty, "investment officer", "keep separate account for each governmental unit", ["investing local or tribal government funds"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [⟨.duty, "investment officer", "report monthly investment changes to governmental unit", [], [], "within 30 days after month end", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3", some 2⟩, [⟨.duty, "investment officer", "invest funds pursuant to Short Term Fund rules", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Short Term Fund Board", "adopt rules annually and distribute to governments", [], [], "at least annually", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s293_861 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [⟨.purpose, "Legislative Assembly", "authorizes investment pools to reduce arbitrage burdens", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s293_863 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [], true⟩,
    ⟨⟨x34, "1/a", some 1⟩, [⟨.definition, "Council", "Oregon Investment Council", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1/b", some 2⟩, [⟨.definition, "Investor", "entity depositing proceeds with State Treasurer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1/c", some 3⟩, [⟨.definition, "Pool", "fund established for investment of proceeds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1/d", some 4⟩, [⟨.definition, "Public body", "meaning given in ORS 287A.001", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1/e", some 5⟩, [⟨.definition, "Proceeds", "funds from sale of tax-exempt obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1/f", some 6⟩, [⟨.definition, "Tax-exempt obligations", "obligations with interest excluded from gross income", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 7⟩, [⟨.power, "State Treasurer", "create pools for investment of proceeds", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "pools", "separate and distinct from General Fund", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "invest pool amounts under state standards", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "invest pool amounts according to Council policies", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "pool amounts", "ORS 293.857 does not apply", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Treasurer or Council", "enter into agreements with investors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 8⟩, [⟨.power, "Treasurer or Council", "contract for services regarding pool funds", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "State Treasurer", "pay service costs from earnings or fees", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Treasurer", "charge investors deposit or withdrawal fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "4", some 9⟩, [⟨.duty, "State Treasurer", "establish policies for pool expenses and allocations", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "distribute net earnings among investors per policies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "5", some 10⟩, [⟨.permission, "public bodies and trustees", "invest proceeds in pool through State Treasurer", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s293_875 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.establishment, "State Treasurer", "sole banking and cash management officer", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Treasurer", "review establish and modify cash handling procedures", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "perform necessary banking and cash management activities", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Treasurer", "contract for services related to moneys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [⟨.duty, "State Treasurer", "continuously review cash management effectiveness", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "report findings to subject agency when appropriate", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "provide report copy to Fiscal Officer, Secretary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 2⟩, [⟨.effect, "this section", "controls over conflicting cash management laws", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "state agencies", "employ cash management principles prescribed by Treasurer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3/a", some 3⟩, [], true⟩,
    ⟨⟨x35, "3/b", some 4⟩, [], true⟩,
    ⟨⟨x35, "3/c", some 5⟩, [], true⟩,
    ⟨⟨x35, "4", some 6⟩, [⟨.definition, "information resources and information technology", "meanings given in ORS 276A.206", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s293_880 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.power, "State Treasurer", "establish accounts for federal cash management compliance", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Department of Administrative Services", "establish funds for federal cash management compliance", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "accounts and funds", "separate and distinct from General Fund", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "interest earned", "inures to benefit of account or fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "State Treasurer and department", "continuously appropriated for listed purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1", some 0⟩, [⟨.appropriation, "State Treasurer and department", "administrative expenses under federal cash management program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 1⟩, [⟨.appropriation, "State Treasurer and department", "transfer of interest earnings to federal government", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3", some 2⟩, [⟨.appropriation, "State Treasurer and department", "transfer of interest earnings to other funds", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s293_990 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [⟨.penalty, "violator of ORS 293.265 to 293.280", "Class A misdemeanor; official bond liability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 1⟩, [⟨.penalty, "violator of ORS 293.620", "Class A violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s293_736, c_s293_741, c_s293_746, c_s293_751, c_s293_756, c_s293_761, c_s293_766, c_s293_771, c_s293_776, c_s293_778, c_s293_780, c_s293_790, c_s293_793, c_s293_796, c_s293_798, c_s293_799, c_s293_800, c_s293_801, c_s293_803, c_s293_809, c_s293_811, c_s293_812, c_s293_813, c_s293_819, c_s293_825, c_s293_828, c_s293_832, c_s293_837, c_s293_839, c_s293_841, c_s293_843, c_s293_847, c_s293_857, c_s293_861, c_s293_863, c_s293_875, c_s293_880, c_s293_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s293_736, c_s293_741, c_s293_746, c_s293_751, c_s293_756, c_s293_761, c_s293_766, c_s293_771, c_s293_776, c_s293_778, c_s293_780, c_s293_790, c_s293_793, c_s293_796, c_s293_798, c_s293_799, c_s293_800, c_s293_801, c_s293_803, c_s293_809, c_s293_811, c_s293_812, c_s293_813, c_s293_819, c_s293_825, c_s293_828, c_s293_832, c_s293_837, c_s293_839, c_s293_841, c_s293_843, c_s293_847, c_s293_857, c_s293_861, c_s293_863, c_s293_875, c_s293_880, c_s293_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T293.N1
