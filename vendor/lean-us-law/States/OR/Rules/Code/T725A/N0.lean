import UsLaw.Kernel.Norm
import States.OR.Code.T725A.S0

namespace States.OR.Rules.Code.T725A.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T725A.«s725A.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T725A.«s725A.012»
noncomputable abbrev x2 : Sec := States.OR.Code.T725A.«s725A.020»
noncomputable abbrev x3 : Sec := States.OR.Code.T725A.«s725A.022»
noncomputable abbrev x4 : Sec := States.OR.Code.T725A.«s725A.024»
noncomputable abbrev x5 : Sec := States.OR.Code.T725A.«s725A.026»
noncomputable abbrev x6 : Sec := States.OR.Code.T725A.«s725A.028»
noncomputable abbrev x7 : Sec := States.OR.Code.T725A.«s725A.030»
noncomputable abbrev x8 : Sec := States.OR.Code.T725A.«s725A.032»
noncomputable abbrev x9 : Sec := States.OR.Code.T725A.«s725A.034»
noncomputable abbrev x10 : Sec := States.OR.Code.T725A.«s725A.036»
noncomputable abbrev x11 : Sec := States.OR.Code.T725A.«s725A.038»
noncomputable abbrev x12 : Sec := States.OR.Code.T725A.«s725A.040»
noncomputable abbrev x13 : Sec := States.OR.Code.T725A.«s725A.050»
noncomputable abbrev x14 : Sec := States.OR.Code.T725A.«s725A.052»
noncomputable abbrev x15 : Sec := States.OR.Code.T725A.«s725A.054»
noncomputable abbrev x16 : Sec := States.OR.Code.T725A.«s725A.056»
noncomputable abbrev x17 : Sec := States.OR.Code.T725A.«s725A.058»
noncomputable abbrev x18 : Sec := States.OR.Code.T725A.«s725A.060»
noncomputable abbrev x19 : Sec := States.OR.Code.T725A.«s725A.062»
noncomputable abbrev x20 : Sec := States.OR.Code.T725A.«s725A.064»
noncomputable abbrev x21 : Sec := States.OR.Code.T725A.«s725A.080»
noncomputable abbrev x22 : Sec := States.OR.Code.T725A.«s725A.082»
noncomputable abbrev x23 : Sec := States.OR.Code.T725A.«s725A.084»
noncomputable abbrev x24 : Sec := States.OR.Code.T725A.«s725A.086»
noncomputable abbrev x25 : Sec := States.OR.Code.T725A.«s725A.090»
noncomputable abbrev x26 : Sec := States.OR.Code.T725A.«s725A.092»
noncomputable abbrev x27 : Sec := States.OR.Code.T725A.«s725A.500»
noncomputable abbrev x28 : Sec := States.OR.Code.T725A.«s725A.503»
noncomputable abbrev x29 : Sec := States.OR.Code.T725A.«s725A.506»
noncomputable abbrev x30 : Sec := States.OR.Code.T725A.«s725A.509»
noncomputable abbrev x31 : Sec := States.OR.Code.T725A.«s725A.512»
noncomputable abbrev x32 : Sec := States.OR.Code.T725A.«s725A.515»
noncomputable abbrev x33 : Sec := States.OR.Code.T725A.«s725A.518»
noncomputable abbrev x34 : Sec := States.OR.Code.T725A.«s725A.521»
noncomputable abbrev x35 : Sec := States.OR.Code.T725A.«s725A.524»
noncomputable abbrev x36 : Sec := States.OR.Code.T725A.«s725A.527»
noncomputable abbrev x37 : Sec := States.OR.Code.T725A.«s725A.530»
noncomputable abbrev x38 : Sec := States.OR.Code.T725A.«s725A.990»

