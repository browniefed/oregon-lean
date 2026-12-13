import UsLaw.Kernel.Norm
import States.OR.Code.T596.S0

namespace States.OR.Rules.Code.T596.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T596.«s596.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T596.«s596.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T596.«s596.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T596.«s596.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T596.«s596.050»
noncomputable abbrev x5 : Sec := States.OR.Code.T596.«s596.060»
noncomputable abbrev x6 : Sec := States.OR.Code.T596.«s596.065»
noncomputable abbrev x7 : Sec := States.OR.Code.T596.«s596.075»
noncomputable abbrev x8 : Sec := States.OR.Code.T596.«s596.095»
noncomputable abbrev x9 : Sec := States.OR.Code.T596.«s596.100»
noncomputable abbrev x10 : Sec := States.OR.Code.T596.«s596.105»
noncomputable abbrev x11 : Sec := States.OR.Code.T596.«s596.210»
noncomputable abbrev x12 : Sec := States.OR.Code.T596.«s596.220»
noncomputable abbrev x13 : Sec := States.OR.Code.T596.«s596.225»
noncomputable abbrev x14 : Sec := States.OR.Code.T596.«s596.230»
noncomputable abbrev x15 : Sec := States.OR.Code.T596.«s596.250»
noncomputable abbrev x16 : Sec := States.OR.Code.T596.«s596.260»
noncomputable abbrev x17 : Sec := States.OR.Code.T596.«s596.262»
noncomputable abbrev x18 : Sec := States.OR.Code.T596.«s596.311»
noncomputable abbrev x19 : Sec := States.OR.Code.T596.«s596.321»
noncomputable abbrev x20 : Sec := States.OR.Code.T596.«s596.331»
noncomputable abbrev x21 : Sec := States.OR.Code.T596.«s596.341»
noncomputable abbrev x22 : Sec := States.OR.Code.T596.«s596.343»
noncomputable abbrev x23 : Sec := States.OR.Code.T596.«s596.346»
noncomputable abbrev x24 : Sec := States.OR.Code.T596.«s596.351»
noncomputable abbrev x25 : Sec := States.OR.Code.T596.«s596.355»
noncomputable abbrev x26 : Sec := States.OR.Code.T596.«s596.361»
noncomputable abbrev x27 : Sec := States.OR.Code.T596.«s596.371»
noncomputable abbrev x28 : Sec := States.OR.Code.T596.«s596.388»
noncomputable abbrev x29 : Sec := States.OR.Code.T596.«s596.392»
noncomputable abbrev x30 : Sec := States.OR.Code.T596.«s596.393»
noncomputable abbrev x31 : Sec := States.OR.Code.T596.«s596.394»
noncomputable abbrev x32 : Sec := States.OR.Code.T596.«s596.396»
noncomputable abbrev x33 : Sec := States.OR.Code.T596.«s596.402»
noncomputable abbrev x34 : Sec := States.OR.Code.T596.«s596.404»
noncomputable abbrev x35 : Sec := States.OR.Code.T596.«s596.406»
noncomputable abbrev x36 : Sec := States.OR.Code.T596.«s596.412»
noncomputable abbrev x37 : Sec := States.OR.Code.T596.«s596.416»
noncomputable abbrev x38 : Sec := States.OR.Code.T596.«s596.460»
noncomputable abbrev x39 : Sec := States.OR.Code.T596.«s596.470»
noncomputable abbrev x40 : Sec := States.OR.Code.T596.«s596.615»
noncomputable abbrev x41 : Sec := States.OR.Code.T596.«s596.620»
noncomputable abbrev x42 : Sec := States.OR.Code.T596.«s596.625»
noncomputable abbrev x43 : Sec := States.OR.Code.T596.«s596.640»
noncomputable abbrev x44 : Sec := States.OR.Code.T596.«s596.650»
noncomputable abbrev x45 : Sec := States.OR.Code.T596.«s596.660»
noncomputable abbrev x46 : Sec := States.OR.Code.T596.«s596.671»
noncomputable abbrev x47 : Sec := States.OR.Code.T596.«s596.681»
noncomputable abbrev x48 : Sec := States.OR.Code.T596.«s596.990»
noncomputable abbrev x49 : Sec := States.OR.Code.T596.«s596.995»

