import UsLaw.Kernel.Norm
import States.OR.Code.T802.S0

namespace States.OR.Rules.Code.T802.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T802.«s802.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T802.«s802.012»
noncomputable abbrev x2 : Sec := States.OR.Code.T802.«s802.020»
noncomputable abbrev x3 : Sec := States.OR.Code.T802.«s802.031»
noncomputable abbrev x4 : Sec := States.OR.Code.T802.«s802.040»
noncomputable abbrev x5 : Sec := States.OR.Code.T802.«s802.050»
noncomputable abbrev x6 : Sec := States.OR.Code.T802.«s802.060»
noncomputable abbrev x7 : Sec := States.OR.Code.T802.«s802.070»
noncomputable abbrev x8 : Sec := States.OR.Code.T802.«s802.075»
noncomputable abbrev x9 : Sec := States.OR.Code.T802.«s802.087»
noncomputable abbrev x10 : Sec := States.OR.Code.T802.«s802.091»
noncomputable abbrev x11 : Sec := States.OR.Code.T802.«s802.100»
noncomputable abbrev x12 : Sec := States.OR.Code.T802.«s802.110»
noncomputable abbrev x13 : Sec := States.OR.Code.T802.«s802.112»
noncomputable abbrev x14 : Sec := States.OR.Code.T802.«s802.120»
noncomputable abbrev x15 : Sec := States.OR.Code.T802.«s802.125»
noncomputable abbrev x16 : Sec := States.OR.Code.T802.«s802.155»
noncomputable abbrev x17 : Sec := States.OR.Code.T802.«s802.160»
noncomputable abbrev x18 : Sec := States.OR.Code.T802.«s802.170»
noncomputable abbrev x19 : Sec := States.OR.Code.T802.«s802.175»
noncomputable abbrev x20 : Sec := States.OR.Code.T802.«s802.177»
noncomputable abbrev x21 : Sec := States.OR.Code.T802.«s802.179»
noncomputable abbrev x22 : Sec := States.OR.Code.T802.«s802.181»
noncomputable abbrev x23 : Sec := States.OR.Code.T802.«s802.183»
noncomputable abbrev x24 : Sec := States.OR.Code.T802.«s802.185»
noncomputable abbrev x25 : Sec := States.OR.Code.T802.«s802.187»
noncomputable abbrev x26 : Sec := States.OR.Code.T802.«s802.189»
noncomputable abbrev x27 : Sec := States.OR.Code.T802.«s802.191»
noncomputable abbrev x28 : Sec := States.OR.Code.T802.«s802.195»
noncomputable abbrev x29 : Sec := States.OR.Code.T802.«s802.200»
noncomputable abbrev x30 : Sec := States.OR.Code.T802.«s802.202»
noncomputable abbrev x31 : Sec := States.OR.Code.T802.«s802.210»
noncomputable abbrev x32 : Sec := States.OR.Code.T802.«s802.220»
noncomputable abbrev x33 : Sec := States.OR.Code.T802.«s802.230»
noncomputable abbrev x34 : Sec := States.OR.Code.T802.«s802.240»
noncomputable abbrev x35 : Sec := States.OR.Code.T802.«s802.250»
noncomputable abbrev x36 : Sec := States.OR.Code.T802.«s802.253»
noncomputable abbrev x37 : Sec := States.OR.Code.T802.«s802.255»
noncomputable abbrev x38 : Sec := States.OR.Code.T802.«s802.260»
noncomputable abbrev x39 : Sec := States.OR.Code.T802.«s802.270»
noncomputable abbrev x40 : Sec := States.OR.Code.T802.«s802.275»
noncomputable abbrev x41 : Sec := States.OR.Code.T802.«s802.278»
noncomputable abbrev x42 : Sec := States.OR.Code.T802.«s802.300»
noncomputable abbrev x43 : Sec := States.OR.Code.T802.«s802.310»
noncomputable abbrev x44 : Sec := States.OR.Code.T802.«s802.315»
noncomputable abbrev x45 : Sec := States.OR.Code.T802.«s802.320»
noncomputable abbrev x46 : Sec := States.OR.Code.T802.«s802.325»
noncomputable abbrev x47 : Sec := States.OR.Code.T802.«s802.329»
noncomputable abbrev x48 : Sec := States.OR.Code.T802.«s802.331»
noncomputable abbrev x49 : Sec := States.OR.Code.T802.«s802.340»
noncomputable abbrev x50 : Sec := States.OR.Code.T802.«s802.348»
noncomputable abbrev x51 : Sec := States.OR.Code.T802.«s802.350»
noncomputable abbrev x52 : Sec := States.OR.Code.T802.«s802.370»
noncomputable abbrev x53 : Sec := States.OR.Code.T802.«s802.500»
noncomputable abbrev x54 : Sec := States.OR.Code.T802.«s802.520»
noncomputable abbrev x55 : Sec := States.OR.Code.T802.«s802.530»
noncomputable abbrev x56 : Sec := States.OR.Code.T802.«s802.540»
noncomputable abbrev x57 : Sec := States.OR.Code.T802.«s802.550»
noncomputable abbrev x58 : Sec := States.OR.Code.T802.«s802.560»
noncomputable abbrev x59 : Sec := States.OR.Code.T802.«s802.565»
noncomputable abbrev x60 : Sec := States.OR.Code.T802.«s802.570»
noncomputable abbrev x61 : Sec := States.OR.Code.T802.«s802.600»

