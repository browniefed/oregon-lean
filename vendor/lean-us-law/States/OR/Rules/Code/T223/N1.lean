import UsLaw.Kernel.Norm
import States.OR.Code.T223.S0

namespace States.OR.Rules.Code.T223.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T223.«s223.755»
noncomputable abbrev x1 : Sec := States.OR.Code.T223.«s223.760»
noncomputable abbrev x2 : Sec := States.OR.Code.T223.«s223.765»
noncomputable abbrev x3 : Sec := States.OR.Code.T223.«s223.770»
noncomputable abbrev x4 : Sec := States.OR.Code.T223.«s223.775»
noncomputable abbrev x5 : Sec := States.OR.Code.T223.«s223.805»
noncomputable abbrev x6 : Sec := States.OR.Code.T223.«s223.810»
noncomputable abbrev x7 : Sec := States.OR.Code.T223.«s223.815»
noncomputable abbrev x8 : Sec := States.OR.Code.T223.«s223.820»
noncomputable abbrev x9 : Sec := States.OR.Code.T223.«s223.825»
noncomputable abbrev x10 : Sec := States.OR.Code.T223.«s223.830»
noncomputable abbrev x11 : Sec := States.OR.Code.T223.«s223.835»
noncomputable abbrev x12 : Sec := States.OR.Code.T223.«s223.840»
noncomputable abbrev x13 : Sec := States.OR.Code.T223.«s223.845»
noncomputable abbrev x14 : Sec := States.OR.Code.T223.«s223.851»
noncomputable abbrev x15 : Sec := States.OR.Code.T223.«s223.856»
noncomputable abbrev x16 : Sec := States.OR.Code.T223.«s223.861»
noncomputable abbrev x17 : Sec := States.OR.Code.T223.«s223.866»
noncomputable abbrev x18 : Sec := States.OR.Code.T223.«s223.876»
noncomputable abbrev x19 : Sec := States.OR.Code.T223.«s223.878»
noncomputable abbrev x20 : Sec := States.OR.Code.T223.«s223.880»
noncomputable abbrev x21 : Sec := States.OR.Code.T223.«s223.882»
noncomputable abbrev x22 : Sec := States.OR.Code.T223.«s223.884»
noncomputable abbrev x23 : Sec := States.OR.Code.T223.«s223.886»
noncomputable abbrev x24 : Sec := States.OR.Code.T223.«s223.888»
noncomputable abbrev x25 : Sec := States.OR.Code.T223.«s223.900»
noncomputable abbrev x26 : Sec := States.OR.Code.T223.«s223.930»
noncomputable abbrev x27 : Sec := States.OR.Code.T223.«s223.935»
noncomputable abbrev x28 : Sec := States.OR.Code.T223.«s223.940»
noncomputable abbrev x29 : Sec := States.OR.Code.T223.«s223.945»
noncomputable abbrev x30 : Sec := States.OR.Code.T223.«s223.950»

