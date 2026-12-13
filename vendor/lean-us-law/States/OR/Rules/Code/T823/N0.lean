import UsLaw.Kernel.Norm
import States.OR.Code.T823.S0

namespace States.OR.Rules.Code.T823.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T823.«s823.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T823.«s823.007»
noncomputable abbrev x2 : Sec := States.OR.Code.T823.«s823.009»
noncomputable abbrev x3 : Sec := States.OR.Code.T823.«s823.011»
noncomputable abbrev x4 : Sec := States.OR.Code.T823.«s823.012»
noncomputable abbrev x5 : Sec := States.OR.Code.T823.«s823.013»
noncomputable abbrev x6 : Sec := States.OR.Code.T823.«s823.015»
noncomputable abbrev x7 : Sec := States.OR.Code.T823.«s823.021»
noncomputable abbrev x8 : Sec := States.OR.Code.T823.«s823.023»
noncomputable abbrev x9 : Sec := States.OR.Code.T823.«s823.025»
noncomputable abbrev x10 : Sec := States.OR.Code.T823.«s823.027»
noncomputable abbrev x11 : Sec := States.OR.Code.T823.«s823.029»
noncomputable abbrev x12 : Sec := States.OR.Code.T823.«s823.031»
noncomputable abbrev x13 : Sec := States.OR.Code.T823.«s823.033»
noncomputable abbrev x14 : Sec := States.OR.Code.T823.«s823.035»
noncomputable abbrev x15 : Sec := States.OR.Code.T823.«s823.037»
noncomputable abbrev x16 : Sec := States.OR.Code.T823.«s823.051»
noncomputable abbrev x17 : Sec := States.OR.Code.T823.«s823.061»
noncomputable abbrev x18 : Sec := States.OR.Code.T823.«s823.063»
noncomputable abbrev x19 : Sec := States.OR.Code.T823.«s823.071»
noncomputable abbrev x20 : Sec := States.OR.Code.T823.«s823.073»
noncomputable abbrev x21 : Sec := States.OR.Code.T823.«s823.075»
noncomputable abbrev x22 : Sec := States.OR.Code.T823.«s823.081»
noncomputable abbrev x23 : Sec := States.OR.Code.T823.«s823.083»
noncomputable abbrev x24 : Sec := States.OR.Code.T823.«s823.085»
noncomputable abbrev x25 : Sec := States.OR.Code.T823.«s823.087»
noncomputable abbrev x26 : Sec := States.OR.Code.T823.«s823.101»
noncomputable abbrev x27 : Sec := States.OR.Code.T823.«s823.103»
noncomputable abbrev x28 : Sec := States.OR.Code.T823.«s823.105»
noncomputable abbrev x29 : Sec := States.OR.Code.T823.«s823.107»
noncomputable abbrev x30 : Sec := States.OR.Code.T823.«s823.991»

