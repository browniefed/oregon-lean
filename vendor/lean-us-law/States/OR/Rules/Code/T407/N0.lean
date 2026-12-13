import UsLaw.Kernel.Norm
import States.OR.Code.T407.S0

namespace States.OR.Rules.Code.T407.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T407.«s407.075»
noncomputable abbrev x1 : Sec := States.OR.Code.T407.«s407.085»
noncomputable abbrev x2 : Sec := States.OR.Code.T407.«s407.087»
noncomputable abbrev x3 : Sec := States.OR.Code.T407.«s407.095»
noncomputable abbrev x4 : Sec := States.OR.Code.T407.«s407.125»
noncomputable abbrev x5 : Sec := States.OR.Code.T407.«s407.131»
noncomputable abbrev x6 : Sec := States.OR.Code.T407.«s407.135»
noncomputable abbrev x7 : Sec := States.OR.Code.T407.«s407.145»
noncomputable abbrev x8 : Sec := States.OR.Code.T407.«s407.155»
noncomputable abbrev x9 : Sec := States.OR.Code.T407.«s407.165»
noncomputable abbrev x10 : Sec := States.OR.Code.T407.«s407.169»
noncomputable abbrev x11 : Sec := States.OR.Code.T407.«s407.177»
noncomputable abbrev x12 : Sec := States.OR.Code.T407.«s407.179»
noncomputable abbrev x13 : Sec := States.OR.Code.T407.«s407.181»
noncomputable abbrev x14 : Sec := States.OR.Code.T407.«s407.185»
noncomputable abbrev x15 : Sec := States.OR.Code.T407.«s407.195»
noncomputable abbrev x16 : Sec := States.OR.Code.T407.«s407.201»
noncomputable abbrev x17 : Sec := States.OR.Code.T407.«s407.205»
noncomputable abbrev x18 : Sec := States.OR.Code.T407.«s407.215»
noncomputable abbrev x19 : Sec := States.OR.Code.T407.«s407.225»
noncomputable abbrev x20 : Sec := States.OR.Code.T407.«s407.275»
noncomputable abbrev x21 : Sec := States.OR.Code.T407.«s407.285»
noncomputable abbrev x22 : Sec := States.OR.Code.T407.«s407.295»
noncomputable abbrev x23 : Sec := States.OR.Code.T407.«s407.305»
noncomputable abbrev x24 : Sec := States.OR.Code.T407.«s407.315»
noncomputable abbrev x25 : Sec := States.OR.Code.T407.«s407.325»
noncomputable abbrev x26 : Sec := States.OR.Code.T407.«s407.327»
noncomputable abbrev x27 : Sec := States.OR.Code.T407.«s407.335»
noncomputable abbrev x28 : Sec := States.OR.Code.T407.«s407.349»
noncomputable abbrev x29 : Sec := States.OR.Code.T407.«s407.375»
noncomputable abbrev x30 : Sec := States.OR.Code.T407.«s407.377»
noncomputable abbrev x31 : Sec := States.OR.Code.T407.«s407.385»
noncomputable abbrev x32 : Sec := States.OR.Code.T407.«s407.415»
noncomputable abbrev x33 : Sec := States.OR.Code.T407.«s407.425»
noncomputable abbrev x34 : Sec := States.OR.Code.T407.«s407.435»
noncomputable abbrev x35 : Sec := States.OR.Code.T407.«s407.465»
noncomputable abbrev x36 : Sec := States.OR.Code.T407.«s407.475»
noncomputable abbrev x37 : Sec := States.OR.Code.T407.«s407.480»
noncomputable abbrev x38 : Sec := States.OR.Code.T407.«s407.485»
noncomputable abbrev x39 : Sec := States.OR.Code.T407.«s407.490»
noncomputable abbrev x40 : Sec := States.OR.Code.T407.«s407.495»
noncomputable abbrev x41 : Sec := States.OR.Code.T407.«s407.505»
noncomputable abbrev x42 : Sec := States.OR.Code.T407.«s407.515»
noncomputable abbrev x43 : Sec := States.OR.Code.T407.«s407.525»
noncomputable abbrev x44 : Sec := States.OR.Code.T407.«s407.555»
noncomputable abbrev x45 : Sec := States.OR.Code.T407.«s407.565»
noncomputable abbrev x46 : Sec := States.OR.Code.T407.«s407.595»

