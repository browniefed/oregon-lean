import UsLaw.Kernel.Norm
import States.OR.Code.T283.S0

namespace States.OR.Rules.Code.T283.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T283.«s283.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T283.«s283.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T283.«s283.076»
noncomputable abbrev x3 : Sec := States.OR.Code.T283.«s283.080»
noncomputable abbrev x4 : Sec := States.OR.Code.T283.«s283.085»
noncomputable abbrev x5 : Sec := States.OR.Code.T283.«s283.087»
noncomputable abbrev x6 : Sec := States.OR.Code.T283.«s283.089»
noncomputable abbrev x7 : Sec := States.OR.Code.T283.«s283.091»
noncomputable abbrev x8 : Sec := States.OR.Code.T283.«s283.092»
noncomputable abbrev x9 : Sec := States.OR.Code.T283.«s283.095»
noncomputable abbrev x10 : Sec := States.OR.Code.T283.«s283.100»
noncomputable abbrev x11 : Sec := States.OR.Code.T283.«s283.110»
noncomputable abbrev x12 : Sec := States.OR.Code.T283.«s283.120»
noncomputable abbrev x13 : Sec := States.OR.Code.T283.«s283.130»
noncomputable abbrev x14 : Sec := States.OR.Code.T283.«s283.140»
noncomputable abbrev x15 : Sec := States.OR.Code.T283.«s283.143»
noncomputable abbrev x16 : Sec := States.OR.Code.T283.«s283.170»
noncomputable abbrev x17 : Sec := States.OR.Code.T283.«s283.305»
noncomputable abbrev x18 : Sec := States.OR.Code.T283.«s283.310»
noncomputable abbrev x19 : Sec := States.OR.Code.T283.«s283.312»
noncomputable abbrev x20 : Sec := States.OR.Code.T283.«s283.313»
noncomputable abbrev x21 : Sec := States.OR.Code.T283.«s283.314»
noncomputable abbrev x22 : Sec := States.OR.Code.T283.«s283.315»
noncomputable abbrev x23 : Sec := States.OR.Code.T283.«s283.320»
noncomputable abbrev x24 : Sec := States.OR.Code.T283.«s283.325»
noncomputable abbrev x25 : Sec := States.OR.Code.T283.«s283.330»
noncomputable abbrev x26 : Sec := States.OR.Code.T283.«s283.335»
noncomputable abbrev x27 : Sec := States.OR.Code.T283.«s283.337»
noncomputable abbrev x28 : Sec := States.OR.Code.T283.«s283.340»
noncomputable abbrev x29 : Sec := States.OR.Code.T283.«s283.343»
noncomputable abbrev x30 : Sec := States.OR.Code.T283.«s283.345»
noncomputable abbrev x31 : Sec := States.OR.Code.T283.«s283.350»
noncomputable abbrev x32 : Sec := States.OR.Code.T283.«s283.390»
noncomputable abbrev x33 : Sec := States.OR.Code.T283.«s283.395»
noncomputable abbrev x34 : Sec := States.OR.Code.T283.«s283.398»
noncomputable abbrev x35 : Sec := States.OR.Code.T283.«s283.401»
noncomputable abbrev x36 : Sec := States.OR.Code.T283.«s283.410»
noncomputable abbrev x37 : Sec := States.OR.Code.T283.«s283.415»
noncomputable abbrev x38 : Sec := States.OR.Code.T283.«s283.417»
noncomputable abbrev x39 : Sec := States.OR.Code.T283.«s283.419»
noncomputable abbrev x40 : Sec := States.OR.Code.T283.«s283.421»
noncomputable abbrev x41 : Sec := States.OR.Code.T283.«s283.423»
noncomputable abbrev x42 : Sec := States.OR.Code.T283.«s283.425»
noncomputable abbrev x43 : Sec := States.OR.Code.T283.«s283.990»

