import UsLaw.Kernel.Norm
import States.OR.Code.T702.S0

namespace States.OR.Rules.Code.T702.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T702.«s702.001»
noncomputable abbrev x1 : Sec := States.OR.Code.T702.«s702.005»
noncomputable abbrev x2 : Sec := States.OR.Code.T702.«s702.012»
noncomputable abbrev x3 : Sec := States.OR.Code.T702.«s702.017»
noncomputable abbrev x4 : Sec := States.OR.Code.T702.«s702.019»
noncomputable abbrev x5 : Sec := States.OR.Code.T702.«s702.023»
noncomputable abbrev x6 : Sec := States.OR.Code.T702.«s702.027»
noncomputable abbrev x7 : Sec := States.OR.Code.T702.«s702.029»
noncomputable abbrev x8 : Sec := States.OR.Code.T702.«s702.030»
noncomputable abbrev x9 : Sec := States.OR.Code.T702.«s702.047»
noncomputable abbrev x10 : Sec := States.OR.Code.T702.«s702.052»
noncomputable abbrev x11 : Sec := States.OR.Code.T702.«s702.054»
noncomputable abbrev x12 : Sec := States.OR.Code.T702.«s702.057»
noncomputable abbrev x13 : Sec := States.OR.Code.T702.«s702.059»
noncomputable abbrev x14 : Sec := States.OR.Code.T702.«s702.062»
noncomputable abbrev x15 : Sec := States.OR.Code.T702.«s702.063»
noncomputable abbrev x16 : Sec := States.OR.Code.T702.«s702.065»
noncomputable abbrev x17 : Sec := States.OR.Code.T702.«s702.200»
noncomputable abbrev x18 : Sec := States.OR.Code.T702.«s702.205»
noncomputable abbrev x19 : Sec := States.OR.Code.T702.«s702.991»
noncomputable abbrev x20 : Sec := States.OR.Code.T702.«s702.994»

