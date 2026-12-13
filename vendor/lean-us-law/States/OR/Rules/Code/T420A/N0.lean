import UsLaw.Kernel.Norm
import States.OR.Code.T420A.S0

namespace States.OR.Rules.Code.T420A.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T420A.«s420A.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T420A.«s420A.010»
noncomputable abbrev x2 : Sec := States.OR.Code.T420A.«s420A.012»
noncomputable abbrev x3 : Sec := States.OR.Code.T420A.«s420A.014»
noncomputable abbrev x4 : Sec := States.OR.Code.T420A.«s420A.015»
noncomputable abbrev x5 : Sec := States.OR.Code.T420A.«s420A.017»
noncomputable abbrev x6 : Sec := States.OR.Code.T420A.«s420A.020»
noncomputable abbrev x7 : Sec := States.OR.Code.T420A.«s420A.021»
noncomputable abbrev x8 : Sec := States.OR.Code.T420A.«s420A.022»
noncomputable abbrev x9 : Sec := States.OR.Code.T420A.«s420A.023»
noncomputable abbrev x10 : Sec := States.OR.Code.T420A.«s420A.025»
noncomputable abbrev x11 : Sec := States.OR.Code.T420A.«s420A.030»
noncomputable abbrev x12 : Sec := States.OR.Code.T420A.«s420A.032»
noncomputable abbrev x13 : Sec := States.OR.Code.T420A.«s420A.035»
noncomputable abbrev x14 : Sec := States.OR.Code.T420A.«s420A.040»
noncomputable abbrev x15 : Sec := States.OR.Code.T420A.«s420A.100»
noncomputable abbrev x16 : Sec := States.OR.Code.T420A.«s420A.105»
noncomputable abbrev x17 : Sec := States.OR.Code.T420A.«s420A.108»
noncomputable abbrev x18 : Sec := States.OR.Code.T420A.«s420A.111»
noncomputable abbrev x19 : Sec := States.OR.Code.T420A.«s420A.115»
noncomputable abbrev x20 : Sec := States.OR.Code.T420A.«s420A.120»
noncomputable abbrev x21 : Sec := States.OR.Code.T420A.«s420A.122»
noncomputable abbrev x22 : Sec := States.OR.Code.T420A.«s420A.125»
noncomputable abbrev x23 : Sec := States.OR.Code.T420A.«s420A.130»
noncomputable abbrev x24 : Sec := States.OR.Code.T420A.«s420A.135»
noncomputable abbrev x25 : Sec := States.OR.Code.T420A.«s420A.145»
noncomputable abbrev x26 : Sec := States.OR.Code.T420A.«s420A.147»
noncomputable abbrev x27 : Sec := States.OR.Code.T420A.«s420A.155»
noncomputable abbrev x28 : Sec := States.OR.Code.T420A.«s420A.200»
noncomputable abbrev x29 : Sec := States.OR.Code.T420A.«s420A.203»
noncomputable abbrev x30 : Sec := States.OR.Code.T420A.«s420A.206»
noncomputable abbrev x31 : Sec := States.OR.Code.T420A.«s420A.220»
noncomputable abbrev x32 : Sec := States.OR.Code.T420A.«s420A.223»
noncomputable abbrev x33 : Sec := States.OR.Code.T420A.«s420A.250»
noncomputable abbrev x34 : Sec := States.OR.Code.T420A.«s420A.300»
noncomputable abbrev x35 : Sec := States.OR.Code.T420A.«s420A.305»
noncomputable abbrev x36 : Sec := States.OR.Code.T420A.«s420A.310»
noncomputable abbrev x37 : Sec := States.OR.Code.T420A.«s420A.315»