noncomputable def c_s283_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Department", "Oregon Department of Administrative Services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Director", "Director of DAS", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "State agency", "state agency as defined in ORS 291.002", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s283_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.effect, "federal laws and regulations", "govern over chapter provisions", ["federal granted funds involved"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s283_076 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.establishment, "Operating Fund", "established in State Treasury", [], [], "", "", "", [], ""⟩,
        ⟨.power, "DAS", "invest moneys in Operating Fund", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "interest earnings", "credited to Operating Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.appropriation, "Operating Fund", "continuously appropriated for authorized purposes", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "DAS", "keep records showing self-supporting activity status", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.power, "DAS", "advance service costs from Operating Fund", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "DAS", "reimburse advanced costs from agency charges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.power, "DAS", "estimate biennial expenses and invoice agencies", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "state agency", "pay Operating Fund invoice as administrative expense", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "DAS", "reflect estimated expense differences in next estimate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 4⟩, [⟨.duty, "DAS", "deposit property depreciation reserves to Capital Projects", [], ["subsection (4)"], "", "", "", [], ""⟩,
        ⟨.appropriation, "depreciation reserves", "continuously appropriated for ORS 276.005 (1) purposes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s283_080 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.power, "DAS", "draw warrant to restore revolving fund", [], [], "", "maximum authorized level $10,000", "", [], ""⟩,
        ⟨.duty, "DAS", "credit warrant to special revolving fund", [], [], "", "", "", [], ""⟩,
        ⟨.purpose, "special revolving fund", "used to make immediate payments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "special revolving fund", "file monthly verified voucher covering disbursements", [], [], "at least once each month", "", "", [], ""⟩,
        ⟨.duty, "special revolving fund", "accompany voucher with itemized disbursements statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.procedure, "special revolving fund", "draw warrant to replenish revolving fund", ["upon receipt of voucher"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 3⟩, [⟨.power, "special revolving fund", "establish petty cash funds from revolving fund", [], [], "", "not to exceed $250", "", [], ""⟩,
        ⟨.procedure, "special revolving fund", "request periodic reimbursement of petty cash disbursements", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "special revolving fund", "redeem warrant and replenish petty cash fund", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s283_085 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], true⟩,
    ⟨⟨x4, "1", some 0⟩, [⟨.definition, "available funds", "appropriated funds, unexpended proceeds, reserves in trust", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.definition, "credit enhancement agreement", "agreement providing additional credit or security", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [], true⟩,
    ⟨⟨x4, "3/a", some 3⟩, [⟨.definition, "financing agreement", "agreement financing state-owned property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/b", some 4⟩, [⟨.definition, "financing agreement", "agreement financing infrastructure supporting state facility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/c", some 5⟩, [⟨.definition, "financing agreement", "agreement financing local infrastructure facilitating state facility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/d", some 6⟩, [⟨.definition, "financing agreement", "agreement financing state pension liabilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/e", some 7⟩, [], true⟩,
    ⟨⟨x4, "3/e/A", some 8⟩, [⟨.definition, "financing agreement", "agreement financing release of Elliott State Forest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/e/B", some 9⟩, [⟨.definition, "financing agreement", "agreement financing Common School Fund preservation compensation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/f", some 10⟩, [⟨.definition, "financing agreement", "agreement financing Elliott State Research Forest capital", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/g", some 11⟩, [⟨.definition, "financing agreement", "agreement refinancing previous financing agreements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 12⟩, [], true⟩,
    ⟨⟨x4, "4/a", some 13⟩, [⟨.definition, "financing costs", "amounts due under financing agreements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4/b", some 14⟩, [⟨.definition, "financing costs", "costs incurred exercising ORS 283.085-283.092 powers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4/c", some 15⟩, [⟨.definition, "financing costs", "amounts due investing financing agreement proceeds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 16⟩, [⟨.definition, "personal property", "tangible personal property, software and fixtures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6", some 17⟩, [⟨.definition, "property rights", "chapter 79A secured party or lease rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "7", some 18⟩, [⟨.definition, "software", "software, training and maintenance contracts", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s283_087 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.power, "Director of DAS", "enter into financing agreements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [], true⟩,
    ⟨⟨x5, "2/a", some 2⟩, [⟨.prohibition, "director and state agencies", "pay financing agreement from other funds", [], [], "", "", "", [], ""⟩,
        ⟨.right, "lender", "exercise property rights on purchased property", ["insufficient available funds"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/b", some 3⟩, [⟨.prohibition, "director and state agencies", "grant property rights in property", [], ["acquired, improved, refinanced, or under improvements"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/c", some 4⟩, [⟨.effect, "financing agreement over $100,000", "subject to ORS chapter 286A requirements", [], [], "", "over $100,000", "", [], ""⟩,
        ⟨.power, "Director of DAS", "exercise related agency powers under 286A.001", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 5⟩, [⟨.duty, "state agency", "record expenditures using administrative budget limitations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 6⟩, [⟨.effect, "principal amount over $100,000", "aggregates non-refinancing agreements for same project", [], [], "", "over $100,000", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 7⟩, [⟨.power, "Director of DAS", "enter into financing agreements for Judicial", ["requested and approved by judicial officer"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s283_089 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [⟨.power, "Director of DAS", "enter into agreements with trustees", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "trustee", "invest held amounts at Treasurer direction", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Director of DAS", "credit investment interest to trustee accounts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [⟨.power, "Director of DAS", "enter into credit enhancement agreements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/c", some 3⟩, [⟨.power, "Director of DAS", "use gross proceeds for authorized purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/d", some 4⟩, [⟨.power, "Director of DAS", "finance property for multiple state agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/e", some 5⟩, [⟨.power, "Director of DAS", "grant leases of real property", [], [], "", "", "subject to ORS 283.087 (2)(b)", [], ""⟩,
        ⟨.power, "trustee or lender", "evict state or sublease upon default", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/f", some 6⟩, [⟨.power, "Director of DAS", "grant security interests in personal property", [], [], "", "", "subject to ORS 283.087 (2)(b)", [], ""⟩,
        ⟨.effect, "security interest", "has priority over other liens", [], [], "", "", "", [], ""⟩,
        ⟨.right, "secured party", "rights under ORS chapter 79A", ["upon default"], [], "", "", "", [], ""⟩,
        ⟨.duty, "state", "file financing statement within 10 days", [], [], "within 10 days of attachment", "", "", [], ""⟩,
        ⟨.effect, "failure to file statement", "does not affect perfection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/g", some 7⟩, [⟨.power, "Director of DAS", "pledge amounts deposited with trustee", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "pledge", "valid, binding, and superior immediately", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/h", some 8⟩, [⟨.power, "Director of DAS", "bill benefiting agencies for financing costs", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "billed state agency", "pay amounts from legally available funds", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director of DAS", "allocate pension financing costs by payroll", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/i", some 9⟩, [⟨.power, "Director of DAS", "purchase casualty insurance and assign proceeds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 10⟩, [⟨.definition, "state agency", "meaning given in ORS 286A.730", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s283_091 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.duty, "DAS", "include financing payment amounts in budget", [], [], "each fiscal period", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s283_092 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.effect, "lease or financing agreement", "does not cause taxation or affect exemption", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s283_095 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], true⟩,
    ⟨⟨x9, "1/a", some 1⟩, [⟨.definition, "financing agreement", "meaning given in ORS 283.085", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [⟨.definition, "state agency", "meaning given in ORS 283.089", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 3⟩, [⟨.power, "state agency", "enter into financing agreement $100,000 or less", ["authorized by other law"], [], "", "$100,000 or less", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 4⟩, [⟨.prohibition, "state agency", "enter into financing agreement over $100,000", [], [], "", "over $100,000", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s283_100 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "DAS", "provide general government administrative functions", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State CIO", "provide IT and telecommunications functions", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "DAS or State CIO", "allocate service costs to state agencies", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "state agencies", "pay allocated costs", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State CIO", "deposit service moneys into operating fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [], true⟩,
    ⟨⟨x10, "2/a", some 2⟩, [⟨.exemption, "state agency", "need not transfer IT equipment or resources", [], ["otherwise provided by law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/b", some 3⟩, [⟨.exemption, "state agency", "need not subject employees to CIO supervision", [], ["otherwise provided by law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/c", some 4⟩, [⟨.exemption, "state agency", "need not consolidate IT equipment or resources", [], ["otherwise provided by law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/d", some 5⟩, [⟨.exemption, "state agency", "not prevented from providing agency IT functions", [], ["otherwise provided by law"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s283_110 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "any state agency", "furnish requisitioned services, facilities and materials", [], [], "", "", "subject to DAS rules", [], ""⟩,
        ⟨.duty, "served agency", "pay expenses to furnishing agency", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "agencies", "cooperate in using services, quarters, equipment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.permission, "furnishing agency", "pay moneys received into State Treasury", [], ["ORS 283.076 (3)"], "", "", "", [], ""⟩,
        ⟨.duty, "furnishing agency", "pay moneys into State Treasury if required", [], ["ORS 283.076 (3)", "i:required by DAS"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.power, "officers and Legislative Assembly", "elect to furnish services to each other", [], ["prohibited by law"], "", "", "", [], ""⟩,
        ⟨.power, "courts, officers, Legislative Assembly", "elect to requisition services", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s283_120 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.power, "state agency", "establish internal service unit", [], [], "", "", "subject to DAS or CIO rules", [], ""⟩,
        ⟨.duty, "state agency", "charge unit expenses to units served", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "charged amounts", "credited to miscellaneous receipts account", [], ["ORS 283.076 (3)"], "", "", "", [], ""⟩,
        ⟨.appropriation, "state agency", "account moneys continuously appropriated for expenditure", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s283_130 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.definition, "state agency or agency", "includes Legislative Assembly or committees at option", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s283_140 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "State CIO", "exercise control over agency telecommunications services", [], [], "", "", "", [], ""⟩,
        ⟨.power, "DAS", "operate central mail, shuttle or messenger services", ["doing so is economical"], [], "", "", "", [], ""⟩,
        ⟨.power, "State CIO", "charge telecommunications operating costs to served agencies", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "DAS", "charge mail, shuttle and messenger costs", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "state agencies", "pay costs to CIO or department", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State CIO", "deposit service moneys into operating fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [], true⟩,
    ⟨⟨x14, "2/a", some 2⟩, [⟨.power, "DAS", "approve or disapprove mail equipment acquisitions", ["operating central mail service"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/b", some 3⟩, [⟨.duty, "DAS", "report biennially on mail savings opportunities", [], [], "biennially; i:operating central mail service", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/c", some 4⟩, [⟨.power, "DAS", "adopt rules for shuttle bus use", ["operating central mail service"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 5⟩, [⟨.definition, "telecommunications", "media communicating voice, data, text, images, video", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s283_143 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.power, "State CIO", "impose telecommunications surcharge on agencies", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State CIO", "deposit surcharge moneys into operating fund", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State CIO", "expend fund moneys for telecommunications activities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.prohibition, "State CIO", "impose surcharge on OHSU", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State CIO", "agree with OHSU on payment in lieu", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s283_170 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.power, "DAS", "sell excess steam heat to exempt museum", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "DAS", "use sale proceeds for system costs", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s283_305 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [], true⟩,
    ⟨⟨x17, "1", some 0⟩, [⟨.definition, "alternative fuel", "natural gas, LPG, methanol, ethanol, electricity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [], true⟩,
    ⟨⟨x17, "2/a", some 2⟩, [⟨.definition, "authorized driver", "salaried state employee or agent with license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/b", some 3⟩, [⟨.definition, "authorized driver", "volunteer appointed in writing to drive", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/c", some 4⟩, [⟨.definition, "authorized driver", "agency client driving under rehabilitation program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/d", some 5⟩, [⟨.definition, "authorized driver", "government personnel permitted by intergovernmental agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/e", some 6⟩, [⟨.definition, "authorized driver", "authorized adult in custody under supervision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 7⟩, [⟨.definition, "motor vehicles", "state-controlled motor vehicles and operating supplies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 8⟩, [⟨.definition, "official state business", "agency activity advancing lawful policies under rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5", some 9⟩, [⟨.definition, "standard passenger vehicle", "sedan or station wagon without special equipment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6", some 10⟩, [⟨.definition, "state agency or agency", "includes Legislative Assembly or committees at option", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s283_310 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [⟨.duty, "DAS", "control motor vehicles used for state business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [⟨.duty, "DAS", "control motor vehicles used under intergovernmental agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 3⟩, [⟨.duty, "state agency", "state in writing that vehicle use advances policies", [], [], "in advance of use", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s283_312 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.duty, "state agency or institution", "provide state-owned standard passenger vehicle", ["average monthly miles exceed mileage limit"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [], true⟩,
    ⟨⟨x19, "2/a", some 2⟩, [⟨.duty, "authorized driver", "use own or private motor vehicle", ["state vehicle unavailable", "reimbursement per rule"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/b", some 3⟩, [⟨.duty, "state agency or institution", "rent standard passenger vehicle for driver", ["suitable private vehicle unavailable"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 4⟩, [⟨.prohibition, "state agency or institution", "own or be assigned under-limit vehicle", [], ["subsections (4) and (5)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 5⟩, [⟨.exemption, "standard passenger vehicle", "subsection (3) ownership limit does not apply", ["furnished with non-standard equipment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "5", some 6⟩, [⟨.exemption, "standard passenger vehicle", "subsection (3) ownership limit does not apply", ["director finds state vehicle use necessary"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6", some 7⟩, [⟨.duty, "state agency or institution", "sell and not replace noncompliant vehicle", ["not in compliance with subsection (3)"], [], "", "", "", [], ""⟩,
        ⟨.permission, "state agency or institution", "reassign owned or assigned vehicles", ["necessary to meet subsection (3)"], [], "", "", "", [], ""⟩,
        ⟨.duty, "state agency or institution", "retain sale proceeds until plan approved", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s283_313 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.power, "Department of Administrative Services", "adopt rule formula for mileage limit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.power, "Department of Administrative Services", "adopt rule replacement mileage standard", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [], true⟩,
    ⟨⟨x20, "3/a", some 3⟩, [⟨.duty, "Director of DAS", "approve each exception under ORS 283.312(5)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/b", some 4⟩, [⟨.power, "Director of DAS", "appoint advisory committee on exception requests", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/c", some 5⟩, [⟨.procedure, "state agency or institution", "apply in writing for exception", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/c/A", some 6⟩, [⟨.procedure, "state agency or institution", "include statement showing state vehicle necessary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/c/B", some 7⟩, [⟨.procedure, "state agency or institution", "include statement why alternatives unsatisfactory", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s283_314 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.duty, "state agency or institution", "replace standard passenger vehicle", ["miles exceed replacement mileage standard"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s283_315 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.duty, "Department of Administrative Services", "establish common use motor pool", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "Department of Administrative Services", "establish necessary subsidiary motor pools", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.duty, "Department of Administrative Services", "establish cost-effective motor pool policies", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Administrative Services", "establish evaluation programs with public agencies", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Administrative Services", "consider consolidated storage and ridesharing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [⟨.power, "Department of Administrative Services", "amend intergovernmental agreement per subsection (2)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 3⟩, [⟨.duty, "Department of Administrative Services", "submit biennial action report to committees", [], [], "at least once each biennium", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5", some 4⟩, [⟨.exemption, "emergency services motor vehicle", "section does not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s283_320 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.duty, "Department of Administrative Services", "ascertain needs and authorize vehicle transfers", [], [], "", "", "found not required by agencies", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.duty, "Department of Administrative Services", "reimburse agency depreciated vehicle value", [], [], "within 10 years of acquisition; i:transferred vehicle bought with dedicated/trust fund", "", "", [], ""⟩,
        ⟨.power, "Department of Administrative Services", "credit operating fund and offset charges", ["transferred vehicle bought with dedicated/trust fund"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s283_325 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.power, "Department of Administrative Services", "acquire motor vehicles by purchase/transfer", [], ["ORS 283.327"], "", "", "", [], ""⟩,
        ⟨.effect, "acquired motor vehicles", "become motor pool for official use", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "light-duty vehicle", "vehicle with GVWR 8500 pounds/less", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/a", some 1⟩, [⟨.duty, "state agency", "purchase or lease only zero-emission vehicle", [], ["paragraph (b)"], "on and after January 1, 2025", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/b", some 2⟩, [], true⟩,
    ⟨⟨x24, "2/b/A", some 3⟩, [⟨.permission, "state agency", "purchase or lease alternative fuel vehicle", ["zero-emission vehicle not feasible"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/b/B", some 4⟩, [⟨.permission, "state agency", "purchase or lease low-emission vehicle", ["zero-emission and alternative fuel not feasible"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 5⟩, [⟨.duty, "state agency", "own or lease zero-emission vehicles", [], [], "", "", "to maximum extent feasible", [], ""⟩], true⟩,
    ⟨⟨x24, "4", some 6⟩, [⟨.duty, "state agency", "comply with federal alternative fuel safety", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s283_330 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.duty, "Department of Administrative Services", "direct acquisition, maintenance, storage, repair, replacement", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Administrative Services", "utilize all available state facilities", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s283_335 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.power, "Department of Administrative Services", "arrange interagency facility utilization agreements", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "interagency facility agreements without department", "subject to department approval", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Administrative Services", "acquire and maintain storage facilities", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s283_337 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.duty, "agency owning motor vehicles", "submit annual report to DEQ/ODOE", [], [], "prior to December 31 annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/a", some 1⟩, [⟨.procedure, "agency owning motor vehicles", "report alternative fuel vehicles acquired", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/b", some 2⟩, [⟨.procedure, "agency owning motor vehicles", "report vehicles converted to alternative fuel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/c", some 3⟩, [⟨.procedure, "agency owning motor vehicles", "report alternative fuel amount used", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/d", some 4⟩, [⟨.procedure, "agency owning motor vehicles", "report zero-emission vehicles acquired", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/e", some 5⟩, [⟨.procedure, "agency owning motor vehicles", "report electricity used in zero-emission vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/f", some 6⟩, [⟨.procedure, "agency owning motor vehicles", "report other required information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 7⟩, [⟨.duty, "agency buying non-ZEV vehicle", "explain reason and demonstrate nonfeasibility", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "agency buying non-ZEV vehicle", "consider incremental cost when assessing feasibility", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s283_340 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.purpose, "State of Oregon", "adopt rules narrowly interpreting definitions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.power, "Department of Administrative Services", "adopt rules for vehicle operation, maintenance | duty:require records of use and costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 2⟩, [⟨.power, "Department of Administrative Services", "adopt rule prohibiting drivers under 18", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "4", some 3⟩, [⟨.power, "Department of Administrative Services", "adopt rules requiring uniform preventive maintenance", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s283_343 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.duty, "Department of Administrative Services", "examine compliance with ORS 283.340 rules", [], [], "at least biennially", "", "", [], ""⟩,
        ⟨.duty, "Department of Administrative Services", "submit biennial management report to committee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1", some 0⟩, [⟨.procedure, "Department of Administrative Services", "include compliance examination summaries in report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.procedure, "Department of Administrative Services", "list vehicle numbers by model/agency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 2⟩, [⟨.procedure, "Department of Administrative Services", "list mileage utilization by agency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 3⟩, [⟨.procedure, "Department of Administrative Services", "list operating cost per mile", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "5", some 4⟩, [⟨.procedure, "Department of Administrative Services", "include recommendations on utilization and fleets", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s283_345 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.power, "Department of Administrative Services", "adopt rules for private vehicle use", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s283_350 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.appropriation, "Legislative Assembly", "DAS Operating Fund continuously appropriated", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Administrative Services", "limit purchases to economical models", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Administrative Services", "render monthly statement to furnished agencies", [], [], "end of each month", "", "", [], ""⟩,
        ⟨.effect, "used vehicle sale proceeds", "credited to DAS Operating Fund", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Administrative Services", "include administrative costs in agency charges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.establishment, "Legislative Assembly", "petty cash fund of $100", [], [], "", "$100", "", [], ""⟩,
        ⟨.power, "Director of DAS", "authorize designated persons to make disbursements", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Administrative Services", "issue warrants on State Treasurer", ["verified vouchers filed"], [], "", "", "", [], ""⟩,
        ⟨.effect, "warrant payments", "credited to petty cash fund", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s283_390 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.duty, "state department or institution", "mark vehicle with name and State", [], [], "", "", "automobiles or trucks owned or operated", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [⟨.exemption, "vehicle", "need not be marked", ["marking unduly hinders", "DAS approves"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x32, "2/b", some 3⟩, [], false⟩,
    ⟨⟨x32, "3", some 4⟩, [⟨.duty, "Department of Administrative Services", "obtain unmarked vehicles upon law enforcement request", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s283_395 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [⟨.prohibition, "any person", "drive state vehicle for non-official business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [⟨.power, "Department of Administrative Services", "adopt rules distinguishing private/public purposes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s283_398 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.definition, "zero-emission vehicle", "battery, plug-in hybrid or hydrogen vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [], true⟩,
    ⟨⟨x34, "2/a", some 2⟩, [⟨.purpose, "Legislative Assembly", "finding: emissions contribute to air pollution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/b", some 3⟩, [⟨.purpose, "Legislative Assembly", "finding: transportation sector emissions data", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/c", some 4⟩, [⟨.purpose, "Legislative Assembly", "finding: vehicle emissions difficult to reduce", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/d", some 5⟩, [⟨.purpose, "Legislative Assembly", "finding: vehicle changes needed for goals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/e", some 6⟩, [⟨.purpose, "Legislative Assembly", "finding: transportation electrification is necessary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/f", some 7⟩, [⟨.purpose, "Legislative Assembly", "finding: existing incentives insufficient", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/g", some 8⟩, [⟨.purpose, "Legislative Assembly", "finding: ZEVs reduce household energy costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/h", some 9⟩, [⟨.purpose, "Legislative Assembly", "finding: robust ZEV market essential", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/i", some 10⟩, [⟨.purpose, "Legislative Assembly", "finding: additional support needed for barriers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 11⟩, [], true⟩,
    ⟨⟨x34, "3/a", some 12⟩, [⟨.purpose, "Legislative Assembly", "goal: market transformation by 2035", [], [], "no later than 2035", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3/b", some 13⟩, [⟨.purpose, "Legislative Assembly", "goal: provide programs to accelerate ZEVs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3/c", some 14⟩, [⟨.purpose, "Legislative Assembly", "goal: evaluate ZEV adoption rate regularly", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "4", some 15⟩, [], true⟩,
    ⟨⟨x34, "4/a", some 16⟩, [⟨.duty, "executive department entities", "purchase or lease ZEVs when acquiring", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "4/b", some 17⟩, [⟨.power, "executive department entities", "adopt policies and rules promoting goals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "4/c", some 18⟩, [⟨.duty, "executive department entities", "consider and adopt ORS 283.401 recommendations", ["feasible"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s283_401 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.duty, "State Department of Energy", "submit zero-emission vehicle report", [], [], "by September 15 odd years", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/a", some 1⟩, [⟨.duty, "State Department of Energy", "review market and adoption barriers in report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/b", some 2⟩, [⟨.duty, "State Department of Energy", "assess progress toward ORS 283.398 goals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/c", some 3⟩, [⟨.duty, "State Department of Energy", "predict date of meeting ORS 283.398 goals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 4⟩, [⟨.power, "State Department of Energy", "contract with third parties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 5⟩, [⟨.duty, "State Department of Energy", "assess progress under subsection (1)(b)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3/a", some 6⟩, [⟨.duty, "State Department of Energy", "evaluate motor vehicle emissions reduction progress", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3/b", some 7⟩, [⟨.duty, "State Department of Energy", "evaluate sales, ownership, and forecast targets", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3/b/A", some 8⟩, [], true⟩,
    ⟨⟨x35, "3/b/B", some 9⟩, [], true⟩,
    ⟨⟨x35, "3/b/C", some 10⟩, [], true⟩,
    ⟨⟨x35, "3/b/D", some 11⟩, [], true⟩,
    ⟨⟨x35, "3/c", some 12⟩, [⟨.duty, "State Department of Energy", "evaluate sales and ownership by demographics", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3/d", some 13⟩, [⟨.duty, "State Department of Energy", "evaluate charging infrastructure availability and reliability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3/e", some 14⟩, [⟨.duty, "State Department of Energy", "evaluate purchase cost difference vs ICE vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3/f", some 15⟩, [⟨.duty, "State Department of Energy", "evaluate available vehicles across market segments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3/g", some 16⟩, [⟨.duty, "State Department of Energy", "evaluate public awareness of vehicle options", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3/h", some 17⟩, [⟨.duty, "State Department of Energy", "evaluate carbon intensity of transportation fuel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3/i", some 18⟩, [⟨.duty, "State Department of Energy", "evaluate progress toward transportation electrification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3/j", some 19⟩, [⟨.duty, "State Department of Energy", "evaluate grid impact minimization opportunities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3/k", some 20⟩, [⟨.duty, "State Department of Energy", "evaluate State Highway Fund revenue impacts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "4", some 21⟩, [⟨.duty, "State Department of Energy", "make recommendations including legislation", ["not on course for goals"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "4/a", some 22⟩, [⟨.prohibition, "recommended legislation", "mandate required levels of vehicle sales", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "4/b", some 23⟩, [⟨.duty, "recommended legislation", "promote ZEV market, address barriers, further goals", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23]⟩

noncomputable def c_s283_410 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [], true⟩,
    ⟨⟨x36, "1/a", some 1⟩, [⟨.definition, "Electric vehicle charging system", "device solely delivering current to electric vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/b", some 2⟩, [⟨.definition, "Equivalent training program", "approved registered electrician training program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/c", some 3⟩, [⟨.definition, "State agency", "any state office, department, board or commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2/a", some 5⟩, [], true⟩,
    ⟨⟨x36, "2/a/A", some 6⟩, [⟨.duty, "state agency", "require contractor holds required electrical licenses", [], [], "", "", "funding customer-side charging system", [], ""⟩], true⟩,
    ⟨⟨x36, "2/a/B", some 7⟩, [⟨.duty, "state agency", "require contractor holds EVITP or equivalent certification", [], [], "", "", "funding customer-side charging system", [], ""⟩], true⟩,
    ⟨⟨x36, "2/a/C", some 8⟩, [⟨.duty, "state agency", "require certified electrician supervises or participates", [], [], "", "", "funding customer-side charging system", [], ""⟩], true⟩,
    ⟨⟨x36, "2/b", some 9⟩, [⟨.duty, "state agency", "require 25 percent certified electricians present", ["system supplies 25 or more kilowatts"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3", some 10⟩, [⟨.exemption, "residential charging system installation", "requirements under this section", [], [], "", "", "single-family, townhouse, or <=4 units", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s283_415 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [], true⟩,
    ⟨⟨x37, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "findings regarding human carcinogen hazards of asbestos", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 1⟩, [⟨.purpose, "Legislative Assembly", "findings regarding asbestos risks in state institutions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3", some 2⟩, [], true⟩,
    ⟨⟨x37, "3/a", some 3⟩, [⟨.purpose, "Legislative Assembly", "policy that Master Plan be developed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3/b", some 4⟩, [⟨.purpose, "Legislative Assembly", "policy that immediate hazards be acted on", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3/c", some 5⟩, [⟨.purpose, "Legislative Assembly", "policy that plan include training standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3/d", some 6⟩, [⟨.purpose, "Legislative Assembly", "policy that DAS manage plan centrally", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3/e", some 7⟩, [⟨.purpose, "Legislative Assembly", "policy that agencies cooperate in plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3/f", some 8⟩, [⟨.purpose, "Legislative Assembly", "policy of long-term asbestos hazard commitment", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s283_417 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "", none⟩, [⟨.definition, "agency", "state entity owning, leasing, operating potential facilities", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "asbestos abatement", "measures controlling asbestos fiber release", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "department", "Oregon Department of Administrative Services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "1", some 0⟩, [], true⟩,
    ⟨⟨x38, "2", some 1⟩, [], true⟩,
    ⟨⟨x38, "3", some 2⟩, [], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s283_419 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "", none⟩, [⟨.duty, "Oregon Department of Administrative Services", "develop and administer asbestos abatement standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "1", some 0⟩, [⟨.duty, "Oregon Department of Administrative Services", "develop statewide facility asbestos survey", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [⟨.duty, "Oregon Department of Administrative Services", "establish facility priorities for abatement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "3", some 2⟩, [⟨.duty, "Oregon Department of Administrative Services", "develop specifications and standards for abatement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "4", some 3⟩, [⟨.duty, "Oregon Department of Administrative Services", "develop checklist for agency asbestos abatement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "5", some 4⟩, [⟨.duty, "Oregon Department of Administrative Services", "develop standard bid specifications and contracts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "6", some 5⟩, [⟨.duty, "Oregon Department of Administrative Services", "develop emergency response plan for extreme risk", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "7", some 6⟩, [⟨.duty, "Oregon Department of Administrative Services", "develop worker protection and training plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "8", some 7⟩, [⟨.duty, "Oregon Department of Administrative Services", "develop other standards, plans and procedures", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s283_421 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "", none⟩, [⟨.duty, "each agency", "take necessary steps for asbestos abatement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1", some 0⟩, [⟨.duty, "each agency", "make inspections and provide requested information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2", some 1⟩, [⟨.duty, "each agency", "schedule structures consistent with department priorities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3", some 2⟩, [⟨.duty, "each agency", "contract for or perform necessary abatement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "4", some 3⟩, [⟨.duty, "each agency", "train employees to recognize and work safely", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s283_423 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "", none⟩, [⟨.effect, "approved department asbestos expenses", "paid by assessment against affected agencies", [], ["Legislative Assembly or Emergency Board provides"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s283_425 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "", none⟩, [⟨.duty, "Department of Justice", "charge litigation costs to DAS", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s283_990 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "", none⟩, [⟨.penalty, "violator of ORS 283.395", "Class D violation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s283_010, c_s283_020, c_s283_076, c_s283_080, c_s283_085, c_s283_087, c_s283_089, c_s283_091, c_s283_092, c_s283_095, c_s283_100, c_s283_110, c_s283_120, c_s283_130, c_s283_140, c_s283_143, c_s283_170, c_s283_305, c_s283_310, c_s283_312, c_s283_313, c_s283_314, c_s283_315, c_s283_320, c_s283_325, c_s283_330, c_s283_335, c_s283_337, c_s283_340, c_s283_343, c_s283_345, c_s283_350, c_s283_390, c_s283_395, c_s283_398, c_s283_401, c_s283_410, c_s283_415, c_s283_417, c_s283_419, c_s283_421, c_s283_423, c_s283_425, c_s283_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s283_010, c_s283_020, c_s283_076, c_s283_080, c_s283_085, c_s283_087, c_s283_089, c_s283_091, c_s283_092, c_s283_095, c_s283_100, c_s283_110, c_s283_120, c_s283_130, c_s283_140, c_s283_143, c_s283_170, c_s283_305, c_s283_310, c_s283_312, c_s283_313, c_s283_314, c_s283_315, c_s283_320, c_s283_325, c_s283_330, c_s283_335, c_s283_337, c_s283_340, c_s283_343, c_s283_345, c_s283_350, c_s283_390, c_s283_395, c_s283_398, c_s283_401, c_s283_410, c_s283_415, c_s283_417, c_s283_419, c_s283_421, c_s283_423, c_s283_425, c_s283_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T283.N0
