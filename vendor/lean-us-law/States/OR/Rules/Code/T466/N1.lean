import UsLaw.Kernel.Norm
import States.OR.Code.T466.S0

namespace States.OR.Rules.Code.T466.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T466.«s466.795»
noncomputable abbrev x1 : Sec := States.OR.Code.T466.«s466.800»
noncomputable abbrev x2 : Sec := States.OR.Code.T466.«s466.805»
noncomputable abbrev x3 : Sec := States.OR.Code.T466.«s466.810»
noncomputable abbrev x4 : Sec := States.OR.Code.T466.«s466.815»
noncomputable abbrev x5 : Sec := States.OR.Code.T466.«s466.820»
noncomputable abbrev x6 : Sec := States.OR.Code.T466.«s466.825»
noncomputable abbrev x7 : Sec := States.OR.Code.T466.«s466.830»
noncomputable abbrev x8 : Sec := States.OR.Code.T466.«s466.835»
noncomputable abbrev x9 : Sec := States.OR.Code.T466.«s466.837»
noncomputable abbrev x10 : Sec := States.OR.Code.T466.«s466.840»
noncomputable abbrev x11 : Sec := States.OR.Code.T466.«s466.845»
noncomputable abbrev x12 : Sec := States.OR.Code.T466.«s466.858»
noncomputable abbrev x13 : Sec := States.OR.Code.T466.«s466.862»
noncomputable abbrev x14 : Sec := States.OR.Code.T466.«s466.868»
noncomputable abbrev x15 : Sec := States.OR.Code.T466.«s466.872»
noncomputable abbrev x16 : Sec := States.OR.Code.T466.«s466.878»
noncomputable abbrev x17 : Sec := States.OR.Code.T466.«s466.882»
noncomputable abbrev x18 : Sec := States.OR.Code.T466.«s466.901»
noncomputable abbrev x19 : Sec := States.OR.Code.T466.«s466.903»
noncomputable abbrev x20 : Sec := States.OR.Code.T466.«s466.905»
noncomputable abbrev x21 : Sec := States.OR.Code.T466.«s466.907»
noncomputable abbrev x22 : Sec := States.OR.Code.T466.«s466.910»
noncomputable abbrev x23 : Sec := States.OR.Code.T466.«s466.913»
noncomputable abbrev x24 : Sec := States.OR.Code.T466.«s466.915»
noncomputable abbrev x25 : Sec := States.OR.Code.T466.«s466.917»
noncomputable abbrev x26 : Sec := States.OR.Code.T466.«s466.920»
noncomputable abbrev x27 : Sec := States.OR.Code.T466.«s466.930»
noncomputable abbrev x28 : Sec := States.OR.Code.T466.«s466.935»
noncomputable abbrev x29 : Sec := States.OR.Code.T466.«s466.990»
noncomputable abbrev x30 : Sec := States.OR.Code.T466.«s466.992»
noncomputable abbrev x31 : Sec := States.OR.Code.T466.«s466.994»
noncomputable abbrev x32 : Sec := States.OR.Code.T466.«s466.995»