noncomputable def c_s420A_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Adjudicated youth", "meaning given in ORS 419A.004", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Cognitive restructuring", "thinking-redirecting rehabilitation process accepted by professionals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "Director", "Director of the Oregon Youth Authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "Reformation plan", "written tailored rehabilitation plan prepared by OYA", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.definition, "Youth authority", "Oregon Youth Authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 5⟩, [⟨.definition, "Youth correction facility", "meaning given in ORS 420.005", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s420A_010 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.establishment, "Oregon Youth Authority", "established", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.duty, "youth authority", "supervise management of youth correction facilities, parole", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.duty, "youth authority", "provide capital improvements and construction for facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/c", some 3⟩, [⟨.duty, "youth authority", "carry out dispositions of committed adjudicated youths", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/d", some 4⟩, [⟨.duty, "youth authority", "exercise custody and supervision over committed persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/e", some 5⟩, [⟨.duty, "youth authority", "provide food, clothing, healthcare, sanitation, security", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/f", some 6⟩, [⟨.duty, "youth authority", "provide opportunities for self-improvement and work", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/g", some 7⟩, [⟨.duty, "youth authority", "conduct investigations and prepare release reports", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 8⟩, [], true⟩,
    ⟨⟨x1, "2/a", some 9⟩, [⟨.duty, "youth authority", "develop provider system responding to individual circumstances", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 10⟩, [⟨.duty, "youth authority", "develop joint review process for contracts", [], [], "", "", "subsections (6)(b) and (2)(a)", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b/A", some 11⟩, [⟨.duty, "youth authority", "include measurable outcomes focusing on conduct reduction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b/A/i", some 12⟩, [], true⟩,
    ⟨⟨x1, "2/b/A/ii", some 13⟩, [], true⟩,
    ⟨⟨x1, "2/b/A/iii", some 14⟩, [], true⟩,
    ⟨⟨x1, "2/b/A/iv", some 15⟩, [], true⟩,
    ⟨⟨x1, "2/b/A/v", some 16⟩, [], true⟩,
    ⟨⟨x1, "2/b/B", some 17⟩, [⟨.duty, "youth authority", "include performance measurements in joint review", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b/B/i", some 18⟩, [], true⟩,
    ⟨⟨x1, "2/b/B/ii", some 19⟩, [], true⟩,
    ⟨⟨x1, "2/b/B/iii", some 20⟩, [], true⟩,
    ⟨⟨x1, "2/b/B/iv", some 21⟩, [], true⟩,
    ⟨⟨x1, "2/b/C", some 22⟩, [⟨.duty, "youth authority", "include provision of reformation plan services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 23⟩, [⟨.duty, "youth authority", "require contract parties to exchange data", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 24⟩, [⟨.power, "youth authority", "administer state assistance program to counties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 25⟩, [⟨.duty, "youth authority", "accept and exercise custody of persons", ["age 12 through 24"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5/a", some 26⟩, [], true⟩,
    ⟨⟨x1, "5/b", some 27⟩, [], true⟩,
    ⟨⟨x1, "6/a", some 29⟩, [⟨.duty, "youth authority", "cooperate with and assist county governments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6/b", some 30⟩, [⟨.power, "youth authority", "contract with counties or private providers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6/c", some 31⟩, [⟨.power, "youth authority", "provide or initiate juvenile consultation services", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "youth authority and DHS", "jointly develop needed social rehabilitative services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "7", some 32⟩, [⟨.effect, "youth authority", "recipient of federal youth correction funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "8", some 33⟩, [⟨.duty, "youth authority", "report progress to Legislative Assembly", [], [], "regular session each odd-numbered year", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "9", some 34⟩, [⟨.effect, "equal access provisions", "apply to youth authority facilities and programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "10/a", some 36⟩, [], true⟩,
    ⟨⟨x1, "10/a/A", some 37⟩, [⟨.duty, "youth authority", "be cognizant of minority overrepresentation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "10/a/B", some 38⟩, [⟨.duty, "youth authority", "develop and operate culturally appropriate programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "10/a/C/i", some 40⟩, [⟨.duty, "youth authority", "keep demographic data of committed youths", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "10/a/C/ii", some 41⟩, [⟨.duty, "youth authority", "keep demographic data of authority employees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "10/a/C/iii", some 42⟩, [⟨.duty, "youth authority", "keep data monitoring subsection (2)(b)(A) outcomes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "10/a/C/iv", some 43⟩, [⟨.duty, "youth authority", "regularly review outcomes and analyze demographic disparities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "10/b", some 44⟩, [⟨.duty, "youth authority", "consider demographic disparities in program development", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "11", some 45⟩, [⟨.power, "youth authority", "make financial grants from appropriated funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "12", some 46⟩, [⟨.effect, "youth authority", "designated agency under ORS 181A.010", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 29, some 30, some 31, some 32, some 33, some 34, some 36, some 37, some 38, some 40, some 41, some 42, some 43, some 44, some 45, some 46]⟩

noncomputable def c_s420A_012 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.power, "Oregon Youth Authority", "adopt recidivism definitions and reporting system", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Youth Authority", "design definition addressing safety and rehabilitation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.duty, "county juvenile department", "submit annual recidivism statistical data", [], [], "annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.duty, "Oregon Youth Authority", "publish annual comprehensive recidivism report", [], [], "annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.duty, "Oregon Youth Authority", "share data with Department of Corrections", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Corrections", "manage shared data consistently with confidentiality", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s420A_014 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.effect, "ORS 420A.010 duties", "not exclusive and do not limit powers", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s420A_015 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.effect, "Oregon Youth Authority", "supervised and controlled by director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.power, "Governor", "appoint director serving at Governor's pleasure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.right, "director", "receive salary and reimbursement for expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 3⟩, [⟨.power, "Director of Youth Authority", "organize and reorganize youth authority", ["approved by Governor"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 4⟩, [⟨.power, "Director of Youth Authority", "divide functions into administrative divisions", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Director of Youth Authority", "appoint division supervisors serving at pleasure", ["approved by Governor"], [], "", "", "", [], ""⟩,
        ⟨.exemption, "division supervisors", "exempt from State Personnel Relations Law", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "division supervisors", "be well qualified by training and experience", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s420A_017 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.effect, "director appointment", "subject to confirmation by Senate", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s420A_020 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.power, "Director of Youth Authority", "appoint deputy director serving at pleasure", ["approved by Governor"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Director of Youth Authority", "designate deputy director by written order", [], [], "", "", "filed with Secretary of State", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "Director of Youth Authority", "appoint subordinate officers and employees; set pay", [], [], "", "", "State Personnel Relations Law", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s420A_021 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.power, "Oregon Youth Authority", "require fingerprints for criminal records check", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1", some 0⟩, [], true⟩,
    ⟨⟨x7, "2", some 1⟩, [], true⟩,
    ⟨⟨x7, "3", some 2⟩, [], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s420A_022 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.power, "Oregon Youth Authority", "certify employees to provide mental health services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.definition, "adjudicated youth", "meaning given in ORS 419A.004", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s420A_023 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.power, "Director of Youth Authority", "authorize youth correction officers as peace officers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [], true⟩,
    ⟨⟨x9, "2/a", some 2⟩, [⟨.power, "youth correction officer", "prevent escape from youth correction facility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/b", some 3⟩, [⟨.power, "youth correction officer", "go beyond grounds to pursue, search, recapture", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/b/A", some 4⟩, [], true⟩,
    ⟨⟨x9, "2/b/B", some 5⟩, [], true⟩,
    ⟨⟨x9, "2/b/C", some 6⟩, [], true⟩,
    ⟨⟨x9, "3", some 7⟩, [⟨.effect, "youth correction officer", "retains authority until jurisdictional agency assumes responsibility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 8⟩, [⟨.duty, "Oregon Youth Authority", "inform law enforcement agency of escape promptly", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s420A_025 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.power, "Director of Youth Authority", "adopt administrative rules under ORS chapter 183", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s420A_030 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.establishment, "Oregon Youth Authority Account", "established in General Fund", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Youth Authority", "pay received moneys into State Treasury", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "moneys in account", "continuously appropriated for authorized purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.duty, "youth authority", "keep record of deposited moneys and withdrawals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.power, "Oregon Youth Authority", "accept gifts, grants and donations", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s420A_032 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "DAS", "establish revolving fund upon written request", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Oregon Youth Authority", "deposit revolving fund with State Treasurer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.power, "Oregon Youth Authority", "use revolving fund for immediate operational expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.procedure, "revolving fund", "reimbursed by authorized funds drawn", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s420A_035 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.power, "Oregon Youth Authority", "deposit persons' money in trust account", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "earned interest", "accrues to benefit of trust account", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s420A_040 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.permission, "juvenile corrections agency", "enter into agreement with tribe", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "tribe", "pay reasonable incarceration and treatment expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/a", some 2⟩, [⟨.power, "Oregon Youth Authority", "receive applications and award funds to tribes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/b", some 3⟩, [⟨.definition, "tribal youth", "tribal member youth or at-risk person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/b/A", some 4⟩, [], true⟩,
    ⟨⟨x14, "2/b/B", some 5⟩, [], true⟩,
    ⟨⟨x14, "2/b/B/i", some 6⟩, [], true⟩,
    ⟨⟨x14, "2/b/B/ii", some 7⟩, [], true⟩,
    ⟨⟨x14, "3", some 8⟩, [⟨.definition, "tribe", "federally recognized Indian tribe in Oregon", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s420A_100 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.power, "Oregon Youth Authority", "establish and operate youth correction facilities", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Youth Authority", "site facilities in accordance with law", ["facilities established"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.purpose, "youth correction facilities", "confinement of custody persons and rehabilitation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.duty, "youth correction facilities", "provide hygiene products at no cost", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "youth correction facilities", "maintain sufficient, sanitary hygiene supply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/a", some 3⟩, [], true⟩,
    ⟨⟨x15, "3/b", some 4⟩, [], true⟩,
    ⟨⟨x15, "3/c", some 5⟩, [], true⟩,
    ⟨⟨x15, "3/d", some 6⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s420A_105 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.power, "Director of Youth Authority", "adopt rules carrying out ORS 420A.105-420A.155", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "Director of Youth Authority", "include transfer application procedures in rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.duty, "Director of Youth Authority", "include rules applicable to parole", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s420A_108 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], true⟩,
    ⟨⟨x17, "1/a", some 1⟩, [⟨.purpose, "conduct rules", "based on enumerated state principles and goals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/a/A", some 2⟩, [], true⟩,
    ⟨⟨x17, "1/a/B", some 3⟩, [], true⟩,
    ⟨⟨x17, "1/a/C", some 4⟩, [], true⟩,
    ⟨⟨x17, "1/a/D", some 5⟩, [], true⟩,
    ⟨⟨x17, "1/a/E", some 6⟩, [], true⟩,
    ⟨⟨x17, "1/b", some 7⟩, [], true⟩,
    ⟨⟨x17, "1/b/A", some 8⟩, [⟨.duty, "conduct rules sanctions", "structured to reflect violation severity and frequency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b/B", some 9⟩, [⟨.duty, "conduct rules sanctions", "consistently and promptly imposed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b/C", some 10⟩, [⟨.prohibition, "conduct rules sanctions", "include placing person alone in locked room", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 11⟩, [⟨.duty, "Director of Youth Authority", "review contested facility transfer disposition upon request", [], [], "within 72 hours after transfer", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s420A_111 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.power, "Director of Youth Authority", "authorize custody level transfer of adjudicated youth", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.duty, "Director of Youth Authority", "review record and enter transfer order", [], [], "before transfer", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [⟨.right, "adjudicated youth", "request hearing on transfer order", [], [], "within 10 days of receipt", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 3⟩, [⟨.duty, "adjudicated youth", "demonstrate less restrictive transfer is warranted", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5", some 4⟩, [⟨.purpose, "custody levels", "reflect differences in security and direct supervision", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s420A_115 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.power, "Director of Youth Authority", "authorize adjudicated youth to go on parole", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/a", some 2⟩, [⟨.power, "youth authority", "disclose specified information to victim", [], ["ORS 419A.257"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/a/A", some 3⟩, [], true⟩,
    ⟨⟨x19, "2/a/B", some 4⟩, [], true⟩,
    ⟨⟨x19, "2/a/C", some 5⟩, [], true⟩,
    ⟨⟨x19, "2/b", some 6⟩, [⟨.power, "youth authority", "disclose ORS 420A.122(2) info and progress metrics", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/b/A", some 7⟩, [], true⟩,
    ⟨⟨x19, "2/b/B", some 8⟩, [], true⟩,
    ⟨⟨x19, "2/b/B/i", some 9⟩, [], true⟩,
    ⟨⟨x19, "2/b/B/ii", some 10⟩, [], true⟩,
    ⟨⟨x19, "2/b/B/iii", some 11⟩, [], true⟩,
    ⟨⟨x19, "2/b/B/iv", some 12⟩, [], true⟩,
    ⟨⟨x19, "2/b/B/v", some 13⟩, [], true⟩,
    ⟨⟨x19, "3", some 14⟩, [⟨.power, "Director of Youth Authority", "determine whether parole condition violations occurred", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s420A_120 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.power, "Oregon Youth Authority", "suspend parole or release and order detention", ["reasonable grounds of violation"], [], "", "", "", [], ""⟩,
        ⟨.effect, "youth authority written order", "sufficient warrant to take custody", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.power, "youth authority written order", "adopt rules for parole and release revocation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.power, "juvenile court", "order youth into custody upon authority request", ["probable cause of probation violation"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s420A_122 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], true⟩,
    ⟨⟨x21, "1/a", some 1⟩, [⟨.duty, "Oregon Youth Authority", "notify community law enforcement agencies", [], [], "prior to release or discharge", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/b", some 2⟩, [⟨.duty, "Oregon Youth Authority", "notify school administrator of release", [], [], "prior to release or discharge", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/c", some 3⟩, [⟨.duty, "Oregon Youth Authority", "notify victim of release", ["requested by victim"], [], "prior to release or discharge", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 4⟩, [], true⟩,
    ⟨⟨x21, "2/a", some 5⟩, [⟨.duty, "Oregon Youth Authority", "include name and birth date in notification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/b", some 6⟩, [⟨.duty, "Oregon Youth Authority", "include parents' names and addresses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/c", some 7⟩, [⟨.duty, "Oregon Youth Authority", "include attorney name and contact info", ["known"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/d", some 8⟩, [⟨.duty, "Oregon Youth Authority", "include contact info for further information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/e", some 9⟩, [⟨.duty, "Oregon Youth Authority", "include date of release or discharge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/f", some 10⟩, [⟨.duty, "Oregon Youth Authority", "include type of placement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/g", some 11⟩, [⟨.duty, "Oregon Youth Authority", "include specific juvenile court offense", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/h", some 12⟩, [⟨.duty, "Oregon Youth Authority", "include terms of parole", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/i", some 13⟩, [⟨.duty, "Oregon Youth Authority", "include other conditions required by court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 14⟩, [⟨.exemption, "youth authority or law enforcement", "not liable for failing to disclose", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 15⟩, [⟨.duty, "Department of Education or contractor", "provide education records to school administrator", [], [], "no later than seven days", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "5", some 16⟩, [⟨.definition, "school administrator", "meaning given in ORS 419A.305", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s420A_125 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.duty, "Oregon Youth Authority", "conduct intake assessments upon initial placement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.duty, "Oregon Youth Authority", "provide copy of conduct rules", [], [], "at intake assessment", "", "", [], ""⟩,
        ⟨.duty, "Oregon Youth Authority", "provide information concerning transfer process", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [], true⟩,
    ⟨⟨x22, "3/a", some 3⟩, [⟨.duty, "Oregon Youth Authority", "include physical health evaluation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/b", some 4⟩, [⟨.duty, "Oregon Youth Authority", "include psychiatric evaluation", ["appropriate"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/c", some 5⟩, [⟨.duty, "Oregon Youth Authority", "include psychological evaluation", ["none done within prior six months"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/d", some 6⟩, [⟨.duty, "Oregon Youth Authority", "include drug and alcohol abuse evaluation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/e", some 7⟩, [⟨.duty, "Oregon Youth Authority", "include sex offender evaluation", ["appropriate"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/f", some 8⟩, [⟨.duty, "Oregon Youth Authority", "include vocational evaluation", ["appropriate"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 9⟩, [⟨.duty, "Department of Education", "provide educational evaluation including special education", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5", some 10⟩, [⟨.duty, "Director of Youth Authority", "prepare reformation plan and make placement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5/a", some 11⟩, [⟨.duty, "Director of Youth Authority", "base placement on evaluations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5/b", some 12⟩, [⟨.duty, "Director of Youth Authority", "base placement on severity of conduct", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5/c", some 13⟩, [⟨.duty, "Director of Youth Authority", "base placement on juvenile record", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5/d", some 14⟩, [⟨.duty, "Director of Youth Authority", "base placement on assessment conduct", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s420A_130 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], true⟩,
    ⟨⟨x23, "1/a", some 1⟩, [⟨.definition, "Reentry support and services", "meaning given in ORS 423.110", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b", some 2⟩, [⟨.definition, "Sentence", "incarceration, transitional leave, release, post-prison supervision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/c", some 3⟩, [⟨.definition, "Youth correction facility", "meaning given in ORS 420.005", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 4⟩, [], true⟩,
    ⟨⟨x23, "2/a", some 5⟩, [⟨.permission, "Oregon Youth Authority", "provide reentry support on conditional release", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/b", some 6⟩, [⟨.permission, "Oregon Youth Authority", "provide reentry support on post-prison supervision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 7⟩, [], true⟩,
    ⟨⟨x23, "3/a", some 8⟩, [⟨.permission, "Oregon Youth Authority", "provide services until age 25", [], [], "until age 25 or sentence completion", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/b", some 9⟩, [⟨.permission, "Oregon Youth Authority", "provide services until sentence completion", [], [], "until age 25 or sentence completion", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 10⟩, [⟨.duty, "Oregon Youth Authority", "adopt rules with agencies and department", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s420A_135 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.power, "Oregon Youth Authority", "establish up to five regional facilities", [], [], "", "up to 5 facilities", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [], true⟩,
    ⟨⟨x24, "2/a", some 2⟩, [⟨.duty, "secure regional youth facility", "provide secure incarceration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/b", some 3⟩, [⟨.duty, "secure regional youth facility", "provide education and skills training", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/c", some 4⟩, [⟨.duty, "secure regional youth facility", "include drug and alcohol treatment component", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 5⟩, [⟨.power, "Director of Youth Authority", "determine eligibility and acceptance for placement", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "juvenile court", "recommend placement in secure regional facility", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s420A_145 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.power, "Oregon Youth Authority", "establish up to eight accountability camps", [], [], "", "up to 8 camps", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [], true⟩,
    ⟨⟨x25, "2/a", some 2⟩, [⟨.duty, "regional youth accountability camp", "be based on military training model", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/b", some 3⟩, [⟨.duty, "regional youth accountability camp", "provide for cognitive restructuring", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/c", some 4⟩, [⟨.duty, "regional youth accountability camp", "include drug and alcohol treatment component", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 5⟩, [⟨.power, "youth authority", "contract with county governing bodies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4", some 6⟩, [⟨.power, "youth authority", "contract with private agency to administer", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s420A_147 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.power, "Director of Youth Authority", "determine eligibility and acceptance for camp", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "juvenile court", "recommend camp placement to youth authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.duty, "Director of Youth Authority", "find person able or program modifiable", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Director of Youth Authority", "place person into camp program", ["acceptance consistent with safety and rules"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s420A_155 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.power, "Oregon Youth Authority", "establish up to four residential academies", [], [], "", "up to 4 academies", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [], true⟩,
    ⟨⟨x27, "2/a", some 2⟩, [⟨.duty, "regional residential academy", "provide secure closed residential campus", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/b", some 3⟩, [⟨.duty, "regional residential academy", "provide year-round education and training", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/c", some 4⟩, [⟨.duty, "regional residential academy", "include drug and alcohol treatment component", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 5⟩, [⟨.power, "youth authority", "contract with county governing bodies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4", some 6⟩, [⟨.power, "youth authority", "contract with private agency to administer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "5", some 7⟩, [⟨.power, "Director of Youth Authority", "determine eligibility and acceptance for academy", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "juvenile court", "recommend academy placement to youth authority", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s420A_200 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.prohibition, "person", "continue in youth authority custody", ["after attaining 25 years of age"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.duty, "Oregon Youth Authority", "transfer person to Department of Corrections", ["attains 24 years 11 months"], ["otherwise provided in cited statutes"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s420A_203 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1/a", some 1⟩, [⟨.effect, "this section and ORS 420A.206", "apply only to specified persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/a/A", some 2⟩, [], true⟩,
    ⟨⟨x29, "1/a/A/i", some 3⟩, [], true⟩,
    ⟨⟨x29, "1/a/A/ii", some 4⟩, [], true⟩,
    ⟨⟨x29, "1/a/B/i", some 6⟩, [], true⟩,
    ⟨⟨x29, "1/a/B/ii", some 7⟩, [], true⟩,
    ⟨⟨x29, "1/a/B/iii", some 8⟩, [], true⟩,
    ⟨⟨x29, "1/b", some 9⟩, [⟨.duty, "sentencing court", "determine appropriate further commitment or disposition", [], [], "at half sentence or age 24.5", "", "", [], ""⟩,
        ⟨.definition, "sentence imposed", "total period of mandatory incarceration imposed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/a", some 11⟩, [⟨.duty, "custodial authority", "file hearing notice and request", [], [], "60 to 120 days before", "", "", [], ""⟩,
        ⟨.duty, "custodial authority", "serve person copy of notice", [], [], "on or before filing date", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/b", some 12⟩, [⟨.duty, "sentencing court", "schedule hearing", [], [], "within 30 days of trigger date", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/c", some 13⟩, [⟨.duty, "sentencing court", "notify person, records supervisor, district attorney", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/c/A", some 14⟩, [], true⟩,
    ⟨⟨x29, "2/c/B", some 15⟩, [], true⟩,
    ⟨⟨x29, "2/c/C", some 16⟩, [], true⟩,
    ⟨⟨x29, "2/d", some 17⟩, [⟨.duty, "sentencing court", "make reasonable efforts to notify victim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/d/A", some 18⟩, [], true⟩,
    ⟨⟨x29, "2/d/B", some 19⟩, [], true⟩,
    ⟨⟨x29, "2/e", some 20⟩, [⟨.power, "sentencing court", "delay hearing for good cause", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 21⟩, [], false⟩,
    ⟨⟨x29, "3/a", some 22⟩, [⟨.effect, "person and state", "are parties to proceeding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/b", some 23⟩, [⟨.right, "person", "appear with counsel", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "appoint counsel at state expense", ["person financially eligible"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/c", some 24⟩, [⟨.effect, "district attorney", "represents state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/d", some 25⟩, [⟨.duty, "court", "determine admissibility as in sentencing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/e", some 26⟩, [⟨.power, "court", "consider written reports and witness testimony", [], [], "", "", "", [], ""⟩,
        ⟨.right, "person", "examine reports and submitted documents", [], [], "reasonable time before hearing", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/f", some 27⟩, [⟨.right, "person", "access case records of authority and department", [], ["otherwise provided by law or order"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/g", some 28⟩, [⟨.right, "person", "examine witnesses, subpoena, present evidence", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "permit witnesses by electronic communication device", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/h", some 29⟩, [⟨.procedure, "hearing", "must be recorded", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/i", some 30⟩, [⟨.effect, "hearing and record", "are open to public", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/j", some 31⟩, [⟨.purpose, "hearing", "decide which disposition should be ordered", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/k", some 32⟩, [⟨.duty, "person", "prove rehabilitation by clear convincing evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/a", some 34⟩, [], true⟩,
    ⟨⟨x29, "4/a/A", some 35⟩, [⟨.power, "court", "order person serve remainder of sentence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/a/B", some 36⟩, [⟨.power, "court", "order person conditionally released", ["findings of rehabilitation and safety"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/a/B/i", some 37⟩, [], true⟩,
    ⟨⟨x29, "4/a/B/ii", some 38⟩, [], true⟩,
    ⟨⟨x29, "4/a/B/iii", some 39⟩, [], true⟩,
    ⟨⟨x29, "4/b", some 40⟩, [⟨.duty, "court", "consider specified factors in making determination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/b/A", some 41⟩, [], true⟩,
    ⟨⟨x29, "4/b/B", some 42⟩, [], true⟩,
    ⟨⟨x29, "4/b/C", some 43⟩, [], true⟩,
    ⟨⟨x29, "4/b/D", some 44⟩, [], true⟩,
    ⟨⟨x29, "4/b/E", some 45⟩, [], true⟩,
    ⟨⟨x29, "4/b/F", some 46⟩, [], true⟩,
    ⟨⟨x29, "4/b/G", some 47⟩, [], true⟩,
    ⟨⟨x29, "4/b/H", some 48⟩, [], true⟩,
    ⟨⟨x29, "4/b/I", some 49⟩, [], true⟩,
    ⟨⟨x29, "4/b/J", some 50⟩, [], true⟩,
    ⟨⟨x29, "4/b/K", some 51⟩, [], true⟩,
    ⟨⟨x29, "4/b/L", some 52⟩, [], true⟩,
    ⟨⟨x29, "4/b/M", some 53⟩, [], true⟩,
    ⟨⟨x29, "5", some 54⟩, [⟨.duty, "court", "provide disposition order copies to parties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "6", some 55⟩, [⟨.right, "person or state", "appeal order entered under this section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "6/a", some 56⟩, [⟨.effect, "appellate court review", "limited to unauthorized disposition claims", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "6/b", some 57⟩, [⟨.effect, "appellate court review", "limited to failure to comply claims", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "6/c", some 58⟩, [⟨.effect, "appellate court review", "limited to unsupported findings claims", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "7", some 59⟩, [⟨.right, "person under subsection (1)(a)(B)", "waive hearing under this section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 6, some 7, some 8, some 9, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56, some 57, some 58, some 59]⟩

noncomputable def c_s420A_206 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1/a", some 1⟩, [⟨.duty, "court", "direct Department prepare proposed release plan", ["conditional release is appropriate disposition"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Corrections", "submit release plan to court", [], [], "within 45 days of direction", "", "", [], ""⟩,
        ⟨.duty, "Department of Corrections", "incorporate court recommendations; consider OYA recommendations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/a/A", some 2⟩, [⟨.duty, "Department of Corrections", "include support services and program opportunities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/a/B", some 3⟩, [⟨.duty, "Department of Corrections", "include recommended release and supervision conditions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/a/C", some 4⟩, [⟨.duty, "Department of Corrections", "include level of supervision required", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/a/D", some 5⟩, [⟨.duty, "Department of Corrections", "include victim and community safety conditions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/a/E", some 6⟩, [⟨.duty, "Department of Corrections", "include payment schedule", ["sentence requires restitution, fines or fees"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/a/F", some 7⟩, [⟨.duty, "Department of Corrections", "include reform and rehabilitation conditions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/a/G", some 8⟩, [⟨.duty, "Department of Corrections", "include individual special conditions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/b", some 9⟩, [⟨.duty, "court", "return unapproved plan with recommended modifications", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Corrections", "submit revised plan to court", [], [], "within 15 days of receipt", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/c", some 10⟩, [⟨.duty, "court", "make changes and prepare final plan", ["revised plan not approved"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/c/A", some 11⟩, [⟨.duty, "person", "comply with post-release supervision conditions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/c/B", some 12⟩, [⟨.duty, "person", "follow direction and counsel of Department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/c/C", some 13⟩, [⟨.duty, "person", "answer all reasonable inquiries", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/c/D", some 14⟩, [⟨.duty, "person", "report to supervision officer as directed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/c/E", some 15⟩, [⟨.prohibition, "person", "possess dangerous weapon, deadly weapon, dangerous animal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/c/F", some 16⟩, [⟨.duty, "person", "respect and obey all laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/c/G", some 17⟩, [⟨.duty, "person", "participate in victim impact treatment program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/c/H", some 18⟩, [⟨.duty, "person", "pay ordered restitution, fines, fees; perform service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 19⟩, [⟨.duty, "court", "enter order conditionally releasing person", ["final release plan approved"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/a", some 20⟩, [⟨.duty, "court", "state conditions of release", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/b", some 21⟩, [⟨.duty, "court", "require person to comply fully", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/c", some 22⟩, [⟨.duty, "court", "confirm person received copy of conditions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/d", some 23⟩, [⟨.duty, "court", "continue commitment to legal custody of Department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/e", some 24⟩, [⟨.duty, "court", "provide Department or designee supervises person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/f", some 25⟩, [⟨.duty, "court", "provide supervision period is entire remainder", [], ["conditional release revoked or suspended"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/g", some 26⟩, [⟨.duty, "court", "require Department or designee submit progress reports", [], [], "within 90 days, then every 180 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3/a", some 28⟩, [⟨.effect, "conditionally released person", "remains within sentencing court jurisdiction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3/b", some 29⟩, [⟨.power, "court", "amend conditional release order", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "allow Department and person time to comment", [], [], "before entering amended order", "", "", [], ""⟩,
        ⟨.procedure, "court", "serve amended order on Department and person", [], [], "at least 15 days before effective", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3/c", some 32⟩, [⟨.power, "Department of Corrections", "adjust level of person's supervision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4/a", some 34⟩, [⟨.power, "officer", "detain person pending violation hearing", ["reasonable grounds of release violation"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Corrections", "file and serve notice and affidavit", [], [], "within 24 hours of custody", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4/b", some 35⟩, [⟨.duty, "court", "issue order to appear and show cause", ["probable violation found"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4/b/A", some 36⟩, [⟨.duty, "court", "serve order on person and district attorney", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4/b/B", some 37⟩, [], true⟩,
    ⟨⟨x30, "4/b/B/i", some 38⟩, [⟨.duty, "court", "provide written notice of hearing details", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4/b/B/ii", some 39⟩, [⟨.duty, "court", "provide notice of confrontation rights", [], ["good cause for no confrontation"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4/b/B/iii", some 40⟩, [⟨.duty, "court", "provide notice of subpoena and evidence rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4/b/B/iv", some 41⟩, [⟨.duty, "court", "provide notice of counsel appointment rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4/b/B/v", some 42⟩, [⟨.duty, "court", "provide notice of possible authorized sanctions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4/c", some 43⟩, [⟨.duty, "court", "hold hearing", [], [], "within 15 days of order", "", "", [], ""⟩,
        ⟨.power, "court", "order person detained pending hearing and disposition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4/d", some 44⟩, [], false⟩,
    ⟨⟨x30, "4/d/A", some 45⟩, [⟨.right, "person", "represented by counsel and appointed counsel", ["financially eligible", "timely colorable claim"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4/d/A/i", some 46⟩, [], true⟩,
    ⟨⟨x30, "4/d/A/ii", some 47⟩, [], true⟩,
    ⟨⟨x30, "4/d/A/iii", some 48⟩, [], true⟩,
    ⟨⟨x30, "4/d/B", some 49⟩, [⟨.duty, "Department of Corrections", "prove alleged violation by preponderance of evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4/d/C", some 50⟩, [⟨.effect, "state", "is party represented by district attorney", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4/d/D", some 51⟩, [⟨.effect, "ORS 183.450 (1) and (2)", "apply to hearing evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4/d/E", some 54⟩, [⟨.duty, "person", "establish good cause against revocation or suspension", ["violation found", "subsection (5) inapplicable"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4/d/F", some 55⟩, [⟨.duty, "court", "enter order with factual findings and sanctions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4/e", some 56⟩, [], true⟩,
    ⟨⟨x30, "4/e/A", some 57⟩, [⟨.penalty, "court", "adjust level of supervision", [], ["subsection (5) applies"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4/e/B", some 58⟩, [⟨.penalty, "court", "modify conditions of release", [], ["subsection (5) applies"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4/e/C", some 59⟩, [⟨.penalty, "court", "impose appropriate available local sanctions", [], ["subsection (5) applies"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4/e/D", some 60⟩, [⟨.penalty, "court", "suspend conditional release up to 180 days", [], ["subsection (5) applies"], "", "up to 180 days", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4/e/E", some 61⟩, [⟨.penalty, "court", "revoke conditional release", [], ["subsection (5) applies"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "5", some 62⟩, [⟨.duty, "court", "revoke conditional release and commit to custody", ["condition in 5/a, 5/b, or 5/c met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "5/a", some 63⟩, [⟨.effect, "court finding", "new criminal conviction triggers mandatory revocation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "5/b", some 64⟩, [⟨.effect, "court finding", "weapon or animal violation triggers mandatory revocation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "5/c", some 65⟩, [⟨.effect, "court finding", "two suspensions within 18 months trigger revocation", [], [], "", "twice within 18 months", "", [], ""⟩], true⟩,
    ⟨⟨x30, "6/a", some 67⟩, [⟨.right, "state, Department or person", "appeal conditional release order", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "appellate review", "limited to legal compliance claims", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "6/b", some 68⟩, [⟨.right, "state, Department or person", "appeal order under subsection (4) or (5)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "6/b/A", some 69⟩, [⟨.effect, "appellate review", "includes unauthorized disposition claims", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "6/b/B", some 70⟩, [⟨.effect, "appellate review", "includes legal compliance claims", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "6/b/C", some 71⟩, [⟨.effect, "appellate review", "includes lack of substantial evidence claims", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 28, some 29, some 32, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 54, some 55, some 56, some 57, some 58, some 59, some 60, some 61, some 62, some 63, some 64, some 65, some 67, some 68, some 69, some 70, some 71]⟩

noncomputable def c_s420A_220 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.power, "Oregon Youth Authority", "audit, allow and pay property damage claim", [], [], "", "", "from appropriated funds", [], ""⟩], true⟩,
    ⟨⟨x31, "1/a", some 1⟩, [⟨.effect, "claim condition", "arises from employment at OYA institution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/b", some 2⟩, [⟨.duty, "employee", "file written claim with employer", [], [], "within 180 days of discovery", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 3⟩, [], true⟩,
    ⟨⟨x31, "2/a", some 4⟩, [⟨.prohibition, "Oregon Youth Authority", "pay claim exceeding appropriated moneys in aggregate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/b", some 5⟩, [⟨.prohibition, "Oregon Youth Authority", "pay claim compensated by liability insurance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/c", some 6⟩, [⟨.prohibition, "Oregon Youth Authority", "pay claim caused by claimant conduct or negligence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 7⟩, [⟨.effect, "youth authority rejection decision", "final and not subject to review", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "section provisions", "do not affect other legal remedies available", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "4/a", some 9⟩, [⟨.duty, "youth authority", "deduct debt amount from award", ["debt fixed or no longer reviewable"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "4/b", some 10⟩, [⟨.duty, "youth authority", "request State Treasurer transfer deducted amount", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "evidence transfer by proper bookkeeping entries", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "transfer to General Fund", ["appropriate fund cannot be determined"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "4/c", some 11⟩, [⟨.effect, "debt owed to state", "satisfied to extent of amount transferred", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 9, some 10, some 11]⟩

noncomputable def c_s420A_223 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.establishment, "Juvenile Justice Information System", "established electronic information system", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "youth authority", "administer Juvenile Justice Information System", [], [], "", "", "through steering committee", [], ""⟩,
        ⟨.power, "youth authority", "adopt rules governing JJIS administration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/a", some 1⟩, [⟨.power, "youth authority", "adopt rules on information confidentiality", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/b", some 2⟩, [⟨.power, "youth authority", "adopt rules on state and county roles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/c", some 3⟩, [⟨.power, "youth authority", "adopt rules on county reporting requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 4⟩, [⟨.duty, "youth authority", "maintain JJIS according to CJIS standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3", some 5⟩, [⟨.duty, "counties", "provide required data elements at no cost", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "4/a", some 7⟩, [⟨.power, "youth authority or county", "disclose youth history and prognosis records", [], ["ORS 419A.257"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "4/a/A", some 8⟩, [⟨.power, "youth authority or county", "disclose records to government agency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "4/a/B", some 9⟩, [⟨.power, "youth authority or county", "disclose records to post-secondary education institution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "4/a/C", some 10⟩, [⟨.power, "youth authority or county", "disclose records to contracted person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "4/b", some 11⟩, [⟨.power, "youth authority or county", "disclose information for authorized rule purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "4/c", some 12⟩, [⟨.effect, "disclosed information", "retains privileged status", [], ["purposes authorized by this subsection"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "4/d", some 13⟩, [⟨.duty, "recipient of information", "preserve confidentiality of information", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s420A_250 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [], true⟩,
    ⟨⟨x33, "1/a", some 1⟩, [⟨.definition, "participant", "employee engaging in peer support check-in session", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/b", some 2⟩, [⟨.definition, "peer support check-in session", "meeting providing emotional and moral support", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/c", some 3⟩, [⟨.definition, "peer support communication", "communication made during or facilitating check-in session", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/d", some 4⟩, [⟨.definition, "peer support team member", "person described in subsection (3)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 5⟩, [⟨.duty, "peer support team member", "not disclose confidential peer support communications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 6⟩, [], true⟩,
    ⟨⟨x33, "3/a", some 7⟩, [], true⟩,
    ⟨⟨x33, "3/a/A", some 8⟩, [⟨.effect, "applicability", "requires designation by youth authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3/a/B", some 9⟩, [⟨.effect, "applicability", "requires designation by county juvenile department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3/b", some 10⟩, [⟨.effect, "applicability", "requires crisis support and referral training", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3/c", some 11⟩, [⟨.effect, "applicability", "requires annual continuing education", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4", some 12⟩, [⟨.exemption, "peer support communications", "not public records under ORS 192", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "5/a", some 14⟩, [⟨.prohibition, "participant or team member", "disclose confidential communications in adjudicatory proceeding", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "peer support communications", "not admissible in adjudicatory proceedings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "5/b", some 15⟩, [], true⟩,
    ⟨⟨x33, "5/b/A", some 16⟩, [⟨.effect, "disclosure limitation", "includes adjudicatory proceeding discovery", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "5/b/B", some 17⟩, [⟨.exemption, "disclosure limitation", "does not apply upon participant express consent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "6", some 18⟩, [⟨.exemption, "knowledge or materials acquired", "not restricted if otherwise discoverable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "7", some 19⟩, [], true⟩,
    ⟨⟨x33, "7/a", some 20⟩, [⟨.exemption, "suicide or homicide threat", "exempt from section protections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "7/b", some 21⟩, [⟨.exemption, "child or elderly abuse", "exempt from section protections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "7/c", some 22⟩, [⟨.exemption, "admission of criminal conduct", "exempt from section protections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "8", some 23⟩, [⟨.permission, "peer support team members", "communicate between themselves", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23]⟩

noncomputable def c_s420A_300 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [⟨.purpose, "Legislative Assembly", "declare policy on restorative justice communications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "restorative justice programs promote healing and rehabilitation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [⟨.purpose, "Legislative Assembly", "open communication requires confidentiality protections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 2⟩, [⟨.purpose, "Legislative Assembly", "facilitated dialogue communications are confidential and inadmissible", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s420A_305 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [⟨.definition, "facilitated dialogue communications", "all communications in OYA dialogue programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1", some 0⟩, [⟨.definition, "facilitated dialogue communications", "includes memoranda, forms and letters prepared", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [⟨.definition, "facilitated dialogue communications", "includes intake, preparation, meeting and post-dialogue communications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 2⟩, [⟨.definition, "facilitated dialogue communications", "includes materials and recordings submitted to letter-bank", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s420A_310 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [⟨.right, "program personnel", "refuse compelled testimony or evidence", [], ["rules under ORS 420A.315"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 1⟩, [⟨.exemption, "program personnel", "not civilly liable for program assistance", [], ["bad faith, malicious intent or willful disregard"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3", some 2⟩, [⟨.duty, "any person", "keep program communications confidential", [], ["rules under ORS 420A.315"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "4", some 3⟩, [⟨.prohibition, "tribunal", "admit program communications as evidence", [], ["rules under ORS 420A.315"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s420A_315 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [⟨.power, "Oregon Youth Authority", "adopt rules under ORS 420A.300 to 420A.315", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s420A_005, c_s420A_010, c_s420A_012, c_s420A_014, c_s420A_015, c_s420A_017, c_s420A_020, c_s420A_021, c_s420A_022, c_s420A_023, c_s420A_025, c_s420A_030, c_s420A_032, c_s420A_035, c_s420A_040, c_s420A_100, c_s420A_105, c_s420A_108, c_s420A_111, c_s420A_115, c_s420A_120, c_s420A_122, c_s420A_125, c_s420A_130, c_s420A_135, c_s420A_145, c_s420A_147, c_s420A_155, c_s420A_200, c_s420A_203, c_s420A_206, c_s420A_220, c_s420A_223, c_s420A_250, c_s420A_300, c_s420A_305, c_s420A_310, c_s420A_315]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s420A_005, c_s420A_010, c_s420A_012, c_s420A_014, c_s420A_015, c_s420A_017, c_s420A_020, c_s420A_021, c_s420A_022, c_s420A_023, c_s420A_025, c_s420A_030, c_s420A_032, c_s420A_035, c_s420A_040, c_s420A_100, c_s420A_105, c_s420A_108, c_s420A_111, c_s420A_115, c_s420A_120, c_s420A_122, c_s420A_125, c_s420A_130, c_s420A_135, c_s420A_145, c_s420A_147, c_s420A_155, c_s420A_200, c_s420A_203, c_s420A_206].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s420A_220, c_s420A_223, c_s420A_250, c_s420A_300, c_s420A_305, c_s420A_310, c_s420A_315].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T420A.N0
