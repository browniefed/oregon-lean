import UsLaw.Kernel.Norm
import States.OR.Code.T247.S0

namespace States.OR.Rules.Code.T247.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T247.«s247.002»
noncomputable abbrev x1 : Sec := States.OR.Code.T247.«s247.005»
noncomputable abbrev x2 : Sec := States.OR.Code.T247.«s247.009»
noncomputable abbrev x3 : Sec := States.OR.Code.T247.«s247.012»
noncomputable abbrev x4 : Sec := States.OR.Code.T247.«s247.013»
noncomputable abbrev x5 : Sec := States.OR.Code.T247.«s247.014»
noncomputable abbrev x6 : Sec := States.OR.Code.T247.«s247.015»
noncomputable abbrev x7 : Sec := States.OR.Code.T247.«s247.016»
noncomputable abbrev x8 : Sec := States.OR.Code.T247.«s247.017»
noncomputable abbrev x9 : Sec := States.OR.Code.T247.«s247.018»
noncomputable abbrev x10 : Sec := States.OR.Code.T247.«s247.019»
noncomputable abbrev x11 : Sec := States.OR.Code.T247.«s247.025»
noncomputable abbrev x12 : Sec := States.OR.Code.T247.«s247.035»
noncomputable abbrev x13 : Sec := States.OR.Code.T247.«s247.038»
noncomputable abbrev x14 : Sec := States.OR.Code.T247.«s247.125»
noncomputable abbrev x15 : Sec := States.OR.Code.T247.«s247.171»
noncomputable abbrev x16 : Sec := States.OR.Code.T247.«s247.174»
noncomputable abbrev x17 : Sec := States.OR.Code.T247.«s247.176»
noncomputable abbrev x18 : Sec := States.OR.Code.T247.«s247.178»
noncomputable abbrev x19 : Sec := States.OR.Code.T247.«s247.181»
noncomputable abbrev x20 : Sec := States.OR.Code.T247.«s247.191»
noncomputable abbrev x21 : Sec := States.OR.Code.T247.«s247.195»
noncomputable abbrev x22 : Sec := States.OR.Code.T247.«s247.203»
noncomputable abbrev x23 : Sec := States.OR.Code.T247.«s247.208»
noncomputable abbrev x24 : Sec := States.OR.Code.T247.«s247.275»
noncomputable abbrev x25 : Sec := States.OR.Code.T247.«s247.281»
noncomputable abbrev x26 : Sec := States.OR.Code.T247.«s247.290»
noncomputable abbrev x27 : Sec := States.OR.Code.T247.«s247.292»
noncomputable abbrev x28 : Sec := States.OR.Code.T247.«s247.295»
noncomputable abbrev x29 : Sec := States.OR.Code.T247.«s247.296»
noncomputable abbrev x30 : Sec := States.OR.Code.T247.«s247.298»
noncomputable abbrev x31 : Sec := States.OR.Code.T247.«s247.302»
noncomputable abbrev x32 : Sec := States.OR.Code.T247.«s247.303»
noncomputable abbrev x33 : Sec := States.OR.Code.T247.«s247.307»
noncomputable abbrev x34 : Sec := States.OR.Code.T247.«s247.410»
noncomputable abbrev x35 : Sec := States.OR.Code.T247.«s247.420»
noncomputable abbrev x36 : Sec := States.OR.Code.T247.«s247.555»
noncomputable abbrev x37 : Sec := States.OR.Code.T247.«s247.563»
noncomputable abbrev x38 : Sec := States.OR.Code.T247.«s247.570»
noncomputable abbrev x39 : Sec := States.OR.Code.T247.«s247.580»
noncomputable abbrev x40 : Sec := States.OR.Code.T247.«s247.940»
noncomputable abbrev x41 : Sec := States.OR.Code.T247.«s247.945»
noncomputable abbrev x42 : Sec := States.OR.Code.T247.«s247.948»
noncomputable abbrev x43 : Sec := States.OR.Code.T247.«s247.955»
noncomputable abbrev x44 : Sec := States.OR.Code.T247.«s247.965»
noncomputable abbrev x45 : Sec := States.OR.Code.T247.«s247.967»
noncomputable abbrev x46 : Sec := States.OR.Code.T247.«s247.969»
noncomputable abbrev x47 : Sec := States.OR.Code.T247.«s247.973»

