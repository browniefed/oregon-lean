import UsLaw.Kernel.Norm
import States.OR.Code.T94.S1

namespace States.OR.Rules.Code.T94.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T94.«s94.900»
noncomputable abbrev x1 : Sec := States.OR.Code.T94.«s94.905»
noncomputable abbrev x2 : Sec := States.OR.Code.T94.«s94.915»
noncomputable abbrev x3 : Sec := States.OR.Code.T94.«s94.920»
noncomputable abbrev x4 : Sec := States.OR.Code.T94.«s94.925»
noncomputable abbrev x5 : Sec := States.OR.Code.T94.«s94.930»
noncomputable abbrev x6 : Sec := States.OR.Code.T94.«s94.940»
noncomputable abbrev x7 : Sec := States.OR.Code.T94.«s94.945»
noncomputable abbrev x8 : Sec := States.OR.Code.T94.«s94.953»
noncomputable abbrev x9 : Sec := States.OR.Code.T94.«s94.956»
noncomputable abbrev x10 : Sec := States.OR.Code.T94.«s94.959»
noncomputable abbrev x11 : Sec := States.OR.Code.T94.«s94.962»
noncomputable abbrev x12 : Sec := States.OR.Code.T94.«s94.965»
noncomputable abbrev x13 : Sec := States.OR.Code.T94.«s94.968»
noncomputable abbrev x14 : Sec := States.OR.Code.T94.«s94.971»
noncomputable abbrev x15 : Sec := States.OR.Code.T94.«s94.974»
noncomputable abbrev x16 : Sec := States.OR.Code.T94.«s94.975»
noncomputable abbrev x17 : Sec := States.OR.Code.T94.«s94.976»
noncomputable abbrev x18 : Sec := States.OR.Code.T94.«s94.977»
noncomputable abbrev x19 : Sec := States.OR.Code.T94.«s94.980»
noncomputable abbrev x20 : Sec := States.OR.Code.T94.«s94.983»
noncomputable abbrev x21 : Sec := States.OR.Code.T94.«s94.986»
noncomputable abbrev x22 : Sec := States.OR.Code.T94.«s94.987»
noncomputable abbrev x23 : Sec := States.OR.Code.T94.«s94.989»

