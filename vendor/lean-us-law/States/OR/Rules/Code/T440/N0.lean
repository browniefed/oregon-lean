import UsLaw.Kernel.Norm
import States.OR.Code.T440.S0

namespace States.OR.Rules.Code.T440.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T440.«s440.305»
noncomputable abbrev x1 : Sec := States.OR.Code.T440.«s440.310»
noncomputable abbrev x2 : Sec := States.OR.Code.T440.«s440.315»
noncomputable abbrev x3 : Sec := States.OR.Code.T440.«s440.320»
noncomputable abbrev x4 : Sec := States.OR.Code.T440.«s440.325»
noncomputable abbrev x5 : Sec := States.OR.Code.T440.«s440.327»
noncomputable abbrev x6 : Sec := States.OR.Code.T440.«s440.330»
noncomputable abbrev x7 : Sec := States.OR.Code.T440.«s440.335»
noncomputable abbrev x8 : Sec := States.OR.Code.T440.«s440.340»
noncomputable abbrev x9 : Sec := States.OR.Code.T440.«s440.345»
noncomputable abbrev x10 : Sec := States.OR.Code.T440.«s440.347»
noncomputable abbrev x11 : Sec := States.OR.Code.T440.«s440.350»
noncomputable abbrev x12 : Sec := States.OR.Code.T440.«s440.360»
noncomputable abbrev x13 : Sec := States.OR.Code.T440.«s440.365»
noncomputable abbrev x14 : Sec := States.OR.Code.T440.«s440.370»
noncomputable abbrev x15 : Sec := States.OR.Code.T440.«s440.375»
noncomputable abbrev x16 : Sec := States.OR.Code.T440.«s440.380»
noncomputable abbrev x17 : Sec := States.OR.Code.T440.«s440.385»
noncomputable abbrev x18 : Sec := States.OR.Code.T440.«s440.390»
noncomputable abbrev x19 : Sec := States.OR.Code.T440.«s440.395»
noncomputable abbrev x20 : Sec := States.OR.Code.T440.«s440.397»
noncomputable abbrev x21 : Sec := States.OR.Code.T440.«s440.400»
noncomputable abbrev x22 : Sec := States.OR.Code.T440.«s440.403»
noncomputable abbrev x23 : Sec := States.OR.Code.T440.«s440.405»
noncomputable abbrev x24 : Sec := States.OR.Code.T440.«s440.410»
noncomputable abbrev x25 : Sec := States.OR.Code.T440.«s440.505»
noncomputable abbrev x26 : Sec := States.OR.Code.T440.«s440.600»
noncomputable abbrev x27 : Sec := States.OR.Code.T440.«s440.601»
noncomputable abbrev x28 : Sec := States.OR.Code.T440.«s440.602»
noncomputable abbrev x29 : Sec := States.OR.Code.T440.«s440.603»
noncomputable abbrev x30 : Sec := States.OR.Code.T440.«s440.604»

