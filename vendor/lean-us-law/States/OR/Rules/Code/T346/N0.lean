import UsLaw.Kernel.Norm
import States.OR.Code.T346.S0

namespace States.OR.Rules.Code.T346.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T346.«s346.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T346.«s346.015»
noncomputable abbrev x2 : Sec := States.OR.Code.T346.«s346.017»
noncomputable abbrev x3 : Sec := States.OR.Code.T346.«s346.019»
noncomputable abbrev x4 : Sec := States.OR.Code.T346.«s346.020»
noncomputable abbrev x5 : Sec := States.OR.Code.T346.«s346.030»
noncomputable abbrev x6 : Sec := States.OR.Code.T346.«s346.035»
noncomputable abbrev x7 : Sec := States.OR.Code.T346.«s346.041»
noncomputable abbrev x8 : Sec := States.OR.Code.T346.«s346.047»
noncomputable abbrev x9 : Sec := States.OR.Code.T346.«s346.055»
noncomputable abbrev x10 : Sec := States.OR.Code.T346.«s346.070»
noncomputable abbrev x11 : Sec := States.OR.Code.T346.«s346.080»
noncomputable abbrev x12 : Sec := States.OR.Code.T346.«s346.090»
noncomputable abbrev x13 : Sec := States.OR.Code.T346.«s346.091»
noncomputable abbrev x14 : Sec := States.OR.Code.T346.«s346.110»
noncomputable abbrev x15 : Sec := States.OR.Code.T346.«s346.120»
noncomputable abbrev x16 : Sec := States.OR.Code.T346.«s346.130»
noncomputable abbrev x17 : Sec := States.OR.Code.T346.«s346.140»
noncomputable abbrev x18 : Sec := States.OR.Code.T346.«s346.150»
noncomputable abbrev x19 : Sec := States.OR.Code.T346.«s346.160»
noncomputable abbrev x20 : Sec := States.OR.Code.T346.«s346.165»
noncomputable abbrev x21 : Sec := States.OR.Code.T346.«s346.167»
noncomputable abbrev x22 : Sec := States.OR.Code.T346.«s346.169»
noncomputable abbrev x23 : Sec := States.OR.Code.T346.«s346.170»
noncomputable abbrev x24 : Sec := States.OR.Code.T346.«s346.180»
noncomputable abbrev x25 : Sec := States.OR.Code.T346.«s346.240»
noncomputable abbrev x26 : Sec := States.OR.Code.T346.«s346.250»
noncomputable abbrev x27 : Sec := States.OR.Code.T346.«s346.260»
noncomputable abbrev x28 : Sec := States.OR.Code.T346.«s346.265»
noncomputable abbrev x29 : Sec := States.OR.Code.T346.«s346.270»
noncomputable abbrev x30 : Sec := States.OR.Code.T346.«s346.290»
noncomputable abbrev x31 : Sec := States.OR.Code.T346.«s346.300»
noncomputable abbrev x32 : Sec := States.OR.Code.T346.«s346.315»
noncomputable abbrev x33 : Sec := States.OR.Code.T346.«s346.510»
noncomputable abbrev x34 : Sec := States.OR.Code.T346.«s346.520»
noncomputable abbrev x35 : Sec := States.OR.Code.T346.«s346.525»
noncomputable abbrev x36 : Sec := States.OR.Code.T346.«s346.530»
noncomputable abbrev x37 : Sec := States.OR.Code.T346.«s346.540»
noncomputable abbrev x38 : Sec := States.OR.Code.T346.«s346.543»
noncomputable abbrev x39 : Sec := States.OR.Code.T346.«s346.546»
noncomputable abbrev x40 : Sec := States.OR.Code.T346.«s346.550»
noncomputable abbrev x41 : Sec := States.OR.Code.T346.«s346.553»
noncomputable abbrev x42 : Sec := States.OR.Code.T346.«s346.556»
noncomputable abbrev x43 : Sec := States.OR.Code.T346.«s346.560»
noncomputable abbrev x44 : Sec := States.OR.Code.T346.«s346.563»
noncomputable abbrev x45 : Sec := States.OR.Code.T346.«s346.565»
noncomputable abbrev x46 : Sec := States.OR.Code.T346.«s346.567»
noncomputable abbrev x47 : Sec := States.OR.Code.T346.«s346.569»
noncomputable abbrev x48 : Sec := States.OR.Code.T346.«s346.570»
noncomputable abbrev x49 : Sec := States.OR.Code.T346.«s346.991»

