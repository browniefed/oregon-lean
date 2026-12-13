import UsLaw.Kernel.Norm
import States.OR.Code.T71.S0

namespace States.OR.Rules.Code.T71.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T71.«s71.1010»
noncomputable abbrev x1 : Sec := States.OR.Code.T71.«s71.1020»
noncomputable abbrev x2 : Sec := States.OR.Code.T71.«s71.1030»
noncomputable abbrev x3 : Sec := States.OR.Code.T71.«s71.1040»
noncomputable abbrev x4 : Sec := States.OR.Code.T71.«s71.1050»
noncomputable abbrev x5 : Sec := States.OR.Code.T71.«s71.1060»
noncomputable abbrev x6 : Sec := States.OR.Code.T71.«s71.1070»
noncomputable abbrev x7 : Sec := States.OR.Code.T71.«s71.1080»
noncomputable abbrev x8 : Sec := States.OR.Code.T71.«s71.2010»
noncomputable abbrev x9 : Sec := States.OR.Code.T71.«s71.2020»
noncomputable abbrev x10 : Sec := States.OR.Code.T71.«s71.2030»
noncomputable abbrev x11 : Sec := States.OR.Code.T71.«s71.2040»
noncomputable abbrev x12 : Sec := States.OR.Code.T71.«s71.2050»
noncomputable abbrev x13 : Sec := States.OR.Code.T71.«s71.2060»
noncomputable abbrev x14 : Sec := States.OR.Code.T71.«s71.3010»
noncomputable abbrev x15 : Sec := States.OR.Code.T71.«s71.3020»
noncomputable abbrev x16 : Sec := States.OR.Code.T71.«s71.3030»
noncomputable abbrev x17 : Sec := States.OR.Code.T71.«s71.3040»
noncomputable abbrev x18 : Sec := States.OR.Code.T71.«s71.3050»
noncomputable abbrev x19 : Sec := States.OR.Code.T71.«s71.3060»
noncomputable abbrev x20 : Sec := States.OR.Code.T71.«s71.3070»
noncomputable abbrev x21 : Sec := States.OR.Code.T71.«s71.3080»
noncomputable abbrev x22 : Sec := States.OR.Code.T71.«s71.3090»
noncomputable abbrev x23 : Sec := States.OR.Code.T71.«s71.3100»

