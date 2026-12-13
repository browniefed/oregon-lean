import UsLaw.Kernel.Norm
import States.OR.Code.T659A.S0

namespace States.OR.Rules.Code.T659A.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T659A.«s659A.362»
noncomputable abbrev x1 : Sec := States.OR.Code.T659A.«s659A.370»
noncomputable abbrev x2 : Sec := States.OR.Code.T659A.«s659A.375»
noncomputable abbrev x3 : Sec := States.OR.Code.T659A.«s659A.377»
noncomputable abbrev x4 : Sec := States.OR.Code.T659A.«s659A.380»
noncomputable abbrev x5 : Sec := States.OR.Code.T659A.«s659A.390»
noncomputable abbrev x6 : Sec := States.OR.Code.T659A.«s659A.400»
noncomputable abbrev x7 : Sec := States.OR.Code.T659A.«s659A.403»
noncomputable abbrev x8 : Sec := States.OR.Code.T659A.«s659A.406»
noncomputable abbrev x9 : Sec := States.OR.Code.T659A.«s659A.409»
noncomputable abbrev x10 : Sec := States.OR.Code.T659A.«s659A.410»
noncomputable abbrev x11 : Sec := States.OR.Code.T659A.«s659A.411»
noncomputable abbrev x12 : Sec := States.OR.Code.T659A.«s659A.413»
noncomputable abbrev x13 : Sec := States.OR.Code.T659A.«s659A.415»
noncomputable abbrev x14 : Sec := States.OR.Code.T659A.«s659A.417»
noncomputable abbrev x15 : Sec := States.OR.Code.T659A.«s659A.419»
noncomputable abbrev x16 : Sec := States.OR.Code.T659A.«s659A.421»
noncomputable abbrev x17 : Sec := States.OR.Code.T659A.«s659A.425»
noncomputable abbrev x18 : Sec := States.OR.Code.T659A.«s659A.550»
noncomputable abbrev x19 : Sec := States.OR.Code.T659A.«s659A.800»
noncomputable abbrev x20 : Sec := States.OR.Code.T659A.«s659A.805»
noncomputable abbrev x21 : Sec := States.OR.Code.T659A.«s659A.810»
noncomputable abbrev x22 : Sec := States.OR.Code.T659A.«s659A.815»
noncomputable abbrev x23 : Sec := States.OR.Code.T659A.«s659A.820»
noncomputable abbrev x24 : Sec := States.OR.Code.T659A.«s659A.825»
noncomputable abbrev x25 : Sec := States.OR.Code.T659A.«s659A.830»
noncomputable abbrev x26 : Sec := States.OR.Code.T659A.«s659A.835»
noncomputable abbrev x27 : Sec := States.OR.Code.T659A.«s659A.840»
noncomputable abbrev x28 : Sec := States.OR.Code.T659A.«s659A.845»
noncomputable abbrev x29 : Sec := States.OR.Code.T659A.«s659A.850»
noncomputable abbrev x30 : Sec := States.OR.Code.T659A.«s659A.855»
noncomputable abbrev x31 : Sec := States.OR.Code.T659A.«s659A.860»
noncomputable abbrev x32 : Sec := States.OR.Code.T659A.«s659A.865»
noncomputable abbrev x33 : Sec := States.OR.Code.T659A.«s659A.870»
noncomputable abbrev x34 : Sec := States.OR.Code.T659A.«s659A.875»
noncomputable abbrev x35 : Sec := States.OR.Code.T659A.«s659A.880»
noncomputable abbrev x36 : Sec := States.OR.Code.T659A.«s659A.883»
noncomputable abbrev x37 : Sec := States.OR.Code.T659A.«s659A.885»
noncomputable abbrev x38 : Sec := States.OR.Code.T659A.«s659A.890»
noncomputable abbrev x39 : Sec := States.OR.Code.T659A.«s659A.990»