noncomputable def c_s466_795 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.establishment, "State Treasury", "Underground Storage Tank Insurance Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.appropriation, "Underground Storage Tank Insurance Fund", "credited with transfers from Compliance Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.power, "State Treasurer", "invest and reinvest moneys in fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.appropriation, "Department of Environmental Quality", "fund moneys continuously appropriated", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [], true⟩,
    ⟨⟨x0, "5/a", some 5⟩, [⟨.appropriation, "Department of Environmental Quality", "use fund for insurance premium copayments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/b", some 6⟩, [⟨.appropriation, "Department of Environmental Quality", "use fund for administration costs", [], [], "", "up to 5% collected", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s466_800 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.right, "public", "inspect and copy records and reports", [], ["subsection (2)", "at requester's expense"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.effect, "records, reports or information", "available to public", [], ["classified confidential by director"], "", "", "", [], ""⟩,
        ⟨.duty, "director", "classify trade secret records as confidential", ["showing satisfactory to director"], [], "", "", "", [], ""⟩,
        ⟨.permission, "Department of Environmental Quality", "disclose confidential records to authorized personnel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.duty, "state", "make records available to EPA on request", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "state", "make confidentiality claim to EPA", ["submitted under confidentiality claim"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Environmental Protection Agency", "treat records as confidential under federal law", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s466_805 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.power, "DEQ employee or authorized representative", "enter establishments or sites at reasonable times", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.power, "DEQ employee or authorized representative", "inspect and obtain regulated substance samples", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c", some 3⟩, [⟨.power, "DEQ employee or authorized representative", "conduct investigation of tank, equipment, surrounding area", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 4⟩, [⟨.power, "Department of Environmental Quality", "obtain warrant or subpoena", ["person refuses compliance"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s466_810 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.power, "Department of Environmental Quality", "investigate UST on reasonable cause of noncompliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.power, "Department of Environmental Quality", "make findings and issue protective orders", ["after UST investigation", "without hearing"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [], true⟩,
    ⟨⟨x3, "3/a", some 3⟩, [⟨.power, "Department of Environmental Quality", "require changes in operation or procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/b", some 4⟩, [⟨.power, "Department of Environmental Quality", "require owner or operator permit compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/c", some 5⟩, [⟨.power, "Department of Environmental Quality", "require compliance with order schedule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/d", some 6⟩, [⟨.power, "Department of Environmental Quality", "require any other actions considered necessary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 7⟩, [⟨.power, "Department of Environmental Quality", "decommission UST or contract for decommissioning", ["after issuing order"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 8⟩, [⟨.duty, "Department of Environmental Quality", "serve certified order copy on permittee", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "order", "takes effect 20 days after issuance", [], ["permittee requests hearing within 20 days"], "", "", "", [], ""⟩,
        ⟨.right, "permittee", "request hearing in writing within 20 days", [], [], "within 20 days after issuance", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "6", some 9⟩, [⟨.procedure, "commission", "conduct hearings under ORS chapter 183", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7", some 10⟩, [⟨.power, "Department of Environmental Quality", "institute judicial enforcement actions without hearing", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s466_815 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.power, "Environmental Quality Commission", "require financial responsibility for corrective action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.power, "Environmental Quality Commission", "require financial responsibility for bodily injury", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/c", some 3⟩, [⟨.power, "Environmental Quality Commission", "require financial responsibility for department expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 4⟩, [⟨.permission, "owner or permittee", "satisfy financial responsibility by insurance, bond, other", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Environmental Quality Commission", "specify policy or contractual terms by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 5⟩, [⟨.right, "claimant", "assert claim directly against guarantor", ["owner or permittee bankrupt or outside jurisdiction"], [], "", "", "", [], ""⟩,
        ⟨.right, "guarantor", "invoke rights and defenses of owner, permittee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 6⟩, [⟨.effect, "total liability of guarantor", "limited to aggregate amount provided as evidence", [], ["bad faith or CERCLA liability"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 7⟩, [⟨.permission, "Department of Environmental Quality", "use fee-financed programs to satisfy requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6", some 8⟩, [⟨.prohibition, "Environmental Quality Commission", "adopt financial responsibility rule before legislative review", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s466_820 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "owner and permittee", "reimburse DEQ for investigation costs", ["found in violation", "excluding administration"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "owner and permittee", "pay reimbursed costs within 15 days", [], [], "15 days after appeal or decision", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.duty, "Attorney General", "bring action to recover department costs", ["costs not paid within time provided"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.power, "commission or court", "award treble damages for investigation expenses", ["found in violation"], [], "", "three times DEQ expenses", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 4⟩, [⟨.procedure, "Department of Environmental Quality", "deposit reimbursed moneys into State Treasury", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Department of Environmental Quality", "continuously appropriated reimbursed moneys", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s466_825 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.effect, "owner and permittee of leaking tank", "strictly liable for nonleaking tank investigation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s466_830 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.power, "Department of Environmental Quality", "order tank operation halted without hearing", ["clear and immediate danger suspected"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.duty, "Department of Environmental Quality", "petition circuit court for equitable relief", [], [], "within 24 hours after order served", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s466_835 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.effect, "compliance costs, penalties and damages", "constitute lien on real and personal property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "Department of Environmental Quality", "file real property lien with county recorder", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Environmental Quality", "file personal property lien with Secretary of State", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/a", some 2⟩, [⟨.procedure, "lien claim", "contain statement of demand", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b", some 3⟩, [⟨.procedure, "lien claim", "contain name of liable person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/c", some 4⟩, [⟨.procedure, "lien claim", "contain sufficient description of property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/d", some 5⟩, [⟨.procedure, "lien claim", "contain statement of failure to conduct compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 6⟩, [⟨.procedure, "Department of Environmental Quality", "foreclose lien by suit in circuit court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 7⟩, [⟨.right, "state", "bring action to recover costs and damages", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s466_837 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "Environmental Quality Commission", "adopt rules for noncompliance penalties program", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Environmental Quality", "form advisory committee to assist commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.effect, "permittee participation in program", "voluntary", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "participating permittee", "accept penalty as final order; waive appeal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.penalty, "participating permittee", "assessed penalty between $50 and $500", [], [], "", "$50 to $500 per violation", "", [], ""⟩,
        ⟨.penalty, "participating permittee", "aggregate penalties capped at $1,500", [], [], "", "max $1,500 per inspection date", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 3⟩, [⟨.procedure, "Department of Environmental Quality", "deposit collected penalties into State Treasury", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Department of Environmental Quality", "continuously appropriated collected fees", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s466_840 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.purpose, "Legislative Assembly", "state legislative findings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "state necessity of upgrading underground storage tanks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.purpose, "Legislative Assembly", "state cleanup costs exceed owner financial capacity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.purpose, "Legislative Assembly", "state motor vehicle fuel availability creates employment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 3⟩, [], true⟩,
    ⟨⟨x10, "4/a", some 4⟩, [⟨.purpose, "Legislative Assembly", "insure funding and support of remedial action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4/b", some 5⟩, [⟨.purpose, "Legislative Assembly", "prevent local taxes or fees on soil", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s466_845 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.power, "Environmental Quality Commission", "accept and expend public or private moneys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.procedure, "Environmental Quality Commission", "deposit received moneys into Compliance Fund", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Environmental Quality Commission", "expend moneys according to applicable terms", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s466_858 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "Environmental Quality Commission", "adopt heating oil tank program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [], true⟩,
    ⟨⟨x12, "2/a", some 2⟩, [⟨.procedure, "program", "include procedure to license tank service providers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/b", some 3⟩, [⟨.procedure, "program", "include educational pamphlet on tank decommissioning", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/c", some 4⟩, [⟨.procedure, "program", "include certification program for voluntary decommissioning", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s466_862 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.prohibition, "any person", "perform heating oil tank services without license", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s466_868 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], true⟩,
    ⟨⟨x14, "1/a", some 1⟩, [⟨.duty, "license applicant", "provide adequate certificate of insurance to department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/b", some 2⟩, [⟨.duty, "license applicant", "provide summary of completed projects to department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/c", some 3⟩, [⟨.duty, "license applicant", "provide demonstration of ability for individual license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/d", some 4⟩, [⟨.duty, "license applicant", "provide any other departmentally required information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x14, "1/e/A", some 6⟩, [⟨.duty, "business applicant", "pay $1,000 annual license fee", [], [], "", "$1,000", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/e/B", some 7⟩, [⟨.duty, "business applicant", "pay $100 fee per supervisory employee", [], [], "", "$100", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 8⟩, [⟨.duty, "department", "maintain registry of licensed persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 9⟩, [⟨.power, "department", "revoke heating oil tank service license", [], [], "", "", "ORS chapter 183", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s466_872 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], true⟩,
    ⟨⟨x15, "1/a", some 1⟩, [⟨.duty, "department", "include inspection process in certification requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/b", some 2⟩, [⟨.duty, "department", "include specific submission information for certification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/c", some 3⟩, [⟨.duty, "department", "include provisions allowing certification rejection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/d", some 4⟩, [⟨.duty, "department", "include provisions requiring additional decommissioning information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 5⟩, [⟨.procedure, "person requesting decommissioning certification", "file request with department with $100 fee", [], [], "", "$100", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 6⟩, [], true⟩,
    ⟨⟨x15, "3/a", some 7⟩, [⟨.procedure, "person requesting corrective action certification", "file simple corrective action request with fee", [], [], "", "$250", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/b", some 8⟩, [⟨.procedure, "person requesting corrective action certification", "file intermediate corrective action request with fee", [], [], "", "$350", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3/c", some 9⟩, [⟨.procedure, "person requesting corrective action certification", "file complex corrective action request with fee", [], [], "", "$450", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s466_878 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [⟨.duty, "property owner", "ensure underground tank emptied and oil managed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b", some 2⟩, [⟨.duty, "property owner", "leave vent line in place", ["tank not decommissioned"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/c", some 3⟩, [⟨.duty, "heating equipment installer", "advise owner regarding disconnection and decommissioning", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 4⟩, [⟨.duty, "real property seller", "ensure abandoned tank emptied and provide documentation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s466_882 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.power, "Environmental Quality Commission", "adopt rules for ORS 466.858 to 466.878", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "Environmental Quality Commission", "include voluntary decommissioning certification process", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.duty, "Environmental Quality Commission", "include submission requirements for corrective action approval", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 2⟩, [⟨.duty, "Environmental Quality Commission", "include rules defining corrective action categories", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 3⟩, [⟨.duty, "Environmental Quality Commission", "include requirements for decommissioning approval", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5", some 4⟩, [⟨.duty, "Environmental Quality Commission", "include standards defining adequate tank decommissioning", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6", some 5⟩, [⟨.duty, "Environmental Quality Commission", "include approval requirements for pre-1999 decommissionings", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s466_901 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.other, "person", "interpret terms for ORS 466.901 to 466.915", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1", some 0⟩, [⟨.definition, "Commission", "Environmental Quality Commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.definition, "Corrective action", "remedial action protecting health or environment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/a", some 2⟩, [⟨.definition, "Corrective action", "prevention, abatement or monitoring of fuel threat", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/b", some 3⟩, [⟨.definition, "Corrective action", "transport, storage, treatment or disposal of fuel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 4⟩, [⟨.definition, "Department", "Department of Environmental Quality", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 5⟩, [⟨.definition, "Facility", "fuel tanks and connected pipes at site", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5", some 6⟩, [⟨.definition, "Fuel tank", "underground storage tank containing fuel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "6", some 7⟩, [⟨.definition, "Investigation", "monitoring, surveying, testing or information gathering", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "7", some 8⟩, [⟨.definition, "Owner", "owner of fuel tank", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "8", some 9⟩, [⟨.definition, "Port", "port per ORS 777.005 including airport", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "9", some 10⟩, [⟨.definition, "Release", "unauthorized discharge of fuel into environment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "10", some 11⟩, [⟨.definition, "Stage I vapor collection system", "system displacing vapors into vapor-tight system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "11", some 12⟩, [⟨.definition, "Stage II vapor collection system", "system transferring at least 90 percent vapors", [], [], "", "90 percent", "", [], ""⟩], true⟩,
    ⟨⟨x18, "12", some 13⟩, [⟨.definition, "Waters of the state", "meaning given in ORS 468B.005", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s466_903 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.duty, "department", "conduct financial assistance program for fuel tanks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.procedure, "financial assistance applicant", "submit application to bring facility into compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.duty, "financial assistance applicant", "sign consent agreement with department", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "require non-capital facility management in consent agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 3⟩, [], true⟩,
    ⟨⟨x19, "4/a", some 4⟩, [⟨.exemption, "eligible applicant", "not subject to specified enforcement actions", [], [], "on or before December 22, 1998", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4/b", some 5⟩, [⟨.exemption, "eligible applicant", "not subject to specified enforcement actions", [], [], "on or before December 22, 1998", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "5", some 6⟩, [⟨.power, "department", "establish construction schedule for assistance projects", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "consult applicant if adjusting schedule", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "department", "applicant assistance not adversely affected by adjustment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6", some 7⟩, [⟨.duty, "port not applying", "comply with technical and financial requirements", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "port receiving assistance", "comply with requirements within 60 days", [], [], "within 60 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "7", some 8⟩, [], true⟩,
    ⟨⟨x19, "7/a", some 9⟩, [⟨.duty, "financial assistance applicant", "hold valid underground storage tank permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "7/b", some 10⟩, [⟨.duty, "financial assistance applicant", "pay all annual compliance fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "7/c", some 11⟩, [⟨.duty, "financial assistance applicant", "take corrective action for imminent hazard", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "7/d", some 12⟩, [⟨.duty, "financial assistance applicant", "conduct closure operations per commission rules", ["applicant closes fuel tank facility"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s466_905 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.right, "port", "eligible for fuel tank financial assistance", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "port", "use financial assistance for specified facility upgrades", [], [], "", "", "", [], ""⟩,
        ⟨.right, "port", "eligible for assistance for each facility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.right, "qualifying port", "eligible for essential services grant", [], [], "", "up to 75%, max $75,000", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.duty, "grant applicant", "be sole supplier of fuel for port", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s466_907 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.power, "Environmental Quality Commission", "adopt rules for financial assistance program", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Environmental Quality", "rely on existing commission assistance rules", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s466_910 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.power, "Environmental Quality Commission", "accept and expend program moneys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.duty, "Environmental Quality Commission", "deposit received moneys in designated fund", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s466_913 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.establishment, "Fuel Tank Compliance and Corrective Action Fund", "established separate from General Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [], true⟩,
    ⟨⟨x23, "2/a", some 2⟩, [⟨.appropriation, "State Treasury", "credit recovered corrective action moneys to fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/b", some 3⟩, [⟨.appropriation, "State Treasury", "credit Administrative Services Fund allocations to fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/c", some 4⟩, [⟨.appropriation, "State Treasury", "credit recovered penalties or damages to fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/d", some 5⟩, [⟨.appropriation, "State Treasury", "credit moneys received under ORS 466.910", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 6⟩, [⟨.power, "State Treasurer", "invest and reinvest moneys in fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 7⟩, [⟨.appropriation, "Department of Environmental Quality", "continuously appropriated moneys in fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5", some 8⟩, [⟨.permission, "Department of Environmental Quality", "use fund for essential services grant program", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s466_915 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.power, "Department of Environmental Quality", "enter grant management MOU with designated agencies", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s466_917 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.duty, "Director of Transportation", "give priority to specified grant recipients", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1", some 0⟩, [⟨.duty, "priority applicant", "meet financial assistance eligibility requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.duty, "priority applicant", "be recipient of specified fuel tank grant", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s466_920 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.duty, "State Marine Board", "give priority to specified grant recipients", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1", some 0⟩, [⟨.duty, "priority applicant", "meet eligibility requirements for fund distribution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.duty, "priority applicant", "be recipient of specified fuel tank grant", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s466_930 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [], true⟩,
    ⟨⟨x27, "1/a", some 1⟩, [⟨.definition, "Dry cleaning facility", "state facility dry cleaning for general public", [], ["military base", "penal institution"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/a/A", some 2⟩, [], true⟩,
    ⟨⟨x27, "1/a/B", some 3⟩, [], true⟩,
    ⟨⟨x27, "1/b", some 4⟩, [⟨.definition, "Dry cleaning solvent", "nonaqueous solvent used for cleaning fabrics", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/c", some 5⟩, [⟨.definition, "N-propyl bromide", "substance known as nPB or CAS 106-94-5", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/d", some 6⟩, [⟨.definition, "Perchloroethylene", "substance known as perc or CAS 127-18-4", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 7⟩, [⟨.prohibition, "person", "use perchloroethylene or n-propyl bromide as solvent", [], [], "", "", "Oregon", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 8⟩, [⟨.power, "Environmental Quality Commission", "adopt rules enforcing section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s466_935 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.power, "Department of Environmental Quality", "enter and inspect dry cleaning facility", [], [], "at any reasonable time", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.power, "Department of Environmental Quality", "require dry cleaning facility information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 2⟩, [⟨.power, "Department of Environmental Quality", "inspect and copy dry cleaning facility records", [], [], "at any reasonable time", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "4", some 3⟩, [⟨.power, "Department of Environmental Quality", "institute enforcement actions without prior administrative notice", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s466_990 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.penalty, "violator of hazardous waste provisions", "civil penalty up to $25,000 daily", [], [], "", "max $25,000 per day", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.procedure, "department", "impose penalty under ORS 468.135", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 2⟩, [⟨.penalty, "violator of ORS 466.605 to 466.680", "civil penalty up to $25,000 daily", [], [], "", "max $25,000 per day", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 3⟩, [⟨.procedure, "department", "impose penalty under ORS 468.135 into fund", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s466_992 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.penalty, "custodian of hazardous waste", "civil penalty for destruction of wildlife", [], [], "", "", "ORS 496.705", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.effect, "civil penalty", "in addition to other penalties", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s466_994 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.penalty, "violator of UST regulations", "civil penalty up to $25,000 daily", [], [], "", "max $25,000 per day", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.effect, "continuing violation", "each day deemed separate and distinct offense", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 2⟩, [⟨.procedure, "department", "impose civil penalty under ORS 468.135 into fund", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s466_995 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.effect, "penalties in section", "in addition to other specified remedies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [⟨.penalty, "violator of ORS 466.605 to 466.680", "Class A misdemeanor; fine up to $25,000", [], [], "", "max $25,000 per day", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3", some 2⟩, [⟨.penalty, "knowing violator of UST regulations", "Class A misdemeanor; fine up to $25,000", [], [], "", "max $25,000 per day", "", [], ""⟩], true⟩,
    ⟨⟨x32, "4", some 3⟩, [⟨.penalty, "knowing violator of cleanup provisions", "Class A misdemeanor; fine up to $25,000", [], [], "", "max $25,000 per day", "", [], ""⟩], true⟩,
    ⟨⟨x32, "5", some 4⟩, [⟨.duty, "convicted corporation", "pay fine provided under this section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def all : List Coverage := [c_s466_795, c_s466_800, c_s466_805, c_s466_810, c_s466_815, c_s466_820, c_s466_825, c_s466_830, c_s466_835, c_s466_837, c_s466_840, c_s466_845, c_s466_858, c_s466_862, c_s466_868, c_s466_872, c_s466_878, c_s466_882, c_s466_901, c_s466_903, c_s466_905, c_s466_907, c_s466_910, c_s466_913, c_s466_915, c_s466_917, c_s466_920, c_s466_930, c_s466_935, c_s466_990, c_s466_992, c_s466_994, c_s466_995]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s466_795, c_s466_800, c_s466_805, c_s466_810, c_s466_815, c_s466_820, c_s466_825, c_s466_830, c_s466_835, c_s466_837, c_s466_840, c_s466_845, c_s466_858, c_s466_862, c_s466_868, c_s466_872, c_s466_878, c_s466_882, c_s466_901, c_s466_903, c_s466_905, c_s466_907, c_s466_910, c_s466_913, c_s466_915, c_s466_917, c_s466_920, c_s466_930, c_s466_935, c_s466_990, c_s466_992, c_s466_994, c_s466_995].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T466.N1
