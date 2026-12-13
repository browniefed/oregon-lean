import UsLaw.Kernel.Norm
import States.OR.Code.T3.S0

namespace States.OR.Rules.Code.T3.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T3.«s3.012»
noncomputable abbrev x1 : Sec := States.OR.Code.T3.«s3.013»
noncomputable abbrev x2 : Sec := States.OR.Code.T3.«s3.014»
noncomputable abbrev x3 : Sec := States.OR.Code.T3.«s3.016»
noncomputable abbrev x4 : Sec := States.OR.Code.T3.«s3.030»
noncomputable abbrev x5 : Sec := States.OR.Code.T3.«s3.041»
noncomputable abbrev x6 : Sec := States.OR.Code.T3.«s3.050»
noncomputable abbrev x7 : Sec := States.OR.Code.T3.«s3.060»
noncomputable abbrev x8 : Sec := States.OR.Code.T3.«s3.070»
noncomputable abbrev x9 : Sec := States.OR.Code.T3.«s3.075»
noncomputable abbrev x10 : Sec := States.OR.Code.T3.«s3.130»
noncomputable abbrev x11 : Sec := States.OR.Code.T3.«s3.132»
noncomputable abbrev x12 : Sec := States.OR.Code.T3.«s3.134»
noncomputable abbrev x13 : Sec := States.OR.Code.T3.«s3.136»
noncomputable abbrev x14 : Sec := States.OR.Code.T3.«s3.185»
noncomputable abbrev x15 : Sec := States.OR.Code.T3.«s3.220»
noncomputable abbrev x16 : Sec := States.OR.Code.T3.«s3.225»
noncomputable abbrev x17 : Sec := States.OR.Code.T3.«s3.250»
noncomputable abbrev x18 : Sec := States.OR.Code.T3.«s3.255»
noncomputable abbrev x19 : Sec := States.OR.Code.T3.«s3.260»
noncomputable abbrev x20 : Sec := States.OR.Code.T3.«s3.265»
noncomputable abbrev x21 : Sec := States.OR.Code.T3.«s3.270»
noncomputable abbrev x22 : Sec := States.OR.Code.T3.«s3.275»
noncomputable abbrev x23 : Sec := States.OR.Code.T3.«s3.280»
noncomputable abbrev x24 : Sec := States.OR.Code.T3.«s3.300»
noncomputable abbrev x25 : Sec := States.OR.Code.T3.«s3.305»
noncomputable abbrev x26 : Sec := States.OR.Code.T3.«s3.311»
noncomputable abbrev x27 : Sec := States.OR.Code.T3.«s3.315»
noncomputable abbrev x28 : Sec := States.OR.Code.T3.«s3.321»
noncomputable abbrev x29 : Sec := States.OR.Code.T3.«s3.405»
noncomputable abbrev x30 : Sec := States.OR.Code.T3.«s3.408»
noncomputable abbrev x31 : Sec := States.OR.Code.T3.«s3.412»
noncomputable abbrev x32 : Sec := States.OR.Code.T3.«s3.414»
noncomputable abbrev x33 : Sec := States.OR.Code.T3.«s3.417»
noncomputable abbrev x34 : Sec := States.OR.Code.T3.«s3.420»
noncomputable abbrev x35 : Sec := States.OR.Code.T3.«s3.423»
noncomputable abbrev x36 : Sec := States.OR.Code.T3.«s3.425»
noncomputable abbrev x37 : Sec := States.OR.Code.T3.«s3.428»
noncomputable abbrev x38 : Sec := States.OR.Code.T3.«s3.430»
noncomputable abbrev x39 : Sec := States.OR.Code.T3.«s3.432»
noncomputable abbrev x40 : Sec := States.OR.Code.T3.«s3.434»
noncomputable abbrev x41 : Sec := States.OR.Code.T3.«s3.436»
noncomputable abbrev x42 : Sec := States.OR.Code.T3.«s3.438»
noncomputable abbrev x43 : Sec := States.OR.Code.T3.«s3.440»
noncomputable abbrev x44 : Sec := States.OR.Code.T3.«s3.443»
noncomputable abbrev x45 : Sec := States.OR.Code.T3.«s3.445»
noncomputable abbrev x46 : Sec := States.OR.Code.T3.«s3.450»
noncomputable abbrev x47 : Sec := States.OR.Code.T3.«s3.455»

