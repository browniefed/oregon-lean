import UsLaw.Kernel.Norm
import States.OR.Code.T371.S0

namespace States.OR.Rules.Code.T371.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T371.«s371.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T371.«s371.055»
noncomputable abbrev x2 : Sec := States.OR.Code.T371.«s371.060»
noncomputable abbrev x3 : Sec := States.OR.Code.T371.«s371.065»
noncomputable abbrev x4 : Sec := States.OR.Code.T371.«s371.067»
noncomputable abbrev x5 : Sec := States.OR.Code.T371.«s371.070»
noncomputable abbrev x6 : Sec := States.OR.Code.T371.«s371.075»
noncomputable abbrev x7 : Sec := States.OR.Code.T371.«s371.097»
noncomputable abbrev x8 : Sec := States.OR.Code.T371.«s371.105»
noncomputable abbrev x9 : Sec := States.OR.Code.T371.«s371.110»
noncomputable abbrev x10 : Sec := States.OR.Code.T371.«s371.305»
noncomputable abbrev x11 : Sec := States.OR.Code.T371.«s371.318»
noncomputable abbrev x12 : Sec := States.OR.Code.T371.«s371.323»
noncomputable abbrev x13 : Sec := States.OR.Code.T371.«s371.330»
noncomputable abbrev x14 : Sec := States.OR.Code.T371.«s371.336»
noncomputable abbrev x15 : Sec := States.OR.Code.T371.«s371.338»
noncomputable abbrev x16 : Sec := States.OR.Code.T371.«s371.342»
noncomputable abbrev x17 : Sec := States.OR.Code.T371.«s371.347»
noncomputable abbrev x18 : Sec := States.OR.Code.T371.«s371.349»
noncomputable abbrev x19 : Sec := States.OR.Code.T371.«s371.351»
noncomputable abbrev x20 : Sec := States.OR.Code.T371.«s371.353»
noncomputable abbrev x21 : Sec := States.OR.Code.T371.«s371.354»
noncomputable abbrev x22 : Sec := States.OR.Code.T371.«s371.356»
noncomputable abbrev x23 : Sec := States.OR.Code.T371.«s371.357»
noncomputable abbrev x24 : Sec := States.OR.Code.T371.«s371.359»
noncomputable abbrev x25 : Sec := States.OR.Code.T371.«s371.360»
noncomputable abbrev x26 : Sec := States.OR.Code.T371.«s371.385»
noncomputable abbrev x27 : Sec := States.OR.Code.T371.«s371.405»
noncomputable abbrev x28 : Sec := States.OR.Code.T371.«s371.410»
noncomputable abbrev x29 : Sec := States.OR.Code.T371.«s371.416»
noncomputable abbrev x30 : Sec := States.OR.Code.T371.«s371.450»
noncomputable abbrev x31 : Sec := States.OR.Code.T371.«s371.455»
noncomputable abbrev x32 : Sec := States.OR.Code.T371.«s371.467»
noncomputable abbrev x33 : Sec := States.OR.Code.T371.«s371.470»
noncomputable abbrev x34 : Sec := States.OR.Code.T371.«s371.475»
noncomputable abbrev x35 : Sec := States.OR.Code.T371.«s371.480»
noncomputable abbrev x36 : Sec := States.OR.Code.T371.«s371.485»
noncomputable abbrev x37 : Sec := States.OR.Code.T371.«s371.495»
noncomputable abbrev x38 : Sec := States.OR.Code.T371.«s371.500»
noncomputable abbrev x39 : Sec := States.OR.Code.T371.«s371.505»
noncomputable abbrev x40 : Sec := States.OR.Code.T371.«s371.510»
noncomputable abbrev x41 : Sec := States.OR.Code.T371.«s371.512»
noncomputable abbrev x42 : Sec := States.OR.Code.T371.«s371.515»
noncomputable abbrev x43 : Sec := States.OR.Code.T371.«s371.520»
noncomputable abbrev x44 : Sec := States.OR.Code.T371.«s371.530»
noncomputable abbrev x45 : Sec := States.OR.Code.T371.«s371.535»
noncomputable abbrev x46 : Sec := States.OR.Code.T371.«s371.605»
noncomputable abbrev x47 : Sec := States.OR.Code.T371.«s371.610»
noncomputable abbrev x48 : Sec := States.OR.Code.T371.«s371.615»
noncomputable abbrev x49 : Sec := States.OR.Code.T371.«s371.620»
noncomputable abbrev x50 : Sec := States.OR.Code.T371.«s371.625»
noncomputable abbrev x51 : Sec := States.OR.Code.T371.«s371.630»
noncomputable abbrev x52 : Sec := States.OR.Code.T371.«s371.635»
noncomputable abbrev x53 : Sec := States.OR.Code.T371.«s371.640»
noncomputable abbrev x54 : Sec := States.OR.Code.T371.«s371.642»
noncomputable abbrev x55 : Sec := States.OR.Code.T371.«s371.645»
noncomputable abbrev x56 : Sec := States.OR.Code.T371.«s371.650»
noncomputable abbrev x57 : Sec := States.OR.Code.T371.«s371.655»
noncomputable abbrev x58 : Sec := States.OR.Code.T371.«s371.660»

