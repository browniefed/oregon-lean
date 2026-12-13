import UsLaw.Kernel.Norm
import States.OR.Code.T748.S0

namespace States.OR.Rules.Code.T748.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T748.«s748.103»
noncomputable abbrev x1 : Sec := States.OR.Code.T748.«s748.106»
noncomputable abbrev x2 : Sec := States.OR.Code.T748.«s748.109»
noncomputable abbrev x3 : Sec := States.OR.Code.T748.«s748.112»
noncomputable abbrev x4 : Sec := States.OR.Code.T748.«s748.121»
noncomputable abbrev x5 : Sec := States.OR.Code.T748.«s748.123»
noncomputable abbrev x6 : Sec := States.OR.Code.T748.«s748.130»
noncomputable abbrev x7 : Sec := States.OR.Code.T748.«s748.133»
noncomputable abbrev x8 : Sec := States.OR.Code.T748.«s748.136»
noncomputable abbrev x9 : Sec := States.OR.Code.T748.«s748.139»
noncomputable abbrev x10 : Sec := States.OR.Code.T748.«s748.142»
noncomputable abbrev x11 : Sec := States.OR.Code.T748.«s748.144»
noncomputable abbrev x12 : Sec := States.OR.Code.T748.«s748.148»
noncomputable abbrev x13 : Sec := States.OR.Code.T748.«s748.171»
noncomputable abbrev x14 : Sec := States.OR.Code.T748.«s748.174»
noncomputable abbrev x15 : Sec := States.OR.Code.T748.«s748.177»
noncomputable abbrev x16 : Sec := States.OR.Code.T748.«s748.181»
noncomputable abbrev x17 : Sec := States.OR.Code.T748.«s748.184»
noncomputable abbrev x18 : Sec := States.OR.Code.T748.«s748.201»
noncomputable abbrev x19 : Sec := States.OR.Code.T748.«s748.204»
noncomputable abbrev x20 : Sec := States.OR.Code.T748.«s748.207»
noncomputable abbrev x21 : Sec := States.OR.Code.T748.«s748.211»
noncomputable abbrev x22 : Sec := States.OR.Code.T748.«s748.306»
noncomputable abbrev x23 : Sec := States.OR.Code.T748.«s748.309»
noncomputable abbrev x24 : Sec := States.OR.Code.T748.«s748.312»
noncomputable abbrev x25 : Sec := States.OR.Code.T748.«s748.316»
noncomputable abbrev x26 : Sec := States.OR.Code.T748.«s748.319»
noncomputable abbrev x27 : Sec := States.OR.Code.T748.«s748.322»
noncomputable abbrev x28 : Sec := States.OR.Code.T748.«s748.401»
noncomputable abbrev x29 : Sec := States.OR.Code.T748.«s748.403»
noncomputable abbrev x30 : Sec := States.OR.Code.T748.«s748.406»
noncomputable abbrev x31 : Sec := States.OR.Code.T748.«s748.409»
noncomputable abbrev x32 : Sec := States.OR.Code.T748.«s748.412»
noncomputable abbrev x33 : Sec := States.OR.Code.T748.«s748.414»
noncomputable abbrev x34 : Sec := States.OR.Code.T748.«s748.501»
noncomputable abbrev x35 : Sec := States.OR.Code.T748.«s748.503»
noncomputable abbrev x36 : Sec := States.OR.Code.T748.«s748.506»
noncomputable abbrev x37 : Sec := States.OR.Code.T748.«s748.509»
noncomputable abbrev x38 : Sec := States.OR.Code.T748.«s748.601»
noncomputable abbrev x39 : Sec := States.OR.Code.T748.«s748.603»
noncomputable abbrev x40 : Sec := States.OR.Code.T748.«s748.605»
noncomputable abbrev x41 : Sec := States.OR.Code.T748.«s748.990»