noncomputable def c_s247_002 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "County clerk", "county clerk or official in charge elections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Elector", "individual qualified to vote under Oregon Constitution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [], true⟩,
    ⟨⟨x0, "3/a", some 3⟩, [⟨.definition, "Registration card", "approved state voter registration card", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/b", some 4⟩, [⟨.definition, "Registration card", "prescribed federal voter registration application form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/c", some 5⟩, [⟨.definition, "Registration card", "electronic record submitted to Department of Transportation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/d", some 6⟩, [⟨.definition, "Registration card", "electronic record submitted to Health Authority", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s247_005 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.right, "elector", "vote in election", ["qualified, registered, and casting ballot lawfully"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x1, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x1, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x1, "2", some 4⟩, [⟨.purpose, "State of Oregon", "assist electors in exercising franchise", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s247_009 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.right, "person", "vote in political subdivision election", ["elector registered in political subdivision"], ["specifically provided otherwise"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s247_012 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.permission, "qualified person", "register or update registration by delivering card", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.permission, "qualified person", "register or update registration via designated official", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/c", some 3⟩, [⟨.permission, "qualified person", "register or update registration through Transportation Department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/d", some 4⟩, [⟨.permission, "qualified person", "register or update registration through Health Authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/e", some 5⟩, [⟨.permission, "qualified person", "register or update registration through electronic system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 6⟩, [], true⟩,
    ⟨⟨x3, "2/a", some 7⟩, [⟨.duty, "non-clerk recipient", "forward card to clerk or Secretary", [], [], "within 5 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 8⟩, [⟨.duty, "Secretary or non-resident clerk", "forward card to registrant's county clerk", [], [], "within 5 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 9⟩, [], true⟩,
    ⟨⟨x3, "3/a", some 10⟩, [⟨.effect, "registration", "occurs upon receipt of complete card", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/b", some 11⟩, [⟨.effect, "registration", "occurs on postmark date", ["received late but postmarked on time"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/c", some 12⟩, [⟨.effect, "registration", "occurs on original effective date", ["error or missing birthdate corrected"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/a/A", some 15⟩, [⟨.duty, "county clerk", "register person", ["card contains minimum required elements"], ["ORS 247.125"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/a/B", some 16⟩, [⟨.duty, "county clerk", "register person without signature", ["pursuant to ORS 247.018", "minimum elements met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/b", some 17⟩, [⟨.duty, "county clerk", "attempt to obtain missing information", ["required info missing or incomplete"], [], "", "", "", [], ""⟩,
        ⟨.power, "county clerk", "supply birthdate from previous registration", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "use reasonable efforts to contact registrant", ["information unavailable from clerk sources"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 18⟩, [⟨.effect, "registrant", "considered not affiliated with party", ["card lacks party affiliation"], ["elector updating registration"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "6", some 19⟩, [⟨.power, "county clerk", "contact person to correct scrivener error", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7", some 20⟩, [⟨.power, "county clerk", "appoint officials at designated locations", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "appoint in writing and file appointments", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "be responsible for appointed officials' duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "8", some 21⟩, [⟨.effect, "accepted registration card", "considered active registration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "9", some 22⟩, [⟨.permission, "elector", "update registration at any time", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s247_013 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.effect, "qualified person", "considered registered in county upon registration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.duty, "elector changing counties", "register in new county to vote", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.permission, "elector", "update registration", ["info changed without moving counties"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 3⟩, [⟨.exemption, "elector changing counties", "need not register again", ["registration is updated"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 4⟩, [⟨.effect, "registration of elector", "considered active", ["no evidence of changed information"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6", some 5⟩, [], true⟩,
    ⟨⟨x4, "6/a", some 6⟩, [⟨.effect, "registration of elector", "considered inactive", ["clerk received evidence of change", "clerk mailed notice"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/b", some 7⟩, [⟨.effect, "registration of elector", "considered inactive", ["clerk received evidence of change", "clerk mailed notice"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "7", some 8⟩, [⟨.duty, "elector with inactive registration", "update registration before voting", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s247_014 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.duty, "Transportation and Health Authority", "facilitate electronic transfer of registration info", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s247_015 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.permission, "absent qualified person", "register by mail", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "county clerk", "send card or register physically incapacitated", ["on written request"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.permission, "future citizen", "register before election", [], [], "before 20th day before election", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "cancel future citizen registration", [], ["person provides citizenship evidence", "before election"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s247_016 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.permission, "person at least 16", "register to vote", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.prohibition, "registered 16-17 year old", "vote in election", [], [], "until attaining age 18", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.prohibition, "public official", "disclose registration info as public record", ["under 18 at next election"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s247_017 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.power, "Secretary of State", "adopt schedule for Transportation electronic records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "Secretary of State", "provide electronic records to county clerk", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary or county clerk", "notify person of opt-out and party", [], [], "upon receiving electronic record", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/a", some 2⟩, [⟨.right, "notified person", "decline being registered as elector", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b", some 3⟩, [⟨.right, "notified person", "adopt political party affiliation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 4⟩, [⟨.effect, "electronic record and signature", "constitute completed registration card", ["no opt-out within 21 days"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "register person", ["qualified and not already registered"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 5⟩, [⟨.prohibition, "county clerk", "send ballot or add to list", [], [], "within 21 days of notification", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 6⟩, [⟨.power, "Department of Transportation", "require forms for NVRA compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "6", some 7⟩, [⟨.power, "Secretary of State", "adopt rules implementing subsections 1 to 4", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s247_018 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1/a", some 1⟩, [⟨.power, "Secretary of State", "adopt schedule for Health Authority records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [⟨.power, "Secretary of State", "establish eligible elector records by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/c", some 3⟩, [⟨.prohibition, "Oregon Health Authority", "provide records for non-citizen", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 4⟩, [⟨.power, "Secretary of State", "adopt rules on data transfer format", [], ["processes tested and verified"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/a", some 5⟩, [⟨.effect, "transfer rules", "subject to input and public comment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/b", some 6⟩, [⟨.effect, "transfer rules", "effective only after test and verification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 7⟩, [], true⟩,
    ⟨⟨x9, "3/a", some 8⟩, [⟨.power, "Secretary of State", "develop process to obtain DOT signature", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/b", some 9⟩, [⟨.power, "Secretary of State", "use DOT or possessed signature", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 10⟩, [⟨.duty, "Secretary of State", "provide record to county clerk", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary or county clerk", "notify person of opt-out and options", [], [], "upon receiving electronic record", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4/a", some 11⟩, [⟨.right, "notified person", "decline being registered as elector", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4/b", some 12⟩, [⟨.right, "notified person", "adopt political party affiliation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4/c", some 13⟩, [⟨.right, "notified person", "provide signature", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5", some 14⟩, [⟨.effect, "electronic record", "constitutes completed registration card", ["no opt-out within 21 days"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "register person", ["qualified and not already registered"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "6", some 15⟩, [⟨.prohibition, "county clerk", "send ballot or add to list", [], [], "within 21 days of notification", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "7", some 16⟩, [⟨.duty, "Health Authority and Transportation", "limit transferred data to necessary info", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "use transferred data only for registration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "8", some 17⟩, [⟨.power, "Secretary of State", "adopt rules ensuring unsigned ballots uncounted", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "9", some 18⟩, [⟨.definition, "electronic signature", "electronic form of handwritten signature verifiable", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s247_019 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.power, "Secretary of State", "adopt electronic voter registration system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [⟨.permission, "qualified person with driver license", "use electronic registration system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [⟨.permission, "qualified person with driver permit", "use electronic registration system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/c", some 3⟩, [⟨.permission, "qualified person with ID card", "use electronic registration system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/d", some 4⟩, [⟨.permission, "qualified person with SSN", "use electronic registration system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/a", some 6⟩, [], true⟩,
    ⟨⟨x10, "2/a/A", some 7⟩, [⟨.duty, "electronic voter registration system", "require only final four digits of SSN", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/a/B", some 8⟩, [⟨.power, "electronic voter registration system", "allow electronically submitting signature image", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/a/C", some 9⟩, [⟨.power, "electronic voter registration system", "allow completing and delivering card electronically", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/b", some 10⟩, [⟨.effect, "electronically delivered card", "considered delivered to Secretary of State", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 11⟩, [⟨.effect, "electronic registrant", "consents to signature use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 12⟩, [⟨.duty, "Department of Transportation", "provide digital signature copy to Secretary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5", some 13⟩, [⟨.power, "electronic voter registration system", "include API for approved voter organizations", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Secretary of State", "design approval process for voter organizations", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s247_025 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [], true⟩,
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "elector registering by delivery", "deliver card by closing or midnight", [], [], "by 21st day before election", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.duty, "elector registering by mail", "have card postmarked", [], [], "by 21st day before election", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.duty, "elector registering electronically", "deliver card by 11:59 pm", [], [], "by 21st day before election", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s247_035 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "elections official", "consider residency rules in determining qualifications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [⟨.effect, "residence", "place where habitation is fixed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [⟨.duty, "person with split property", "register where residence or greatest value", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/c", some 3⟩, [⟨.prohibition, "temporary entrant", "gain residence in location", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/d", some 4⟩, [⟨.effect, "person moving states", "loses Oregon residence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/e", some 5⟩, [⟨.effect, "person voting in another state", "loses Oregon residence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/f", some 6⟩, [⟨.exemption, "person temporarily absent", "deemed not to have lost residence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 7⟩, [⟨.exemption, "temporary departee lacking fixed habitation", "deemed not to have lost residence", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "temporary departee lacking fixed habitation", "register at address before departure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 8⟩, [⟨.power, "elections official", "consider listed factors in residency determination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/a", some 9⟩, [⟨.other, "elections official", "may consider where personal mail received", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/b", some 10⟩, [⟨.other, "elections official", "may consider driver licensing location", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/c", some 11⟩, [⟨.other, "elections official", "may consider motor vehicle registration location", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/d", some 12⟩, [⟨.other, "elections official", "may consider immediate family residence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/e", some 13⟩, [⟨.other, "elections official", "may consider utility services address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/f", some 14⟩, [⟨.other, "elections official", "may consider income tax return address", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s247_038 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.right, "homeless or sheltered person", "register to vote", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [], true⟩,
    ⟨⟨x13, "2/a", some 2⟩, [⟨.effect, "residence address of homeless person", "any place describing physical location", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b", some 3⟩, [⟨.effect, "mailing address of homeless person", "office of county clerk", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s247_125 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.prohibition, "any person", "alter registration card information", [], ["authorized election officer", "registrant"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/a", some 1⟩, [⟨.exemption, "elections officer", "alter card in performing duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/b", some 2⟩, [⟨.exemption, "registrant", "alter information on own registration card", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 3⟩, [], true⟩,
    ⟨⟨x14, "2/a", some 4⟩, [⟨.prohibition, "county clerk", "register person who altered citizenship indication", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/b", some 5⟩, [⟨.prohibition, "county clerk", "register person who altered signature statement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s247_171 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "Secretary of State", "design prepare and distribute registration cards", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "distribute federal registration cards", [], [], "", "", "", [], ""⟩,
        ⟨.power, "any person", "apply to print and distribute cards", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Secretary of State", "revoke permission to print distribute cards", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "distribute registration cards without charge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.power, "Secretary of State", "approve agency voter registration forms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.duty, "Secretary of State", "include penalties and fields on cards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/a", some 3⟩, [⟨.other, "voter registration card", "shall contain space for full name", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/b", some 4⟩, [⟨.other, "voter registration card", "shall contain space for address information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/c", some 5⟩, [⟨.other, "voter registration card", "shall contain space for party affiliation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/d", some 6⟩, [⟨.other, "voter registration card", "shall contain space for birth date", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/e", some 7⟩, [⟨.other, "voter registration card", "shall contain space for citizenship indication", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/f", some 8⟩, [⟨.other, "voter registration card", "shall contain space for signature", [], ["ORS 247.018"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 9⟩, [], true⟩,
    ⟨⟨x15, "4/a", some 10⟩, [⟨.other, "voter registration card", "may include space for telephone number", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4/b", some 11⟩, [⟨.other, "voter registration card", "may include previous registration information space", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5", some 12⟩, [⟨.prohibition, "person", "knowingly supply false registration information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "6", some 13⟩, [⟨.prohibition, "clerk or accepting person", "request information unauthorized by law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "7", some 14⟩, [⟨.duty, "person", "attest to information by signing card", [], ["ORS 247.018"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "8", some 15⟩, [⟨.effect, "completed and signed card", "official registration card of elector", [], ["subsection 7 of this section"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s247_174 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "county clerk or official", "determine qualifications of person registering or updating", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.power, "county clerk or official", "reject registration or update", ["person unqualified or card invalid"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk or official", "promptly notify person of rejection", ["registration or update rejected"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [⟨.right, "rejected person", "apply for hearing on qualifications", [], [], "within 10 days of rejection", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "notify applicant of hearing place and time", [], [], "within 10 days of application", "", "", [], ""⟩,
        ⟨.procedure, "county clerk", "hold hearing", [], [], "2 to 20 days post-notice", "", "", [], ""⟩,
        ⟨.right, "applicant", "present evidence of qualification", [], [], "", "", "at hearing", [], ""⟩,
        ⟨.duty, "county clerk", "register or update applicant", ["applicant determined qualified"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s247_176 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], true⟩,
    ⟨⟨x17, "1/a", some 1⟩, [⟨.right, "any person", "request delivery of up to 500 cards", [], [], "", "at most 500 cards", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b", some 2⟩, [⟨.duty, "Secretary of State", "deliver requested cards and electronic card template", [], [], "", "at most 500 cards", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 3⟩, [⟨.duty, "Secretary of State", "adopt rules for delivery requests exceeding 500", [], [], "", "more than 500 cards", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s247_178 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.permission, "any person", "distribute registration card door to door", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation and agencies", "make registration card available", [], [], "", "", "specified offices", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s247_181 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.duty, "county clerk", "prepare and issue voter notification card", [], [], "", "", "nonforwardable mail", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.duty, "county clerk", "issue new voter notification card", ["elector registers or updates", "s:nonforwardable mail"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.right, "elector", "apply for new voter notification card", ["card lost"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "issue new card by nonforwardable mail", ["elector applies after loss"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s247_191 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.power, "county clerk", "alter card and issue notice and card", ["precinct boundaries changed", "u:special district or special elections"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s247_195 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.power, "county clerk", "inquire into validity of elector registration", [], [], "at any time", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "mail inquiry statement and reply form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.right, "elector", "state info correct or request change", [], [], "within 20 days of mailing", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "determine whether inquiry satisfied", [], [], "upon receipt", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "schedule hearing and notify elector", ["inquiry not satisfied"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "county clerk", "hold hearing", [], [], "2 to 20 days post-notice", "", "", [], ""⟩,
        ⟨.right, "elector", "present evidence of qualification", [], [], "", "", "at hearing", [], ""⟩,
        ⟨.duty, "county clerk", "cancel registration", ["registration determined not valid"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s247_203 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [], true⟩,
    ⟨⟨x22, "1", some 0⟩, [⟨.prohibition, "elector updating registration", "change party affiliation", [], [], "20 days before primary to election; i:past record shows party affiliation", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.prohibition, "elector updating registration", "terminate party affiliation", [], [], "20 days before primary to election; i:past record shows party affiliation", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [⟨.prohibition, "elector updating registration", "adopt party affiliation", [], [], "20 days before primary to election; i:past record shows unaffiliated", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s247_208 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.power, "Secretary of State", "designate agencies as voter registration agencies", [], [], "", "", "by rule under NVRA", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.duty, "designated voter registration agency", "make NVRA required services available", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 2⟩, [], true⟩,
    ⟨⟨x23, "3/a", some 3⟩, [⟨.prohibition, "person providing registration services", "seek to influence political preference or registration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/b", some 4⟩, [⟨.prohibition, "person providing registration services", "display political preference or party allegiance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/c", some 5⟩, [⟨.prohibition, "person providing registration services", "discourage person from registering to vote", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/d", some 6⟩, [⟨.prohibition, "person providing registration services", "link registration to services or benefits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/e", some 7⟩, [⟨.prohibition, "person providing registration services", "induce person to register or vote particularly", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 8⟩, [], true⟩,
    ⟨⟨x23, "4/a", some 9⟩, [⟨.duty, "designated state agency", "distribute registration card with required statements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4/b", some 10⟩, [⟨.duty, "designated state agency", "provide form with NVRA required information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5", some 11⟩, [⟨.prohibition, "any person", "use declination info for non-registration purpose", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "6", some 12⟩, [⟨.duty, "designated voter registration agency", "deliver completed cards to clerk or Secretary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "7", some 13⟩, [], true⟩,
    ⟨⟨x23, "7/a", some 14⟩, [⟨.duty, "Secretary of State", "assess new federal NVRA compliance guidelines", [], [], "at least once each biennium", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "7/b", some 15⟩, [⟨.duty, "Secretary of State", "identify steps for ongoing NVRA compliance", [], [], "at least once each biennium", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "7/c", some 16⟩, [⟨.duty, "Secretary of State", "identify barriers and research process opportunities", [], [], "at least once each biennium", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "7/d", some 17⟩, [⟨.duty, "Secretary of State", "identify ways to improve technology use", [], [], "at least once each biennium", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s247_275 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.prohibition, "state or local election official", "consider elector registration inactive for not voting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.effect, "elector registration", "considered active", ["only inactive reason was not voting"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [⟨.power, "Secretary of State", "adopt rules implementing section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s247_281 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.duty, "county clerk", "mail notice to specified inactive electors", [], [], "", "inactive 75th day before election", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x25, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x25, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x25, "2", some 4⟩, [], true⟩,
    ⟨⟨x25, "2/a", some 5⟩, [⟨.duty, "county clerk", "inform elector registration is inactive", [], [], "", "", "notice under subsection (1)", [], ""⟩], true⟩,
    ⟨⟨x25, "2/b", some 6⟩, [⟨.duty, "county clerk", "state reason for inactivation", [], [], "", "", "notice under subsection (1)", [], ""⟩], true⟩,
    ⟨⟨x25, "2/c", some 7⟩, [⟨.duty, "county clerk", "contain reactivation information", [], [], "", "", "notice under subsection (1)", [], ""⟩], true⟩,
    ⟨⟨x25, "2/d", some 8⟩, [⟨.procedure, "county clerk", "send notice 70 to 60 days pre-election", [], [], "70 to 60 days before election", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 9⟩, [⟨.power, "county clerk", "mail notice before other elections; comply subsection 2", ["described in (1)(b)", "75 days pre-election"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4", some 12⟩, [⟨.duty, "Secretary of State", "designate standard notification form", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 12]⟩

noncomputable def c_s247_290 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [], true⟩,
    ⟨⟨x26, "1/a", some 1⟩, [⟨.duty, "elector", "update registration", ["residence address changed within county", "u:subsection (3)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/b", some 2⟩, [⟨.duty, "elector", "update registration", ["desiring party affiliation change or adoption"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/c", some 3⟩, [⟨.duty, "elector", "update registration", ["mailing address changed", "u:subsection (3)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/d", some 4⟩, [⟨.duty, "elector", "update registration", ["name changed", "u:ORS 254.411"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 5⟩, [⟨.procedure, "elector or county clerk", "update registration as provided", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 6⟩, [], true⟩,
    ⟨⟨x26, "3/a", some 7⟩, [⟨.exemption, "elector", "need not update registration", ["USPS/city/county changed address without relocation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3/b", some 8⟩, [⟨.exemption, "elector", "need not update registration", ["updated under ORS 247.292 or 247.296"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s247_292 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.duty, "county clerk", "update elector registration upon specified evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x27, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x27, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x27, "2", some 4⟩, [⟨.duty, "county clerk", "send new voter notification card and notice", [], [], "", "", "nonforwardable mail", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 5⟩, [⟨.right, "elector", "vote despite registration update error", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s247_295 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.duty, "Secretary of State", "subscribe to USPS address service and verify", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.duty, "Secretary of State", "provide changed address information to county clerk", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "update elector registration based on received information", ["update required"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s247_296 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.duty, "county clerk", "verify addresses using mail ballot USPS records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.duty, "county clerk", "automatically update registration or mail notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 2⟩, [⟨.prohibition, "county clerk", "cancel registration within 90 days of election", [], [], "90 days prior to election", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s247_298 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.power, "county clerk", "update registrations after next succeeding election", ["fewer than 22 days between elections"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s247_302 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.effect, "effective date of updated registration", "date county clerk receives evidence", [], [], "", "", "under ORS 247.292", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.effect, "effective date of updated registration", "date clerk changes address on file", [], [], "", "", "under ORS 247.296", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s247_303 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.right, "elector", "update registration before 8 p.m. election day", [], [], "before 8 p.m. on election day", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s247_307 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [], true⟩,
    ⟨⟨x33, "1/a", some 1⟩, [⟨.duty, "county clerk", "issue ballot to elector", ["registration updated after deadline", "previously inactive", "u:subsection (2)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/b", some 2⟩, [⟨.duty, "county clerk", "issue replacement ballot upon request", ["registration updated after deadline", "previously active", "u:subsection (2)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 3⟩, [⟨.duty, "county clerk", "reissue ballot to elector", ["address updated after deadline", "previously active"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3/a", some 5⟩, [], true⟩,
    ⟨⟨x33, "3/a/A", some 6⟩, [⟨.duty, "county clerk", "verify registration and ensure no returned ballot", ["required to reissue under subsection (2)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3/a/B", some 7⟩, [⟨.duty, "county clerk", "clearly mark envelope as reissued ballot", ["required to reissue under subsection (2)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3/a/C", some 8⟩, [⟨.duty, "county clerk", "reissue ballot by mail or other means", ["required to reissue under subsection (2)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3/b", some 9⟩, [⟨.procedure, "elector", "deliver reissued ballot by deadline", [], [], "end of period on election day", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "process timely received reissued ballot", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4", some 10⟩, [⟨.exemption, "county clerk", "need not mail ballots after fifth day", [], [], "after fifth day before election", "", "", [], ""⟩,
        ⟨.right, "elector", "obtain ballot in person through election day", [], [], "up to and including election day", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s247_410 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [⟨.right, "qualified person resident under 20 days", "vote for President or Vice President", ["meets (1) or (2)", "resident under 20 days"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1", some 0⟩, [], true⟩,
    ⟨⟨x34, "2", some 1⟩, [], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s247_420 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.duty, "county clerk", "give \"Federal only\" ballot to eligible person", ["person appears, registers, and verifies eligibility"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [⟨.prohibition, "any person", "supply false information knowing it false", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s247_555 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [⟨.power, "county clerk", "cancel registration of elector", ["grounds under (1)(a) to (1)(d)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x36, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x36, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x36, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x36, "2", some 5⟩, [⟨.duty, "canceled elector", "register in order to vote", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s247_563 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [⟨.duty, "county clerk", "mail notice to elector needing update", [], ["subsection (4)", "ORS 247.555"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 1⟩, [⟨.procedure, "county clerk", "send notice by forwardable mail with card", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/a", some 2⟩, [⟨.duty, "county clerk", "advise elector to return card promptly", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/b", some 3⟩, [⟨.duty, "county clerk", "advise card required before 21st day", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/c", some 4⟩, [⟨.duty, "county clerk", "advise cancellation if inactive for two elections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3", some 5⟩, [⟨.effect, "registration of elector", "considered inactive until updated, canceled, or active", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "4", some 6⟩, [⟨.exemption, "county clerk", "section does not apply", ["evidence received and registration automatically updated"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s247_570 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [⟨.duty, "county registrar", "furnish deceased elector information to county clerk", [], [], "within 5 business days", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "immediately cancel registration of deceased person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [⟨.duty, "county clerk", "furnish information to Secretary of State", [], [], "within 5 business days", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "furnish copy of names to each clerk", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "each county clerk", "immediately cancel registrations of named persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3", some 2⟩, [⟨.duty, "Oregon Health Authority", "furnish monthly deceased resident list to Secretary", [], [], "last week of each month", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "furnish copy of appropriate names to clerks", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "each county clerk", "immediately cancel registrations of named persons", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s247_580 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [⟨.duty, "county clerk", "retain notices and correspondence for two years", [], [], "", "2 years", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [⟨.power, "county clerk", "satisfy retention through computer or microfilm records", [], [], "", "2 years; i:records mechanically maintained", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x39, "2/b", some 3⟩, [], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s247_940 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "1", some 0⟩, [⟨.right, "qualified major or minor political party", "request statewide list of electors", [], [], "", "no more than two requests", "", [], ""⟩,
        ⟨.prohibition, "Secretary of State", "include confidential address or nondisclosable info", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2/a", some 2⟩, [⟨.procedure, "political party", "request list 3 months to 15 days pre-election", [], [], "3 months to 15 days pre-election", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2/a/A", some 3⟩, [], true⟩,
    ⟨⟨x40, "2/a/B", some 4⟩, [], true⟩,
    ⟨⟨x40, "2/b", some 5⟩, [⟨.prohibition, "political party", "request list on election day through 14 days", [], [], "election day through 14 days after", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3", some 6⟩, [⟨.duty, "Secretary of State", "deliver requested list within 10 days", [], [], "within 10 days after request", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "4", some 7⟩, [⟨.prohibition, "Secretary of State", "charge for preparation or delivery of list", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s247_945 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "1", some 0⟩, [⟨.duty, "county clerk", "deliver list of electors to requester", [], [], "request before 45th day before election", "", "", [], ""⟩,
        ⟨.prohibition, "county clerk", "include Address Confidentiality or nonpublic info", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "county clerk", "prepare list in manner requested", [], [], "", "", "capabilities of SOS or clerk", [], ""⟩], true⟩,
    ⟨⟨x41, "2", some 1⟩, [⟨.duty, "county clerk", "charge and deposit actual cost of lists", [], [], "", "", "into county treasury", [], ""⟩], true⟩,
    ⟨⟨x41, "3", some 2⟩, [⟨.duty, "county clerk", "keep record of list recipients", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "4", some 3⟩, [⟨.duty, "Secretary of State", "deliver statewide list of electors upon request", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "charge $500 fee for delivering list", [], ["ORS 247.940 (4)"], "", "$500", "", [], ""⟩,
        ⟨.prohibition, "Secretary of State", "include Address Confidentiality or nonpublic info", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s247_948 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x42, "1/a/A", some 2⟩, [⟨.effect, "elector registration file info", "subject to inspection and included in lists", [], ["ORS 247.965, 247.967, or law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/a/B", some 3⟩, [⟨.effect, "elector registration file info", "subject to inspection and included in lists", [], ["ORS 247.965, 247.967, law, or (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/a/C", some 4⟩, [⟨.effect, "elector registration file info", "subject to inspection and included in lists", [], ["ORS 247.965, 247.967, law, or (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/a/D", some 5⟩, [⟨.effect, "elector registration file info", "subject to inspection and included in lists", [], ["ORS 247.965, 247.967, or law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/a/E", some 6⟩, [⟨.effect, "elector registration file info", "subject to inspection and included in lists", [], ["ORS 247.965, 247.967, or law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/a/F", some 7⟩, [⟨.effect, "elector registration file info", "subject to inspection and included in lists", [], ["ORS 247.965, 247.967, or law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/a/G", some 8⟩, [⟨.effect, "elector registration file info", "subject to inspection and included in lists", [], ["ORS 247.965, 247.967, or law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/a/H", some 9⟩, [⟨.effect, "elector registration file info", "subject to inspection and included in lists", [], ["ORS 247.965, 247.967, or law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/a/I", some 10⟩, [⟨.effect, "elector registration file info", "subject to inspection and included in lists", [], ["ORS 247.965, 247.967, or law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/a/J", some 11⟩, [⟨.effect, "elector registration file info", "subject to inspection and included in lists", [], ["ORS 247.965, 247.967, or law"], "during election period", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "maintain list of elector ballot status", [], [], "during election period", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "update and make available updated list", [], [], "each business day of election period", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/b", some 12⟩, [], true⟩,
    ⟨⟨x42, "1/b/A", some 13⟩, [⟨.definition, "Ballot status", "whether elector has cast ballot in election", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/b/B", some 14⟩, [⟨.definition, "Election period", "ballot mailing start date through election date", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/b/C", some 15⟩, [⟨.definition, "Precinct split", "enhanced precinct identifier for specific ballot configuration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/b/C/i", some 16⟩, [], true⟩,
    ⟨⟨x42, "1/b/C/ii", some 17⟩, [], true⟩,
    ⟨⟨x42, "2", some 18⟩, [], true⟩,
    ⟨⟨x42, "2/a", some 19⟩, [⟨.prohibition, "Secretary of State or clerk", "disclose confidential or Address Confidentiality information", [], ["ORS 247.973 or required by law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2/b", some 20⟩, [⟨.prohibition, "Secretary of State or clerk", "disclose elector birth month", [], ["ORS 247.973 or required by law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2/c", some 21⟩, [⟨.prohibition, "Secretary of State or clerk", "disclose elector birth day of month", [], ["ORS 247.973 or required by law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2/d", some 22⟩, [⟨.prohibition, "Secretary of State or clerk", "disclose elector Social Security number", [], ["ORS 247.973 or required by law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2/e", some 23⟩, [⟨.prohibition, "Secretary of State or clerk", "disclose elector driver license number", [], ["ORS 247.973 or required by law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2/f", some 24⟩, [⟨.prohibition, "Secretary of State or clerk", "disclose elector signature", [], ["ORS 247.973 or required by law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "3", some 25⟩, [⟨.prohibition, "Secretary of State or clerk", "include elector residence address in lists", ["candidate or official", "limits public access under 249.021"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "3/a", some 26⟩, [], true⟩,
    ⟨⟨x42, "3/b", some 27⟩, [], true⟩,
    ⟨⟨x42, "4", some 28⟩, [⟨.other, "this section", "does not limit public record disclosures", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28]⟩

noncomputable def c_s247_955 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "1", some 0⟩, [⟨.prohibition, "recipient of elector list", "use list information for commercial purposes", [], ["subsection (2) of this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2", some 1⟩, [⟨.exemption, "requester of elector list", "commercial purpose ban", ["resale to candidates or PACs political"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s247_965 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "1", some 0⟩, [⟨.right, "any elector", "request residence address exempt from disclosure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "2", some 1⟩, [], true⟩,
    ⟨⟨x44, "2/a", some 2⟩, [⟨.duty, "county clerk", "keep elector and family address exempt", ["personal safety danger demonstrated"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "2/b", some 3⟩, [⟨.duty, "county clerk", "keep elector and family address exempt", ["identified as election worker"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "3", some 4⟩, [⟨.duty, "county clerk", "automatically mail ballot to exempt elector", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "4", some 5⟩, [⟨.effect, "address exemption", "remains in effect until terminated or updated", [], [], "", "", "", [], ""⟩,
        ⟨.right, "elector", "apply for another exemption", ["required to update registration"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "5", some 6⟩, [⟨.effect, "address exemption", "includes exemption under ORS 247.940 or 247.945", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "6", some 7⟩, [], true⟩,
    ⟨⟨x44, "6/a", some 8⟩, [⟨.exemption, "county clerk or SOS", "not liable for granting or denying exemption", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "6/b", some 9⟩, [⟨.exemption, "county clerk or SOS", "not liable for unauthorized release of address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "7", some 10⟩, [], true⟩,
    ⟨⟨x44, "7/a", some 11⟩, [⟨.definition, "election worker", "public body worker serving as official/employee/agent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "7/b", some 12⟩, [⟨.definition, "election worker", "official duties include ORS chapters 246-260", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s247_967 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "", none⟩, [], true⟩,
    ⟨⟨x45, "1", some 0⟩, [⟨.power, "county clerk", "disclose exempt residence address", ["court order or law enforcement request"], ["subsection (3) of this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "2", some 1⟩, [⟨.procedure, "petitioner", "file petition in circuit court for disclosure", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "petitioner", "prove disclosure not unreasonable privacy invasion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "3", some 2⟩, [⟨.prohibition, "county clerk", "disclose actual Address Confidentiality Program address", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s247_969 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "1", some 0⟩, [⟨.power, "Secretary of State", "define personal safety in danger by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "1/a", some 1⟩, [⟨.effect, "elector or family safety", "considered in danger", ["evidence of domestic violence victim"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "1/b", some 2⟩, [⟨.effect, "elector or family safety", "considered in danger", ["evidence of ORS 133.055 orders"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "1/c", some 3⟩, [⟨.effect, "elector or family safety", "considered in danger", ["evidence of contacting police on abuse"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "1/d", some 4⟩, [⟨.effect, "elector or family safety", "considered in danger", ["evidence of restraining/no contact order"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "1/e", some 5⟩, [⟨.effect, "elector or family safety", "considered in danger", ["evidence of filing physical protection proceedings"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2", some 6⟩, [⟨.power, "Secretary of State", "list other similar evidence in rule", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s247_973 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "1", some 0⟩, [⟨.effect, "voter registration signature", "subject to inspection as public record", [], ["subsection (2) of this section"], "", "", "", [], ""⟩,
        ⟨.procedure, "any person", "inspect signature in SOS or clerk office", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "2", some 1⟩, [⟨.prohibition, "any person", "make or provide copy of signature", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "3", some 2⟩, [⟨.exemption, "elections official", "copying ban", ["acting officially under chapters 246 to 260"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "4", some 3⟩, [⟨.exemption, "HAVA voter registration info", "exempt from disclosure as public record", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "5", some 4⟩, [⟨.exemption, "elector disability information", "exempt from disclosure as public record", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def all : List Coverage := [c_s247_002, c_s247_005, c_s247_009, c_s247_012, c_s247_013, c_s247_014, c_s247_015, c_s247_016, c_s247_017, c_s247_018, c_s247_019, c_s247_025, c_s247_035, c_s247_038, c_s247_125, c_s247_171, c_s247_174, c_s247_176, c_s247_178, c_s247_181, c_s247_191, c_s247_195, c_s247_203, c_s247_208, c_s247_275, c_s247_281, c_s247_290, c_s247_292, c_s247_295, c_s247_296, c_s247_298, c_s247_302, c_s247_303, c_s247_307, c_s247_410, c_s247_420, c_s247_555, c_s247_563, c_s247_570, c_s247_580, c_s247_940, c_s247_945, c_s247_948, c_s247_955, c_s247_965, c_s247_967, c_s247_969, c_s247_973]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s247_002, c_s247_005, c_s247_009, c_s247_012, c_s247_013, c_s247_014, c_s247_015, c_s247_016, c_s247_017, c_s247_018, c_s247_019, c_s247_025, c_s247_035, c_s247_038, c_s247_125, c_s247_171, c_s247_174, c_s247_176, c_s247_178, c_s247_181, c_s247_191, c_s247_195, c_s247_203, c_s247_208, c_s247_275, c_s247_281, c_s247_290, c_s247_292, c_s247_295, c_s247_296, c_s247_298, c_s247_302, c_s247_303, c_s247_307, c_s247_410, c_s247_420, c_s247_555, c_s247_563, c_s247_570, c_s247_580, c_s247_940, c_s247_945, c_s247_948, c_s247_955, c_s247_965, c_s247_967].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s247_969, c_s247_973].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T247.N0