noncomputable def c_s659A_362 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.power, "Commissioner of BOLI", "enforce ORS 659A.360 under ORS 659A.820-865", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s659A_370 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "1/a/A", some 2⟩, [⟨.prohibition, "employer", "contract preventing disclosure of unlawful discrimination", [], ["subsections (2) or (4)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/a/B", some 3⟩, [⟨.prohibition, "employer", "contract preventing disclosure of unlawful discrimination", [], ["subsections (2) or (4)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b/A", some 5⟩, [], true⟩,
    ⟨⟨x1, "1/b/B", some 6⟩, [], true⟩,
    ⟨⟨x1, "2/a", some 8⟩, [], true⟩,
    ⟨⟨x1, "2/a/A", some 9⟩, [⟨.permission, "employer and employee", "include subsection (1) provisions in agreement", ["employee requests inclusion"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/a/B", some 10⟩, [⟨.permission, "employer and employee", "include settlement non-disclosure provision in agreement", ["employee requests inclusion"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/a/C", some 11⟩, [⟨.permission, "employer and employee", "include no-rehire provision in agreement", ["employee requests inclusion"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 12⟩, [], true⟩,
    ⟨⟨x1, "2/b/A", some 13⟩, [⟨.prohibition, "employer or former employer", "condition settlement offer on paragraph (a) request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b/B", some 14⟩, [⟨.duty, "employer or former employer", "provide copy of ORS 659A.375 policy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/a", some 16⟩, [⟨.duty, "parties to agreement", "provide employee seven days to revoke agreement", [], [], "at least 7 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/b", some 17⟩, [⟨.effect, "ORS 659A.370(2) agreement", "not effective until revocation period expires", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 18⟩, [⟨.exemption, "employer and employee", "ORS 659A.370(1) prohibitions", ["employer determines employee engaged in violations"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 19⟩, [⟨.right, "employee", "file complaint under ORS 659A.820", [], [], "", "", "", [], ""⟩,
        ⟨.right, "employee", "bring action under ORS 659A.885", [], [], "", "up to $5,000", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6", some 20⟩, [⟨.exemption, "employee receiving privileged reports", "ORS 659A.370", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "7", some 21⟩, [⟨.effect, "provisions violating ORS 659A.370", "void and unenforceable", [], ["subsections (2) and (4)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "8", some 22⟩, [⟨.permission, "employer", "enforce unrelated nondisclosure or nondisparagement agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "9", some 23⟩, [⟨.definition, "sexual assault", "unwanted conduct of a sexual nature", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 5, some 6, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23]⟩

noncomputable def c_s659A_375 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "employer", "adopt policy reducing and preventing discrimination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [], true⟩,
    ⟨⟨x2, "2/a", some 2⟩, [⟨.duty, "employer's written policy", "provide process for reporting prohibited conduct", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/b", some 3⟩, [⟨.duty, "employer's written policy", "identify designated individual and alternate for reports", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/c", some 4⟩, [⟨.duty, "employer's written policy", "include statute of limitations period for action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/d", some 5⟩, [⟨.duty, "employer's written policy", "include statement prohibiting coerced nondisclosure agreements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/e", some 6⟩, [⟨.duty, "employer's written policy", "explain right to request agreement and revocation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/f", some 7⟩, [⟨.duty, "employer's written policy", "include statement advising documentation of incidents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 8⟩, [], true⟩,
    ⟨⟨x2, "3/a", some 9⟩, [⟨.duty, "employer", "make policy available within workplace", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b", some 10⟩, [⟨.duty, "employer", "provide copy of policy at hire", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/c", some 11⟩, [⟨.duty, "employer", "provide copy of policy in typical language", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/d", some 12⟩, [⟨.duty, "employer", "require designated recipient provide policy upon disclosure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 13⟩, [⟨.duty, "Bureau of Labor and Industries", "make model procedures and policies available online", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 14⟩, [⟨.effect, "employer", "not relieved of liability under ORS chapter 659A", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s659A_377 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.duty, "mediator", "provide unrepresented party BOLI model procedures", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s659A_380 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.effect, "severance or separation agreement", "voidable by employer", ["employer determines person committed contributing violations"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s659A_390 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [⟨.definition, "no-rehire provision", "provision barring worker from seeking further employment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [⟨.definition, "settlement agreement", "settlement agreement disposing workers' compensation claim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/c", some 3⟩, [⟨.definition, "worker", "worker applying for benefits or procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 4⟩, [], true⟩,
    ⟨⟨x5, "2/a", some 5⟩, [⟨.prohibition, "employer", "condition negotiation offer on no-rehire provision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/b", some 6⟩, [⟨.prohibition, "employer", "condition settlement offer on no-rehire provision", [], ["subparagraphs (A) and (B) met"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/b/A", some 7⟩, [⟨.procedure, "worker", "provide prior written confirmation of willingness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/b/B", some 8⟩, [⟨.duty, "employer", "affirmatively state settlement offer is conditional", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 9⟩, [], true⟩,
    ⟨⟨x5, "3/a", some 10⟩, [⟨.permission, "negotiating party", "offer or reject settlement with no-rehire provision", ["subsection (2)(b) met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/b", some 11⟩, [⟨.permission, "employer", "require no-rehire provision as condition", ["subsection (2)(b) met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 12⟩, [⟨.permission, "employer", "offer settlement agreement with no-rehire provision", ["written confirmation absent", "states unconditional"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4/a", some 13⟩, [], true⟩,
    ⟨⟨x5, "4/b", some 14⟩, [], true⟩,
    ⟨⟨x5, "5", some 15⟩, [⟨.right, "worker", "file complaint under ORS 659A.820", [], [], "", "", "", [], ""⟩,
        ⟨.right, "worker", "bring civil action under ORS 659A.885", [], [], "", "up to $5,000", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s659A_400 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [⟨.definition, "place of public accommodation", "place or service offering accommodations to public", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [⟨.definition, "place of public accommodation", "place open to public owned by public", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/c", some 3⟩, [⟨.definition, "place of public accommodation", "service provided to public by public body", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 4⟩, [], true⟩,
    ⟨⟨x6, "2/a", some 5⟩, [⟨.exemption, "Department of Corrections institution", "definition of place of public accommodation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b", some 6⟩, [⟨.exemption, "state hospital", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/c", some 7⟩, [⟨.exemption, "youth correction facility", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/d", some 8⟩, [⟨.exemption, "local correction facility or lockup", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/e", some 9⟩, [⟨.exemption, "distinctly private institution or club", "= |", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s659A_403 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.right, "all persons", "full and equal public accommodations without discrimination", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [], true⟩,
    ⟨⟨x7, "2/a", some 2⟩, [⟨.exemption, "law enforcement", "enforce alcoholic beverage laws against minors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b", some 3⟩, [⟨.exemption, "law enforcement", "enforce marijuana item laws under 21", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/c", some 4⟩, [⟨.permission, "place of public accommodation", "offer special rates to persons 50 older", [], [], "", "50 years of age", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 5⟩, [⟨.prohibition, "any person", "deny full and equal public accommodations", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s659A_406 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.prohibition, "any person", "aid or abet public accommodation discrimination", [], ["authorized by ORS 659A.403"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s659A_409 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.prohibition, "person acting for public accommodation", "publish notice of discrimination or refusal", [], ["minors alcohol marijuana", "50 older"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s659A_410 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x10, "1/a/A", some 2⟩, [⟨.prohibition, "place of public accommodation", "refuse United States coins as payment", [], ["subsections (2) and (4)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/a/B", some 3⟩, [⟨.prohibition, "place of public accommodation", "refuse United States currency as payment", [], ["subsections (2) and (4)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 4⟩, [], true⟩,
    ⟨⟨x10, "1/b/A", some 5⟩, [⟨.prohibition, "place of public accommodation", "discriminate because patron offers coins as payment", [], ["subsections (2) and (4)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b/B", some 6⟩, [⟨.prohibition, "place of public accommodation", "discriminate because patron offers currency as payment", [], ["subsections (2) and (4)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 7⟩, [], true⟩,
    ⟨⟨x10, "2/a", some 8⟩, [⟨.permission, "place of public accommodation", "refuse coins equal to or exceeding $100", [], [], "", "$100 or greater", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/b", some 9⟩, [⟨.permission, "place of public accommodation", "refuse currency in denominations $50 or $100", [], [], "", "$50 or $100", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 10⟩, [], true⟩,
    ⟨⟨x10, "3/a", some 11⟩, [⟨.exemption, "farmers' markets or roadside stands", "ORS 659A.410", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/b", some 12⟩, [⟨.exemption, "transactions occurring on aircraft", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/c", some 13⟩, [⟨.exemption, "transactions requiring deposit or rental agreement", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/d", some 14⟩, [⟨.exemption, "establishment owned or operated by US Government", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/e", some 15⟩, [⟨.exemption, "retail transactions entirely by phone or mail", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/f", some 16⟩, [⟨.exemption, "Internet-based transactions", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/g", some 17⟩, [⟨.exemption, "retail fuel dispensaries during unattended hours", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/h", some 18⟩, [⟨.exemption, "electric vehicle charging stations", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/i", some 19⟩, [⟨.exemption, "micro market transactions and vending machine purchases", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/j", some 20⟩, [⟨.exemption, "vending machine purchases", "ORS 659A.410", [], ["cluster exceeding eight cashless vending machines"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/k", some 21⟩, [⟨.exemption, "activities requiring license to transact insurance", "ORS 659A.410", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/L", some 22⟩, [⟨.exemption, "hospital or medical services billing afterward", "ORS 659A.410", ["accepts coins and currency by mail"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/m", some 23⟩, [⟨.exemption, "regional office of Department of Revenue", "ORS 659A.410", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/n", some 24⟩, [⟨.exemption, "banking branch or office or affiliate", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/o", some 25⟩, [⟨.exemption, "transactions requiring license under ORS 59.165", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/p", some 26⟩, [⟨.exemption, "licensed mortgage lending transactions", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/q", some 27⟩, [⟨.exemption, "licensed escrow transactions", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/r", some 28⟩, [⟨.exemption, "licensee under ORS chapter 725", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/s", some 29⟩, [⟨.exemption, "membership-only retail establishment charging recurring fee", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/t", some 30⟩, [⟨.exemption, "parking pay stations accepting coins or currency", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/u", some 31⟩, [⟨.exemption, "cashless parking pay stations", "ORS 659A.410", ["cash-accepting pay station readily available"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 32⟩, [⟨.permission, "place of public accommodation", "require cashless payment system without conversion fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5", some 33⟩, [], true⟩,
    ⟨⟨x10, "5/a", some 34⟩, [⟨.permission, "place of public accommodation", "accept other lawful forms of payment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5/b", some 35⟩, [⟨.permission, "place of public accommodation", "bill patron or submit third-party claim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5/c", some 36⟩, [⟨.permission, "place of public accommodation", "offer incentive for paying in cash", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "6", some 37⟩, [⟨.right, "person alleging violation", "file complaint under ORS 659A.820", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "7", some 38⟩, [⟨.duty, "Bureau of Labor and Industries", "conduct ongoing advertising and education effort", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "8", some 39⟩, [], true⟩,
    ⟨⟨x10, "8/a", some 40⟩, [⟨.definition, "Affiliate", "company controlling, controlled by, or commonly controlled", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "8/b", some 41⟩, [⟨.definition, "Bank holding company", "meanings given in ORS 706.008", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "8/c", some 42⟩, [⟨.definition, "Class 1 flammable liquids", "meaning given in ORS 480.310", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "8/d", some 43⟩, [⟨.definition, "Consumer goods", "meaning given in ORS 79A.1020", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "8/e", some 44⟩, [⟨.definition, "Escrow", "meaning given in ORS 696.505", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "8/f/A", some 46⟩, [⟨.definition, "Internet-based transaction", "transaction over Internet involving goods or services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "8/f/B", some 47⟩, [⟨.definition, "Internet-based transaction", "excludes in-person transactions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "8/g", some 48⟩, [⟨.definition, "Micro market", "unattended retail establishment offering automated purchases", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "8/h", some 49⟩, [⟨.definition, "Place of public accommodation", "meaning given in ORS 659A.400", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "8/i", some 50⟩, [⟨.definition, "Regional office", "Department of Revenue office outside Salem headquarters", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "8/j", some 51⟩, [⟨.definition, "Transact insurance", "meaning given in ORS 731.146", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "8/k", some 52⟩, [⟨.definition, "Transient lodging", "meaning given in ORS 699.005", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "8/L", some 53⟩, [⟨.definition, "Vending machine", "meaning given in ORS 624.310", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53]⟩

noncomputable def c_s659A_411 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [], true⟩,
    ⟨⟨x11, "1", some 0⟩, [⟨.definition, "Customer", "individual lawfully on public accommodation premises", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.definition, "Eligible medical condition", "ostomy device or inflammatory bowel diagnosis", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.definition, "Place of public accommodation", "meaning given in ORS 659A.400", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s659A_413 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "place of public accommodation", "allow customer to use employee toilet facility", ["all conditions under paragraphs (a)-(e) met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x12, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x12, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x12, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x12, "2", some 6⟩, [⟨.exemption, "small gas station", "ORS 659A.413", [], [], "", "800 square feet or less", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s659A_415 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.exemption, "places of public accommodation and employees", "liability for damages from employee toilet use", [], ["intentional tort or gross negligence"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.exemption, "place of public accommodation", "making physical changes to employee toilet facility", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s659A_417 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.penalty, "violator of ORS 659A.413", "Class D violation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s659A_419 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], true⟩,
    ⟨⟨x15, "1/a", some 1⟩, [⟨.definition, "Closed-captioned television receiver", "television or apparatus displaying closed captioning", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/b", some 2⟩, [⟨.definition, "Closed captioning", "transcript or dialog displayed in real-time", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/c", some 3⟩, [⟨.definition, "Judicial department", "has meaning given in ORS 174.113", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/d", some 4⟩, [⟨.definition, "Public area", "part of public accommodation open to public", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/a", some 6⟩, [⟨.duty, "place of public accommodation", "activate closed captioning on receiver", [], ["receiver lacks technical ability", "subsections 3, 4, 6"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/b", some 7⟩, [⟨.duty, "place of public accommodation", "display captioning readable to visually impaired", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 8⟩, [⟨.duty, "place of public accommodation", "activate captioning on 50 percent receivers", [], [], "", "at least 50 percent", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 9⟩, [⟨.duty, "place of public accommodation", "activate captioning on displayed receiver", ["receivers offered for sale together"], [], "", "at least 1 receiver", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5/a", some 11⟩, [⟨.duty, "person for public accommodation", "provide staff training regarding section requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5/b", some 12⟩, [⟨.duty, "Bureau of Labor and Industries", "develop and post model training", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "6", some 13⟩, [], true⟩,
    ⟨⟨x15, "6/a", some 14⟩, [⟨.exemption, "this section", "does not invalidate other disability laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "6/b", some 15⟩, [⟨.exemption, "place of public accommodation", "not required to repair uncapable receiver", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "6/c", some 16⟩, [⟨.exemption, "judicial department", "exempt from this section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "6/d", some 17⟩, [⟨.exemption, "place of public accommodation", "not required if screen 12 inches or less", [], [], "", "12 inches or less", "", [], ""⟩], true⟩,
    ⟨⟨x15, "6/e", some 18⟩, [], true⟩,
    ⟨⟨x15, "6/e/A", some 19⟩, [⟨.exemption, "place of public accommodation", "not required in rented private room", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "6/e/B", some 20⟩, [⟨.exemption, "place of public accommodation", "not required in hospital patient room", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "7", some 21⟩, [⟨.effect, "violation of section", "unlawful practice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "8", some 22⟩, [⟨.right, "alleging person", "file complaint with Commissioner", [], [], "", "", "ORS 659A.820", [], ""⟩], true⟩,
    ⟨⟨x15, "9/a", some 24⟩, [⟨.duty, "bureau", "provide notice of 30-day cure opportunity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "9/b", some 25⟩, [⟨.power, "bureau", "impose civil penalty of $75", ["fails to cure within 30 days"], [], "", "$75", "", [], ""⟩,
        ⟨.power, "bureau", "impose civil penalty of $150", ["second and subsequent violations"], [], "", "$150", "", [], ""⟩], true⟩,
    ⟨⟨x15, "9/c", some 26⟩, [⟨.exemption, "bureau", "not required to offer cure opportunity", ["second or subsequent violation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "10", some 27⟩, [⟨.procedure, "bureau", "impose civil penalties under ORS 183.745", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "11", some 28⟩, [⟨.appropriation, "moneys from penalties", "deposit in Bureau of Labor Account", [], [], "", "", "ORS 651.160", [], ""⟩], true⟩,
    ⟨⟨x15, "12", some 29⟩, [⟨.power, "Commissioner of BOLI", "adopt rules for administering section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 6, some 7, some 8, some 9, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 24, some 25, some 26, some 27, some 28, some 29]⟩

noncomputable def c_s659A_421 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x16, "1/a/A", some 2⟩, [⟨.definition, "Dwelling", "building designed or occupied as family residence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/a/B", some 3⟩, [⟨.definition, "Dwelling", "vacant land for residential construction or location", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b", some 4⟩, [⟨.definition, "Purchaser", "occupant, prospective occupant, renter, lessee or buyer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/c", some 5⟩, [⟨.definition, "Real property", "includes a dwelling", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/d/A", some 7⟩, [⟨.definition, "Source of income", "includes federal rent subsidy and housing assistance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/d/B", some 8⟩, [⟨.definition, "Source of income", "excludes occupation-derived or illegal income", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 9⟩, [], true⟩,
    ⟨⟨x16, "2/a", some 10⟩, [⟨.prohibition, "person", "refuse to sell, lease or rent", [], ["2/a/A, 2/a/B"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/a/A", some 11⟩, [⟨.exemption, "person", "refuse lease based on past conduct", ["consistent with fair housing laws"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/a/B", some 12⟩, [⟨.exemption, "person", "refuse lease based on inability to pay", ["consistent with fair housing laws"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/b", some 13⟩, [⟨.prohibition, "person", "expel purchaser from real property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/c", some 14⟩, [⟨.prohibition, "person", "discriminate against purchaser in terms or privileges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/d", some 15⟩, [⟨.prohibition, "person", "attempt to discourage sale, rental or lease", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/e", some 16⟩, [⟨.prohibition, "person", "publish discriminatory real property communication", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/f", some 17⟩, [⟨.prohibition, "person", "assist or coerce violation of section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/g", some 18⟩, [⟨.prohibition, "person", "coerce, threaten or interfere with protected rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/h", some 19⟩, [⟨.prohibition, "person", "deny access to listing service or facility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/i", some 20⟩, [⟨.prohibition, "person", "misrepresent availability of dwelling", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/j", some 21⟩, [⟨.prohibition, "person", "otherwise make unavailable or deny dwelling", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/a", some 23⟩, [⟨.prohibition, "real estate related business", "discriminate in transaction or its terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/b", some 24⟩, [], true⟩,
    ⟨⟨x16, "3/b/A", some 25⟩, [], true⟩,
    ⟨⟨x16, "3/b/A/i", some 26⟩, [⟨.definition, "residential real estate related transaction", "making loans for dwelling purchase or improvement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/b/A/ii", some 27⟩, [⟨.definition, "residential real estate related transaction", "making loans secured by residential real estate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/b/B", some 28⟩, [⟨.definition, "residential real estate related transaction", "selling, brokering or appraising residential property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 29⟩, [⟨.prohibition, "real estate licensee", "accept listing permitting discrimination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 30⟩, [⟨.prohibition, "person", "induce sale or rent for profit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "6", some 31⟩, [⟨.exemption, "real property involved", "exempt if sharing bath or bedroom", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "7/a", some 33⟩, [⟨.exemption, "housing for older persons", "exempt from familial status discrimination ban", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "7/b", some 34⟩, [], true⟩,
    ⟨⟨x16, "7/b/A", some 35⟩, [⟨.definition, "housing for older persons", "state or federal elderly assistance program housing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "7/b/B", some 36⟩, [⟨.definition, "housing for older persons", "housing occupied solely by persons 62+", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "7/b/C", some 37⟩, [⟨.definition, "housing for older persons", "housing operated for occupancy by persons 55+", ["7/b/C/i and 7/b/C/ii"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "7/b/C/i", some 38⟩, [⟨.effect, "housing for older persons", "at least 80 percent occupied by 55+", [], [], "", "80 percent", "", [], ""⟩], true⟩,
    ⟨⟨x16, "7/b/C/ii", some 39⟩, [⟨.duty, "owner or manager", "publish and adhere to 55+ policies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "7/c", some 40⟩, [], true⟩,
    ⟨⟨x16, "7/c/A", some 41⟩, [⟨.exemption, "housing for older persons", "exempt if residing as of 1988-09-13", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "7/c/B", some 42⟩, [⟨.exemption, "housing for older persons", "exempt if unoccupied units reserved for qualifying", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "7/d", some 43⟩, [⟨.effect, "reasonable occupancy restrictions", "not limited by this section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "8", some 44⟩, [⟨.exemption, "owner-occupied single-family residence", "exempt from certain prohibitions sharing common space", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "9", some 45⟩, [⟨.effect, "violation of section", "unlawful practice", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45]⟩

noncomputable def c_s659A_425 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], true⟩,
    ⟨⟨x17, "1/a", some 1⟩, [⟨.definition, "Facially neutral housing policy", "equal guideline regarding real property transaction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b", some 2⟩, [⟨.definition, "Protected class", "group distinguished by protected characteristic", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/c", some 3⟩, [⟨.definition, "Real property transaction", "act in ORS 659A.145 or 659A.421", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 4⟩, [⟨.power, "court or Commissioner", "find violation of ORS 659A.145 or 659A.421", ["2/a and 2/b"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/a", some 5⟩, [⟨.effect, "housing policy application", "applies policy to protected class member", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/b", some 6⟩, [⟨.effect, "disparate impact", "adversely impacts protected class disproportionately", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 7⟩, [⟨.duty, "court or commissioner", "consider specified factors in violation determination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/a", some 8⟩, [⟨.effect, "adverse impact factor", "significance of impact on protected class", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/b", some 9⟩, [⟨.effect, "business purpose factor", "importance and necessity of business purpose", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/c", some 10⟩, [⟨.effect, "alternative factor", "availability of less discriminatory alternatives", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s659A_550 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.prohibition, "employer or employment agency", "publish advertisement conditioning job on current employment", [], ["ORS chapter 240 or other law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [⟨.prohibition, "employer or employment agency", "advertise qualifications include current employment", [], ["ORS chapter 240 or other law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [⟨.prohibition, "employer or employment agency", "advertise refusal to consider unemployed applicant", [], ["ORS chapter 240 or other law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/c", some 3⟩, [⟨.prohibition, "employer or employment agency", "advertise will only consider employed applicants", [], ["ORS chapter 240 or other law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 4⟩, [⟨.effect, "violation of section", "unlawful practice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 5⟩, [], true⟩,
    ⟨⟨x18, "3/a", some 6⟩, [], true⟩,
    ⟨⟨x18, "3/a/A", some 7⟩, [], true⟩,
    ⟨⟨x18, "3/a/A/i", some 8⟩, [⟨.exemption, "employer or employment agency", "may require current professional or occupational credential", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/a/A/ii", some 9⟩, [⟨.exemption, "employer or employment agency", "may require education, training or experience", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/a/B", some 10⟩, [⟨.exemption, "employer or employment agency", "may state only current employees considered", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/b", some 11⟩, [⟨.effect, "this section", "does not create private cause of action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 12⟩, [⟨.penalty, "employer or employment agency", "civil penalty under ORS 659A.855", ["found in violation by Commissioner"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s659A_800 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.power, "Bureau of Labor and Industries", "eliminate and prevent unlawful practices", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Bureau of Labor and Industries", "promote voluntary affirmative action and accept grants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.power, "bureau", "general jurisdiction to eliminate unlawful practices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.duty, "Commissioner of BOLI", "employ deputy commissioner and personnel", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Commissioner of BOLI", "prescribe duties and delegate powers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 3⟩, [⟨.power, "commissioner", "conduct investigations, issue subpoenas and take oaths", [], [], "", "", "ORS 651.060", [], ""⟩], true⟩,
    ⟨⟨x19, "5", some 4⟩, [⟨.prohibition, "delegated person", "act as prosecutor and examiner", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s659A_805 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [], true⟩,
    ⟨⟨x20, "1/a", some 1⟩, [⟨.power, "Commissioner of BOLI", "adopt rules on discriminatory accommodation notices", [], [], "", "", "ORS chapter 183", [], ""⟩], true⟩,
    ⟨⟨x20, "1/a/A", some 2⟩, [⟨.power, "Commissioner of BOLI", "adopt rules regarding public accommodation age notices", [], [], "", "", "ORS chapter 183", [], ""⟩], true⟩,
    ⟨⟨x20, "1/a/B", some 3⟩, [⟨.power, "Commissioner of BOLI", "adopt rules regarding real property transaction notices", [], [], "", "", "ORS chapter 183", [], ""⟩], true⟩,
    ⟨⟨x20, "1/b", some 4⟩, [⟨.power, "Commissioner of BOLI", "adopt rules on employment inquiry limitations", [], [], "", "", "ORS chapter 183", [], ""⟩], true⟩,
    ⟨⟨x20, "1/c", some 5⟩, [⟨.power, "Commissioner of BOLI", "adopt rules on bona fide occupational qualifications", [], [], "", "", "ORS chapter 183", [], ""⟩], true⟩,
    ⟨⟨x20, "1/d", some 6⟩, [⟨.power, "Commissioner of BOLI", "adopt rules for practice and procedure", [], [], "", "", "ORS chapter 183", [], ""⟩], true⟩,
    ⟨⟨x20, "1/e", some 7⟩, [⟨.power, "Commissioner of BOLI", "adopt rules carrying out chapter purposes", [], [], "", "", "ORS chapter 183", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 8⟩, [⟨.duty, "commissioner", "consider specified factors in adopting rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/a", some 9⟩, [⟨.effect, "job performance relevance", "considered factor in rule adoption", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/b", some 10⟩, [⟨.effect, "alternative information methods", "considered factor in rule adoption", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/c", some 11⟩, [⟨.effect, "independent non-discriminatory idea", "considered factor in rule adoption", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/d", some 12⟩, [⟨.effect, "relevance to legitimate transaction objective", "considered factor in rule adoption", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/e", some 13⟩, [⟨.effect, "ease of non-discriminatory communication", "considered factor in rule adoption", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s659A_810 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.prohibition, "person", "willfully interfere with commissioner or violate order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.exemption, "appeal or review procedure", "not deemed willful interference", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s659A_815 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.duty, "Commissioner of BOLI", "create necessary advisory agencies and councils", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/a", some 1⟩, [⟨.power, "commissioner", "empower agencies and councils to study discrimination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/b", some 2⟩, [⟨.power, "commissioner", "empower agencies to foster goodwill and conciliation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/c", some 3⟩, [⟨.power, "commissioner", "empower agencies to make policy recommendations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 4⟩, [⟨.duty, "advisory agencies and councils", "be representative citizens serving without pay", [], [], "", "", "", [], ""⟩,
        ⟨.right, "advisory agencies and councils", "reimbursement for actual and necessary expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 5⟩, [⟨.power, "commissioner", "provide assistance and pay expenses for councils", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s659A_820 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], true⟩,
    ⟨⟨x23, "1/a", some 1⟩, [⟨.definition, "person claiming to be aggrieved", "person believing injured by unlawful housing practice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b", some 2⟩, [⟨.definition, "person claiming to be aggrieved", "person believing will be injured by impending practice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 3⟩, [⟨.permission, "person claiming aggrieved", "file verified written complaint with commissioner", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "complainant", "sign verified written complaint", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "complainant", "set forth acts or omissions in complaint", [], [], "", "", "", [], ""⟩,
        ⟨.power, "commissioner", "require other information in complaint", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "complainant", "file complaint within one year", [], ["subsection (3)"], "within 1 year of practice", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 4⟩, [⟨.procedure, "complainant", "file unlawful employment practice complaint", [], [], "within 5 years of occurrence", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4/a", some 6⟩, [⟨.prohibition, "complainant", "file complaint if civil action commenced", [], ["paragraph (b)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4/b", some 7⟩, [⟨.exemption, "housing unlawful practice complaint", "prohibition against filing after civil action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5", some 8⟩, [⟨.permission, "employer", "file verified complaint requesting conciliation assistance", ["employees refuse or threaten to comply"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "6", some 9⟩, [⟨.duty, "commissioner", "notify person complained against", [], ["subsection (7)"], "within 30 days of filing", "", "", [], ""⟩,
        ⟨.duty, "commissioner", "include date place and circumstances in notice", [], ["subsection (7)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "7", some 10⟩, [⟨.duty, "commissioner", "notify respondent of housing complaint", [], [], "within 10 days of filing", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "7/a", some 11⟩, [⟨.duty, "commissioner", "include date, place, circumstances in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "7/b", some 12⟩, [⟨.duty, "commissioner", "include statement of right to file answer", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s659A_825 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1/a", some 1⟩, [⟨.power, "Attorney General or commissioner", "file complaint alleging unlawful practice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/b", some 2⟩, [⟨.power, "Attorney General or commissioner", "file complaint against public accommodation actors", ["reason to believe violation occurred"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/c", some 3⟩, [⟨.power, "Attorney General or commissioner", "file complaint for housing discrimination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 4⟩, [⟨.power, "commissioner", "issue temporary cease and desist order", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "temporary cease and desist order", "may contain hearing order provisions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4]⟩

noncomputable def c_s659A_830 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.effect, "authority of commissioner", "ceases upon filing of civil action", [], ["subsection (5)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/a", some 2⟩, [⟨.power, "commissioner", "dismiss complaint at any time", [], ["paragraph (b)"], "", "", "", [], ""⟩,
        ⟨.duty, "commissioner", "dismiss complaint on complainant's written request", [], ["paragraph (b)"], "", "", "", [], ""⟩,
        ⟨.duty, "commissioner", "issue notice to complainant upon dismissal", ["notice required under ORS 659A.880"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/b", some 3⟩, [⟨.duty, "commissioner", "dismiss housing complaint for no substantial evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 4⟩, [⟨.effect, "authority of commissioner", "ceases one year after filing", [], ["substantial evidence finding issued", "section exceptions"], "1 year after filing", "", "", [], ""⟩,
        ⟨.duty, "commissioner", "make final disposition of housing complaint", [], ["impracticable"], "no later than 1 year", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4", some 5⟩, [⟨.effect, "authority of commissioner", "continues until civil action, dismissal, or order", [], [], "", "", "complaints under 659A.403 or 659A.406", [], ""⟩], true⟩,
    ⟨⟨x25, "5", some 6⟩, [⟨.effect, "authority of commissioner", "ceases upon commencement of civil trial", [], [], "", "", "housing complaints", [], ""⟩], true⟩,
    ⟨⟨x25, "6", some 7⟩, [⟨.effect, "authority of commissioner", "does not cease at one year", ["substantial evidence within time impracticable", "ORS 659A.145, 659A.421, or 659A.406"], [], "", "", "", [], ""⟩,
        ⟨.duty, "commissioner", "notify parties of reasons in writing", ["issuance within time not practicable"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "7", some 8⟩, [⟨.effect, "section", "does not affect order or settlement enforcement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s659A_835 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.power, "commissioner", "investigate complaint filed", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.duty, "commissioner", "commence housing complaint investigation", [], [], "within 30 days of filing", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [⟨.power, "commissioner", "add additional respondents to complaint", [], [], "only during course of investigation", "", "", [], ""⟩,
        ⟨.duty, "commissioner", "serve complaint and procedural notice", [], [], "within 10 days of identification", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4", some 3⟩, [⟨.duty, "commissioner", "issue finding of substantial evidence", ["investigation discloses substantial evidence"], [], "", "", "", [], ""⟩,
        ⟨.duty, "commissioner", "send finding to respondent and complainant", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "commissioner", "sign finding or have designee sign", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4/a", some 4⟩, [⟨.duty, "commissioner", "include names of complainant and respondent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4/b", some 5⟩, [⟨.duty, "commissioner", "include allegations contained in complaint", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4/c", some 6⟩, [⟨.duty, "commissioner", "include facts found related to allegations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4/d", some 7⟩, [⟨.duty, "commissioner", "include statement of substantial evidence disclosed", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s659A_840 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.power, "commissioner and respondent", "enter into settlement after complaint filed", [], [], "", "", "", [], ""⟩,
        ⟨.power, "commissioner", "take immediate steps to settle matter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.duty, "parties to settlement", "contain terms in signed written agreement", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "settlement agreement", "may include cease and desist terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 2⟩, [⟨.right, "complainant", "file complaint to enforce settlement agreement", [], [], "within 1 year of violation", "", "", [], ""⟩,
        ⟨.duty, "commissioner", "investigate and resolve enforcement complaint", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4", some 3⟩, [⟨.right, "complainant", "seek enforcement by mandamus or civil action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "5", some 4⟩, [⟨.duty, "commissioner", "enter order based on formal charges settlement", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "settlement order", "may be recorded and enforced as lien", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "6", some 5⟩, [⟨.prohibition, "any person", "disclose housing settlement discussions or evidence", [], ["written consent of persons concerned"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "7", some 6⟩, [⟨.effect, "ADR settlement communications", "confidential and inadmissible in proceedings", [], ["allowed under ORS 36.222"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "8", some 7⟩, [], true⟩,
    ⟨⟨x27, "8/a", some 8⟩, [⟨.exemption, "settlement agreement and order", "subsections (6) and (7)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "8/b", some 9⟩, [⟨.effect, "settlement agreement and order", "subject to public disclosure under public records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "8/c", some 10⟩, [⟨.effect, "settlement agreement and order", "may be admitted into evidence", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s659A_845 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.duty, "commissioner", "prepare formal charges", ["substantial evidence and unsettled or justice requires"], [], "", "", "", [], ""⟩,
        ⟨.duty, "commissioner", "include notice info, allegations, hearing details", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/a", some 2⟩, [⟨.duty, "commissioner", "serve formal charges on respondents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/b", some 3⟩, [⟨.duty, "commissioner", "serve charges and court trial notice", ["formal charges allege housing violation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 4⟩, [⟨.prohibition, "commissioner", "prepare housing formal charges after trial begun", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4]⟩

noncomputable def c_s659A_850 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1/a", some 1⟩, [⟨.procedure, "commissioner", "conduct proceedings as contested case", [], [], "", "", "", [], ""⟩,
        ⟨.power, "commissioner", "appoint special tribunal or hearing officer", [], ["paragraph (b)"], "", "", "", [], ""⟩,
        ⟨.power, "commissioner", "affirm, reverse, modify, supplement tribunal determinations", [], [], "", "", "", [], ""⟩,
        ⟨.power, "commissioner and respondent", "settle matters after hearing scheduled", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x29, "1/b/A", some 3⟩, [⟨.duty, "commissioner", "appoint only BOLI employee to tribunal", [], [], "", "", "housing proceedings", [], ""⟩], true⟩,
    ⟨⟨x29, "1/b/B", some 4⟩, [⟨.right, "aggrieved person", "intervene as party in proceeding", [], [], "", "", "housing proceedings", [], ""⟩,
        ⟨.power, "commissioner", "award costs and attorney fees to intervenor", [], [], "", "", "housing proceedings", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 5⟩, [⟨.duty, "commissioner", "cause findings and conclusions to issue", [], [], "after considering all evidence", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 6⟩, [⟨.duty, "commissioner", "issue order dismissing charges", ["respondent not found to have engaged"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 7⟩, [⟨.duty, "commissioner", "issue appropriate cease and desist order", ["respondent engaged in unlawful practice"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/a", some 8⟩, [], true⟩,
    ⟨⟨x29, "4/a/A", some 9⟩, [⟨.power, "commissioner", "order acts carrying out chapter purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/a/B", some 10⟩, [⟨.power, "commissioner", "order acts eliminating unlawful practice effects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/a/C", some 11⟩, [⟨.power, "commissioner", "order acts protecting rights of similarly situated", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/b", some 12⟩, [⟨.power, "commissioner", "order compliance reports and other compliance action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/c", some 13⟩, [⟨.power, "commissioner", "order respondent to refrain from specified action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "5", some 14⟩, [⟨.effect, "cease and desist order", "recordable as lien and enforceable by action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "6", some 15⟩, [⟨.power, "commissioner", "charge respondent actual collection fees", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s659A_855 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1/a", some 1⟩, [⟨.power, "commissioner", "impose civil penalty upon respondent", ["complaint under 659A.825 and nonemployment practice"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/b", some 2⟩, [⟨.effect, "civil penalty", "not exceed $1,000 for each violation", [], [], "", "max $1,000", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/a", some 4⟩, [], true⟩,
    ⟨⟨x30, "2/a/A", some 5⟩, [⟨.power, "commissioner", "assess housing civil penalty up to $11,000", [], [], "", "max $11,000", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/a/B", some 6⟩, [⟨.power, "commissioner", "assess housing civil penalty up to $27,500", ["one prior violation in 5 years"], ["paragraph (b)"], "", "max $27,500", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/a/C", some 7⟩, [⟨.power, "commissioner", "assess housing civil penalty up to $55,000", ["two prior violations in 7 years"], ["paragraph (b)"], "", "max $55,000", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/b", some 8⟩, [⟨.power, "commissioner", "impose elevated civil penalty regardless of timing", ["prior acts committed by same individual"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 9⟩, [⟨.duty, "commissioner", "apply collected penalties toward incurred costs", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "commissioner", "pay remainder to Common School Fund", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of State Lands", "issue receipt for money to commissioner", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s659A_860 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.effect, "order terms and settlement terms", "binding on respondent's agents and successors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.power, "commissioner", "relax settlement or cease and desist terms", ["undue hardship and not essential"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 2⟩, [⟨.right, "person aggrieved", "bring civil action for order/settlement violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s659A_865 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.prohibition, "respondent", "take retaliatory action against complainant", ["with intent of defeating chapter purpose"], [], "notice receipt until merits determination or settlement", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s659A_870 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [⟨.effect, "filing of civil action", "waives right to file BOLI complaint", [], ["ORS 659A.870"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [⟨.exemption, "person", "BOLI complaint not condition precedent to suit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 2⟩, [⟨.effect, "housing civil action", "does not waive BOLI complaint right", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "commissioner", "dismiss complaint upon civil trial commencement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4", some 3⟩, [], true⟩,
    ⟨⟨x33, "4/a", some 4⟩, [⟨.duty, "commissioner", "order back pay for two-year period", ["final order for complainant under 652.220"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4/b", some 5⟩, [⟨.duty, "commissioner", "order back pay during wage differential", ["final order", "less than two-year period"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "5/a", some 7⟩, [⟨.effect, "filing housing BOLI complaint", "does not waive right to sue", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "person", "file civil action after hearing commences", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "5/b", some 8⟩, [⟨.power, "respondent or complainant", "elect circuit court hearing", [], [], "within 20 days after formal charges", "", "", [], ""⟩,
        ⟨.duty, "commissioner", "pursue matter in court for complainant", ["election made", "at no cost"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "5/c", some 9⟩, [⟨.power, "Attorney General or commissioner", "elect circuit court hearing", ["complaint filed under ORS 659A.825"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "5/d", some 10⟩, [⟨.power, "commissioner", "conduct hearing on formal charges", ["no party elects circuit court"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "6", some 11⟩, [⟨.exemption, "complainant", "need not receive notice before suing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "7", some 12⟩, [⟨.effect, "ORS 659A.870", "does not alter powers or rights", [], ["subsections (3) and (5)", "civil action commenced"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s659A_875 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [], true⟩,
    ⟨⟨x34, "1/a", some 1⟩, [⟨.procedure, "person", "commence employment civil action within year", [], ["subsection (2)", "listed sections"], "within one year; unless timely filed", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1/b", some 2⟩, [⟨.procedure, "person", "commence civil action within five years", [], ["subsection (2)"], "not later than five years", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 3⟩, [⟨.procedure, "complainant", "commence civil action within applicable period", [], ["housing discrimination claims"], "after notice mailed", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 4⟩, [⟨.procedure, "plaintiff", "commence housing action within two years", [], [], "within two years", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "4", some 5⟩, [⟨.procedure, "plaintiff", "commence public accommodation action within year", [], [], "within one year", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "5", some 6⟩, [⟨.duty, "plaintiff", "give ORS 30.275 notice of claim", [], [], "", "", "action against public body or agent", [], ""⟩], true⟩,
    ⟨⟨x34, "6", some 7⟩, [], true⟩,
    ⟨⟨x34, "6/a", some 8⟩, [⟨.procedure, "plaintiff", "commence public body action within year", [], [], "within one year; unless timely filed", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "6/b", some 9⟩, [⟨.procedure, "plaintiff", "commence specified action within five years", [], [], "within five years; unless timely filed", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "6/c", some 10⟩, [⟨.procedure, "plaintiff", "commence public body action within years", [], [], "within five years; unless timely filed", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "7", some 11⟩, [⟨.effect, "unlawful compensation practice", "occurs each time compensation paid", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "8", some 12⟩, [⟨.duty, "claimant", "give public body notice of claim", [], [], "within 300 days of discovery", "", "ORS 652.220 or 659A.355", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s659A_880 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [], true⟩,
    ⟨⟨x35, "1/a", some 1⟩, [⟨.duty, "commissioner", "issue right to sue notice", [], ["settlement agreement", "action filed"], "dismissal within one year", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/b", some 2⟩, [⟨.duty, "commissioner", "issue right to sue notice", [], ["settlement agreement"], "one-year anniversary of complaint", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 3⟩, [⟨.procedure, "notice", "be in writing and state deadlines", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 4⟩, [], true⟩,
    ⟨⟨x35, "3/a", some 5⟩, [], true⟩,
    ⟨⟨x35, "3/a/A", some 6⟩, [⟨.procedure, "complainant", "file civil action within 90 days", ["finding of evidence", "90 days remaining"], [], "within 90 days of issuance", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3/a/B", some 7⟩, [⟨.procedure, "complainant", "file civil action before limitations expire", ["finding of evidence", ">90 days remaining"], [], "before limitations expire", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3/b", some 8⟩, [], true⟩,
    ⟨⟨x35, "3/b/A", some 9⟩, [⟨.procedure, "complainant", "file civil action within one year", ["no evidence", ">one year remaining"], [], "within one year of issuance", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3/b/B", some 10⟩, [⟨.procedure, "complainant", "file civil action before limitations expire", ["no evidence", "90 days to one year"], [], "before limitations expire", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3/b/C", some 11⟩, [⟨.procedure, "complainant", "file civil action within 90 days", ["no evidence", "<90 days remaining"], [], "within 90 days of issuance", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "4", some 12⟩, [⟨.exemption, "complainant", "section does not apply", [], [], "", "", "specified housing or accommodation claims", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s659A_883 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.prohibition, "employer", "contractually shorten BOLI statute of limitations", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s659A_885 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [⟨.right, "aggrieved person", "file civil action in circuit court", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "order injunctive and equitable relief", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "order back pay for two years", [], [], "", "up to two years", "", [], ""⟩,
        ⟨.power, "court", "award costs and attorney fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/a", some 1⟩, [⟨.duty, "judge", "determine facts in action", [], ["subsection (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/b", some 2⟩, [⟨.duty, "appellate court", "review judgment under ORS 19.415(3)", [], ["subsection (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 3⟩, [], true⟩,
    ⟨⟨x37, "2/a", some 4⟩, [⟨.right, "aggrieved person", "bring civil action for listed violations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2/b", some 5⟩, [⟨.right, "aggrieved person", "bring civil action for ORS 653.470", [], ["claim relating to ORS 653.450"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3", some 6⟩, [], true⟩,
    ⟨⟨x37, "3/a", some 7⟩, [⟨.power, "court", "award compensatory or $200 and punitive", [], [], "", "$200 minimum compensatory", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3/b", some 8⟩, [⟨.right, "any party", "have action tried to jury", ["requested by party"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3/c", some 9⟩, [⟨.duty, "appellate court", "review judgment under ORS 19.415(1)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3/d", some 10⟩, [⟨.duty, "court", "approve attorney fee agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "4", some 11⟩, [], true⟩,
    ⟨⟨x37, "4/a", some 12⟩, [⟨.power, "court", "award punitive damages for wage violation", ["clear and convincing fraud malice misconduct"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "4/b", some 13⟩, [⟨.power, "court", "award punitive damages for wage violation", ["previously adjudicated for ORS 652.220"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "5", some 14⟩, [⟨.power, "court", "award compensatory damages or $200", [], [], "", "$200 minimum compensatory", "", [], ""⟩], true⟩,
    ⟨⟨x37, "6", some 15⟩, [⟨.power, "court", "award compensatory damages or $250", [], [], "", "$250 minimum compensatory", "", [], ""⟩], true⟩,
    ⟨⟨x37, "7", some 16⟩, [⟨.power, "court", "award civil penalty of $720", [], [], "", "$720", "", [], ""⟩], true⟩,
    ⟨⟨x37, "8", some 17⟩, [⟨.right, "individual", "bring action against public accommodation violators", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "8/a", some 18⟩, [⟨.power, "court", "award compensatory and punitive damages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "8/b", some 19⟩, [⟨.effect, "violators and aiders", "jointly and severally liable for damages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "8/c", some 20⟩, [⟨.right, "any party", "have action tried to jury", ["requested by party"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "8/d", some 21⟩, [⟨.duty, "court", "award attorney fees to prevailing plaintiff", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "8/e", some 22⟩, [⟨.power, "court", "award fees to prevailing defendant", ["claim lacked objectively reasonable basis"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "8/f", some 23⟩, [⟨.duty, "appellate court", "review judgment under ORS 19.415(1)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "9", some 24⟩, [], true⟩,
    ⟨⟨x37, "9/a", some 25⟩, [⟨.power, "commissioner or Attorney General", "file pattern or practice action", [], [], "", "civil penalty up to $50,000", "", [], ""⟩], true⟩,
    ⟨⟨x37, "9/b", some 26⟩, [⟨.power, "commissioner or Attorney General", "file pattern or practice action", [], [], "", "penalty up to $100,000 subsequent", "", [], ""⟩], true⟩,
    ⟨⟨x37, "10", some 27⟩, [⟨.duty, "court", "award attorney fees to prevailing commissioner", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "award fees to prevailing defendant", ["commissioner lacked objectively reasonable basis"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "11", some 28⟩, [], true⟩,
    ⟨⟨x37, "11/a", some 29⟩, [], true⟩,
    ⟨⟨x37, "11/a/A", some 30⟩, [⟨.definition, "aggrieved person", "person believing injured by unlawful practice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "11/a/B", some 31⟩, [⟨.definition, "aggrieved person", "person believing will be injured imminently", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "11/b", some 32⟩, [⟨.right, "aggrieved person", "intervene as of right", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Attorney General", "intervene upon certification of public importance", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "allow intervenor costs and attorney fees", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32]⟩

noncomputable def c_s659A_890 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [⟨.right, "aggrieved person", "bring civil action under ORS 659A.885(3)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [], true⟩,
    ⟨⟨x38, "2/a", some 2⟩, [⟨.effect, "defendant", "plead dismissal of complaint as defense", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/b", some 3⟩, [⟨.effect, "defendant", "plead timing defense in property sale", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s659A_990 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "", none⟩, [⟨.penalty, "violator of ORS 659A.810", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s659A_362, c_s659A_370, c_s659A_375, c_s659A_377, c_s659A_380, c_s659A_390, c_s659A_400, c_s659A_403, c_s659A_406, c_s659A_409, c_s659A_410, c_s659A_411, c_s659A_413, c_s659A_415, c_s659A_417, c_s659A_419, c_s659A_421, c_s659A_425, c_s659A_550, c_s659A_800, c_s659A_805, c_s659A_810, c_s659A_815, c_s659A_820, c_s659A_825, c_s659A_830, c_s659A_835, c_s659A_840, c_s659A_845, c_s659A_850, c_s659A_855, c_s659A_860, c_s659A_865, c_s659A_870, c_s659A_875, c_s659A_880, c_s659A_883, c_s659A_885, c_s659A_890, c_s659A_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s659A_362, c_s659A_370, c_s659A_375, c_s659A_377, c_s659A_380, c_s659A_390, c_s659A_400, c_s659A_403, c_s659A_406, c_s659A_409, c_s659A_410, c_s659A_411, c_s659A_413, c_s659A_415, c_s659A_417, c_s659A_419, c_s659A_421, c_s659A_425, c_s659A_550, c_s659A_800, c_s659A_805, c_s659A_810, c_s659A_815, c_s659A_820, c_s659A_825, c_s659A_830, c_s659A_835, c_s659A_840].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s659A_845, c_s659A_850, c_s659A_855, c_s659A_860, c_s659A_865, c_s659A_870, c_s659A_875, c_s659A_880, c_s659A_883, c_s659A_885, c_s659A_890, c_s659A_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T659A.N1