noncomputable def c_s702_001 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.definition, "ORS 702.005 to 702.065, 702.991, 702.994", "Revised Uniform Athlete Agents Act", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s702_005 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], true⟩,
    ⟨⟨x1, "1", some 0⟩, [⟨.definition, "agency contract", "agreement authorizing negotiation of athletic contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x1, "2/a/A", some 3⟩, [⟨.definition, "athlete agent", "individual recruiting student athlete for contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/a/B", some 4⟩, [⟨.definition, "athlete agent", "individual procuring professional sports employment for athlete", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/a/C", some 5⟩, [], true⟩,
    ⟨⟨x1, "2/a/C/i", some 6⟩, [⟨.definition, "athlete agent", "individual advising athlete on finances or career", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/a/C/ii", some 7⟩, [⟨.definition, "athlete agent", "individual managing athlete's bills, contracts or taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/a/D", some 8⟩, [], true⟩,
    ⟨⟨x1, "2/a/D/i", some 9⟩, [⟨.definition, "athlete agent", "individual giving consideration to represent athlete", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/a/D/ii", some 10⟩, [⟨.definition, "athlete agent", "individual advising athlete anticipating representation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/a/D/iii", some 11⟩, [⟨.definition, "athlete agent", "individual managing athlete's affairs anticipating representation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/a/E", some 12⟩, [], true⟩,
    ⟨⟨x1, "2/a/E/i", some 13⟩, [⟨.definition, "athlete agent", "licensed professional recruiting athlete for agency contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/a/E/ii", some 14⟩, [⟨.definition, "athlete agent", "licensed professional procuring professional athletic employment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/a/E/iii", some 15⟩, [⟨.definition, "athlete agent", "licensed professional using differential fee method", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 16⟩, [], true⟩,
    ⟨⟨x1, "2/b/A", some 17⟩, [⟨.definition, "athlete agent", "excludes individual acting solely for sports team", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b/B", some 18⟩, [⟨.definition, "athlete agent", "excludes consumer brand marketing corporation employee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b/C", some 19⟩, [], true⟩,
    ⟨⟨x1, "2/b/C/i", some 20⟩, [⟨.definition, "athlete agent", "excludes advising educational institution employee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b/C/ii", some 21⟩, [⟨.definition, "athlete agent", "excludes institution clinic, studio or lab student", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b/D", some 22⟩, [⟨.definition, "athlete agent", "excludes professional providing customary professional services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 23⟩, [], true⟩,
    ⟨⟨x1, "3/a", some 24⟩, [⟨.definition, "athletic director", "administrator of institution's overall athletic program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/b", some 25⟩, [], true⟩,
    ⟨⟨x1, "3/b/A", some 26⟩, [⟨.definition, "athletic director", "school principal if no overall administrator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/b/B", some 27⟩, [⟨.definition, "athletic director", "governing body designee if no principal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/c", some 28⟩, [], true⟩,
    ⟨⟨x1, "3/c/A", some 29⟩, [⟨.definition, "athletic director", "college or university president if none", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/c/B", some 30⟩, [⟨.definition, "athletic director", "governing body designee if no president", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 31⟩, [⟨.definition, "contact", "communication to recruit student athlete for contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 32⟩, [⟨.definition, "educational institution", "public or private school, college or university", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6", some 33⟩, [⟨.definition, "endorsement contract", "agreement paying athlete for publicity or fame", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "7", some 34⟩, [⟨.definition, "enrolled", "registered for courses and attending practice/class", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "8", some 35⟩, [⟨.definition, "intercollegiate sport", "sport at collegiate level regulated nationally", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "9", some 36⟩, [⟨.definition, "interscholastic sport", "sport played between non-collegiate educational institutions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "10", some 37⟩, [⟨.definition, "licensed, registered or certified professional", "individual licensed in designated non-agent profession", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "11", some 38⟩, [⟨.definition, "person", "individual, business, public body or entity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "12", some 39⟩, [⟨.definition, "professional sports services contract", "employment agreement as professional sports player", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "13", some 40⟩, [⟨.definition, "record", "retrievable information on medium", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "14/a", some 42⟩, [⟨.definition, "recruit or solicit", "attempting to influence athlete's choice of agent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "14/b", some 43⟩, [⟨.definition, "recruit or solicit", "excludes uncompensated family, coaching or social advice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "15", some 44⟩, [⟨.definition, "registration", "registration as athlete agent under statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "16", some 45⟩, [], true⟩,
    ⟨⟨x1, "16/a", some 46⟩, [⟨.definition, "sign", "executing or adopting a tangible symbol", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "16/b", some 47⟩, [⟨.definition, "sign", "associating an electronic symbol, sound or process", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "17", some 48⟩, [⟨.definition, "state", "state, territory or possession of United States", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "18", some 49⟩, [⟨.definition, "student athlete", "individual engaging or eligible for school sports", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49]⟩

noncomputable def c_s702_012 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.prohibition, "individual", "act as athlete agent in Oregon", [], ["holds certificate", "subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.permission, "individual", "act as athlete agent", ["athlete initiates", "submits application within seven days"], ["entering into agency contract"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a", some 2⟩, [⟨.procedure, "student athlete", "initiates communication with individual", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/b", some 3⟩, [⟨.duty, "individual", "submit application for registration", [], [], "within seven days after initial act", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 4⟩, [⟨.effect, "agency contract", "void for violation of section", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "athlete agent", "return consideration received under void contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 5⟩, [⟨.duty, "Department of Education", "issue certificate of registration", ["complies with ORS 702.017 (1)-(2)"], ["subsection (5)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 6⟩, [⟨.power, "Department of Education", "refuse certificate of registration", ["applicant unfit to act as agent"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5/a", some 7⟩, [⟨.other, "Department of Education", "may consider moral turpitude or felony", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5/b", some 8⟩, [⟨.other, "Department of Education", "may consider materially false representation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5/c", some 9⟩, [⟨.other, "Department of Education", "may consider fiduciary disqualification conduct", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5/d", some 10⟩, [⟨.other, "Department of Education", "may consider conduct prohibited by ORS 702.027", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5/e", some 11⟩, [⟨.other, "Department of Education", "may consider agent registration suspension, revocation, denial", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5/f", some 12⟩, [⟨.other, "Department of Education", "may consider conduct causing athletic sanction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5/g", some 13⟩, [⟨.other, "Department of Education", "may consider conduct reflecting against integrity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6", some 14⟩, [], true⟩,
    ⟨⟨x2, "6/a", some 15⟩, [⟨.duty, "Department of Education", "consider recency of conduct", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/b", some 16⟩, [⟨.duty, "Department of Education", "consider nature and context of conduct", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/c", some 17⟩, [⟨.duty, "Department of Education", "consider other relevant conduct of applicant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "7", some 18⟩, [⟨.permission, "athlete agent", "apply to renew registration", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "applicant", "sign renewal under penalty of perjury", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "8", some 19⟩, [⟨.permission, "individual", "file out-of-state renewal copy and certificate", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Education", "renew registration", ["requirements substantially similar", "no adverse action pending"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "8/a", some 20⟩, [⟨.other, "Department of Education", "determine other state requirements substantially similar", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "8/b", some 21⟩, [⟨.other, "Department of Education", "determine registration unsuspended and no action pending", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "9", some 22⟩, [⟨.effect, "certificate of registration or renewal", "valid for two years", [], [], "", "2 years", "", [], ""⟩], true⟩,
    ⟨⟨x2, "10", some 23⟩, [⟨.power, "Department of Education", "suspend, revoke or refuse renewal", ["conduct justifying denial under subsection (5)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "11", some 24⟩, [⟨.power, "Department of Education", "deny, suspend, revoke, refuse registration", [], ["after proper notice and hearing opportunity"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24]⟩

noncomputable def c_s702_017 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "applicant for registration", "submit application in department's form", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "applicant for registration", "allow fingerprints taken upon request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "applicant", "sign application under penalty of perjury", [], ["subsection (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/a", some 2⟩, [⟨.procedure, "applicant", "provide name and principal business address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 3⟩, [⟨.procedure, "applicant", "provide date and place of birth", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x3, "2/c/A", some 5⟩, [⟨.procedure, "applicant", "provide phone numbers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/c/B", some 6⟩, [⟨.procedure, "applicant", "provide electronic communication means and websites", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/d", some 7⟩, [], true⟩,
    ⟨⟨x3, "2/d/A", some 8⟩, [⟨.procedure, "applicant", "provide business name, address and phone", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/d/B", some 9⟩, [⟨.procedure, "applicant", "provide nature of business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/d/C", some 10⟩, [⟨.procedure, "applicant", "provide type of organization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/e", some 11⟩, [⟨.procedure, "applicant", "provide affiliated social media accounts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/f", some 12⟩, [⟨.procedure, "applicant", "provide five-year business and occupational history", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/g", some 13⟩, [], true⟩,
    ⟨⟨x3, "2/g/A", some 14⟩, [⟨.procedure, "applicant", "describe formal training as agent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/g/B", some 15⟩, [⟨.procedure, "applicant", "describe practical experience as agent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/g/C", some 16⟩, [⟨.procedure, "applicant", "describe educational background as agent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/h", some 17⟩, [⟨.procedure, "applicant", "provide names and addresses of three references", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/i", some 18⟩, [⟨.procedure, "applicant", "provide clients for preceding five years", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/j", some 19⟩, [], true⟩,
    ⟨⟨x3, "2/j/A", some 20⟩, [⟨.procedure, "applicant", "provide non-corporate business partners or equity holders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/j/B", some 21⟩, [⟨.procedure, "applicant", "provide corporation officers, directors or major shareholders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/k", some 22⟩, [⟨.procedure, "applicant", "describe status of professional licenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/L", some 23⟩, [], true⟩,
    ⟨⟨x3, "2/L/A", some 24⟩, [⟨.procedure, "applicant", "disclose criminal charges or convictions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/L/B", some 25⟩, [⟨.procedure, "applicant", "identify law enforcement agency involved", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/L/C", some 26⟩, [⟨.procedure, "applicant", "identify date of conviction and penalty", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/m", some 27⟩, [⟨.procedure, "applicant", "disclose false or fraudulent representation determinations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/n", some 28⟩, [⟨.procedure, "applicant", "disclose agent registration denial or disciplinary actions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/o", some 29⟩, [⟨.procedure, "applicant", "disclose occupational sanctions or disciplinary actions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/p", some 30⟩, [⟨.procedure, "applicant", "disclose conduct causing athletic sanctions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/q", some 31⟩, [⟨.procedure, "applicant", "provide student athletes represented past five years", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/r", some 32⟩, [⟨.procedure, "applicant", "disclose civil proceedings within past 15 years", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/s", some 33⟩, [⟨.procedure, "applicant", "disclose spousal or child support arrears", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/t", some 34⟩, [⟨.procedure, "applicant", "disclose bankruptcy adjudications within past 10 years", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/u", some 35⟩, [⟨.procedure, "applicant", "disclose other states where registered or applied", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/v", some 36⟩, [], true⟩,
    ⟨⟨x3, "2/v/A", some 37⟩, [⟨.procedure, "applicant", "provide name of professional league or association", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/v/B", some 38⟩, [⟨.procedure, "applicant", "provide league certification or registration dates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/v/C", some 39⟩, [⟨.procedure, "applicant", "disclose league disciplinary actions or denials", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/w", some 40⟩, [⟨.procedure, "applicant", "provide other information required by department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 41⟩, [⟨.permission, "individual registered out-of-state", "apply for registration under subsection (3)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/a", some 42⟩, [⟨.procedure, "individual registered out-of-state", "submit copy of out-of-state application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/b", some 43⟩, [⟨.procedure, "individual registered out-of-state", "submit signed statement regarding material changes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/c", some 44⟩, [⟨.procedure, "individual registered out-of-state", "submit copy of out-of-state certificate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 45⟩, [⟨.duty, "department", "issue certificate of registration", ["requirements substantially similar", "no action pending"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/a", some 46⟩, [⟨.other, "department", "determine out-of-state requirements substantially similar", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/b", some 47⟩, [⟨.other, "department", "determine registration unsuspended and no action pending", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 48⟩, [], true⟩,
    ⟨⟨x3, "5/a", some 49⟩, [⟨.duty, "department", "cooperate with national organizations and states", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5/b", some 50⟩, [⟨.duty, "department", "exchange information with organizations and agencies", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50]⟩

noncomputable def c_s702_019 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.power, "Department of Education", "issue temporary certificate of registration", ["application or renewal pending"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s702_023 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [⟨.procedure, "applicant", "pay $250 fee for initial registration", [], [], "", "$250", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [⟨.procedure, "applicant", "pay $150 fee for out-of-state registration", [], [], "", "$150", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/c", some 3⟩, [⟨.procedure, "applicant", "pay $150 fee for renewal", [], [], "", "$150", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/d", some 4⟩, [⟨.procedure, "applicant", "pay $150 fee for out-of-state renewal", [], [], "", "$150", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 5⟩, [⟨.appropriation, "Department of Education", "deposit collected fees into department account", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s702_027 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], true⟩,
    ⟨⟨x6, "1", some 0⟩, [⟨.prohibition, "athlete agent", "intentionally initiate contact with athlete", [], ["registered under statutes"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.prohibition, "athlete agent", "intentionally fail to retain or permit inspection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.prohibition, "athlete agent", "intentionally fail to register when required", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [⟨.prohibition, "athlete agent", "intentionally provide false information in application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 4⟩, [⟨.prohibition, "athlete agent", "intentionally predate or postdate agency contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6", some 5⟩, [⟨.prohibition, "athlete agent", "intentionally fail to give athlete eligibility warning", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "7", some 6⟩, [⟨.prohibition, "athlete agent", "intentionally represent athlete after representing institution", [], [], "in preceding four years", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s702_029 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.definition, "communicating or attempting to communicate", "contacting or attempting contact by any message", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.duty, "athlete agent", "give written notice to athletic director", [], [], "before communicating or attempting to communicate", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/a", some 2⟩, [⟨.procedure, "athlete agent", "state intent to influence athlete or parent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b", some 3⟩, [⟨.procedure, "athlete agent", "state intent to have other influence athlete", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 4⟩, [⟨.duty, "athlete agent", "give written notice to athletic director", [], [], "within 10 days after communication initiated", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 5⟩, [⟨.permission, "athlete agent", "deliver notice personally, by mail or electronically", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 6⟩, [⟨.duty, "educational institution", "notify department and leagues of agent's violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s702_030 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [⟨.prohibition, "athlete agent", "give materially false information or promises", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.prohibition, "athlete agent", "furnish value to student athlete before contract", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/c", some 3⟩, [⟨.prohibition, "athlete agent", "furnish value to other individual", [], ["subsection (2)", "registered athlete agent"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 4⟩, [], true⟩,
    ⟨⟨x8, "2/a", some 5⟩, [⟨.permission, "certified athlete agent", "pay pre-contract expenses to student athlete", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b", some 6⟩, [⟨.permission, "certified athlete agent", "pay pre-contract expenses to parent or guardian", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/c", some 7⟩, [⟨.permission, "certified athlete agent", "pay pre-contract expenses to authorized individual", ["expenses satisfy A B C"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/c/A", some 8⟩, [], true⟩,
    ⟨⟨x8, "2/c/B", some 9⟩, [], true⟩,
    ⟨⟨x8, "2/c/C", some 10⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s702_047 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "parties", "execute written agency contract in record", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [], true⟩,
    ⟨⟨x9, "2/a", some 2⟩, [⟨.duty, "written agency contract", "state consideration amount and calculation method", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/b", some 3⟩, [⟨.duty, "written agency contract", "state unlisted persons compensated for signing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/c", some 4⟩, [⟨.duty, "written agency contract", "contain description of reimbursable expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/d", some 5⟩, [⟨.duty, "written agency contract", "contain description of services provided", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/e", some 6⟩, [⟨.duty, "written agency contract", "state duration of contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/f", some 7⟩, [⟨.duty, "written agency contract", "state date of execution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/g", some 8⟩, [⟨.duty, "written agency contract", "state Oregon registration and other states", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 9⟩, [⟨.duty, "written agency contract", "contain conspicuous boldface capital warning notice", [], ["ORS 702.200 applies"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "_1", some 10⟩, [⟨.duty, "notice text", "contain warning to student athlete", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "_1/1", some 11⟩, [⟨.duty, "notice text", "warn regarding loss of athletic eligibility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "_1/2", some 12⟩, [⟨.duty, "notice text", "warn regarding 72-hour athletic director notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "_1/3", some 13⟩, [⟨.duty, "notice text", "warn regarding 14-day cancellation right", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "_1/4", some 14⟩, [⟨.effect, "nonconforming agency contract", "voidable by athlete, parent or guardian", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "student athlete, parent, guardian", "need not return inducement consideration", ["contract is voided"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "_1/5", some 15⟩, [⟨.duty, "athlete agent", "give record of contract to athlete", [], [], "at time of execution", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "_1/6", some 16⟩, [⟨.duty, "agency contract", "be accompanied by signed separate acknowledgment", [], ["ORS 702.200 applies"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "_1/7", some 17⟩, [⟨.duty, "athlete agent", "give record copy of contract and acknowledgment", [], [], "at time of execution", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "_1/8", some 18⟩, [⟨.duty, "parent or guardian", "sign agency contract and revised notice", ["student athlete is minor"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s702_052 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.right, "student athlete, parent, guardian", "cancel agency contract in record", [], [], "within 14 days after entering", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.prohibition, "parties", "waive right to cancel agency contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.exemption, "student athlete, parent, guardian", "pay or return consideration upon cancellation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s702_054 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "athlete agent", "notify athletic director in record of contract", [], [], "within 72 hours or next event", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.duty, "student athlete", "inform athletic director of contract and agent", [], [], "within 72 hours or next event", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.duty, "athlete agent", "notify athletic director of contract", ["athlete subsequently enrolls", "agent knew"], [], "within 72 hours after knowing", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 3⟩, [⟨.duty, "athlete agent", "notify institution of relationship", ["athlete receives scholarship", "relationship motivated"], [], "within 10 days after enrollment", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/a", some 4⟩, [], true⟩,
    ⟨⟨x11, "4/b", some 5⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s702_057 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.right, "institution or athlete", "cause of action against athlete agent", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "award costs and reasonable attorney fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.definition, "damages", "losses, expenses, penalties or suspensions incurred", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.procedure, "cause of action", "accrues upon discovery of violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 3⟩, [⟨.effect, "athlete agent liability", "several and not joint", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5", some 4⟩, [⟨.effect, "ORS 702.005 to 702.065", "does not restrict law or equity remedies", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s702_059 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], true⟩,
    ⟨⟨x13, "1/a", some 1⟩, [⟨.duty, "athlete agent", "retain names and addresses represented", [], [], "for five years", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b", some 2⟩, [⟨.duty, "athlete agent", "retain agency contracts entered into", [], [], "for five years", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/c", some 3⟩, [⟨.duty, "athlete agent", "retain direct recruitment costs incurred", [], [], "for five years", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 4⟩, [⟨.right, "Department of Education", "inspect retained records during business hours", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s702_062 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.effect, "nonresident athlete agent", "appoints Department of Education process agent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.power, "Department of Education", "issue subpoenas for relevant material", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s702_063 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.power, "State Board of Education", "adopt rules to carry out provisions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s702_065 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.duty, "courts, prosecutors, department", "consider uniformity among Uniform Act states", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s702_200 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], true⟩,
    ⟨⟨x17, "1/a", some 1⟩, [⟨.definition, "athletic association, conference or organization", "includes National Collegiate Athletic Association", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b/A", some 3⟩, [⟨.definition, "economic rights", "rights to earn NIL compensation and contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b/B", some 4⟩, [⟨.definition, "economic rights", "excludes compensation from post-secondary institution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/c", some 5⟩, [], true⟩,
    ⟨⟨x17, "1/c/A", some 6⟩, [⟨.definition, "post-secondary institution of education", "public university listed in ORS 352.002", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/c/B", some 7⟩, [⟨.definition, "post-secondary institution of education", "Oregon-based accredited private higher education institution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 8⟩, [⟨.permission, "post-secondary institution", "compensate student athlete for NIL", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/a", some 10⟩, [], true⟩,
    ⟨⟨x17, "3/a/A", some 11⟩, [⟨.prohibition, "institution or athletic association", "restrict student athlete exercising economic rights", [], ["provided in this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/a/B", some 12⟩, [⟨.prohibition, "institution or athletic association", "penalize student athlete exercising economic rights", [], ["provided in this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/a/C", some 13⟩, [⟨.prohibition, "institution or athletic association", "prohibit sports participation for exercising rights", [], ["provided in this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/a/D", some 14⟩, [⟨.prohibition, "institution or athletic association", "impose scholarship requirement refraining from rights", [], ["provided in this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/a/E", some 15⟩, [⟨.prohibition, "institution or athletic association", "prohibit third-party food, lodging or medical", [], ["provided in this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/b", some 16⟩, [], true⟩,
    ⟨⟨x17, "3/b/A", some 17⟩, [⟨.prohibition, "athletic association, conference, organization", "take adverse action against institution or athlete", [], ["provided in this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/b/B", some 18⟩, [⟨.prohibition, "athletic association, conference, organization", "authorize member institution prohibited action", [], ["provided in this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/a", some 20⟩, [⟨.prohibition, "student athlete", "enter contract conflicting with team rules", [], ["non-official team activities NIL allowed"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/b", some 21⟩, [⟨.duty, "student athlete", "disclose contract to designated institutional official", [], [], "if team member or upon seeking", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/c", some 22⟩, [⟨.duty, "post-secondary institution", "disclose specific conflicting rules or terms", ["institution asserts conflict"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/d", some 23⟩, [⟨.effect, "contract or documentation", "confidential and exempt from public disclosure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5", some 24⟩, [⟨.effect, "post-secondary institution", "may establish and enforce student conduct code", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6/a", some 26⟩, [⟨.prohibition, "person or entity", "condition compensation on athletic performance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6/b", some 27⟩, [⟨.permission, "person or entity", "condition compensation on institution attendance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "7", some 28⟩, [⟨.prohibition, "athletic association, conference, organization", "prohibit institution supporting economic rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "8", some 29⟩, [⟨.exemption, "institution or employee", "liability for damages to economic rights", ["routine action or supporting opportunities"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "8/a", some 30⟩, [], true⟩,
    ⟨⟨x17, "8/b", some 31⟩, [], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 6, some 7, some 8, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 20, some 21, some 22, some 23, some 24, some 26, some 27, some 28, some 29, some 30, some 31]⟩

noncomputable def c_s702_205 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.duty, "commercial producer", "pay royalties to student athlete", ["uses NIL on jersey, game, card"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s702_991 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.penalty, "violator of ORS 702.027", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.penalty, "violator of ORS 702.030 (1)(b)", "Class C felony", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.penalty, "violator of 72-hour notice", "Class C felony", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 3⟩, [⟨.penalty, "unregistered athlete agent", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "5", some 4⟩, [⟨.penalty, "unregistered agent representation", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s702_994 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.power, "Department of Education", "assess civil penalty against athlete agent", [], [], "", "not to exceed $25,000", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.procedure, "Department of Education", "impose civil penalties under ORS 183.745", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.appropriation, "State Treasury", "credit civil penalties to General Fund", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def all : List Coverage := [c_s702_001, c_s702_005, c_s702_012, c_s702_017, c_s702_019, c_s702_023, c_s702_027, c_s702_029, c_s702_030, c_s702_047, c_s702_052, c_s702_054, c_s702_057, c_s702_059, c_s702_062, c_s702_063, c_s702_065, c_s702_200, c_s702_205, c_s702_991, c_s702_994]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s702_001, c_s702_005, c_s702_012, c_s702_017, c_s702_019, c_s702_023, c_s702_027, c_s702_029, c_s702_030, c_s702_047, c_s702_052, c_s702_054, c_s702_057, c_s702_059, c_s702_062, c_s702_063, c_s702_065, c_s702_200, c_s702_205, c_s702_991, c_s702_994].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T702.N0
