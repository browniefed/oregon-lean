import UsLaw.Kernel.Norm
import States.OR.Code.T119.S0

namespace States.OR.Rules.Code.T119.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T119.«s119.006»
noncomputable abbrev x1 : Sec := States.OR.Code.T119.«s119.011»
noncomputable abbrev x2 : Sec := States.OR.Code.T119.«s119.016»
noncomputable abbrev x3 : Sec := States.OR.Code.T119.«s119.021»
noncomputable abbrev x4 : Sec := States.OR.Code.T119.«s119.026»
noncomputable abbrev x5 : Sec := States.OR.Code.T119.«s119.032»
noncomputable abbrev x6 : Sec := States.OR.Code.T119.«s119.036»
noncomputable abbrev x7 : Sec := States.OR.Code.T119.«s119.042»
noncomputable abbrev x8 : Sec := States.OR.Code.T119.«s119.046»
noncomputable abbrev x9 : Sec := States.OR.Code.T119.«s119.052»
noncomputable abbrev x10 : Sec := States.OR.Code.T119.«s119.056»
noncomputable abbrev x11 : Sec := States.OR.Code.T119.«s119.062»
noncomputable abbrev x12 : Sec := States.OR.Code.T119.«s119.066»
noncomputable abbrev x13 : Sec := States.OR.Code.T119.«s119.071»
noncomputable abbrev x14 : Sec := States.OR.Code.T119.«s119.076»
noncomputable abbrev x15 : Sec := States.OR.Code.T119.«s119.081»
noncomputable abbrev x16 : Sec := States.OR.Code.T119.«s119.086»