noncomputable def c_s802_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.duty, "Department of Transportation", "administer motor vehicle, aircraft and use fuel taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.duty, "Department of Transportation", "administer vehicle registration titling dealer and dismantler laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/c", some 3⟩, [⟨.duty, "Department of Transportation", "administer driving privilege laws under vehicle code", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/d", some 4⟩, [⟨.duty, "Department of Transportation", "administer vehicle operation size weight use limit laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/e", some 5⟩, [⟨.duty, "Department of Transportation", "administer ORS 820.130 and 820.140", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/f", some 6⟩, [⟨.duty, "Department of Transportation", "administer financial and future responsibility compliance laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 7⟩, [⟨.duty, "Director of Transportation", "act as reciprocity officer for ORS 802.500 and 802.520", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 8⟩, [⟨.power, "Director of Transportation", "execute reciprocity agreements under ORS 802.500 and 802.520", [], [], "", "", "", [], ""⟩,
        ⟨.right, "Director of Transportation", "receive actual and necessary expenses from department account", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Director of Transportation", "receive additional compensation for reciprocity service", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s802_012 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.power, "Department of Transportation", "adopt rules for nonpaper information acceptance and verification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.duty, "Department of Transportation", "address credit debit PIN or identification number use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.duty, "Department of Transportation", "address oral telephone electronic data entry acceptance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/c", some 3⟩, [⟨.duty, "Department of Transportation", "address non-handwritten signature identifiers for required certifications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 4⟩, [⟨.effect, "submission of information", "constitutes certification as to truth and accuracy", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s802_020 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "Department of Transportation", "procure supplies, employ clerical assistance and lease buildings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.duty, "Department of Transportation", "pay claims from vehicle code funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.permission, "Department of Transportation", "share leased building space with other state entities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.power, "Department of Transportation", "acquire real property or interests for office facilities", [], ["lacks required legislative or Emergency Board approval"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/a", some 4⟩, [⟨.power, "ways and means committee", "approve real property acquisition", [], [], "", "", "Legislative Assembly in session", [], ""⟩], true⟩,
    ⟨⟨x2, "4/b", some 5⟩, [⟨.power, "Emergency Board", "approve real property acquisition", [], [], "", "", "Legislative Assembly not in session", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s802_031 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.power, "Department of Transportation", "adopt rules authorizing winter recreation parking agents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.power, "Department of Transportation", "adopt rules designating vehicle dealers as agents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b/A", some 3⟩, [⟨.other, "Department of Transportation", "rules may authorize issuing certain permits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b/B", some 4⟩, [⟨.other, "Department of Transportation", "rules may authorize performing VIN inspections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 5⟩, [], true⟩,
    ⟨⟨x3, "2/a", some 6⟩, [⟨.duty, "designated vehicle dealer", "transmit title and registration documents and fees", [], [], "specified in ORS 822.042", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 7⟩, [⟨.duty, "designated vehicle dealer", "maintain records showing compliance", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s802_040 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "Department of Transportation", "specify minimum contents and means of reporting", [], [], "", "", "ORS 810.460, 811.725, 811.730, 811.735", [], ""⟩,
        ⟨.duty, "Department of Transportation", "consult with police before approving reporting means", [], [], "", "", "reports under ORS 810.460", [], ""⟩,
        ⟨.duty, "Department of Transportation", "require detailed information disclosing cause and conditions", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "make accident reporting forms available upon request", ["department adopts forms"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.duty, "Department of Transportation", "assure reporting means include totaled vehicle awareness", [], [], "", "", "ORS 811.725, 811.730, 811.735", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.duty, "Department of Transportation", "prescribe forms or means for financial responsibility", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s802_050 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.permission, "Department of Transportation", "compile, publish and distribute vehicle code book", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "establish and collect reasonable fee for books", [], ["employees of department"], "", "", "", [], ""⟩,
        ⟨.effect, "fee established for books", "shall not exceed compilation and distribution costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "Department of Transportation", "publish statistical information from accident reports", [], [], "annually or more frequently", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.duty, "Department of Transportation", "make headlight and passing light rules available", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s802_060 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], true⟩,
    ⟨⟨x6, "1", some 0⟩, [⟨.permission, "Department of Transportation", "apply for and receive traffic safety moneys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.permission, "Department of Transportation", "enter contracts, employ personnel and receive moneys", [], ["conflict with applicable state statutes"], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s802_070 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.duty, "Department of Transportation", "assist schools in promoting highway safety", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "carry on projects preventing motor vehicle accidents", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s802_075 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.duty, "Department of Transportation", "adopt rules approving accident prevention course", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "include course contents and organization qualifications rules", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s802_087 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.duty, "Department of Transportation and Corrections", "jointly adopt rules and interagency agreements", [], [], "prior to offender's release", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s802_091 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "Department of Transportation", "pay removal costs for vehicle cargo debris", ["death of person 18 or younger", "accident occurred on state highway", "surviving family otherwise responsible", "no insurance available"], ["deceased engaged in crime", "vehicle not insured under policy"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x10, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x10, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x10, "2", some 5⟩, [], true⟩,
    ⟨⟨x10, "2/a", some 6⟩, [], true⟩,
    ⟨⟨x10, "2/b", some 7⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s802_100 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [], true⟩,
    ⟨⟨x11, "1", some 0⟩, [⟨.establishment, "Driver and Motor Vehicle Suspense Account", "suspense account in State Treasury", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "transfer remaining money to Administrative Account", [], [], "monthly on or before 15th", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.establishment, "Driver and Motor Vehicle Services Administrative Account", "account for payment of administrative expenses", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "transfer remaining money to State Highway Fund", [], [], "monthly on or before 15th", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.establishment, "Passenger Rail Transportation Account", "separate account in State Treasury", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "moneys in Passenger Rail Transportation Account", "used for passenger rail programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 3⟩, [⟨.establishment, "Revolving Account for Emergency Cash Advances", "separate account for emergency cash advances", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s802_110 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [], true⟩,
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "Department of Transportation", "deposit moneys in Suspense Account", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "Department of Transportation", "return incorrect or incomplete check or money-order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [], true⟩,
    ⟨⟨x12, "2/a", some 2⟩, [⟨.duty, "Department of Transportation", "pay approved refunds from Suspense Account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/b", some 3⟩, [⟨.duty, "Department of Transportation", "transfer specified moneys from Suspense Account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/c", some 4⟩, [⟨.duty, "Department of Transportation", "pay student driver fees to State Treasurer", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "moneys deposited in Student Driver Training Fund", "continuously appropriated to department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/c/A", some 5⟩, [⟨.appropriation, "moneys deposited in Student Driver Training Fund", "pay administration expenses", [], [], "", "up to 10 percent per biennium", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/c/B", some 6⟩, [⟨.appropriation, "moneys deposited in Student Driver Training Fund", "reimburse school districts and driving schools", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/d", some 7⟩, [⟨.duty, "Department of Transportation", "pay motorcycle safety moneys to State Treasurer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/e", some 8⟩, [⟨.duty, "Department of Transportation", "place customized plate moneys in Rail Account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "moneys in Passenger Rail Transportation Account", "continuously appropriated for passenger rail programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/f", some 9⟩, [⟨.duty, "Department of Transportation", "pay local registration fees to counties districts", [], [], "at least monthly", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/g", some 10⟩, [⟨.duty, "Department of Transportation", "disburse moneys collected for other funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 11⟩, [⟨.duty, "Department of Transportation", "refund excess or erroneous payment from Suspense", [], ["claim after 12 months"], "", "", "", [], ""⟩,
        ⟨.appropriation, "refunds payable under this subsection", "continuously appropriated", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "Department of Transportation", "refund excess payment without filed claim", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "claimant", "file refund claim within 12 months", [], ["ORS 319.290, 319.375, 319.820, 319.831"], "within 12 months after payment", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 12⟩, [⟨.duty, "Department of Transportation", "pay general administrative expenses from Administrative Account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/a", some 13⟩, [⟨.duty, "Department of Transportation", "pay winter parking permit expenses from permits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/b", some 14⟩, [⟨.duty, "Department of Transportation", "pay snowmobile administration expenses from collected fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/c", some 15⟩, [⟨.duty, "Department of Transportation", "pay snowmobile withholding determination expenses from fees", [], [], "", "maximum $10,000 per biennium", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/d", some 16⟩, [⟨.duty, "Department of Transportation", "retain moneys for Student Driver Fund expenses", [], [], "", "maximum $15,000 per biennium", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5", some 17⟩, [⟨.duty, "Department of Transportation", "transfer unused moneys to State Highway Fund", [], ["otherwise provided in subsection"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5/a", some 18⟩, [⟨.permission, "Department of Transportation", "make sums available for highway bonds payment", ["Director certifies principal or interest due"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5/b", some 19⟩, [⟨.prohibition, "Department of Transportation", "use ORS 367.605 moneys for bonds", ["insufficient amounts in State Highway Fund"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "6", some 20⟩, [], true⟩,
    ⟨⟨x12, "6/a", some 21⟩, [⟨.duty, "Department of Transportation", "transfer ORS 802.120 moneys to Highway Fund", [], [], "before July 31 of each year", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "6/b", some 22⟩, [⟨.duty, "Department of Transportation", "transfer snowmobile registration moneys to Highway Fund", [], [], "within 30 days after quarter", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "6/c", some 23⟩, [⟨.duty, "Department of Transportation", "transfer winter parking permit moneys to Fund", [], [], "within 30 days after quarter", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "7", some 24⟩, [], true⟩,
    ⟨⟨x12, "7/a", some 25⟩, [⟨.appropriation, "winter recreation parking permit moneys and interest", "used to enforce permit and remove snow", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "7/a/A", some 26⟩, [⟨.appropriation, "remaining winter recreation parking permit moneys", "used to maintain parking and snowmobile facilities", ["approved by Advisory Committee"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "7/a/B", some 27⟩, [⟨.appropriation, "remaining winter recreation parking permit moneys", "used to develop winter recreation parking locations", ["approved by Advisory Committee"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "7/a/C", some 28⟩, [⟨.appropriation, "remaining winter recreation parking permit moneys", "carried over for subsequent years", ["approved by Advisory Committee"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "7/b", some 29⟩, [⟨.appropriation, "snowmobile registration and ORS 802.120 moneys", "used for multiuse trails and snowmobile facilities", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "moneys received under ORS 802.120", "used for enforcement of specified statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "8", some 30⟩, [⟨.duty, "Department of Transportation", "maintain Revolving Account for Emergency Cash Advances", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "Department of Transportation", "pay dishonored remittances and emergency cash advances", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "moneys in revolving account", "continuously appropriated", [], [], "", "maximum $40,000", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "keep revolving account on deposit with Treasurer", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Treasurer", "honor and pay checks against revolving account", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30]⟩

noncomputable def c_s802_112 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.power, "Department of Transportation", "impose surcharge on fee for alternative transaction", ["rules adopted specifying transactions"], [], "", "", "", [], ""⟩,
        ⟨.permission, "Department of Transportation", "add surcharge to offset credit card fees", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Department of Transportation", "impose surcharge before adopting specifying rules", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s802_120 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.effect, "motor vehicle fuel for snowmobiles", "considered nonhighway use of fuel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.duty, "Director of Transportation", "withhold taxes paid on snowmobile fuel", [], [], "during June of each year", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.effect, "moneys withheld by director", "subject to disposition under ORS 802.110", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 3⟩, [⟨.duty, "Director of Transportation", "establish reasonable manner to determine withheld amount", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s802_125 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "Department of Transportation", "transfer all-terrain vehicle fuel amounts to Parks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [], true⟩,
    ⟨⟨x15, "2/a", some 2⟩, [⟨.effect, "unrefunded fuel tax under ORS 319.020, 319.530", "subject to transfer under subsection (1)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/b", some 3⟩, [⟨.effect, "special use fuel license fees", "subject to transfer under subsection (1)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 4⟩, [⟨.duty, "Department of Transportation", "determine transfer amount at quarterly intervals", [], [], "quarterly intervals", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s802_155 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.establishment, "Safety Education Fund", "fund separate and distinct from General Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "interest earned by Safety Education Fund", "credited to fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.appropriation, "moneys in Safety Education Fund", "continuously appropriated for safety education programs", ["injury prevention education", "funded under 23 USC 402", "found effective", "operate statewide"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x16, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x16, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x16, "2/d", some 5⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s802_160 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.duty, "Department of Transportation", "apply reinstatement fees to notices and programs", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s802_170 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.power, "Department of Transportation", "charge dishonored check fee under ORS 30.701", ["check returned or card payment not received"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1", some 0⟩, [⟨.power, "Department of Transportation", "suspend, cancel or refuse vehicle registration title", ["fee under section not paid"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.power, "Department of Transportation", "cancel or refuse driver license or permit", ["fee under section not paid"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [⟨.power, "Department of Transportation", "authorize employee or police to seize evidence", ["fee under section not paid"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 3⟩, [⟨.power, "Department of Transportation", "refuse further transactions until fee paid", ["evidence not recovered", "fee unpaid"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s802_175 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [], true⟩,
    ⟨⟨x19, "1", some 0⟩, [⟨.definition, "Motor vehicle record", "record pertaining to driving privileges, ID, title, registration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.definition, "Person", "individual, organization or entity excluding Oregon state agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [], true⟩,
    ⟨⟨x19, "3/a", some 3⟩, [⟨.definition, "Personal information", "driver license, permit or ID card number", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/b", some 4⟩, [⟨.definition, "Personal information", "name", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/c", some 5⟩, [⟨.definition, "Personal information", "address excluding five-digit zip code", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/d", some 6⟩, [⟨.definition, "Personal information", "telephone number", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s802_177 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.prohibition, "DOT, officer, employee, contractor", "disclose motor vehicle record personal info", [], ["ORS 802.179"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.prohibition, "Department of Transportation", "disclose emergency contact info from record", [], ["ORS 802.275"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s802_179 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.duty, "Department of Transportation", "disclose personal info to government agency", [], [], "", "", "governmental functions", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.duty, "Department of Transportation", "disclose personal info under federal Acts", [], [], "", "", "safety, emissions, recalls, dealer monitoring", [], ""⟩], true⟩,
    ⟨⟨x21, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x21, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x21, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x21, "2/d", some 5⟩, [], true⟩,
    ⟨⟨x21, "2/e", some 6⟩, [], true⟩,
    ⟨⟨x21, "3/a", some 8⟩, [], true⟩,
    ⟨⟨x21, "3/a/A", some 9⟩, [⟨.duty, "Department of Transportation", "disclose personal info to business", ["business legitimate", "verifying info accuracy"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/a/B", some 10⟩, [], true⟩,
    ⟨⟨x21, "3/a/B/i", some 11⟩, [⟨.duty, "Department of Transportation", "disclose personal info to business", ["business legitimate", "correcting info", "prevent fraud"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/a/B/ii", some 12⟩, [⟨.duty, "Department of Transportation", "disclose personal info to business", ["business legitimate", "correcting info", "pursue remedies"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/a/B/iii", some 13⟩, [⟨.duty, "Department of Transportation", "disclose personal info to business", ["business legitimate", "correcting info", "debt or security"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3/b", some 14⟩, [⟨.power, "Department of Transportation", "adopt rules on business legitimacy evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 15⟩, [], true⟩,
    ⟨⟨x21, "4/a", some 16⟩, [⟨.duty, "Department of Transportation", "disclose personal info to attorney, financial institution, collector", [], [], "", "", "legal proceeding uses", [], ""⟩], true⟩,
    ⟨⟨x21, "4/b", some 17⟩, [⟨.duty, "Department of Transportation", "disclose personal info to process server", [], [], "", "", "service in legal proceedings", [], ""⟩], true⟩,
    ⟨⟨x21, "5", some 18⟩, [⟨.duty, "Department of Transportation", "disclose non-name personal info to researcher", [], [], "", "", "health or educational research", [], ""⟩], true⟩,
    ⟨⟨x21, "6", some 19⟩, [⟨.duty, "Department of Transportation", "disclose personal info to insurer or self-insured", [], [], "", "", "claims, antifraud, underwriting, rating", [], ""⟩], true⟩,
    ⟨⟨x21, "7", some 20⟩, [⟨.duty, "Department of Transportation", "disclose vehicle interest personal info to notifier", [], [], "", "", "constitutional, statutory or ordinance notice", [], ""⟩], true⟩,
    ⟨⟨x21, "7/a", some 21⟩, [⟨.duty, "Department of Transportation", "disclose vehicle interest personal info to tow companies", [], [], "", "", "giving required notice", [], ""⟩], true⟩,
    ⟨⟨x21, "7/b", some 22⟩, [⟨.duty, "Department of Transportation", "disclose vehicle interest personal info to lienholders", [], [], "", "", "giving required notice", [], ""⟩], true⟩,
    ⟨⟨x21, "7/c", some 23⟩, [⟨.duty, "Department of Transportation", "disclose vehicle interest info to ownership actors", [], [], "", "", "giving required notice", [], ""⟩], true⟩,
    ⟨⟨x21, "8", some 24⟩, [⟨.duty, "Department of Transportation", "disclose personal info to private security professional", [], [], "", "", "determining parked vehicle ownership", [], ""⟩], true⟩,
    ⟨⟨x21, "9", some 25⟩, [⟨.duty, "Department of Transportation", "disclose personal info to commercial driver employer", [], [], "", "", "verify commercial driver info", [], ""⟩], true⟩,
    ⟨⟨x21, "10", some 26⟩, [⟨.duty, "Department of Transportation", "disclose personal info to private toll operator", [], [], "", "", "collecting tolls", [], ""⟩], true⟩,
    ⟨⟨x21, "11", some 27⟩, [⟨.prohibition, "Department of Transportation", "disclose personal info for bulk distributors", [], ["this subsection"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "11/a", some 28⟩, [⟨.duty, "Department of Transportation", "ensure individuals may request bulk disclosure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "11/b", some 29⟩, [⟨.duty, "Department of Transportation", "ensure bulk info used solely for surveys, marketing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "12", some 30⟩, [⟨.duty, "Department of Transportation", "disclose personal info with notarized permission", ["individual provides notarized written permission"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "13", some 31⟩, [], true⟩,
    ⟨⟨x21, "13/a", some 32⟩, [⟨.duty, "information disseminator requester", "file $25000 performance bond with department", [], [], "", "$25,000", "", [], ""⟩], true⟩,
    ⟨⟨x21, "13/b", some 33⟩, [], true⟩,
    ⟨⟨x21, "13/b/A", some 34⟩, [⟨.duty, "disseminator", "agree in contract not to bulk distribute", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "13/b/B", some 35⟩, [⟨.duty, "disseminator", "agree to provide only to authorized entities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "13/b/C", some 36⟩, [⟨.duty, "disseminator", "maintain method to delay disclosure two days", [], [], "up to two days", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "14", some 37⟩, [⟨.duty, "Department of Transportation", "disclose personal info to news media", [], [], "", "", "motor vehicle operation or public safety", [], ""⟩], true⟩,
    ⟨⟨x21, "15", some 38⟩, [⟨.duty, "Department of Transportation", "disclose personal information under ORS 802.220(5)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "16", some 39⟩, [⟨.power, "Department of Transportation", "adopt rules releasing personal info to lienholders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "17", some 40⟩, [⟨.power, "Department of Transportation", "adopt rules releasing info to accident victims", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "18", some 41⟩, [⟨.duty, "Department of Transportation", "disclose personal info to licensed private investigator", ["investigator proves required bond or insurance"], [], "", "$5,000", "", [], ""⟩], true⟩,
    ⟨⟨x21, "19", some 42⟩, [⟨.duty, "Department of Transportation", "disclose personal info to procurement organization", [], [], "", "", "facilitating anatomical gifts", [], ""⟩], true⟩,
    ⟨⟨x21, "20", some 43⟩, [⟨.duty, "Department of Transportation", "disclose personal info to humane special agent", ["upon request"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43]⟩

noncomputable def c_s802_181 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], true⟩,
    ⟨⟨x22, "1/a", some 1⟩, [⟨.duty, "authorized personal info recipient", "resell or redisclose only to authorized recipient", [], ["subsections (2) to (5)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/b", some 2⟩, [⟨.duty, "authorized personal info recipient", "resell or redisclose only for authorized purposes", [], ["subsections (2) to (5)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 3⟩, [⟨.prohibition, "researcher recipient", "resell or redisclose personal information", [], ["ORS 802.179 (5)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 4⟩, [⟨.prohibition, "bulk recipient", "resell or redisclose personal information", [], ["ORS 802.179 (11)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 5⟩, [⟨.prohibition, "news media recipient", "resell or redisclose personal information", [], ["ORS 802.179 (14)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5", some 6⟩, [⟨.prohibition, "recipient of personal information", "sell or redisclose to disseminator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "6", some 7⟩, [⟨.duty, "authorized reseller or rediscloser", "keep recipient and purpose records for five years", [], ["representative of news media"], "5 years", "", "", [], ""⟩,
        ⟨.duty, "authorized reseller or rediscloser", "make kept records available upon request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "7", some 8⟩, [⟨.prohibition, "procurement organization recipient", "resell or redisclose personal information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "8", some 9⟩, [⟨.exemption, "State of Oregon", "immune from liability for resale or redisclosure", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s802_183 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.power, "Department of Transportation", "establish fees reimbursing actual costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.power, "Department of Transportation", "adopt rules on requester conditions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/a", some 2⟩, [⟨.power, "Department of Transportation", "adopt rules requiring requester identity assurance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/b", some 3⟩, [⟨.power, "Department of Transportation", "adopt rules requiring assurance of intended uses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/c", some 4⟩, [⟨.power, "Department of Transportation", "adopt rules showing required individual permission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/d", some 5⟩, [⟨.power, "Department of Transportation", "adopt rules requiring written request form", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s802_185 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.power, "Department of Transportation", "establish procedure mailing unauthorized requests to individual", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s802_187 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.prohibition, "Department of Transportation", "disclose personal information barred by other statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.right, "individual", "access own personal info in vehicle records", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s802_189 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.penalty, "knowing violator", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s802_191 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.right, "aggrieved person", "bring civil action for intentional violation", [], [], "", "actual damages or $2,500 min", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.power, "aggrieved person, prosecutor, AG", "obtain relief to enforce provisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 2⟩, [⟨.duty, "violator causing state liability", "indemnify state from liabilities and costs", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s802_195 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [], true⟩,
    ⟨⟨x28, "1/a", some 1⟩, [⟨.definition, "Motor vehicle record", "record pertaining to driving privileges, ID, title, registration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/b", some 2⟩, [⟨.definition, "Person", "meaning given in ORS 802.175", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 3⟩, [], true⟩,
    ⟨⟨x28, "2/a", some 4⟩, [⟨.prohibition, "DOT, officer, employee, contractor", "disclose individual's Social Security number", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/b", some 5⟩, [⟨.prohibition, "DOT, officer, employee, contractor", "disclose whether person provided SSN", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 6⟩, [⟨.power, "Department of Transportation", "disclose SSN or lack thereof to agency", ["upon request of government agency", "governmental functions"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "disclose SSN or lack thereof to agency", ["as required by law"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "4", some 7⟩, [⟨.prohibition, "Oregon government agency recipient", "redisclose Social Security number", [], ["as required by law"], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon government agency recipient", "keep records of receiving agencies for 5 years", [], [], "5 years", "", "", [], ""⟩,
        ⟨.duty, "Oregon government agency recipient", "make redisclosure records available on request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "5", some 8⟩, [⟨.power, "Department of Transportation", "establish fees reimbursing actual costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "6", some 9⟩, [⟨.right, "individual", "access own SSN in vehicle records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "7", some 10⟩, [⟨.penalty, "knowing violator", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "8", some 11⟩, [⟨.right, "aggrieved person", "bring civil action for SSN violation", [], [], "", "actual damages or $2,500 min", "", [], ""⟩], true⟩,
    ⟨⟨x28, "9", some 12⟩, [⟨.power, "aggrieved person, prosecutor, AG", "obtain relief to enforce section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "10", some 13⟩, [⟨.duty, "violator causing state liability", "indemnify state from liabilities and claims", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s802_200 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [], true⟩,
    ⟨⟨x29, "1", some 0⟩, [⟨.duty, "Department of Transportation", "maintain vehicle titling records in Oregon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x29, "1/a/A", some 2⟩, [⟨.duty, "Department of Transportation", "record owner and security interest holders", [], ["dealer debtor inventory held for sale"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/a/B", some 3⟩, [⟨.duty, "Department of Transportation", "record name of vehicle lessor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/a/C", some 4⟩, [⟨.duty, "Department of Transportation", "record vehicle description", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/a/D", some 5⟩, [⟨.duty, "Department of Transportation", "record whether certificate of title issued", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/b", some 6⟩, [⟨.duty, "Department of Transportation", "indicate reconstructed antique vehicle status", ["antique vehicle is reconstructed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/c", some 7⟩, [⟨.duty, "Department of Transportation", "indicate vehicle is a replica", ["vehicle is replica"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/d", some 8⟩, [⟨.power, "Department of Transportation", "include convenient or appropriate titling information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/e", some 9⟩, [⟨.duty, "Department of Transportation", "maintain odometer disclosures and readings; electronically", [], [], "", "", "most recent version", [], ""⟩], true⟩,
    ⟨⟨x29, "1/f", some 10⟩, [⟨.duty, "Department of Transportation", "indicate totaled vehicle status", ["reported totaled under 819.012 or 819.014"], ["theft and recovered"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 11⟩, [⟨.duty, "Department of Transportation", "retain record of out-of-state odometer readings", ["vehicle registered or titled in state"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 12⟩, [⟨.duty, "Department of Transportation", "maintain vehicle registration records", [], ["ORS 826.003"], "", "", "", [], ""⟩,
        ⟨.permission, "Department of Transportation", "store registration records with titling records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/a", some 13⟩, [], true⟩,
    ⟨⟨x29, "3/a/A", some 14⟩, [⟨.duty, "Department of Transportation", "record assigned registration plate number", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/a/B", some 15⟩, [⟨.duty, "Department of Transportation", "record vehicle owner name", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/a/C", some 16⟩, [⟨.duty, "Department of Transportation", "record vehicle description and identification number", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/a/D", some 17⟩, [⟨.duty, "Department of Transportation", "indicate totaled vehicle status", ["reported totaled under 819.012 or 819.014"], ["theft and recovered"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3/b", some 18⟩, [⟨.power, "Department of Transportation", "include convenient or appropriate registration information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 19⟩, [⟨.duty, "Department of Transportation", "maintain dealer regulation records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/a", some 20⟩, [⟨.duty, "Department of Transportation", "include application for dealer certificate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/b", some 21⟩, [⟨.duty, "Department of Transportation", "maintain alphabetical index of dealer applicants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4/c", some 22⟩, [⟨.duty, "Department of Transportation", "maintain numerical index by dealer number", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "5", some 23⟩, [⟨.duty, "Department of Transportation", "maintain file on canceled title records", [], [], "", "", "canceled under ORS 819.030", [], ""⟩], true⟩,
    ⟨⟨x29, "6", some 24⟩, [⟨.duty, "Department of Transportation", "maintain record of 802.500/802.520 agreements or declarations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "7", some 25⟩, [⟨.duty, "Department of Transportation", "maintain records of Revolving Account transactions", [], [], "", "", "ORS 802.100", [], ""⟩], true⟩,
    ⟨⟨x29, "8", some 26⟩, [⟨.duty, "Department of Transportation", "maintain records of licenses, permits, IDs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "8/a", some 27⟩, [⟨.duty, "Department of Transportation", "maintain index by name and number", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "8/b", some 28⟩, [⟨.duty, "Department of Transportation", "maintain supporting documentation of credentials issued", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "8/c", some 29⟩, [⟨.duty, "Department of Transportation", "maintain application for license, permit, or ID", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "8/d", some 30⟩, [⟨.duty, "Department of Transportation", "maintain records of suspended, revoked, canceled credentials", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "8/e/A", some 32⟩, [⟨.duty, "Department of Transportation", "record Social Security number or written statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "8/e/B", some 33⟩, [⟨.definition, "driver license, permit or ID", "credential not Real ID or CDL/CLP", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "8/e/B/i", some 34⟩, [], true⟩,
    ⟨⟨x29, "8/e/B/ii", some 35⟩, [], true⟩,
    ⟨⟨x29, "8/e/B/iii", some 36⟩, [], true⟩,
    ⟨⟨x29, "8/f", some 37⟩, [⟨.duty, "Department of Transportation", "record SSN or USDOT-approved identifier", [], [], "", "", "commercial driver licenses and permits", [], ""⟩], true⟩,
    ⟨⟨x29, "8/g", some 38⟩, [⟨.duty, "Department of Transportation", "record SSN or proof of ineligibility", [], [], "", "", "Real ID credentials", [], ""⟩], true⟩,
    ⟨⟨x29, "8/h", some 39⟩, [⟨.duty, "Department of Transportation", "maintain emergency contact information under ORS 802.275", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "9", some 40⟩, [⟨.duty, "Department of Transportation", "maintain two-part employment and nonemployment record", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "9/a", some 41⟩, [⟨.duty, "Department of Transportation", "maintain records for required persons; adopt rules", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "maintain record for person without Oregon record", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "9/b", some 42⟩, [⟨.duty, "Department of Transportation", "include drug tests, accidents, suspensions, convictions", [], [], "", "", "employment driving record", [], ""⟩,
        ⟨.prohibition, "Department of Transportation", "release drug test results", [], ["in accordance with ORS 802.202"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "9/b/A", some 43⟩, [⟨.effect, "employment driving record", "applies when driving in course of employment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "9/b/B", some 44⟩, [⟨.effect, "employment driving record", "applies when carrying persons or property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "9/b/C", some 45⟩, [⟨.effect, "employment driving record", "applies when collecting or delivering mail", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "9/b/D", some 46⟩, [⟨.effect, "employment driving record", "applies when driving authorized emergency vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "9/b/E", some 47⟩, [⟨.effect, "employment driving record", "applies when driving commercial motor vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "9/b/F", some 48⟩, [⟨.effect, "employment driving record", "applies in government public works employment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "9/c", some 49⟩, [], true⟩,
    ⟨⟨x29, "9/c/A", some 50⟩, [⟨.duty, "Department of Transportation", "include other required reported vehicle accidents", [], [], "", "", "nonemployment driving record", [], ""⟩], true⟩,
    ⟨⟨x29, "9/c/B", some 51⟩, [⟨.duty, "Department of Transportation", "include suspensions, cancellations and revocations", [], [], "", "", "nonemployment driving record", [], ""⟩], true⟩,
    ⟨⟨x29, "9/c/C", some 52⟩, [⟨.duty, "Department of Transportation", "include violations, speed convicted, and posted speed", [], [], "", "", "nonemployment driving record", [], ""⟩], true⟩,
    ⟨⟨x29, "9/c/D", some 53⟩, [⟨.duty, "Department of Transportation", "include diversion agreements under ORS 813.220", [], [], "within preceding 15 years", "", "nonemployment driving record", [], ""⟩], true⟩,
    ⟨⟨x29, "9/d", some 54⟩, [⟨.power, "Department of Transportation", "record correspondence, interviews, driver improvement status", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "9/e", some 55⟩, [⟨.power, "Department of Transportation", "request or receive out-of-state driving records", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "adopt rules; apply out-of-state record entries", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "9/f", some 56⟩, [⟨.duty, "Department of Transportation", "note suspension was for failure to appear", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "9/g", some 57⟩, [⟨.duty, "Department of Transportation", "devise and implement violation-offense notation method", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "alternative agreed method", "satisfies duty to devise notation method", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "10", some 58⟩, [⟨.duty, "Department of Transportation", "maintain accident reports filed with department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "11", some 59⟩, [⟨.duty, "Department of Transportation", "maintain records of returned checks/money orders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "12", some 60⟩, [⟨.duty, "Department of Transportation", "maintain trip permit records under ORS 803.600", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "12/a", some 61⟩, [⟨.duty, "Department of Transportation", "record vehicle description identifying vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "12/b", some 62⟩, [⟨.duty, "Department of Transportation", "record person to whom permit issued", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "12/c", some 63⟩, [⟨.duty, "Department of Transportation", "record when permit was issued", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "12/d", some 64⟩, [⟨.duty, "Department of Transportation", "record type of permit issued", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "12/e", some 65⟩, [⟨.duty, "Department of Transportation", "record maximum allowable registration weight", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "12/f", some 66⟩, [⟨.power, "Department of Transportation", "record other appropriate or convenient information", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56, some 57, some 58, some 59, some 60, some 61, some 62, some 63, some 64, some 65, some 66]⟩

noncomputable def c_s802_202 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.duty, "Department of Transportation", "disclose drug test results", ["requester provides written permission from subject"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s802_210 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.exemption, "Department of Transportation", "not required to maintain expiration notification records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1", some 0⟩, [⟨.exemption, "Department of Transportation", "not required to maintain 803.450 registration records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.exemption, "Department of Transportation", "not required to maintain 807.140 credential records", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s802_220 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.effect, "vehicle records under ORS 802.200", "are public records", [], ["ORS 802.177", "ORS 805.060"], "", "", "", [], ""⟩,
        ⟨.effect, "records under ORS 805.060", "not public; exempt from public inspection", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "charge ORS 802.230 fee for vehicle info", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [⟨.power, "Department of Transportation", "charge fee for driver license/permit information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3", some 2⟩, [⟨.right, "any person", "inspect judgment and conviction records", [], [], "during reasonable business hours", "", "", [], ""⟩,
        ⟨.prohibition, "Department of Transportation", "release personal information under ORS 802.175", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "4", some 3⟩, [⟨.duty, "Department of Transportation", "furnish certified abstracts of driving record", ["upon request"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "furnish only nonemployment abstract", ["employment abstract not specifically requested"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Department of Transportation", "release personal information under ORS 802.175", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "collect fee under ORS 802.230 for abstracts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "4/a", some 4⟩, [⟨.prohibition, "Department of Transportation", "include accidents/convictions over three years old", [], ["request under ORS 746.265 (3)"], "exceeding three years", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "4/b", some 5⟩, [⟨.prohibition, "Department of Transportation", "include suspension after receiving reinstatement notice", [], ["request under ORS 746.265 (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "4/c", some 6⟩, [⟨.prohibition, "Department of Transportation", "include diversion agreements over three years old", [], ["request under ORS 746.265 (3)"], "exceeding three years", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "5", some 7⟩, [⟨.effect, "accident reports filed with department", "without prejudice; confidential for agency use", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "use confidential reports to provide certain information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "5/a", some 8⟩, [], true⟩,
    ⟨⟨x32, "5/a/A", some 9⟩, [⟨.duty, "Department of Transportation", "disclose identity of vehicle owner/occupants/registration", ["requested by party, family, or representative"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "5/a/B", some 10⟩, [⟨.duty, "Department of Transportation", "disclose names of insurers of vehicle", ["requested by party, family, or representative"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "5/a/C", some 11⟩, [⟨.duty, "Department of Transportation", "disclose names of witnesses to accident", ["requested by party, family, or representative"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "5/b", some 12⟩, [⟨.duty, "Department of Transportation", "furnish certificate showing whether report made", ["upon demand of reporter or court"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "6", some 13⟩, [⟨.power, "Department of Transportation", "furnish driving record to another jurisdiction", ["upon request of other jurisdiction"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "7", some 14⟩, [⟨.duty, "Department of Transportation", "tabulate accident reports; publish statistical information", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "analyze accident reports to develop statistical information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "8", some 15⟩, [⟨.effect, "trip permit records under ORS 802.200", "are public records", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "charge fee for trip permit records", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Department of Transportation", "release personal information under ORS 802.175", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "9", some 16⟩, [⟨.effect, "odometer reading records under ORS 802.200", "are public records", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "separately furnish odometer information; charge fee", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Department of Transportation", "release personal information under ORS 802.175", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "10", some 17⟩, [⟨.definition, "law enforcement agency", "meaning given that term in ORS 811.747", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s802_230 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [⟨.power, "Department of Transportation", "establish reasonable vehicle registration records fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [⟨.power, "Department of Transportation", "establish reasonable driver license/permit records fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 2⟩, [⟨.power, "Department of Transportation", "establish reasonable driving record abstract fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4", some 3⟩, [⟨.power, "Department of Transportation", "establish reasonable trip permit records fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "5", some 4⟩, [⟨.power, "Department of Transportation", "establish reasonable vehicle odometer records fee", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s802_240 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.effect, "record of title in department files", "prima facie evidence of ownership or possession", [], ["salvage titles unless record is title"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1/a", some 1⟩, [⟨.procedure, "party", "prove ownership by original title certificate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1/b", some 2⟩, [⟨.procedure, "party", "prove ownership by certified copy of record", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 3⟩, [⟨.effect, "certified sealed driver copy", "admissible without extrinsic evidence of authenticity", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "certified sealed driver copy", "prima facie evidence of stated facts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 4⟩, [], true⟩,
    ⟨⟨x34, "3/a", some 5⟩, [⟨.effect, "certified driving record copy", "admissible in ORS 813.200-813.270 proceedings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3/b", some 6⟩, [⟨.effect, "certified driving record copy", "prima facie evidence of convictions shown", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3/c", some 7⟩, [⟨.effect, "certified driving record copy", "prima facie evidence of DUII diversion participation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "4", some 8⟩, [⟨.prohibition, "party", "admit or refer to designated records/actions", [], [], "", "", "trial of damages action", [], ""⟩], true⟩,
    ⟨⟨x34, "4/a", some 9⟩, [⟨.effect, "collision report", "inadmissible as negligence or due care evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "4/b", some 10⟩, [⟨.effect, "credential suspension or revocation action", "inadmissible as negligence or due care evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "4/c", some 11⟩, [⟨.effect, "deposit of financial responsibility security", "inadmissible as negligence or due care evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "5", some 12⟩, [⟨.prohibition, "any person", "use collision report as evidence in trial", [], ["as provided in subsection (5)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "5/a", some 13⟩, [⟨.procedure, "party", "use certificate solely to prove report compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "5/b", some 14⟩, [], true⟩,
    ⟨⟨x34, "5/b/A", some 15⟩, [⟨.procedure, "party", "use collision report in hearing regarding reporting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "5/b/B", some 16⟩, [⟨.procedure, "party", "use collision report regarding financial responsibility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "6", some 17⟩, [⟨.effect, "certified security interest application copy", "proof of date of perfection", [], ["date invalid under ORS 803.097"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "7", some 18⟩, [⟨.effect, "health care provider report", "confidential; inadmissible in civil or criminal action", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "party", "use health provider report in administrative hearing", [], [], "", "", "driver qualification hearings or appeals", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s802_250 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.permission, "eligible public employee", "request records contain employer address instead", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/a", some 1⟩, [⟨.procedure, "request", "be on department form verifying employment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/b", some 2⟩, [⟨.procedure, "request", "contain employer verification of employment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 3⟩, [⟨.duty, "Department of Transportation", "substitute employer address for residence address", ["upon receipt of request and verification"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "indicate address is employment address", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "eligible public employee", "enter employer address on department forms", ["while request is in effect"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 4⟩, [⟨.duty, "public agency", "notify department of employee termination", [], [], "within 30 days", "", "", [], ""⟩,
        ⟨.duty, "eligible public employee", "notify department of address change", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "4", some 5⟩, [⟨.permission, "household member", "request records continue containing employer address", ["employee killed in line of duty"], [], "up to four years", "", "", [], ""⟩,
        ⟨.duty, "household member", "notify department of address change", [], [], "on or before four-year period ends", "", "", [], ""⟩,
        ⟨.procedure, "request under subsection 4", "be on department form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5", some 6⟩, [], true⟩,
    ⟨⟨x35, "5/a", some 7⟩, [⟨.definition, "eligible employee", "State Board of Parole member", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5/b", some 8⟩, [⟨.definition, "eligible employee", "Corrections Director or custody institution employee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5/c", some 9⟩, [⟨.definition, "eligible employee", "parole officer or Release Center custody employee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5/d", some 10⟩, [⟨.definition, "eligible employee", "police officer appointed under cited statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5/e", some 11⟩, [⟨.definition, "eligible employee", "brand inspector employee of Agriculture Department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5/f", some 12⟩, [⟨.definition, "eligible employee", "Criminal Justice Division investigator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5/g", some 13⟩, [⟨.definition, "eligible employee", "corrections officer under ORS 181A.355", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5/h", some 14⟩, [⟨.definition, "eligible employee", "federal officer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5/h/A", some 15⟩, [⟨.definition, "federal officer", "FBI special agent or officer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5/h/B", some 16⟩, [⟨.definition, "federal officer", "Secret Service agent or officer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5/h/C", some 17⟩, [⟨.definition, "federal officer", "USCIS agent or officer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5/h/D", some 18⟩, [⟨.definition, "federal officer", "Marshals Service agent or officer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5/h/E", some 19⟩, [⟨.definition, "federal officer", "DEA agent or officer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5/h/F", some 20⟩, [⟨.definition, "federal officer", "Postal Service agent or officer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5/h/G", some 21⟩, [⟨.definition, "federal officer", "CBP agent or officer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5/h/H", some 22⟩, [⟨.definition, "federal officer", "GSA agent or officer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5/h/I", some 23⟩, [⟨.definition, "federal officer", "USDA agent or officer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5/h/J", some 24⟩, [⟨.definition, "federal officer", "ATF agent or officer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5/h/K", some 25⟩, [⟨.definition, "federal officer", "IRS agent or officer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5/h/L", some 26⟩, [⟨.definition, "federal officer", "Interior Department agent or officer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5/h/M", some 27⟩, [⟨.definition, "federal officer", "authorized armed federal arrest officer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5/i", some 28⟩, [⟨.definition, "eligible employee", "DHS or OHA client-contact employee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5/j", some 29⟩, [⟨.definition, "eligible employee", "Oregon state court judge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5/k", some 30⟩, [⟨.definition, "eligible employee", "OYA or county juvenile custody-contact employee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5/L", some 31⟩, [⟨.definition, "eligible employee", "district attorney or deputy district attorney", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5/m", some 32⟩, [⟨.definition, "eligible employee", "employee providing specified educational services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5/m/A", some 33⟩, [⟨.definition, "employee who provides educational services", "qualifying ESD or community college employee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5/m/B", some 34⟩, [⟨.definition, "employee who provides educational services", "qualifying executive branch agency employee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5/n", some 35⟩, [⟨.definition, "eligible employee", "OLCC regulatory specialist or manager", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5/n/A", some 36⟩, [], true⟩,
    ⟨⟨x35, "5/n/B", some 37⟩, [], true⟩,
    ⟨⟨x35, "5/o", some 38⟩, [⟨.definition, "eligible employee", "police officer under ORS 801.395", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5/p", some 39⟩, [⟨.definition, "eligible employee", "law enforcement unit offender-contact employee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5/q", some 40⟩, [⟨.definition, "eligible employee", "civil code enforcement officer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5/r", some 41⟩, [⟨.definition, "eligible employee", "assistant attorney general in child welfare", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5/s", some 42⟩, [⟨.definition, "eligible employee", "hate crimes hotline DOJ employee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "5/t", some 43⟩, [⟨.definition, "eligible employee", "park manager or park ranger employee", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43]⟩

noncomputable def c_s802_253 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [], true⟩,
    ⟨⟨x36, "1/a", some 1⟩, [⟨.definition, "correctional facility", "institution confining convicted or detained persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/b", some 2⟩, [⟨.definition, "corrections officer", "person performing custody or control duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 3⟩, [⟨.permission, "out-of-state corrections officer", "request records contain facility address instead", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2/a", some 4⟩, [⟨.procedure, "request under subsection 2", "designate Oregon county of residence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2/b", some 5⟩, [⟨.procedure, "request under subsection 2", "contain adequate employment verification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3", some 6⟩, [⟨.duty, "Department of Transportation", "substitute correctional facility address for residence", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "indicate address is employment address", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "corrections officer", "enter facility address on department forms", ["while request is in effect"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "4", some 7⟩, [⟨.duty, "corrections officer", "notify department of address change", ["employment ceases"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "5", some 8⟩, [⟨.permission, "household member", "request records continue containing facility address", ["officer killed in line of duty"], [], "up to four years", "", "", [], ""⟩,
        ⟨.duty, "household member", "notify department of address change", [], [], "on or before four-year period ends", "", "", [], ""⟩,
        ⟨.procedure, "request under subsection 5", "be on department form", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s802_255 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [⟨.power, "Department of Transportation", "contract with states or federal government", [], [], "", "", "exchange employment information", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s802_260 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [⟨.duty, "Department of Transportation", "include identifying information in license records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [⟨.duty, "Department of Transportation", "furnish copy of county records", ["requested by court clerk or administrator"], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "establish and collect actual-cost records fee", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s802_270 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [⟨.duty, "Department of Transportation", "maintain computerized insurance information records", [], [], "", "", "", [], ""⟩,
        ⟨.right, "law enforcement agencies", "access system to verify financial responsibility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [⟨.prohibition, "Department of Transportation", "disclose insurance information to unauthorized persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "3", some 2⟩, [⟨.duty, "Department of Transportation", "design computer system for direct transfer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "4", some 3⟩, [⟨.purpose, "insurance records", "help determine violations of ORS 806.010", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "insurer records", "presumed accurate in other insurance disputes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s802_275 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "1", some 0⟩, [], true⟩,
    ⟨⟨x40, "1/a", some 1⟩, [⟨.definition, "emergency situation", "individual incapacitated and unable to communicate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/b", some 2⟩, [⟨.definition, "emergency situation", "emergency contact information not otherwise available", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2", some 3⟩, [⟨.duty, "Department of Transportation", "create and distribute emergency contact form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3", some 4⟩, [⟨.permission, "individual", "provide contact info for two adults", [], [], "", "maximum 2 persons", "", [], ""⟩], true⟩,
    ⟨⟨x40, "4", some 5⟩, [], true⟩,
    ⟨⟨x40, "4/a", some 6⟩, [⟨.duty, "individual", "include parent or guardian contact info", ["unmarried non-emancipated minor"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "4/b", some 7⟩, [⟨.permission, "parent or guardian", "complete or update minor's contact info", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "5", some 8⟩, [⟨.duty, "individual submitting form", "complete specified voluntary authorization statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "5/a", some 9⟩, [], true⟩,
    ⟨⟨x40, "5/b", some 10⟩, [], true⟩,
    ⟨⟨x40, "5/c", some 11⟩, [], true⟩,
    ⟨⟨x40, "6", some 12⟩, [⟨.power, "Department of Transportation", "adopt rules implementing emergency contact section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "6/a", some 13⟩, [], true⟩,
    ⟨⟨x40, "6/b", some 14⟩, [], true⟩,
    ⟨⟨x40, "6/c", some 15⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s802_278 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "1", some 0⟩, [], true⟩,
    ⟨⟨x41, "1/a", some 1⟩, [⟨.definition, "law enforcement agency", "meaning given in ORS 811.747", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "1/b", some 2⟩, [⟨.definition, "personal information", "specified identifying information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "1/b/A", some 3⟩, [⟨.definition, "personal information", "Social Security number", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "1/b/B", some 4⟩, [⟨.definition, "personal information", "driver license or identification card number", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "1/b/C", some 5⟩, [⟨.definition, "personal information", "passport or federal identification number", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "1/b/D", some 6⟩, [⟨.definition, "personal information", "financial account access numbers or passwords", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2", some 7⟩, [], true⟩,
    ⟨⟨x41, "2/a", some 8⟩, [⟨.permission, "law enforcement agencies", "retain copies of submitted police reports", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2/b", some 9⟩, [⟨.permission, "law enforcement agencies", "share nonpersonal report information with contractors", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s802_300 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "1", some 0⟩, [⟨.establishment, "Transportation Safety Committee", "advisory committee within Transportation Department", [], [], "", "5 members", "", [], ""⟩,
        ⟨.power, "Governor", "appoint committee members on commission recommendation", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Governor", "appoint successor before term expires", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Governor", "appoint person to fill unexpired term", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2", some 1⟩, [⟨.power, "Governor", "appoint chair and vice chair", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "3", some 2⟩, [⟨.right, "committee member", "compensation and expenses under ORS 292.495", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "4", some 3⟩, [⟨.power, "Director of Transportation", "appoint needed staff and consultants", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s802_310 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "1", some 0⟩, [⟨.duty, "administrator for transportation safety", "serve as Governor's representative", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director and Transportation Commission", "administer state transportation safety programs", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Transportation Commission", "provide reports and recommendations to Governor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2", some 1⟩, [], true⟩,
    ⟨⟨x43, "2/a", some 2⟩, [⟨.duty, "Department of Transportation", "conduct statewide transportation safety program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2/b", some 3⟩, [⟨.duty, "Department of Transportation", "coordinate state agency transportation safety programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2/c", some 4⟩, [⟨.duty, "Department of Transportation", "provide safety information to public", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2/d", some 5⟩, [⟨.duty, "Department of Transportation", "cooperate with public and private agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2/e", some 6⟩, [⟨.duty, "Department of Transportation", "serve as statewide safety clearinghouse", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2/f", some 7⟩, [⟨.duty, "Department of Transportation", "promote transportation safety research and analysis", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2/g", some 8⟩, [⟨.duty, "Department of Transportation", "make safety recommendations to legislature", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "3", some 9⟩, [⟨.duty, "Department of Transportation", "review local federal safety program applications", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Transportation Safety Committee", "recommend action on local program applications", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s802_315 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "1", some 0⟩, [⟨.power, "Department of Transportation", "receive and disburse federal safety grants", [], [], "", "", "Federal Highway Safety Act", [], ""⟩], true⟩,
    ⟨⟨x44, "2", some 1⟩, [⟨.power, "Department of Transportation", "accept other funds and make contracts", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Department of Transportation", "accept funds with conflicting restrictions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "3", some 2⟩, [⟨.duty, "Department of Transportation", "approve local participation in federal programs", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "disburse federal grant funds to localities", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s802_320 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "1", some 0⟩, [⟨.duty, "Department of Transportation", "establish motorcycle safety program", ["moneys available in subaccount"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "1/a", some 1⟩, [⟨.permission, "motorcycle safety program", "promote safety and public education", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "1/b", some 2⟩, [⟨.permission, "motorcycle safety program", "develop approved training sites", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "1/c", some 3⟩, [⟨.permission, "motorcycle safety program", "provide classroom and driving instruction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "1/d", some 4⟩, [⟨.permission, "motorcycle safety program", "develop mobile training unit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "1/e", some 5⟩, [⟨.permission, "motorcycle safety program", "acquire and loan safety equipment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "1/f", some 6⟩, [⟨.permission, "motorcycle safety program", "provide advice and monetary assistance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "1/g", some 7⟩, [⟨.permission, "motorcycle safety program", "offer other safety and education programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "2", some 8⟩, [⟨.duty, "Department of Transportation", "employ personnel for program liaison duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "2/a", some 9⟩, [], true⟩,
    ⟨⟨x45, "2/b", some 10⟩, [], true⟩,
    ⟨⟨x45, "3", some 11⟩, [⟨.power, "Department of Transportation", "contract with entities for program functions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "4", some 12⟩, [⟨.power, "Department of Transportation", "charge rule-established fee for program services", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Department of Transportation", "charge fee that discourages program participation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s802_325 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "1", some 0⟩, [⟨.duty, "Department of Transportation", "establish bicycle safety program", ["moneys are available"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "1/a", some 1⟩, [⟨.permission, "bicycle safety program", "promote bicycle safety and public education", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "1/b", some 2⟩, [⟨.permission, "bicycle safety program", "advise and assist bicycle safety programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "1/c", some 3⟩, [⟨.permission, "bicycle safety program", "provide classroom and riding instruction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "1/d", some 4⟩, [⟨.permission, "bicycle safety program", "provide education assisting law enforcement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "1/e", some 5⟩, [⟨.permission, "bicycle safety program", "conduct other bicycle safety programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2", some 6⟩, [⟨.duty, "Department of Transportation", "act as liaison for bicyclist groups", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "3", some 7⟩, [⟨.power, "Department of Transportation", "accept donations and solicit grants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "4", some 8⟩, [⟨.power, "Department of Transportation", "charge rule-established fee for services", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Department of Transportation", "charge fee that discourages program participation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s802_329 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "", none⟩, [⟨.power, "any city or county", "participate in highway safety program", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s802_331 : Coverage :=
  ⟨x48, [
    ⟨⟨x48, "", none⟩, [⟨.establishment, "Highway Safety Trust Account", "trust account separate from General Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "State Treasury", "moneys received under ORS 802.315 credited", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Department of Transportation", "moneys continuously appropriated for designated purposes", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s802_340 : Coverage :=
  ⟨x49, [
    ⟨⟨x49, "1", some 0⟩, [⟨.establishment, "General Fund", "establishes Transportation Safety Account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Department of Transportation", "appropriates Transportation Safety Account moneys continuously", [], ["subsection 2"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "1/a", some 1⟩, [⟨.purpose, "Department of Transportation", "pay Transportation Safety Committee expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "1/b", some 2⟩, [⟨.purpose, "Department of Transportation", "pay department transportation safety expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "1/c", some 3⟩, [⟨.purpose, "Department of Transportation", "fund ORS 802.315 functions or programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "2", some 4⟩, [⟨.establishment, "Transportation Safety Account", "establishes Motorcycle Safety Subaccount", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Motorcycle Safety Subaccount", "consists of moneys under ORS 807.370", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Department of Transportation", "account for Motorcycle Safety Subaccount separately", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Department of Transportation", "appropriates Motorcycle Safety Subaccount continuously", [], [], "", "", "", [], ""⟩,
        ⟨.purpose, "Department of Transportation", "carry out ORS 802.320 purposes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s802_348 : Coverage :=
  ⟨x50, [
    ⟨⟨x50, "1", some 0⟩, [⟨.duty, "Department of Transportation", "ensure advisory committee membership reflects demographics", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "2", some 1⟩, [], true⟩,
    ⟨⟨x50, "2/a", some 2⟩, [⟨.effect, "ORS 184.665 committee", "subject to subsection (1)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "2/b", some 3⟩, [⟨.effect, "ORS 366.212 committee", "subject to subsection (1)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "2/c", some 4⟩, [⟨.effect, "ORS 184.843 task force", "subject to subsection (1)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "2/d", some 5⟩, [⟨.effect, "ORS 366.215 stakeholder forum", "subject to subsection (1)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "2/e", some 6⟩, [⟨.effect, "ORS 802.370 committee", "subject to subsection (1)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "2/f", some 7⟩, [⟨.effect, "ORS 366.112 committee", "subject to subsection (1)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "2/g", some 8⟩, [⟨.effect, "ORS 802.300 committee", "subject to subsection (1)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "2/h", some 9⟩, [⟨.effect, "2023 c.323 committee", "subject to subsection (1)", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s802_350 : Coverage :=
  ⟨x51, [
    ⟨⟨x51, "1", some 0⟩, [⟨.establishment, "Winter Recreation Advisory Committee", "created for ORS 810.170 functions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "2", some 1⟩, [], true⟩,
    ⟨⟨x51, "2/a", some 2⟩, [⟨.procedure, "Oregon Transportation Commission", "appoint two ski area operator representatives", [], [], "", "2 members", "", [], ""⟩], true⟩,
    ⟨⟨x51, "2/b", some 3⟩, [⟨.procedure, "Oregon Transportation Commission", "appoint one Oregon Nordic Club representative", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x51, "2/c", some 4⟩, [⟨.procedure, "Oregon Transportation Commission", "appoint one Northwest Ski Association representative", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x51, "2/d", some 5⟩, [⟨.procedure, "Oregon Transportation Commission", "appoint one Snowmobile Association representative", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x51, "2/e", some 6⟩, [⟨.procedure, "Oregon Transportation Commission", "appoint two general public members", [], [], "", "2 members", "", [], ""⟩], true⟩,
    ⟨⟨x51, "3", some 7⟩, [⟨.prohibition, "committee members", "receive compensation for service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "4", some 8⟩, [⟨.procedure, "Oregon Transportation Commission", "appoint members for four-year terms", [], [], "", "4 years", "", [], ""⟩,
        ⟨.procedure, "Oregon Transportation Commission", "fill vacancies for unexpired term", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "5", some 9⟩, [⟨.duty, "committee", "meet regularly four times a year", [], [], "", "4 times yearly", "", [], ""⟩,
        ⟨.permission, "committee", "meet at other specified times", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "6", some 10⟩, [⟨.duty, "Department of Transportation", "provide assistance and meeting space", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "7", some 11⟩, [⟨.power, "committee", "adopt rules to govern proceedings", [], [], "", "", "", [], ""⟩,
        ⟨.power, "committee", "select chair and other officers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "8", some 12⟩, [⟨.right, "committee members", "receive actual and necessary expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s802_370 : Coverage :=
  ⟨x52, [
    ⟨⟨x52, "1", some 0⟩, [⟨.duty, "Director of Transportation", "establish vehicle dealer regulation advisory committee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "2", some 1⟩, [⟨.duty, "Department of Transportation", "consult committee before adopting rules or discipline", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "3", some 2⟩, [⟨.power, "Director of Transportation", "appoint committee members serving at pleasure", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Director of Transportation", "appoint dealer and public interest members", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "4", some 3⟩, [⟨.duty, "committee members", "serve without compensation or expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s802_500 : Coverage :=
  ⟨x53, [
    ⟨⟨x53, "", none⟩, [⟨.power, "Director of Transportation", "enter into reciprocal registration agreements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "1", some 0⟩, [], true⟩,
    ⟨⟨x53, "1/a", some 1⟩, [⟨.permission, "agreement", "exempt from registration and fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "1/b", some 2⟩, [⟨.permission, "agreement", "grant privileges for disabled persons' vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "1/c", some 3⟩, [⟨.permission, "agreement", "grant vehicle parking privileges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "1/d", some 4⟩, [⟨.permission, "agreement", "grant vehicle dealer privileges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "1/e", some 5⟩, [⟨.permission, "agreement", "grant farm vehicle privileges or exemptions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "1/f", some 6⟩, [⟨.permission, "agreement", "grant commercial vehicle transporter privileges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "1/g", some 7⟩, [⟨.permission, "agreement", "grant similar vehicle operation privileges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "1/h", some 8⟩, [⟨.permission, "agreement", "grant fleet registration privileges or exemptions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "2", some 9⟩, [], true⟩,
    ⟨⟨x53, "2/a", some 10⟩, [⟨.effect, "vehicle", "qualifies if registered at legal residence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "2/b", some 11⟩, [⟨.effect, "vehicle", "qualifies if commercial vehicle at business", [], [], "", "", "assigned and controlled from business", [], ""⟩], true⟩,
    ⟨⟨x53, "2/c", some 12⟩, [⟨.effect, "vehicle", "qualifies if registered pursuant to agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "3", some 13⟩, [⟨.duty, "agreement", "retain department right to determine registration", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "agreement", "retain department right to confer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "4", some 14⟩, [⟨.prohibition, "agreement", "grant fuel, weight or highway tax exemptions", [], ["registration taxes, fees and requirements"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "5", some 15⟩, [⟨.duty, "agreement", "provide reciprocal exemptions for Oregon vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "6", some 16⟩, [⟨.duty, "director", "ensure agreement is fair and beneficial", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "7", some 17⟩, [⟨.permission, "agreement", "authorize registration at base jurisdiction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "8", some 18⟩, [⟨.permission, "agreement", "allow lessee or lessor benefits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "9", some 19⟩, [⟨.permission, "agreement", "authorize department to suspend privileges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "10", some 20⟩, [⟨.procedure, "parties", "execute written agreement and file timely", [], [], "within 10 days of execution/effective", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "11", some 21⟩, [], true⟩,
    ⟨⟨x53, "11/a", some 22⟩, [⟨.effect, "limited agreement", "benefits extend only to specified vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "11/b", some 23⟩, [⟨.effect, "limited agreement", "applies only within equal boundary areas", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "11/c", some 24⟩, [⟨.effect, "limited agreement", "permitted usage substantially equal as practicable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "11/d", some 25⟩, [⟨.duty, "parties", "describe areas and usage in agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "11/e", some 26⟩, [⟨.exemption, "vehicles under limited agreement", "proportional registration not required", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "11/f", some 27⟩, [⟨.effect, "limited agreement", "must comply with mandatory section provisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "11/g", some 28⟩, [⟨.permission, "limited agreement", "require permit under ORS 803.610", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "12", some 29⟩, [⟨.permission, "agreement", "require evidence of registration display", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29]⟩

noncomputable def c_s802_520 : Coverage :=
  ⟨x54, [
    ⟨⟨x54, "", none⟩, [⟨.power, "Director of Transportation", "grant registration privileges to foreign vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "1", some 0⟩, [⟨.power, "Director of Transportation", "grant privileges only where no agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "2", some 1⟩, [⟨.procedure, "Director of Transportation", "grant privileges by written filed declaration", [], [], "within 10 days of execution/effective", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "3", some 2⟩, [⟨.permission, "declaration", "grant same privileges as ORS 802.500", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "4", some 3⟩, [], true⟩,
    ⟨⟨x54, "4/a", some 4⟩, [⟨.effect, "vehicle", "qualifies if registered at legal residence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "4/b", some 5⟩, [⟨.effect, "vehicle", "qualifies if commercial vehicle at business", [], [], "", "", "assigned and controlled from business", [], ""⟩], true⟩,
    ⟨⟨x54, "4/c", some 6⟩, [⟨.effect, "vehicle", "qualifies if registered pursuant to agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "5", some 7⟩, [⟨.duty, "Department of Transportation", "make final determination on registration place", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "confer with other affected jurisdictions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "6", some 8⟩, [⟨.prohibition, "declaration", "grant fuel, weight or highway tax exemptions", [], ["registration taxes, fees and requirements"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "7", some 9⟩, [⟨.duty, "director", "ensure declaration benefits Oregon and economy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "8", some 10⟩, [⟨.permission, "declaration", "authorize registration at base jurisdiction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "9", some 11⟩, [⟨.permission, "declaration", "allow lessee or lessor benefits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "10", some 12⟩, [⟨.permission, "declaration", "authorize department to suspend privileges", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s802_530 : Coverage :=
  ⟨x55, [
    ⟨⟨x55, "", none⟩, [⟨.power, "Department of Transportation", "enter reciprocal traffic offense disposition agreements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "1", some 0⟩, [⟨.permission, "agreement", "provide for sharing driver and registration records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "2", some 1⟩, [⟨.permission, "agreement", "provide for driver license suspension reciprocity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "3", some 2⟩, [⟨.permission, "agreement", "provide for license denial or nonrenewal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "4", some 3⟩, [⟨.permission, "agreement", "be limited to certain traffic offenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "5", some 4⟩, [⟨.permission, "agreement", "provide for traffic offense fees", [], [], "", "", "", [], ""⟩,
        ⟨.power, "participating state agency", "establish and collect program fees", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "participating state agency", "establish fees by rule", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "fee amount", "may not exceed actual program costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "6", some 5⟩, [⟨.permission, "agreement", "provide for citation release on recognizance", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "agreement", "does not limit court security release", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "7", some 6⟩, [⟨.permission, "agreement", "allow jurisdiction to act as agent", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "agreement", "require Oregon court participation without rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "8", some 7⟩, [], true⟩,
    ⟨⟨x55, "8/a", some 8⟩, [⟨.prohibition, "agreement", "assist with non-traffic offenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "8/b", some 9⟩, [⟨.prohibition, "agreement", "assist with parking offenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "8/c", some 10⟩, [⟨.prohibition, "agreement", "assist with bicycle offenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "8/d", some 11⟩, [⟨.prohibition, "agreement", "assist with pedestrian offenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "9", some 12⟩, [⟨.duty, "agreement", "allow Oregon withdrawal upon 90-day notice", [], [], "notice of at most 90 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "10", some 13⟩, [⟨.permission, "agreement", "include other offense disposition provisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "11", some 14⟩, [⟨.power, "Department of Transportation", "adopt rules to implement agreements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "12", some 15⟩, [⟨.duty, "Department of Transportation", "report proposed agreement to legislative leaders", [], [], "at least 30 days before", "", "", [], ""⟩,
        ⟨.effect, "agreement", "cannot take effect without report compliance", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s802_540 : Coverage :=
  ⟨x56, [
    ⟨⟨x56, "", none⟩, [⟨.effect, "State of Oregon", "enacts Driver License Compact into law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "a", some 0⟩, [], true⟩,
    ⟨⟨x56, "a/1", some 1⟩, [⟨.purpose, "party states", "streets safety affected by vehicle law compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "a/2", some 2⟩, [⟨.purpose, "party states", "vehicle law violation likely endangers safety", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "a/3", some 3⟩, [⟨.purpose, "party states", "continuance of driving license predicated on compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "b", some 4⟩, [], true⟩,
    ⟨⟨x56, "b/1", some 5⟩, [⟨.purpose, "party states", "promote operator compliance across jurisdictions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "b/2", some 6⟩, [⟨.purpose, "party states", "condition license continuance on overall legal compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "_1", some 7⟩, [], true⟩,
    ⟨⟨x56, "_1/a", some 8⟩, [⟨.definition, "State", "state, territory, possession, DC, or Puerto Rico", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "_1/b", some 9⟩, [⟨.definition, "Home state", "state issuing license and empowered to suspend/revoke", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "_1/c", some 10⟩, [⟨.definition, "Conviction", "unlawful vehicle offense conviction or bail/bond forfeiture", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "_2", some 11⟩, [⟨.duty, "licensing authority of party state", "report conviction of out-of-state person to home state", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "licensing authority of party state", "contents of report of out-of-state conviction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "_3", some 12⟩, [], true⟩,
    ⟨⟨x56, "_3/a", some 13⟩, [], true⟩,
    ⟨⟨x56, "_3/a/1", some 14⟩, [⟨.duty, "licensing authority in home state", "give conduct effect of in-state conviction", ["manslaughter or negligent homicide with vehicle"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "_3/a/2", some 15⟩, [⟨.duty, "licensing authority in home state", "give conduct effect of in-state conviction", ["driving under influence of liquor or drugs"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "_3/a/3", some 16⟩, [⟨.duty, "licensing authority in home state", "give conduct effect of in-state conviction", ["felony involving use of motor vehicle"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "_3/a/4", some 17⟩, [⟨.duty, "licensing authority in home state", "give conduct effect of in-state conviction", ["failure to stop and render accident aid"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "_3/b", some 18⟩, [⟨.duty, "licensing authority in home state", "give conduct effect provided by home laws", ["other reported convictions"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "_3/c", some 19⟩, [⟨.duty, "party state", "construe descriptions as applying to similar offenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "_4", some 20⟩, [⟨.duty, "licensing authority in party state", "ascertain prior licenses issued by party states", [], [], "upon license application", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "_4/1", some 21⟩, [⟨.prohibition, "licensing authority in applied state", "issue license to applicant", ["prior license suspended for unterminated period"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "_4/2", some 22⟩, [⟨.prohibition, "licensing authority in applied state", "issue license to applicant", ["prior license revoked", "revocation not terminated"], ["after one year if permitted by law"], "", "", "", [], ""⟩,
        ⟨.power, "licensing authority in applied state", "refuse license if unsafe for public highways", [], [], "after investigation", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "_4/3", some 23⟩, [⟨.prohibition, "licensing authority in applied state", "issue license to applicant", ["applicant holds valid out-of-state license"], ["applicant surrenders such license"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "_5", some 24⟩, [⟨.exemption, "party state", "apply other driver license laws", [], ["expressly required by compact"], "", "", "", [], ""⟩,
        ⟨.exemption, "party state", "maintain cooperative agreements with nonparty states", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "_6", some 25⟩, [], true⟩,
    ⟨⟨x56, "_6/a", some 26⟩, [⟨.establishment, "head of licensing authority", "administrator of compact for state", [], [], "", "", "", [], ""⟩,
        ⟨.power, "compact administrators jointly", "formulate procedures for exchange of information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "_6/b", some 27⟩, [⟨.duty, "administrator of party state", "furnish necessary information to other administrators", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "_7", some 28⟩, [], true⟩,
    ⟨⟨x56, "_7/a", some 29⟩, [⟨.effect, "compact", "enters into force when enacted into law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "_7/b", some 30⟩, [⟨.power, "party state", "withdraw from compact by repealing statute", [], [], "effective six months after written notice", "", "", [], ""⟩,
        ⟨.effect, "states remaining party", "conviction reports prior to withdrawal remain valid", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "_8", some 31⟩, [⟨.other, "compact", "liberally construed; provisions severable", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31]⟩

noncomputable def c_s802_550 : Coverage :=
  ⟨x57, [
    ⟨⟨x57, "", none⟩, [], true⟩,
    ⟨⟨x57, "1", some 0⟩, [⟨.establishment, "Director of Transportation or deputy", "acts as compact administrator", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "compact administrator", "not entitled to additional compensation", [], [], "", "", "", [], ""⟩,
        ⟨.right, "compact administrator", "expenses incurred payable as normal duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "2", some 1⟩, [⟨.definition, "executive head", "Governor of this state", [], [], "", "", "Oregon", [], ""⟩], true⟩,
    ⟨⟨x57, "3", some 2⟩, [⟨.definition, "licensing authority", "Department of Transportation", [], [], "", "", "Oregon", [], ""⟩], true⟩,
    ⟨⟨x57, "4", some 3⟩, [], true⟩,
    ⟨⟨x57, "4/a", some 4⟩, [⟨.effect, "ORS 809.409 (1) and (2)", "designated similar to Article IV (a) (1)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "4/b", some 7⟩, [⟨.effect, "ORS 813.400", "designated similar to Article IV (a) (2)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "4/c", some 8⟩, [⟨.effect, "ORS 809.409 (4)", "designated similar to Article IV (a) (3)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "4/d", some 9⟩, [⟨.effect, "ORS 809.409 (3)", "designated similar to Article IV (a) (4)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "5", some 10⟩, [⟨.duty, "Department of Transportation", "give other reported convictions effect under Oregon law", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s802_560 : Coverage :=
  ⟨x58, [
    ⟨⟨x58, "", none⟩, [⟨.effect, "State of Oregon", "enacts Multistate Highway Transportation Agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "a", some 0⟩, [⟨.purpose, "participating jurisdictions", "regional economy depends on expanding transportation capacity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "b", some 1⟩, [⟨.purpose, "participating jurisdictions", "highway transportation is major western movement mode", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "c", some 2⟩, [⟨.purpose, "participating jurisdictions", "uniform vehicle size and weight standards benefit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "d", some 3⟩, [⟨.purpose, "participating jurisdictions", "western states find federal limits more restrictive", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "e", some 4⟩, [⟨.purpose, "participating jurisdictions", "jurisdictions capable of developing appropriate standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "_1", some 5⟩, [], true⟩,
    ⟨⟨x58, "_1/a", some 6⟩, [⟨.purpose, "participating jurisdictions", "adhere to freedom to develop vehicle standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "_1/b", some 7⟩, [⟨.purpose, "participating jurisdictions", "authorize interstate vehicle travel at adequate standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "_1/c", some 8⟩, [⟨.purpose, "participating jurisdictions", "promote uniformity among jurisdictions in vehicle standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "_1/d", some 9⟩, [⟨.purpose, "participating jurisdictions", "secure uniformity of enforcement procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "_1/e", some 10⟩, [⟨.purpose, "participating jurisdictions", "encourage and utilize research", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "_1/f", some 11⟩, [⟨.purpose, "participating jurisdictions", "facilitate communication regarding highway transportation issues", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "_2", some 12⟩, [], true⟩,
    ⟨⟨x58, "_3", some 13⟩, [], true⟩,
    ⟨⟨x58, "_3/a", some 14⟩, [⟨.definition, "Cooperating committee", "body of designated representatives from jurisdictions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "_3/b", some 15⟩, [⟨.definition, "Designated representative", "legislator appointed by Senate President and House Speaker", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "_3/c", some 16⟩, [⟨.definition, "Jurisdiction", "state of United States or District of Columbia", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "_3/d", some 17⟩, [⟨.definition, "Vehicle", "vehicle subject to standards operating in multiple jurisdictions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "_4", some 18⟩, [⟨.right, "jurisdictions subscribing to agreement", "eligible for membership in agreement", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "participating jurisdictions", "cooperate and assist each other through representatives", [], [], "", "", "", [], ""⟩,
        ⟨.other, "headings", "do not affect scope, meaning, or intent", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "agreement", "authorize vehicle operation contrary to jurisdiction law", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "participating jurisdictions", "resolve interpretation questions by unanimous written action", [], [], "", "", "", [], ""⟩,
        ⟨.power, "participating jurisdictions", "amend agreement by unanimous written joint action", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "entering jurisdiction", "provide list of restrictions, conditions or limitations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "_5", some 19⟩, [⟨.power, "additional jurisdictions", "become members by signing and accepting terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "_6", some 20⟩, [⟨.establishment, "designated representatives", "two per jurisdiction; constitute cooperating committee", [], [], "", "2 per jurisdiction", "", [], ""⟩], true⟩,
    ⟨⟨x58, "_6/a", some 21⟩, [⟨.power, "cooperating committee", "collect, analyze, and evaluate research information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "_6/b", some 22⟩, [⟨.power, "cooperating committee", "recommend and encourage research and testing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "_6/c", some 23⟩, [⟨.power, "cooperating committee", "recommend changes in law or policy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "_6/d", some 24⟩, [⟨.power, "cooperating committee", "recommend improvements in highway operations and safety", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "_6/e", some 25⟩, [⟨.power, "cooperating committee", "perform functions facilitating purposes of agreement", [], [], "", "", "", [], ""⟩,
        ⟨.right, "each designated representative", "one vote", [], [], "", "1 vote", "", [], ""⟩,
        ⟨.procedure, "cooperating committee", "approval requires majority of total votes cast", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "_7", some 26⟩, [⟨.procedure, "cooperating committee", "meet annually; elect chairman, vice-chairman, secretary", [], [], "at least once annually", "", "", [], ""⟩,
        ⟨.duty, "cooperating committee", "submit annual work report to each legislature", [], [], "annually", "", "", [], ""⟩,
        ⟨.power, "cooperating committee", "submit additional reports deemed appropriate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "_8", some 27⟩, [], true⟩,
    ⟨⟨x58, "_9", some 28⟩, [], true⟩,
    ⟨⟨x58, "_9/a", some 29⟩, [⟨.purpose, "participating jurisdictions", "obtain efficient transportation under minimum weight standards", [], [], "", "W = 500 ((LN/N - 1) + 12N + 36)", "", [], ""⟩], true⟩,
    ⟨⟨x58, "_9/b", some 30⟩, [⟨.purpose, "participating jurisdictions", "authorize interstate operations exceeding maximums under permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "_9/c", some 31⟩, [⟨.duty, "participating jurisdictions", "cooperate in vehicle size and weight matters", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "_9/d", some 34⟩, [⟨.purpose, "participating jurisdictions", "authorize cooperating committee to recommend congressional approval", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "_9/e", some 35⟩, [], true⟩,
    ⟨⟨x58, "_9/e/1", some 36⟩, [⟨.purpose, "participating jurisdictions", "establish transportation laws meeting regional economic needs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "_9/e/2", some 37⟩, [⟨.purpose, "participating jurisdictions", "develop efficient and environmentally sound vehicle standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "_9/e/3", some 38⟩, [⟨.purpose, "participating jurisdictions", "establish programs to increase productivity and air quality", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "_9/f", some 39⟩, [⟨.duty, "participating jurisdictions", "give priority to long-term infrastructure stability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "_10", some 40⟩, [⟨.effect, "agreement", "enters into force when enacted by two jurisdictions", [], [], "", "2 jurisdictions", "", [], ""⟩,
        ⟨.power, "participating jurisdiction", "withdraw by canceling agreement", [], [], "effective 30 days after written notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "_11", some 41⟩, [], true⟩,
    ⟨⟨x58, "_12", some 42⟩, [⟨.other, "agreement", "liberally construed; provisions severable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "_13", some 43⟩, [⟨.duty, "participating jurisdiction", "file agreement, amendments, rules, and interpretations", [], [], "", "", "", [], ""⟩,
        ⟨.right, "interested parties", "review filed agreement documents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "_14", some 44⟩, [⟨.effect, "existing statutes", "continue in force until amended or repealed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "_15", some 45⟩, [⟨.duty, "Oregon departments, agencies and officers", "cooperate with cooperating committee", [], [], "", "", "within available appropriations", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45]⟩

noncomputable def c_s802_565 : Coverage :=
  ⟨x59, [
    ⟨⟨x59, "", none⟩, [], true⟩,
    ⟨⟨x59, "1", some 0⟩, [⟨.duty, "Director of Transportation", "appoint department employee to attend committee meetings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x59, "2", some 1⟩, [⟨.duty, "Director of Transportation", "pay required membership fee from department appropriations", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s802_570 : Coverage :=
  ⟨x60, [
    ⟨⟨x60, "", none⟩, [⟨.right, "legislator designated representative", "compensation and expense reimbursement under ORS 171.072", [], [], "", "", "Legislative Assembly appropriations", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s802_600 : Coverage :=
  ⟨x61, [
    ⟨⟨x61, "1", some 0⟩, [], true⟩,
    ⟨⟨x61, "1/a", some 1⟩, [⟨.power, "Department of Transportation", "contract with qualified provider for vehicle transactions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x61, "1/b", some 2⟩, [⟨.power, "Department of Transportation", "contract with qualified provider for processing vehicle fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x61, "1/c", some 3⟩, [⟨.power, "Department of Transportation", "contract with qualified provider for driver transactions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x61, "1/d", some 4⟩, [⟨.power, "Department of Transportation", "contract with qualified provider for processing driver fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x61, "1/e", some 5⟩, [⟨.power, "Department of Transportation", "contract with qualified provider for testing driver licenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x61, "2", some 6⟩, [], true⟩,
    ⟨⟨x61, "2/a", some 7⟩, [⟨.power, "Department of Transportation", "include quality control provisions in agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x61, "2/b", some 8⟩, [⟨.power, "Department of Transportation", "include audit provisions in agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x61, "2/c", some 9⟩, [⟨.power, "Department of Transportation", "include sanction provisions in agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x61, "3", some 10⟩, [⟨.right, "qualified provider", "charge fee for services provided", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "fee charged", "in addition to statutory transaction fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x61, "4/a", some 12⟩, [], true⟩,
    ⟨⟨x61, "4/a/A", some 13⟩, [⟨.power, "Department of Transportation", "adopt rules on qualified provider eligibility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x61, "4/a/B", some 14⟩, [⟨.power, "Department of Transportation", "adopt rules on fee collection and notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x61, "4/a/C", some 15⟩, [⟨.power, "Department of Transportation", "adopt rules requiring bond from qualified provider", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x61, "4/a/D", some 16⟩, [⟨.power, "Department of Transportation", "adopt rules prohibiting personal information disclosure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x61, "4/b", some 17⟩, [⟨.prohibition, "Department of Transportation", "adopt rules establishing provider fee amounts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x61, "4/c", some 18⟩, [⟨.procedure, "Department of Transportation", "develop rules in consultation with potential partners", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x61, "5", some 19⟩, [], true⟩,
    ⟨⟨x61, "5/a", some 20⟩, [⟨.definition, "Integrator", "person contracting with department to assist providers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x61, "5/a/A", some 21⟩, [], true⟩,
    ⟨⟨x61, "5/a/B", some 22⟩, [], true⟩,
    ⟨⟨x61, "5/b", some 23⟩, [⟨.definition, "Qualified provider", "community college, education district, nonemployee person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x61, "5/b/A", some 24⟩, [], true⟩,
    ⟨⟨x61, "5/b/B", some 25⟩, [], true⟩,
    ⟨⟨x61, "5/b/C", some 26⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26]⟩

noncomputable def all : List Coverage := [c_s802_010, c_s802_012, c_s802_020, c_s802_031, c_s802_040, c_s802_050, c_s802_060, c_s802_070, c_s802_075, c_s802_087, c_s802_091, c_s802_100, c_s802_110, c_s802_112, c_s802_120, c_s802_125, c_s802_155, c_s802_160, c_s802_170, c_s802_175, c_s802_177, c_s802_179, c_s802_181, c_s802_183, c_s802_185, c_s802_187, c_s802_189, c_s802_191, c_s802_195, c_s802_200, c_s802_202, c_s802_210, c_s802_220, c_s802_230, c_s802_240, c_s802_250, c_s802_253, c_s802_255, c_s802_260, c_s802_270, c_s802_275, c_s802_278, c_s802_300, c_s802_310, c_s802_315, c_s802_320, c_s802_325, c_s802_329, c_s802_331, c_s802_340, c_s802_348, c_s802_350, c_s802_370, c_s802_500, c_s802_520, c_s802_530, c_s802_540, c_s802_550, c_s802_560, c_s802_565, c_s802_570, c_s802_600]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s802_010, c_s802_012, c_s802_020, c_s802_031, c_s802_040, c_s802_050, c_s802_060, c_s802_070, c_s802_075, c_s802_087, c_s802_091, c_s802_100, c_s802_110, c_s802_112, c_s802_120, c_s802_125, c_s802_155, c_s802_160, c_s802_170, c_s802_175, c_s802_177, c_s802_179, c_s802_181, c_s802_183, c_s802_185, c_s802_187, c_s802_189, c_s802_191, c_s802_195, c_s802_200, c_s802_202, c_s802_210, c_s802_220, c_s802_230, c_s802_240].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s802_250, c_s802_253, c_s802_255, c_s802_260, c_s802_270, c_s802_275, c_s802_278, c_s802_300, c_s802_310, c_s802_315, c_s802_320, c_s802_325, c_s802_329, c_s802_331, c_s802_340, c_s802_348, c_s802_350, c_s802_370, c_s802_500, c_s802_520, c_s802_530, c_s802_540, c_s802_550, c_s802_560].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok2 : [c_s802_565, c_s802_570, c_s802_600].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T802.N0