noncomputable def c_s94_900 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.power, "Real Estate Commissioner", "accept alternative arrangements giving equivalent purchaser protections", ["impossible or impractical for developer"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.power, "Real Estate Commissioner", "contract with attorney and consultants for review", ["asked to accept alternative arrangements"], [], "", "", "", [], ""⟩,
        ⟨.duty, "attorney", "review timeshare plan and provide written analysis", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "developer", "pay cost of retaining attorneys and consultants", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s94_905 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.duty, "surety bond furnished under ORS 94.890", "equal at least 110 percent indebtedness", [], [], "", "at least 110%", "", [], ""⟩,
        ⟨.duty, "surety bond furnished under ORS 94.890", "be issued by authorized, solvent surety", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "surety bond furnished under ORS 94.890", "provide payment up to limit upon enforcement", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "Real Estate Commissioner", "obligee of surety bond for owners", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "surety bond", "be reduced periodically as principal reduces", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "developer", "prepare document accepting surety bond in recordable form", ["surety bond satisfies requirements"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Real Estate Commissioner", "execute and acknowledge document accepting surety bond", ["surety bond satisfies requirements"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s94_915 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.effect, "records of timeshare sales", "subject to Real Estate Commissioner inspection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.duty, "Real Estate Agency", "adopt rules to carry out timeshare laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.power, "Real Estate Agency", "cooperate with other jurisdictions' agencies on standards", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s94_920 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "nonresident developer", "file irrevocable consent to service on commissioner", [], [], "at time of filing notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "consent to service", "be in writing, executed, verified, containing details", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/a", some 2⟩, [⟨.duty, "consent to service", "set forth name of developer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 3⟩, [⟨.duty, "consent to service", "set forth forwarding address for served documents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/c", some 4⟩, [⟨.duty, "consent to service", "state officer authorization by board resolution", ["developer is corporation or unincorporated association"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 5⟩, [⟨.permission, "developer", "change forwarding address by filing new consent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 6⟩, [⟨.procedure, "person serving commissioner", "deliver duplicate copies of process and papers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 7⟩, [⟨.duty, "commissioner", "immediately forward process copy by registered/certified mail", [], [], "immediately upon service", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "6", some 8⟩, [⟨.duty, "commissioner", "keep record of process, notices, and demands", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s94_925 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.power, "Real Estate Commissioner", "impose civil penalty for timeshare violations", [], [], "", "up to $1,000 per violation", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.procedure, "Real Estate Commissioner", "impose civil penalties under ORS 183.745", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s94_930 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.power, "Real Estate Commissioner", "order person to desist from violations or sales", ["commissioner finds violation of timeshare laws"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.power, "Real Estate Commissioner", "bring court action for injunction and receiver", ["commissioner finds violation or threatened violation"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s94_940 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], true⟩,
    ⟨⟨x6, "1", some 0⟩, [⟨.prohibition, "any person", "employ device, scheme, or artifice to defraud", [], [], "", "", "connection with timeshare plan offering", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.prohibition, "any person", "make untrue statement of material fact", [], [], "", "", "connection with timeshare plan offering", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.prohibition, "any person", "omit material fact necessary to clarify statement", [], [], "", "", "connection with timeshare plan offering", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [⟨.prohibition, "any person", "issue literature with material untruth or omission", [], [], "", "", "connection with timeshare plan offering", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 4⟩, [⟨.prohibition, "any person", "issue advertising without clearly indicating issuer name", [], [], "", "", "connection with timeshare plan offering", [], ""⟩], true⟩,
    ⟨⟨x6, "6", some 5⟩, [⟨.prohibition, "any person", "represent timeshare plan as approved by commissioner", [], ["in conjunction with official public report", "s:connection with timeshare plan offering"], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s94_945 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.prohibition, "developer, agent, or employee", "publish or broadcast false or misleading advertisement", ["with intent to sell or lease"], [], "", "", "", [], ""⟩,
        ⟨.exemption, "publisher, printer, broadcaster, or telecaster", "not liable for publishing prohibited timeshare advertisements", [], ["actual knowledge of falsity", "interest in plan"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s94_953 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], true⟩,
    ⟨⟨x8, "1", some 0⟩, [⟨.definition, "Blanket encumbrance", "financing lien securing payment and authorizing campground foreclosure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.definition, "Campground", "real property of operator available for camping", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [], true⟩,
    ⟨⟨x8, "3/a", some 3⟩, [⟨.definition, "Camping site", "space designed and promoted for camping equipment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/b", some 4⟩, [⟨.definition, "Camping site", "space with no permanent dwelling on it", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 5⟩, [⟨.definition, "Commissioner", "Real Estate Commissioner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 6⟩, [⟨.definition, "Facilities", "specified amenities provided and located on campground", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "6", some 7⟩, [⟨.definition, "Membership camping contract", "agreement granting right to use campgrounds >30 days", [], [], "", ">30 days", "", [], ""⟩], true⟩,
    ⟨⟨x8, "7", some 8⟩, [⟨.definition, "Membership camping contract broker", "person reselling contract on behalf of purchaser", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "8", some 9⟩, [⟨.definition, "Membership camping operator", "person soliciting paid contracts for camping recreation", [], ["501(c)(3) tax exempt entity"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "8/a", some 10⟩, [⟨.exemption, "public mobile home, RV, or camping parks", "excluded from membership camping operator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "8/b", some 11⟩, [⟨.exemption, "reciprocal program arrangers without campgrounds", "excluded from membership camping operator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "9", some 12⟩, [⟨.definition, "Offer", "solicitation designed to enter camping contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "10", some 13⟩, [⟨.definition, "Purchaser", "person entering contract and obtaining use right", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "11", some 14⟩, [⟨.definition, "Sale or sell", "entering into or disposing of contract", [], ["transfer fee offsetting reasonable costs"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "12", some 15⟩, [⟨.definition, "Salesperson", "individual offering camping contracts by direct sales", [], ["membership camping operator", "campground manager"], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s94_956 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.prohibition, "any person", "offer or sell unregistered membership camping contract", [], ["ORS 94.959", "transactions under ORS 94.962", "s:in Oregon"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s94_959 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "membership camping operator", "register contract with Real Estate Commissioner", [], [], "", "", "offering or selling in state", [], ""⟩], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x10, "1/a/A", some 2⟩, [⟨.duty, "membership camping operator", "disclose names and addresses of operator and controlling persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/a/B", some 3⟩, [⟨.duty, "membership camping operator", "disclose operator's experience in camping club business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/a/C", some 4⟩, [⟨.duty, "membership camping operator", "describe purchaser's use right or license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/a/D", some 5⟩, [⟨.duty, "membership camping operator", "describe facilities and recreation services available or planned", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/a/E", some 6⟩, [⟨.duty, "membership camping operator", "describe operator's ownership and rights to facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/a/F", some 7⟩, [⟨.duty, "membership camping operator", "describe material encumbrances affecting campground", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/a/G", some 8⟩, [⟨.duty, "membership camping operator", "describe reciprocal agreements for campground use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/a/H", some 9⟩, [⟨.duty, "membership camping operator", "summarize or provide rules regulating campground use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/a/I", some 10⟩, [⟨.duty, "membership camping operator", "describe all payments required of purchaser", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/a/J", some 11⟩, [⟨.duty, "membership camping operator", "describe restraints on transfer of contracts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/a/K", some 12⟩, [⟨.duty, "membership camping operator", "describe site availability and reservation policies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/a/L", some 13⟩, [⟨.duty, "membership camping operator", "describe rights to change or withdraw facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/a/M", some 14⟩, [⟨.duty, "membership camping operator", "describe grounds for forfeiture of contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/a/N", some 15⟩, [⟨.duty, "membership camping operator", "provide copy of contract form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 16⟩, [⟨.duty, "membership camping operator", "state contracts in effect and intended to be sold", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/c", some 17⟩, [⟨.duty, "new membership camping operator", "file detailed plan offering memberships to prior purchasers", ["campground of failed prior operator"], [], "", "", "", [], ""⟩,
        ⟨.duty, "new membership camping operator", "include written notice procedures and material terms", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "new membership camping operator", "offer terms not materially less favorable than new purchasers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/d", some 18⟩, [⟨.duty, "membership camping operator", "provide other material information required by commissioner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 19⟩, [⟨.duty, "applicant", "sign application", [], [], "", "", "operator, officer, partner, attorney-in-fact", [], ""⟩,
        ⟨.duty, "applicant", "include copy of power of attorney", ["signed under power of attorney"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 20⟩, [⟨.duty, "applicant", "submit application with registration fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 21⟩, [⟨.duty, "operator", "amend application upon material change", [], [], "within 10 days of knowledge", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5", some 22⟩, [⟨.power, "commissioner", "accept disclosure report from another state", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s94_962 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [], true⟩,
    ⟨⟨x11, "1", some 0⟩, [⟨.exemption, "one contract transaction", "exempt from registration", [], ["receives commission or similar payment"], "in 12-month period", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.exemption, "government offer or sale", "exempt from registration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.exemption, "grant of security interest", "exempt from registration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 3⟩, [⟨.exemption, "operator resale of registered contract", "exempt from registration", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s94_965 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.effect, "application for registration", "automatically effective", [], ["denied, earlier date, or delayed"], "after 45 calendar days", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1", some 0⟩, [⟨.other, "commissioner", "application denied under ORS 94.968", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.power, "commissioner", "grant registration effective earlier", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.power, "applicant", "consent to delay of effective date", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s94_968 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.power, "Real Estate Commissioner", "deny, suspend or revoke registration", [], [], "", "", "pursuant to ORS 183.430", [], ""⟩], true⟩,
    ⟨⟨x13, "1/a", some 1⟩, [⟨.other, "membership camping operator", "operator failed to comply with ORS 94.953 to 94.989", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b", some 2⟩, [⟨.other, "membership camping operator", "planned facilities represented without reasonable grounds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/c", some 3⟩, [⟨.other, "membership camping operator", "offering works fraud on purchasers or owners", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 4⟩, [⟨.procedure, "proceedings", "governed by ORS chapter 183", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 5⟩, [⟨.power, "commissioner", "order person to desist and immediately suspend registration", ["immediate suspension necessary to protect from fraud"], [], "", "", "", [], ""⟩,
        ⟨.right, "affected persons", "hearing under ORS 183.430", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 6⟩, [⟨.power, "commissioner", "order violator to desist and refrain from offering", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 7⟩, [⟨.power, "commissioner", "bring circuit court action for injunction and receiver", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s94_971 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.effect, "registration or amendment fee", "sufficient to recover administrative expenses", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Department of Administrative Services", "review registration or amendment fee", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Real Estate Commissioner", "set estimated fee paid with application", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "applicant", "pay final fee before registration becomes effective", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.exemption, "amendment", "exempt from fee", [], ["additional staff work required on disclosures"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.effect, "broker or salesperson registration fee", "$50", [], [], "", "$50", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s94_974 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "seller", "provide prospective purchaser written disclosures", [], ["exempt transaction under ORS 94.962"], "before signing or consideration", "", "", [], ""⟩,
        ⟨.duty, "seller", "take receipt upon delivery of disclosures", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "membership camping operator", "keep receipts on file for inspection", [], [], "for 3 years from receipt", "", "within this state", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.right, "commissioner", "inspect records of sale of contracts", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "campground members list", "exempt from public disclosure as trade secrets", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s94_975 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [], true⟩,
    ⟨⟨x16, "1", some 0⟩, [⟨.prohibition, "any person", "employ device, scheme or artifice to defraud", [], [], "", "", "in offering or sale of contract", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.prohibition, "any person", "make untrue statement of material fact", [], [], "", "", "in offering or sale of contract", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [⟨.prohibition, "any person", "fail to state necessary material fact", [], [], "", "", "in offering or sale of contract", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 3⟩, [⟨.prohibition, "any person", "issue or circulate false or misleading literature", [], [], "", "", "in offering or sale of contract", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 4⟩, [⟨.prohibition, "any person", "issue literature without clearly indicating person's name", [], [], "", "", "in offering or sale of contract", [], ""⟩], true⟩,
    ⟨⟨x16, "6", some 5⟩, [⟨.prohibition, "any person", "state contract is approved by commissioner", [], [], "", "", "in offering or sale of contract", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s94_976 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.prohibition, "operator, agent, or employee", "publish or distribute false or misleading advertising", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "publisher, printer, broadcaster, or telecaster", "not liable for publication", [], ["actual knowledge of falsity", "has interest"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s94_977 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.prohibition, "any person", "act as salesperson or broker without registration", [], ["exempt under ORS 94.962"], "", "", "", [], ""⟩,
        ⟨.exemption, "licensed real estate brokers", "exempt from salesperson or broker registration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.penalty, "violator", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s94_980 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.permission, "salesperson or broker", "apply for registration by filing application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/a", some 1⟩, [⟨.duty, "applicant", "state convictions, injunctions, or consumer penalties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b", some 2⟩, [⟨.duty, "applicant", "describe 5-year employment history and dishonest terminations", [], [], "past five years", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 3⟩, [⟨.duty, "applicant for initial registration", "submit fingerprints and recent photograph", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "applicant for initial registration", "include written acceptance signed by operator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 4⟩, [⟨.power, "commissioner", "deny, suspend, or revoke registration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/a", some 5⟩, [⟨.other, "applicant or registrant", "convicted of crime or penalized under consumer law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/b", some 6⟩, [⟨.other, "applicant or registrant", "violated material provision of ORS 94.925 to 94.983", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/c", some 7⟩, [⟨.other, "applicant or registrant", "engaged in fraudulent or deceitful consumer sales", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 8⟩, [⟨.effect, "salesperson or broker registration", "effective for one year; renewed annually", [], [], "one year", "", "", [], ""⟩,
        ⟨.effect, "application for registration or renewal", "automatically effective", [], ["denied, earlier date, or delayed"], "after 30 business days", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4/a", some 9⟩, [⟨.other, "commissioner", "application denied under subsection (3)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4/b", some 10⟩, [⟨.power, "commissioner", "grant registration effective earlier", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4/c", some 11⟩, [⟨.power, "applicant or registrant", "consent to delay of effective date", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "5", some 12⟩, [⟨.permission, "salesperson", "transfer to new operator", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "membership camping operator", "promptly return salesperson's registration to commissioner", ["salesperson requests"], [], "", "", "", [], ""⟩,
        ⟨.power, "commissioner", "issue registration to new operator", ["registration returned", "$10 fee paid"], [], "", "$10", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6", some 13⟩, [⟨.effect, "salesperson registration", "issued to operator signing written acceptance", [], [], "", "", "", [], ""⟩,
        ⟨.right, "salesperson", "sell contracts only for operator under supervision", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "membership camping operator", "return registration to commissioner without delay", ["salesperson terminates sales activity"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "7", some 14⟩, [⟨.duty, "applicant with active license", "place real estate license on inactive status", [], [], "before issuance of registration", "", "", [], ""⟩,
        ⟨.prohibition, "salesperson or broker", "reactivate real estate license during registration term", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s94_983 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.right, "purchaser", "cancel membership camping contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/a", some 1⟩, [⟨.procedure, "purchaser", "send cancellation notice by certified mail", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/b", some 2⟩, [⟨.procedure, "purchaser", "post notice not later than third business day", [], [], "by midnight of third business day", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 3⟩, [⟨.right, "purchaser", "cancel contract after inspection if uninspected prior", [], [], "by midnight of sixth business day", "", "", [], ""⟩,
        ⟨.effect, "business days computation", "excludes signing day, weekends, and legal holidays", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "membership camping operator", "promptly refund money or consideration paid", [], [], "upon receipt of timely notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 4⟩, [⟨.duty, "membership camping operator", "include prescribed 10-point cancellation statement in contract", [], [], "", "at least 10-point type", "immediately before signature space", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 5⟩, [⟨.duty, "membership camping operator", "include additional cancellation notice language in contract", ["purchaser has not inspected campground"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5", some 6⟩, [⟨.effect, "purchaser act", "ineffective to waive right of cancellation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s94_986 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.prohibition, "membership camping operator", "sell contracts granting campground use", [], ["one requirement satisfied", "campgrounds acquired before September 1, 1985"], "", "", "Oregon", [], ""⟩], true⟩,
    ⟨⟨x21, "1", some 0⟩, [⟨.procedure, "encumbrance holder", "execute, deliver nondisturbance agreement to commissioner", [], [], "", "", "recorded in county", [], ""⟩,
        ⟨.definition, "nondisturbance agreement", "instrument subordinating blanket encumbrance holder's rights", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "encumbrance holder", "include covenant not to disturb purchaser use", [], [], "", "", "nondisturbance agreement", [], ""⟩,
        ⟨.permission, "encumbrance holder", "require continuing purchaser contract or lease payments", [], [], "", "", "nondisturbance agreement", [], ""⟩], true⟩,
    ⟨⟨x21, "1/a", some 1⟩, [⟨.right, "purchaser of contract", "enforce nondisturbance agreement", [], [], "", "", "", [], ""⟩,
        ⟨.right, "operator and purchaser", "enforce agreement", ["operator not in default"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/b", some 2⟩, [⟨.effect, "nondisturbance agreement", "effective despite operator bankruptcy rejection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/c", some 3⟩, [⟨.effect, "nondisturbance agreement", "binding on successors in interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x21, "1/d/A", some 5⟩, [⟨.duty, "encumbrance holder obtaining title", "offer campground title to members association", ["operation not continuing favorably"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/d/B", some 6⟩, [⟨.duty, "encumbrance holder obtaining title", "obtain operational commitment from another entity", ["operation not continuing favorably"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 7⟩, [⟨.duty, "hypothecation lender", "execute, deliver and record nondisturbance agreement", ["lender has campground lien"], [], "", "", "", [], ""⟩,
        ⟨.duty, "superior encumbrance holder", "execute, deliver, record default notice instrument", [], [], "at least 30 days", "", "", [], ""⟩,
        ⟨.definition, "major hypothecation loan", "loan secured by substantially all contracts receivable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 8⟩, [⟨.procedure, "operator", "deliver acceptable surety bond or letter", [], [], "", "at least 105 percent", "", [], ""⟩,
        ⟨.duty, "surety", "authorized in state with sufficient net worth", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "issuer of letter", "acceptable bank, savings and loan, financial institution", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "bond or letter of credit", "covers secured amounts, costs, expenses, fees", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "commissioner", "reduce bond or letter periodically", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 9⟩, [⟨.procedure, "operator", "deliver other acceptable financial assurances", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s94_987 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1/a", some 1⟩, [⟨.power, "court", "declare management failure and appoint trustee", ["irreparable injury likely", "no reasonable alternative"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/a/A", some 2⟩, [], true⟩,
    ⟨⟨x22, "1/a/B", some 3⟩, [], true⟩,
    ⟨⟨x22, "1/b", some 4⟩, [⟨.definition, "active purchaser", "current, dues-paying member of operator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 5⟩, [⟨.power, "court", "attach protective conditions to trustee appointment", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "trustee", "provide copy of court decision to commissioner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 6⟩, [⟨.power, "court", "order operator to carry out alternative", ["reasonable alternative found"], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s94_989 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.effect, "membership camping contracts", "not subdivisions, condominiums, timeshares, or securities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.effect, "membership camping contracts", "are retail installment contracts under ORS chapter 83", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 2⟩, [⟨.duty, "Attorney General", "protect purchaser rights under trade practice laws", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def all : List Coverage := [c_s94_900, c_s94_905, c_s94_915, c_s94_920, c_s94_925, c_s94_930, c_s94_940, c_s94_945, c_s94_953, c_s94_956, c_s94_959, c_s94_962, c_s94_965, c_s94_968, c_s94_971, c_s94_974, c_s94_975, c_s94_976, c_s94_977, c_s94_980, c_s94_983, c_s94_986, c_s94_987, c_s94_989]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s94_900, c_s94_905, c_s94_915, c_s94_920, c_s94_925, c_s94_930, c_s94_940, c_s94_945, c_s94_953, c_s94_956, c_s94_959, c_s94_962, c_s94_965, c_s94_968, c_s94_971, c_s94_974, c_s94_975, c_s94_976, c_s94_977, c_s94_980, c_s94_983, c_s94_986, c_s94_987, c_s94_989].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T94.N1