noncomputable def c_s823_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Customer", "patrons, passengers, shippers, and users", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Rate", "fare, charge, joint rate, or remuneration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "Service", "service, equipment, and related facilities", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s823_007 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.duty, "DOT employee regulating carriers", "file pecuniary interest statement", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "DOT employee regulating carriers", "file supplementary statements upon interest changes", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "order divestiture of conflicting interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.power, "Department of Transportation", "determine carrier economic regulation functions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.effect, "subsections (1) and (2)", "do not authorize unlawful acts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s823_009 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "Department of Transportation", "represent customers and public in controversies", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "protect customers and public from unreasonable practices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.power, "Department of Transportation", "supervise and regulate motor carriers and railroads", [], [], "", "", "in this state", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.permission, "Department of Transportation", "participate in proceedings of US or states", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.permission, "Department of Transportation", "conduct joint investigations, hearings and orders", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s823_011 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.power, "Department of Transportation", "adopt rules governing carriers and proceedings", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s823_012 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.power, "Director of Transportation", "suspend motor carrier statutes during emergency", ["emergency occurred or imminent"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x4, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x4, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x4, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x4, "1/f", some 6⟩, [], true⟩,
    ⟨⟨x4, "1/g", some 7⟩, [], true⟩,
    ⟨⟨x4, "1/h", some 8⟩, [], true⟩,
    ⟨⟨x4, "1/i", some 9⟩, [], true⟩,
    ⟨⟨x4, "1/j", some 10⟩, [], true⟩,
    ⟨⟨x4, "1/k", some 11⟩, [], true⟩,
    ⟨⟨x4, "1/L", some 12⟩, [], true⟩,
    ⟨⟨x4, "2", some 13⟩, [⟨.effect, "suspension under this section", "may precede emergency declaration; max 72 hours", [], ["state of emergency declared"], "maximum 72 hours", "", "", [], ""⟩,
        ⟨.effect, "suspension under this section", "lasts until state of emergency is terminated", ["state of emergency declared"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 14⟩, [⟨.power, "Director of Transportation", "designate line of succession by rule", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "suspension by designee", "same effect as issued by director", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director of Transportation", "affirm suspension when reached", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "designee's suspension", "considered affirmed if not set aside", [], [], "within 24 hours of reaching director", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s823_013 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.effect, "substantial compliance with carrier laws", "sufficient to give effect to department actions", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "court", "declare department action void for technical omission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.procedure, "court or department", "liberally construe carrier laws for public welfare", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s823_015 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.procedure, "Department of Transportation", "serve notice or legal process by mail", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "service by mail", "made when deposited in post office addressed", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s823_021 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.permission, "Department of Transportation", "inquire into carrier business management", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "keep informed on carrier business conduct", [], [], "", "", "", [], ""⟩,
        ⟨.right, "Department of Transportation", "obtain all necessary information from carriers", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s823_023 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.power, "Department of Transportation", "enter carrier premises, equipment to inspect", [], [], "", "", "ORS chapters 823, 824, 825, 826", [], ""⟩,
        ⟨.power, "Department of Transportation", "set up apparatus and occupy space", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.right, "Department of Transportation", "inspect books, accounts, records upon demand", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "examine carrier personnel under oath", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.duty, "person demanding inspection", "produce certificate under department seal", ["upon request"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 3⟩, [⟨.right, "Department of Transportation", "enter business premises tendering hazardous materials", ["reasonable cause"], [], "", "", "", [], ""⟩,
        ⟨.duty, "person demanding hazardous inspection", "produce certificate under department seal", ["upon request"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 4⟩, [⟨.prohibition, "Department of Transportation", "use information inconsistently or disclose non-regulatorily", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s823_025 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.power, "Department of Transportation", "require carrier maintain or produce records instate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.permission, "Department of Transportation", "examine out-of-state books and records", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "carrier or railroad", "reimburse department for out-of-state examination expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s823_027 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "motor carrier and railroad", "furnish required information and answer questions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.effect, "inability beyond control", "good reason for failure to furnish info", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "motor carrier and railroad", "verify answer under oath and return promptly", [], [], "within period fixed by department", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s823_029 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [], true⟩,
    ⟨⟨x11, "1", some 0⟩, [⟨.prohibition, "carrier officer, agent, employee", "fail or refuse to provide required info", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.prohibition, "carrier officer, agent, employee", "fail or refuse to answer propounded questions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.prohibition, "carrier officer, agent, employee", "knowingly give false answer or evade question", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 3⟩, [⟨.prohibition, "carrier officer, agent, employee", "fail or refuse to exhibit requested records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 4⟩, [⟨.prohibition, "carrier officer, agent, employee", "fail to properly use accounting system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6", some 5⟩, [⟨.prohibition, "carrier officer, agent, employee", "refuse to act regarding accounting system", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s823_031 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.power, "Department of Transportation", "investigate complaint filed against regulated person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.procedure, "Department of Transportation", "conduct hearing as contested case hearing", [], [], "", "", "ORS 183.413 to 183.497", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s823_033 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.power, "Department of Transportation", "summarily investigate rates or service on motion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.power, "Department of Transportation", "provide notice of proposed action or order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.right, "aggrieved party", "request hearing on proposed action or order", [], [], "", "", "ORS 183.413 to 183.497", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 3⟩, [⟨.effect, "pre-hearing order", "stayed pending outcome of hearing", [], ["necessary to protect health, safety, environment"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s823_035 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.permission, "non-attorney individual", "represent self or consenting persons", [], [], "", "", "ORS chapter 825 proceedings", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.permission, "non-attorney individual", "represent self or consenting entities", [], [], "", "", "specified rail regulation proceedings", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.permission, "non-attorney individual", "represent self or consenting persons", [], [], "", "", "ORS chapter 826 proceedings", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 3⟩, [⟨.effect, "action by representative", "binding on represented persons", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "represented person", "claim proceeding legally defective for non-attorney representation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5", some 4⟩, [⟨.definition, "attorney", "meaning provided in ORS 9.005", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s823_037 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.power, "Department of Transportation", "issue declaratory ruling on applicability of statute", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "declaratory ruling", "binding between department and petitioner", [], ["modified, vacated or set aside"], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "review, modify, vacate or set aside ruling", ["requested by party"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Court of Appeals", "review binding declaratory rulings", [], [], "", "", "ORS 183.480", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s823_051 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.prohibition, "any person", "destroy, injure or interfere with department apparatus", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s823_061 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.effect, "federal hazardous material safety regulations", "applicable to persons transporting hazardous materials", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "define hazardous material by rule", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "make hazardous material definition consistent with federal", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s823_063 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.prohibition, "Department of Transportation", "impose penalties without notice and correction period", [], [], "prior notice and five days", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [], true⟩,
    ⟨⟨x18, "2/a", some 2⟩, [⟨.exemption, "Department of Transportation", "prior notice and correction period requirement", ["subsequent violation within five years"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/b", some 3⟩, [⟨.exemption, "Department of Transportation", "prior notice and correction period requirement", ["violation causes substantial harm"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s823_071 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [], true⟩,
    ⟨⟨x19, "1", some 0⟩, [⟨.definition, "Agency", "place provided by for-hire carrier for public", [], [], "", "", "ORS 823.073 and 823.075", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.definition, "Agent", "person in charge of public business transaction", [], [], "", "", "ORS 823.073 and 823.075", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.definition, "Common carrier", "railroad or passenger motor for-hire carrier", [], [], "", "", "ORS 823.073 and 823.075", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s823_073 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.prohibition, "common carrier", "abandon agency or withdraw agent without approval", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "common carrier", "loss of agent where not primary business", ["immediate notice and replacement secured"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s823_075 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.permission, "common carrier", "petition to abandon agency or withdraw agent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.duty, "Department of Transportation", "give written notice of petition to customers", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "publish notice of petition and protest rights", ["transportation services using motor buses"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Department of Transportation", "publish notice in county general circulation newspaper", ["notice by publication required"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.duty, "Department of Transportation", "schedule hearing on written protest", ["customer protests within 30 days"], [], "held within 30 days of filing", "", "", [], ""⟩,
        ⟨.right, "customer", "file protest within 30 days of notice", [], [], "within 30 days of notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 3⟩, [⟨.procedure, "Department of Transportation", "hold hearing in county where agency located", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "5", some 4⟩, [⟨.power, "Department of Transportation", "approve intralocation move without hearing", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s823_081 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.duty, "Department of Transportation", "inquire into carrier violations and enforce laws", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "enforce municipal carrier laws and ordinances", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "report carrier law violations to Attorney General", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.duty, "law enforcement officers", "assist department and prosecute violations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [⟨.duty, "Attorney General or district attorney", "aid department and institute enforcement proceedings", ["upon department request"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 3⟩, [⟨.procedure, "State of Oregon", "recover forfeiture or penalty by court action", [], [], "", "", "court or ORS 183.745", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s823_083 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.power, "Department of Transportation", "apply to circuit court to enjoin violations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.power, "circuit court", "enjoin carrier violations without bond", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 2⟩, [⟨.other, "provisions of section", "additional to other enforcement provisions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s823_085 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.effect, "violating carrier or railroad", "liable to injured person for damages", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "violating carrier or railroad", "liable for treble damages", ["gross negligence or willful misconduct"], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "award reasonable attorney fees to prevailing party", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.effect, "recovery under section", "does not affect state penalty or fine", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [⟨.exemption, "carrier or railroad liability", "section inapplicable to personal injury or property", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s823_087 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.effect, "statutory remedies and enforcement procedures", "do not waive other rights of action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.effect, "penalties and forfeitures", "are cumulative and do not bar recovery", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 2⟩, [⟨.effect, "carrier common law duties and remedies", "remain in effect and cumulative", [], ["otherwise provided by Constitution or statutes"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s823_101 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.duty, "carrier, railroad or transportation company", "issue receipt or bill of lading", [], [], "", "", "property transported wholly within state", [], ""⟩,
        ⟨.effect, "carrier, railroad or transportation company", "liable to lawful holder for damage", [], [], "", "", "property transported on through bill", [], ""⟩,
        ⟨.prohibition, "carrier, railroad or transportation company", "exempt itself from through-bill liability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.effect, "carrier, railroad or transportation company", "liable for full actual loss", [], [], "", "", "property transported wholly within state", [], ""⟩,
        ⟨.effect, "liability limitation or valuation representation", "unlawful and void", [], [], "", "", "property transported wholly within state", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [], true⟩,
    ⟨⟨x26, "3/a", some 3⟩, [⟨.exemption, "subsection (2) liability", "baggage on passenger trains or boats", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3/b", some 4⟩, [⟨.exemption, "subsection (2) liability", "property with rates dependent on value", [], ["ordinary livestock"], "", "", "", [], ""⟩,
        ⟨.definition, "ordinary livestock", "specified livestock not for special uses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4", some 5⟩, [⟨.power, "Department of Transportation", "order rates dependent on declared values", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "carrier", "establish rates varying with declared value", [], [], "", "", "tariff schedule filed under order", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s823_103 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.prohibition, "carrier, railroad or transportation company", "provide shorter claim period than specified", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1", some 0⟩, [⟨.procedure, "claimant", "file written claim within specified period", [], [], "", "9 months; 3 months household goods", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.procedure, "claimant", "institute suit within two years", [], [], "", "2 years from disallowance notice", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s823_105 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.prohibition, "common carrier or associated person", "willfully violate or omit compliance", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s823_107 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.right, "holder of receipt or bill", "retain remedies under existing law", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s823_991 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.penalty, "motor carrier or railroad", "pay civil penalty per day", ["fails to comply with 823.025"], [], "", "$50 to $500 per day", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [], true⟩,
    ⟨⟨x30, "2/a", some 2⟩, [⟨.penalty, "motor carrier or railroad", "pay civil penalty", ["violates statute administered by department"], ["penalty otherwise provided by law"], "", "$100 to $10,000", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/b", some 3⟩, [⟨.penalty, "motor carrier or railroad", "pay civil penalty", ["does prohibited act or fails duty"], ["penalty otherwise provided by law"], "", "$100 to $10,000", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/c", some 4⟩, [⟨.penalty, "motor carrier or railroad", "pay civil penalty", ["fails to obey departmental order"], ["penalty otherwise provided by law"], "", "$100 to $10,000", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/d", some 5⟩, [⟨.penalty, "motor carrier or railroad", "pay civil penalty", ["fails to obey court judgment"], ["penalty otherwise provided by law"], "", "$100 to $10,000", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 6⟩, [⟨.penalty, "violator of ORS 823.029", "civil penalty for each offense", [], [], "after final order", "at least $1,000", "", [], ""⟩,
        ⟨.penalty, "motor carrier or railroad", "recoverable penalty for each offense", ["officer or employee obeyed instructions"], [], "", "$500 to $1,000", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4", some 7⟩, [⟨.penalty, "violator of ORS 823.029", "Class A violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "5", some 8⟩, [⟨.penalty, "violator of ORS 823.051", "Class C misdemeanor", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "motor carrier or railroad", "forfeiture for each offense", ["knowingly permits ORS 823.051 violation"], [], "", "not more than $1,000", "", [], ""⟩], true⟩,
    ⟨⟨x30, "6", some 9⟩, [⟨.effect, "act of officer or agent", "deemed act of carrier or railroad", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "penalty provision for carrier", "applies to any other person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "7", some 10⟩, [⟨.appropriation, "collected penalties or forfeitures", "paid to General Fund and credited", [], ["ORS 824.019", "825.326", "aggrieved party"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "8", some 11⟩, [⟨.penalty, "violator of ORS 823.105", "civil penalty for each offense", [], [], "after final order", "not more than $5,000", "", [], ""⟩], true⟩,
    ⟨⟨x30, "9", some 12⟩, [⟨.penalty, "violator of ORS 823.105", "specific fine violation", [], [], "", "fine not more than $5,000", "", [], ""⟩], true⟩,
    ⟨⟨x30, "10", some 13⟩, [⟨.procedure, "Department of Transportation", "impose civil penalties under ORS 183.745", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def all : List Coverage := [c_s823_005, c_s823_007, c_s823_009, c_s823_011, c_s823_012, c_s823_013, c_s823_015, c_s823_021, c_s823_023, c_s823_025, c_s823_027, c_s823_029, c_s823_031, c_s823_033, c_s823_035, c_s823_037, c_s823_051, c_s823_061, c_s823_063, c_s823_071, c_s823_073, c_s823_075, c_s823_081, c_s823_083, c_s823_085, c_s823_087, c_s823_101, c_s823_103, c_s823_105, c_s823_107, c_s823_991]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s823_005, c_s823_007, c_s823_009, c_s823_011, c_s823_012, c_s823_013, c_s823_015, c_s823_021, c_s823_023, c_s823_025, c_s823_027, c_s823_029, c_s823_031, c_s823_033, c_s823_035, c_s823_037, c_s823_051, c_s823_061, c_s823_063, c_s823_071, c_s823_073, c_s823_075, c_s823_081, c_s823_083, c_s823_085, c_s823_087, c_s823_101, c_s823_103, c_s823_105, c_s823_107, c_s823_991].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T823.N0