noncomputable def c_s440_305 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.establishment, "state", "creates health district coterminous with 1957 districts", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "district", "determine boundaries giving effect to prior annexations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.effect, "created health districts", "governed by ORS 440.315 to 440.410", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.effect, "existing coterminous health districts", "abolished", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s440_310 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.effect, "created health district", "successor of and replaces abolished coterminous district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.right, "successor health district", "owns all assets of succeeded health district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.effect, "successor health district", "successor party to succeeded district contracts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/c", some 3⟩, [⟨.effect, "successor health district", "successor party to succeeded district court proceedings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/d", some 4⟩, [⟨.duty, "successor health district", "successor obligor for succeeded district indebtedness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 5⟩, [⟨.duty, "successor health district", "levy and collect taxes assessed by succeeded district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 6⟩, [⟨.effect, "succeeded district rules", "remain in effect until changed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 7⟩, [⟨.effect, "succeeded district directors and officers", "become directors and officers of successor district", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s440_315 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.definition, "county board", "county court or board of county commissioners", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.definition, "county clerk", "county clerk of principal county", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.definition, "district board or board", "board of directors of a district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.definition, "health district or district", "district formed pursuant to ORS 440.315 to 440.410", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 4⟩, [⟨.definition, "owner", "record title holder or land sale contract vendee", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s440_320 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x3, "1/a/A", some 2⟩, [⟨.purpose, "health district", "formation for inpatient or outpatient clinical services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/a/B", some 3⟩, [⟨.purpose, "health district", "formation for health outreach, education and research", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/a/C", some 4⟩, [⟨.purpose, "health district", "formation to serve as health care provider resource", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/a/D", some 5⟩, [⟨.purpose, "health district", "formation to promote physical and mental health", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 6⟩, [⟨.effect, "health district territory", "may consist of counties, city, or unincorporated territory", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "state", "divide city in health district formation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/c", some 7⟩, [⟨.permission, "health district", "provide services to persons residing outside boundaries", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "health district", "provide services in another district only with permission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 8⟩, [⟨.permission, "health district", "include port district territory not operating hospital", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s440_325 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.power, "board of directors", "exercise powers of health district", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "director", "be elector of the district", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s440_327 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.effect, "first board of directors", "five directors elected", [], [], "", "5 directors", "", [], ""⟩,
        ⟨.procedure, "first board of directors", "terms commence 30th day after election", [], [], "30th day after election", "", "", [], ""⟩,
        ⟨.procedure, "first board of directors", "top two vote recipients' terms expire next second election", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "first board of directors", "third, fourth, fifth vote recipients' terms expire next election", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "first board directors", "take oath of office, meet, and organize", [], [], "within 10 days after formation order", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.effect, "director term", "four years", [], ["first board under subsection (1)"], "", "4 years", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.duty, "board of directors", "fill board vacancy as provided in ORS 198.320", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s440_330 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.power, "board of directors", "increase number of directors up to 15", [], [], "", "maximum 15", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.prohibition, "board of directors", "fill newly created positions by appointment", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board of directors", "provide for election of additional directors at next election", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.procedure, "elected director", "term begins July 1 following election", [], [], "July 1", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [⟨.procedure, "elected directors", "determine term length by lot", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "director terms", "staggered expirations after first and second regular elections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 4⟩, [⟨.effect, "director term", "expires upon four consecutive regular meeting absences", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "board of directors", "declare position vacant; fill vacancy under ORS 198.320", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6", some 5⟩, [⟨.prohibition, "health district employee", "serve as director of employing district", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s440_335 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "directors of health district", "choose chairperson, secretary, and treasurer at organization", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "chosen officers", "hold office until successors elected and qualified", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.power, "officers", "exercise usual powers and perform usual duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.effect, "majority of directors", "constitute quorum to do business", [], [], "", "", "", [], ""⟩,
        ⟨.power, "any member", "preside at meeting in absence of chairperson", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s440_340 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.duty, "district board", "hold monthly regular meeting and special meetings", [], [], "", "", "within the district", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s440_345 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.effect, "office of director", "designated by number sequentially", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.duty, "secretary of district", "assign and certify position number; file copy", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s440_347 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [⟨.effect, "ORS chapter 255", "governs nomination and election of directors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [⟨.effect, "ORS chapter 255", "governs conduct of district elections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 3⟩, [⟨.right, "electors of district", "exercise initiative and referendum powers regarding district measure", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s440_350 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.power, "board", "call special election of electors at regular meeting", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s440_360 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.power, "health district", "exercise powers necessary to accomplish statutory purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1", some 0⟩, [⟨.power, "health district", "provide physical or mental health related services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.power, "health district", "contract, acquire property, and create business structures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.power, "health district", "participate in and support community health activities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 3⟩, [⟨.power, "health district", "perform acts necessary or appropriate in board's judgment", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s440_365 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.power, "health district", "charge persons using district facilities and services", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s440_370 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.power, "health district", "exercise eminent domain; acquire, sell, condemn property rights", [], [], "", "", "within its boundaries", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s440_375 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.power, "health district", "borrow money and sell general obligation bonds", ["authorized at properly called election"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.power, "health district", "issue general obligation bonds to refinance certain indebtedness", [], [], "", "unpaid debt plus bond costs", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.duty, "health district", "limit outstanding bonds to 2.5% property value", [], [], "", "maximum 2.5% real market value", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 3⟩, [⟨.duty, "health district", "limit outstanding bonds to 10% property value", ["population 300 or over"], [], "", "maximum 10% real market value", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5", some 4⟩, [⟨.power, "district board", "issue bonds in behalf of health district", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s440_380 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "health district", "issue bonds maturing serially within 30 years", [], [], "maximum 30 years", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.power, "district board", "determine interest rate for bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [⟨.duty, "health district", "condition bonds to pay principal and semiannual interest", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s440_385 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.power, "health district", "pledge net income or revenue to secure bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.power, "district board", "adopt pledge resolution without voter approval", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s440_390 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.procedure, "health district", "issue general obligation bonds under ORS chapter 287A", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s440_395 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.power, "health district", "assess, levy and collect taxes up to 0.0025", [], [], "", "maximum 0.0025 market value", "", [], ""⟩,
        ⟨.duty, "health district", "apply tax proceeds to statutory objects and purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.power, "health district", "levy special tax annually to pay bond debt", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "health district", "apply special tax proceeds to bond payments", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "health district", "apply any available funds to bond debt payments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.procedure, "health district", "levy and return taxes to county officer", [], [], "by city taxes deadline", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 3⟩, [⟨.procedure, "county tax collector", "collect district taxes and remit to district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "5", some 4⟩, [⟨.duty, "county officer", "extend district levy in manner of city taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6", some 5⟩, [⟨.effect, "district property", "subject to sale for nonpayment of district taxes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s440_397 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.duty, "health district", "file boundary change with assessor and Revenue Department", [], [], "", "", "for ad valorem taxation", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s440_400 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.duty, "health district", "deposit moneys under ORS 295.001 to 295.108", [], ["subsections (3) and (4)"], "", "", "", [], ""⟩,
        ⟨.procedure, "health district", "withdraw moneys only by board order and checks", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "health district", "keep receipts or vouchers on file", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.procedure, "district officers", "sign checks by treasurer, chairperson, or designated personnel", [], ["subsection (3) checks"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x21, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x21, "3", some 4⟩, [], true⟩,
    ⟨⟨x21, "3/a", some 5⟩, [⟨.power, "district board", "set aside amounts by resolution for hospital operation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/b", some 6⟩, [⟨.power, "district board", "delegate claim approval and check signing authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 7⟩, [⟨.power, "health district", "invest moneys under ORS 294.035 and 294.040", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s440_403 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], true⟩,
    ⟨⟨x22, "1/a", some 1⟩, [⟨.duty, "health district", "prepare proposed annual budget by June 1", [], [], "not later than June 1", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/b", some 2⟩, [⟨.duty, "health district", "publish notice of budget and hearing five to 30 days prior", [], [], "5 to 30 days prior", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/c", some 3⟩, [⟨.duty, "health district", "hold public hearing on proposed budget", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/d", some 4⟩, [⟨.duty, "health district", "adopt final budget by resolution by June 30", [], [], "not later than June 30", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/e", some 5⟩, [⟨.duty, "health district", "file notice under ORS 310.060 by July 15", ["seeking to impose property taxes"], [], "not later than July 15", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 6⟩, [⟨.power, "health district", "adopt supplemental budget by resolution at regular meeting", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "health district", "limit supplemental budget to end of fiscal year", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 7⟩, [], true⟩,
    ⟨⟨x22, "3/a", some 8⟩, [⟨.definition, "budget", "financial plan estimating expenditures and proposed financing means", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/b", some 9⟩, [⟨.definition, "fiscal year", "period from July 1 through June 30", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/c", some 10⟩, [⟨.definition, "publish", "notice or document dissemination in general circulation newspapers", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s440_405 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.duty, "district board", "enter proceedings at large in record book", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.duty, "health district", "preserve records and keep open to public inspection", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s440_410 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.procedure, "auditor", "conduct annual audit of health district", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "health district", "file complete audit report in county clerk's office", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s440_505 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.permission, "port", "construct, maintain and operate hospitals", [], [], "", "", "within boundaries", [], ""⟩,
        ⟨.prohibition, "port", "construct or acquire hospital", ["health district lies within port boundaries"], [], "after June 23, 1967", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.exemption, "taxable property in port and health district", "taxes levied by port for hospital purposes", ["port constructed hospital after August 20, 1957", "health district operates hospital"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s440_600 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.permission, "Crook, Deschutes and Jefferson Counties", "form Central Oregon Health Council", ["each governing body adopts resolution"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [], true⟩,
    ⟨⟨x26, "2/a", some 2⟩, [⟨.duty, "adjacent county governing body", "adopt resolution to include county portion", ["county seeks to join council"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/b", some 3⟩, [⟨.duty, "adjacent county", "have portion in natural referral pattern", ["county seeks to join council"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/c", some 4⟩, [⟨.duty, "OHA and council", "approve county joining council", ["county seeks to join council"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s440_601 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [], true⟩,
    ⟨⟨x27, "1/a", some 1⟩, [⟨.duty, "governing bodies of specified counties", "appoint one member each to council", [], [], "", "1 member each", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/b", some 2⟩, [⟨.effect, "CEO of regional health care system", "member of council", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/c", some 3⟩, [⟨.effect, "CEO of each coordinated care organization", "member of council", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/d", some 4⟩, [⟨.duty, "council", "appoint at least three representative members", [], [], "", "at least 3 members", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/d/A", some 5⟩, [], true⟩,
    ⟨⟨x27, "1/d/B", some 6⟩, [], true⟩,
    ⟨⟨x27, "1/d/C", some 7⟩, [], true⟩,
    ⟨⟨x27, "1/d/D", some 8⟩, [], true⟩,
    ⟨⟨x27, "1/d/E", some 9⟩, [], true⟩,
    ⟨⟨x27, "2", some 10⟩, [⟨.effect, "council members", "term of office is four years", [], [], "", "4 years", "", [], ""⟩,
        ⟨.permission, "council members", "be reappointed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 11⟩, [⟨.effect, "majority of council members", "constitutes quorum for business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4", some 12⟩, [⟨.duty, "council", "elect council member as chairperson", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "5", some 13⟩, [⟨.duty, "appointing authority", "appoint to vacated position immediately", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "6", some 14⟩, [⟨.power, "council", "incorporate as Oregon nonprofit corporation", [], [], "", "", "", [], ""⟩,
        ⟨.power, "council", "adopt rules, contract, receive grants, hold property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "7", some 15⟩, [⟨.power, "council", "convene single community advisory council", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s440_602 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.power, "Central Oregon Health Council", "appoint advisory committee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1", some 0⟩, [], true⟩,
    ⟨⟨x28, "2", some 1⟩, [], true⟩,
    ⟨⟨x28, "3", some 2⟩, [], true⟩,
    ⟨⟨x28, "4", some 3⟩, [], true⟩,
    ⟨⟨x28, "5", some 4⟩, [], true⟩,
    ⟨⟨x28, "6", some 5⟩, [], true⟩,
    ⟨⟨x28, "7", some 6⟩, [], true⟩,
    ⟨⟨x28, "8", some 7⟩, [], true⟩,
    ⟨⟨x28, "9", some 8⟩, [], true⟩,
    ⟨⟨x28, "10", some 9⟩, [], true⟩,
    ⟨⟨x28, "11", some 10⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s440_603 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.definition, "regional health improvement plan", "four-year comprehensive coordinated regional health plan", [], [], "", "4-year plan", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x29, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x29, "2/a", some 4⟩, [⟨.duty, "Central Oregon Health Council", "conduct regional health assessment", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Central Oregon Health Council", "adopt regional health improvement plan", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Central Oregon Health Council", "define scope of assumed activities in plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/b", some 5⟩, [⟨.permission, "Central Oregon Health Council", "assume listed activities and responsibilities in plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/b/A", some 6⟩, [], true⟩,
    ⟨⟨x29, "2/b/B", some 7⟩, [], true⟩,
    ⟨⟨x29, "2/b/C", some 8⟩, [], true⟩,
    ⟨⟨x29, "2/b/D", some 9⟩, [], true⟩,
    ⟨⟨x29, "2/b/E", some 10⟩, [], true⟩,
    ⟨⟨x29, "2/b/F", some 11⟩, [], true⟩,
    ⟨⟨x29, "3", some 12⟩, [⟨.duty, "Central Oregon Health Council", "submit adopted plan to authority for approval", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Health Authority", "approve plan or return for modification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 13⟩, [⟨.purpose, "regional health improvement plan", "serve as guide for specified entities", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s440_604 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.duty, "Oregon Health Authority", "adopt rules for regional health plan", [], [], "by September 1, 2011", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [], true⟩,
    ⟨⟨x30, "2/a", some 2⟩, [⟨.power, "Oregon Health Authority", "adopt rules implementing ORS 440.600 to 440.603", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/b", some 3⟩, [⟨.power, "Oregon Health Authority", "adopt rules consolidating planning and reporting requirements", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def all : List Coverage := [c_s440_305, c_s440_310, c_s440_315, c_s440_320, c_s440_325, c_s440_327, c_s440_330, c_s440_335, c_s440_340, c_s440_345, c_s440_347, c_s440_350, c_s440_360, c_s440_365, c_s440_370, c_s440_375, c_s440_380, c_s440_385, c_s440_390, c_s440_395, c_s440_397, c_s440_400, c_s440_403, c_s440_405, c_s440_410, c_s440_505, c_s440_600, c_s440_601, c_s440_602, c_s440_603, c_s440_604]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s440_305, c_s440_310, c_s440_315, c_s440_320, c_s440_325, c_s440_327, c_s440_330, c_s440_335, c_s440_340, c_s440_345, c_s440_347, c_s440_350, c_s440_360, c_s440_365, c_s440_370, c_s440_375, c_s440_380, c_s440_385, c_s440_390, c_s440_395, c_s440_397, c_s440_400, c_s440_403, c_s440_405, c_s440_410, c_s440_505, c_s440_600, c_s440_601, c_s440_602, c_s440_603, c_s440_604].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T440.N0