noncomputable def c_s3_012 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.effect, "first judicial district", "consists of Jackson County; 11 judges", [], [], "", "11 judges", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.effect, "second judicial district", "consists of Lane County; 17 judges", [], [], "", "17 judges", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/c", some 3⟩, [⟨.effect, "third judicial district", "consists of Marion County; 15 judges", [], [], "", "15 judges", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/d", some 4⟩, [⟨.effect, "fourth judicial district", "consists of Multnomah County; 38 judges", [], [], "", "38 judges", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/e", some 5⟩, [⟨.effect, "fifth judicial district", "consists of Clackamas County; 13 judges", [], [], "", "13 judges", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/f", some 6⟩, [⟨.effect, "sixth judicial district", "consists of Morrow and Umatilla; five judges", [], [], "", "5 judges", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/g", some 7⟩, [⟨.effect, "seventh judicial district", "consists of five named counties; four judges", [], [], "", "4 judges", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/h", some 8⟩, [⟨.effect, "eighth judicial district", "consists of Baker County; one judge", [], [], "", "1 judge", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/i", some 9⟩, [⟨.effect, "ninth judicial district", "consists of Malheur County; two judges", [], [], "", "2 judges", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/j", some 10⟩, [⟨.effect, "tenth judicial district", "consists of Union and Wallowa; two judges", [], [], "", "2 judges", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/k", some 11⟩, [⟨.effect, "eleventh judicial district", "consists of Deschutes County; nine judges", [], [], "", "9 judges", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/L", some 12⟩, [⟨.effect, "twelfth judicial district", "consists of Polk County; three judges", [], [], "", "3 judges", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/m", some 13⟩, [⟨.effect, "thirteenth judicial district", "consists of Klamath County; five judges", [], [], "", "5 judges", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/n", some 14⟩, [⟨.effect, "fourteenth judicial district", "consists of Josephine County; five judges", [], [], "", "5 judges", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/o", some 15⟩, [⟨.effect, "fifteenth judicial district", "consists of Coos and Curry; six judges", [], [], "", "6 judges", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/p", some 16⟩, [⟨.effect, "sixteenth judicial district", "consists of Douglas County; six judges", [], [], "", "6 judges", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/q", some 17⟩, [⟨.effect, "seventeenth judicial district", "consists of Lincoln County; three judges", [], [], "", "3 judges", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/r", some 18⟩, [⟨.effect, "eighteenth judicial district", "consists of Clatsop County; three judges", [], [], "", "3 judges", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/s", some 19⟩, [⟨.effect, "nineteenth judicial district", "consists of Columbia County; three judges", [], [], "", "3 judges", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/t", some 20⟩, [⟨.effect, "twentieth judicial district", "consists of Washington County; 16 judges", [], [], "", "16 judges", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/u", some 21⟩, [⟨.effect, "twenty-first judicial district", "consists of Benton County; three judges", [], [], "", "3 judges", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/v", some 22⟩, [⟨.effect, "twenty-second judicial district", "consists of Crook and Jefferson; three judges", [], [], "", "3 judges", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/w", some 23⟩, [⟨.effect, "twenty-third judicial district", "consists of Linn County; five judges", [], [], "", "5 judges", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/x", some 24⟩, [⟨.effect, "twenty-fourth judicial district", "consists of Grant and Harney; one judge", [], [], "", "1 judge", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/y", some 25⟩, [⟨.effect, "twenty-fifth judicial district", "consists of Yamhill County; four judges", [], [], "", "4 judges", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/z", some 26⟩, [⟨.effect, "twenty-sixth judicial district", "consists of Lake County; one judge", [], [], "", "1 judge", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/aa", some 27⟩, [⟨.effect, "twenty-seventh judicial district", "consists of Tillamook County; two judges", [], [], "", "2 judges", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 28⟩, [⟨.duty, "Secretary of State", "designate position numbers reflecting qualifications", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28]⟩

noncomputable def c_s3_013 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.effect, "state of Oregon", "considered single judicial district", [], [], "", "", "for 15 U.S.C. 1692i", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s3_014 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "fourth judicial district judge", "hold court in Gresham at least weekly", [], [], "", "at least 1 day weekly", "Gresham", [], ""⟩,
        ⟨.procedure, "court", "conduct specified east county proceedings in Gresham", [], ["accused requests Portland trial"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [], true⟩,
    ⟨⟨x2, "2/a", some 2⟩, [⟨.procedure, "court", "transfer proceeding to Portland without order", ["accused in custody", "u:good cause shown"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/b", some 3⟩, [⟨.procedure, "court", "transfer proceeding to Portland without order", ["accused charged with felony", "u:good cause shown"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/c", some 4⟩, [⟨.procedure, "court", "transfer proceeding to Portland without order", ["circuit court warrant issued", "u:good cause shown"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 5⟩, [⟨.duty, "court", "return proceeding to Gresham upon motion", ["accused not in custody and warrants cleared", "u:good cause shown"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 6⟩, [⟨.duty, "Multnomah County", "provide court facilities in Gresham", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s3_016 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.duty, "sixth judicial district judges", "hold court in four named cities", [], [], "", "", "as required by caseload", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s3_030 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.effect, "circuit judge", "holds office for elected term", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "electorate", "elect successor circuit judge", [], [], "general election prior to term expiration", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s3_041 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "circuit court judge", "be US citizen and state resident", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "circuit court judge", "reside or have office in judicial district", [], ["subsections (3) and (4)", "adjacent district"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.duty, "seventh district judges", "reside or have office in specified counties", [], [], "", "2 and 2 judges", "seventh judicial district", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.duty, "fifteenth district judges", "reside or have office in specified counties", [], [], "", "4 and 2 judges", "fifteenth judicial district", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 4⟩, [⟨.duty, "circuit court candidate", "satisfy state and local residency durations", [], [], "3 years state, 1 year district", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s3_050 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.duty, "candidate for circuit court judge", "be licensee of Oregon State Bar", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s3_060 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.right, "circuit court judge", "salary as provided by law", [], [], "", "", "", [], ""⟩,
        ⟨.right, "circuit court judge", "reimbursement for hotel and travel expenses", ["district has multiple counties", "outside county of residence"], [], "", "", "", [], ""⟩,
        ⟨.duty, "state", "pay necessary hotel and travel expenses", ["judge holds court outside judicial district"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "circuit court judge", "certify itemized hotel and travel statement", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon DAS", "review claim and draw warrant upon treasurer", [], [], "", "", "under ORS 293.295", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s3_070 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.power, "circuit court judge", "grant defaults, judgments, orders in chambers", [], [], "", "", "judicial business where judge presided", [], ""⟩,
        ⟨.power, "circuit court judge", "hear contested matters in chambers", [], [], "", "", "locations designated under ORS 1.085", [], ""⟩,
        ⟨.power, "circuit court judge", "try non-jury issues anywhere in state", ["upon stipulation of counsel"], [], "", "", "", [], ""⟩,
        ⟨.effect, "chambers powers", "exercised as if in open court", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "circuit court judge", "transmit out-of-court orders to clerk", [], ["orders not requiring filing"], "", "", "", [], ""⟩,
        ⟨.effect, "transmitted orders", "effective from date of register entry", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s3_075 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [], true⟩,
    ⟨⟨x9, "1", some 0⟩, [⟨.permission, "circuit court judges", "act in joint session", [], [], "", "", "district with two or more judges", [], ""⟩,
        ⟨.effect, "presiding judge opinion", "prevails if judges equally divided", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "majority decision", "prevails in joint session", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.permission, "each circuit court judge", "proceed separately and try matters simultaneously", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.procedure, "circuit court", "test process in name of any judge", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s3_130 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.effect, "county court judicial powers", "transferred to circuit courts", [], ["transaction of county business"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [⟨.effect, "county court judicial powers", "transferred upon adoption of charter", [], ["previously transferred by law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 3⟩, [⟨.effect, "pending county court matters", "transferred to county circuit court", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s3_132 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.effect, "circuit courts", "criminal jurisdiction equal to justice courts", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "circuit courts", "concurrent jurisdiction with municipal courts over ordinances", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s3_134 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.effect, "municipal ordinance offense", "subject to state statutes and procedures", [], [], "", "", "when tried in circuit court", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s3_136 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.effect, "circuit court", "has municipal court jurisdiction over city", [], [], "", "", "city population over 300,000", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.procedure, "circuit court clerk", "collect and handle moneys as provided", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.power, "city", "employ quasi-judicial hearings officers", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "hearings officer", "exercise traffic or parking offense jurisdiction", [], [], "", "", "", [], ""⟩,
        ⟨.power, "city", "enforce hearings officer order in court", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s3_185 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.power, "Marion County circuit judge", "hold habeas corpus proceedings at ORS 1.085 location", [], [], "", "", "ORS 34.310 to 34.730 matters", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.duty, "required person", "appear at directed habeas corpus location", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s3_220 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.power, "circuit court", "make and enforce rules for dispatch of business", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "presiding judge decision", "controls if majority of judges disagree", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/a", some 2⟩, [⟨.procedure, "circuit court", "file pre-1984 rules with State Court Administrator", [], [], "not later than January 1, 1984", "", "", [], ""⟩,
        ⟨.effect, "unfiled pre-1984 rule", "void", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/b", some 3⟩, [⟨.duty, "circuit court", "file post-1984 rules with State Court Administrator", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "rule or amendment", "effective on 30th day after filing", [], ["unfiled rules ineffective"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/c", some 4⟩, [⟨.duty, "State Court Administrator", "maintain filed rules and record dates", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Court Administrator", "supply copies of rules upon request", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Court Administrator", "charge reasonable fee to recover costs", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4]⟩

noncomputable def c_s3_225 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.power, "circuit court", "establish, modify, or abolish specialized departments", ["approved by Chief Justice"], [], "", "", "", [], ""⟩,
        ⟨.power, "circuit court judge", "act in specialized department", [], [], "", "", "", [], ""⟩,
        ⟨.power, "presiding judge", "assign judge to specialized department", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s3_250 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [], true⟩,
    ⟨⟨x17, "1", some 0⟩, [⟨.definition, "Child", "person under 18 years of age", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.definition, "Court services", "services and facilities relating to juvenile and family matters", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s3_255 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [], true⟩,
    ⟨⟨x18, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "concentrate family matters in circuit court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.purpose, "Legislative Assembly", "provide adequate court services to judges", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s3_260 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.duty, "circuit courts and judges", "exercise all juvenile court jurisdiction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.power, "circuit court", "exercise exclusive jurisdiction in listed family matters", [], [], "", "", "pursuant to ORS 3.275 order", [], ""⟩], true⟩,
    ⟨⟨x19, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x19, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x19, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x19, "2/d", some 5⟩, [], true⟩,
    ⟨⟨x19, "2/e", some 6⟩, [], true⟩,
    ⟨⟨x19, "2/f", some 7⟩, [], true⟩,
    ⟨⟨x19, "2/g", some 8⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s3_265 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.exemption, "specified counties", "transfer of juvenile jurisdiction delayed", [], ["county court approves transfer"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x20, "1/b", some 2⟩, [⟨.exemption, "small-population non-resident counties", "transfer of juvenile jurisdiction delayed", [], ["county court approves transfer"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 3⟩, [⟨.effect, "circuit court", "exclusive jurisdiction in ORS 419B.500 to 419B.508", [], [], "filed after October 3, 1989", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s3_270 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.effect, "county court juvenile powers", "transferred to circuit courts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.effect, "family matters jurisdiction", "transferred to circuit court upon order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.effect, "pending county and justice matters", "transferred to county circuit court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 5⟩, [⟨.procedure, "circuit court", "conduct pending appeals under prior law", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 5]⟩

noncomputable def c_s3_275 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.power, "circuit court", "order assumption of family jurisdiction", [], [], "effective July 1 next following", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.duty, "circuit court", "file order with Supreme Court and lower court", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s3_280 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.power, "circuit court", "obtain court services", ["prior approval of county governing body"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x23, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x23, "2", some 3⟩, [⟨.duty, "obtained court services", "be subject to circuit court supervision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 4⟩, [⟨.power, "circuit court", "determine court services compensation and expenses", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county or counties", "approve and pay court services expenses", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "court service personnel", "are county employees for retirement benefits", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "state", "pay court service compensation and expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s3_300 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.power, "presiding judge", "establish or terminate reference judge panel", ["approved by Chief Justice"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.power, "Supreme Court", "appoint eligible persons as reference judges", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "reference judge eligibility", "licensee in good standing of Oregon State Bar", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [⟨.power, "Chief Justice or presiding judge", "remove reference judge from panel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "4", some 3⟩, [⟨.effect, "reference judge", "subject to Judicial Fitness Commission jurisdiction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "5", some 4⟩, [⟨.prohibition, "reference judge", "exercise circuit powers outside ORS 3.300 to 3.321", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s3_305 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.power, "parties to civil action", "request referral to reference judge", [], [], "before trial", "", "", [], ""⟩,
        ⟨.duty, "presiding judge", "refer action to reference judge by order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.power, "parties", "specify reference judge in request", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "presiding judge", "refer action to specified reference judge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 2⟩, [⟨.power, "presiding judge", "select reference judge if unspecified", [], [], "", "", "", [], ""⟩,
        ⟨.power, "parties", "file written rejection of selected reference judge", [], [], "within 10 days of selection", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4", some 3⟩, [⟨.power, "reference judge", "decline referral", [], [], "", "", "", [], ""⟩,
        ⟨.power, "parties or presiding judge", "specify or select replacement reference judge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "5", some 4⟩, [⟨.procedure, "request for referral", "include stipulation to judgment; waives jury", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "6", some 5⟩, [⟨.power, "presiding judge", "revoke referral for undue delay", [], [], "", "", "", [], ""⟩,
        ⟨.power, "presiding judge", "assess prior trial expenses for undue delay", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s3_311 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.duty, "clerk of court", "deliver referral order to reference judge", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "reference judge", "set action for trial on reference", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.duty, "reference judge", "notify clerk of trial time and place", [], [], "at least five days before trial", "", "", [], ""⟩,
        ⟨.duty, "clerk of court", "post notice of trial time and place", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [⟨.right, "any person", "attend trial on reference", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "reference judge", "give written notice of trial upon request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4", some 3⟩, [⟨.power, "reference judge", "exercise circuit judge powers in trial", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "5", some 4⟩, [⟨.duty, "reference judge", "provide necessary clerical personnel and reporter", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "reference judge", "report proceedings with audio record device", ["trial reporter waived by parties"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "6", some 5⟩, [⟨.procedure, "reference judge", "conduct trial without jury under state law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "7", some 6⟩, [⟨.power, "parties", "procure attendance of witnesses by subpoena", [], [], "", "", "", [], ""⟩,
        ⟨.power, "reference judge", "punish non-appearing witness as for contempt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "8", some 7⟩, [⟨.power, "reference judge", "conduct remedial sanction proceedings under ORS 33.055", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "reference judge", "conduct punitive sanction proceedings under ORS 33.065", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s3_315 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.duty, "reference judge", "mail proposed written report to parties", [], [], "within 20 days after evidence closes", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.right, "party", "serve written objections to proposed report", [], [], "within 10 days of receipt", "", "", [], ""⟩,
        ⟨.duty, "reference judge", "consider objections and prepare final report", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "reference judge", "conduct hearing on proposed report", ["requested by any party"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 2⟩, [⟨.duty, "reference judge", "file final report and trial records with clerk", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3/a", some 3⟩, [], true⟩,
    ⟨⟨x27, "3/b", some 4⟩, [], true⟩,
    ⟨⟨x27, "3/c", some 5⟩, [], true⟩,
    ⟨⟨x27, "3/d", some 6⟩, [], true⟩,
    ⟨⟨x27, "3/e", some 7⟩, [], true⟩,
    ⟨⟨x27, "4", some 8⟩, [⟨.power, "presiding judge", "permit filing without certain trial records", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "presiding judge", "require complete record filing", ["timely notice of appeal filed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "5", some 9⟩, [⟨.duty, "reference judge", "mail copy of final report to parties", [], [], "upon filing with clerk", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "6", some 10⟩, [⟨.effect, "receipt of final report", "terminates referral of action", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "presiding judge", "order judgment entered as court judgment", [], [], "", "", "", [], ""⟩,
        ⟨.power, "presiding judge", "assign post-trial proceedings to reference judge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "7", some 11⟩, [⟨.right, "party", "appeal reference judgment as civil judgment", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s3_321 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.effect, "reference judge compensation", "five percent monthly circuit judge salary daily", [], ["otherwise agreed by parties"], "", "5% monthly salary", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.duty, "parties", "bear reference judge compensation and reference expenses", [], ["parties agree to different allocation"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 2⟩, [⟨.duty, "presiding judge", "estimate judge compensation and trial expenses in advance", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "presiding judge", "notify parties of estimate", [], [], "in advance of trial", "", "", [], ""⟩,
        ⟨.duty, "parties", "deposit estimated amount with court clerk", [], [], "", "", "", [], ""⟩,
        ⟨.power, "presiding judge", "order clerk pay reference judge during trial", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "reference judge", "deliver written statement of unpaid expenses", [], [], "upon termination of referral", "", "", [], ""⟩,
        ⟨.duty, "presiding judge", "hear and decide objection to statement", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "presiding judge", "order payment to judge or refund remainder", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s3_405 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.power, "circuit court", "establish family court department on written application", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "presiding judge", "make written application to Chief Justice", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Chief Justice", "designate commencement date upon approval of application", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "section", "does not affect ORS 3.225 departments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.power, "presiding judge", "assign judges to family court department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 2⟩, [⟨.right, "family court judges", "have same authority as circuit court judges", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "family court judges", "be elected and qualified as circuit judges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 3⟩, [⟨.definition, "judicial district", "judicial district enumerated under ORS 3.012", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s3_408 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [], true⟩,
    ⟨⟨x30, "1/a", some 1⟩, [⟨.power, "presiding judge", "assign ORS chapters 107-110 proceedings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/b", some 2⟩, [⟨.power, "presiding judge", "assign ORS chapter 25 proceedings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/c", some 3⟩, [⟨.power, "presiding judge", "assign minor guardianship proceedings under chapter 125", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/d", some 4⟩, [⟨.power, "presiding judge", "assign juvenile court proceedings under 419A-419C", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/e", some 5⟩, [⟨.power, "presiding judge", "assign mental illness commitment proceedings under 426", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/f", some 6⟩, [⟨.power, "presiding judge", "assign probate proceedings under chapters 111-117", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/g", some 7⟩, [⟨.power, "presiding judge", "assign any family-involved proceeding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 8⟩, [⟨.power, "presiding judge", "assign domestic violence or family crime proceeding", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s3_412 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.power, "presiding judge", "designate chief family court judge", ["more than one judge assigned"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s3_414 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.duty, "presiding judge", "assign cases with same child together", ["reasonable and appropriate"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s3_417 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [⟨.power, "presiding judge", "establish procedures for coordinating available services", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s3_420 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [⟨.effect, "family court department", "abolished upon presiding judge's written application", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s3_423 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [⟨.power, "Chief Justice", "promulgate family court department rules", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s3_425 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [], true⟩,
    ⟨⟨x36, "1/a", some 1⟩, [⟨.power, "circuit court", "establish parent education program", [], [], "", "", "annulment or dissolution action", [], ""⟩], true⟩,
    ⟨⟨x36, "1/b", some 2⟩, [⟨.power, "circuit court", "establish parent education program", [], [], "", "", "legal separation action", [], ""⟩], true⟩,
    ⟨⟨x36, "1/c", some 3⟩, [⟨.power, "circuit court", "establish parent education program", [], [], "", "", "custody or parenting time petition", [], ""⟩], true⟩,
    ⟨⟨x36, "1/d", some 4⟩, [⟨.power, "circuit court", "establish parent education program", [], [], "", "", "custody or parenting time post-judgment", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 5⟩, [], true⟩,
    ⟨⟨x36, "2/a", some 6⟩, [⟨.duty, "education program", "include emotional impact of dissolution or separation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2/b", some 7⟩, [⟨.duty, "education program", "include parenting during and after dissolution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2/c", some 8⟩, [⟨.duty, "education program", "include custody and shared parenting plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2/d", some 9⟩, [⟨.duty, "education program", "include effect of parental conduct", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2/e", some 10⟩, [⟨.duty, "education program", "include mediation and conflict resolution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3", some 11⟩, [⟨.power, "circuit court", "establish education program on dissolution and mediation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3/a", some 12⟩, [⟨.duty, "education program under (3)", "include shared parenting plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3/b", some 13⟩, [⟨.duty, "education program under (3)", "include marital property division", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3/c", some 14⟩, [⟨.duty, "education program under (3)", "include spousal and child support", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3/d", some 15⟩, [⟨.duty, "education program under (3)", "include court procedures and time requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3/e", some 16⟩, [⟨.duty, "education program under (3)", "include litigation, mediation and conflict resolution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3/f", some 17⟩, [⟨.duty, "education program under (3)", "include role of attorneys in mediation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "4", some 18⟩, [⟨.power, "court", "order parties to participate in education programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "4/a", some 19⟩, [⟨.exemption, "parties", "participation in education programs", ["parties agree not to participate", "court approves"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "4/b", some 20⟩, [⟨.exemption, "parties", "participation in education programs", ["court determines participation is unnecessary"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "4/c", some 21⟩, [⟨.exemption, "parties", "participation in education programs", ["parties participate in comparable programs", "court approves"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "5", some 22⟩, [⟨.prohibition, "court", "require both parties attend program concurrently", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "6/a", some 24⟩, [⟨.duty, "circuit court", "designate education program providers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "6/b", some 25⟩, [⟨.permission, "program provider", "charge reasonable fee to attend programs", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "program provider", "exclude person unable to pay fee", ["court indicated indigent or unable"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "6/c", some 26⟩, [⟨.duty, "program provider", "issue completion certificate upon satisfactory completion", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "participant", "file completion certificate with court", [], [], "prior to entry of judgment", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 24, some 25, some 26]⟩

noncomputable def c_s3_428 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [⟨.establishment, "circuit court", "family law facilitation program", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "family court department", "operate program under departmental or judge supervision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/a", some 1⟩, [⟨.permission, "facilitation program", "provide educational materials", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/b", some 2⟩, [⟨.permission, "facilitation program", "provide court forms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/c", some 3⟩, [⟨.permission, "facilitation program", "provide form completion assistance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/d", some 4⟩, [⟨.permission, "facilitation program", "provide information about court procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/e", some 5⟩, [⟨.permission, "facilitation program", "provide referrals to legal and other services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 6⟩, [⟨.duty, "presiding judge", "approve program materials, forms, and lists", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3", some 7⟩, [⟨.right, "litigants", "receive facilitation program services without charge", [], ["fees authorized under ORS 21.245"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "4", some 8⟩, [⟨.effect, "facilitation program personnel", "not engaged in practice of law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "5", some 9⟩, [⟨.prohibition, "former facilitation personnel", "charge fee for assisted matter", [], ["subsection (6)"], "one year after leaving program", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "6", some 10⟩, [⟨.exemption, "attorneys admitted in Oregon", "ban on charging fee", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s3_430 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [⟨.duty, "Judicial Department", "establish family court advocate programs", [], [], "", "", "counties under subsection (4)", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [], true⟩,
    ⟨⟨x38, "2/a", some 2⟩, [⟨.purpose, "family court advocate program", "protection of children", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/b", some 3⟩, [⟨.purpose, "family court advocate program", "completion of family plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/c", some 4⟩, [⟨.purpose, "family court advocate program", "linkage between court and community services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/d", some 5⟩, [⟨.purpose, "family court advocate program", "improve family functioning", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/e", some 6⟩, [⟨.purpose, "family court advocate program", "decrease court family caseload", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/f", some 7⟩, [⟨.purpose, "family court advocate program", "integration of family services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/g", some 8⟩, [⟨.purpose, "family court advocate program", "referrals to alternatives to court proceedings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3", some 9⟩, [], true⟩,
    ⟨⟨x38, "3/a", some 10⟩, [⟨.duty, "advocate programs", "coordinate available services for family litigants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3/b", some 11⟩, [⟨.duty, "advocate programs", "assist human services agencies collaborating with court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3/c", some 12⟩, [⟨.duty, "advocate programs", "assist judges in family-focused litigation view", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3/d", some 13⟩, [⟨.duty, "advocate programs", "intervene with non-assisted at-risk families", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3/e", some 14⟩, [⟨.duty, "advocate programs", "research, identify and advocate new programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "4", some 15⟩, [⟨.duty, "Judicial Department", "establish programs in Jackson, Deschutes, designated counties", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s3_432 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "", none⟩, [⟨.duty, "State Court Administrator", "implement judicial education on family courts", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "State Court Administrator", "provide instruction on family court proceedings", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s3_434 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "1", some 0⟩, [⟨.duty, "presiding judge", "adopt service coordination plan", [], [], "no later than January 1, 1999", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2", some 1⟩, [⟨.duty, "presiding judge", "establish local family law advisory committee", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "local family law advisory committee", "prepare coordination plan", [], [], "", "", "", [], ""⟩,
        ⟨.power, "presiding judge", "establish multi-county or single-county advisory committees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3/a", some 3⟩, [], true⟩,
    ⟨⟨x40, "3/a/A", some 4⟩, [⟨.duty, "advisory committee", "address mediation mandates in plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3/a/B", some 5⟩, [⟨.duty, "advisory committee", "address case coordination methods in plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3/a/C", some 6⟩, [⟨.duty, "advisory committee", "address conciliation, mediation, custody evaluation services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3/b", some 7⟩, [], true⟩,
    ⟨⟨x40, "3/b/A", some 8⟩, [⟨.permission, "advisory committee", "include prevention and early intervention services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3/b/B", some 9⟩, [⟨.permission, "advisory committee", "include settlement options in plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3/c", some 10⟩, [⟨.duty, "advisory committee", "include list of qualified mediators", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "judicial district", "maintain qualified mediator list", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "4", some 11⟩, [⟨.duty, "advisory committee", "present plan for county and judge approval", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "advisory committee", "send plan copies to Chief Justice, legislators", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "5", some 12⟩, [⟨.permission, "advisory committee", "assist in plan implementation and revision", [], [], "", "", "", [], ""⟩,
        ⟨.power, "advisory committee", "coordinate access to family law resources", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s3_436 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "1", some 0⟩, [⟨.power, "Chief Justice", "appoint statewide family law advisory committee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2", some 1⟩, [⟨.power, "Chief Justice", "determine terms and organization of committee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "3", some 2⟩, [⟨.right, "committee members", "travel expense reimbursement from Family Law Account", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "committee members", "receive compensation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s3_438 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "", none⟩, [⟨.other, "State Court Administrator", "actions conditioned on adequate Family Law Account", [], ["lack of adequate funds"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1", some 0⟩, [⟨.duty, "State Court Administrator", "hire family court services director and staff", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Court Administrator", "delegate duties to family court services director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2", some 1⟩, [⟨.duty, "State Court Administrator", "administer Family Law Account grant program", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "State Court Administrator", "fund services exceeding 24 months", [], [], "", "24 months", "", [], ""⟩,
        ⟨.duty, "statewide advisory committee", "review applicants and recommend grant programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "3", some 2⟩, [⟨.duty, "State Court Administrator", "compensate per diem expenses of statewide committee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "4/a", some 4⟩, [], true⟩,
    ⟨⟨x42, "4/a/A", some 5⟩, [⟨.duty, "State Court Administrator", "plan annual conference reviewing family legislation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "4/a/B", some 6⟩, [⟨.duty, "State Court Administrator", "plan annual conference providing family training", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "4/a/C", some 7⟩, [⟨.duty, "State Court Administrator", "plan annual conference reviewing successful programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "4/a/D", some 8⟩, [⟨.duty, "State Court Administrator", "plan annual conference fostering service development", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "4/b", some 9⟩, [⟨.power, "State Court Administrator", "pay conference development expenses from account", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Court Administrator", "credit conference fees to Family Law Account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "5", some 10⟩, [⟨.duty, "State Court Administrator", "pay Family Law Legal Services Commission expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "6", some 11⟩, [⟨.duty, "State Court Administrator", "carry out support activities for committees", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s3_440 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "", none⟩, [⟨.establishment, "General Fund", "Family Law Account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "General Fund", "continuously appropriates account moneys to Administrator", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Court Administrator", "accept and deposit contributions into account", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s3_443 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "1/a", some 1⟩, [⟨.power, "presiding judge", "appoint child support referees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x44, "1/b/A", some 3⟩, [⟨.duty, "child support referee", "be qualified in child support and parentage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "1/b/B", some 4⟩, [⟨.effect, "child support referee", "serves at pleasure of presiding judge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "1/c", some 5⟩, [⟨.appropriation, "moneys available", "pay compensation of child support referee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "2", some 6⟩, [⟨.power, "presiding judge", "direct referee hear Title IV-D cases", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "child support referee", "transmit order to court after hearing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "3", some 7⟩, [⟨.effect, "referee order", "effective upon entry; not appealable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "4/a", some 9⟩, [⟨.duty, "circuit court", "hold hearing de novo", ["request or own motion within 10 days"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "4/a/A", some 10⟩, [], false⟩,
    ⟨⟨x44, "4/a/B", some 11⟩, [], false⟩,
    ⟨⟨x44, "4/b", some 12⟩, [⟨.duty, "circuit court", "serve notice of rehearing on record parties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "4/c", some 13⟩, [⟨.duty, "circuit court", "conduct rehearing within 45 days of request", [], [], "no later than 45 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "4/d", some 14⟩, [⟨.power, "circuit court", "admit referee evidence or other evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "5/a", some 16⟩, [], true⟩,
    ⟨⟨x44, "5/a/A", some 17⟩, [⟨.duty, "clerk or court administrator", "enter referee order in register", [], ["rehearing ordered under subsection (4)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "5/a/B", some 18⟩, [⟨.duty, "clerk or court administrator", "note whether order creates judgment lien", [], ["rehearing ordered under subsection (4)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "5/a/C", some 19⟩, [⟨.duty, "clerk or court administrator", "make notations in lien record", ["order creates lien", "u:rehearing ordered under subsection (4)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "5/b", some 20⟩, [⟨.effect, "referee order", "has force and effect of circuit judgment", [], ["rehearing ordered under subsection (4)"], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 9, some 10, some 11, some 12, some 13, some 14, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s3_445 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "1", some 0⟩, [⟨.power, "presiding judge", "establish non-family court facilitation program", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "presiding judge", "jointly plan program with administrator, bar, libraries", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "presiding judge", "supervise operation of facilitation program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "1/a", some 1⟩, [⟨.permission, "facilitation program", "provide educational materials", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "1/b", some 2⟩, [⟨.permission, "facilitation program", "provide court forms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "1/c", some 3⟩, [⟨.permission, "facilitation program", "provide assistance in completing forms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "1/d", some 4⟩, [⟨.permission, "facilitation program", "provide information about court procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "1/e", some 5⟩, [⟨.permission, "facilitation program", "provide referrals to legal and other services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "2/a", some 7⟩, [⟨.duty, "presiding judge", "approve program materials, instructions and lists", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "2/b", some 8⟩, [⟨.duty, "presiding judge and State Court Administrator", "approve program forms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "3", some 9⟩, [⟨.right, "litigants", "receive facilitation program services without charge", [], ["fees authorized under ORS 21.245"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "4", some 10⟩, [⟨.effect, "facilitation program personnel", "not engaged in practice of law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "5", some 11⟩, [⟨.prohibition, "former facilitation personnel", "charge fee for assisted matter", [], ["subsection (6)"], "one year after leaving program", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "6", some 12⟩, [⟨.exemption, "attorneys admitted in Oregon", "ban on charging fee", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s3_450 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "1", some 0⟩, [], true⟩,
    ⟨⟨x46, "1/a", some 1⟩, [⟨.definition, "Individual-provider relationship", "relationship with physician, associate or nurse", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "1/b/A", some 3⟩, [⟨.definition, "Treatment court program", "program meeting specified treatment and adherence requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "1/b/A/i", some 4⟩, [], true⟩,
    ⟨⟨x46, "1/b/A/ii", some 5⟩, [], true⟩,
    ⟨⟨x46, "1/b/A/iii", some 6⟩, [], true⟩,
    ⟨⟨x46, "1/b/B", some 7⟩, [⟨.definition, "Treatment court", "adult drug, veterans, juvenile or similar court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2/a", some 9⟩, [⟨.power, "county governing body or provider", "establish fees for treatment court services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2/b", some 10⟩, [⟨.power, "court", "order participant to pay program fees", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "individual participating", "pay subsection fees to the court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "3", some 11⟩, [⟨.duty, "circuit court", "maintain treatment court records separately", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Chief Justice", "designate case management system for records", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "treatment court program", "maintain records in designated case management system", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "treatment court program", "use case management system for evaluation", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "circuit court treatment court records", "confidential under federal regulations and subsections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "4", some 12⟩, [⟨.permission, "circuit court", "disclose record to treatment court team", ["subject gives written consent"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "5", some 13⟩, [⟨.prohibition, "any person", "introduce record into other legal proceeding", [], ["consent", "good cause"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "5/a", some 14⟩, [], true⟩,
    ⟨⟨x46, "5/b", some 15⟩, [⟨.duty, "court", "weigh public interest against potential injury", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "5/b/A", some 16⟩, [], true⟩,
    ⟨⟨x46, "5/b/B", some 17⟩, [], true⟩,
    ⟨⟨x46, "5/b/C", some 18⟩, [], true⟩,
    ⟨⟨x46, "6", some 19⟩, [], true⟩,
    ⟨⟨x46, "6/a", some 20⟩, [⟨.permission, "specified courts and commissions", "use records to develop treatment statistics", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "6/b", some 21⟩, [⟨.permission, "specified courts and commissions", "release statistics and analyses to public", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "7", some 22⟩, [⟨.prohibition, "specified courts and commissions", "release statistics identifying an individual participant", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 6, some 7, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s3_455 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "1", some 0⟩, [⟨.duty, "Chief Justice", "appoint statewide advisory committee on treatment courts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "2", some 1⟩, [⟨.duty, "Chief Justice", "consider diversity and include listed representatives", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x47, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x47, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x47, "2/d", some 5⟩, [], true⟩,
    ⟨⟨x47, "2/e", some 6⟩, [], true⟩,
    ⟨⟨x47, "2/f", some 7⟩, [], true⟩,
    ⟨⟨x47, "2/g", some 8⟩, [], true⟩,
    ⟨⟨x47, "2/h", some 9⟩, [], true⟩,
    ⟨⟨x47, "2/i", some 10⟩, [], true⟩,
    ⟨⟨x47, "2/j", some 11⟩, [], true⟩,
    ⟨⟨x47, "2/k", some 12⟩, [], true⟩,
    ⟨⟨x47, "2/L", some 13⟩, [], true⟩,
    ⟨⟨x47, "2/m", some 14⟩, [], true⟩,
    ⟨⟨x47, "2/n", some 15⟩, [], true⟩,
    ⟨⟨x47, "2/o", some 16⟩, [], true⟩,
    ⟨⟨x47, "2/p", some 17⟩, [], true⟩,
    ⟨⟨x47, "3", some 18⟩, [⟨.power, "Chief Justice", "determine committee terms and appoint additional members", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "4", some 19⟩, [⟨.procedure, "advisory committee", "meet at call of Chief Justice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "5", some 20⟩, [⟨.duty, "Judicial Department", "staff the advisory committee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "6", some 21⟩, [⟨.prohibition, "committee members", "receive compensation or expense reimbursement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "7", some 22⟩, [⟨.duty, "state government agencies", "assist committee and furnish information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "8", some 23⟩, [⟨.definition, "treatment court", "meaning given in ORS 137.680", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23]⟩

noncomputable def all : List Coverage := [c_s3_012, c_s3_013, c_s3_014, c_s3_016, c_s3_030, c_s3_041, c_s3_050, c_s3_060, c_s3_070, c_s3_075, c_s3_130, c_s3_132, c_s3_134, c_s3_136, c_s3_185, c_s3_220, c_s3_225, c_s3_250, c_s3_255, c_s3_260, c_s3_265, c_s3_270, c_s3_275, c_s3_280, c_s3_300, c_s3_305, c_s3_311, c_s3_315, c_s3_321, c_s3_405, c_s3_408, c_s3_412, c_s3_414, c_s3_417, c_s3_420, c_s3_423, c_s3_425, c_s3_428, c_s3_430, c_s3_432, c_s3_434, c_s3_436, c_s3_438, c_s3_440, c_s3_443, c_s3_445, c_s3_450, c_s3_455]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s3_012, c_s3_013, c_s3_014, c_s3_016, c_s3_030, c_s3_041, c_s3_050, c_s3_060, c_s3_070, c_s3_075, c_s3_130, c_s3_132, c_s3_134, c_s3_136, c_s3_185, c_s3_220, c_s3_225, c_s3_250, c_s3_255, c_s3_260, c_s3_265, c_s3_270, c_s3_275, c_s3_280, c_s3_300, c_s3_305, c_s3_311, c_s3_315, c_s3_321, c_s3_405, c_s3_408, c_s3_412, c_s3_414, c_s3_417, c_s3_420, c_s3_423, c_s3_425, c_s3_428, c_s3_430, c_s3_432, c_s3_434, c_s3_436, c_s3_438, c_s3_440, c_s3_443, c_s3_445, c_s3_450, c_s3_455].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T3.N0