noncomputable def c_s725A_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.definition, "broker or facilitator", "person conducting business described in subparagraphs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/a/A", some 2⟩, [], true⟩,
    ⟨⟨x0, "1/a/B", some 3⟩, [], true⟩,
    ⟨⟨x0, "1/a/C", some 4⟩, [], true⟩,
    ⟨⟨x0, "1/b", some 5⟩, [⟨.exemption, "mortgage broker, originator, or employee", "excluded from broker or facilitator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 6⟩, [⟨.definition, "earnings", "salary, wages or compensation for service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/a", some 8⟩, [⟨.definition, "lender", "entity engaged in business of making loans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/b", some 9⟩, [⟨.exemption, "financial institution or trust company", "excluded from lender", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 10⟩, [⟨.definition, "licensee", "person licensed under ORS 725A.024", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 11⟩, [⟨.definition, "Nationwide Multistate Licensing System", "multistate licensing and registration system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/a", some 13⟩, [⟨.definition, "payday loan", "non-purchase loan up to $50,000 meeting criteria", [], [], "", "up to $50,000", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/a/A", some 14⟩, [], true⟩,
    ⟨⟨x0, "6/a/B", some 15⟩, [], true⟩,
    ⟨⟨x0, "6/a/C", some 16⟩, [], true⟩,
    ⟨⟨x0, "6/b", some 17⟩, [⟨.exemption, "loan exceeding 60 days with acceleration", "excluded from payday loan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 18⟩, [⟨.definition, "payday loan lender", "lender with at least 10% payday loans", [], [], "", "at least 10%", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8", some 19⟩, [], false⟩,
    ⟨⟨x0, "8/a", some 20⟩, [⟨.definition, "title loan", "non-purchase loan secured by vehicle up to $50,000", [], [], "", "up to $50,000", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8/a/A", some 21⟩, [], true⟩,
    ⟨⟨x0, "8/a/B", some 22⟩, [], true⟩,
    ⟨⟨x0, "8/a/C", some 23⟩, [], true⟩,
    ⟨⟨x0, "8/b", some 24⟩, [⟨.definition, "title loan", "equivalent loan designated by director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8/c", some 25⟩, [⟨.definition, "title loan", "specified vehicle sale-leaseback arrangement up to $50,000", [], [], "", "up to $50,000", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8/c/A", some 26⟩, [], true⟩,
    ⟨⟨x0, "8/c/B", some 27⟩, [], true⟩,
    ⟨⟨x0, "8/c/C", some 28⟩, [], true⟩,
    ⟨⟨x0, "8/c/D", some 29⟩, [], true⟩,
    ⟨⟨x0, "9", some 30⟩, [⟨.definition, "title loan lender", "lender with at least 10% title loans", [], [], "", "at least 10%", "", [], ""⟩], true⟩],
    [none, some 1, some 2, some 3, some 4, some 5, some 6, some 8, some 9, some 10, some 11, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30]⟩

noncomputable def c_s725A_012 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.effect, "ORS 725A.010 to 725A.092 and 725A.990", "do not limit existing lending rights", ["person complies with regulating law"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.exemption, "loans made or payable elsewhere", "unaffected if lawful where made or payable", [], ["subsection (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/a", some 3⟩, [⟨.effect, "ORS 725A.010 to 725A.092 and 725A.990", "apply to lender making resident payday/title loan", ["consumer acts in Oregon"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/a/A", some 4⟩, [], true⟩,
    ⟨⟨x1, "3/a/B", some 5⟩, [], true⟩,
    ⟨⟨x1, "3/a/C", some 6⟩, [], true⟩,
    ⟨⟨x1, "3/b", some 7⟩, [⟨.definition, "consumer makes payment in Oregon", "debiting Oregon account or drawing Oregon instrument", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/b/A", some 8⟩, [], true⟩,
    ⟨⟨x1, "3/b/B", some 9⟩, [], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s725A_020 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1/a", some 1⟩, [⟨.prohibition, "person", "conduct payday or title lending without license", [], ["ORS 82.010, 82.020, 82.025"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.prohibition, "person", "act as payday or title loan broker without license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 3⟩, [⟨.effect, "unlicensed payday or title loan", "void", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "unlicensed lender, successor, or affiliate", "deposit check, withdraw moneys, or collect payments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 4⟩, [⟨.exemption, "qualifying intermediary not collecting fee", "exempt from subsection (1) licensing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/a", some 5⟩, [], true⟩,
    ⟨⟨x2, "3/b", some 6⟩, [], true⟩,
    ⟨⟨x2, "3/c", some 7⟩, [], true⟩,
    ⟨⟨x2, "3/d", some 8⟩, [], true⟩,
    ⟨⟨x2, "4", some 9⟩, [⟨.power, "Director of DCBS", "determine collection rights if license lapsed mistakenly", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s725A_022 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "applicant for lender license", "apply to director in prescribed manner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.duty, "applicant for lender license", "list applicant name and addresses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.duty, "applicant for lender license", "list officers, directors, or members", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/c", some 3⟩, [⟨.duty, "applicant for lender license", "identify business city, county, and address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/d", some 4⟩, [⟨.duty, "applicant for lender license", "provide other required information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/a", some 6⟩, [⟨.duty, "applicant for lender license", "pay nonrefundable license fee set under 725A.028", [], ["paragraph (b)"], "upon submitting application", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 7⟩, [⟨.duty, "Director of DCBS", "refund license fee less administrative costs", ["application denied for cause or withdrawn"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 6, some 7]⟩

noncomputable def c_s725A_024 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1/a", some 1⟩, [⟨.duty, "Director of DCBS", "issue license to applicant", ["applicant meets qualifications and paid fee"], [], "within 90 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/a/A", some 2⟩, [], true⟩,
    ⟨⟨x4, "1/a/B", some 3⟩, [], true⟩,
    ⟨⟨x4, "1/a/C", some 4⟩, [], true⟩,
    ⟨⟨x4, "1/a/D", some 5⟩, [], true⟩,
    ⟨⟨x4, "1/b", some 6⟩, [⟨.power, "Director of DCBS", "license via Nationwide Multistate Licensing System", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 7⟩, [⟨.prohibition, "applicant", "become licensee unless legally qualified in Oregon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/a", some 9⟩, [⟨.duty, "Director of DCBS", "disapprove application and deny license", ["qualifications not met or grounds exist"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/b", some 10⟩, [⟨.duty, "Director of DCBS", "notify applicant immediately stating denial reasons", ["application disapproved or denied"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4/a", some 12⟩, [⟨.power, "Director of DCBS", "prescribe license form by rule", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director of DCBS", "require licensee name and business address on license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4/b", some 13⟩, [], true⟩,
    ⟨⟨x4, "4/b/A", some 14⟩, [⟨.prohibition, "licensee", "transfer or assign license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4/b/B", some 15⟩, [⟨.effect, "license", "remains in effect until revoked or surrendered", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4/b/B/i", some 16⟩, [], true⟩,
    ⟨⟨x4, "4/b/B/ii", some 17⟩, [], true⟩,
    ⟨⟨x4, "5", some 18⟩, [⟨.power, "Director of DCBS", "issue additional license for separate place", ["licensee meets qualifications"], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 9, some 10, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s725A_026 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.power, "Director of DCBS", "disapprove application and deny license", ["named person meets disqualifying condition"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x5, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x5, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x5, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x5, "1/f", some 6⟩, [], true⟩,
    ⟨⟨x5, "1/f/A", some 7⟩, [], true⟩,
    ⟨⟨x5, "1/f/B", some 8⟩, [], true⟩,
    ⟨⟨x5, "1/f/C", some 9⟩, [], true⟩,
    ⟨⟨x5, "1/f/C/i", some 10⟩, [], true⟩,
    ⟨⟨x5, "1/f/C/ii", some 11⟩, [], true⟩,
    ⟨⟨x5, "2", some 12⟩, [⟨.duty, "Director of DCBS", "provide applicant reasonable hearing opportunity", ["license denied under section"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s725A_028 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "licensee", "pay annual license fee set by rule", [], [], "not later than date set by rule", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "Director of DCBS", "specify fee amount after considering statutory factors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x6, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x6, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x6, "3", some 5⟩, [⟨.duty, "Director of DCBS", "charge actual cost for extra attention fee", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s725A_030 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "licensee", "file annual report with director", [], [], "on or before February 15", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.power, "Director of DCBS", "assess penalty of $10 per day", ["failure to timely file annual report"], [], "", "$10 per day", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s725A_032 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.prohibition, "licensee", "conduct business except under named name, place", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "licensee", "display license conspicuously in place of business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "changing licensee", "notify Director in writing and return license", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director", "amend license with new location and return", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.power, "Director", "allow location change outside original city", ["new location serves substantially same community"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 3⟩, [⟨.duty, "Director", "immediately notify of disapproval and return license", ["proposed location disapproved"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s725A_034 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.power, "Director", "revoke license", ["written notice", "hearing opportunity", "statutory finding"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/a", some 1⟩, [⟨.procedure, "Director", "give 10 days' written notice of action", [], [], "10 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [⟨.procedure, "Director", "provide reasonable hearing opportunity under ORS 183", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x9, "1/c/A", some 4⟩, [⟨.effect, "Director", "may revoke for unpaid annual fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/c/B", some 5⟩, [⟨.effect, "Director", "may revoke for noncompliance with demand or ruling", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/c/C", some 6⟩, [⟨.effect, "Director", "may revoke for failure of corporate good standing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/c/D", some 7⟩, [⟨.effect, "Director", "may revoke for statutory or rule violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/c/E", some 8⟩, [⟨.effect, "Director", "may revoke for condition warranting initial refusal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 9⟩, [⟨.power, "Director", "suspend license up to 30 days pending investigation", [], [], "", "up to 30 days", "", [], ""⟩,
        ⟨.duty, "Director", "provide reasonable hearing opportunity under ORS 183", ["proposed suspension exceeds 30 days"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 10⟩, [⟨.power, "Director", "revoke or suspend only license with grounds", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Director", "revoke or suspend license for each location with grounds", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s725A_036 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.power, "Director", "reinstate revoked license", ["licensee complies with paragraphs 1 to 3"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "licensee seeking reinstatement", "comply with applicable provisions of law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.duty, "licensee seeking reinstatement", "comply with Director demand, ruling or requirement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.duty, "licensee seeking reinstatement", "pay fee of $25", [], [], "", "$25", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s725A_038 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.permission, "licensee", "deliver written notice to Director surrendering license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/a", some 2⟩, [⟨.duty, "licensee", "surrender license lacking material loan activity", [], [], "12 consecutive months", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/b", some 3⟩, [⟨.definition, "material loan activity", "new, refinanced or extended loan over 30 days", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 4⟩, [⟨.effect, "license surrender", "does not affect prior civil or criminal liability", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4]⟩

noncomputable def c_s725A_040 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.effect, "revocation, suspension or surrender", "does not impair prior lawful contract rights", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s725A_050 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], true⟩,
    ⟨⟨x13, "1/a", some 1⟩, [⟨.power, "Director", "at any time investigate licensee or applicant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b", some 2⟩, [⟨.duty, "Director", "examine licensee at least once every two years", [], [], "every two years", "", "", [], ""⟩,
        ⟨.power, "Director", "inspect and examine licensee at other necessary times", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 3⟩, [], true⟩,
    ⟨⟨x13, "2/a", some 4⟩, [⟨.duty, "licensee or applicant", "give Director free access to business and records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b", some 5⟩, [], true⟩,
    ⟨⟨x13, "2/b/A", some 6⟩, [⟨.power, "Director", "conduct investigation or examination without prior notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b/B", some 7⟩, [⟨.power, "Director", "compel attendance and examine witnesses under oath", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b/C", some 8⟩, [⟨.power, "Director", "require production of books, records, files or documents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/c", some 9⟩, [⟨.prohibition, "any person", "knowingly give Director materially false document or statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 10⟩, [⟨.duty, "investigated licensee or applicant", "pay Director actual cost of investigation or examination", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Director", "maintain action in court to recover cost", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s725A_052 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.power, "Director", "specify form and content of books and records", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "licensee", "preserve and make available records for two years", [], [], "at least two years", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s725A_054 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "director or officer of licensee", "report suspected defalcation to law enforcement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.duty, "licensee", "notify Director within five days after defalcation", [], [], "within 5 days", "", "", [], ""⟩,
        ⟨.duty, "licensee", "cause audit of licensed office as instructed", ["Director instructs"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.power, "Director", "report defalcation to law enforcement", ["licensee has not reported defalcation"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s725A_056 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [], true⟩,
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "licensee", "deliver English disclosure statement to borrower", [], [], "at time of loan", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [⟨.duty, "licensee", "disclose borrower's and licensee's names and addresses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b", some 2⟩, [⟨.duty, "licensee", "disclose loan amount, date and payment terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/c", some 3⟩, [⟨.duty, "licensee", "disclose agreed interest rate and consideration charged", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/d", some 4⟩, [⟨.duty, "licensee", "disclose nature of security for loan", ["lien taken on personal property"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 5⟩, [⟨.duty, "licensee", "make available plain and complete payment receipt", ["upon request"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/a", some 6⟩, [⟨.duty, "licensee", "specify amount applied toward interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/b", some 7⟩, [⟨.duty, "licensee", "identify date to which interest is paid", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/c", some 8⟩, [⟨.duty, "licensee", "specify amount applied toward principal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/d", some 9⟩, [⟨.duty, "licensee", "state unpaid principal balance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 10⟩, [⟨.duty, "licensee", "permit borrower to pay in advance anytime", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 11⟩, [⟨.duty, "licensee", "indelibly mark Paid or Renewed on debt evidence", ["loan paid in full or renewed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/a", some 12⟩, [⟨.duty, "licensee", "release mortgage or security agreement and restore collateral", ["borrower repays loan in full"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/b", some 13⟩, [⟨.duty, "licensee", "release UCC filing no longer securing loan", ["borrower repays loan in full"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/c", some 14⟩, [⟨.duty, "licensee", "return any assignment borrower gave", ["borrower repays loan in full"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/d", some 15⟩, [⟨.duty, "licensee", "return canceled note or acknowledge repayment in writing", ["borrower repays loan in full"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s725A_058 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.prohibition, "licensee or other person", "publish false, misleading or deceptive loan representations", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s725A_060 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x18, "1/a/A", some 2⟩, [⟨.prohibition, "licensee or applicant", "take power of attorney from consumer", [], ["to transfer motor vehicle ownership"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/a/B", some 3⟩, [⟨.prohibition, "licensee or applicant", "take note not accurately disclosing loan terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/a/C", some 4⟩, [⟨.prohibition, "licensee or applicant", "take instrument with blank spaces remaining", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/a/D", some 5⟩, [⟨.prohibition, "licensee or applicant", "take assignment of earnings as payment or security", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "unlawful assignment of earnings", "unenforceable by assignee and revocable by assignor", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "advance for unpaid earnings claim", "deemed loan secured by earnings assignment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b", some 6⟩, [⟨.prohibition, "licensee or applicant", "conduct business where liquor, lottery or gambling located", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/c", some 7⟩, [], true⟩,
    ⟨⟨x18, "1/c/A", some 8⟩, [⟨.prohibition, "licensee or applicant", "charge consumer more than actual system vendor cost", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/c/B", some 9⟩, [⟨.prohibition, "licensee or applicant", "charge over one dishonored check fee per transaction", [], [], "", "max $20", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/d", some 10⟩, [⟨.prohibition, "licensee or applicant", "collect fee, statutory damages or attorney fees under 30.701", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "licensee or applicant", "recover unaffiliated financial institution dishonored check fee", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "dishonored check fees under subsection", "exclusive remedy and charges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/e", some 11⟩, [⟨.prohibition, "dishonored check fees under subsection", "make loan to consumer with outstanding loan", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "dishonored check fees under subsection", "renew existing loan as provided by statute", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 12⟩, [⟨.permission, "dishonored check fees under subsection", "recover statutory or court-awarded defaulted loan costs", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s725A_062 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [], true⟩,
    ⟨⟨x19, "1", some 0⟩, [⟨.prohibition, "title loan lender", "make or renew loan exceeding 36 percent interest", [], [], "", "max 36 percent per annum", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.prohibition, "title loan lender", "charge multiple origination fees or excessive fee", [], [], "", "lesser of $10 per $100 or $30", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.prohibition, "title loan lender", "make or renew loan for under 31 days", [], [], "min 31 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 3⟩, [⟨.duty, "title loan lender", "form good faith belief consumer can repay", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "title loan lender", "consider repayment ability factors Director specifies by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "5", some 4⟩, [⟨.prohibition, "title loan lender", "charge unauthorized fees or interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6", some 7⟩, [], true⟩,
    ⟨⟨x19, "6/a", some 8⟩, [⟨.prohibition, "title loan lender", "include hold-harmless clause in contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6/b", some 9⟩, [⟨.prohibition, "title loan lender", "include confession of judgment or hearing waiver", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6/c", some 10⟩, [⟨.prohibition, "title loan lender", "include agreement not to assert claims or defenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6/d", some 11⟩, [⟨.prohibition, "title loan lender", "include executory waiver or exemption limitation", [], ["applies only to loan collateral"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6/e", some 12⟩, [⟨.prohibition, "title loan lender", "include clause permitting post-repossession interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "7", some 13⟩, [⟨.prohibition, "title loan lender", "require or accept keys to collateral vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "8", some 14⟩, [⟨.prohibition, "title loan lender", "make multiple loans secured by one title", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "9", some 15⟩, [⟨.prohibition, "title loan lender", "renew existing title loan over two times", [], [], "", "max 2 renewals", "", [], ""⟩], true⟩,
    ⟨⟨x19, "10", some 16⟩, [⟨.prohibition, "title loan lender", "make new loan within seven days of repayment", [], [], "within 7 days", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s725A_064 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [], true⟩,
    ⟨⟨x20, "1", some 0⟩, [⟨.prohibition, "payday loan lender", "make or renew loan exceeding 36 percent interest", [], [], "", "max 36 percent per annum", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.prohibition, "payday loan lender", "charge multiple origination fees or excessive fee", [], [], "", "lesser of $10 per $100 or $30", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.prohibition, "payday loan lender", "make or renew loan for under 31 days", [], [], "min 31 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 3⟩, [⟨.prohibition, "payday loan lender", "charge unauthorized fees or interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5", some 6⟩, [], true⟩,
    ⟨⟨x20, "5/a", some 7⟩, [⟨.prohibition, "payday loan lender", "include hold-harmless clause in contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5/b", some 8⟩, [⟨.prohibition, "payday loan lender", "include confession of judgment or hearing waiver", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5/c", some 9⟩, [⟨.prohibition, "payday loan lender", "include agreement not to assert claims or defenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5/d", some 10⟩, [⟨.prohibition, "payday loan lender", "include executory waiver or exemption limitation", [], ["applies only to loan collateral"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "6", some 11⟩, [⟨.prohibition, "payday loan lender", "renew existing payday loan over two times", [], [], "", "max 2 renewals", "", [], ""⟩], true⟩,
    ⟨⟨x20, "7", some 12⟩, [⟨.prohibition, "payday loan lender", "make new loan within seven days of repayment", [], [], "within 7 days", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s725A_080 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.right, "aggrieved person", "file verified written complaint with Director", [], [], "within 1 year", "", "", [], ""⟩,
        ⟨.power, "Director", "require other pertinent information in complaint", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.duty, "title loan lender", "state complaint rights in at least 12-point type", [], [], "", "", "every title loan contract", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.power, "Director", "investigate alleged unlawful practice and person", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s725A_082 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.power, "Director", "issue cease and desist order for violations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [], true⟩,
    ⟨⟨x22, "2/a", some 2⟩, [⟨.duty, "Director", "state facts constituting violation in order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/b", some 3⟩, [⟨.duty, "Director", "require compliance or conditions in order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/c", some 4⟩, [⟨.duty, "Director", "state effective date of order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/d", some 5⟩, [⟨.duty, "Director", "advise of right to contested case hearing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 6⟩, [⟨.effect, "cease and desist order", "effective 30 days after date until withdrawn", [], ["hearing requested"], "30 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 7⟩, [⟨.power, "Director", "order removal or suspension of noncompliant individual", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s725A_084 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.power, "Director", "order licensee to suspend officer or director", ["officer dishonest, reckless, incompetent or noncompliant"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.power, "Director", "order licensee to remove officer or director", ["reasons in ORS 725A.026 exist"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s725A_086 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.exemption, "person complying in good faith", "free of personal liability for acts", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s725A_090 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1/a", some 1⟩, [⟨.power, "Director", "develop and implement loan tracking system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/a/A", some 2⟩, [], true⟩,
    ⟨⟨x25, "1/a/B", some 3⟩, [], true⟩,
    ⟨⟨x25, "1/a/C", some 4⟩, [], true⟩,
    ⟨⟨x25, "1/a/D", some 5⟩, [], true⟩,
    ⟨⟨x25, "1/a/E", some 6⟩, [], true⟩,
    ⟨⟨x25, "1/b", some 7⟩, [⟨.power, "Director", "specify form and content of system by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/b/A", some 8⟩, [⟨.duty, "Director", "ensure system accessible statewide", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/b/B", some 9⟩, [⟨.duty, "Director", "ensure system secured against disclosure, tampering, theft", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 10⟩, [⟨.exemption, "system information", "exempt from public disclosure, subpoena and discovery", [], ["actions under chapter"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 11⟩, [⟨.permission, "vendor or service provider", "charge licensee approved fees for system use", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "licensee", "charge consumer to recover system fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4/a", some 13⟩, [⟨.duty, "licensee", "enter or update transaction information in system", [], [], "within 1 business day", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4/b", some 14⟩, [⟨.duty, "licensee", "continue updating info after ceasing lending", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4/c", some 15⟩, [⟨.duty, "licensee", "submit continuing compliance plan to Director", [], [], "within 10 business days", "", "", [], ""⟩,
        ⟨.duty, "Director", "promptly approve, disapprove or modify plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "5", some 16⟩, [⟨.duty, "Director", "establish retention, archiving and deletion rules", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s725A_092 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.power, "Director", "adopt rules under ORS chapter 183", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.duty, "Director", "submit copy of proposed rule to licensees", [], [], "before adopting rule", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [⟨.power, "Director", "institute actions and make rulings or findings", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s725A_500 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [], true⟩,
    ⟨⟨x27, "1", some 0⟩, [⟨.definition, "Affiliate", "person controlling, controlled by, under common control", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.definition, "Applicant", "person applying for student loan servicer license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 2⟩, [⟨.definition, "Borrower", "Oregon resident student loan debtor or co-obligor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4", some 3⟩, [⟨.definition, "Branch office", "location servicing student loans besides headquarters", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "5", some 4⟩, [⟨.definition, "Business entity", "form of business organization sharing economic interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "6", some 5⟩, [], true⟩,
    ⟨⟨x27, "6/a", some 6⟩, [⟨.definition, "Controller", "director, officer or general partner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "6/b", some 7⟩, [⟨.definition, "Controller", "managing member of limited liability company", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "6/c", some 8⟩, [⟨.definition, "Controller", "person holding 10 percent voting or selling", [], [], "", "10 percent", "", [], ""⟩], true⟩,
    ⟨⟨x27, "6/d", some 9⟩, [⟨.definition, "Controller", "contributor or distributee of 10 percent", [], [], "", "10 percent", "", [], ""⟩], true⟩,
    ⟨⟨x27, "6/e", some 10⟩, [⟨.definition, "Controller", "person having power to manage other person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "7", some 11⟩, [⟨.definition, "Licensee", "person licensed or renewed as loan servicer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "8", some 12⟩, [⟨.definition, "Manager", "individual with supervisory authority over branch office", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "9", some 13⟩, [⟨.definition, "Person", "individual or business entity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "10", some 14⟩, [], true⟩,
    ⟨⟨x27, "10/a", some 15⟩, [⟨.definition, "Service a student loan", "receive scheduled periodic student loan payments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "10/b", some 16⟩, [⟨.definition, "Service a student loan", "apply student loan payments per terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "10/c", some 17⟩, [], true⟩,
    ⟨⟨x27, "10/c/A", some 18⟩, [⟨.definition, "Service a student loan", "maintain account records for student loan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "10/c/B", some 19⟩, [⟨.definition, "Service a student loan", "communicate with borrower on lender's behalf", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "10/c/C", some 20⟩, [⟨.definition, "Service a student loan", "interact with borrower to prevent default", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "11", some 23⟩, [⟨.definition, "Student loan", "loan proceeds primarily for personal education expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 23]⟩

noncomputable def c_s725A_503 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.prohibition, "person", "service student loan directly or indirectly", [], ["obtains or renews license", "s:in this state"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [], true⟩,
    ⟨⟨x28, "2/a", some 2⟩, [⟨.exemption, "financial institution", "prohibition on servicing without license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/b", some 3⟩, [⟨.exemption, "financial or bank holding company", "prohibition on servicing without license", ["controls affiliate", "not loan servicer"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/c", some 4⟩, [⟨.exemption, "licensed attorney", "prohibition on servicing without license", ["services student loan only incidentally"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/d", some 5⟩, [⟨.exemption, "public body", "prohibition on servicing without license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/e", some 6⟩, [⟨.exemption, "public university listed in ORS 352.002", "prohibition on servicing without license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/f", some 7⟩, [⟨.exemption, "community college", "prohibition on servicing without license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/g", some 8⟩, [⟨.exemption, "Oregon Health and Science University", "prohibition on servicing without license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/h", some 9⟩, [⟨.exemption, "nonprofit authorized private degree-granting institution", "prohibition on servicing without license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/i", some 10⟩, [⟨.exemption, "HEA section 428b guarantor entity", "prohibition on servicing without license", [], ["services a student loan"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/j", some 11⟩, [⟨.exemption, "person designated by director", "prohibition on servicing without license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 12⟩, [⟨.power, "director", "require any person to obtain license", ["violated law", "fraudulent, deceptive, dishonest"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "4/a", some 14⟩, [], true⟩,
    ⟨⟨x28, "4/a/A", some 15⟩, [], true⟩,
    ⟨⟨x28, "4/a/A/i", some 16⟩, [⟨.power, "director", "order person to cease and desist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "4/a/A/ii", some 17⟩, [⟨.power, "director", "order person to perform an act", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "4/a/B", some 18⟩, [⟨.power, "director", "apply to circuit court to enjoin", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "4/b", some 19⟩, [⟨.duty, "director", "state facts in reasonable detail", [], [], "", "", "order under paragraph (a)(A)", [], ""⟩], true⟩,
    ⟨⟨x28, "4/c", some 20⟩, [⟨.duty, "director", "schedule and notice hearing under ORS 183", ["hearing requested"], [], "", "", "", [], ""⟩,
        ⟨.effect, "director's order", "becomes final", ["no hearing requested"], [], "30 days after order date", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "5", some 21⟩, [⟨.power, "director", "waive or modify section requirement", ["compliance causes violation of federal law"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s725A_506 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1/a", some 1⟩, [⟨.duty, "license applicant", "submit application to director", [], [], "", "", "manner, form, contents by rule", [], ""⟩], true⟩,
    ⟨⟨x29, "1/b", some 2⟩, [⟨.power, "director", "require application submitted to NMLS", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/a", some 4⟩, [], true⟩,
    ⟨⟨x29, "2/a/A", some 5⟩, [⟨.duty, "applicant", "submit fingerprints for controllers and managers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/a/B", some 6⟩, [⟨.duty, "applicant", "submit unique identifier received from NMLS", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/a/C", some 7⟩, [⟨.duty, "applicant", "submit registered agent name and address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/a/D", some 8⟩, [⟨.duty, "applicant", "submit address of principal and branches", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/a/E", some 9⟩, [⟨.duty, "applicant", "submit manager name for each branch", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/a/F", some 10⟩, [⟨.duty, "applicant", "submit assumed business name intended", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/a/G", some 11⟩, [⟨.duty, "applicant", "submit criminal background check information required", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/b", some 12⟩, [⟨.power, "director", "modify or waive renewal application requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 13⟩, [], true⟩,
    ⟨⟨x29, "3/a", some 14⟩, [⟨.duty, "applicant", "pay application fee specified by rule", [], [], "at time of application", "", "", [], ""⟩,
        ⟨.power, "director", "specify fee to meet administration costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/b", some 15⟩, [⟨.duty, "applicant", "submit or maintain effective surety or letter", [], [], "at time of application", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/a", some 17⟩, [⟨.prohibition, "director", "issue or renew license", [], ["paragraph (c)", "required findings made"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/a/A", some 18⟩, [⟨.other, "director", "find complete application without material misstatement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/a/B", some 19⟩, [⟨.other, "director", "find application identifies registered agent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/a/C", some 20⟩, [⟨.other, "director", "find application names branch managers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/a/D", some 21⟩, [], true⟩,
    ⟨⟨x29, "4/a/D/i", some 22⟩, [⟨.other, "director", "find no disqualifying plea or conviction", [], [], "7 years before application", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/a/D/ii", some 23⟩, [⟨.other, "director", "find no fraud or dishonesty felony", [], [], "any time before application", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/a/E", some 24⟩, [⟨.other, "director", "find financial responsibility, character and fitness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/a/F", some 25⟩, [⟨.other, "director", "find fee paid and bond submitted", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/a/G", some 26⟩, [⟨.other, "director", "find applicant passed background checks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/b", some 27⟩, [⟨.exemption, "applicant", "need not report pardoned or expunged convictions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/c/A", some 29⟩, [], true⟩,
    ⟨⟨x29, "4/c/A/i", some 30⟩, [⟨.duty, "director", "find federal direct loan servicer qualifies", [], ["fee required", "registered agent required"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/c/A/ii", some 31⟩, [⟨.duty, "director", "issue and renew license for contractor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/c/B", some 32⟩, [⟨.effect, "federal direct loan servicer licensee", "subject to ORS 725A.500 to 725A.530", [], ["otherwise provided in paragraph"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/d", some 33⟩, [⟨.duty, "licensee with federal contract", "notify director in writing", [], [], "within 7 days after termination", "", "", [], ""⟩,
        ⟨.duty, "licensee with federal contract", "meet general licensing criteria", [], [], "within 30 days after contract termination", "", "", [], ""⟩,
        ⟨.duty, "director", "suspend license for failing criteria", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "5/a", some 35⟩, [⟨.power, "director", "deny, revoke or decline renewal", [], ["subsections (2)(b), (4)(c)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "5/a/A", some 36⟩, [], true⟩,
    ⟨⟨x29, "5/a/B", some 37⟩, [], true⟩,
    ⟨⟨x29, "5/a/C", some 38⟩, [], true⟩,
    ⟨⟨x29, "5/a/D", some 39⟩, [], true⟩,
    ⟨⟨x29, "5/a/E", some 40⟩, [], true⟩,
    ⟨⟨x29, "5/b", some 41⟩, [⟨.duty, "director", "provide notice and hearing opportunity", [], [], "before revoking or declining renewal", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "5/c", some 42⟩, [⟨.prohibition, "director", "deny, revoke or decline subsection (4)(c) license", [], [], "", "", "", [], ""⟩,
        ⟨.power, "director", "place conditions on issuing or renewing license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "6/a", some 44⟩, [⟨.effect, "license", "expires December 31; nontransferable and nonassignable", [], [], "December 31 of calendar year", "", "", [], ""⟩,
        ⟨.duty, "licensee", "display copy at principal and branches", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "6/b", some 45⟩, [⟨.duty, "renewal applicant", "apply for renewal", [], [], "at least 30 days before expiration", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "6/c", some 46⟩, [⟨.right, "licensee", "reinstate expired license", ["applied within NMLS permitted time"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "6/d", some 47⟩, [⟨.prohibition, "licensee", "service student loan during reinstatement application", [], ["conditional approval given by director"], "", "", "", [], ""⟩,
        ⟨.power, "director", "specify authorized accounts and services conditionally", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "6/e", some 48⟩, [⟨.duty, "licensee ceasing business", "surrender unexpired license to director", [], [], "within 10 days after ceasing", "", "", [], ""⟩,
        ⟨.effect, "license surrender", "does not reduce or eliminate liability", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 29, some 30, some 31, some 32, some 33, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 44, some 45, some 46, some 47, some 48]⟩

noncomputable def c_s725A_509 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.duty, "licensee", "designate principal place and registered agent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/a", some 2⟩, [⟨.duty, "licensee", "designate registered agent in this state", ["no principal place in state"], [], "", "", "", [], ""⟩,
        ⟨.duty, "registered agent", "be available to receive notices and process", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/b", some 3⟩, [⟨.effect, "director", "is licensee's registered agent", ["no agent designated", "agent not located"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 4⟩, [⟨.prohibition, "licensee", "use or operate under assumed name", [], ["registered under ORS 648", "listed on filing"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4]⟩

noncomputable def c_s725A_512 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.duty, "licensee", "maintain sufficient liquidity, reserves and net worth", [], [], "", "", "", [], ""⟩,
        ⟨.power, "director", "specify liquidity, reserve and net worth standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/a", some 2⟩, [⟨.power, "director", "take and retain possession of licensee property", ["licensee fails liquidity or reserve standards"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/b", some 3⟩, [⟨.duty, "director", "conduct inventory and file copies", [], [], "", "", "Department; licensee controllers", [], ""⟩], true⟩,
    ⟨⟨x31, "2/b/A", some 4⟩, [], true⟩,
    ⟨⟨x31, "2/b/B", some 5⟩, [], true⟩,
    ⟨⟨x31, "3", some 6⟩, [⟨.power, "director", "apply to circuit court for receiver", ["licensee refuses possession", "interests require receiver"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "4", some 7⟩, [⟨.duty, "director", "liquidate property and revoke license", ["standards unmet 60 days after possession"], [], "", "", "", [], ""⟩,
        ⟨.duty, "director", "apply for order appointing receiver", ["director is not receiver"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s725A_515 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1/a", some 1⟩, [⟨.duty, "licensee", "notify director in writing", [], [], "at least 30 days before", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/a/A", some 2⟩, [⟨.other, "licensee", "relocates or closes principal or branch", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/a/B", some 3⟩, [⟨.other, "licensee", "opens unlisted branch office", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/b", some 4⟩, [⟨.duty, "licensee", "list new addresses in relocation notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/b/A", some 5⟩, [], true⟩,
    ⟨⟨x32, "1/b/B", some 6⟩, [], true⟩,
    ⟨⟨x32, "2/a", some 8⟩, [⟨.duty, "licensee", "notify director in writing", [], [], "not later than 30 days after", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2/a/A", some 9⟩, [⟨.other, "licensee", "change in controllers, agents or managers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2/a/B", some 10⟩, [⟨.other, "licensee", "material change in application information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2/b", some 11⟩, [⟨.duty, "licensee", "provide name, address, title of new appointee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3/a", some 13⟩, [⟨.duty, "licensee", "notify director in writing", [], [], "not later than 10 days after", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3/a/A", some 14⟩, [⟨.other, "licensee", "filing for bankruptcy or reorganization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3/a/B", some 15⟩, [⟨.other, "licensee", "controller, agent or manager indicted", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3/a/C", some 16⟩, [⟨.other, "licensee", "receipt of notice of final regulatory order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3/a/C/i", some 17⟩, [], true⟩,
    ⟨⟨x32, "3/a/C/ii", some 18⟩, [], true⟩,
    ⟨⟨x32, "3/a/C/iii", some 19⟩, [], true⟩,
    ⟨⟨x32, "3/a/D", some 20⟩, [⟨.other, "licensee", "registering or changing assumed business name", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3/a/E", some 21⟩, [⟨.other, "licensee", "ceasing business or servicing student loans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3/a/F", some 22⟩, [⟨.other, "licensee", "significant operational or governance change", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3/b", some 23⟩, [⟨.duty, "licensee", "specify reasons set forth in order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3/c", some 24⟩, [⟨.duty, "licensee", "identify storage location and contact person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "4", some 25⟩, [⟨.duty, "licensee", "notify director and update name and address", [], [], "immediately upon registered agent change", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 8, some 9, some 10, some 11, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25]⟩

noncomputable def c_s725A_518 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [], true⟩,
    ⟨⟨x33, "1/a", some 1⟩, [⟨.power, "Director of DCBS", "supervise each licensee in state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/b", some 2⟩, [⟨.power, "Director of DCBS", "supervise student loan servicer", ["subject to ORS 725A.500 to 725A.530"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/c", some 3⟩, [⟨.power, "Director of DCBS", "supervise person with withdrawn license", ["person continues servicing student loan"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2/a", some 5⟩, [⟨.power, "Director of DCBS", "examine licensee or supervised person at any time", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2/b", some 6⟩, [⟨.power, "Director of DCBS", "charge and collect examination costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 7⟩, [], true⟩,
    ⟨⟨x33, "3/a", some 8⟩, [⟨.power, "Director of DCBS", "retain professionals as examiners, auditors or investigators", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3/b", some 9⟩, [⟨.power, "Director of DCBS", "enter agreements to share resources and standardize", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3/c", some 10⟩, [⟨.power, "Director of DCBS", "participate in multistate examinations", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director of DCBS", "follow multistate examination protocol", ["conducting multistate examination"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3/d", some 11⟩, [⟨.power, "Director of DCBS", "accept and rely on other officials' reports", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4", some 12⟩, [⟨.effect, "examination materials", "confidential under ORS 705.137", [], ["borrower inspection under rule"], "", "", "", [], ""⟩,
        ⟨.duty, "Director of DCBS", "authenticate borrower identity before disclosing material", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "5", some 13⟩, [⟨.power, "Director of DCBS", "adopt rules implementing ORS 725A.500 to 725A.530", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s725A_521 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [], true⟩,
    ⟨⟨x34, "1/a", some 1⟩, [⟨.duty, "student loan servicer", "assess allowable fee within 45 days", [], ["otherwise required by federal law", "federal contract"], "within 45 days after borrower incurs", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1/b", some 2⟩, [⟨.duty, "student loan servicer", "credit payments received at instructed address", [], ["otherwise required by federal law", "federal contract"], "within one business day", "", "", [], ""⟩,
        ⟨.duty, "student loan servicer", "credit early payment by scheduled due date", ["scheduled accounting used", "received before due date"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1/c", some 3⟩, [⟨.duty, "student loan servicer", "correct errors and refund incorrect fees promptly", [], ["otherwise required by federal law", "federal contract"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1/d", some 4⟩, [⟨.duty, "student loan servicer", "maintain adequate transaction records", [], ["otherwise required by federal law", "federal contract"], "not less than 2 years", "", "", [], ""⟩,
        ⟨.duty, "student loan servicer", "provide records to Director of DCBS", [], [], "within 5 days or director time", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 5⟩, [], true⟩,
    ⟨⟨x34, "2/a", some 6⟩, [⟨.prohibition, "student loan servicer", "employ device or scheme to defraud", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/b", some 7⟩, [⟨.prohibition, "student loan servicer", "make untrue statement or misrepresent loan terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/c", some 8⟩, [⟨.prohibition, "student loan servicer", "obtain property by fraud or misrepresentation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/d", some 9⟩, [⟨.prohibition, "student loan servicer", "knowingly misapply or recklessly apply payments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/e", some 10⟩, [⟨.prohibition, "student loan servicer", "engage in practice operating as fraud", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/f", some 11⟩, [⟨.prohibition, "student loan servicer", "file materially false document with department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/g", some 12⟩, [⟨.prohibition, "student loan servicer", "fail to respond to consumer complaint", [], [], "within 30 calendar days or ombudsman time", "", "", [], ""⟩,
        ⟨.permission, "student loan servicer", "request up to 30 additional days", [], [], "", "up to 30 additional calendar days", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 13⟩, [], true⟩,
    ⟨⟨x34, "3/a", some 16⟩, [⟨.exemption, "financial institution", "subsections (1) and (2) do not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3/b", some 17⟩, [⟨.exemption, "financial holding company or bank holding", "subsections (1) and (2) do not apply", ["only controls affiliate", "not student loan servicer"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3/c", some 18⟩, [⟨.exemption, "licensed attorney", "subsections (1) and (2) do not apply", ["services loan incidentally practicing law"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3/d", some 19⟩, [⟨.exemption, "public body", "subsections (1) and (2) do not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3/e", some 20⟩, [⟨.exemption, "public university listed in ORS 352.002", "subsections (1) and (2) do not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3/f", some 21⟩, [⟨.exemption, "community college", "subsections (1) and (2) do not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3/g", some 22⟩, [⟨.exemption, "Oregon Health and Science University", "subsections (1) and (2) do not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3/h", some 23⟩, [⟨.exemption, "authorized nonprofit private post-secondary institution", "subsections (1) and (2) do not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23]⟩

noncomputable def c_s725A_524 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [], true⟩,
    ⟨⟨x35, "1/a", some 1⟩, [⟨.duty, "Director of DCBS", "notify servicer and require response", ["director receives complaint"], [], "within 30 days after notice date", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/b", some 2⟩, [⟨.power, "Director of DCBS", "investigate complaint and require records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/c", some 3⟩, [⟨.power, "Director of DCBS", "investigate servicer policies and require records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/a", some 5⟩, [⟨.effect, "investigation materials", "confidential", [], ["disclosure permitted by law or court order"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/b", some 6⟩, [⟨.power, "Director of DCBS", "share investigation materials with government agency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 7⟩, [⟨.power, "Director of DCBS", "charge and collect investigation costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "4", some 8⟩, [], true⟩,
    ⟨⟨x35, "4/a", some 9⟩, [⟨.exemption, "financial institution", "section does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "4/b", some 10⟩, [⟨.exemption, "financial holding company or bank holding", "section does not apply", ["only controls affiliate", "not student loan servicer"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s725A_527 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [], true⟩,
    ⟨⟨x36, "1/a", some 1⟩, [⟨.power, "Director of DCBS", "order servicer to cease and desist", ["director determines violation after investigation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/b", some 2⟩, [⟨.power, "Director of DCBS", "order servicer to resolve complaint and pay damages", ["director determines violation after investigation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/c", some 3⟩, [⟨.power, "Director of DCBS", "order servicer to pay borrower compensation received", ["director determines violation after investigation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2/a", some 5⟩, [⟨.power, "Director of DCBS", "impose civil penalty under ORS 183.745", [], [], "", "not more than $5,000", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2/b", some 6⟩, [⟨.effect, "each instance and continuous day", "separate violation", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Director of DCBS", "impose continuous violation penalty exceeding $20,000", [], [], "", "not more than $20,000", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3", some 7⟩, [⟨.power, "Director of DCBS", "assess or include administrative proceeding costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "4", some 8⟩, [⟨.right, "person penalized", "appeal civil penalty under ORS chapter 183", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "5", some 9⟩, [⟨.duty, "Director of DCBS", "deposit receipts into General Fund", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s725A_530 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [⟨.duty, "Director of DCBS", "appoint or designate ombudsman within department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 1⟩, [], true⟩,
    ⟨⟨x37, "2/a", some 2⟩, [⟨.duty, "ombudsman", "receive, review and resolve borrower complaints", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "ombudsman", "consult or collaborate with servicers, regulators, others", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/b", some 3⟩, [⟨.duty, "ombudsman", "compile and analyze borrower complaint data", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/c", some 4⟩, [⟨.duty, "ombudsman", "assist borrowers in understanding rights and responsibilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/d", some 5⟩, [⟨.duty, "ombudsman", "provide information and recommend problem solutions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/e", some 6⟩, [⟨.duty, "ombudsman", "monitor laws and recommend needed changes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/f", some 7⟩, [⟨.power, "ombudsman", "review student loan history", ["borrower provided consent"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/g", some 8⟩, [⟨.duty, "ombudsman", "publicize ombudsman availability and services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/h", some 9⟩, [⟨.duty, "ombudsman", "establish education program for borrowers", [], [], "", "", "", [], ""⟩,
        ⟨.power, "ombudsman", "contract with vendor to provide education program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/i", some 10⟩, [⟨.duty, "ombudsman", "take action necessary to implement duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3", some 11⟩, [⟨.duty, "Director of DCBS", "submit annual report to legislative committee", [], [], "by July 1 of each year", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3/a", some 12⟩, [], false⟩,
    ⟨⟨x37, "3/b", some 13⟩, [], false⟩,
    ⟨⟨x37, "3/c", some 14⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s725A_990 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [⟨.power, "Director of DCBS", "assess civil penalty", [], [], "", "not more than $2,500", "", [], ""⟩,
        ⟨.power, "Director of DCBS", "revoke licensee's license for violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [⟨.procedure, "Director of DCBS", "impose civil penalty under ORS 183.745", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3", some 2⟩, [⟨.duty, "Director of DCBS", "pay moneys collected to State Treasurer", [], ["subsection (4)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "4", some 3⟩, [⟨.power, "Director of DCBS", "assess penalty equal to excess interest received", ["payday or title loan violating ORS 725A.020"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director of DCBS", "pay penalty moneys to Department of State Lands", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def all : List Coverage := [c_s725A_010, c_s725A_012, c_s725A_020, c_s725A_022, c_s725A_024, c_s725A_026, c_s725A_028, c_s725A_030, c_s725A_032, c_s725A_034, c_s725A_036, c_s725A_038, c_s725A_040, c_s725A_050, c_s725A_052, c_s725A_054, c_s725A_056, c_s725A_058, c_s725A_060, c_s725A_062, c_s725A_064, c_s725A_080, c_s725A_082, c_s725A_084, c_s725A_086, c_s725A_090, c_s725A_092, c_s725A_500, c_s725A_503, c_s725A_506, c_s725A_509, c_s725A_512, c_s725A_515, c_s725A_518, c_s725A_521, c_s725A_524, c_s725A_527, c_s725A_530, c_s725A_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s725A_010, c_s725A_012, c_s725A_020, c_s725A_022, c_s725A_024, c_s725A_026, c_s725A_028, c_s725A_030, c_s725A_032, c_s725A_034, c_s725A_036, c_s725A_038, c_s725A_040, c_s725A_050, c_s725A_052, c_s725A_054, c_s725A_056, c_s725A_058, c_s725A_060, c_s725A_062, c_s725A_064, c_s725A_080, c_s725A_082, c_s725A_084, c_s725A_086, c_s725A_090, c_s725A_092, c_s725A_500, c_s725A_503, c_s725A_506].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s725A_509, c_s725A_512, c_s725A_515, c_s725A_518, c_s725A_521, c_s725A_524, c_s725A_527, c_s725A_530, c_s725A_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T725A.N0
