import UsLaw.Kernel.Norm
import States.OR.Code.T106.S0

namespace States.OR.Rules.Code.T106.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T106.«s106.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T106.«s106.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T106.«s106.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T106.«s106.041»
noncomputable abbrev x4 : Sec := States.OR.Code.T106.«s106.045»
noncomputable abbrev x5 : Sec := States.OR.Code.T106.«s106.050»
noncomputable abbrev x6 : Sec := States.OR.Code.T106.«s106.077»
noncomputable abbrev x7 : Sec := States.OR.Code.T106.«s106.081»
noncomputable abbrev x8 : Sec := States.OR.Code.T106.«s106.100»
noncomputable abbrev x9 : Sec := States.OR.Code.T106.«s106.110»
noncomputable abbrev x10 : Sec := States.OR.Code.T106.«s106.120»
noncomputable abbrev x11 : Sec := States.OR.Code.T106.«s106.130»
noncomputable abbrev x12 : Sec := States.OR.Code.T106.«s106.140»
noncomputable abbrev x13 : Sec := States.OR.Code.T106.«s106.150»
noncomputable abbrev x14 : Sec := States.OR.Code.T106.«s106.160»
noncomputable abbrev x15 : Sec := States.OR.Code.T106.«s106.165»
noncomputable abbrev x16 : Sec := States.OR.Code.T106.«s106.170»
noncomputable abbrev x17 : Sec := States.OR.Code.T106.«s106.190»
noncomputable abbrev x18 : Sec := States.OR.Code.T106.«s106.220»
noncomputable abbrev x19 : Sec := States.OR.Code.T106.«s106.300»
noncomputable abbrev x20 : Sec := States.OR.Code.T106.«s106.305»
noncomputable abbrev x21 : Sec := States.OR.Code.T106.«s106.310»
noncomputable abbrev x22 : Sec := States.OR.Code.T106.«s106.315»
noncomputable abbrev x23 : Sec := States.OR.Code.T106.«s106.320»
noncomputable abbrev x24 : Sec := States.OR.Code.T106.«s106.325»
noncomputable abbrev x25 : Sec := States.OR.Code.T106.«s106.330»
noncomputable abbrev x26 : Sec := States.OR.Code.T106.«s106.335»
noncomputable abbrev x27 : Sec := States.OR.Code.T106.«s106.340»
noncomputable abbrev x28 : Sec := States.OR.Code.T106.«s106.345»
noncomputable abbrev x29 : Sec := States.OR.Code.T106.«s106.990»