noncomputable def c_s748_103 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "benefit contract", "agreement for benefits authorized by ORS 748.201", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "benefit member", "adult designated member under benefit contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "certificate", "document issued as evidence of benefit contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [], true⟩,
    ⟨⟨x0, "4/a", some 4⟩, [⟨.definition, "impaired", "assets less than total liabilities", [], [], "", "", "society not writing variable contracts", [], ""⟩], true⟩,
    ⟨⟨x0, "4/b", some 5⟩, [⟨.definition, "impaired", "assets less than liabilities plus required surplus", [], [], "", "", "society writing variable contracts", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 6⟩, [⟨.definition, "laws", "society articles, constitution and bylaws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 7⟩, [⟨.definition, "lodge", "subordinate member units of society", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 8⟩, [⟨.definition, "premiums", "premiums, rates, dues payable under certificate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8", some 9⟩, [⟨.definition, "rules", "rules adopted by supreme body or directors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "9", some 10⟩, [⟨.definition, "society", "fraternal benefit society", [], ["otherwise indicated"], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s748_106 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.definition, "fraternal benefit society", "not-for-profit lodge entity providing chapter benefits", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s748_109 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.effect, "society", "operates on lodge system", ["has supreme governing body and lodges"], [], "", "", "", [], ""⟩,
        ⟨.duty, "subordinate lodges", "hold regular meetings at least monthly", [], [], "", "at least once each month", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.permission, "society", "organize lodges for children", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "children in local lodges", "membership, initiation, voice, or vote in management", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s748_112 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], true⟩,
    ⟨⟨x3, "1", some 0⟩, [], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.permission, "society", "provide for election of delegates by mail", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "elected delegates", "constitute majority and two-thirds of votes", [], [], "", "majority; >= 2/3 votes", "", [], ""⟩,
        ⟨.duty, "assembly", "meet at least once every four years", [], [], "", ">= once per 4 years", "", [], ""⟩,
        ⟨.duty, "assembly", "elect board of directors", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "society", "fill board vacancies per society laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.permission, "society", "provide for election of board by mail", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "society", "permit board term exceeding four years", [], [], "", "<= 4 years", "", [], ""⟩,
        ⟨.permission, "society", "fill board vacancies per society laws", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "elected board members", "constitute majority and required amendment votes", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "person filling unexpired term", "considered an elected member", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board", "meet at least quarterly", [], [], "", ">= quarterly", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 3⟩, [⟨.duty, "society", "elect officers by governing body or board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 4⟩, [⟨.duty, "society", "elect only benefit members to body/board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 5⟩, [⟨.duty, "voting member", "have one vote", [], [], "", "1 vote", "", [], ""⟩,
        ⟨.prohibition, "voting member", "cast vote by proxy", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s748_121 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.permission, "society", "carry out purposes directly or indirectly", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [], true⟩,
    ⟨⟨x4, "2/a", some 2⟩, [⟨.duty, "society", "operate by providing specified benefits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b", some 3⟩, [⟨.duty, "society", "operate for specified benevolent/social purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 4⟩, [⟨.power, "every society", "adopt and amend governing laws and rules", [], [], "", "", "", [], ""⟩,
        ⟨.power, "every society", "exercise necessary and incidental powers", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s748_123 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [⟨.duty, "society", "specify class eligibility standards in rules", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "society", "set adult membership age between 15-21", ["benefits provided on children's lives"], [], "", "15 to 21 years", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [⟨.duty, "society", "specify admission process for each class", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/c", some 3⟩, [⟨.duty, "society", "specify class rights and privileges in rules", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "society", "allow only benefit members insurance vote", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 4⟩, [⟨.permission, "society", "admit nonvoting social members", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 5⟩, [⟨.effect, "membership rights", "personal to member and non-assignable", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s748_130 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "domestic society", "locate principal office in this state", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "domestic society", "hold governing body meetings where lodge exists", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "business transacted at allowed meeting", "valid as if held in state", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "domestic society", "keep minutes of proceedings in English", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.permission, "society", "provide in laws for official publication", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "society", "print required notices conspicuously in publication", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "publication mailed to one member", "deemed mailed to co-addressed members", [], ["member requests separate copy"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.duty, "society", "mail or publish annual statement synopsis", [], [], "not later than June 1", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [⟨.permission, "society", "provide for member grievance procedures", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s748_133 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [], true⟩,
    ⟨⟨x7, "1", some 0⟩, [⟨.permission, "seven or more US citizens", "make and sign articles of incorporation", ["majority are Oregon citizens"], [], "", ">= 7 citizens", "", [], ""⟩,
        ⟨.duty, "incorporators", "acknowledge articles before competent officer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [⟨.duty, "incorporators", "state non-confusing proposed corporate name", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [⟨.duty, "incorporators", "state purposes without powers exceeding chapter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/c", some 3⟩, [⟨.duty, "incorporators", "state names and residences of officers/incorporators", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/d", some 4⟩, [⟨.duty, "incorporators", "state plan for officer elections within year", [], [], "within 1 year", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 5⟩, [⟨.duty, "incorporators", "file articles, rules, forms and bond", [], [], "", "", "English", [], ""⟩,
        ⟨.power, "Director of DCBS", "require further information", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Director of DCBS", "approve bond with sureties", [], [], "", "$300,000 to $1,500,000", "", [], ""⟩,
        ⟨.power, "Director of DCBS", "certify and furnish preliminary certificate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 6⟩, [⟨.effect, "preliminary certificate of authority", "invalid after one year", [], ["extended by director", "500 applicants secured"], "1 year", "", "", [], ""⟩,
        ⟨.effect, "articles of incorporation", "null and void after one year", [], ["organization completed and certified"], "1 year", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 7⟩, [⟨.permission, "society", "solicit members to complete organization", ["receipt of preliminary certificate"], [], "", "", "", [], ""⟩,
        ⟨.duty, "society", "collect regular monthly premium and issue receipt", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "society", "incur liability or pay benefits", [], ["conditions 4/a through 4/d met"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/a", some 8⟩, [⟨.duty, "society", "secure 500 benefit applications with insurability", [], [], "", ">= 500 applicants", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/b", some 9⟩, [⟨.duty, "society", "establish 10 lodges admitting 500 applicants", [], [], "", ">= 10 lodges; 500 applicants", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/c", some 10⟩, [⟨.duty, "society", "submit sworn applicant list to director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/d", some 11⟩, [⟨.duty, "society", "show 500 applicants paid aggregate $150,000", [], [], "", ">= 500 applicants; >= $150,000", "", [], ""⟩,
        ⟨.duty, "society", "hold advance premiums in trust", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "society", "return advance premiums to applicants", ["society uncertificated within one year"], [], "within 1 year", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 12⟩, [⟨.power, "Director of DCBS", "make examinations and require further information", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Director of DCBS", "issue certificate of authority to society", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "certificate of authority", "prima facie evidence of corporate existence", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director of DCBS", "cause record of certificate to be made", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "certified copy of certificate record", "admissible as evidence like original", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6", some 13⟩, [⟨.exemption, "authorized incorporated society", "reincorporation not required", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s748_136 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.exemption, "officers and governing body members", "personal liability for society benefits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.permission, "society", "indemnify person for proceeding expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/a", some 2⟩, [⟨.prohibition, "society", "indemnify person adjudged guilty of breach", [], ["subsection (3) applies"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b", some 3⟩, [⟨.prohibition, "society", "indemnify person for compromise settlement", [], ["subsection (3) applies"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 4⟩, [⟨.permission, "society", "indemnify person acting in good faith", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/a", some 5⟩, [], false⟩,
    ⟨⟨x8, "3/b", some 6⟩, [], false⟩,
    ⟨⟨x8, "4", some 7⟩, [⟨.power, "supreme governing body or court", "determine whether conduct met indemnification standard", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "proceeding termination", "not conclusive presumption standard unmet", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "right of indemnification", "nonexclusive and inures to heirs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 8⟩, [⟨.power, "society", "purchase and maintain liability insurance", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s748_139 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.permission, "society", "provide that subordinate bodies cannot waive laws", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "waiver restriction provision", "binding on society, members and beneficiaries", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s748_142 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.permission, "domestic society", "amend laws by governing body or referendum", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "domestic society", "provide for voting by mail", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "domestic society", "adopt amendment by referendum without majority approval", [], [], "within 6 months", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.duty, "domestic society", "obtain Director approval for amendment", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Director of DCBS", "approve or disapprove amendment", [], [], "within 60 days", "", "", [], ""⟩,
        ⟨.duty, "Director of DCBS", "give written notice of disapproval with reasons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.duty, "society", "mail or publish amendments to members", [], [], "within 90 days from approval", "", "", [], ""⟩,
        ⟨.effect, "officer mailing affidavit", "prima facie evidence amendments furnished", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 3⟩, [⟨.duty, "foreign or alien society", "file certified amendments with director", [], [], "within 90 days after enactment", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5", some 4⟩, [⟨.effect, "certified printed copies of amended laws", "prima facie evidence of legal adoption", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s748_144 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.permission, "society", "create and operate not-for-profit institutions", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "not-for-profit institutions", "furnish services free or at reasonable charge", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "society", "report institution property in annual statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.prohibition, "society", "own or operate funeral homes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s748_148 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.permission, "domestic society", "consolidate or merge with other society", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [⟨.duty, "domestic society", "file certified copy of contract with Director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [⟨.duty, "domestic society", "file sworn financial statement with Director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/c", some 3⟩, [⟨.duty, "domestic society", "file certificate of two-thirds governing body approval", [], [], "", "2/3 vote", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/d", some 4⟩, [⟨.duty, "domestic society", "file evidence contract furnished to members", [], [], "at least 60 days prior", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 5⟩, [⟨.power, "Director of DCBS", "approve contract and issue certificate", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "approved merger contract", "in full force and effect", [], ["party incorporated in another state"], "", "", "", [], ""⟩,
        ⟨.duty, "merging society", "file foreign approval certificate with Director", ["party incorporated in another state"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 6⟩, [⟨.effect, "all property rights and interests", "vest in resulting society upon merger", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "real estate title vested under state laws", "shall not revert or be impaired", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 7⟩, [⟨.effect, "officer mailing affidavit", "prima facie evidence notice furnished", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s748_171 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "fraternal benefit society", "obtain and maintain certificate of authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.effect, "certified copy of certificate", "prima facie evidence of society status", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s748_174 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.prohibition, "foreign or alien society", "transact business without certificate of authority", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "foreign or alien society", "comply substantially with domestic society requirements", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Director of DCBS", "authorize foreign society to transact business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "foreign or alien society", "file certified articles of incorporation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.duty, "foreign or alien society", "file certified bylaws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.duty, "foreign or alien society", "file power of attorney to director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 3⟩, [⟨.duty, "foreign or alien society", "file verified statement of business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5", some 4⟩, [⟨.duty, "foreign or alien society", "file official certification of incorporation and licensing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "6", some 5⟩, [⟨.duty, "foreign or alien society", "file copies of certificate forms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "7", some 6⟩, [⟨.duty, "foreign or alien society", "file other information required by director", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s748_177 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.permission, "domestic fraternal benefit society", "convert to mutual life insurance company", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board of directors", "prepare written plan of conversion", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "society", "obtain two-thirds vote of governing body", [], [], "", "2/3 vote", "", [], ""⟩,
        ⟨.duty, "society", "submit conversion plan by mail to members", ["organized under ORS 748.112 (1)(a)"], [], "", "", "", [], ""⟩,
        ⟨.duty, "society", "obtain two-thirds vote of voting members", ["organized under ORS 748.112 (1)(a)"], [], "", "2/3 vote", "", [], ""⟩,
        ⟨.power, "Director of DCBS", "approve conversion to mutual life insurance company", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s748_181 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.duty, "insurance producers of societies", "be licensed under ORS chapter 744", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s748_184 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.permission, "domestic society", "cede individual risks by reinsurance agreement", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "domestic society", "reinsure substantially all insurance in force", [], ["written permission of director"], "", "", "", [], ""⟩,
        ⟨.permission, "domestic society", "take credit for reserves on ceded risks", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "ceding society", "credit allowed as admitted asset or deduction", ["effective after January 1, 1988", "reinsurance not payable without diminution"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.permission, "society", "reinsure risks of another in consolidation", [], ["limitation in subsection (1)"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s748_201 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [⟨.permission, "society", "provide death benefits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [⟨.permission, "society", "provide endowment benefits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/c", some 3⟩, [⟨.permission, "society", "provide annuity benefits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/d", some 4⟩, [⟨.permission, "society", "provide disability benefits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/e", some 5⟩, [⟨.permission, "society", "provide hospital, medical or nursing benefits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/f", some 6⟩, [⟨.permission, "society", "provide monument or tombstone benefits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/g", some 7⟩, [⟨.permission, "society", "provide other benefits authorized for life insurers", ["director determines compliance with mutual requirements"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 8⟩, [⟨.duty, "society", "specify covered persons in rules", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "society", "provide benefits on lives of children", ["application of adult"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s748_204 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.right, "owner of benefit contract", "change beneficiary in accordance with rules", [], ["owner waives right in writing"], "", "", "", [], ""⟩,
        ⟨.power, "society", "limit scope of beneficiary designations", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "society", "provide revocable beneficiary obtains no vested interest", [], [], "until certificate due and payable", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.permission, "society", "provide for payment of funeral benefits", [], [], "", "maximum $1,000", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.effect, "benefit proceeds", "payable to personal representative of deceased", ["no lawful beneficiary", "owner is insured", "u:funeral benefits paid"], [], "", "", "", [], ""⟩,
        ⟨.effect, "benefit proceeds", "payable to certificate owner", ["no lawful beneficiary", "owner other than insured"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s748_207 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.exemption, "money or other benefit", "attachment, garnishment, seizure, or legal process", [], [], "", "", "to pay debt of member/beneficiary", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s748_211 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.duty, "society authorized in state", "issue certificate specifying amount of benefits", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "certificate, riders, laws, application, and amendments", "constitute benefit contract", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "society", "state in certificate that documents form contract", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "society", "indorse or attach application copy to certificate", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "all statements on application", "representations and not warranties", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "waiver of representation provision", "void", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.effect, "subsequent changes to society laws", "bind owner and govern benefit contract", [], ["destroy or diminish contracted benefits"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.effect, "person insured before majority", "bound by application, certificate, and laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 3⟩, [⟨.duty, "society", "provide in laws for reserve impairment assessment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4/a", some 4⟩, [⟨.effect, "unpaid assessment", "stands as indebtedness against certificate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4/b", some 5⟩, [⟨.right, "owner", "accept proportionate reduction in benefits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "5", some 6⟩, [⟨.power, "society", "specify election manner and presumed alternative", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "6", some 7⟩, [⟨.effect, "certified copies of mentioned documents", "received in evidence of terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "7", some 8⟩, [⟨.prohibition, "any person", "deliver certificate without filing and approval", [], [], "", "", "in this state", [], ""⟩,
        ⟨.duty, "society", "meet standard contract provision requirements", [], [], "issued on/after January 1, 1989", "", "", [], ""⟩,
        ⟨.permission, "society", "provide grace period of one full month", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "society", "contain provision stating payable premium amounts", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "society", "contain provision reciting violation terms reducing benefits", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "society", "contain provision stating required reserve deficiency laws", [], ["variable basis contracts"], "", "", "", [], ""⟩,
        ⟨.duty, "society", "provide expelled member may maintain certificate", [], ["nonpayment of premium", "material misrepresentation"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "8", some 9⟩, [⟨.permission, "society", "provide for transfer of ownership at age", [], [], "", "", "", [], ""⟩,
        ⟨.power, "society", "require membership application approval for transfer", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "society", "specify ownership rights prior to transfer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "9", some 10⟩, [⟨.power, "society", "specify terms for assigning benefit contracts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s748_306 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.power, "fraternal benefit society", "provide for group benefit certificate issuance", ["admitted assets exceed liabilities and reserves"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s748_309 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], true⟩,
    ⟨⟨x23, "1/a", some 1⟩, [⟨.permission, "group benefit certificates", "provide benefits for common enterprise persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b", some 2⟩, [⟨.permission, "group benefit certificates", "provide benefits for employer employees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 3⟩, [⟨.permission, "society", "issue group certificates without medical examination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 4⟩, [⟨.duty, "society", "organize persons or employees into lodges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 5⟩, [⟨.permission, "group of persons", "admitted to membership without medical exam", [], [], "", "at least 50 persons", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s748_312 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.permission, "other persons", "become members of lodge after organization", ["provided in society laws"], [], "", "", "", [], ""⟩,
        ⟨.permission, "society", "issue individual benefit certificates to them", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "the lodges", "subject in all respects to society laws", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s748_316 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.permission, "employer or employees", "make group benefit certificate payments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.duty, "employer and employees", "include at least 75 percent of employees", ["joint payments", "benefits offered to all"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s748_319 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.permission, "foreign or alien society", "include home jurisdiction required provisions", [], [], "", "", "issued in this state", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.permission, "domestic society", "include foreign required provisions", [], [], "", "", "issued in other states or countries", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s748_322 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.permission, "group members", "continue membership after group certificate cancellation", ["as provided in society laws"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s748_401 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.duty, "society", "comply with pre-1988 law on nonforfeiture", [], [], "certificates issued before January 1, 1989", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.effect, "paid-up nonforfeiture benefit or option", "not less than life insurer amount", [], [], "certificates issued on/after January 1, 1989", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s748_403 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.effect, "standards of valuation for certificates", "follow laws applicable immediately prior to 1988", [], [], "issued prior to January 1, 1989", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [], true⟩,
    ⟨⟨x29, "2/a", some 2⟩, [⟨.effect, "minimum valuation standard for life certificates", "based on specified mortality tables", [], [], "issued on/after January 1, 1989", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/b", some 3⟩, [⟨.effect, "minimum valuation standard for annuity/disability", "based on authorized life insurer tables", [], [], "issued on/after January 1, 1989", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 4⟩, [⟨.duty, "society", "use valuation methods applicable to life insurers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 5⟩, [⟨.power, "Director of DCBS", "accept other valuation standards", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Director of DCBS", "vary mortality standards for substandard lives", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "5", some 6⟩, [⟨.power, "society", "establish reserves in excess of required reserves", ["consent of domicile director"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "society", "affect contractual rights of benefit member", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s748_406 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.duty, "society transacting business", "file annual financial statement with Director", [], [], "on or before March 1", "", "", [], ""⟩,
        ⟨.duty, "society transacting business", "pay applicable fee established by director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.duty, "society transacting business", "file valuation of certificates in force", [], [], "on or before March 1", "", "", [], ""⟩,
        ⟨.power, "Director of DCBS", "extend valuation filing time", [], [], "not more than two calendar months", "", "", [], ""⟩,
        ⟨.duty, "society", "certify or verify valuation and underlying data", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s748_409 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.duty, "society", "hold, invest, and disburse all assets", [], ["as provided in benefit contract"], "", "", "", [], ""⟩,
        ⟨.prohibition, "member or beneficiary", "acquire individual rights in assets", [], ["as provided in benefit contract"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.power, "society", "create, maintain, invest, and disburse funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 2⟩, [], true⟩,
    ⟨⟨x31, "3/a", some 3⟩, [⟨.power, "society", "establish separate accounts and variable contracts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3/b", some 4⟩, [⟨.power, "society", "adopt special procedures for separate account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3/c", some 5⟩, [⟨.power, "society", "provide special voting and other rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3/d", some 6⟩, [⟨.power, "society", "issue variable contracts exempt from ORS 748.211", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s748_412 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.duty, "society", "invest funds only in authorized investments", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "foreign or alien society investments", "meet requirements if compliant with home law", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s748_414 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [⟨.effect, "licensed society", "declared charitable and benevolent institution", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "funds of society", "state, county, district, municipal, school taxes", [], ["taxes on real estate and equipment"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s748_501 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.power, "Director of DCBS", "examine society transacting or applying for admission", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "examination notice and response provisions", "apply to examination of societies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [⟨.duty, "society examined or valued", "pay expense of examination and valuation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s748_503 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.duty, "Director of DCBS", "notify domestic society of deficiencies", ["investigation finds specified deficiency"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x35, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x35, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x35, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x35, "1/e", some 5⟩, [], false⟩,
    ⟨⟨x35, "1/f", some 6⟩, [], false⟩,
    ⟨⟨x35, "2", some 7⟩, [⟨.duty, "Director of DCBS", "issue written notice requiring deficiencies be corrected", [], [], "", "", "", [], ""⟩,
        ⟨.right, "society", "30 days to comply with request", [], [], "30 days after notice", "", "", [], ""⟩,
        ⟨.duty, "Director of DCBS", "issue show cause notice upon noncompliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 8⟩, [⟨.power, "Director of DCBS", "present facts to Attorney General", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Attorney General", "commence action to enjoin or quo warranto", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "4", some 9⟩, [⟨.duty, "court", "notify officers of society of hearing", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "enter necessary order enjoining or liquidating society", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "enjoined society", "transact business", [], ["deficiency corrected, costs paid, injunction dissolved"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "4/a", some 10⟩, [], false⟩,
    ⟨⟨x35, "4/b", some 11⟩, [], false⟩,
    ⟨⟨x35, "4/c", some 12⟩, [], false⟩,
    ⟨⟨x35, "4/d", some 13⟩, [], false⟩,
    ⟨⟨x35, "5", some 14⟩, [⟨.duty, "society", "cease carrying on further business", ["court orders liquidation"], [], "", "", "", [], ""⟩,
        ⟨.duty, "receiver of society", "possess assets, close affairs, distribute funds", ["court orders liquidation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "6", some 15⟩, [⟨.prohibition, "court of this state", "recognize action under section", [], ["brought by Attorney General on request"], "", "", "", [], ""⟩,
        ⟨.duty, "court", "appoint director as receiver", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "7", some 16⟩, [⟨.effect, "provisions of section", "apply to society voluntarily discontinuing business", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s748_506 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [⟨.duty, "Director of DCBS", "notify foreign/alien society of deficiencies", ["investigation finds specified deficiency"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x36, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x36, "1/c", some 3⟩, [], false⟩,
    ⟨⟨x36, "1/d", some 4⟩, [], false⟩,
    ⟨⟨x36, "2", some 5⟩, [⟨.duty, "Director of DCBS", "issue written notice requiring correction", [], [], "", "", "", [], ""⟩,
        ⟨.right, "foreign or alien society", "30 days to comply with request", [], [], "30 days after notice", "", "", [], ""⟩,
        ⟨.duty, "Director of DCBS", "require society to show cause upon noncompliance", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Director of DCBS", "suspend, revoke, or refuse certificate of authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3", some 6⟩, [⟨.effect, "provisions of section", "do not prevent continuing existing contracts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s748_509 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [⟨.prohibition, "court of this state", "recognize petition for injunction against society", [], ["made by AG on Director request"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s748_601 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [], true⟩,
    ⟨⟨x38, "1/a", some 1⟩, [⟨.exemption, "lodge orders, societies or associations", "this chapter", [], ["subsection (2) of this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "1/b", some 2⟩, [⟨.exemption, "craft or hazardous occupation societies", "this chapter", [], ["subsection (2) of this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "1/c", some 3⟩, [⟨.exemption, "limited domestic employee societies", "this chapter", [], ["subsection (2) of this section"], "", "death <= $400; disability <= $350", "", [], ""⟩], true⟩,
    ⟨⟨x38, "1/d", some 4⟩, [⟨.exemption, "religious, charitable, benevolent domestic societies", "this chapter", [], ["subsection (2) of this section"], "", "death <= $400; disability <= $350", "", [], ""⟩], true⟩,
    ⟨⟨x38, "1/e", some 5⟩, [⟨.exemption, "pre-1880 Armed Forces associations", "this chapter", [], ["subsection (2) of this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/a", some 7⟩, [⟨.duty, "societies under (1)(c) or (d)", "comply with this chapter", ["benefit certificates are issued"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/b", some 8⟩, [⟨.duty, "societies under (1)(d)", "comply with this chapter", ["more than 1,000 members"], [], "", "> 1,000 members", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3", some 9⟩, [⟨.prohibition, "exempt order, society or association", "compensate person for procuring members", [], ["order, society under (1)(b)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "4", some 10⟩, [⟨.effect, "accident death or disability society", "subject to chapter privileges and provisions", [], ["examinations, certificate valuations, incontestability"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "5", some 11⟩, [⟨.power, "Director DCBS", "require information to determine exemption", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "6", some 12⟩, [⟨.duty, "association exempt under (1)(e)", "prove federal tax exemption under 501(c)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "6/a", some 13⟩, [⟨.duty, "association exempt under (1)(e)", "file audited annual statement and opinion", [], [], "on or before June 1 annually", "", "", [], ""⟩,
        ⟨.effect, "Director DCBS", "statement and opinion deemed approved", [], ["order of disapproval within 30 days"], "within 30 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "6/b", some 14⟩, [⟨.power, "Director DCBS", "require periodic financial statements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "6/c", some 15⟩, [⟨.power, "Director DCBS", "order association to increase capital or surplus", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Director DCBS", "order association to cease and desist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "6/d", some 16⟩, [⟨.duty, "association exempt under (1)(e)", "include specified notice with policy", [], [], "", "", "life insurance policy or annuity", [], ""⟩], true⟩,
    ⟨⟨x38, "7", some 17⟩, [⟨.exemption, "exempt societies and associations", "other provisions of state insurance laws", [], ["as provided in ORS 731.042"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s748_603 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [⟨.effect, "societies", "governed by chapter; exempt other insurance", [], ["expressly designated or made applicable"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [⟨.effect, "specified insurance statutes and chapters", "apply to fraternal benefit societies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "3", some 2⟩, [⟨.definition, "insurers", "fraternal benefit societies", [], [], "", "", "ORS 748.603(2) and (3)", [], ""⟩,
        ⟨.definition, "policies", "benefit certificates issued by societies", [], [], "", "", "ORS 748.603(2) and (3)", [], ""⟩], true⟩,
    ⟨⟨x39, "4", some 3⟩, [⟨.effect, "ORS chapter 746", "applies to authorized societies", [], [], "", "", "", [], ""⟩,
        ⟨.right, "any society", "determine membership; offer affiliate benefits", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s748_605 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "", none⟩, [⟨.effect, "economic loss insurance under employee plan", "subject to ORS 742.065 and ORS 748.603", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "economic loss insurance under employee plan", "exempt from other ORS chapter 748", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s748_990 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "1", some 0⟩, [⟨.penalty, "any person", "fine $100-$500, jail up to 1 year", ["willful false statement for membership/benefit"], [], "", "$100 to $500; 30 days to 1 year", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2", some 1⟩, [⟨.penalty, "any person", "penalties for perjury", ["willful false statement under oath"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "3", some 2⟩, [⟨.penalty, "any person", "Class C violation", ["soliciting membership for unlicensed society"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "4", some 3⟩, [⟨.penalty, "any person", "Class C violation", ["willful violation without other penalty"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def all : List Coverage := [c_s748_103, c_s748_106, c_s748_109, c_s748_112, c_s748_121, c_s748_123, c_s748_130, c_s748_133, c_s748_136, c_s748_139, c_s748_142, c_s748_144, c_s748_148, c_s748_171, c_s748_174, c_s748_177, c_s748_181, c_s748_184, c_s748_201, c_s748_204, c_s748_207, c_s748_211, c_s748_306, c_s748_309, c_s748_312, c_s748_316, c_s748_319, c_s748_322, c_s748_401, c_s748_403, c_s748_406, c_s748_409, c_s748_412, c_s748_414, c_s748_501, c_s748_503, c_s748_506, c_s748_509, c_s748_601, c_s748_603, c_s748_605, c_s748_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s748_103, c_s748_106, c_s748_109, c_s748_112, c_s748_121, c_s748_123, c_s748_130, c_s748_133, c_s748_136, c_s748_139, c_s748_142, c_s748_144, c_s748_148, c_s748_171, c_s748_174, c_s748_177, c_s748_181, c_s748_184, c_s748_201, c_s748_204, c_s748_207, c_s748_211, c_s748_306, c_s748_309, c_s748_312, c_s748_316, c_s748_319, c_s748_322, c_s748_401, c_s748_403, c_s748_406, c_s748_409, c_s748_412, c_s748_414, c_s748_501, c_s748_503, c_s748_506, c_s748_509, c_s748_601, c_s748_603, c_s748_605, c_s748_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T748.N0
