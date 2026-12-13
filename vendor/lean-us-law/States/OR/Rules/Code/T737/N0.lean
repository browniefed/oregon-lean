import UsLaw.Kernel.Norm
import States.OR.Code.T737.S0

namespace States.OR.Rules.Code.T737.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T737.«s737.007»
noncomputable abbrev x1 : Sec := States.OR.Code.T737.«s737.012»
noncomputable abbrev x2 : Sec := States.OR.Code.T737.«s737.017»
noncomputable abbrev x3 : Sec := States.OR.Code.T737.«s737.025»
noncomputable abbrev x4 : Sec := States.OR.Code.T737.«s737.035»
noncomputable abbrev x5 : Sec := States.OR.Code.T737.«s737.045»
noncomputable abbrev x6 : Sec := States.OR.Code.T737.«s737.205»
noncomputable abbrev x7 : Sec := States.OR.Code.T737.«s737.207»
noncomputable abbrev x8 : Sec := States.OR.Code.T737.«s737.209»
noncomputable abbrev x9 : Sec := States.OR.Code.T737.«s737.215»
noncomputable abbrev x10 : Sec := States.OR.Code.T737.«s737.225»
noncomputable abbrev x11 : Sec := States.OR.Code.T737.«s737.230»
noncomputable abbrev x12 : Sec := States.OR.Code.T737.«s737.235»
noncomputable abbrev x13 : Sec := States.OR.Code.T737.«s737.245»
noncomputable abbrev x14 : Sec := States.OR.Code.T737.«s737.255»
noncomputable abbrev x15 : Sec := States.OR.Code.T737.«s737.265»
noncomputable abbrev x16 : Sec := States.OR.Code.T737.«s737.270»
noncomputable abbrev x17 : Sec := States.OR.Code.T737.«s737.275»
noncomputable abbrev x18 : Sec := States.OR.Code.T737.«s737.310»
noncomputable abbrev x19 : Sec := States.OR.Code.T737.«s737.312»
noncomputable abbrev x20 : Sec := States.OR.Code.T737.«s737.316»
noncomputable abbrev x21 : Sec := States.OR.Code.T737.«s737.318»
noncomputable abbrev x22 : Sec := States.OR.Code.T737.«s737.320»
noncomputable abbrev x23 : Sec := States.OR.Code.T737.«s737.322»
noncomputable abbrev x24 : Sec := States.OR.Code.T737.«s737.325»
noncomputable abbrev x25 : Sec := States.OR.Code.T737.«s737.330»
noncomputable abbrev x26 : Sec := States.OR.Code.T737.«s737.336»
noncomputable abbrev x27 : Sec := States.OR.Code.T737.«s737.340»
noncomputable abbrev x28 : Sec := States.OR.Code.T737.«s737.342»
noncomputable abbrev x29 : Sec := States.OR.Code.T737.«s737.350»
noncomputable abbrev x30 : Sec := States.OR.Code.T737.«s737.355»
noncomputable abbrev x31 : Sec := States.OR.Code.T737.«s737.360»
noncomputable abbrev x32 : Sec := States.OR.Code.T737.«s737.365»
noncomputable abbrev x33 : Sec := States.OR.Code.T737.«s737.390»
noncomputable abbrev x34 : Sec := States.OR.Code.T737.«s737.505»
noncomputable abbrev x35 : Sec := States.OR.Code.T737.«s737.510»
noncomputable abbrev x36 : Sec := States.OR.Code.T737.«s737.515»
noncomputable abbrev x37 : Sec := States.OR.Code.T737.«s737.526»
noncomputable abbrev x38 : Sec := States.OR.Code.T737.«s737.535»
noncomputable abbrev x39 : Sec := States.OR.Code.T737.«s737.545»
noncomputable abbrev x40 : Sec := States.OR.Code.T737.«s737.560»
noncomputable abbrev x41 : Sec := States.OR.Code.T737.«s737.600»
noncomputable abbrev x42 : Sec := States.OR.Code.T737.«s737.602»
noncomputable abbrev x43 : Sec := States.OR.Code.T737.«s737.604»