noncomputable def c_s106_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.definition, "Marriage", "civil contract entered into by adults", [], [], "", "at least 18 years", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s106_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.effect, "prohibited marriages", "absolutely void if solemnized in state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1", some 0⟩, [⟨.prohibition, "person", "marry with spouse living at the time", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.prohibition, "person", "marry first cousin or nearer of kin", [], ["first cousins by adoption only"], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s106_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.effect, "marriage lacking capacity or consented under duress", "void from time declared by judgment", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s106_041 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "persons wishing to marry", "obtain marriage license from county clerk", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "State Registrar of Center for Health Statistics", "provide standard marriage forms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/a", some 2⟩, [⟨.effect, "standard marriage form", "include applicant's Social Security number", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 3⟩, [⟨.effect, "standard marriage form", "include statistical data regarding applicants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/c", some 4⟩, [⟨.effect, "standard marriage form", "include name and address of affiant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/d", some 5⟩, [⟨.effect, "standard marriage form", "include applicant's name after marriage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 6⟩, [⟨.prohibition, "State Registrar of Center for Health Statistics", "require address for solemnizing religious organization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 7⟩, [⟨.duty, "applicant for marriage license", "file written application with county clerk", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 8⟩, [⟨.effect, "marriage license", "must contain specified non-property notice statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "6", some 9⟩, [⟨.prohibition, "applicant", "intentionally make material false statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7", some 10⟩, [⟨.prohibition, "county clerk", "issue license until compliance with requirements", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s106_045 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "county clerk", "collect fee upon marriage license application", [], [], "", "$25", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.duty, "county clerk", "pay collected moneys to Department", [], [], "", "", "Domestic Violence Fund", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s106_050 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.power, "county clerk", "accept reasonable proof of applicant's age", [], [], "", "", "", [], ""⟩,
        ⟨.power, "county clerk", "require proof of age by non-party affidavit", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s106_077 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "county clerk", "issue marriage license effective three days later", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "marriage license", "valid for 60 days after effective date", [], [], "", "60 days", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.power, "judge or clerk", "sign order waiving three-day waiting period", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x6, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x6, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x6, "2/d", some 5⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s106_081 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.duty, "county clerk", "give fetal alcohol syndrome pamphlet to licensees", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Health Authority", "provide pamphlets to counties under ORS 431A.575", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s106_100 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "county clerk", "maintain records relating to licensed marriages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "county clerk", "add date of marriage ceremony to records", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "file completed application, license and record", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "county clerk", "charge fee for filing marriage records", [], ["provided in ORS 205.320"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.duty, "county clerk", "deliver original completed records to Center", [], [], "upon completing requirements", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 3⟩, [⟨.effect, "record of marriage", "not vital record and is public record", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s106_110 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.prohibition, "county clerk", "issue license contrary to specified statutory provisions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s106_120 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x10, "1/a/A", some 2⟩, [⟨.definition, "judicial officer", "judicial officer under ORS 1.210", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/a/B", some 3⟩, [⟨.definition, "judicial officer", "active judge of federal court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/a/C", some 4⟩, [⟨.definition, "judicial officer", "active US magistrate judge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 5⟩, [⟨.definition, "secular organization", "organization paralleling church in members' lives", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 6⟩, [], true⟩,
    ⟨⟨x10, "2/a", some 7⟩, [⟨.permission, "judicial officer", "solemnize marriages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/b", some 8⟩, [⟨.permission, "county clerk or deputy", "solemnize marriages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/c", some 9⟩, [⟨.permission, "religious congregations or organizations", "solemnize marriages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/d", some 10⟩, [⟨.permission, "authorized clergyperson", "solemnize marriages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/e", some 11⟩, [⟨.permission, "secular organizations", "solemnize marriages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/f", some 12⟩, [⟨.permission, "authorized celebrant or officiant", "solemnize marriages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 13⟩, [⟨.right, "authorized person", "solemnize marriage anywhere in state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4/a", some 15⟩, [⟨.duty, "clerk of court or county clerk", "collect $117 fee and deposit in Account", [], [], "", "$117", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4/b", some 16⟩, [⟨.duty, "county clerk or deputy", "collect $117 fee under ORS 205.320", [], [], "", "$117", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4/c", some 17⟩, [], true⟩,
    ⟨⟨x10, "4/c/A", some 18⟩, [⟨.effect, "solemnization fee", "collected only if during normal working hours", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4/c/B", some 19⟩, [⟨.effect, "solemnization fee", "collected only if in court or clerk office", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4/c/C", some 20⟩, [⟨.effect, "solemnization fee", "collected only if resources used exceed minimal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4/d", some 21⟩, [⟨.power, "Chief Justice or county clerk", "establish written fee waiver procedure", ["exigent circumstances"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5/a", some 23⟩, [], true⟩,
    ⟨⟨x10, "5/a/A", some 24⟩, [⟨.permission, "judicial officer, clerk or deputy", "accept personal payment up to $200 plus costs", ["outside courthouse", "agreed upon"], [], "", "up to $200 plus costs", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5/a/B", some 25⟩, [⟨.permission, "judicial officer, clerk or deputy", "accept personal payment up to $200 plus costs", ["outside normal working hours", "agreed upon"], [], "", "up to $200 plus costs", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5/b", some 26⟩, [⟨.duty, "State Court Administrator", "index personal payment amount annually", [], [], "on or before July 1", "", "", [], ""⟩,
        ⟨.duty, "State Court Administrator", "publish adjusted payment amount on website", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "State Court Administrator", "round adjustment to nearest $1", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "adjusted payment amount", "effective July 1 of adjustment year", [], [], "July 1", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "6", some 27⟩, [⟨.exemption, "judicial officer, clerk or deputy", "personal payment exempt from ORS chapter 244", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "7", some 28⟩, [], true⟩,
    ⟨⟨x10, "7/a", some 29⟩, [⟨.effect, "actual costs for food and lodging", "limited to verified receipts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "7/b", some 30⟩, [⟨.effect, "actual travel costs", "limited to state rate or carrier receipts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "8", some 31⟩, [⟨.duty, "judicial officer, clerk or deputy", "maintain personal payment and cost records", [], [], "for four years", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "9", some 32⟩, [⟨.duty, "parties to marriage", "show judge proof of fee payment", [], [], "before solemnization", "", "", [], ""⟩,
        ⟨.prohibition, "judge", "solemnize marriage without proof of payment", [], ["fee waived under subsection (4)(d)"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32]⟩

noncomputable def c_s106_130 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.effect, "marriage before unauthorized person", "valid if parties believed in good faith", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s106_140 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.prohibition, "any person", "knowingly join others in marriage without authority", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "authorized person", "join persons in marriage contrary to law", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s106_150 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "parties to marriage", "declare marriage assent before authorized person and witnesses", [], [], "", "at least two witnesses", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.effect, "regular marriage before authorized organization", "valid", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "person presiding, officiating or celebrating", "deliver marriage documents to county clerk", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s106_160 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.duty, "county clerk", "give parties commemorative marriage certificate", [], [], "upon issuing marriage license", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s106_165 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.power, "county clerk", "prescribe standard commemorative marriage certificate form", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "commemorative marriage certificate", "must contain required names, dates, signatures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.duty, "county clerk", "include specified disclaimer on certificate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.effect, "commemorative marriage certificate", "size and appearance emphasize event importance", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s106_170 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.duty, "person solemnizing marriage", "complete and deliver marriage documents to clerk", [], [], "within five calendar days", "", "", [], ""⟩,
        ⟨.permission, "person solemnizing marriage", "keep copy of marriage documents", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s106_190 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.effect, "issue of marriages void under ORS 106.020", "legitimate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.effect, "children of marriages within six months of divorce", "legitimate", ["marriage otherwise regular"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s106_220 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [⟨.permission, "party entering marriage", "retain middle name and surname", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [⟨.permission, "party entering marriage", "retain middle name and take spouse surname", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/c", some 3⟩, [⟨.permission, "party entering marriage", "retain or remove middle name and combine surnames", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/d", some 4⟩, [⟨.permission, "party entering marriage", "change middle name to prior surname", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/e", some 5⟩, [⟨.permission, "party entering marriage", "add prior surname to middle and take spouse surname", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 6⟩, [⟨.duty, "each party", "indicate name after marriage on form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 7⟩, [⟨.effect, "name indicated on marriage form", "becomes sole legal name after marriage", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "party indicating other name change", "request court approval pursuant to ORS 33.410", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 8⟩, [⟨.definition, "middle name and surname", "name consisting of one or more names", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s106_300 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.purpose, "ORS 106.300 to 106.340", "cited as Oregon Family Fairness Act", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s106_305 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [], true⟩,
    ⟨⟨x20, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "finds equality and anti-discrimination fundamental", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.purpose, "Legislative Assembly", "finds marriage fundamental and constitutionally limited", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.purpose, "Legislative Assembly", "finds same-sex couples face hardships without legal status", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 3⟩, [⟨.purpose, "Legislative Assembly", "finds state interest in promoting stable families", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5", some 4⟩, [⟨.purpose, "Legislative Assembly", "finds Act extends comparable benefits to same-sex couples", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "6", some 5⟩, [⟨.purpose, "Legislative Assembly", "finds domestic partnership ensures equal treatment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "7", some 6⟩, [⟨.purpose, "Legislative Assembly", "recognizes constitutional limits and jurisdictional limits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "8", some 7⟩, [⟨.purpose, "Legislative Assembly", "finds Act does not require solemnization ceremony", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s106_310 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [], true⟩,
    ⟨⟨x21, "1", some 0⟩, [⟨.definition, "domestic partnership", "civil contract between capable adult residents", [], [], "", "at least 18 years of age", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.definition, "partner", "individual joined in domestic partnership", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s106_315 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], true⟩,
    ⟨⟨x22, "1/a", some 1⟩, [⟨.effect, "domestic partnership", "prohibited and void if party already partnered or married", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/b", some 2⟩, [⟨.effect, "domestic partnership", "prohibited and void if first cousins or nearer", [], ["first cousins by adoption only"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 3⟩, [⟨.effect, "domestic partnership", "void from judgment if lacking capacity or consent", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s106_320 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], true⟩,
    ⟨⟨x23, "1/a", some 1⟩, [⟨.duty, "Oregon Health Authority", "prepare Declaration of Domestic Partnership forms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b", some 2⟩, [⟨.duty, "Oregon Health Authority", "prepare Certificate of Registered Domestic Partnership forms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 3⟩, [⟨.duty, "Oregon Health Authority", "distribute forms to each county clerk", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "authority and each county clerk", "make Declaration forms available to public", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s106_325 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.permission, "two individuals", "file Declaration of Domestic Partnership with clerk", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.duty, "county clerk", "register Declaration and return copy and Certificate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [⟨.prohibition, "individual filing Declaration", "file new Declaration or marry another", [], ["prior partnership dissolved, annulled, or partner died"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "4", some 3⟩, [⟨.effect, "signing Declaration", "consents to Oregon circuit court jurisdiction", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "petitioner", "file proceeding in county where either last resided", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "5", some 4⟩, [], true⟩,
    ⟨⟨x24, "5/a", some 5⟩, [⟨.duty, "each individual", "state age and capability on Declaration", [], [], "", "at least 18 years of age", "", [], ""⟩], true⟩,
    ⟨⟨x24, "5/b", some 6⟩, [⟨.duty, "each individual", "state residency on Declaration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "5/c", some 7⟩, [⟨.duty, "each individual", "provide mailing address on Declaration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "5/d", some 8⟩, [⟨.duty, "each individual", "state consent to circuit court jurisdiction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "5/e", some 9⟩, [⟨.duty, "each individual", "indicate name after domestic partnership", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "5/f", some 10⟩, [⟨.duty, "each individual", "sign form with declaration of truthfulness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "5/g", some 11⟩, [⟨.duty, "each individual", "have signature acknowledged by notary public", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "6", some 12⟩, [⟨.duty, "both partners", "affix signatures to one form", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "person filing false Declaration", "punishable as misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "7", some 13⟩, [⟨.power, "county clerk", "accept reasonable proof of age", [], [], "", "", "", [], ""⟩,
        ⟨.power, "county clerk", "require proof of age by third-party affidavit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "8", some 14⟩, [⟨.prohibition, "county clerk", "register Declaration or return Certificate until compliant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "9", some 15⟩, [⟨.effect, "domestic partnership registry", "public record subject to full disclosure", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s106_330 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.duty, "county clerk", "collect $25 registration fee", [], [], "", "$25", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.duty, "county clerk", "pay moneys to Department of Human Services", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s106_335 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [], true⟩,
    ⟨⟨x26, "1/a", some 1⟩, [⟨.permission, "party entering domestic partnership", "retain middle name and surname", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/b", some 2⟩, [⟨.permission, "party entering domestic partnership", "retain middle name and take partner surname", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/c", some 3⟩, [⟨.permission, "party entering domestic partnership", "retain or remove middle name and combine surnames", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/d", some 4⟩, [⟨.permission, "party entering domestic partnership", "change middle name to prior surname", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/e", some 5⟩, [⟨.permission, "party entering domestic partnership", "add prior surname to middle and take partner surname", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 6⟩, [⟨.duty, "each party", "indicate name after partnership on Declaration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 7⟩, [⟨.effect, "name indicated on Declaration", "becomes sole legal name after partnership", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "party indicating other name change", "request court approval under ORS 33.410", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4", some 8⟩, [⟨.definition, "middle name and surname", "name consisting of one or more names", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s106_340 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.effect, "individual in domestic partnership", "granted equivalent privileges, immunities, rights, benefits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.duty, "individual in domestic partnership", "subject to equivalent legal responsibilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 2⟩, [⟨.effect, "partner in domestic partnership", "granted equivalent rights regarding partner's child", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4", some 3⟩, [⟨.effect, "former or surviving partner", "granted equivalent rights regarding partner's child", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "5", some 4⟩, [⟨.purpose, "Legislative Assembly", "acknowledges lack of federal jurisdiction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "6", some 5⟩, [⟨.exemption, "ORS 106.300 to 106.340", "does not require retirement benefit extension", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "7", some 6⟩, [⟨.exemption, "ORS 106.300 to 106.340", "does not require ERISA benefit extension", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "8", some 7⟩, [⟨.effect, "domestic partners and children", "treated same as married spouses", [], [], "", "", "Oregon tax laws", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s106_345 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [], true⟩,
    ⟨⟨x28, "1", some 0⟩, [⟨.effect, "same-sex married individual", "granted equivalent privileges, immunities, rights, benefits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.duty, "same-sex married individual", "subject to equivalent legal responsibilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 2⟩, [⟨.effect, "married individual", "granted equivalent rights regarding child", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s106_990 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.penalty, "violator of ORS 106.041(6)", "Class C misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.penalty, "violator of ORS 106.110/106.140", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 2⟩, [⟨.penalty, "noncompliant person", "forfeiture of $10 to $50", [], [], "every five days", "$10 to $50", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def all : List Coverage := [c_s106_010, c_s106_020, c_s106_030, c_s106_041, c_s106_045, c_s106_050, c_s106_077, c_s106_081, c_s106_100, c_s106_110, c_s106_120, c_s106_130, c_s106_140, c_s106_150, c_s106_160, c_s106_165, c_s106_170, c_s106_190, c_s106_220, c_s106_300, c_s106_305, c_s106_310, c_s106_315, c_s106_320, c_s106_325, c_s106_330, c_s106_335, c_s106_340, c_s106_345, c_s106_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s106_010, c_s106_020, c_s106_030, c_s106_041, c_s106_045, c_s106_050, c_s106_077, c_s106_081, c_s106_100, c_s106_110, c_s106_120, c_s106_130, c_s106_140, c_s106_150, c_s106_160, c_s106_165, c_s106_170, c_s106_190, c_s106_220, c_s106_300, c_s106_305, c_s106_310, c_s106_315, c_s106_320, c_s106_325, c_s106_330, c_s106_335, c_s106_340, c_s106_345, c_s106_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T106.N0
