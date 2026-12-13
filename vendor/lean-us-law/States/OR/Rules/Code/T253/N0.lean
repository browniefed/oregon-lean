import UsLaw.Kernel.Norm
import States.OR.Code.T253.S0

namespace States.OR.Rules.Code.T253.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T253.«s253.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T253.«s253.065»
noncomputable abbrev x2 : Sec := States.OR.Code.T253.«s253.070»
noncomputable abbrev x3 : Sec := States.OR.Code.T253.«s253.080»
noncomputable abbrev x4 : Sec := States.OR.Code.T253.«s253.500»
noncomputable abbrev x5 : Sec := States.OR.Code.T253.«s253.510»
noncomputable abbrev x6 : Sec := States.OR.Code.T253.«s253.515»
noncomputable abbrev x7 : Sec := States.OR.Code.T253.«s253.530»
noncomputable abbrev x8 : Sec := States.OR.Code.T253.«s253.540»
noncomputable abbrev x9 : Sec := States.OR.Code.T253.«s253.545»
noncomputable abbrev x10 : Sec := States.OR.Code.T253.«s253.550»
noncomputable abbrev x11 : Sec := States.OR.Code.T253.«s253.565»
noncomputable abbrev x12 : Sec := States.OR.Code.T253.«s253.575»
noncomputable abbrev x13 : Sec := States.OR.Code.T253.«s253.585»
noncomputable abbrev x14 : Sec := States.OR.Code.T253.«s253.640»
noncomputable abbrev x15 : Sec := States.OR.Code.T253.«s253.645»
noncomputable abbrev x16 : Sec := States.OR.Code.T253.«s253.690»
noncomputable abbrev x17 : Sec := States.OR.Code.T253.«s253.700»
noncomputable abbrev x18 : Sec := States.OR.Code.T253.«s253.710»