noncomputable def c_s407_075 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.purpose, "provisions of chapter", "carry out Article XI-A purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.purpose, "chapter", "provide loan funds for veterans' acquisitions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s407_085 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.definition, "chapter terms", "definitions apply to this chapter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1", some 0⟩, [⟨.definition, "Acquisition", "purchase, improvement or refinancing of home", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.definition, "Bonds", "indebtedness evidence approved for Article XI-A", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.definition, "Fixed interest rate", "rate remaining same for loan term", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/a", some 4⟩, [⟨.definition, "Home", "veteran's principal residential structure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/b", some 5⟩, [⟨.definition, "Home", "connected real property, leaseholds and outbuildings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 6⟩, [], true⟩,
    ⟨⟨x1, "5/a", some 7⟩, [⟨.procedure, "Manufactured home", "at least 20 feet in width", [], [], "", ">= 20 feet", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5/b", some 8⟩, [⟨.procedure, "Manufactured home", "constructed for highway movement with facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5/c", some 9⟩, [⟨.procedure, "Manufactured home", "intended for human occupancy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5/d", some 10⟩, [⟨.procedure, "Manufactured home", "being used for residential purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5/e", some 11⟩, [⟨.procedure, "Manufactured home", "taxed as real property in county", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5/f", some 12⟩, [⟨.procedure, "Manufactured home", "constructed in accordance with federal standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6", some 13⟩, [⟨.definition, "Trust deed", "meaning given that term in 86.705", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "7", some 14⟩, [⟨.definition, "Variable interest rate", "rate changing periodically during loan term", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s407_087 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x2, "1/a/A", some 2⟩, [⟨.definition, "veteran", "active duty over 90 consecutive days", ["began on or before 1955-01-31", "honorable conditions"], [], "", "> 90 days", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/a/B", some 3⟩, [⟨.definition, "veteran", "active duty over 178 consecutive days", ["began after 1955-01-31", "honorable conditions"], [], "", "> 178 days", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/a/C", some 4⟩, [⟨.definition, "veteran", "active duty for disability discharge", ["178 days or less", "honorable conditions"], [], "", "<= 178 days", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/a/D", some 5⟩, [⟨.definition, "veteran", "active duty with disability rating", ["178 days or less", "honorable conditions"], [], "", "<= 178 days", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/a/E", some 6⟩, [⟨.definition, "veteran", "active duty in combat zone", ["at least 1 day", "honorable conditions"], [], "", ">= 1 day", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 7⟩, [⟨.definition, "veteran", "combat ribbon or medal recipient", ["honorable conditions"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c", some 8⟩, [⟨.definition, "veteran", "recipient of nonservice-connected pension", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 9⟩, [], true⟩,
    ⟨⟨x2, "2/a", some 10⟩, [⟨.definition, "Active duty", "excludes specified school attendance and reserve training", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/b", some 11⟩, [⟨.definition, "Honorable conditions", "meaning given in department rules", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s407_095 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.purpose, "State of Oregon", "keep veteran in purchased home", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Veterans' Affairs", "adopt rules implementing foreclosure policy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.power, "department rules", "provide for temporary payment reduction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.power, "department rules", "provide for other agreed solution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/c", some 3⟩, [⟨.duty, "department rules", "provide for repayment of reduced amounts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 4⟩, [⟨.duty, "department", "consider program solvency when reducing payments", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s407_125 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.power, "Department of Veterans' Affairs", "advance Oregon War Veterans' Funds", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s407_131 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.power, "Department of Veterans' Affairs", "discount principal payable by rule", ["results in economic benefit"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s407_135 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.power, "Department of Veterans' Affairs", "make, buy, sell, administer residential loans", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Veterans' Affairs", "pay received property moneys to Treasurer", [], [], "", "", "Oregon War Veterans' Sinking Account", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s407_145 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.power, "Department of Veterans' Affairs", "acquire property by purchase upon default", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Veterans' Affairs", "control property while title in state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.power, "department", "take action and disburse funds", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "disbursement", "added to borrower debt with interest", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "disbursement", "made only upon department order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.appropriation, "department", "disburse protection funds from specified accounts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s407_155 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.duty, "Department of Veterans' Affairs", "execute and acknowledge necessary legal instruments", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Veterans' Affairs", "keep delivered instruments in its custody", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s407_165 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.power, "Department of Veterans' Affairs", "receive and hold conditional borrower payments", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Veterans' Affairs", "deposit received suspense funds in Treasury", [], [], "", "", "revolving account ORS 407.565", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s407_169 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "Department of Veterans' Affairs", "make escrow accounts available to borrowers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.procedure, "escrow accounts", "consistent with general and federal standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.duty, "Department of Veterans' Affairs", "pay interest on escrow account funds", [], ["ORS 86.245 (5) and (7)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 3⟩, [⟨.power, "department", "adopt rules establishing escrow account criteria", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5", some 4⟩, [⟨.definition, "escrow account", "account for prepaying taxes and insurance", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s407_177 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.power, "Department of Veterans' Affairs", "contract with lending institutions for services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [⟨.procedure, "lending institutions", "process new loans and purchase contracts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [⟨.procedure, "lending institutions", "manage and service new loans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 3⟩, [], true⟩,
    ⟨⟨x11, "2/a", some 4⟩, [⟨.procedure, "contracts", "provide that institution receives loan applications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/b", some 5⟩, [⟨.procedure, "contracts", "provide that institution investigates loan applications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/c", some 6⟩, [⟨.procedure, "contracts", "provide that institution services approved loans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 7⟩, [⟨.duty, "lending institution", "process manufactured home loan per contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 8⟩, [⟨.duty, "lending institution", "notify department of eligible loan application", [], [], "", "", "", [], ""⟩,
        ⟨.right, "department", "retain final authority on loan approval", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "notify institution and applicant of disapproval", ["department disapproves loan"], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "transfer approved loan amount to institution", ["requirements met and security adequate"], [], "", "", "", [], ""⟩,
        ⟨.duty, "lending institution", "disburse amount per department's instructions", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "lending institution", "record security and forward original documents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 9⟩, [⟨.duty, "lending institution", "pay received loan payments to department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6", some 10⟩, [⟨.procedure, "department and institution", "mutually agree on lending institution compensation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "7", some 11⟩, [⟨.exemption, "contracts under this section", "exempt from personal services contract requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "8", some 12⟩, [⟨.definition, "lending institution", "licensed mortgage lender meeting department needs", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s407_179 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.power, "Department of Veterans' Affairs", "delegate statutory powers to lending institution", [], [], "", "", "", [], ""⟩,
        ⟨.right, "Department of Veterans' Affairs", "retain final approval and interpretation authority", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s407_181 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.prohibition, "lending institution", "perform services beyond delegated contract terms", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "lending institution", "comply with contract terms and laws", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s407_185 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.power, "Department of Veterans' Affairs", "contract for cash flow projection review", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "cash flow projection review", "conduct per AICPA review guidelines", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "provide written report to specified officials", [], [], "annually by December 31", "", "", [], ""⟩,
        ⟨.appropriation, "review services payment", "paid from department administrative appropriations", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s407_195 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "Director of Veterans' Affairs", "identify loans not being fully amortized", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.duty, "director", "notify borrower loan will not amortize", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/a", some 2⟩, [⟨.procedure, "amortization notice", "include current principal balance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/b", some 3⟩, [⟨.procedure, "amortization notice", "include monthly principal and interest payment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/c", some 4⟩, [⟨.procedure, "amortization notice", "include estimated monthly payment to amortize", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/d", some 5⟩, [⟨.procedure, "amortization notice", "include estimated time remaining until payoff", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 6⟩, [⟨.duty, "director", "include notice in annual borrower statement", [], [], "calendar year 1989 and thereafter", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s407_201 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "Department of Veterans' Affairs", "comply with Truth in Lending Act", [], [], "", "", "extending credit with War Veterans' Fund", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.duty, "Department of Veterans' Affairs", "notify loan applicant of variable rate provisions", [], [], "prior to signing agreement", "", "", [], ""⟩,
        ⟨.duty, "Department of Veterans' Affairs", "disclose 10-year interest history and estimates", [], [], "prior to signing agreement", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s407_205 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "qualified applicant", "submit application to Department of Veterans' Affairs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.prohibition, "applicant", "borrow more than maximum loan amount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 2⟩, [], true⟩,
    ⟨⟨x17, "3/a", some 3⟩, [⟨.effect, "maximum loan amount", "capped by FHFA maximum principal balance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/b", some 4⟩, [⟨.effect, "maximum loan amount", "capped by US VA maximum LTV ratio", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/c", some 5⟩, [⟨.effect, "maximum loan amount", "capped at 90 percent net appraised value", [], [], "", "", "acquisition of a farm", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 6⟩, [], true⟩,
    ⟨⟨x17, "4/a", some 7⟩, [⟨.duty, "Department of Veterans' Affairs", "exclude specified disbursed funds", [], [], "", "", "calculating maximum loan amount", [], ""⟩], true⟩,
    ⟨⟨x17, "4/b", some 8⟩, [⟨.duty, "Department of Veterans' Affairs", "exclude repaid or transferred loan amount", ["property destroyed, condemned, or lost nonfault"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/b/A", some 9⟩, [], true⟩,
    ⟨⟨x17, "4/b/B", some 10⟩, [], true⟩,
    ⟨⟨x17, "5", some 11⟩, [⟨.prohibition, "eligible person", "receive or assume over four loans", [], [], "", "4 loans", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6", some 12⟩, [⟨.definition, "owns a home", "fee simple title or purchaser under contract", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "contracts or instruments of sale", "excludes earnest money, options, first refusal", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s407_215 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.right, "applicant", "borrow more than maximum loan amount", [], ["ORS 407.205", "marital judgment transfer and assumption"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s407_225 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.duty, "Department of Veterans' Affairs", "immediately process loan application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.duty, "applicant", "secure loan with mortgage or trust deed", [], [], "", "", "property to be acquired", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [], true⟩,
    ⟨⟨x19, "3/a", some 3⟩, [⟨.duty, "applicant", "provide first lien or insured title lien", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/b", some 4⟩, [⟨.duty, "applicant", "allow prepayment at any time without penalty", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 5⟩, [⟨.power, "Department of Veterans' Affairs", "make subordinate loans without intervening liens", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "consecutive liens", "deemed collectively as a first lien", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s407_275 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.permission, "Department of Veterans' Affairs", "amortize loan up to 40 years", [], ["manufactured home"], "", "", "", [], ""⟩,
        ⟨.permission, "Department of Veterans' Affairs", "amortize loan over expected manufactured home life", [], [], "", "", "manufactured home", [], ""⟩,
        ⟨.power, "Department of Veterans' Affairs", "extend amortization period", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.effect, "loan interest rate", "increases to ORS 407.335 rate", ["property transferred to non-exempt party"], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Veterans' Affairs", "periodically prescribe transferee interest rates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.prohibition, "property owner", "transfer secured property", [], ["eligible transferee", "used as principal residence"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 3⟩, [⟨.permission, "mortgage or trust deed", "provide taxes and insurance paid by department", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "paid taxes and insurance", "added to principal and repaid as prescribed", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Veterans' Affairs", "prescribe method and period for repayment", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Veterans' Affairs", "prescribe repayment method and period for interest", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s407_285 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.power, "Department of Veterans' Affairs", "periodically prescribe transferee interest rate", [], [], "", "", "repealed 1982 special session loan", [], ""⟩,
        ⟨.prohibition, "Department of Veterans' Affairs", "prescribe rate below initial or above plus 1%", [], [], "", "", "repealed 1982 special session loan", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.power, "Department of Veterans' Affairs", "prescribe rate above subsection (1) cap", ["necessary to avoid constitutional debt breach"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s407_295 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.duty, "transferee spouse or former spouse", "notify department in writing within 30 days", [], [], "within 30 days after transfer", "", "", [], ""⟩,
        ⟨.duty, "Department of Veterans' Affairs", "notify transferee of delinquent loan payment", [], [], "30 days after payment due", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s407_305 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.permission, "eligible veteran", "choose new loan or assume previous loan", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "assumed loan interest rate", "rate prescribed under ORS 407.315", ["loan balance within veteran entitlement"], [], "", "", "", [], ""⟩,
        ⟨.permission, "veteran", "receive additional funds for purchase price", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "additional funds interest rate", "rate prescribed under ORS 407.325", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "veteran", "borrow sum exceeding entitlement or statutory maximum", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "assumption with additional funds", "deemed one loan and veteran deemed borrower", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s407_315 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.power, "Department of Veterans' Affairs", "periodically prescribe veteran assumption interest rate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.duty, "Department of Veterans' Affairs", "make cash flow projection for loan program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [⟨.duty, "Department of Veterans' Affairs", "increase assumption interest rate by rule", ["assumptions cause negative cash flow projection"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s407_325 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.duty, "Department of Veterans' Affairs", "periodically prescribe fixed acquisition loan interest rate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.duty, "Department of Veterans' Affairs", "periodically prescribe variable loan interest rate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 2⟩, [], true⟩,
    ⟨⟨x25, "3/a", some 3⟩, [⟨.prohibition, "Department of Veterans' Affairs", "increase May 1971 loan above 7.9%", [], [], "", "7.9% per annum", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3/b", some 4⟩, [⟨.prohibition, "Department of Veterans' Affairs", "increase Jan 1981 loan above 9.2%", [], [], "", "9.2% per annum", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4", some 5⟩, [⟨.power, "Department of Veterans' Affairs", "prescribe interest rate exceeding subsection (3) caps", ["necessary to avoid Article XI-A breach"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "5", some 6⟩, [⟨.duty, "Department of Veterans' Affairs", "prepare program for reducing interest rates", ["two years projected excess sinking account balance", "variable rate debt allows"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "6", some 7⟩, [⟨.power, "Department of Veterans' Affairs", "establish separate rates for home improvement loans", [], [], "", "", "loans granted before January 1, 2020", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s407_327 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [], true⟩,
    ⟨⟨x26, "1/a", some 1⟩, [⟨.power, "Department of Veterans' Affairs", "prescribe fixed or variable interest rates", [], [], "", "", "acquisition loans after Sept 27, 1987", [], ""⟩], true⟩,
    ⟨⟨x26, "1/b", some 2⟩, [⟨.power, "Department of Veterans' Affairs", "prescribe fixed or variable interest rates", [], [], "", "", "pre-1987 loans transferred after Sept 27, 1987", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 3⟩, [⟨.power, "Department of Veterans' Affairs", "modify pre-1987 loan agreements between fixed/variable", ["all parties agree in writing"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s407_335 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.power, "Department of Veterans' Affairs", "periodically prescribe transferee interest rate", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Department of Veterans' Affairs", "transfer loan below immediately preceding interest rate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.power, "Department of Veterans' Affairs", "prescribe new interest rate", [], [], "after 30 days' notice to public", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 2⟩, [⟨.power, "Department of Veterans' Affairs", "periodically prescribe transferee interest rate", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Department of Veterans' Affairs", "prescribe rate below initial or above plus 1%", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4", some 3⟩, [⟨.power, "Department of Veterans' Affairs", "prescribe transferee rate exceeding subsection (3) cap", ["necessary to avoid Article XI-A breach"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "5", some 4⟩, [⟨.effect, "property referred to in ORS 407.275", "only one transfer permitted after July 20, 1983", [], ["exempt transferees"], "", "", "", [], ""⟩,
        ⟨.effect, "unpaid loan balance", "accelerates immediately at department discretion", ["second transfer of property occurs"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s407_349 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.power, "Department of Veterans' Affairs", "impose late charge for delinquent installment payment", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s407_375 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.duty, "Department of Veterans' Affairs", "provide notice stating minimum bid of sale", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.duty, "Department of Veterans' Affairs", "accept highest bid within 15-day period", [], ["disqualified purchaser"], "", "", "", [], ""⟩,
        ⟨.right, "highest bidder", "opportunity to purchase property for cash", ["department refuses under rules"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 2⟩, [⟨.right, "highest constitutional eligible bidder", "match highest bid and purchase property", ["highest bidder not constitutionally eligible"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 3⟩, [⟨.power, "Department of Veterans' Affairs", "accept property improvement in lieu of requirements", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "purchaser", "provide improvement plan describing improvements and costs", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department appraiser", "certify post-improvement value satisfies statutory requirements", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Veterans' Affairs", "approve sale conditioned on 180-day completion", [], [], "within 180 days after purchase", "", "", [], ""⟩,
        ⟨.effect, "failure to complete timely improvements", "constitutes breach and grounds for foreclosure", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Veterans' Affairs", "grant extension up to 180 days", ["circumstances beyond applicant's control"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "5", some 4⟩, [⟨.power, "Department of Veterans' Affairs", "prescribe interest rate for foreclosed acquisition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "6", some 5⟩, [⟨.power, "Department of Veterans' Affairs", "sell foreclosed property at negotiated terms", ["no satisfactory bid after statutory compliance"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "7", some 6⟩, [⟨.procedure, "redeemer", "redeem property pursuant to ORS 18.960-18.985", [], ["improvement accepted in lieu of payment"], "", "", "", [], ""⟩,
        ⟨.procedure, "redeemer", "pay fair market value of improvements with 9% interest", ["improvement accepted in lieu of payment"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Veterans' Affairs", "determine fair market value of improvements", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s407_377 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.exemption, "sale of homes or farms", "ORS 407.375 does not apply", ["authorized under personal services contract"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s407_385 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.duty, "borrower", "use loan solely for home or farm", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.effect, "unauthorized loan use", "constitutes default and accelerates unpaid balance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 2⟩, [⟨.duty, "Department of Veterans' Affairs", "commence recovery action for misapplied funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "4", some 3⟩, [⟨.effect, "failure to occupy within 60 days", "conclusively presumed violation of section", [], [], "", "", "", [], ""⟩,
        ⟨.right, "borrower", "request extension in writing for good cause", [], [], "within 60 days", "", "", [], ""⟩,
        ⟨.right, "borrower", "file written hearing request within 30 days", [], [], "within 30 days after extension denial", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "5", some 4⟩, [⟨.prohibition, "Department of Veterans' Affairs", "approve rental affecting bond tax-exempt status", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Veterans' Affairs", "approve rental after principal residence use", ["tax-exempt bond status unaffected"], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Veterans' Affairs", "establish factors to determine rental approval", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s407_415 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.permission, "Department of Veterans’ Affairs", "request State Treasurer issue bonds", [], [], "", "", "Article XI-A Oregon Constitution", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s407_425 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [⟨.duty, "Department of Veterans’ Affairs", "request State Treasurer issue bonds", ["department determines bonds to issue"], [], "", "", "", [], ""⟩,
        ⟨.permission, "Department of Veterans’ Affairs", "consider factors before requesting bond structuring", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s407_435 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [⟨.power, "State Treasurer", "issue general obligation bonds for department", [], ["limits in ORS 286A.035"], "", "", "", [], ""⟩,
        ⟨.procedure, "State Treasurer", "mature bonds in max 18 months", [], [], "", "max 18 months", "", [], ""⟩,
        ⟨.power, "State Treasurer", "sell bonds as determined", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s407_465 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.permission, "Department of Veterans’ Affairs", "provide loan cancellation life insurance", [], [], "", "", "ORS 407.475 persons", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [⟨.permission, "Department of Veterans’ Affairs", "insure borrower, purchaser, spouse or former spouse", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Department of Veterans’ Affairs", "insure more than two lives per loan", [], [], "", "max 2 persons", "", [], ""⟩,
        ⟨.effect, "State of Oregon", "named beneficiary of loan cancellation insurance", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "apply proceeds to balance; issue revised plan", ["insured individual dies"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s407_475 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.right, "borrower, purchaser, spouse or former spouse", "be insured under ORS 407.465", ["complying with adopted rules"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s407_480 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [], true⟩,
    ⟨⟨x37, "1", some 0⟩, [], true⟩,
    ⟨⟨x37, "1/a", some 1⟩, [⟨.definition, "insurance", "mortgage guarantee against collection activity loss", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/b", some 2⟩, [⟨.definition, "insurance", "mortgage guarantee against foreclosure loss", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/c", some 3⟩, [⟨.definition, "insurance", "mortgage guarantee against department foreclosure loss", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 4⟩, [⟨.definition, "mortgage", "includes a trust deed", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s407_485 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [⟨.power, "Department of Veterans’ Affairs", "agree to provide qualified mortgage insurance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [⟨.procedure, "department and agency", "agree upon insurance terms and premium", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3", some 2⟩, [⟨.prohibition, "Department of Veterans’ Affairs", "exceed coverage of loan balance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "4", some 3⟩, [⟨.permission, "Department of Veterans’ Affairs", "approve loan without insurance", ["loan amount 80 percent or less"], [], "", "<=80% net appraised value", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s407_490 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "", none⟩, [⟨.exemption, "Department of Veterans’ Affairs", "not liable to borrower for claims", ["after assignment transfer and delivery"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s407_495 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "1", some 0⟩, [⟨.procedure, "State Treasurer", "deposit bond sale money in Veterans’ Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2", some 1⟩, [], true⟩,
    ⟨⟨x40, "2/a", some 2⟩, [⟨.appropriation, "Oregon War Veterans’ Fund", "consists of loan principal and interest payments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2/b", some 3⟩, [⟨.appropriation, "Oregon War Veterans’ Fund", "consists of bond accrued interest moneys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2/c", some 4⟩, [⟨.appropriation, "Oregon War Veterans’ Fund", "consists of ORS 291.445 tax levy moneys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2/d", some 5⟩, [⟨.appropriation, "Oregon War Veterans’ Fund", "consists of foreclosure property sale or rental", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2/e", some 6⟩, [⟨.appropriation, "Oregon War Veterans’ Fund", "consists of investment interest earnings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2/f", some 7⟩, [⟨.appropriation, "Oregon War Veterans’ Fund", "consists of refunding bond sale proceeds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2/g", some 8⟩, [⟨.appropriation, "Oregon War Veterans’ Fund", "consists of other accruing moneys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3", some 9⟩, [], true⟩,
    ⟨⟨x40, "3/a", some 10⟩, [⟨.appropriation, "moneys in Veterans' Fund", "continuously appropriated to carry out chapter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3/b", some 11⟩, [⟨.appropriation, "moneys in Veterans' Fund", "continuously appropriated to purchase bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3/c", some 12⟩, [⟨.appropriation, "moneys in Veterans' Fund", "appropriated for administrative expenses", [], ["bond sale or tax levy moneys"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "4", some 13⟩, [⟨.permission, "Department of Veterans’ Affairs", "invest unneeded moneys per ORS 293.701-293.857", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "investment earnings", "credited to Oregon War Veterans' Fund", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s407_505 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "1", some 0⟩, [⟨.duty, "Department of Veterans’ Affairs", "reserve requested money in Direct Reserve Account", [], [], "before making loan commitment", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2", some 1⟩, [⟨.duty, "Department of Veterans’ Affairs", "reserve account moneys for applicant", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Department of Veterans’ Affairs", "use account moneys for other purpose", [], ["applicant cancels application before receipt"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s407_515 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "1", some 0⟩, [⟨.establishment, "Oregon War Veterans’ Bond Sinking Account", "restricted account within Oregon War Veterans’ Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/a", some 1⟩, [⟨.appropriation, "Oregon War Veterans’ Bond Sinking Account", "consists of loan principal and interest payments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/b", some 2⟩, [⟨.appropriation, "Oregon War Veterans’ Bond Sinking Account", "consists of bond accrued interest moneys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/c", some 3⟩, [⟨.appropriation, "Oregon War Veterans’ Bond Sinking Account", "consists of ORS 291.445 tax levy moneys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/d", some 4⟩, [⟨.appropriation, "Oregon War Veterans’ Bond Sinking Account", "consists of foreclosure property sale or rental", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/e", some 5⟩, [⟨.appropriation, "Oregon War Veterans’ Bond Sinking Account", "consists of investment interest earnings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/f", some 6⟩, [⟨.appropriation, "Oregon War Veterans’ Bond Sinking Account", "consists of refunding bond sale proceeds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/g", some 7⟩, [⟨.appropriation, "Oregon War Veterans’ Bond Sinking Account", "consists of other accruing moneys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2", some 8⟩, [⟨.procedure, "Director of Veterans’ Affairs", "disburse upon approved verified claims", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Secretary of State", "audit claims against sinking account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "sinking account moneys", "continuously appropriated for administrative expenses", [], ["tax levies", "refunding bond sales"], "", "", "", [], ""⟩,
        ⟨.power, "Director of Veterans' Affairs", "invest sinking account moneys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "3", some 9⟩, [⟨.duty, "Director of Veterans' Affairs", "hold sinking account separately from other funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "4", some 10⟩, [⟨.duty, "Director of Veterans' Affairs", "maintain dedicated debt service reserve subaccount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "5", some 11⟩, [⟨.effect, "prior covenants with bondholders", "remain in full force and effect", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "6", some 12⟩, [⟨.power, "director", "create and segregate subaccounts in sinking account", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s407_525 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "", none⟩, [⟨.permission, "Department of Veterans’ Affairs", "transfer sinking moneys to Veterans’ Fund", [], ["tax levies", "refunding bond proceeds"], "", "", "", [], ""⟩,
        ⟨.permission, "Department of Veterans’ Affairs", "transfer back moneys to sinking account", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s407_555 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "", none⟩, [⟨.duty, "Oregon Department of Administrative Services", "pay approved claims by warrants", [], ["ORS 407.415"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s407_565 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "", none⟩, [⟨.power, "Oregon Department of Administrative Services", "draw advance warrant on Veterans’ Fund", [], [], "", "max $2 million", "", [], ""⟩,
        ⟨.duty, "Department of Veterans’ Affairs", "maintain revolving account with State Treasurer", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Veterans’ Affairs", "verify reimbursement vouchers and present for payment", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Department of Administrative Services", "issue warrants reimbursing revolving account", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s407_595 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "", none⟩, [⟨.exemption, "loan right, payment, or proceeds", "not subject to garnishment, attachment or execution", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "any person", "assign loan right or payment", [], ["necessary to complete loan applied for"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s407_075, c_s407_085, c_s407_087, c_s407_095, c_s407_125, c_s407_131, c_s407_135, c_s407_145, c_s407_155, c_s407_165, c_s407_169, c_s407_177, c_s407_179, c_s407_181, c_s407_185, c_s407_195, c_s407_201, c_s407_205, c_s407_215, c_s407_225, c_s407_275, c_s407_285, c_s407_295, c_s407_305, c_s407_315, c_s407_325, c_s407_327, c_s407_335, c_s407_349, c_s407_375, c_s407_377, c_s407_385, c_s407_415, c_s407_425, c_s407_435, c_s407_465, c_s407_475, c_s407_480, c_s407_485, c_s407_490, c_s407_495, c_s407_505, c_s407_515, c_s407_525, c_s407_555, c_s407_565, c_s407_595]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s407_075, c_s407_085, c_s407_087, c_s407_095, c_s407_125, c_s407_131, c_s407_135, c_s407_145, c_s407_155, c_s407_165, c_s407_169, c_s407_177, c_s407_179, c_s407_181, c_s407_185, c_s407_195, c_s407_201, c_s407_205, c_s407_215, c_s407_225, c_s407_275, c_s407_285, c_s407_295, c_s407_305, c_s407_315, c_s407_325, c_s407_327, c_s407_335, c_s407_349, c_s407_375, c_s407_377, c_s407_385, c_s407_415, c_s407_425, c_s407_435, c_s407_465, c_s407_475, c_s407_480, c_s407_485, c_s407_490, c_s407_495, c_s407_505, c_s407_515, c_s407_525, c_s407_555, c_s407_565, c_s407_595].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T407.N0