noncomputable def c_s71_1010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Uniform Commercial Code", "title for enumerated chapters and sections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Uniform Commercial Code–General Provisions", "title for this chapter", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s71_1020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.effect, "this chapter", "applies to transactions governed by enumerated chapters", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s71_1030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.procedure, "court", "liberally construe UCC to promote statutory purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.purpose, "Uniform Commercial Code", "simplify, clarify and modernize commercial law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.purpose, "Uniform Commercial Code", "permit expansion of commercial practices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c", some 3⟩, [⟨.purpose, "Uniform Commercial Code", "make law uniform among jurisdictions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 4⟩, [⟨.effect, "principles of law and equity", "supplement Uniform Commercial Code provisions", [], ["displaced by particular UCC provisions"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s71_1040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.effect, "Uniform Commercial Code", "not impliedly repealed by subsequent legislation", [], ["construction cannot reasonably be avoided"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s71_1050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.effect, "Uniform Commercial Code provisions", "severable upon partial invalidity", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s71_1060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], true⟩,
    ⟨⟨x5, "1", some 0⟩, [⟨.effect, "singular and plural words", "include each other", [], ["statutory context otherwise requires"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.effect, "words of any gender", "refer to any other gender", [], ["statutory context otherwise requires"], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s71_1070 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.effect, "unit and section captions", "not part of Oregon statutory law", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s71_1080 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.effect, "this chapter", "supersedes federal E-SIGN Act", [], ["section 7001(c)", "notices under section 7003(b)"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s71_2010 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.effect, "defined words and phrases", "have stated meanings throughout UCC", [], ["context otherwise requires"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [], true⟩,
    ⟨⟨x8, "2/a", some 2⟩, [⟨.definition, "Action", "recoupment, counterclaim, setoff, suit, determination proceeding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b", some 3⟩, [⟨.definition, "Aggrieved party", "party entitled to pursue a remedy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/c", some 4⟩, [⟨.definition, "Agreement", "bargain of parties in fact", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/d", some 5⟩, [⟨.definition, "Bank", "person engaged in business of banking", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/e", some 6⟩, [⟨.definition, "Bearer", "person controlling or possessing specified negotiable document", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/f", some 7⟩, [⟨.definition, "Bill of lading", "document of title evidencing receipt for shipment", [], ["warehouse receipt"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/g", some 8⟩, [⟨.definition, "Branch", "includes separately incorporated foreign bank branch", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/h", some 9⟩, [⟨.definition, "Burden of establishing", "burden of persuading fact is more probable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/i", some 10⟩, [⟨.definition, "Buyer in ordinary course of business", "good-faith buyer without knowledge of violation", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "Buyer in ordinary course of business", "buy for cash, exchange, or credit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/j", some 11⟩, [⟨.definition, "Conspicuous", "term reasonable person ought to have noticed", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "decide whether term is conspicuous", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/k", some 12⟩, [⟨.definition, "Consumer", "individual entering transaction primarily for personal purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/L", some 13⟩, [⟨.definition, "Contract", "total legal obligation resulting from parties' agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/m", some 14⟩, [⟨.definition, "Creditor", "includes general, secured, lien, representative creditors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/n", some 15⟩, [⟨.definition, "Defendant", "includes defendant in counterclaim or third-party claim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/o", some 16⟩, [⟨.definition, "Delivery", "voluntary transfer of control or possession", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/p/A", some 18⟩, [], true⟩,
    ⟨⟨x8, "2/p/A/i", some 19⟩, [⟨.definition, "Document of title", "record evidencing entitlement to receive goods", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/p/A/ii", some 20⟩, [⟨.definition, "Document of title", "record issued by bailee covering goods", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/p/B", some 21⟩, [⟨.definition, "Document of title", "includes bill of lading, transport document, receipts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/p/C", some 22⟩, [⟨.definition, "Electronic document of title", "document of title stored in electronic medium", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/p/D", some 23⟩, [⟨.definition, "Tangible document of title", "document of title inscribed on tangible medium", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/q", some 24⟩, [⟨.definition, "Electronic", "relating to electrical, digital, magnetic, optical technology", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/r", some 25⟩, [⟨.definition, "Fault", "default, breach or wrongful act or omission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/s", some 26⟩, [], true⟩,
    ⟨⟨x8, "2/s/A", some 27⟩, [⟨.definition, "Fungible goods", "goods whereof any unit is equivalent unit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/s/B", some 28⟩, [⟨.definition, "Fungible goods", "goods treated as equivalent by agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/t", some 29⟩, [⟨.definition, "Genuine", "free of forgery or counterfeiting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/u", some 30⟩, [⟨.definition, "Good faith", "honesty in fact and observance of standards", [], ["ORS chapter 75"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/v", some 31⟩, [], true⟩,
    ⟨⟨x8, "2/v/A", some 32⟩, [⟨.definition, "Holder", "person in possession of payable negotiable instrument", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/v/B", some 33⟩, [⟨.definition, "Holder", "person in possession of negotiable tangible document", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/v/C", some 34⟩, [⟨.definition, "Holder", "person in control of negotiable electronic document", [], ["ORS 77.1060 (7)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/w", some 35⟩, [⟨.definition, "Insolvency proceeding", "proceeding intended to liquidate or rehabilitate estate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/x", some 36⟩, [], true⟩,
    ⟨⟨x8, "2/x/A", some 37⟩, [⟨.definition, "Insolvent", "having ceased paying ordinary-course debts generally", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/x/B", some 38⟩, [⟨.definition, "Insolvent", "unable to pay debts as due", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/x/C", some 39⟩, [⟨.definition, "Insolvent", "insolvent within federal bankruptcy law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/y", some 40⟩, [⟨.definition, "Money", "medium of exchange authorized by government", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/z", some 41⟩, [⟨.definition, "Organization", "person other than an individual", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/aa", some 42⟩, [⟨.definition, "Party", "person engaged in transaction subject to UCC", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/bb", some 43⟩, [⟨.definition, "Person", "individual, entity or qualifying protected series", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/cc", some 44⟩, [⟨.definition, "Present value", "discounted future amount as of date certain", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/dd", some 45⟩, [⟨.definition, "Purchase", "voluntary transaction creating an interest in property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/ee", some 46⟩, [⟨.definition, "Purchaser", "person that takes by purchase", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/ff", some 47⟩, [⟨.definition, "Record", "information on tangible or retrievable electronic medium", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/gg", some 48⟩, [⟨.definition, "Remedy", "remedial right aggrieved party is entitled to", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/hh", some 49⟩, [⟨.definition, "Representative", "person empowered to act for another", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/ii", some 50⟩, [⟨.definition, "Right", "includes remedy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/jj/A", some 52⟩, [⟨.definition, "Security interest", "interest securing payment or performance of obligation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/jj/B", some 53⟩, [⟨.exemption, "buyer special property interest under ORS 72.4010", "not a security interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/jj/C", some 54⟩, [⟨.exemption, "seller or lessor retention right", "not a security interest", [], ["ORS 72.5050"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/jj/D", some 55⟩, [⟨.effect, "seller reservation of title", "limited to reservation of security interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/jj/E", some 56⟩, [⟨.procedure, "court", "determine lease security interest under ORS 71.2030", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/kk", some 57⟩, [], true⟩,
    ⟨⟨x8, "2/kk/A", some 58⟩, [⟨.definition, "Send", "deposit in mail or transmit with postage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/kk/B", some 59⟩, [⟨.definition, "Send", "cause record to be received timely", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/LL/A", some 61⟩, [], true⟩,
    ⟨⟨x8, "2/LL/A/i", some 62⟩, [⟨.definition, "Sign", "execute or adopt tangible symbol", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/LL/A/ii", some 63⟩, [⟨.definition, "Sign", "attach electronic symbol, sound or process", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/LL/B", some 64⟩, [⟨.definition, "Signed, signing and signature", "meanings corresponding to sign", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/mm", some 65⟩, [⟨.definition, "State", "state, territory, Puerto Rico, or DC", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/nn", some 66⟩, [⟨.definition, "Surety", "includes guarantor or other secondary obligor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/oo", some 67⟩, [⟨.definition, "Term", "portion of agreement relating to particular matter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/pp", some 68⟩, [⟨.definition, "Unauthorized signature", "signature made without actual or apparent authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/qq", some 69⟩, [⟨.definition, "Warehouse receipt", "document of title issued by storer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/rr", some 70⟩, [⟨.definition, "Writing", "intentional reduction to tangible form", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 52, some 53, some 54, some 55, some 56, some 57, some 58, some 59, some 61, some 62, some 63, some 64, some 65, some 66, some 67, some 68, some 69, some 70]⟩

noncomputable def c_s71_2020 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], true⟩,
    ⟨⟨x9, "1/a", some 1⟩, [⟨.effect, "person", "has notice of fact", ["person has actual knowledge"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [⟨.effect, "person", "has notice of fact", ["person received notice or notification"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/c", some 3⟩, [⟨.effect, "person", "has notice of fact", ["person has reason to know"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 4⟩, [⟨.definition, "Knowledge", "actual knowledge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 5⟩, [⟨.definition, "Discover or learn", "knowledge rather than reason to know", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 6⟩, [⟨.procedure, "person", "notifies another by taking reasonable steps", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5", some 7⟩, [], true⟩,
    ⟨⟨x9, "5/a", some 8⟩, [⟨.effect, "person", "receives notice when it comes to attention", [], ["subsection (6) of this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5/b", some 9⟩, [⟨.effect, "person", "receives notice when duly delivered", [], ["subsection (6) of this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "6", some 10⟩, [⟨.effect, "organization notice", "effective when brought to transaction handler's attention", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "organization", "exercises due diligence by maintaining reasonable routines", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s71_2030 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.procedure, "trier of fact", "determine lease or security interest by facts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [], true⟩,
    ⟨⟨x10, "2/a", some 2⟩, [⟨.effect, "lease transaction", "creates security interest", ["lessee bound", "term equals economic life"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/b", some 3⟩, [⟨.effect, "lease transaction", "creates security interest", ["lessee bound", "bound to renew or own"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/c", some 4⟩, [⟨.effect, "lease transaction", "creates security interest", ["lessee bound", "option for nominal consideration"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/d", some 5⟩, [⟨.effect, "lease transaction", "creates security interest", ["lessee bound", "purchase option nominal consideration"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 6⟩, [], true⟩,
    ⟨⟨x10, "3/a", some 7⟩, [⟨.exemption, "lease transaction", "not security interest merely for consideration amount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/b", some 8⟩, [⟨.exemption, "lease transaction", "not security interest merely for risk assumption", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/c", some 9⟩, [⟨.exemption, "lease transaction", "not security interest merely for paying expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/d", some 10⟩, [⟨.exemption, "lease transaction", "not security interest merely for renewal option", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/e", some 11⟩, [⟨.exemption, "lease transaction", "not security interest merely for fixed rent option", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/f", some 12⟩, [⟨.exemption, "lease transaction", "not security interest merely for fixed price option", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 13⟩, [⟨.definition, "nominal", "less than lessee's predictable performance cost", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4/a", some 14⟩, [⟨.exemption, "additional consideration", "not nominal", ["rent stated as fair market rent"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4/b", some 15⟩, [⟨.exemption, "additional consideration", "not nominal", ["price stated as fair market value"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5", some 16⟩, [⟨.duty, "trier of fact", "determine economic values at transaction time", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s71_2040 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [], true⟩,
    ⟨⟨x11, "1", some 0⟩, [⟨.effect, "person", "gives value for rights", ["acquires for binding credit commitment"], ["ORS 73, 74, 75, 80.1010-80.1070"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.effect, "person", "gives value for rights", ["acquires as security for preexisting claim"], ["ORS 73, 74, 75, 80.1010-80.1070"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.effect, "person", "gives value for rights", ["acquires by accepting delivery under contract"], ["ORS 73, 74, 75, 80.1010-80.1070"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 3⟩, [⟨.effect, "person", "gives value for rights", ["acquires for consideration supporting simple contract"], ["ORS 73, 74, 75, 80.1010-80.1070"], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s71_2050 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.effect, "reasonable time", "depends on nature, purpose and circumstances", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.effect, "action", "taken seasonably if within agreed or reasonable time", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s71_2060 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.duty, "trier of fact", "find presumed fact", [], ["evidence supports finding of nonexistence"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s71_3010 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.power, "parties", "agree on governing law", ["transaction bears reasonable relation to state"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.effect, "Uniform Commercial Code", "applies to transactions appropriately related to state", [], ["effective agreement", "subsection (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [], true⟩,
    ⟨⟨x14, "3/a", some 3⟩, [⟨.effect, "ORS 72.4020", "governs creditor rights against sold goods", [], ["permitted by ORS 72.4020"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/b", some 4⟩, [⟨.effect, "ORS chapter 72A", "governs lease applicability", [], ["permitted by chapter 72A"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/c", some 5⟩, [⟨.effect, "ORS 74.1020", "governs ORS chapter 74 applicability", [], ["permitted by ORS 74.1020"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/d", some 6⟩, [⟨.effect, "ORS 74A.5070", "governs ORS chapter 74A applicability", [], ["permitted by ORS 74A.5070"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/e", some 7⟩, [⟨.effect, "ORS 75.1160", "governs ORS chapter 75 applicability", [], ["permitted by ORS 75.1160"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/f", some 8⟩, [⟨.effect, "ORS 78.1100", "governs ORS chapter 78 applicability", [], ["permitted by ORS 78.1100"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/g", some 9⟩, [⟨.effect, "ORS 79A.3010 to 79A.3070", "govern perfection, priority of security interests", [], ["permitted by 79A.3010-79A.3070"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/h", some 10⟩, [⟨.effect, "ORS 80.1070", "governs ORS 80.1070 applicability", [], ["permitted by ORS 80.1070"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s71_3020 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.power, "parties", "vary effect of UCC provisions by agreement", [], ["subsection (2)", "UCC provisions otherwise"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.prohibition, "parties", "disclaim good faith, diligence, reasonableness, care", [], [], "", "", "", [], ""⟩,
        ⟨.power, "parties", "determine performance standards by agreement", [], ["manifestly unreasonable"], "", "", "", [], ""⟩,
        ⟨.power, "parties", "fix reasonable time by agreement", [], ["manifestly unreasonable"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.effect, "statutory drafting", "unless otherwise agreed implies no negative limit", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s71_3030 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [⟨.definition, "Course of performance", "sequence of conduct involving repeated occasions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b", some 2⟩, [⟨.definition, "Course of performance", "conduct accepted or acquiesced in without objection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 3⟩, [⟨.definition, "Course of dealing", "sequence of conduct concerning previous transactions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 4⟩, [⟨.definition, "Usage of trade", "regular practice justifying expectation of observance", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "party asserting usage", "prove existence and scope as fact", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "interpret trade code record as matter of law", ["usage embodied in trade code"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 5⟩, [⟨.effect, "course or usage", "relevant to interpret, supplement or qualify terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 6⟩, [], true⟩,
    ⟨⟨x16, "5/a", some 7⟩, [⟨.effect, "express terms", "prevail over course of performance, dealing, usage", ["reasonable construction as consistent impossible"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5/b", some 8⟩, [⟨.effect, "course of performance", "prevails over course of dealing and usage", ["reasonable construction as consistent impossible"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5/c", some 9⟩, [⟨.effect, "course of dealing", "prevails over usage of trade", ["reasonable construction as consistent impossible"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "6", some 10⟩, [⟨.effect, "course of performance", "relevant to show waiver or modification", [], ["ORS 72.2090"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "7", some 11⟩, [⟨.prohibition, "court", "admit usage evidence without sufficient notice", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s71_3040 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.duty, "contracting parties", "perform and enforce contract in good faith", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s71_3050 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.duty, "court", "liberally administer UCC remedies", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "court", "award consequential, special or penal damages", [], ["specifically provided by UCC or law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.right, "party", "enforce UCC right or obligation by action", [], ["provision specifies different limited effect"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s71_3060 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.permission, "aggrieved party", "discharge claim without consideration in signed record", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s71_3070 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.effect, "document in due form", "prima facie evidence of authenticity and stated facts", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s71_3080 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.effect, "performing party under explicit reservation", "does not prejudice reserved rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.exemption, "accord and satisfaction", "subsection (1) does not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s71_3090 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.power, "party with acceleration term", "accelerate or demand collateral", ["in good faith believes prospect impaired"], [], "", "", "", [], ""⟩,
        ⟨.duty, "party against whom exercised", "bear burden of establishing lack of good faith", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s71_3100 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.permission, "obligor or creditor", "issue subordinated obligation or subordinate performance right", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "subordination agreement", "does not create security interest", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s71_1010, c_s71_1020, c_s71_1030, c_s71_1040, c_s71_1050, c_s71_1060, c_s71_1070, c_s71_1080, c_s71_2010, c_s71_2020, c_s71_2030, c_s71_2040, c_s71_2050, c_s71_2060, c_s71_3010, c_s71_3020, c_s71_3030, c_s71_3040, c_s71_3050, c_s71_3060, c_s71_3070, c_s71_3080, c_s71_3090, c_s71_3100]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s71_1010, c_s71_1020, c_s71_1030, c_s71_1040, c_s71_1050, c_s71_1060, c_s71_1070, c_s71_1080, c_s71_2010, c_s71_2020, c_s71_2030, c_s71_2040, c_s71_2050, c_s71_2060, c_s71_3010, c_s71_3020, c_s71_3030, c_s71_3040, c_s71_3050, c_s71_3060, c_s71_3070, c_s71_3080, c_s71_3090, c_s71_3100].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T71.N0