noncomputable def c_s119_006 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "account", "arrangement where custodian handles user digital assets", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "agent", "person designated agent under power of attorney", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "carries", "engages in transmitting electronic communication", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "catalog of electronic communications", "identifying metadata of user's electronic communication", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.definition, "conservator", "has meaning in ORS 125.005", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 5⟩, [⟨.definition, "content of an electronic communication", "substance or meaning of electronic communication", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/a", some 6⟩, [], true⟩,
    ⟨⟨x0, "6/b", some 7⟩, [], true⟩,
    ⟨⟨x0, "6/c", some 8⟩, [], true⟩,
    ⟨⟨x0, "7", some 9⟩, [⟨.definition, "court", "circuit court in Oregon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8", some 10⟩, [⟨.definition, "custodian", "person carrying, maintaining or storing digital asset", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "9", some 11⟩, [⟨.definition, "designated recipient", "person chosen by online tool to administer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "10", some 12⟩, [⟨.definition, "digital asset", "electronic record in which individual has interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "11", some 13⟩, [⟨.definition, "electronic", "relating to electrical, digital, optical capabilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "12", some 14⟩, [⟨.definition, "electronic communication", "has meaning in 18 U.S.C. 2510(12)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "13", some 15⟩, [⟨.definition, "electronic communication service", "custodian providing ability to communicate electronically", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "14", some 16⟩, [⟨.definition, "fiduciary", "original, additional or successor representative or trustee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15", some 17⟩, [⟨.definition, "information", "data, text, images, programs and similar intelligence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "16", some 18⟩, [⟨.definition, "online tool", "electronic service directing digital asset disclosure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "17", some 19⟩, [⟨.definition, "person", "individual, estate, entity, government or legal entity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "18", some 20⟩, [⟨.definition, "personal representative", "executor, administrator or person performing same functions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "19", some 21⟩, [⟨.definition, "power of attorney", "record granting agent authority for principal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "20", some 22⟩, [⟨.definition, "principal", "individual granting authority to agent in POA", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "21", some 23⟩, [⟨.definition, "protected person", "individual for whom conservator appointed or pending", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "22", some 24⟩, [⟨.definition, "record", "retrievable information on tangible or electronic medium", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "23", some 25⟩, [⟨.definition, "remote computing service", "custodian providing processing or storage of assets", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "24", some 26⟩, [⟨.definition, "terms-of-service agreement", "agreement controlling user and custodian relationship", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "25", some 27⟩, [⟨.definition, "trustee", "fiduciary with legal title under trust agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "26", some 28⟩, [⟨.definition, "user", "person having account with custodian", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "27", some 29⟩, [⟨.definition, "will", "includes codicil or testamentary instrument appointing executor", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29]⟩

noncomputable def c_s119_011 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.permission, "custodian", "grant full access to user's account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.permission, "custodian", "grant partial access to user's account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/c", some 3⟩, [⟨.permission, "custodian", "provide copy of accessible digital asset", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 4⟩, [⟨.permission, "custodian", "assess reasonable administrative charge for disclosure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 5⟩, [⟨.exemption, "custodian", "need not disclose deleted digital asset", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 6⟩, [⟨.exemption, "custodian", "need not disclose if segregation unduly burdensome", ["request for some, not all assets"], [], "", "", "", [], ""⟩,
        ⟨.permission, "custodian or fiduciary", "seek court order regarding disclosure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/a", some 7⟩, [], true⟩,
    ⟨⟨x1, "4/b", some 8⟩, [], true⟩,
    ⟨⟨x1, "4/c", some 9⟩, [], true⟩,
    ⟨⟨x1, "4/d", some 10⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s119_016 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.permission, "user", "direct disclosure using online tool", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "direction using online tool", "overrides contrary will, trust, or record", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.permission, "user", "direct disclosure in will, trust, or record", ["no online tool used or provided"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.effect, "user's direction", "overrides contrary terms-of-service agreement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s119_021 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.duty, "custodian", "disclose electronic communications content to personal representative", ["user consented or court directs", "conditions met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1", some 0⟩, [], true⟩,
    ⟨⟨x3, "2", some 1⟩, [], true⟩,
    ⟨⟨x3, "3", some 2⟩, [], true⟩,
    ⟨⟨x3, "4", some 3⟩, [], true⟩,
    ⟨⟨x3, "5", some 4⟩, [], true⟩,
    ⟨⟨x3, "5/a", some 5⟩, [], true⟩,
    ⟨⟨x3, "5/b", some 6⟩, [], true⟩,
    ⟨⟨x3, "5/c", some 7⟩, [], true⟩,
    ⟨⟨x3, "5/c/A", some 8⟩, [], true⟩,
    ⟨⟨x3, "5/c/B", some 9⟩, [], true⟩,
    ⟨⟨x3, "5/c/C", some 10⟩, [], true⟩,
    ⟨⟨x3, "5/c/D", some 11⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s119_026 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.duty, "custodian", "disclose communications catalog and assets to representative", ["conditions met"], ["user prohibited disclosure or court orders"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1", some 0⟩, [], true⟩,
    ⟨⟨x4, "2", some 1⟩, [], true⟩,
    ⟨⟨x4, "3", some 2⟩, [], true⟩,
    ⟨⟨x4, "4", some 3⟩, [], true⟩,
    ⟨⟨x4, "4/a", some 4⟩, [], true⟩,
    ⟨⟨x4, "4/b", some 5⟩, [], true⟩,
    ⟨⟨x4, "4/c", some 6⟩, [], true⟩,
    ⟨⟨x4, "4/d", some 7⟩, [], true⟩,
    ⟨⟨x4, "4/d/A", some 8⟩, [], true⟩,
    ⟨⟨x4, "4/d/B", some 9⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s119_032 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.duty, "custodian", "disclose communications content to designated agent", ["POA expressly grants authority", "conditions met"], ["directed otherwise by principal or court"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1", some 0⟩, [], true⟩,
    ⟨⟨x5, "2", some 1⟩, [], true⟩,
    ⟨⟨x5, "3", some 2⟩, [], true⟩,
    ⟨⟨x5, "4", some 3⟩, [], true⟩,
    ⟨⟨x5, "4/a", some 4⟩, [], true⟩,
    ⟨⟨x5, "4/b", some 5⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s119_036 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.duty, "custodian", "disclose communications catalog and assets to agent", ["conditions met"], ["ordered by court or directed otherwise"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1", some 0⟩, [], true⟩,
    ⟨⟨x6, "2", some 1⟩, [], true⟩,
    ⟨⟨x6, "3", some 2⟩, [], true⟩,
    ⟨⟨x6, "4", some 3⟩, [], true⟩,
    ⟨⟨x6, "4/a", some 4⟩, [], true⟩,
    ⟨⟨x6, "4/b", some 5⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s119_042 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.duty, "custodian", "disclose trust digital assets to original-user trustee", [], ["ordered by court or provided otherwise"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s119_046 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.duty, "custodian", "disclose communications content to non-original trustee", ["conditions met"], ["court order, user direction, or trust"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1", some 0⟩, [], true⟩,
    ⟨⟨x8, "2", some 1⟩, [], true⟩,
    ⟨⟨x8, "3", some 2⟩, [], true⟩,
    ⟨⟨x8, "4", some 3⟩, [], true⟩,
    ⟨⟨x8, "4/a", some 4⟩, [], true⟩,
    ⟨⟨x8, "4/b", some 5⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s119_052 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.duty, "custodian", "disclose communications catalog and assets to trustee", ["conditions met"], ["court order, user direction, or trust"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1", some 0⟩, [], true⟩,
    ⟨⟨x9, "2", some 1⟩, [], true⟩,
    ⟨⟨x9, "3", some 2⟩, [], true⟩,
    ⟨⟨x9, "4", some 3⟩, [], true⟩,
    ⟨⟨x9, "4/a", some 4⟩, [], true⟩,
    ⟨⟨x9, "4/b", some 5⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s119_056 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.power, "court", "grant conservator access to protected person's assets", [], [], "after opportunity for hearing", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.duty, "custodian", "disclose communications catalog and assets to conservator", ["conditions met"], ["court order or user direction"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x10, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x10, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x10, "2/c/A", some 5⟩, [], true⟩,
    ⟨⟨x10, "2/c/B", some 6⟩, [], true⟩,
    ⟨⟨x10, "3", some 7⟩, [⟨.permission, "conservator", "request custodian suspend or terminate account", ["for good cause", "accompanied by order"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s119_062 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "fiduciary", "manage digital assets under tangible property duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [⟨.duty, "fiduciary", "duty of care", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [⟨.duty, "fiduciary", "duty of loyalty", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/c", some 3⟩, [⟨.duty, "fiduciary", "duty of confidentiality", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 4⟩, [], true⟩,
    ⟨⟨x11, "2/a", some 5⟩, [⟨.effect, "fiduciary or recipient authority", "subject to terms of service", [], ["ORS 119.016"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/b", some 6⟩, [⟨.effect, "fiduciary or recipient authority", "subject to other applicable law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/c", some 7⟩, [⟨.effect, "fiduciary or recipient authority", "limited by scope of fiduciary duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/d", some 8⟩, [⟨.prohibition, "fiduciary or recipient authority", "impersonate the user", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 9⟩, [⟨.right, "fiduciary over property", "access digital assets not held by custodian", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 10⟩, [⟨.effect, "fiduciary acting within scope", "authorized user under computer access laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 11⟩, [], true⟩,
    ⟨⟨x11, "5/a", some 12⟩, [⟨.right, "fiduciary over tangible property", "access property and stored digital assets", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5/b", some 13⟩, [⟨.effect, "fiduciary over tangible property", "authorized user under computer access laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6", some 14⟩, [⟨.permission, "custodian", "disclose account information to fiduciary", ["required to terminate account"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "7", some 15⟩, [⟨.permission, "fiduciary of user", "request custodian to terminate user account", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "fiduciary of user", "request in writing physical or electronic", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "7/a", some 16⟩, [⟨.procedure, "fiduciary of user", "accompanied by certified copy death certificate", ["user is deceased"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "7/b", some 17⟩, [⟨.procedure, "fiduciary of user", "accompanied by certified authority document", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "7/c", some 18⟩, [], true⟩,
    ⟨⟨x11, "7/c/A", some 19⟩, [⟨.procedure, "fiduciary of user", "accompanied by custodian's account identifier", ["requested by custodian"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "7/c/B", some 20⟩, [⟨.procedure, "fiduciary of user", "accompanied by evidence linking account", ["requested by custodian"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "7/c/C", some 21⟩, [⟨.procedure, "fiduciary of user", "accompanied by court finding on account", ["requested by custodian"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s119_066 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "custodian", "comply with disclosure or termination request", [], [], "within 60 days of required information", "", "", [], ""⟩,
        ⟨.permission, "fiduciary or designated recipient", "apply to court for compliance order", ["custodian fails to comply"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.effect, "compliance order", "must contain finding of no 18 USC 2702 violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.permission, "custodian", "notify user of disclosure or termination request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 3⟩, [⟨.permission, "custodian", "deny request for disclosure or termination", ["aware of lawful access after request"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5", some 4⟩, [], true⟩,
    ⟨⟨x12, "5/a", some 5⟩, [⟨.effect, "ORS 119.006 to 119.081", "do not limit order specifying account ownership", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5/b", some 6⟩, [⟨.effect, "ORS 119.006 to 119.081", "do not limit order specifying consent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5/c", some 7⟩, [⟨.effect, "ORS 119.006 to 119.081", "do not limit order containing required findings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "6", some 8⟩, [⟨.exemption, "custodian and agents", "immune from liability for good faith compliance", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s119_071 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.effect, "ORS 119.006 to 119.081", "do not impair terms of service rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.effect, "ORS 119.006 to 119.081", "do not give fiduciary expanded rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.effect, "access to digital assets", "modifiable by user, law, or agreement", ["user provided no direction"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s119_076 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.duty, "court", "consider need for uniformity among states", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s119_081 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.effect, "ORS 119.006 to 119.081", "modify E-SIGN Act with statutory exceptions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s119_086 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.effect, "ORS 119.006 to 119.081", "cited as Revised Uniform Fiduciary Access Act", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s119_006, c_s119_011, c_s119_016, c_s119_021, c_s119_026, c_s119_032, c_s119_036, c_s119_042, c_s119_046, c_s119_052, c_s119_056, c_s119_062, c_s119_066, c_s119_071, c_s119_076, c_s119_081, c_s119_086]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s119_006, c_s119_011, c_s119_016, c_s119_021, c_s119_026, c_s119_032, c_s119_036, c_s119_042, c_s119_046, c_s119_052, c_s119_056, c_s119_062, c_s119_066, c_s119_071, c_s119_076, c_s119_081, c_s119_086].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T119.N0