noncomputable def c_s346_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.duty, "Superintendent of Public Instruction", "provide free training and education services", [], [], "", "", "Marion County school", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.duty, "Superintendent of Public Instruction", "indicate facilities serving as Oregon School for Deaf", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.power, "Superintendent of Public Instruction", "order change in purpose and use of facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.effect, "Oregon School for the Deaf", "operated primarily for qualifying deaf/blind children", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s346_015 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.duty, "education agency", "notify local developmental disabilities program", [], [], "prior to IEP or 504 meeting", "", "", [], ""⟩,
        ⟨.duty, "case manager", "evaluate need for alternative residential care", [], [], "", "", "with Department of Human Services", [], ""⟩,
        ⟨.permission, "school district", "proceed with IEP or 504 meeting", ["community resources unavailable to meet evaluated needs"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.permission, "education agency", "initiate procedure for child without developmental disability", ["treatment or residential issue prompts placement"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [], true⟩,
    ⟨⟨x1, "3/a", some 3⟩, [], true⟩,
    ⟨⟨x1, "3/a/A", some 4⟩, [⟨.prohibition, "school district", "place child in school", [], ["district superintendent declares FAPE unavailable", "least restrictive"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/a/B", some 5⟩, [⟨.prohibition, "school district", "place child in school", [], ["district superintendent declares reasonable accommodations unavailable"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/b", some 6⟩, [⟨.prohibition, "school district", "place child in school", [], ["parent or guardian consents under board rules"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 7⟩, [⟨.power, "State Board of Education", "determine LEA procedures by rule", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s346_017 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.power, "Superintendent of Public Instruction", "enroll nonresident student in school", [], ["priority to Oregon resident students"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.power, "Superintendent of Public Instruction", "charge tuition and fees to enrolled nonresident student", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.effect, "nonresident student enrolled", "not considered resident of any school district", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s346_019 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.establishment, "State of Oregon", "Educational Facilities Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Department of Education", "tuition and fees deposited into fund; interest credited", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Education", "bear ORS 346.017 administration expenses from fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.appropriation, "Department of Education", "continuously appropriated for school operated under ORS 346.010", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s346_020 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "Superintendent of Public Instruction", "prescribe course of instruction for enrolled students", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Board of Education", "adopt procedures for placement, services, and operation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.duty, "Superintendent of Public Instruction", "select director for school", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Superintendent of Public Instruction", "select personnel or delegate selection to director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.duty, "Superintendent of Public Instruction", "control enrolled persons; direct care and welfare", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s346_030 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.duty, "applicant for admission", "apply to Department of Education on department forms", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s346_035 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.duty, "Department of Education", "notify disabilities program of 504 plan and review", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s346_041 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "resident school district", "provide transportation for pupils attending school", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "resident school district", "provide transportation directly or by agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.effect, "actual and necessary transportation expenses", "approved transportation costs under ORS 327.006 and 327.033", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.duty, "resident school district", "reimburse department for transportation costs", [], [], "within 10 days after invoice", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 3⟩, [⟨.appropriation, "Department of Education", "payments deposited to Special Education Transportation Revolving Account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Department of Education", "account continuously appropriated to department for transportation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 4⟩, [⟨.appropriation, "State Treasurer", "transfer balance over $70,000 to General Fund", [], [], "as of September 1 of any year", "$70,000", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s346_047 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.power, "State Board of Education", "receive, take, and hold property for school", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Board of Education", "sell, transfer, or convey property pursuant to authority", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s346_055 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "Department of Education", "deposit student funds with State Treasurer", [], [], "", "", "trust account separate from General Fund", [], ""⟩,
        ⟨.effect, "interest earned by account", "credited to the account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.definition, "funds", "moneys deposited or derived for students", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.power, "Department of Education", "receive student funds", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "carry funds in separate school accounts", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "State Treasurer", "credit funds to state governmental funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 3⟩, [⟨.permission, "Department of Education", "disburse funds by checks upon Treasurer", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Education", "be accountable for handling accounts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s346_070 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.right, "qualifying student", "apply for state grant-in-aid", [], ["subsection (3)"], "", "", "", [], ""⟩,
        ⟨.power, "Department of Education", "make grant contingent on attending school", ["grant approved by Superintendent"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.effect, "grants-in-aid", "not exceed $1,000 per fiscal year", [], [], "", "max $1,000", "", [], ""⟩,
        ⟨.appropriation, "Department of Education", "pay grants from appropriated funds", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Board of Education", "adopt rules to carry out section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.prohibition, "qualifying student", "receive grant-in-aid exceeding seven years", [], [], "exceeding 7 years", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s346_080 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.duty, "Department of Education", "give ORS 332.554 notice to employees", [], [], "", "", "Oregon School for the Deaf", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s346_090 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.purpose, "Legislative Assembly", "ORS 346.091 cited Deaf Students' Bill of Rights", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s346_091 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.definition, "school district", "common, union high, ESD, state school", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.purpose, "Legislative Assembly", "declare rights and potential of children", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [], true⟩,
    ⟨⟨x13, "3/a", some 3⟩, [⟨.duty, "school districts", "provide screening, assessment, and continuing evaluation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/b", some 4⟩, [⟨.duty, "school districts", "provide individualized early intervention", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/c", some 5⟩, [⟨.duty, "school districts", "inform parents and provide participation opportunities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/d", some 6⟩, [⟨.duty, "school districts", "strive to provide role model opportunities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/e", some 7⟩, [⟨.duty, "school districts", "provide peer meeting opportunities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/f", some 8⟩, [⟨.duty, "school districts", "provide direct instruction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/g", some 9⟩, [⟨.duty, "school districts", "ensure IEP or 504 plans include plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/h", some 10⟩, [⟨.duty, "school districts", "provide placement best suited to needs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/i", some 11⟩, [⟨.duty, "school districts", "provide considerations across placement options", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/j", some 12⟩, [⟨.duty, "school districts", "provide full certified support services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/k", some 13⟩, [⟨.duty, "school districts", "provide full communication access to programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/L", some 14⟩, [⟨.duty, "school districts", "ensure parents receive professional information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/m", some 15⟩, [⟨.duty, "school districts", "ensure direct access to mental health services", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s346_110 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [], true⟩,
    ⟨⟨x14, "1", some 0⟩, [⟨.definition, "Commission", "Commission for the Blind", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.definition, "Person who is blind", "person meeting specified visual acuity criteria", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.definition, "Person with a visual impairment", "blind, seriously impaired vision, or degenerative condition", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s346_120 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.establishment, "Legislative Assembly", "Commission for the Blind", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "Commission for the Blind", "establish and administer programs for blind", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [], true⟩,
    ⟨⟨x15, "2/a", some 2⟩, [⟨.duty, "Commission for the Blind", "regularly review financial statements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/b", some 3⟩, [⟨.duty, "Commission for the Blind", "participate in budget development", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/c", some 4⟩, [⟨.duty, "Commission for the Blind", "direct resources to implement program goals", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s346_130 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.establishment, "Governor", "appoint seven Commission members", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [⟨.duty, "Governor", "appoint four legally blind members", [], [], "", "4 members", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b", some 2⟩, [⟨.duty, "Governor", "appoint three members from specified areas", [], [], "", "3 members; max 1 per area", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 3⟩, [⟨.effect, "member term of office", "four years; max three consecutive terms", [], [], "", "4 years; max 3 terms", "", [], ""⟩,
        ⟨.duty, "Governor", "fill vacancy for unexpired term", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Governor", "remove member absent from required meetings", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "service of two or more years", "considered full term", [], [], "", "2 or more years", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 4⟩, [⟨.effect, "Commission appointments", "subject to Senate confirmation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 5⟩, [⟨.duty, "Commission for the Blind", "hold meetings at least bimonthly", [], [], "at least once every 2 months", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 6⟩, [⟨.right, "each member", "compensation and expenses under ORS 292.495", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s346_140 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.duty, "Commission for the Blind", "employ administrator, staff, and fix compensation", [], ["otherwise regulated by law"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s346_150 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.power, "Commission for the Blind", "promulgate rules to carry out provisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.power, "Commission for the Blind", "make and enforce records custody rules", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "any receiving entity", "limit use of furnished records", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s346_160 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.duty, "Commission for the Blind", "compile and maintain register of blind", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s346_165 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.prohibition, "Commission for the Blind", "disclose or use register and records", [], ["directly connected program purposes"], "", "", "", [], ""⟩,
        ⟨.effect, "register and records", "considered confidential", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.effect, "minutes, official actions, and accounts", "public writings available for inspection", [], ["subsection (1)", "ORS 346.150(2)", "ORS 346.167"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s346_167 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.prohibition, "any person or agency", "solicit, disclose, or use name lists", [], ["directly connected program purposes"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s346_169 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.duty, "public or private agency", "furnish requested records to designated agency", ["blind person requests exchange", "u:ORS 346.165", "ORS 346.167"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.power, "guardian of blind person", "request exchange under subsection (1)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [⟨.definition, "record", "name, address, medical and other designated records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 3⟩, [⟨.effect, "records exchange request", "subject to specified confidentiality statutes", ["where appropriate"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s346_170 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.duty, "Commission for the Blind", "maintain sight conservation and restoration program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.power, "Commission for the Blind", "arrange and pay for eye examinations, treatment", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s346_180 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.duty, "Commission for the Blind", "maintain vocational rehabilitation services program", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s346_240 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.power, "Department of Administrative Services", "draw warrant up to $1,500", [], [], "", "not exceeding $1,500", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.duty, "Commission for the Blind", "file vouchers for warrants with department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 2⟩, [⟨.duty, "Commission for the Blind", "designate fund recipient before receiving moneys", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s346_250 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.power, "Commission for the Blind", "establish social and educational services program", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s346_260 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [], true⟩,
    ⟨⟨x27, "1", some 0⟩, [⟨.duty, "Commission for the Blind", "cooperate with Department of Human Services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.duty, "Commission for the Blind", "investigate applicant and make recommendations", ["requested by department"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s346_265 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.power, "Commission for the Blind", "enter into federal agreements and accept grants", [], [], "", "", "", [], ""⟩,
        ⟨.establishment, "Legislative Assembly", "designate commission to receive federal funds", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s346_270 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.power, "Commission for the Blind", "receive gifts and expend for purposes", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Commission for the Blind", "deposit gifts with State Treasurer", [], [], "", "", "account separate from General Fund", [], ""⟩,
        ⟨.effect, "interest earned by account", "credited to the account", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s346_290 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.establishment, "State Treasury", "Commission for the Blind Account", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Commission for the Blind", "pay received moneys into account", [], ["ORS 346.270", "ORS 346.569"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.appropriation, "Legislative Assembly", "continuously appropriate account moneys to commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 2⟩, [⟨.duty, "Commission for the Blind", "keep cumulative record of deposited moneys", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s346_300 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.power, "Commission for the Blind", "require fingerprints for criminal records checks", ["worker or applicant", "qualifying position"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x31, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x31, "2", some 3⟩, [], true⟩,
    ⟨⟨x31, "2/a", some 4⟩, [], true⟩,
    ⟨⟨x31, "2/b", some 5⟩, [], true⟩],
    [none, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s346_315 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.establishment, "State Treasury", "Blind and Visually Impaired Student Fund", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "interest earned by fund", "credited to the fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [⟨.appropriation, "Legislative Assembly", "continuously appropriate fund to Education Department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2/a", some 2⟩, [⟨.purpose, "Department of Education", "assist students in receiving community resources", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2/b", some 3⟩, [⟨.purpose, "Department of Education", "supplement regional program expanded core curriculum funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2/c", some 4⟩, [⟨.purpose, "Department of Education", "coordinate professional development of service providers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2/d", some 5⟩, [⟨.purpose, "Department of Education", "provide technical assistance for educational services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2/e", some 6⟩, [⟨.purpose, "Department of Education", "coordinate activities for blind students", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3", some 7⟩, [⟨.duty, "Department of Education", "ensure moneys supplement and not supplant", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s346_510 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [], true⟩,
    ⟨⟨x33, "1", some 0⟩, [⟨.definition, "Cafeteria", "food-dispensing facility meeting specified criteria", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x33, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x33, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x33, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x33, "2", some 5⟩, [⟨.definition, "Healthy vending item", "meaning given by commission rules", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "local vending item", "meaning given by commission rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 6⟩, [⟨.definition, "Person who is blind", "person certified meeting specified visual criteria", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4", some 7⟩, [⟨.definition, "Political subdivision", "local government, municipality, town or village", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "5", some 8⟩, [⟨.definition, "Public building", "public real property occupied by state/local entity", [], ["specified schools and public corporations"], "", "", "", [], ""⟩,
        ⟨.definition, "property", "public real property occupied by state/local entity", [], ["specified schools and public corporations"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "6", some 9⟩, [⟨.definition, "Vending facility", "equipment, vending machines, cafeterias, snack bars", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "6/a", some 10⟩, [], true⟩,
    ⟨⟨x33, "6/b", some 11⟩, [], true⟩,
    ⟨⟨x33, "6/c", some 12⟩, [], true⟩,
    ⟨⟨x33, "7", some 13⟩, [⟨.definition, "Vending facility manager", "licensed blind person operating vending facility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "7/a", some 14⟩, [], true⟩,
    ⟨⟨x33, "7/b", some 15⟩, [], true⟩,
    ⟨⟨x33, "7/c", some 16⟩, [], true⟩,
    ⟨⟨x33, "8", some 17⟩, [⟨.definition, "Vending machine", "manual, coin, or electronic payment vending machine", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "9", some 18⟩, [⟨.definition, "Visitor venue", "publicly operated convention, zoo, arts, sports facility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "9/a", some 19⟩, [], true⟩,
    ⟨⟨x33, "9/b", some 20⟩, [], true⟩,
    ⟨⟨x33, "9/c", some 21⟩, [], true⟩,
    ⟨⟨x33, "9/d", some 22⟩, [], true⟩,
    ⟨⟨x33, "9/e", some 23⟩, [], true⟩,
    ⟨⟨x33, "9/f", some 24⟩, [], true⟩,
    ⟨⟨x33, "9/g", some 25⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25]⟩

noncomputable def c_s346_520 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.right, "licensed blind persons", "priorities and preferences for vending facilities", ["maintenance entity finds proper operation possible"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [], true⟩,
    ⟨⟨x34, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x34, "2/a/A", some 3⟩, [⟨.prohibition, "maintaining entity", "charge rental space fee", [], [], "", "", "public building or property vending facility", [], ""⟩], true⟩,
    ⟨⟨x34, "2/a/B", some 4⟩, [⟨.prohibition, "maintaining entity", "charge utility costs", [], [], "", "", "public building or property vending facility", [], ""⟩], true⟩,
    ⟨⟨x34, "2/a/C", some 5⟩, [⟨.prohibition, "maintaining entity", "charge for priority, permit, license, lease", [], [], "", "", "public building or property vending facility", [], ""⟩], true⟩,
    ⟨⟨x34, "2/b", some 6⟩, [⟨.prohibition, "maintaining entity", "require payment of commission, gratuity, revenue", [], [], "", "", "public building or property vending facility", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 7⟩, [⟨.exemption, "DOT and TIC", "charges prohibition under subsection (2) does not apply", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "DOT and TIC", "refrain from charging rental or utility costs", [], [], "", "", "subject to available funds", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s346_525 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [], true⟩,
    ⟨⟨x35, "1/a", some 1⟩, [⟨.duty, "state", "grant priority to blind persons for vending facilities", [], ["cafeterias", "community college or visitor venue"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/a/A", some 2⟩, [], true⟩,
    ⟨⟨x35, "1/a/B", some 3⟩, [], true⟩,
    ⟨⟨x35, "1/b", some 4⟩, [⟨.duty, "state", "grant priority to blind persons for vending machines", [], [], "", "", "visitor venues", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 5⟩, [], true⟩,
    ⟨⟨x35, "2/a", some 6⟩, [⟨.duty, "state", "grant preference to blind persons for cafeterias", [], ["visitor venues"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/b", some 7⟩, [⟨.duty, "state", "grant preference to blind persons for vending facilities", [], [], "", "", "community colleges", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 8⟩, [], true⟩,
    ⟨⟨x35, "3/a", some 9⟩, [], true⟩,
    ⟨⟨x35, "3/a/A", some 10⟩, [⟨.duty, "state agency or subdivision", "notify commission and allow determination of capability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3/a/B", some 11⟩, [⟨.duty, "state agency or subdivision", "offer right of first refusal to commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3/a/C", some 12⟩, [⟨.duty, "state agency or subdivision", "refrain from charging prohibited amounts under ORS 346.520(2)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3/a/D", some 13⟩, [⟨.duty, "state agency or subdivision", "procure vending service from commission", ["offered under commission direction", "meets agency quality and quantity needs"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3/a/D/i", some 14⟩, [], true⟩,
    ⟨⟨x35, "3/a/D/ii", some 15⟩, [], true⟩,
    ⟨⟨x35, "3/b", some 16⟩, [], true⟩,
    ⟨⟨x35, "3/b/A", some 17⟩, [⟨.duty, "state agency or subdivision", "notify commission and allow determination of capability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3/b/B", some 18⟩, [⟨.duty, "state agency or subdivision", "procure vending service from commission", ["offered under commission direction", "meets quality needs", "bid equals others"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3/b/B/i", some 19⟩, [], true⟩,
    ⟨⟨x35, "3/b/B/ii", some 20⟩, [], true⟩,
    ⟨⟨x35, "3/b/B/iii", some 21⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s346_530 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [], true⟩,
    ⟨⟨x36, "1/a", some 1⟩, [⟨.duty, "maintaining entity", "notify Commission annually of vending locations", [], [], "annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/b", some 2⟩, [⟨.duty, "maintaining entity", "inform Commission of pending vending facility actions", [], [], "at least 30 days prior", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/c", some 3⟩, [⟨.duty, "maintaining entity", "inform Commission of planned or potential vending locations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 4⟩, [⟨.duty, "maintaining entity", "notify Commission in writing of refusal reasons", ["commission offer refused for other reasons"], [], "", "", "", [], ""⟩,
        ⟨.duty, "maintaining entity", "offer Commission opportunity to resolve concerns", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3", some 5⟩, [⟨.effect, "noncompliant vending facility contract", "null and void", ["entered into after July 1, 1975"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s346_540 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [], true⟩,
    ⟨⟨x37, "1/a", some 1⟩, [⟨.duty, "Commission for the Blind", "survey public properties and advise maintaining entities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/b", some 2⟩, [⟨.duty, "Commission for the Blind", "establish vending facilities and enter operating agreements", ["maintaining entity consents", "location suitable"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/c", some 3⟩, [⟨.duty, "Commission for the Blind", "recruit, select, train, license, install managers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/d", some 4⟩, [⟨.power, "Commission for the Blind", "adopt rules for proper facility operation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/e", some 5⟩, [⟨.duty, "Commission for the Blind", "provide for continued operation if manager unavailable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/f", some 6⟩, [⟨.duty, "Commission for the Blind", "submit annual report to legislative interim committees", [], [], "not later than January 15 annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 7⟩, [⟨.power, "Commission for the Blind", "enter agreements under ORS chapter 190", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3", some 8⟩, [⟨.duty, "maintaining entity", "inform Commission in writing why consent denied", ["consent to establish facility not given"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s346_543 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [⟨.power, "Commission for the Blind", "aid persons with visual impairments with equipment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [⟨.power, "Commission for the Blind", "transfer ownership of equipment to blind person", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s346_546 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [⟨.duty, "Commission for the Blind", "ensure active participation of consumer committee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [⟨.duty, "Commission for the Blind", "provide relevant data and information to committee", [], [], "timely", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "3", some 2⟩, [⟨.power, "Commission for the Blind", "final authority and responsibility for program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "4", some 3⟩, [⟨.duty, "Commission for the Blind", "provide written explanation for rejected committee recommendations", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s346_550 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "", none⟩, [⟨.prohibition, "vending facility operator", "sell unapproved commodities and articles", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s346_553 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "1", some 0⟩, [⟨.permission, "vending facility manager", "contract with approved subcontractor", ["written approval from Commission"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2", some 1⟩, [], true⟩,
    ⟨⟨x41, "2/a", some 2⟩, [⟨.duty, "Commission for the Blind", "consider service quality before approving subcontractor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2/b", some 3⟩, [⟨.duty, "Commission for the Blind", "consider product storage requirements before approving subcontractor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "3", some 4⟩, [⟨.power, "Commission for the Blind", "increase percentage of net proceeds collected", ["manager contracts with subcontractor"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "4/a", some 6⟩, [⟨.duty, "Commission for the Blind", "establish list of approved subcontractors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "4/b", some 7⟩, [⟨.duty, "business enterprise consumer committee", "actively participate in developing approval criteria", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "4/c", some 8⟩, [⟨.duty, "Commission for the Blind", "consult with DAS in establishing list", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "4/d", some 9⟩, [⟨.power, "Commission for the Blind", "revise list through procurement process with DAS", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "4/e", some 10⟩, [⟨.power, "Commission for the Blind", "give preference to certain qualifying subcontractors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "4/f", some 11⟩, [⟨.effect, "agreement with subcontractor", "subject to ORS chapters 279A and 279B", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "5", some 12⟩, [⟨.power, "Commission for the Blind", "determine by rule permitted subcontractor services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "6/a", some 14⟩, [⟨.duty, "vending facility manager", "fulfill statement requirements and obligations solely", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "vending facility manager", "include subcontractor term imposing Commission liability", [], ["Commission gives written approval"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "6/b", some 15⟩, [⟨.exemption, "Commission for the Blind", "not liable for manager-subcontractor claims", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "7", some 16⟩, [⟨.power, "Commission for the Blind", "adopt rules for assigning managers", ["with committee participation"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 14, some 15, some 16]⟩

noncomputable def c_s346_556 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "1", some 0⟩, [⟨.power, "Commission for the Blind", "adopt rule on full-time employment statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/a", some 1⟩, [⟨.duty, "Commission for the Blind", "describe weekly contact requirements in statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/b", some 2⟩, [⟨.duty, "Commission for the Blind", "describe facility inspection requirements in statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/c", some 3⟩, [⟨.duty, "Commission for the Blind", "describe work log requirements in statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2", some 4⟩, [⟨.duty, "Commission for the Blind", "include active participation of committee developing statement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s346_560 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "", none⟩, [⟨.duty, "vending facility manager", "comply with applicable local policies, laws, ordinances", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s346_563 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "", none⟩, [⟨.permission, "surviving spouse or partner", "operate vending facility to wind down", [], [], "up to six months or expiration", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s346_565 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "1", some 0⟩, [⟨.right, "blind manager or employee", "participate in state employee health plan", [], [], "", "", "at own expense", [], ""⟩], true⟩,
    ⟨⟨x45, "2", some 1⟩, [⟨.right, "blind manager", "participate in state deferred compensation plan", ["participation does not affect tax status"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "3", some 2⟩, [⟨.effect, "managers and employees", "considered eligible state employees", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s346_567 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "1", some 0⟩, [⟨.duty, "Commission for the Blind", "collect percentage of vending facility net proceeds", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Commission for the Blind", "deposit collected moneys into statutory fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2", some 1⟩, [⟨.power, "Commission for the Blind", "determine percentage by rule and in agreement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s346_569 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "1", some 0⟩, [⟨.establishment, "Commission for the Blind", "establish vending facility net proceeds fund", [], [], "", "", "State Treasury", [], ""⟩,
        ⟨.procedure, "Commission for the Blind", "disburse from special checking account by check", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "account interest", "credited to account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "2", some 1⟩, [⟨.purpose, "fund moneys", "maintain, replace, and purchase equipment", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Commission for the Blind", "fund continuously appropriated for statutory purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x47, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x47, "2/c", some 4⟩, [⟨.purpose, "fund moneys", "fund management services and training", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "2/d", some 5⟩, [⟨.purpose, "fund moneys", "ensure fair minimum return to managers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "2/e", some 6⟩, [⟨.purpose, "fund moneys", "fund retirement, healthcare, paid leave benefits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "3", some 7⟩, [⟨.duty, "Commission for the Blind", "provide quarterly account reports to Governor and managers", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s346_570 : Coverage :=
  ⟨x48, [
    ⟨⟨x48, "1", some 0⟩, [⟨.exemption, "pre-1957 vending facility operators", "ORS 346.510 to 346.570 do not affect", [], ["ORS 346.530(2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "2", some 1⟩, [⟨.right, "operating blind person", "participate in authorized program", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Commission for the Blind", "negotiate and purchase necessary vending equipment", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s346_991 : Coverage :=
  ⟨x49, [
    ⟨⟨x49, "", none⟩, [⟨.penalty, "violator of ORS 346.167", "Class C misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s346_010, c_s346_015, c_s346_017, c_s346_019, c_s346_020, c_s346_030, c_s346_035, c_s346_041, c_s346_047, c_s346_055, c_s346_070, c_s346_080, c_s346_090, c_s346_091, c_s346_110, c_s346_120, c_s346_130, c_s346_140, c_s346_150, c_s346_160, c_s346_165, c_s346_167, c_s346_169, c_s346_170, c_s346_180, c_s346_240, c_s346_250, c_s346_260, c_s346_265, c_s346_270, c_s346_290, c_s346_300, c_s346_315, c_s346_510, c_s346_520, c_s346_525, c_s346_530, c_s346_540, c_s346_543, c_s346_546, c_s346_550, c_s346_553, c_s346_556, c_s346_560, c_s346_563, c_s346_565, c_s346_567, c_s346_569, c_s346_570, c_s346_991]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s346_010, c_s346_015, c_s346_017, c_s346_019, c_s346_020, c_s346_030, c_s346_035, c_s346_041, c_s346_047, c_s346_055, c_s346_070, c_s346_080, c_s346_090, c_s346_091, c_s346_110, c_s346_120, c_s346_130, c_s346_140, c_s346_150, c_s346_160, c_s346_165, c_s346_167, c_s346_169, c_s346_170, c_s346_180, c_s346_240, c_s346_250, c_s346_260, c_s346_265, c_s346_270, c_s346_290, c_s346_300, c_s346_315, c_s346_510, c_s346_520, c_s346_525, c_s346_530, c_s346_540, c_s346_543, c_s346_546, c_s346_550, c_s346_553, c_s346_556, c_s346_560, c_s346_563, c_s346_565, c_s346_567, c_s346_569, c_s346_570, c_s346_991].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T346.N0