noncomputable def c_s371_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.definition, "county court", "includes board of county commissioners", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s371_055 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.power, "county", "form numbered road districts from contiguous territory", [], [], "", "", "contiguous territory within county", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s371_060 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.establishment, "drainage district or city", "constitutes separate road district", [], [], "", "at least 5,000 acres for drainage", "", [], ""⟩,
        ⟨.prohibition, "county court", "divide drainage district or city road district", [], ["electors vote by majority for inclusion"], "", "", "", [], ""⟩,
        ⟨.power, "county court", "include contiguous property in drainage road district", [], [], "", "maximum 50 percent of district area", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s371_065 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.duty, "drainage road district", "construct maintain repair only designated public roads", [], [], "", "", "designated by board of supervisors", [], ""⟩,
        ⟨.power, "board of supervisors", "cooperate with county court on road work", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board of supervisors", "levy tax on benefited district land", [], [], "", "maximum $1 per acre per year", "", [], ""⟩,
        ⟨.procedure, "board of supervisors", "certify tax amount to county assessor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s371_067 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.duty, "city road district", "construct maintain repair only designated public roads", [], [], "", "", "designated by city governing body", [], ""⟩,
        ⟨.power, "city governing body", "cooperate with county court on road work", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s371_070 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.establishment, "qualifying island or part", "constituted separate and distinct road district", [], [], "", "exceeding 12 square miles", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s371_075 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.duty, "county court", "instruct surveyor engineer roadmaster to investigate petition", ["petition by 12 or majority freeholders"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county court", "grant petition and make improvements", ["court determines in favor of improvement"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s371_097 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.power, "road district", "assess levy collect annual ad valorem tax", [], [], "each year", "", "taxable property within road district", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.procedure, "taxpayer", "pay ad valorem taxes in money", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.effect, "ORS 294.305 to 294.565", "apply to road district assessing ad valorem taxes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s371_105 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "county treasurer", "credit and keep road taxes in special fund", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "county treasurer", "transfer or loan special road fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "county court", "supervise expenditure of road taxes within district", [], ["subsection (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.duty, "city governing body", "supervise expenditure of city road district taxes", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county treasurer", "pay over collected fund to city", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s371_110 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "county court", "provide for road tax expenditure in localities", ["boundaries change before expenditure"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.duty, "road district", "file boundary change with assessor and department", [], [], "", "", "ORS 308.225", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s371_305 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.power, "county", "form special road district from unincorporated territory", [], [], "", "", "contiguous unincorporated territory", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s371_318 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "county court", "declare whether commissioners are appointed or elected", ["court approves formation petition"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.power, "county court", "provide by ordinance for changing selection method", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.duty, "county", "pay costs of conducting commissioner elections", ["order or ordinance requires election"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s371_323 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.duty, "electors", "elect district commissioners at formation election", ["proposal specifies elected board"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s371_330 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.duty, "county court", "appoint three commissioners and designate terms", ["proposal specifies appointed board"], [], "", "3 commissioners", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s371_336 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.purpose, "special road district", "improving roads within the district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1", some 0⟩, [⟨.power, "special road district", "make contracts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.power, "special road district", "acquire hold receive and dispose of property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.power, "special road district", "sue and be sued", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 3⟩, [⟨.power, "special road district", "exercise power of eminent domain", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5", some 4⟩, [⟨.power, "special road district", "assess levy collect taxes on taxable property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "6", some 5⟩, [⟨.power, "special road district", "do acts necessary to carry out purposes", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s371_338 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.establishment, "district board of commissioners", "three commissioners appointed by county court", [], [], "", "3 commissioners; 3-year term", "", [], ""⟩,
        ⟨.duty, "commissioner", "be an elector of the district", [], [], "", "", "", [], ""⟩,
        ⟨.power, "county court", "fill board vacancies by appointment for term", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.procedure, "county court", "appoint first commissioners for staggered terms", [], [], "", "terms ending Dec 31 of years 0, 1, 2", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.duty, "commissioner", "take and subscribe official oath", [], [], "before entering duties of office", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s371_342 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.duty, "board of commissioners", "meet and select president, secretary, and treasurer", [], [], "as soon as possible, then each January", "", "", [], ""⟩,
        ⟨.duty, "board of commissioners", "hold one regular monthly meeting", [], [], "", "", "within district", [], ""⟩,
        ⟨.effect, "board meetings and records", "open to public and public inspection", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s371_347 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.effect, "ORS 371.349 and 371.351", "apply in lieu of 371.338 and 371.342", ["district has elected board"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s371_349 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.establishment, "district board of commissioners", "three commissioners elected by district electors", [], [], "", "3 commissioners; 4-year term", "", [], ""⟩,
        ⟨.duty, "commissioner", "be an elector of the district", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "commissioner", "serve until successor elected and qualified", [], [], "", "", "", [], ""⟩,
        ⟨.power, "district board", "fill board vacancies by appointment for term", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.procedure, "electors", "elect one first commissioner for two-year term", [], [], "", "term ending June 30 of second year", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [⟨.effect, "ORS chapter 255", "governs commissioner nomination, election, and district elections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 3⟩, [⟨.duty, "commissioner", "take and subscribe official oath", [], [], "before entering duties of office", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s371_351 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.duty, "board of commissioners", "meet and select president, secretary, and treasurer", [], [], "as soon as possible, then each July", "", "", [], ""⟩,
        ⟨.duty, "board of commissioners", "hold one regular monthly meeting", [], [], "", "", "within district", [], ""⟩,
        ⟨.effect, "board meetings and records", "open to public and public inspection", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s371_353 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.power, "district board", "seek elector approval to create tax zones", ["county 3,000-3,500 sq mi, pop 100,000-200,000"], [], "", "", "", [], ""⟩,
        ⟨.duty, "district board", "base tax zones on qualitative service differences", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s371_354 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.duty, "district board", "publish notice of public hearing for zones", [], [], "once weekly for two successive weeks", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [], true⟩,
    ⟨⟨x21, "2/a", some 2⟩, [⟨.duty, "district board", "set forth resolve to divide district into zones", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/b", some 3⟩, [⟨.duty, "district board", "set forth boundaries of proposed zones", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/c", some 4⟩, [⟨.duty, "district board", "set forth estimated percentage of taxes collected", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/d", some 5⟩, [⟨.duty, "district board", "set forth date, hour, and place of hearing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/e", some 6⟩, [⟨.duty, "district board", "state interested persons may attend and be heard", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s371_356 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.duty, "district board", "conduct public hearing on proposed tax zones", [], [], "following notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.power, "district board", "submit measure establishing zones to electors", ["board decides to proceed after hearing"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [⟨.effect, "measure", "approved if majority of voting electors approve", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 3⟩, [⟨.prohibition, "district board", "modify zone operating tax rate for three years", [], [], "three tax years following establishment", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5", some 4⟩, [⟨.prohibition, "district board", "change zone boundaries without notice and election", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s371_357 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.duty, "district board", "determine ad valorem property tax for zones", [], [], "when adopting fiscal year budget", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.prohibition, "district board", "exceed lesser of statutory or permanent limit", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s371_359 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.duty, "district", "file boundary change with assessor and department", [], [], "", "", "ORS 308.225", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s371_360 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.duty, "district board", "deposit tax proceeds in designated bank", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "district board", "pay out moneys by signed checks or drafts", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "district board", "secure deposits exceeding FDIC insurance with US bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.other, "county treasurer", "pay road district special funds to board", [], [], "on August 9, 1961", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s371_385 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.effect, "prior formation petition tax limitation", "not effective to limit taxing authority", [], [], "after August 22, 1969", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s371_405 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [], true⟩,
    ⟨⟨x27, "1", some 0⟩, [⟨.definition, "county court", "includes board of county commissioners", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.definition, "district", "road assessment district organized under ORS 371.405-371.535", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s371_410 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.power, "electors", "form road assessment district", [], [], "", "pop 19,000-25,000; >20,000 acres or >=$1M", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.effect, "road assessment district", "continues in existence notwithstanding county population growth", ["county population exceeds 25,000"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s371_416 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [], true⟩,
    ⟨⟨x29, "1/a", some 1⟩, [⟨.effect, "ORS chapter 255", "governs director nomination and election", [], ["ORS 371.455"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/b", some 2⟩, [⟨.effect, "ORS chapter 255", "governs conduct of district elections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 3⟩, [⟨.power, "district electors", "exercise initiative and referendum on district measures", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s371_450 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.effect, "director term", "four years", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.procedure, "first board directors", "determine length of term by lot", [], [], "", "one expires June 30; two next election", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 2⟩, [⟨.duty, "directors", "take and file official oath", [], [], "within 10 days of election certificate", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4", some 3⟩, [⟨.duty, "director", "be district elector and 30-day resident", [], [], "", "resident more than 30 days", "", [], ""⟩], true⟩,
    ⟨⟨x30, "5", some 4⟩, [⟨.duty, "board of directors", "fill vacancy on board by appointment", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s371_455 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.exemption, "district", "need not hold regular director election", ["candidates equal positions to be filled"], [], "", "", "", [], ""⟩,
        ⟨.duty, "board of directors", "declare candidates elected", ["candidates equal positions"], [], "within 10 days after filing deadline", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s371_467 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.power, "board of directors", "call special elections by resolution", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s371_470 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [⟨.duty, "board of directors", "meet and choose president and secretary", [], [], "first 10 days of July annually", "", "", [], ""⟩,
        ⟨.effect, "secretary", "holds office during pleasure of board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [⟨.duty, "board of directors", "keep record of proceedings open to inspection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 2⟩, [⟨.appropriation, "board of directors", "fix secretary compensation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4", some 3⟩, [⟨.duty, "board of directors", "hold regular monthly meeting and special meetings", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "board of directors", "give 24 hours written notice of special meeting", [], [], "at least 24 hours prior", "", "", [], ""⟩,
        ⟨.prohibition, "board of directors", "transact unannounced business at special meetings", [], ["agreement of all directors in minutes"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s371_475 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [], true⟩,
    ⟨⟨x34, "1", some 0⟩, [⟨.power, "board of directors", "supervise, order and control district road work", [], ["state highways or exclusive ODOT highways"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [⟨.power, "board of directors", "levy and collect assessments", [], [], "", "", "ORS 371.500 and 371.505", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 2⟩, [⟨.power, "board of directors", "have surveys, estimates and plans made", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "4", some 3⟩, [⟨.power, "board of directors", "request county engineer services from county court", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board of directors", "employ qualified registered engineer", ["county court fails to provide engineer", "two years experience"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "5", some 4⟩, [⟨.power, "board of directors", "designate roads; request right of way and construction", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county court", "acquire right of way and construct road", ["directors certify funds available"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "6", some 5⟩, [⟨.power, "board of directors", "contract under ORS 366.572 (1) or 366.576", ["county court approves"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "7", some 6⟩, [⟨.power, "board of directors", "disburse district funds by signed order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "8", some 7⟩, [⟨.power, "board of directors", "sue or be sued in district's name", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "9", some 8⟩, [⟨.power, "board of directors", "exercise authority to carry out district powers", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s371_480 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [⟨.power, "board of directors", "contract with city for street work", ["streets part of general road system"], [], "", "", "", [], ""⟩,
        ⟨.duty, "board of directors", "contract upon mutually agreeable terms", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s371_485 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.power, "road assessment district", "exercise authority over district roads and highways", [], ["state highways", "city ways not under 371.480"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s371_495 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [⟨.purpose, "Legislature", "districts are special assessment districts benefiting properties", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s371_500 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [⟨.duty, "board of directors", "compute total money raised through assessments", [], [], "each fiscal year for ensuing year", "", "", [], ""⟩,
        ⟨.effect, "assessment amount", "constitutes assessment apportioned to taxable property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [⟨.prohibition, "board of directors", "exceed one-fourth of one percent value", [], ["majority vote at district election"], "", "0.0025 of real market value", "", [], ""⟩,
        ⟨.prohibition, "board of directors", "levy over additional one-fourth of percent", [], [], "in any one year", "0.0025 of real market value", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3", some 2⟩, [⟨.effect, "tax levy", "shall not interfere with county road tax", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s371_505 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [⟨.duty, "board secretary", "certify assessment resolution copy to county assessor", [], [], "after apportionment", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [⟨.duty, "county assessor", "extend assessment against all taxable district property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "3", some 2⟩, [⟨.procedure, "tax collector", "collect and account for district assessments separately", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "4", some 3⟩, [⟨.establishment, "county treasurer", "Road Assessment Fund", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "district", "draw warrants against and pay from fund", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county treasurer", "deliver fund moneys to secretary on demand", ["secretary furnishes bond under ORS 198.220"], [], "", "", "", [], ""⟩,
        ⟨.duty, "board secretary", "disburse funds on order of directors", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s371_510 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "", none⟩, [⟨.duty, "county assessor", "furnish certificate of total assessed valuation", ["board of directors requests"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s371_512 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "", none⟩, [⟨.procedure, "district", "file boundary change with assessor and department", [], [], "", "", "ORS 308.225", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s371_515 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "", none⟩, [⟨.duty, "district", "pay county for engineer expenses and work", [], [], "", "", "", [], ""⟩,
        ⟨.power, "county court", "extend special assessment against taxable district property", ["district defaults after written demand"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "county court", "assess and collect special assessment via tax roll", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "county treasurer", "credit special assessment proceeds to special fund", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s371_520 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "1", some 0⟩, [⟨.effect, "road assessment district area", "excluded from existing and future road districts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2", some 1⟩, [⟨.effect, "unexpended special road district levies", "credited to road assessment district", [], ["city assessments paid to city"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "3", some 2⟩, [⟨.effect, "inclusion of city", "does not prevent city tax levies", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s371_530 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "", none⟩, [⟨.prohibition, "county court", "approve exclusion of land from district", [], ["remaining area 20,000+ acres and $1M+ value"], "", "20,000 acres; $1,000,000", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s371_535 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "", none⟩, [⟨.duty, "county court", "hold dissolved district funds for local roads", ["district is dissolved"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s371_605 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "", none⟩, [], true⟩,
    ⟨⟨x46, "1", some 0⟩, [⟨.definition, "Owner", "vendee under recorded contract or title holder", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2", some 1⟩, [⟨.definition, "Engineer", "engineer selected by county governing body", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "3", some 2⟩, [], true⟩,
    ⟨⟨x46, "3/a", some 3⟩, [⟨.definition, "Improvement", "surfacing, opening, laying out, altering or constructing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "3/b", some 4⟩, [⟨.definition, "Improvement", "construction or reconstruction of sidewalks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "3/c", some 5⟩, [⟨.definition, "Improvement", "installation of ornamental street lights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "3/d", some 6⟩, [⟨.definition, "Improvement", "reconstruction or repair of listed road improvements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "3/e", some 7⟩, [⟨.definition, "Improvement", "off-road motor vehicle parking facility work", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "3/f", some 8⟩, [⟨.definition, "Improvement", "installing, repairing lateral sewers, mains, or disposal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "4", some 9⟩, [⟨.definition, "Road, county road and public road", "meanings given in ORS 368.001", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s371_610 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "1", some 0⟩, [⟨.exemption, "state highway", "ORS 371.605 to 371.660 do not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "2", some 1⟩, [⟨.power, "county governing body", "designate improved public road as county road", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "3", some 2⟩, [⟨.power, "county", "supersede ORS 371.605 to 371.660 by ordinance", [], ["otherwise provided in this section"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s371_615 : Coverage :=
  ⟨x48, [
    ⟨⟨x48, "", none⟩, [⟨.permission, "county governing body", "initiate improvement proceedings by resolution", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "landowners", "initiate improvement proceedings by petition", ["signed by 60% owners and land"], [], "", "", "", [], ""⟩,
        ⟨.duty, "resolution or petition", "indicate location and describe nature of improvement", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s371_620 : Coverage :=
  ⟨x49, [
    ⟨⟨x49, "", none⟩, [⟨.effect, "cotenancy parcel", "considered as having one owner", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "cotenancy owner", "deemed to sign petition or objection", ["every cotenant has signed"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s371_625 : Coverage :=
  ⟨x50, [
    ⟨⟨x50, "", none⟩, [⟨.duty, "county court", "refer resolution or petition to engineer", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "engineer", "investigate, estimate cost, and report to court", ["improvement is feasible"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "1", some 0⟩, [⟨.duty, "engineer", "recommend method of fair assessment apportionment", ["paid by special assessments"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "2", some 1⟩, [⟨.duty, "engineer", "include description, assessed value, and owner names", ["paid by special assessments"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "3", some 2⟩, [⟨.duty, "engineer", "separately state estimated cost for sewer/mains", ["improvement includes lateral sewers or mains"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s371_630 : Coverage :=
  ⟨x51, [
    ⟨⟨x51, "1", some 0⟩, [⟨.duty, "county court", "mail notice of favorable report to owners", ["engineer makes favorable report"], [], "", "", "", [], ""⟩,
        ⟨.duty, "notice", "require written objection within 20 days", [], [], "within 20 days after mailing", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "2", some 1⟩, [⟨.duty, "county court", "declare proposed improvement abandoned by order", ["signed objections exceed 50% owners/assessment"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "any person", "file petition or adopt resolution for improvement", ["abandonment order issued"], [], "within one year after order", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s371_635 : Coverage :=
  ⟨x52, [
    ⟨⟨x52, "1", some 0⟩, [⟨.power, "county court", "order improvement made by contract or force", ["requisite objections not received"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "county court", "award contract as for county road improvements", ["improvement made by contract"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "2", some 1⟩, [⟨.duty, "county court", "record order for improvement with county clerk", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "recorded order", "is notice land is subject to lien", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "indorse filing date, record and index order", [], [], "", "", "County Clerk Lien Record", [], ""⟩], true⟩,
    ⟨⟨x52, "3", some 2⟩, [⟨.power, "county court", "vacate improvement order by new order", ["improvement not commenced within two years"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county court", "record vacating order with county clerk", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "land", "free of lien and former order effect", ["vacating order recorded"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "indorse filing date, record and index order", [], [], "", "", "County Clerk Lien Record", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s371_640 : Coverage :=
  ⟨x53, [
    ⟨⟨x53, "1", some 0⟩, [⟨.duty, "engineer", "compile total cost of improvement", [], [], "after inspection and court acceptance", "", "", [], ""⟩,
        ⟨.permission, "engineer", "add engineering and administration costs", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "engineer", "separately compile cost of sewer/main facilities", ["improvement includes sewers or street mains"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "2", some 1⟩, [⟨.procedure, "county", "pay road improvement costs from road funds", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "county", "pay sewer/main costs from available sewer funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "3", some 2⟩, [⟨.effect, "expended funds", "reimbursed from special assessment proceeds", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "county", "assess operating railroad right of way", [], ["consent of owner"], "", "", "", [], ""⟩,
        ⟨.duty, "county", "assess landowner portion corresponding to relative benefit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "4", some 3⟩, [⟨.permission, "county", "bear all intersection improvement costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "5", some 4⟩, [⟨.duty, "county", "reconstruct existing driveway to property line", [], ["notified to contrary before bid acceptance"], "", "", "", [], ""⟩,
        ⟨.permission, "county", "construct additional driveways or road connections", ["written request filed before bid acceptance"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "county", "charge driveway cost to abutting owner's assessment", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s371_642 : Coverage :=
  ⟨x54, [
    ⟨⟨x54, "", none⟩, [⟨.duty, "county", "assess sidewalk construction costs to abutting owners", [], [], "", "", "front footage or otherwise", [], ""⟩,
        ⟨.duty, "county", "assess other improvement costs to benefited owners", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s371_645 : Coverage :=
  ⟨x55, [
    ⟨⟨x55, "1", some 0⟩, [⟨.duty, "engineer", "ascertain assessment per parcel and report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "2", some 1⟩, [⟨.duty, "county court", "set hearing time and place by order", [], [], "not less than 10 days post-filing", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "3", some 2⟩, [⟨.duty, "county court", "mail hearing notice and assessment to owner", [], [], "not less than five days pre-hearing", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "4", some 3⟩, [⟨.duty, "county court", "determine assessment against each parcel by order", [], [], "after hearing objections", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s371_650 : Coverage :=
  ⟨x56, [
    ⟨⟨x56, "1", some 0⟩, [⟨.duty, "county court", "certify assessment list and record order", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "indorse date, record and index order", [], [], "", "", "County Clerk Lien Record", [], ""⟩], true⟩,
    ⟨⟨x56, "2", some 1⟩, [⟨.effect, "assessments and interest", "constitute lien on assessed land", [], [], "from filing date of improvement order", "", "", [], ""⟩,
        ⟨.effect, "each parcel", "deemed benefited to full assessment amount", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "transfer, division, or name error", "does not void assessment or divest lien", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "assessment lien", "has priority over all except tax liens", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "3", some 2⟩, [⟨.duty, "county court", "record satisfaction of lien", ["payment of assessment in full"], [], "", "", "", [], ""⟩,
        ⟨.effect, "parcel of land", "discharged from lien upon recorded satisfaction", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s371_655 : Coverage :=
  ⟨x57, [
    ⟨⟨x57, "1", some 0⟩, [⟨.duty, "property owner", "pay assessment amount at designated county office", [], ["subsection (2)"], "30 days after assessment certified", "", "", [], ""⟩,
        ⟨.effect, "unpaid assessment", "delinquent and bears interest established by county", [], ["subsection (2)"], "after 30 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "2", some 1⟩, [⟨.right, "property owner", "apply for installment payments", [], [], "", "", "ORS 223.210", [], ""⟩], true⟩,
    ⟨⟨x57, "3", some 2⟩, [⟨.effect, "Bancroft Bonding Act", "applies to county assessments and bond issuances", [], [], "", "", "in so far as practicable", [], ""⟩], true⟩,
    ⟨⟨x57, "4", some 3⟩, [⟨.duty, "corresponding county officials", "perform functions required by bonding statutes", [], ["otherwise designated by charter"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s371_660 : Coverage :=
  ⟨x58, [
    ⟨⟨x58, "1", some 0⟩, [⟨.duty, "county court", "prepare delinquent list of unpaid assessments", [], [], "one year from delinquency date", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "2", some 1⟩, [⟨.duty, "county court", "transmit delinquent list to county clerk", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "issue writ of execution to county court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "3", some 2⟩, [⟨.duty, "county court", "collect unpaid assessments by execution sale", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "county court", "sell parcel for less than assessment/interest/costs", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def all : List Coverage := [c_s371_005, c_s371_055, c_s371_060, c_s371_065, c_s371_067, c_s371_070, c_s371_075, c_s371_097, c_s371_105, c_s371_110, c_s371_305, c_s371_318, c_s371_323, c_s371_330, c_s371_336, c_s371_338, c_s371_342, c_s371_347, c_s371_349, c_s371_351, c_s371_353, c_s371_354, c_s371_356, c_s371_357, c_s371_359, c_s371_360, c_s371_385, c_s371_405, c_s371_410, c_s371_416, c_s371_450, c_s371_455, c_s371_467, c_s371_470, c_s371_475, c_s371_480, c_s371_485, c_s371_495, c_s371_500, c_s371_505, c_s371_510, c_s371_512, c_s371_515, c_s371_520, c_s371_530, c_s371_535, c_s371_605, c_s371_610, c_s371_615, c_s371_620, c_s371_625, c_s371_630, c_s371_635, c_s371_640, c_s371_642, c_s371_645, c_s371_650, c_s371_655, c_s371_660]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s371_005, c_s371_055, c_s371_060, c_s371_065, c_s371_067, c_s371_070, c_s371_075, c_s371_097, c_s371_105, c_s371_110, c_s371_305, c_s371_318, c_s371_323, c_s371_330, c_s371_336, c_s371_338, c_s371_342, c_s371_347, c_s371_349, c_s371_351, c_s371_353, c_s371_354, c_s371_356, c_s371_357, c_s371_359, c_s371_360, c_s371_385, c_s371_405, c_s371_410, c_s371_416, c_s371_450, c_s371_455, c_s371_467, c_s371_470, c_s371_475, c_s371_480, c_s371_485, c_s371_495, c_s371_500, c_s371_505, c_s371_510, c_s371_512, c_s371_515, c_s371_520, c_s371_530, c_s371_535, c_s371_605, c_s371_610, c_s371_615, c_s371_620, c_s371_625, c_s371_630, c_s371_635, c_s371_640, c_s371_642, c_s371_645, c_s371_650, c_s371_655, c_s371_660].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T371.N0