noncomputable def c_s223_755 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "bonded assessment", "assessment with filed installment application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.permission, "property owner", "pay delinquent installment, interest, costs, penalty", ["governing body approves", "before sale"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.power, "each local government", "reinstatement power is self-operating", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.power, "governing body", "apply section to delinquent bonded assessments", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s223_760 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.power, "incorporated city governing body", "authorize payment of assessments with H.O.L.C. bonds", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "incorporated city governing body", "prescribe terms for accepting H.O.L.C. bonds", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s223_765 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.power, "local government", "authorize acceptance of own bonds for liens", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s223_770 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "public body", "pay assessment on benefited public property", ["costs bondable under ORS 223.205, 223.210-223.215"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.procedure, "treasurer", "certify assessment on state-owned property", [], ["funds otherwise provided by law"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s223_775 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.definition, "cemetery authority", "nonprofit cemetery or crematory corporation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.definition, "sale", "includes contract of sale", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 3⟩, [⟨.duty, "cemetery authority", "pay street, curb or sidewalk assessments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/a", some 5⟩, [⟨.duty, "cemetery authority", "furnish list of unsold platted lots", [], [], "within 60 days after ordinance", "", "", [], ""⟩,
        ⟨.duty, "cemetery authority", "furnish list of additional platted lots", [], [], "when plat recorded", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/b", some 6⟩, [⟨.duty, "cemetery authority", "credit five percent of sales price", [], [], "", "5 percent of sales price", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 7⟩, [⟨.duty, "cemetery authority", "pay accumulated funds semiannually to government", [], [], "first payment six months after levy", "", "", [], ""⟩,
        ⟨.penalty, "cemetery authority", "seven percent interest per annum", [], [], "", "7 percent per annum; i:funds not paid when due", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 8⟩, [⟨.exemption, "platted cemetery property", "exempt from execution for assessment collection", ["held for cemetery or crematory purposes"], [], "", "", "", [], ""⟩,
        ⟨.effect, "assessment against cemetery authority", "payable only from lot sale proceeds", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "unpaid assessment balance", "no interest due", [], ["provided in subsection (4)"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s223_805 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.other, "ORS 223.805 to 223.845", "cited as Motor Vehicle Parking Facilities Act", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s223_810 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.power, "incorporated city", "establish off-street motor vehicle parking facilities", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s223_815 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.power, "city", "acquire property for parking facilities", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "city", "acquire private public-parking property", [], ["substantially increases off-street parking spaces"], "", "", "", [], ""⟩,
        ⟨.power, "city", "use area below streets or parks", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s223_820 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], true⟩,
    ⟨⟨x8, "1", some 0⟩, [⟨.power, "city", "plan, design and locate parking facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.power, "city", "construct, alter, repair and maintain facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.power, "city", "contract for parking facility construction, operation", ["advertises for bids for two weeks"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 3⟩, [⟨.power, "city", "lease property for up to 50 years", ["advertises for bids for two weeks"], [], "", "up to 50 years", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s223_825 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [], true⟩,
    ⟨⟨x9, "1", some 0⟩, [⟨.power, "city", "finance parking facilities via bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.power, "city", "finance via special or benefit assessments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.power, "city", "finance via parking fees and charges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 3⟩, [⟨.appropriation, "city", "finance via general fund appropriations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5", some 4⟩, [⟨.appropriation, "city", "finance via grants or local aids", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "6", some 5⟩, [⟨.appropriation, "city", "finance via parking meter revenues", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "7", some 6⟩, [⟨.power, "city", "finance via property taxes, gifts, bequests", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "8", some 7⟩, [⟨.power, "city under 300,000", "levy business privilege fee for parking", [], [], "", "under 300,000 population", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s223_830 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.power, "city", "rent or lease premises for concessions", ["advertises for bids for two weeks"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s223_835 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [], true⟩,
    ⟨⟨x11, "1", some 0⟩, [⟨.power, "city", "charge fees for off-street parking facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.power, "city", "regulate use and penalize violations", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s223_840 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.power, "city", "dispose of acquired parking property", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s223_845 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.power, "city", "operate or lease parking facility", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "city", "operate service concessions in parking facility", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "city", "disburse revenues for specified bond purposes", ["revenue bonds outstanding"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/a", some 1⟩, [⟨.procedure, "city", "pay bond interest and principal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b", some 2⟩, [⟨.procedure, "city", "pay operating costs and expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/c", some 3⟩, [⟨.procedure, "city", "maintain reserve account for replacements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/d", some 4⟩, [⟨.procedure, "city", "pay taxing bodies in lieu of taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/e", some 5⟩, [⟨.procedure, "city", "reimburse owners for special assessments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/f", some 6⟩, [⟨.procedure, "city", "pay city fair return on investment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 7⟩, [⟨.duty, "governing body", "reduce rates if excess revenue generated", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s223_851 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.power, "governing body of city", "assess real property for street services", ["authorized at election"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s223_856 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "measure authorizing assessments", "specify proposed services, maximum amount, years", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.duty, "assessment measure", "provide for single street service", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "city", "submit multiple measures at single election", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "measure for street lighting", "include construction and operating costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.duty, "measure", "provide assessments in lieu of option tax", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s223_861 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.effect, "assessments", "based on reasonable basis related to services", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s223_866 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "city", "estimate assessments and amount per account", [], [], "each year", "", "", [], ""⟩,
        ⟨.permission, "city", "levy and return estimated assessments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.duty, "taxpayer", "pay assessments when taxes payable", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "tax collector", "collect and turn over assessments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 2⟩, [⟨.power, "tax-extending officer", "extend city assessment levy like taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 3⟩, [⟨.effect, "property", "subject to sale for delinquent assessments", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s223_876 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.effect, "ORS 223.851 to 223.876", "supplement charter authority", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s223_878 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.power, "governing body of city", "include outside property in street assessment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/a", some 1⟩, [⟨.effect, "street improvement", "must be assessable within city", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b", some 2⟩, [⟨.effect, "street improvement", "county governing body must approve improvement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/c", some 3⟩, [⟨.effect, "street improvement", "county governing body must approve assessment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/d", some 4⟩, [⟨.duty, "city", "exercise assessment authority like within city", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 5⟩, [⟨.right, "owners of outside property", "same rights and remedies as within city", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s223_880 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.power, "incorporated city", "include county roads or highways in district", [], [], "", "", "", [], ""⟩,
        ⟨.power, "incorporated city", "build sidewalks and assess benefited property", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s223_882 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.power, "all cities", "acquire real property for water commerce", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s223_884 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.power, "cities", "exercise eminent domain for water commerce", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "cities", "exercise eminent domain under ORS chapter 35", [], [], "", "", "", [], ""⟩,
        ⟨.power, "cities", "acquire property within 10 miles of boundary", [], [], "", "within 10 miles of boundary", "", [], ""⟩,
        ⟨.effect, "body finding of necessity", "sufficient foundation for eminent domain exercise", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s223_886 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.power, "city", "borrow money for property or dock improvements", [], [], "", "", "", [], ""⟩,
        ⟨.power, "city", "secure borrowed money with mortgage on property", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "city", "obtain elector consent before debt incurred", [], ["secured solely by property and income"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s223_888 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.power, "city", "act through council or dock body", [], [], "", "", "", [], ""⟩,
        ⟨.power, "city or administrative body", "enter contracts, leases and carry out chapter", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s223_900 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.duty, "city", "conform with ORS 271.300 to 271.360", ["leasing real property under ORS 223.882"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s223_930 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.power, "city", "construct and repair street along boundaries", [], [], "", "", "", [], ""⟩,
        ⟨.power, "city", "acquire rights of way for boundary street", [], ["subsection (2) of this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.prohibition, "city", "occupy or possess condemned property", [], [], "until condemnation judgment is paid", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s223_935 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.power, "city governing body", "initiate proceedings to legalize city road", ["conditions in 1, 2, or 3 exist"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1", some 0⟩, [⟨.effect, "omission or defect causing doubt", "constitutes condition to legalize road", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [], true⟩,
    ⟨⟨x27, "2/a", some 2⟩, [⟨.effect, "numerous alterations of road", "constitutes condition to legalize road", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/b", some 3⟩, [⟨.effect, "defective survey of road", "constitutes condition to legalize road", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/c", some 4⟩, [⟨.effect, "loss or destruction of original survey", "constitutes condition to legalize road", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 5⟩, [⟨.effect, "road traveled 10+ years nonconforming", "constitutes condition to legalize road", [], [], "", "10 years", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s223_940 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [], true⟩,
    ⟨⟨x28, "1/a", some 1⟩, [⟨.duty, "city governing body", "cause road to be surveyed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/b", some 2⟩, [⟨.duty, "city governing body", "cause written report with survey filed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/c", some 3⟩, [⟨.duty, "city governing body", "cause notice provided to abutting owners", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 4⟩, [⟨.right, "any person", "file controverting or new relevant information", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s223_945 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.duty, "city governing body", "provide compensation for encroaching structure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.duty, "person claiming compensation", "file claim before close of hearing", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "city governing body", "consider claim for damages", [], ["conditions 2/a through 2/d met"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/a", some 2⟩, [⟨.effect, "person knew structure would encroach", "disqualifies claim for damages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/b", some 3⟩, [⟨.effect, "person received original location damages", "disqualifies claim for damages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/c", some 4⟩, [⟨.effect, "person or grantor assented to road", "disqualifies claim for damages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/d", some 5⟩, [⟨.effect, "person found road in public use", "disqualifies claim for damages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 6⟩, [⟨.effect, "compensation allowed", "just compensation for structure removal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 7⟩, [⟨.power, "city governing body", "determine compensation and acquire structure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "5", some 8⟩, [⟨.power, "city governing body", "acquire property to alter legalized road", ["removal of structure not practical"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s223_950 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.duty, "city governing body", "determine public interest and enter order", [], [], "after considering matters presented", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.duty, "city governing body", "cause survey and monumentation by surveyor", ["legalizing a road"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "city governing body", "file survey map with county surveyor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 2⟩, [⟨.effect, "order filed under section", "conclusive proof road exists as described", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4", some 3⟩, [], true⟩,
    ⟨⟨x30, "4/a", some 4⟩, [⟨.effect, "conflicting road location records", "void", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4/b", some 5⟩, [⟨.effect, "road", "exists as shown on legalizing order", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def all : List Coverage := [c_s223_755, c_s223_760, c_s223_765, c_s223_770, c_s223_775, c_s223_805, c_s223_810, c_s223_815, c_s223_820, c_s223_825, c_s223_830, c_s223_835, c_s223_840, c_s223_845, c_s223_851, c_s223_856, c_s223_861, c_s223_866, c_s223_876, c_s223_878, c_s223_880, c_s223_882, c_s223_884, c_s223_886, c_s223_888, c_s223_900, c_s223_930, c_s223_935, c_s223_940, c_s223_945, c_s223_950]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s223_755, c_s223_760, c_s223_765, c_s223_770, c_s223_775, c_s223_805, c_s223_810, c_s223_815, c_s223_820, c_s223_825, c_s223_830, c_s223_835, c_s223_840, c_s223_845, c_s223_851, c_s223_856, c_s223_861, c_s223_866, c_s223_876, c_s223_878, c_s223_880, c_s223_882, c_s223_884, c_s223_886, c_s223_888, c_s223_900, c_s223_930, c_s223_935, c_s223_940, c_s223_945, c_s223_950].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T223.N1