noncomputable def c_s737_007 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.definition, "rating organization", "non-insurer person with purpose of making rates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.definition, "rating organization", "insurers acting in concert to make rates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 3⟩, [⟨.exemption, "insurers operating under specific authorizations", "excluded from rating organization definition", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s737_012 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.definition, "advisory organization", "insurer group assisting in ratemaking without filing", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s737_017 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], true⟩,
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.definition, "member", "insurer participating in rating or advisory organization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.definition, "member", "workers' compensation insurer affiliated by agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 3⟩, [], true⟩,
    ⟨⟨x2, "2/a", some 4⟩, [⟨.definition, "subscriber", "nonmember insurer furnished rates by rating organization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/b", some 5⟩, [⟨.definition, "subscriber", "nonmember insurer furnished advisory services", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s737_025 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.purpose, "chapter", "regulate insurance rates and authorize insurer cooperation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.purpose, "chapter", "permit and encourage competition on sound basis", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s737_035 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.effect, "chapter", "applies to insurance on risks in Oregon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1", some 0⟩, [⟨.exemption, "reinsurance", "exempt from chapter", [], ["joint reinsurance under ORS 737.390"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.exemption, "aircraft insurance", "exempt from chapter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.exemption, "wet marine and transportation insurance", "exempt from chapter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 3⟩, [⟨.exemption, "life insurance", "exempt from chapter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 4⟩, [⟨.exemption, "health insurance", "exempt from chapter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6", some 5⟩, [⟨.exemption, "surplus lines insurance", "exempt from chapter", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s737_045 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.power, "Director of DCBS", "order insurer or organization to desist noncompliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "filing or using entity", "pay just and legitimate hearing costs", ["director holds hearing on subsection (1) order"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.power, "Director of DCBS", "prohibit further use of rate or plan", ["rate violates chapter after hearing"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.power, "Director of DCBS", "order compliance within reasonable time", ["non-rate violation found after hearing"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 4⟩, [⟨.power, "Director of DCBS", "suspend or revoke certificate or license", ["willful violation found after hearing"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6", some 5⟩, [⟨.power, "Director of DCBS", "suspend or revoke license of rating organization", ["willful fraudulent or dishonest practices found"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s737_205 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "every insurer", "file rates, plans and systems with director", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "filing", "effective immediately on date specified", [], ["earlier than receipt", "ORS 737.207, 737.209, 737.320(2)"], "", "", "", [], ""⟩,
        ⟨.exemption, "customary unrated inland marine risks", "exempt from subsection filing duty", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.power, "insurer", "satisfy filing duty through licensed rating organization", [], [], "", "", "", [], ""⟩,
        ⟨.power, "insurer", "adopt rating organization filings in part", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "workers' compensation filings", "subsection applies only to complete usable filings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.right, "public", "inspect filing immediately upon submission", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s737_207 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.definition, "market", "line, subline or classification of liability insurance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.duty, "insurer or rating organization", "submit specified market rates for prior review", ["average annual rate change exceeds 15%"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Director of DCBS", "consider factors in specifying market", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x7, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x7, "2/c", some 4⟩, [], false⟩,
    ⟨⟨x7, "2/d", some 5⟩, [], false⟩,
    ⟨⟨x7, "2/e", some 6⟩, [], false⟩,
    ⟨⟨x7, "3", some 7⟩, [⟨.effect, "effective date", "date specified not earlier than 30th day", [], ["ORS 737.209", "director authorizes earlier date"], "30 days after receipt", "", "", [], ""⟩,
        ⟨.power, "Director of DCBS", "extend waiting period to 60 days", [], [], "written notice within 30-day period", "", "", [], ""⟩,
        ⟨.effect, "filing not acted upon", "deemed approved", [], [], "upon expiration of waiting period", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 8⟩, [⟨.duty, "insurer or rating organization", "submit supporting actuarial data with filing", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s737_209 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.power, "Director of DCBS", "hold hearing on ORS 737.207 filing", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Director of DCBS", "give 10 days' written notice of hearing", [], [], "not less than 10 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "administrative law judge", "conduct hearing and report to director", [], [], "within 30 days of hearing close", "", "", [], ""⟩,
        ⟨.duty, "proponent of rate filing", "bear burden of proof and pay costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.duty, "Director of DCBS", "issue order approving or disapproving filing", [], [], "within 10 days of receiving report", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 3⟩, [⟨.right, "party", "seek review under ORS 183.480 to 183.540", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "approved filing", "effective 10 days after order during review", [], [], "10 days after order", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s737_215 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.power, "Director of DCBS", "hold hearing on noncompliance", ["willful noncompliance or uncorrected after notice"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director of DCBS", "mail written notice 10 days before hearing", [], [], "not less than 10 days before", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s737_225 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "insurer, rating or advisory organization", "maintain reasonable records of experience and data", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "workers' compensation insurer", "maintain records of investment income, profit, reserves", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.effect, "records in licensed rating organization", "satisfies record maintenance requirement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.duty, "insurer, rating or advisory organization", "make records available for examination by director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 3⟩, [⟨.duty, "each insurer", "maintain statistics under compatible statistical plans", [], [], "", "", "", [], ""⟩,
        ⟨.power, "each insurer", "report statistics through recognized agency or organization", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "workers' compensation insurer", "report statistics to member rating organization", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Director of DCBS", "prescribe workers' compensation statistical plan by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5/a", some 5⟩, [⟨.duty, "Director of DCBS", "designate one rating organization as statistical agency", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Director of DCBS", "adopt rules ensuring competitive designation process", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5/b", some 6⟩, [⟨.duty, "designated statistical agency", "gather, compile and make statistics available", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5/c", some 7⟩, [⟨.effect, "sole licensed rating organization", "is designated statistical agent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "6", some 8⟩, [⟨.effect, "ownership of submitted data", "vests in submitting member insurer", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "financial and statistical data", "confidential and protected from disclosure", [], ["access by director for regulatory duties"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s737_230 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.duty, "insurer, rating or advisory organization", "collect and maintain statistically significant data", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s737_235 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.power, "Director of DCBS", "examine insurer's rates and rating systems", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.power, "Director of DCBS", "examine insurer personnel under oath at anytime", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "insurer personnel", "exhibit all records, documents, data and information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.duty, "examined organization or insurer", "pay reasonable costs of examination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 3⟩, [⟨.appropriation, "Director of DCBS", "deposit reimbursable expenses in ORS 705.145 fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "moneys deposited in fund", "continuously appropriated for conducting examinations", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s737_245 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.penalty, "colluding insurer", "treble damages and attorney fees", ["conspires to fix rates without sanction"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s737_255 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.permission, "two or more insurers", "act in concert regarding rates and forms", [], ["noncompliance with chapter provisions"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s737_265 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.permission, "members and subscribers", "use rates, rating systems, rules and forms", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "members and subscribers", "agree with each other to adhere thereto", [], ["ORS 737.275, 737.312, 737.365, 737.390, 737.526, (2)"], "", "", "", [], ""⟩,
        ⟨.effect, "common use of rates or forms", "insufficient alone to prove agreement to adhere", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.duty, "workers' compensation insurer", "adhere to approved member rating organization forms", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s737_270 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.effect, "client insurance premium", "based on client's own experience rating", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.duty, "workers' compensation insurer", "maintain and report separate client statistical experience", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [⟨.right, "workers' compensation insurer", "charge worker leasing company reasonable fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 3⟩, [⟨.effect, "worker leasing company", "earns separate rating for administrative personnel", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s737_275 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.power, "two or more admitted insurers", "act in concert as single insurer", ["common ownership, management, control, or co-surety"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s737_310 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [], true⟩,
    ⟨⟨x18, "1", some 0⟩, [⟨.prohibition, "insurers", "rates excessive, inadequate or unfairly discriminatory", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [], true⟩,
    ⟨⟨x18, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x18, "2/a/A", some 3⟩, [⟨.definition, "excessive rate", "rate unreasonably high for insurance provided", [], [], "", "", "excluding workers' compensation and title", [], ""⟩], true⟩,
    ⟨⟨x18, "2/a/B", some 4⟩, [⟨.definition, "excessive rate", "reasonable degree of competition does not exist", [], [], "", "", "excluding workers' compensation and title", [], ""⟩], true⟩,
    ⟨⟨x18, "2/b", some 5⟩, [], true⟩,
    ⟨⟨x18, "2/b/A", some 6⟩, [⟨.definition, "inadequate rate", "rate unreasonably low endangering insurer solvency", [], [], "", "", "excluding workers' compensation and title", [], ""⟩], true⟩,
    ⟨⟨x18, "2/b/B", some 7⟩, [⟨.definition, "inadequate rate", "unreasonably low destroying competition or monopolizing", [], [], "", "", "excluding workers' compensation and title", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 8⟩, [⟨.duty, "insurers", "base rates on Oregon claims experience", [], ["experience provides insufficient base"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 9⟩, [⟨.duty, "insurers", "give due consideration to enumerated factors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5", some 10⟩, [⟨.permission, "home protection insurers", "include unreimbursed inspection costs and terminated losses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "6", some 11⟩, [⟨.permission, "fire insurers", "consider five-year fire insurance business experience", [], [], "", "5-year period", "", [], ""⟩], true⟩,
    ⟨⟨x18, "7", some 12⟩, [⟨.permission, "insurers", "differentiate expense provisions to reflect operating methods", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "8", some 13⟩, [⟨.permission, "insurers", "group risks by classifications for rates", [], [], "", "", "", [], ""⟩,
        ⟨.power, "insurers", "modify casualty, surety, inland marine rates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "9", some 14⟩, [⟨.duty, "insurers", "consider investment income, profits, and reserves", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "10", some 15⟩, [⟨.power, "Director DCBS", "prescribe conditions for payroll division by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "11/a", some 17⟩, [⟨.prohibition, "Director DCBS", "approve workers' compensation rating system without rewards", [], ["not requiring all employers experience rated"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "11/b", some 18⟩, [⟨.prohibition, "Director DCBS", "approve rating system disallowing potential recovery variable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "12", some 19⟩, [⟨.duty, "workers' compensation insurer", "give written notice of rating classifications", [], [], "at initial policy issuance", "", "", [], ""⟩,
        ⟨.duty, "workers' compensation insurer", "give classification notice upon recommencing coverage", ["coverage gap exceeds six months"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "13", some 20⟩, [], true⟩,
    ⟨⟨x18, "13/a", some 21⟩, [⟨.permission, "workers' compensation insurer", "bill additional premium after 60 days notice", [], [], "after at least 60 days notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "13/b", some 22⟩, [⟨.duty, "workers' compensation insurer", "bill retroactively for net reduction reclassification", [], [], "to inception or operations change", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "13/c", some 23⟩, [⟨.permission, "workers' compensation insurer", "retroactively bill without prior notice", ["insured knew, misinformed, or operations changed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "13/c/A", some 24⟩, [⟨.effect, "insurer", "proves insured knew or was informed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "13/c/B", some 25⟩, [⟨.effect, "insurer", "proves insured provided improper information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "13/c/C", some 26⟩, [⟨.effect, "insurer", "proves operations changed after information obtained", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "14", some 27⟩, [⟨.duty, "Director DCBS", "analyze rating classification system with participants", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director DCBS", "implement appropriate changes to classification system", [], [], "upon completion of analysis", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "15", some 28⟩, [⟨.power, "Director DCBS", "adopt rules to carry out section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "16", some 29⟩, [⟨.effect, "rate increase", "presumed unfairly discriminatory if based on age", ["solely upon attaining 65 years", "u:sound actuarial principles or experience"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "17", some 30⟩, [], true⟩,
    ⟨⟨x18, "17/a", some 31⟩, [⟨.duty, "homeowner insurer", "make wildfire mitigation impact information public", [], [], "", "", "insurer website", [], ""⟩], true⟩,
    ⟨⟨x18, "17/b", some 32⟩, [⟨.duty, "homeowner insurer", "reflect wildfire risk mitigation actions in guidelines", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32]⟩

noncomputable def c_s737_312 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.permission, "insurers", "agree to apportion applicants unable to procure", [], [], "", "", "", [], ""⟩,
        ⟨.power, "insurers", "agree on reasonable rate modifications", ["subject to Director DCBS approval"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s737_316 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.power, "insurer", "combine employer group experience for rating", ["conditions 1 through 3 met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1", some 0⟩, [⟨.effect, "group employers", "all members of an organization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.effect, "group employers", "constitute at least 50 percent of members", [], ["covered workers exceed 500"], "", "", "", [], ""⟩,
        ⟨.effect, "group employers", "constitute at least 25 percent of members", ["covered workers exceed 500"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.effect, "employer grouping", "substantially improves prevention, claims, expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s737_318 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.duty, "workers' compensation insurer", "maintain premium audit program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.power, "Director DCBS", "prescribe premium audit program system by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [], true⟩,
    ⟨⟨x21, "3/a", some 3⟩, [⟨.duty, "audit system", "include employer education provisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/b", some 4⟩, [⟨.duty, "audit system", "include continuing test audit program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/c", some 5⟩, [⟨.duty, "audit system", "include continuous monitoring pursuant to ORS 737.235", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/d", some 6⟩, [⟨.duty, "audit system", "include employer appeal process with written notice", [], [], "request received within 60 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/e", some 7⟩, [⟨.penalty, "audit system", "civil penalties pursuant to ORS 731.988", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 8⟩, [⟨.effect, "section provisions", "apply to all disputes on July 20, 1987", [], [], "in existence July 20, 1987", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s737_320 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.duty, "Director DCBS", "review title and workers' compensation filings", [], [], "as soon as reasonably possible", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.effect, "filing effective date", "date specified but not earlier than 30th day", [], [], "not earlier than 30 days", "", "", [], ""⟩,
        ⟨.power, "Director DCBS", "extend waiting period for up to 30 days", [], [], "within waiting period; a:not more than 30 days", "", "", [], ""⟩,
        ⟨.power, "Director DCBS", "authorize filing effective before waiting period expires", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "filing", "deemed to meet chapter requirements", [], ["disapproved within waiting period"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [⟨.duty, "workers' compensation rating organization", "limit rate filings to claim payment provisions", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "workers' compensation rating organization", "make filings with director, including forms and income", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 3⟩, [⟨.duty, "insurer", "specify allowances for expenses, taxes and profits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5", some 4⟩, [⟨.duty, "Director DCBS", "investigate and evaluate workers' compensation filings", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Director DCBS", "employ experts and personnel", [], [], "", "", "paid out of ORS 705.145 fund", [], ""⟩], true⟩,
    ⟨⟨x22, "6", some 5⟩, [⟨.power, "Director DCBS", "require compliance with subsection (2)", ["reasonable degree of competition lacking"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "7", some 6⟩, [⟨.power, "Director DCBS", "require insurers to use director-prescribed claim rates", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s737_322 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [], true⟩,
    ⟨⟨x23, "1", some 0⟩, [⟨.power, "Director DCBS", "adopt rules approving retroactive experience rating factors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.effect, "insurer or rating organization", "bears burden of proof at disapproval hearing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 2⟩, [⟨.duty, "filing entity", "pay just and legitimate costs of hearing", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s737_325 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.power, "Director DCBS", "suspend or modify filing requirements by order", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Director DCBS", "make examinations to ascertain standard compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.power, "Director DCBS", "approve rate in excess of filing for specific risk", ["upon written application of insured"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s737_330 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.prohibition, "insurer", "make or issue policy not according with filings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.exemption, "policies for inland marine risks", "section does not apply", ["filings not required"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s737_336 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.duty, "Director DCBS", "send written notice of disapproval of filing", ["filing fails to meet requirements", "t:within waiting period or extension"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.duty, "Director DCBS", "give written notice of noncompliance specifying time", [], [], "not less than 10 days; u:noncompliance is willful", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s737_340 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.right, "aggrieved person", "apply for hearing on effective filing", [], ["insurer or rating organization that filed"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [], true⟩,
    ⟨⟨x27, "2/a", some 2⟩, [⟨.power, "Director DCBS", "issue order under ORS 737.045 (1)", [], ["filing subject to ORS 737.320 (1)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/b", some 3⟩, [⟨.duty, "Director DCBS", "hold hearing within 30 days after application", [], [], "within 30 days; notice at least 10 days", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s737_342 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.procedure, "Director DCBS", "conduct hearing and issue orders under ORS 183", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s737_350 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.prohibition, "rating organization", "conduct operations without applying for license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1", some 0⟩, [⟨.duty, "rating organization", "file organizational documents and bylaws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.duty, "rating organization", "file list of members and subscribers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 2⟩, [⟨.duty, "rating organization", "file name and address of resident process agent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 3⟩, [⟨.duty, "rating organization", "file statement of qualifications on prescribed forms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/a", some 4⟩, [⟨.duty, "fire rating organization", "show inspecting and surveying facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/b", some 5⟩, [⟨.duty, "title rating organization", "show adequate representation for title insurance producers", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s737_355 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.duty, "Director DCBS", "issue license specifying authorized classes of insurance", ["applicant qualifies and documents conform", "t:within 60 days of filing"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.power, "Director DCBS", "issue licenses to qualifying workers' compensation organizations", [], ["need not issue to each applicant"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/a", some 2⟩, [⟨.power, "Director DCBS", "renew license or issue to another organization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/b", some 3⟩, [⟨.power, "Director DCBS", "renew or issue licenses to multiple organizations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 4⟩, [⟨.effect, "license", "remains in effect for three years", [], [], "", "3 years; u:suspended or revoked", "", [], ""⟩,
        ⟨.power, "Director DCBS", "establish license fee", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Director DCBS", "suspend or revoke license after hearing", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Director DCBS", "issue license to another organization for remainder", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4", some 5⟩, [⟨.duty, "rating organization", "notify director promptly of organizational changes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "5", some 6⟩, [⟨.duty, "workers' compensation rating organization", "exchange data with other licensed organizations", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s737_360 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.duty, "rating organization", "permit nonmember insurer as subscriber", [], [], "", "", "authorized insurance classes", [], ""⟩,
        ⟨.duty, "rating organization", "give subscribers notice of proposed rule changes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.duty, "rating organization", "furnish rating services without discrimination", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "rating organization", "subscribe to or purchase external services", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "rating organization", "make external services available without discrimination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 2⟩, [⟨.duty, "Director", "review rule reasonableness or refusal of subscribership", [], [], "at least 10 days notice", "", "", [], ""⟩,
        ⟨.duty, "Director", "order rule inapplicable to subscribers", ["rule found unreasonable"], [], "", "", "", [], ""⟩,
        ⟨.right, "insurer", "request review if application not processed", [], [], "within 30 days", "", "", [], ""⟩,
        ⟨.duty, "Director", "order rating organization admit insurer", ["refusal was unjustified"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director", "affirm rating organization action", ["action was justified"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "4", some 3⟩, [⟨.prohibition, "rating organization", "adopt rule prohibiting or regulating dividend payments", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s737_365 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.permission, "rating organizations and insurers", "cooperate in ratemaking and chapter matters", ["filings consistent with general filing provisions"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [⟨.power, "Director", "review cooperative activities and practices", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Director", "issue order requiring discontinuance of unfair practice", ["found unfair after hearing"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s737_390 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [⟨.prohibition, "joint underwriting or reinsurance group", "engage in unfair or inconsistent activity", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s737_505 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.duty, "rating organization or insurer", "furnish pertinent rate information to insured", [], [], "within reasonable time", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [⟨.duty, "rating organization or insurer", "provide reasonable means to hear aggrieved person", [], [], "", "", "", [], ""⟩,
        ⟨.right, "applicant", "proceed as if rejected", [], [], "after 30 days without action", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 2⟩, [⟨.right, "affected party", "appeal to Director", [], [], "within 30 days of notice", "", "", [], ""⟩,
        ⟨.duty, "Director", "affirm or reverse action after hearing", [], [], "not less than 10 days notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "4", some 3⟩, [⟨.duty, "appellant", "appeal audit billing within 60 days", [], [], "within 60 days of billing receipt", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "5", some 4⟩, [⟨.power, "Director", "stay insurer collection effort during appeal", ["good cause shown"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s737_510 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [], true⟩,
    ⟨⟨x35, "1/a", some 1⟩, [⟨.duty, "advisory organization", "file governing documents with Director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/b", some 2⟩, [⟨.duty, "advisory organization", "file membership list with Director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/c", some 3⟩, [⟨.duty, "advisory organization", "file name and address of resident agent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/d", some 4⟩, [⟨.duty, "advisory organization", "file agreement for examination under ORS 737.515", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 5⟩, [⟨.permission, "insurer or rating organization", "support filings with advisory organization statistics", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Director", "issue order specifying unfair advisory practice", ["found unfair after hearing"], [], "", "", "", [], ""⟩,
        ⟨.power, "Director", "order discontinuance of using advisory recommendations", ["practice not modified to comply"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s737_515 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [⟨.duty, "Director", "examine rating, advisory, and joint organizations", [], [], "as often as expedient", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 1⟩, [⟨.duty, "examined organization", "pay reasonable costs of examination", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Director", "examine officers, agents, and employees under oath", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "examined organization personnel", "exhibit operational books and records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3", some 2⟩, [⟨.procedure, "Director", "conduct examinations pursuant to ORS 731.300-731.316", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "4", some 3⟩, [⟨.power, "Director", "accept out-of-state supervisory examination report", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s737_526 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [⟨.power, "Director", "promulgate rules and plans for data interchange", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 1⟩, [⟨.permission, "Director, insurers, and rating organizations", "exchange data and cooperate interstate", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s737_535 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "", none⟩, [⟨.prohibition, "any person", "willfully withhold or knowingly give false information", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s737_545 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "", none⟩, [⟨.power, "Director", "suspend rating organization license for noncompliance", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Director", "suspend license before appeal period expires", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Director", "determine effective date and duration of suspension", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s737_560 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "1", some 0⟩, [⟨.exemption, "insurer", "not required to join rating organization", [], ["subsection 2"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2", some 1⟩, [⟨.duty, "workers compensation insurer", "be member of licensed rating organization", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s737_600 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "1", some 0⟩, [⟨.definition, "fictitious grouping", "grouping other than common ownership, use, control", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2", some 1⟩, [], true⟩,
    ⟨⟨x41, "2/a", some 2⟩, [⟨.prohibition, "insurer", "offer preferred insurance rates via fictitious grouping", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2/b", some 3⟩, [⟨.prohibition, "insurer", "write group policy at preferred rate", [], ["approved by Director"], "", "", "", [], ""⟩,
        ⟨.prohibition, "Director", "approve rate violating paragraph (a)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "3", some 4⟩, [], true⟩,
    ⟨⟨x41, "3/a", some 5⟩, [⟨.exemption, "life or health insurance policies", "ORS 737.600 does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "3/b", some 6⟩, [⟨.exemption, "insurance for public bodies", "ORS 737.600 does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "3/c", some 7⟩, [⟨.exemption, "insurance for farming employers under ORS 656", "ORS 737.600 does not apply", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "exempt farming group", "restrict negotiated contract to group members", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "3/d", some 8⟩, [⟨.exemption, "personal property and casualty policies", "ORS 737.600 does not apply", ["conditions in A through C met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "3/d/A", some 9⟩, [], true⟩,
    ⟨⟨x41, "3/d/B", some 10⟩, [], true⟩,
    ⟨⟨x41, "3/d/C", some 11⟩, [], true⟩,
    ⟨⟨x41, "3/e", some 12⟩, [⟨.exemption, "carrier insurance under ORS 825.160", "ORS 737.600 does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "3/f", some 13⟩, [⟨.exemption, "commercial liability or casualty insurance", "ORS 737.600 does not apply", ["conditions in A through C met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "3/f/A", some 14⟩, [], true⟩,
    ⟨⟨x41, "3/f/B", some 15⟩, [], true⟩,
    ⟨⟨x41, "3/f/C", some 16⟩, [], true⟩,
    ⟨⟨x41, "3/g", some 17⟩, [⟨.exemption, "certified child care facility insurance", "ORS 737.600 does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "3/h", some 18⟩, [⟨.exemption, "licensed contractor liability insurance", "ORS 737.600 does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "4", some 19⟩, [⟨.power, "Director", "make rules implementing this section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s737_602 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "1", some 0⟩, [], true⟩,
    ⟨⟨x42, "1/a", some 1⟩, [⟨.definition, "Project", "construction project exceeding 90 million dollars", [], [], "", "minimum 18 million dollars per year", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/b", some 2⟩, [⟨.definition, "Project sponsor", "entities undertaking project over 90 million dollars", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/c", some 3⟩, [⟨.definition, "Public body", "meaning given in ORS 30.260", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2", some 4⟩, [⟨.power, "approved insurer", "issue project group insurance policy", ["prior approval of Director"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "3", some 5⟩, [], true⟩,
    ⟨⟨x42, "3/a", some 6⟩, [⟨.prohibition, "project sponsor or prime contractor", "charge insurance premium to contractor or subcontractor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "3/b", some 7⟩, [⟨.prohibition, "prime contractor", "charge sponsor unapproved insurance premium", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "3/c", some 8⟩, [⟨.effect, "prohibited premium charge", "constitutes unlawful transaction of insurance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "4", some 9⟩, [⟨.duty, "Director", "approve group policy issuance", ["conditions (a) through (i) met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "4/a", some 10⟩, [⟨.procedure, "grouping", "formed to perform project design and construction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "4/b", some 11⟩, [⟨.procedure, "project sponsor", "demonstrate improved accident prevention and claims handling", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "4/c", some 12⟩, [⟨.duty, "grouping", "adhere to established rating and auditing standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "4/d", some 13⟩, [⟨.duty, "insurer", "guarantee protection to threatened insurance producers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "4/e", some 14⟩, [⟨.duty, "insurer", "guarantee coverage to contractors losing normal coverage", [], [], "until 12 months after substantial completion", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "4/f", some 15⟩, [⟨.purpose, "grouping", "create opportunities for underutilized businesses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "4/g", some 16⟩, [⟨.duty, "project insurers", "provide 90 days notice before cancellation", [], [], "not less than 90 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "4/h", some 17⟩, [⟨.duty, "group coverage", "contain severability clause and contractual liability coverage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "4/i", some 18⟩, [⟨.duty, "insurer", "place special deposit with department", [], [], "", "greater of 25000 dollars per 100M or rule", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s737_604 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "", none⟩, [], true⟩,
    ⟨⟨x43, "1", some 0⟩, [⟨.power, "Director", "make rules specifying qualifying project attributes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2", some 1⟩, [⟨.power, "Director", "make rules establishing evaluation process for purchases", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s737_007, c_s737_012, c_s737_017, c_s737_025, c_s737_035, c_s737_045, c_s737_205, c_s737_207, c_s737_209, c_s737_215, c_s737_225, c_s737_230, c_s737_235, c_s737_245, c_s737_255, c_s737_265, c_s737_270, c_s737_275, c_s737_310, c_s737_312, c_s737_316, c_s737_318, c_s737_320, c_s737_322, c_s737_325, c_s737_330, c_s737_336, c_s737_340, c_s737_342, c_s737_350, c_s737_355, c_s737_360, c_s737_365, c_s737_390, c_s737_505, c_s737_510, c_s737_515, c_s737_526, c_s737_535, c_s737_545, c_s737_560, c_s737_600, c_s737_602, c_s737_604]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s737_007, c_s737_012, c_s737_017, c_s737_025, c_s737_035, c_s737_045, c_s737_205, c_s737_207, c_s737_209, c_s737_215, c_s737_225, c_s737_230, c_s737_235, c_s737_245, c_s737_255, c_s737_265, c_s737_270, c_s737_275, c_s737_310, c_s737_312, c_s737_316, c_s737_318, c_s737_320, c_s737_322, c_s737_325, c_s737_330, c_s737_336, c_s737_340, c_s737_342, c_s737_350, c_s737_355, c_s737_360, c_s737_365, c_s737_390, c_s737_505, c_s737_510, c_s737_515, c_s737_526, c_s737_535, c_s737_545, c_s737_560, c_s737_600, c_s737_602, c_s737_604].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T737.N0