noncomputable def c_s253_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "absent elector", "person issued ballot prior to mailing date", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "clerk", "county clerk", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "county clerk", "county clerk or elections official", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "elector", "individual qualified under Oregon Constitution Art. II", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s253_065 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.duty, "county clerk", "deliver ballot to military or overseas elector", [], [], "by 45th day before election", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.duty, "county clerk", "deliver ballot to other absent elector", [], [], "not sooner than 29th day", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 3⟩, [⟨.duty, "county clerk", "deliver instructions, return envelope, secrecy envelope", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/a", some 4⟩, [⟨.duty, "county clerk", "include space for elector signature", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 5⟩, [⟨.duty, "county clerk", "include notice regarding timely mailing attestation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/c", some 6⟩, [⟨.duty, "county clerk", "include summary of false statement penalties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 7⟩, [], true⟩,
    ⟨⟨x1, "3/a", some 8⟩, [⟨.duty, "county clerk", "include information required under federal law", [], [], "", "", "military or overseas elector", [], ""⟩], true⟩,
    ⟨⟨x1, "3/b", some 9⟩, [⟨.duty, "county clerk", "include space for elector signature", [], [], "", "", "military or overseas elector", [], ""⟩], true⟩,
    ⟨⟨x1, "3/c", some 10⟩, [⟨.duty, "county clerk", "include notice ensuring binding mailing assertion", [], [], "", "", "military or overseas elector", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 11⟩, [⟨.right, "absent elector", "obtain replacement ballot", ["ballot destroyed, spoiled, lost, not received"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "keep record of replacement ballot", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 12⟩, [⟨.procedure, "county clerk", "mail replacement ballot or provide in office", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6", some 13⟩, [⟨.duty, "county clerk", "count only first ballot received", ["elector voted more than once"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "provide elector's name to Secretary", ["elector voted more than once"], [], "", "", "", [], ""⟩,
        ⟨.effect, "reissued ballot", "counted in lieu of previous ballot", [], ["only original returned", "supplemental ballot"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6/a", some 14⟩, [], false⟩,
    ⟨⟨x1, "6/b", some 15⟩, [], false⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s253_070 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "absent elector", "mark ballot and comply with instructions", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "absent elector", "return marked ballot to clerk office", [], [], "", "", "by any appropriate means", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.duty, "ballot returned other than mail", "be received by county clerk", [], [], "not later than 8 p.m. election day", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [], true⟩,
    ⟨⟨x2, "3/a", some 3⟩, [⟨.duty, "ballot returned by mail", "be received by county clerk", [], [], "not later than 8 p.m. election day", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b", some 4⟩, [], true⟩,
    ⟨⟨x2, "3/b/A", some 5⟩, [⟨.duty, "ballot returned by mail", "have postal indicator mailed by election date", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b/B", some 6⟩, [⟨.duty, "ballot returned by mail", "be received at county clerk office", [], [], "not later than 7 days post-election", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 7⟩, [⟨.effect, "mail ballot lacking legible indicator", "considered mailed on date of election", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "county clerk", "count ballot", ["received within 7 days post-election"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 8⟩, [⟨.duty, "county clerk", "forward ballot to elector's county clerk", ["elector resides in another county"], [], "not later than 8th day post-election", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6", some 9⟩, [⟨.definition, "postal indicator", "meaning given in ORS 254.470", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s253_080 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "clerk", "keep marked absent elector envelope safely", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "clerk", "compare envelope signature with registration record", [], [], "before delivering ballot for counting", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.procedure, "elections officials", "count ballots and make returns", [], ["as otherwise provided in chapter"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s253_500 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.effect, "ORS 253.500 to 253.640", "liberally construed for military or overseas electors", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s253_510 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.definition, "military or overseas elector", "resident absent from residence meeting qualifying criteria", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1", some 0⟩, [⟨.definition, "military or overseas elector", "serving or discharged within 30 days Armed Forces", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.definition, "military or overseas elector", "serving or discharged within 30 days Merchant Marine", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.definition, "military or overseas elector", "temporarily living outside US and DC", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s253_515 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.procedure, "military or overseas electors' ballots", "conform to other absent electors' ballots procedures", [], ["as otherwise provided in 253.500-253.640"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s253_530 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.right, "qualifying spouse or dependent", "vote as military or overseas elector", ["temporarily living outside county or city"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.effect, "nonresident spouse or dependent", "considered Oregon resident for voting purposes", ["intends to reside in Oregon"], [], "", "", "", [], ""⟩,
        ⟨.right, "nonresident spouse or dependent", "vote as military or overseas elector", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "nonresident spouse or dependent", "deemed resident for over 30 days", [], [], "", "", "elector's last residence", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s253_540 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.right, "military or overseas elector", "secure ballot by submitting application", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "forward application to county clerk", ["application addressed to Secretary"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.procedure, "military or overseas elector", "submit written signed application", [], [], "", "", "mail, email, fax, or rule-authorized means", [], ""⟩,
        ⟨.effect, "written application", "valid for subsequent elections until notice or disqualification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/a", some 2⟩, [⟨.duty, "applicant", "provide name and current mailing address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b", some 3⟩, [⟨.duty, "applicant", "state citizenship of United States", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/c", some 4⟩, [⟨.duty, "applicant", "state age 18 or older on election date", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/d", some 5⟩, [⟨.duty, "applicant", "state residence in state over 20 days; address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/e", some 6⟩, [⟨.duty, "applicant", "state qualifying facts as elector, spouse, or dependent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/f", some 7⟩, [⟨.duty, "applicant", "state not requesting or voting elsewhere", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/g", some 8⟩, [⟨.duty, "applicant", "designate party affiliation or state unaffiliated", ["desires to vote in primary"], [], "", "", "", [], ""⟩,
        ⟨.right, "unaffiliated applicant", "request major party primary ballot", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "send requested party ballot", ["party primary admits unaffiliated electors"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s253_545 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "county clerk", "mail prescribed materials to applicant", ["application made under ORS 253.540"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.effect, "completed and signed application", "constitutes valid registration for applicant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.exemption, "county clerk", "need not mail ballot", [], [], "application received after 5th day pre-election", "", "", [], ""⟩,
        ⟨.permission, "county clerk", "make ballot available in clerk office", [], [], "application received after 5th day pre-election", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s253_550 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.effect, "federal absentee ballot application", "given same effect as state application", ["made under federal absentee voting statute"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s253_565 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.right, "military or overseas elector", "secure special ballot for primary or general election", ["qualifying belief of foreign absence and mail delay"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [⟨.procedure, "military or overseas elector", "believe elector will reside outside US and DC", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [⟨.procedure, "military or overseas elector", "believe unable to return regular ballot in time", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 3⟩, [⟨.procedure, "military or overseas elector", "submit signed written request before election", [], [], "", "", "mail, email, fax, or rule-authorized means", [], ""⟩,
        ⟨.duty, "Secretary of State", "forward application to county clerk", ["application addressed to Secretary"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/a", some 4⟩, [⟨.duty, "applicant", "provide name and current mailing address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/b", some 5⟩, [⟨.duty, "applicant", "designate election for special ballot", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/c", some 6⟩, [⟨.duty, "applicant", "state citizenship of United States", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/d", some 7⟩, [⟨.duty, "applicant", "state age 18 or older on election date", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/e", some 8⟩, [⟨.duty, "applicant", "state residence in state over 20 days; address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/f", some 9⟩, [⟨.duty, "applicant", "state qualifying facts as military or overseas elector", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/g", some 10⟩, [⟨.duty, "applicant", "state facts qualifying for special ballot", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/h", some 11⟩, [⟨.duty, "applicant", "state not requesting or voting elsewhere", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/i", some 12⟩, [⟨.duty, "applicant", "designate party affiliation or unaffiliated", ["requests ballot for primary election"], [], "", "", "", [], ""⟩,
        ⟨.right, "unaffiliated applicant", "request major political party ballot", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "send requested party ballot", ["party primary admits unaffiliated electors"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 13⟩, [⟨.effect, "application for special ballot", "valid only for specified election", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 14⟩, [⟨.duty, "county clerk", "list scheduled offices, measures, and write-in spaces", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 15⟩, [⟨.right, "elector", "write in eligible candidates and vote on measures", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s253_575 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "county clerk", "mail special ballot, instructions, and return envelope", ["application under 253.565 and residence in county"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [⟨.duty, "absent elector", "sign statement that elector is qualified", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [⟨.duty, "absent elector", "sign statement of personally marking ballot", [], ["prevented by physical disability"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 3⟩, [⟨.effect, "completed and signed application", "constitutes valid registration for elector", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 4⟩, [⟨.duty, "county clerk", "treat application as under ORS 253.540", ["received on or after 45th day pre-election"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 5⟩, [⟨.right, "military or overseas elector", "obtain replacement ballot", ["ballot destroyed, spoiled, lost, or not received"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "keep record of each replacement ballot", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5", some 6⟩, [⟨.procedure, "county clerk", "mail or make replacement ballot available in office", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "6", some 7⟩, [⟨.prohibition, "county clerk", "count ballot of elector voting more than once", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "reissued ballot due to ballot change", "counted in lieu of previous ballot", [], ["exceptions in (6)(a) and (6)(b)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "6/a", some 8⟩, [⟨.exemption, "previous ballot", "counted if only original ballot returned", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "6/b", some 9⟩, [⟨.exemption, "previous ballot", "counted if reissued ballot was supplemental only", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s253_585 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.power, "Secretary of State", "receive ballots from military or overseas electors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.duty, "Secretary of State", "deliver ballot to county clerk or elections officer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [], true⟩,
    ⟨⟨x13, "3/a", some 3⟩, [⟨.effect, "ballot received by Secretary", "considered received by county clerk", [], [], "not later than 8 p.m. election day", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/b", some 4⟩, [], true⟩,
    ⟨⟨x13, "3/b/A", some 5⟩, [⟨.duty, "ballot received by Secretary", "have postal indicator mailed by election date", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/b/B", some 6⟩, [⟨.duty, "ballot received by Secretary", "be received by Secretary within 7 days post-election", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 7⟩, [⟨.effect, "mail ballot lacking legible indicator", "considered mailed on date of election", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "county clerk", "count ballot", ["received within 7 days post-election"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 8⟩, [⟨.definition, "postal indicator", "meaning given that term in ORS 254.470", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s253_640 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.duty, "public officers with Chapter 253 duties", "coordinate with federal authority to facilitate voting", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s253_645 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.duty, "Secretary of State", "assure active military elector not denied vote", [], [], "", "", "national emergency", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s253_690 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.right, "military or overseas elector", "cast ballot using fax or email", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "count ballot cast by fax or email", [], ["conditions (1)(a) to (1)(c) not met"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [⟨.procedure, "ballot", "received in county clerk office", [], [], "not later than 8 p.m. election day", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b", some 2⟩, [⟨.procedure, "ballot", "accompanied by signed envelope and signed waiver", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/c", some 3⟩, [⟨.procedure, "elector signature", "verified under subsection (4)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 4⟩, [⟨.duty, "elector casting electronic ballot", "complete and sign waiver attesting to information", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Secretary of State", "design form of waiver by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/a", some 5⟩, [⟨.procedure, "waiver form", "contain contact information spaces", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/b", some 6⟩, [⟨.definition, "waiver", "substantially specified text acknowledging waiver of secrecy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/c", some 7⟩, [⟨.procedure, "waiver form", "contain compliance notice to elector", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/d", some 8⟩, [⟨.procedure, "waiver form", "provide space for elector signature", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/a", some 10⟩, [⟨.duty, "elector", "submit envelope and waiver by fax", ["ballot cast by fax"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/b", some 11⟩, [⟨.duty, "elector", "submit envelope and waiver by email", ["ballot cast by email"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 12⟩, [⟨.duty, "county clerk", "verify elector signature on return envelope", [], [], "", "", "procedure provided by Secretary rules", [], ""⟩,
        ⟨.duty, "Secretary of State", "limit verification personnel to ballot counting personnel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 13⟩, [⟨.power, "Secretary of State", "adopt rules to administer section and secrecy", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s253_700 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "clerk, official or elector", "challenge ballot of suspected unqualified absent elector", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "challenger", "challenge ballot before removal from return envelope", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.procedure, "challenger", "make challenge in writing under oath on form", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "challenger", "include name, challenger residence, challenged name, facts", [], [], "", "", "", [], ""⟩,
        ⟨.power, "any elections official", "administer challenge oath or affirmation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s253_710 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.prohibition, "any person", "alter absent elector ballot application information", [], ["authorized elections officer", "applicant"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1", some 0⟩, [], true⟩,
    ⟨⟨x18, "2", some 1⟩, [], true⟩],
    [none, some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s253_005, c_s253_065, c_s253_070, c_s253_080, c_s253_500, c_s253_510, c_s253_515, c_s253_530, c_s253_540, c_s253_545, c_s253_550, c_s253_565, c_s253_575, c_s253_585, c_s253_640, c_s253_645, c_s253_690, c_s253_700, c_s253_710]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s253_005, c_s253_065, c_s253_070, c_s253_080, c_s253_500, c_s253_510, c_s253_515, c_s253_530, c_s253_540, c_s253_545, c_s253_550, c_s253_565, c_s253_575, c_s253_585, c_s253_640, c_s253_645, c_s253_690, c_s253_700, c_s253_710].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T253.N0