noncomputable def c_s596_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Department", "State Department of Agriculture", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Disease", "communicable livestock disease transmissible to animals/humans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "Livestock", "specified animals including domesticated fowl and fur-bearers", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s596_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.duty, "department", "exercise sanitary and disease control supervision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.duty, "department", "take necessary measures to control diseases", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "prevent entry of contagious disease agents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/c", some 3⟩, [⟨.duty, "department", "prohibit sale/use of dangerous products", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 4⟩, [⟨.effect, "breeding specified animals", "agricultural pursuit", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "specified animals raised in captivity", "deemed domesticated fur-bearing animals or fowl", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "specified animals raised in captivity", "exempt from state game laws", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "other captive animals", "subject to chapter for disease control", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 5⟩, [⟨.power, "department", "assist governmental body in performing duties", ["at request of governmental body"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s596_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.establishment, "department", "official Oregon agency for national poultry plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.appropriation, "department", "deposit fees into Agriculture Service Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "plan fees", "continuously appropriated to department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.right, "department", "maintain civil action for unpaid fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.effect, "nonpayment or noncompliance", "suspends right to participate", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "send certified mail suspension notice", [], [], "15 days prior to suspension", "", "", [], ""⟩,
        ⟨.right, "participant", "present compliance info; receive immediate hearing", [], [], "prior to effective date", "", "", [], ""⟩,
        ⟨.effect, "suspension order", "effective as provided in order", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s596_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.power, "Director of Agriculture", "enter into disease control cooperative agreements", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Director of Agriculture", "receive and expend cooperative agreement funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.power, "federal veterinary personnel", "full power of deputy state veterinarian", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "federal veterinary personnel", "entitled to pay from this state", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s596_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.power, "named entities", "produce bacteriological or biological products", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "experiment station or college", "produce and furnish products at cost", ["furnishing directly to department"], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "pay cost out of available funds", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "sale proceeds", "continuously appropriated for making such products", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s596_060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.power, "department personnel", "call upon peace officer for assistance", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "peace officer", "give requested assistance", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s596_065 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1/a", some 1⟩, [⟨.effect, "Brucella and Hog Cholera vaccines", "deemed hazard to livestock health", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/a/A", some 2⟩, [], true⟩,
    ⟨⟨x6, "1/a/B", some 3⟩, [], true⟩,
    ⟨⟨x6, "1/a/C", some 4⟩, [], true⟩,
    ⟨⟨x6, "1/b", some 5⟩, [⟨.power, "department", "enact rules listing additional hazardous biologics", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/c", some 6⟩, [⟨.duty, "authorized veterinarians", "may only use Brucella Abortus Antigen", [], [], "", "", "programs approved by State Veterinarian", [], ""⟩], true⟩,
    ⟨⟨x6, "1/d", some 7⟩, [⟨.duty, "animal health laboratory personnel", "may only use Equine Infectious Anemia", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 8⟩, [], true⟩,
    ⟨⟨x6, "2/a", some 9⟩, [⟨.duty, "department", "consider possibility of disease dissemination", [], [], "", "", "when establishing hazardous list", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b", some 10⟩, [⟨.duty, "department", "consider known effectiveness of biologics", [], [], "", "", "when establishing hazardous list", [], ""⟩], true⟩,
    ⟨⟨x6, "2/c", some 11⟩, [⟨.duty, "department", "consider alternative lesser hazard vaccines", [], [], "", "", "when establishing hazardous list", [], ""⟩], true⟩,
    ⟨⟨x6, "2/d", some 12⟩, [⟨.duty, "department", "consider presence and extent of disease", [], [], "", "", "when establishing hazardous list", [], ""⟩], true⟩,
    ⟨⟨x6, "2/e", some 13⟩, [⟨.duty, "department", "consider any other hazard factors", [], [], "", "", "when establishing hazardous list", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 14⟩, [], true⟩,
    ⟨⟨x6, "3/a", some 15⟩, [⟨.power, "department", "authorize prohibited biologics by written permit", [], [], "", "", "to qualified veterinary practitioners", [], ""⟩], true⟩,
    ⟨⟨x6, "3/b", some 16⟩, [⟨.power, "department", "authorize prohibited biologics by written permit", [], [], "", "", "to recognized research agencies", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s596_075 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.prohibition, "any person", "use, sell, or distribute hazardous biologics", [], ["ORS 596.065 (3)"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s596_095 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], true⟩,
    ⟨⟨x8, "1", some 0⟩, [⟨.definition, "Animal remedy", "product to prevent cure or enhance health", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.definition, "Department", "State Department of Agriculture", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.definition, "Pharmaceutical", "product prescribed for disease treatment/prevention", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 3⟩, [⟨.definition, "Veterinary biologic", "biologic product used for veterinary purposes", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s596_100 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.prohibition, "any person", "sell or deliver unregistered veterinary product", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "FIFRA registered products", "exempt from registration under this section", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "brand manufacturer", "register products annually with department", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "multi-product manufacturer", "register products on one application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.procedure, "applicant", "apply on department forms with fee", [], [], "annually by July 1", "up to $150 per product", "", [], ""⟩,
        ⟨.duty, "applicant", "submit list of marketed veterinary products", [], [], "annually by July 1", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.appropriation, "department", "deposit fees into Agriculture Service Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "registration fees", "continuously appropriated to enforce specified chapters", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s596_105 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [], true⟩,
    ⟨⟨x10, "1", some 0⟩, [⟨.power, "department", "adopt rules exempting non-veterinary products", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.power, "department", "adopt rules exempting compounded remedies", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s596_210 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.establishment, "office of State Veterinarian", "created within State Department of Agriculture", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director of Agriculture", "appoint State Veterinarian", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "State Veterinarian", "chief livestock sanitary official of state", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "employ assistant state veterinarians", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.duty, "State and assistant veterinarians", "be graduates of accredited veterinary school", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s596_220 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.power, "department", "deputize veterinarians as deputy state veterinarians", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "deputy state veterinarians", "in unclassified service or contract personnel", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "applicant", "be licensed veterinarian or temporary permittee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.procedure, "applicant", "apply to department on department forms", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "appoint USDA Bureau veterinarians without requirements", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s596_225 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.power, "department", "contract with deputy state veterinarian", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "establish Veterinary Medical Fee Schedule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/a", some 1⟩, [⟨.effect, "Veterinary Medical Fee Schedule", "may include overtime fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b", some 2⟩, [⟨.effect, "Veterinary Medical Fee Schedule", "may include minimum or maximum fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/c", some 3⟩, [⟨.effect, "Veterinary Medical Fee Schedule", "may include periodic or service-specific fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/d", some 4⟩, [⟨.effect, "Veterinary Medical Fee Schedule", "may include per-call or per-animal fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/e", some 5⟩, [⟨.effect, "Veterinary Medical Fee Schedule", "may include special area fees", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "keep fees uniform as far practical", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 6⟩, [⟨.power, "department", "contract with employing entity for services", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "pay employing entity for contract services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 7⟩, [⟨.duty, "deputy state veterinarian", "furnish professional services under contract", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "department", "employ deputy state veterinarian as employee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/a", some 8⟩, [⟨.duty, "employing entity or self-employer", "make tax withholdings and payments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/b", some 9⟩, [⟨.duty, "employing entity or self-employer", "carry liability, compensation and other insurance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 10⟩, [], false⟩,
    ⟨⟨x13, "4/a", some 11⟩, [⟨.duty, "deputy state veterinarians", "comply with laws and department instructions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4/b", some 12⟩, [⟨.duty, "deputy state veterinarians", "complete and sign required forms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4/c", some 13⟩, [⟨.duty, "deputy state veterinarians", "be responsible for final work results", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 14⟩, [⟨.power, "contracting parties", "terminate contract by written notice", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s596_230 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "deputy state veterinarians", "assist department when requested by Veterinarian", [], [], "", "", "", [], ""⟩,
        ⟨.power, "deputy state veterinarians", "exercise powers of regular state veterinarians", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "deputy state veterinarians", "submit to direction of State Veterinarian", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.right, "deputy state veterinarians", "eligible for duties requiring a veterinarian", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s596_250 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.effect, "deputy state veterinarian appointment", "effective until resignation or revocation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/a", some 1⟩, [⟨.duty, "department", "revoke or suspend appointment", ["veterinary license revoked or suspended"], [], "", "", "", [], ""⟩,
        ⟨.right, "suspended deputy state veterinarian", "apply for reinstatement upon license reinstatement", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "department", "refuse reinstatement without good cause", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/b", some 2⟩, [⟨.duty, "department", "revoke or suspend appointment", ["unwarranted refusal of reasonable requests"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/c", some 3⟩, [⟨.duty, "department", "revoke or suspend appointment", ["withdrawal of surety"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/d", some 4⟩, [⟨.duty, "department", "revoke or suspend appointment", ["USDA terminates employment or removes veterinarian"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/e", some 5⟩, [⟨.duty, "department", "revoke or suspend appointment", ["failure to use reasonable diligence"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/e/A", some 6⟩, [], true⟩,
    ⟨⟨x15, "1/e/B", some 7⟩, [], true⟩,
    ⟨⟨x15, "1/f", some 8⟩, [⟨.duty, "department", "revoke or suspend appointment", ["fraudulent use of certificates"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/g", some 9⟩, [⟨.duty, "department", "revoke or suspend appointment", ["meat inspection neglect or misrepresentation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/h", some 10⟩, [⟨.duty, "department", "revoke or suspend appointment", ["misrepresentation of services rendered"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/i", some 11⟩, [⟨.duty, "department", "revoke or suspend appointment", ["failure to report livestock disease"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/j", some 12⟩, [⟨.duty, "department", "revoke or suspend appointment", ["unauthorized disposal of department materials"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/k", some 13⟩, [⟨.duty, "department", "revoke or suspend appointment", ["violation of ORS 596.075"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 14⟩, [⟨.duty, "department", "hold hearing before revoking appointment", [], ["revocation under specified subsections"], "", "", "", [], ""⟩,
        ⟨.duty, "department", "give written notice of revocation", ["revocation under specified subsections"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s596_260 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.definition, "veterinary technician", "meaning given in ORS 686.010", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.power, "department", "deputize veterinary technicians", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [⟨.procedure, "applicant", "apply on forms provided by department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 3⟩, [⟨.power, "department", "contract with deputy veterinary technician", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "establish Veterinary Technician Fee Schedule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/a", some 4⟩, [⟨.effect, "Veterinary Technician Fee Schedule", "may include overtime fees or rates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/b", some 5⟩, [⟨.effect, "Veterinary Technician Fee Schedule", "may include minimum or maximum fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/c", some 6⟩, [⟨.effect, "Veterinary Technician Fee Schedule", "may include periodic or service-specific amounts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/d", some 7⟩, [⟨.effect, "Veterinary Technician Fee Schedule", "may include per-call or per-animal fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/e", some 8⟩, [⟨.effect, "Veterinary Technician Fee Schedule", "may include special fees", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "keep fees uniform as far practical", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 9⟩, [⟨.power, "department", "contract with technician's employing entity", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "pay employing entity for contract services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "6", some 10⟩, [⟨.duty, "deputy state veterinary technicians", "assist department when requested", [], [], "", "", "", [], ""⟩,
        ⟨.power, "deputy state veterinary technicians", "exercise powers of regularly employed technicians", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "deputy state veterinary technicians", "submit to direction of State Veterinarian", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "7", some 11⟩, [⟨.effect, "appointment", "effective until resignation or revocation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s596_262 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.effect, "deputy state veterinary technician appointment", "effective until resignation, revocation or suspension", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/a", some 1⟩, [⟨.permission, "deputy state veterinary technician", "apply for appointment reinstatement", ["license reinstated"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "State Department of Agriculture", "refuse appointment reinstatement without good cause", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b", some 2⟩, [⟨.effect, "unwarranted refusal to perform duties", "cause for revocation or suspension", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/c", some 3⟩, [⟨.effect, "termination by USDA or removal from state", "cause for revocation or suspension", [], [], "", "", "technician employed by USDA", [], ""⟩], true⟩,
    ⟨⟨x17, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x17, "1/d/A", some 5⟩, [⟨.effect, "failure in diligence executing state law", "cause for revocation or suspension", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/d/B", some 6⟩, [⟨.effect, "failure in diligence under appointment", "cause for revocation or suspension", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/e", some 7⟩, [⟨.effect, "fraudulent use or misuse of forms", "cause for revocation or suspension", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/f", some 8⟩, [⟨.effect, "dilatory methods or neglect in meat inspection", "cause for revocation or suspension", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/g", some 9⟩, [⟨.effect, "misrepresentation of services rendered", "cause for revocation or suspension", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/h", some 10⟩, [⟨.effect, "failure to report or negligent handling", "cause for revocation or suspension", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/i", some 11⟩, [⟨.effect, "unauthorized sale or disposal of department property", "cause for revocation or suspension", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/j", some 12⟩, [⟨.effect, "violation of ORS 596.075", "cause for revocation or suspension", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 13⟩, [⟨.prohibition, "State Department of Agriculture", "revoke appointment without a hearing", [], ["revocation under (1)(a), (c), (j)"], "", "", "", [], ""⟩,
        ⟨.effect, "written notice of revocation", "sufficient for revocation", ["causes under (1)(a), (c), or (j)"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s596_311 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [⟨.permission, "deputy state veterinarians", "examine, test or treat livestock for fee", ["requested by owner or shipper"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [⟨.power, "deputy state veterinarians", "issue official health certificates", [], [], "", "", "department forms and rules", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 3⟩, [⟨.power, "assistant state veterinarians", "examine, test or treat livestock", ["deputy state veterinarian unavailable", "requested by owner or shipper"], [], "", "", "", [], ""⟩,
        ⟨.right, "State Department of Agriculture", "reasonable fee compensating service costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 4⟩, [⟨.duty, "State Department of Agriculture", "prepare, print, distribute health certificate forms", [], [], "", "", "without charge to deputy veterinarians", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 5⟩, [⟨.appropriation, "moneys received under section", "deposited in State Treasury; credited to fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Department of Agriculture Service Fund", "continuously appropriated to department for chapter", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s596_321 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], true⟩,
    ⟨⟨x19, "1/a", some 1⟩, [⟨.power, "State Department of Agriculture", "enact rules listing reportable livestock diseases", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b", some 2⟩, [⟨.power, "State Department of Agriculture", "enact rules on time, manner, reporting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/c", some 3⟩, [⟨.power, "State Department of Agriculture", "enact rules on brucellosis vaccination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 4⟩, [⟨.duty, "veterinary medicine practitioners", "report listed livestock disease immediately", [], [], "", "", "manner provided by rule", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s596_331 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.prohibition, "person", "sell or dispose of diseased livestock", [], ["to slaughterer/rendering plant", "quarantine order"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/a", some 1⟩, [⟨.exemption, "person", "dispose to slaughterer or rendering plant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/b", some 2⟩, [⟨.exemption, "person", "dispose pursuant to quarantine order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 3⟩, [⟨.prohibition, "person", "sell or dispose of quarantined animal parts", [], ["authorized by quarantine order"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s596_341 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.power, "State Department of Agriculture", "require testing, treatment, examination for entry", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Department of Agriculture", "require certificate of official or federal inspector", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.duty, "State Department of Agriculture", "require written permit for nonexempt animal entry", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/a", some 2⟩, [⟨.effect, "holding imported livestock pending testing", "condition of entry permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/b", some 3⟩, [⟨.effect, "disposing of diseased livestock under law", "condition of entry permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/c", some 4⟩, [⟨.effect, "complying with department rules", "condition of entry permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 5⟩, [⟨.power, "State Department of Agriculture", "exempt classes of animals from section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/a", some 6⟩, [⟨.exemption, "consigned livestock slaughtered within 8 days", "exempt from section requirements", [], [], "within 8 days after entry", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/b", some 7⟩, [⟨.exemption, "livestock in uninterrupted transit", "exempt from section requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/c", some 8⟩, [⟨.exemption, "livestock consigned to licensed Oregon auction", "exempt from section requirements", [], [], "", "", "approved veterinary inspection in force", [], ""⟩], true⟩,
    ⟨⟨x21, "3/d", some 9⟩, [⟨.exemption, "dogs, cats, caged birds in family vehicle", "exempt from section requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/e", some 10⟩, [⟨.exemption, "animals posing no disease threat", "exempt from section requirements", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s596_343 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.duty, "State Department of Agriculture", "examine or test entering sheep for virus", [], ["threat absent", "exempt under 596.341(3)"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s596_346 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.procedure, "applicant", "apply for permit on prescribed forms", [], [], "", "", "telegram or telephone if insufficient time", [], ""⟩,
        ⟨.prohibition, "person", "transport livestock into state without permit", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Department of Agriculture", "require document with permit numbers entered", [], [], "prior to shipment", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s596_351 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [], true⟩,
    ⟨⟨x24, "1", some 0⟩, [⟨.prohibition, "person", "knowingly import diseased or exposed livestock", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.prohibition, "person", "bring livestock without permit document", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [⟨.prohibition, "person", "fail to comply with permit conditions", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s596_355 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.prohibition, "person", "import livestock from quarantined area in violation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s596_361 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.power, "State Department of Agriculture", "summarily quarantine livestock imported in violation", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Department of Agriculture", "require testing before release from quarantine", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.duty, "person", "dispose of diseased imported livestock under law", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s596_371 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.duty, "owner or controller of livestock", "treat livestock for disease as prescribed", [], [], "within time prescribed in notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.power, "State Department of Agriculture", "treat livestock and cause its removal", ["person fails to comply with notice"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 2⟩, [⟨.prohibition, "person", "fail to treat owned or controlled livestock", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4", some 3⟩, [⟨.effect, "State Department of Agriculture", "has lien on treated livestock for value", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "State Department of Agriculture", "perfect and enforce lien under 87.216-87.346", [], ["notice timing and priority rules"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4/a", some 4⟩, [⟨.duty, "State Department of Agriculture", "file notice of claim with Secretary", [], [], "within 30 days of furnishing", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "include notice in financing statement index", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4/b", some 5⟩, [⟨.effect, "lien created under subsection", "has priority over all except tax liens", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "5", some 6⟩, [⟨.prohibition, "State Department of Agriculture", "charge expense or have lien for veterinarians", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s596_388 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.duty, "State Department of Agriculture", "investigate disease cases in livestock", ["necessary to control or eradicate disease"], [], "", "", "", [], ""⟩,
        ⟨.power, "employees or agents of department", "enter premises and vehicles to investigate", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s596_392 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [], true⟩,
    ⟨⟨x29, "1", some 0⟩, [⟨.power, "State Department of Agriculture", "order and compel destruction or treatment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.power, "State Department of Agriculture", "order and compel destruction of contaminated property", [], ["property can be adequately treated"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 2⟩, [⟨.power, "State Department of Agriculture", "order and compel disposal of destroyed carcasses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 3⟩, [⟨.power, "State Department of Agriculture", "order and compel summary quarantine and testing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "5", some 4⟩, [⟨.power, "State Department of Agriculture", "order and compel summary quarantine of premises", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "6", some 5⟩, [⟨.power, "State Department of Agriculture", "compel cleaning and disinfecting; prescribe methods", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s596_393 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.power, "authorized representative of department", "cause burning or burial of animal carcasses", ["animal disease emergency"], [], "", "", "", [], ""⟩,
        ⟨.duty, "authorized representative of department", "burn or bury at death or approved site", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "authorized representative of department", "dispose of carcasses under ORS 601.090 (7)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.duty, "State Department of Agriculture", "notify state health and environmental agencies", [], [], "before intended action", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 2⟩, [⟨.definition, "animal disease emergency", "disease occurrence with potentially serious economic implications", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s596_394 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.power, "State Department of Agriculture", "order summary quarantine of livestock and property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.duty, "State Department of Agriculture", "impose conditions for release of quarantined items", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 2⟩, [⟨.power, "State Department of Agriculture", "release quarantined livestock and property to USDA", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s596_396 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.effect, "quarantine duration", "period reasonably insuring disease transmission eliminated", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [⟨.duty, "owner or possessor", "pay expenses of cleaning, treatment, disinfecting", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s596_402 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [⟨.power, "State Department of Agriculture", "summarily quarantine area and restrict movement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [⟨.duty, "State Department of Agriculture", "give notice by newspaper publication and other", [], [], "within 7 days after quarantine", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 2⟩, [⟨.exemption, "quarantines under section", "exempt from ORS 561.510 to 561.560", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s596_404 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [⟨.power, "State Department of Agriculture", "seize parts or products of slaughtered livestock", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Department of Agriculture", "impose conditions upon release from seizure", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s596_406 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [⟨.duty, "State Department of Agriculture", "prescribe destruction methods and supervise destruction", [], [], "", "", "", [], ""⟩,
        ⟨.right, "owner of destroyed property", "receive indemnity as provided by law", [], ["imported livestock lacked permit"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s596_412 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [], true⟩,
    ⟨⟨x36, "1", some 0⟩, [⟨.duty, "State Department of Agriculture", "consider previous existence of disease", [], [], "", "", "exercising powers under 596.388-596.412", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 1⟩, [⟨.duty, "State Department of Agriculture", "consider federal government action", [], [], "", "", "exercising powers under 596.388-596.412", [], ""⟩], true⟩,
    ⟨⟨x36, "3", some 2⟩, [⟨.duty, "State Department of Agriculture", "consider economic consequences to citizens", [], [], "", "", "exercising powers under 596.388-596.412", [], ""⟩], true⟩,
    ⟨⟨x36, "4", some 3⟩, [⟨.duty, "State Department of Agriculture", "consider endemic or epidemic extent of disease", [], [], "", "", "exercising powers under 596.388-596.412", [], ""⟩], true⟩,
    ⟨⟨x36, "5", some 4⟩, [⟨.duty, "State Department of Agriculture", "consider adverse effects on other livestock", [], [], "", "", "exercising powers under 596.388-596.412", [], ""⟩], true⟩,
    ⟨⟨x36, "6", some 5⟩, [⟨.duty, "State Department of Agriculture", "consider other factors affecting livestock or public", [], [], "", "", "exercising powers under 596.388-596.412", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s596_416 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [⟨.power, "State Department of Agriculture", "apply to circuit court for compliance order", ["resistance or lack of cooperation met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 1⟩, [⟨.procedure, "court order", "be based upon duly verified department petition", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "department", "serve petition copy by registered/certified mail", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "owner or person in charge", "appear and answer petition allegations", [], [], "within 10 days from service date", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3", some 2⟩, [⟨.duty, "court", "enter order requiring cease and desist", ["failure to appear or allegations true"], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "enter order without hearing", ["delay in answering jeopardizes disease control"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "department", "support summary order request with affidavit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "4", some 3⟩, [⟨.duty, "sheriff", "execute order by service and enforcement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s596_460 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "", none⟩, [⟨.prohibition, "owner, possessor or controller", "fail to enclose, herd or segregate diseased", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s596_470 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "", none⟩, [⟨.duty, "person making examination", "deliver disease-free certificate to owner or possessor", ["livestock found free from disease"], [], "", "", "", [], ""⟩,
        ⟨.duty, "person making examination", "give certificate of fact to owner", ["livestock found free from particular disease"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s596_615 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "", none⟩, [⟨.definition, "livestock", "animals for food or carrying threatening diseases", [], [], "", "", "ORS 596.615 to 596.681", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s596_620 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "", none⟩, [⟨.right, "owner of slaughtered livestock or property", "indemnity under ORS 596.640 to 596.681", ["destroyed by department order"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s596_625 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "", none⟩, [⟨.effect, "application, contract or agreement for indemnity", "unenforceable unless approved by Director of Agriculture", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s596_640 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "1", some 0⟩, [], true⟩,
    ⟨⟨x43, "1/a", some 1⟩, [⟨.prohibition, "State of Oregon", "pay indemnity for government-owned items", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/b", some 2⟩, [⟨.prohibition, "State of Oregon", "pay indemnity to noncomplying or contravening owner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/c", some 3⟩, [⟨.prohibition, "State of Oregon", "pay indemnity for unlawfully brought livestock", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/d", some 4⟩, [⟨.prohibition, "State of Oregon", "pay indemnity for negligently exposed property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/e", some 5⟩, [⟨.prohibition, "State of Oregon", "pay indemnity for livestock from quarantined area", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/f", some 6⟩, [⟨.prohibition, "State of Oregon", "pay indemnity for known diseased livestock entered", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/g", some 7⟩, [⟨.prohibition, "State of Oregon", "pay indemnity for livestock imported within five days", [], [], "", "5 days", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/h", some 8⟩, [⟨.prohibition, "State of Oregon", "pay indemnity where owner attempted unlawful indemnity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/i", some 9⟩, [⟨.prohibition, "State of Oregon", "pay indemnity for permitted livestock improperly moved", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2", some 10⟩, [⟨.effect, "transaction under (1)(c) or (i)", "disqualifies owner from all indemnity payments", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s596_650 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "1", some 0⟩, [⟨.right, "owner", "claim indemnity on destroyed animal or property", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "appraise eligible animal or property", [], [], "prior to destruction", "", "", [], ""⟩,
        ⟨.duty, "department", "provide indemnity claim forms to owner", [], [], "when destruction order given", "", "", [], ""⟩,
        ⟨.power, "department", "include claim, order, and appraisal in one form", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "owner", "submit claim to department", [], [], "within 7 days of receiving form", "", "", [], ""⟩,
        ⟨.duty, "two appraisers", "perform appraisal", [], [], "", "", "one selected by department, one by owner", [], ""⟩,
        ⟨.duty, "selected appraisers", "appoint third appraiser; advise department and owner", ["cannot agree on appraised value", "t:immediately"], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "appoint two appraisers", ["owner fails to select appraiser", "t:within 10 days of request"], [], "", "", "", [], ""⟩,
        ⟨.duty, "appraisers", "view items and inspect necessary documents or premises", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "appraisers", "record evaluations and submit form to department", [], [], "within 10 days after appraisal", "", "", [], ""⟩,
        ⟨.duty, "department", "notify owner of appraisal results", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "2", some 1⟩, [⟨.procedure, "appraisers", "appraise based on current market value", [], [], "", "", "at time destruction ordered", [], ""⟩,
        ⟨.definition, "market value", "average selling price in locality or nearest locality", [], [], "preceding 30 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "3", some 2⟩, [⟨.duty, "owner", "accompany appraisal report with certified registry certificate", ["livestock registered and claiming enhanced value"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s596_660 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "", none⟩, [⟨.power, "department", "authorize salvage destruction methods and prescribe conditions", ["salvage possible without prejudice to disease/health"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "department", "authorize salvage method", [], ["accomplished within 7 days from delivery"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s596_671 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "", none⟩, [⟨.effect, "indemnity", "not exceed 80 percent of appraised value", [], [], "", "<= 80% appraised value minus salvage", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s596_681 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "", none⟩, [⟨.right, "owner", "receive Oregon indemnity", ["eligible for federal indemnity"], [], "", "", "", [], ""⟩,
        ⟨.effect, "State of Oregon", "pay difference between ORS 596.671 maximum and federal", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s596_990 : Coverage :=
  ⟨x48, [
    ⟨⟨x48, "1", some 0⟩, [⟨.penalty, "violator", "Class A violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "2", some 1⟩, [⟨.penalty, "violator of quarantine provisions", "specific fine violation", [], [], "", "fine up to $5,000", "", [], ""⟩], true⟩,
    ⟨⟨x48, "3", some 2⟩, [⟨.penalty, "violator", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s596_995 : Coverage :=
  ⟨x49, [
    ⟨⟨x49, "1", some 0⟩, [⟨.penalty, "manufacturer of remedy, biologic, or pharmaceutical", "civil penalty", [], [], "", "up to $2,500 per violation", "", [], ""⟩], true⟩,
    ⟨⟨x49, "2", some 1⟩, [⟨.penalty, "violator", "civil penalty", [], [], "", "up to $1,000 per violation", "", [], ""⟩], true⟩,
    ⟨⟨x49, "3", some 2⟩, [⟨.penalty, "violator", "civil penalty", [], [], "", "up to $5,000 per violation", "", [], ""⟩], true⟩,
    ⟨⟨x49, "4", some 3⟩, [⟨.effect, "civil penalties under section", "in addition to any other penalty", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "5", some 4⟩, [⟨.effect, "each violation", "may be deemed separate and distinct offense", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "6", some 5⟩, [⟨.power, "department", "adopt schedule of civil penalty amounts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "7", some 6⟩, [⟨.procedure, "department", "impose civil penalties under ORS 183.745", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "8", some 7⟩, [⟨.duty, "department", "deposit penalty moneys into Agriculture Service Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "department", "continuously appropriated for administration and enforcement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def all : List Coverage := [c_s596_010, c_s596_020, c_s596_030, c_s596_040, c_s596_050, c_s596_060, c_s596_065, c_s596_075, c_s596_095, c_s596_100, c_s596_105, c_s596_210, c_s596_220, c_s596_225, c_s596_230, c_s596_250, c_s596_260, c_s596_262, c_s596_311, c_s596_321, c_s596_331, c_s596_341, c_s596_343, c_s596_346, c_s596_351, c_s596_355, c_s596_361, c_s596_371, c_s596_388, c_s596_392, c_s596_393, c_s596_394, c_s596_396, c_s596_402, c_s596_404, c_s596_406, c_s596_412, c_s596_416, c_s596_460, c_s596_470, c_s596_615, c_s596_620, c_s596_625, c_s596_640, c_s596_650, c_s596_660, c_s596_671, c_s596_681, c_s596_990, c_s596_995]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s596_010, c_s596_020, c_s596_030, c_s596_040, c_s596_050, c_s596_060, c_s596_065, c_s596_075, c_s596_095, c_s596_100, c_s596_105, c_s596_210, c_s596_220, c_s596_225, c_s596_230, c_s596_250, c_s596_260, c_s596_262, c_s596_311, c_s596_321, c_s596_331, c_s596_341, c_s596_343, c_s596_346, c_s596_351, c_s596_355, c_s596_361, c_s596_371, c_s596_388, c_s596_392, c_s596_393, c_s596_394, c_s596_396, c_s596_402, c_s596_404, c_s596_406, c_s596_412, c_s596_416, c_s596_460, c_s596_470, c_s596_615, c_s596_620, c_s596_625, c_s596_640, c_s596_650, c_s596_660, c_s596_671, c_s596_681, c_s596_990, c_s596_995].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T596.N0
