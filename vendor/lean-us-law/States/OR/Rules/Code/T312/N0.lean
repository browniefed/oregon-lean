import UsLaw.Kernel.Norm
import States.OR.Code.T312.S0

namespace States.OR.Rules.Code.T312.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T312.«s312.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T312.«s312.010»
noncomputable abbrev x2 : Sec := States.OR.Code.T312.«s312.020»
noncomputable abbrev x3 : Sec := States.OR.Code.T312.«s312.030»
noncomputable abbrev x4 : Sec := States.OR.Code.T312.«s312.040»
noncomputable abbrev x5 : Sec := States.OR.Code.T312.«s312.050»
noncomputable abbrev x6 : Sec := States.OR.Code.T312.«s312.060»
noncomputable abbrev x7 : Sec := States.OR.Code.T312.«s312.070»
noncomputable abbrev x8 : Sec := States.OR.Code.T312.«s312.080»
noncomputable abbrev x9 : Sec := States.OR.Code.T312.«s312.090»
noncomputable abbrev x10 : Sec := States.OR.Code.T312.«s312.100»
noncomputable abbrev x11 : Sec := States.OR.Code.T312.«s312.110»
noncomputable abbrev x12 : Sec := States.OR.Code.T312.«s312.120»
noncomputable abbrev x13 : Sec := States.OR.Code.T312.«s312.122»
noncomputable abbrev x14 : Sec := States.OR.Code.T312.«s312.125»
noncomputable abbrev x15 : Sec := States.OR.Code.T312.«s312.130»
noncomputable abbrev x16 : Sec := States.OR.Code.T312.«s312.140»
noncomputable abbrev x17 : Sec := States.OR.Code.T312.«s312.150»
noncomputable abbrev x18 : Sec := States.OR.Code.T312.«s312.160»
noncomputable abbrev x19 : Sec := States.OR.Code.T312.«s312.170»
noncomputable abbrev x20 : Sec := States.OR.Code.T312.«s312.180»
noncomputable abbrev x21 : Sec := States.OR.Code.T312.«s312.190»
noncomputable abbrev x22 : Sec := States.OR.Code.T312.«s312.200»
noncomputable abbrev x23 : Sec := States.OR.Code.T312.«s312.210»
noncomputable abbrev x24 : Sec := States.OR.Code.T312.«s312.214»
noncomputable abbrev x25 : Sec := States.OR.Code.T312.«s312.216»
noncomputable abbrev x26 : Sec := States.OR.Code.T312.«s312.218»
noncomputable abbrev x27 : Sec := States.OR.Code.T312.«s312.220»
noncomputable abbrev x28 : Sec := States.OR.Code.T312.«s312.230»
noncomputable abbrev x29 : Sec := States.OR.Code.T312.«s312.240»
noncomputable abbrev x30 : Sec := States.OR.Code.T312.«s312.250»
noncomputable abbrev x31 : Sec := States.OR.Code.T312.«s312.260»
noncomputable abbrev x32 : Sec := States.OR.Code.T312.«s312.270»
noncomputable abbrev x33 : Sec := States.OR.Code.T312.«s312.290»
noncomputable abbrev x34 : Sec := States.OR.Code.T312.«s312.300»
noncomputable abbrev x35 : Sec := States.OR.Code.T312.«s312.310»
noncomputable abbrev x36 : Sec := States.OR.Code.T312.«s312.360»
noncomputable abbrev x37 : Sec := States.OR.Code.T312.«s312.370»
noncomputable abbrev x38 : Sec := States.OR.Code.T312.«s312.380»
noncomputable abbrev x39 : Sec := States.OR.Code.T312.«s312.390»
noncomputable abbrev x40 : Sec := States.OR.Code.T312.«s312.400»
noncomputable abbrev x41 : Sec := States.OR.Code.T312.«s312.410»
noncomputable abbrev x42 : Sec := States.OR.Code.T312.«s312.420»
noncomputable abbrev x43 : Sec := States.OR.Code.T312.«s312.500»
noncomputable abbrev x44 : Sec := States.OR.Code.T312.«s312.510»
noncomputable abbrev x45 : Sec := States.OR.Code.T312.«s312.515»
noncomputable abbrev x46 : Sec := States.OR.Code.T312.«s312.520»
noncomputable abbrev x47 : Sec := States.OR.Code.T312.«s312.530»
noncomputable abbrev x48 : Sec := States.OR.Code.T312.«s312.540»
noncomputable abbrev x49 : Sec := States.OR.Code.T312.«s312.550»
noncomputable abbrev x50 : Sec := States.OR.Code.T312.«s312.560»
noncomputable abbrev x51 : Sec := States.OR.Code.T312.«s312.990»

noncomputable def c_s312_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.definition, "district attorney", "includes county counsel appointed under ORS 203.145", [], ["context requires otherwise"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s312_010 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.effect, "real property in state", "subject to foreclosure for delinquent taxes", ["three years elapsed from earliest delinquency"], ["otherwise provided by law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.duty, "foreclosing entity", "list due and unpaid charges with taxes", [], ["other provision for payment exists"], "", "", "", [], ""⟩,
        ⟨.permission, "foreclosing entity", "include three-year unpaid charge in next foreclosure", ["three years elapsed since on roll"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s312_020 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.power, "Department of Revenue", "supervise and control tax foreclosure proceedings", [], [], "", "", "ORS 312.010-312.120 and 312.130-312.240", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.power, "department", "call upon Attorney General to conduct proceedings", ["district attorney fails to institute/complete"], [], "", "", "", [], ""⟩,
        ⟨.power, "Attorney General", "same powers as district attorney under chapter", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "county", "bears all costs incurred by Attorney General", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county governing body", "order payment of certified costs to AG", [], [], "", "", "available county funds", [], ""⟩,
        ⟨.duty, "Secretary of State", "order reimbursement to AG from county revenues", ["no payment within 30 days"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s312_030 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "tax collector", "prepare annual foreclosure list of properties", [], [], "within two months after delinquency day", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.duty, "tax collector", "include owners appearing in latest tax roll", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "tax collector", "state owner name is suppressed by law", ["owner is exempt public employee/attorney"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.duty, "tax collector", "include property description from latest roll", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/c", some 3⟩, [⟨.duty, "tax collector", "include delinquent tax years for each property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/d", some 4⟩, [⟨.duty, "tax collector", "include principal delinquent taxes and accrued interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 5⟩, [⟨.duty, "tax collector", "charge and collect interest under ORS 311.505(2)", [], [], "thereafter until judgment under ORS 312.090", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s312_040 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x4, "1/a/A", some 2⟩, [⟨.duty, "county", "publish foreclosure list once in designated newspaper", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "newspaper", "charge at legal rate", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county", "mail copy of notice to incorporated cities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/a/B", some 3⟩, [⟨.duty, "county", "deliver notice to deed-record owners", [], [], "", "", "address under ORS 93.260/311.555/311.560", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b/A", some 5⟩, [⟨.permission, "county", "serve foreclosure notice personally", [], ["paragraph (a) of this subsection"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b/B", some 6⟩, [⟨.permission, "county", "exclude personally served owners from foreclosure list", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 7⟩, [⟨.duty, "counties", "conduct due diligence to locate property owners", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 8⟩, [], true⟩,
    ⟨⟨x4, "3/a", some 9⟩, [⟨.duty, "county", "include exact unpaid taxes, interest, and fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/b", some 10⟩, [⟨.duty, "county", "include specified warning language in 14-point capitals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/c", some 11⟩, [⟨.duty, "county", "include name, requirements, process of deferral programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/d", some 12⟩, [⟨.duty, "county", "include assistance and legal referral information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/e", some 13⟩, [⟨.duty, "county", "include multilingual referral and required statement", [], [], "", "", "in five common non-English languages", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 14⟩, [⟨.duty, "county", "identify particular property subject of notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 15⟩, [⟨.duty, "interested persons", "take notice of foreclosure proceeding and steps", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s312_050 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "tax collector", "institute proceedings to foreclose delinquent tax liens", [], [], "three months after latest delinquency day", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.procedure, "county", "bring one general in rem foreclosure proceeding", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "person on latest roll", "considered and treated as owner of property", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "county", "proceed against property as unknown owner", ["owner unknown or exempt under ORS 192.345"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s312_060 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.procedure, "foreclosing entity", "file verified written foreclosure application and list", [], [], "day of first foreclosure list publication", "", "clerk of court", [], ""⟩,
        ⟨.power, "parties", "make amendments permissible in civil action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [], true⟩,
    ⟨⟨x6, "2/a", some 2⟩, [⟨.effect, "tax assessment or charge", "not invalid from assessment roll irregularity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b", some 3⟩, [⟨.effect, "tax assessment or charge", "not invalid from roll untimeliness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/c", some 4⟩, [⟨.effect, "tax assessment or charge", "not invalid from missing or incorrect name", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 5⟩, [⟨.effect, "tax assessment or charge", "not affected by officer error or informality", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 6⟩, [⟨.power, "court", "correct irregularity, informality, omission, or error", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s312_070 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.right, "person interested in property", "file verified answer and defense to application", [], [], "within 30 days after first publication", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s312_080 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.duty, "court", "examine application for judgment", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "court", "hear matter summarily without other pleading", ["answer and defense filed"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s312_090 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.duty, "court", "give judgment and order liens foreclosed", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "judgment", "several judgment and lien on each parcel", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "judgment", "bears interest at legal rate from entry", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s312_100 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.duty, "court", "order several properties sold to county", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "clerk of court", "deliver certified copy of judgment to collector", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "certified copy of judgment", "constitutes certificate of sale to county", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s312_110 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.right, "any person", "remove property before judgment by paying amounts", [], [], "any time prior to judgment", "", "", [], ""⟩,
        ⟨.duty, "any person", "pay five percent penalty on taxes/interest", [], [], "after first publication of list", "", "", [], ""⟩,
        ⟨.effect, "penalty and fee", "in lieu of publication and foreclosure costs", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "tax collector", "update tax roll and remove property", ["payments received before judgment application filed"], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "order property removed from list and proceeding", ["subsequent to application filing"], [], "", "", "", [], ""⟩,
        ⟨.effect, "removal from proceeding", "does not release property from unpaid liens", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s312_120 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "county", "hold sold properties for two years", [], ["ORS 312.122", "sooner redeemed"], "two years from judgment", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.right, "interested person or lienholder", "redeem property by paying judgment, penalty, fee", [], [], "during two-year period", "", "", [], ""⟩,
        ⟨.effect, "five percent penalty and fee", "in lieu of all foreclosure costs", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "county", "use fee to defray notice costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.effect, "redeemed property", "subject to taxation assessment during redemption period", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 3⟩, [⟨.right, "partial lienholder", "redeem part by paying proportionate amount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5", some 4⟩, [], true⟩,
    ⟨⟨x12, "5/a", some 5⟩, [⟨.effect, "fee", "amounts to $50", [], [], "before certified mail notice under ORS 312.125", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5/b", some 6⟩, [⟨.effect, "fee", "amounts to greater of $50 or search costs", [], [], "on or after certified mail notice", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s312_122 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.power, "county", "require tax collector deed property to county", ["ORS 312.180 waste", "or six-month abandonment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/a", some 1⟩, [], false⟩,
    ⟨⟨x13, "1/b", some 2⟩, [], false⟩,
    ⟨⟨x13, "2/a", some 4⟩, [⟨.duty, "county", "set date, time, and place for hearing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b", some 5⟩, [⟨.right, "owner and lienholder", "opportunity to be heard at waste hearing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/c", some 6⟩, [⟨.duty, "county governing body", "order possession forfeited and deed executed", ["waste or abandonment found", "unredeemed in 30 days"], [], "", "", "", [], ""⟩,
        ⟨.effect, "all redemption rights", "terminate on execution of deed to county", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/d", some 7⟩, [⟨.duty, "county", "provide hearing procedures compatible with due process", [], [], "", "", "county ordinance", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 8⟩, [⟨.duty, "county", "notify owner and lienholders of hearing", [], [], "not less than 30 days before hearing", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/a", some 9⟩, [⟨.duty, "county", "include hearing date, time, and place", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/b", some 10⟩, [⟨.duty, "county", "include date of judgment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/c", some 11⟩, [⟨.duty, "county", "include normal expiration date of redemption period", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/d", some 12⟩, [⟨.duty, "county", "include warning of forfeiture after 30 days", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/e", some 13⟩, [⟨.duty, "county", "include legal description and tax account number", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/f", some 14⟩, [⟨.duty, "county", "include owner name from latest tax roll", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 15⟩, [⟨.procedure, "county", "give notice by certified and regular mail", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5/a", some 17⟩, [⟨.duty, "county", "address notice to owner deed-records address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5/b", some 18⟩, [⟨.duty, "county", "address notice to lienholder's likely actual address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "6", some 19⟩, [⟨.effect, "county", "considered to have made reasonable inquiry", ["notice mailed to registered agent or office"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "7", some 20⟩, [⟨.definition, "records of the county", "meaning given in ORS 312.125(7)", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s312_125 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1/a", some 1⟩, [⟨.duty, "tax collector", "provide notice of redemption expiration", [], [], ">= 1 year before redemption expires", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/b", some 2⟩, [⟨.exemption, "person whose interest terminated non-foreclosure", "not entitled to redemption expiration notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/c", some 3⟩, [⟨.duty, "counties", "conduct due diligence to locate interested owners", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 4⟩, [], true⟩,
    ⟨⟨x14, "2/a", some 5⟩, [⟨.duty, "tax collector", "include exact unpaid taxes interest and fees", [], [], "", "", "redemption expiration notice", [], ""⟩], true⟩,
    ⟨⟨x14, "2/b", some 6⟩, [⟨.duty, "tax collector", "include specified warning language in 14-point type", [], [], "", "", "redemption expiration notice", [], ""⟩], true⟩,
    ⟨⟨x14, "2/c", some 7⟩, [⟨.duty, "tax collector", "include date of judgment", [], [], "", "", "redemption expiration notice", [], ""⟩], true⟩,
    ⟨⟨x14, "2/d", some 8⟩, [⟨.duty, "tax collector", "include date redemption period expires", [], [], "", "", "redemption expiration notice", [], ""⟩], true⟩,
    ⟨⟨x14, "2/e", some 9⟩, [⟨.duty, "tax collector", "include warning regarding deed to county", [], [], "", "", "redemption expiration notice", [], ""⟩], true⟩,
    ⟨⟨x14, "2/f", some 10⟩, [⟨.duty, "tax collector", "include legal description and tax account number", [], [], "", "", "redemption expiration notice", [], ""⟩], true⟩,
    ⟨⟨x14, "2/g", some 11⟩, [⟨.duty, "tax collector", "include owner name on latest tax roll", [], [], "", "", "redemption expiration notice", [], ""⟩], true⟩,
    ⟨⟨x14, "2/h", some 12⟩, [⟨.duty, "tax collector", "include surplus claim information", [], [], "", "", "redemption expiration notice", [], ""⟩], true⟩,
    ⟨⟨x14, "2/i", some 13⟩, [⟨.duty, "tax collector", "include legal and foreclosure assistance information", [], [], "", "", "redemption expiration notice", [], ""⟩], true⟩,
    ⟨⟨x14, "2/j", some 14⟩, [⟨.duty, "tax collector", "include relief programs information", [], [], "", "", "redemption expiration notice", [], ""⟩], true⟩,
    ⟨⟨x14, "2/k", some 15⟩, [⟨.duty, "tax collector", "include referral in five non-English languages", [], [], "", "", "redemption expiration notice", [], ""⟩], true⟩,
    ⟨⟨x14, "3/a", some 17⟩, [⟨.procedure, "tax collector", "mail notice by certified and regular mail", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/b", some 18⟩, [⟨.duty, "tax collector", "post copy of notice to county website", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4/a", some 20⟩, [⟨.procedure, "tax collector", "address owner notice using deed or tax records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4/b", some 21⟩, [⟨.procedure, "tax collector", "address non-owner notice to likely actual address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4/b/A", some 22⟩, [⟨.duty, "filer of interest document", "include address of interest holder", [], [], "filed on or after Sept 27 1987", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4/b/B", some 23⟩, [⟨.duty, "filer of interest document", "include tax account number if known", [], [], "filed on or after Sept 27 1987", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5", some 24⟩, [⟨.effect, "omission of address or tax account", "does not invalidate lien or relieve duty", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "6", some 25⟩, [⟨.effect, "mailing to registered agent or office", "constitutes reasonable inquiry for corporation or partnership", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "7/a", some 27⟩, [], true⟩,
    ⟨⟨x14, "7/a/A", some 28⟩, [⟨.definition, "records of the county", "grantor-grantee indexes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "7/a/B", some 29⟩, [⟨.definition, "records of the county", "records described in ORS 205.130(1) and (2)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "7/a/C", some 30⟩, [⟨.definition, "records of the county", "County Clerk Lien Record under ORS 205.130(3)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "7/a/D", some 31⟩, [⟨.definition, "records of the county", "records described in ORS 205.246", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "7/a/E", some 32⟩, [⟨.definition, "records of the county", "records described in ORS 87.372", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "7/a/F", some 33⟩, [⟨.definition, "records of the county", "other clerk real property records with address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "7/b", some 34⟩, [], true⟩,
    ⟨⟨x14, "7/b/A", some 35⟩, [⟨.definition, "records of the county", "appropriate court records described in ORS 7.010", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "7/b/B", some 36⟩, [⟨.definition, "records of the county", "probate records described in ORS 7.230/240", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court clerk or administrator", "assist tax collector in examining records", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 17, some 18, some 20, some 21, some 22, some 23, some 24, some 25, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36]⟩

noncomputable def c_s312_130 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.effect, "tax collector receipt of redemption money", "releases county foreclosure claims", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "tax collector", "make redemption entries in records immediately", [], [], "on receipt of redemption money", "", "", [], ""⟩,
        ⟨.duty, "tax collector", "deliver certificate of redemption to redemptioner", [], [], "on receipt of redemption money", "", "", [], ""⟩,
        ⟨.procedure, "tax collector", "include description amount and judgment date", [], [], "", "", "certificate of redemption", [], ""⟩,
        ⟨.procedure, "tax collector", "sign certificate of redemption", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "redemptioner", "file certificate with court clerk", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court clerk", "enter certificate in register and case file", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "tax collector or court clerk", "charge fee for certificate of redemption", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s312_140 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.right, "mortgagee or recorded lienholder", "file request for foreclosure list notice", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "filer of notice request", "include required property and lienholder info", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "tax collector", "need not give notice after lien expires", [], ["further request filed"], "", "", "", [], ""⟩,
        ⟨.duty, "tax collector", "certify and return duplicate request form", ["duplicate furnished"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.duty, "tax collector", "send written notice by registered or certified mail", ["property included in foreclosure list"], [], "", "", "", [], ""⟩,
        ⟨.duty, "tax collector", "note mailing in latest tax roll", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "tax roll notation", "is prima facie evidence of mailing", [], [], "", "", "", [], ""⟩,
        ⟨.power, "tax collector", "issue one general notice for multiple properties", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s312_150 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.effect, "tax collector failure to give notice", "does not invalidate foreclosure", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "lienholder right to redeem", "terminates 30 days after notice mailing", [], [], "30 days after notice mailing", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s312_160 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.effect, "official tax or redemption receipt", "constitutes additional lien on property", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "amount paid by lienholder", "collectible in manner of original lien", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s312_170 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.power, "governing body of public corporation", "use funds to remove property or redeem", [], [], "", "", "", [], ""⟩,
        ⟨.right, "public corporation", "same redemption right as property owner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.power, "public corporation", "add disbursed amount to lien docket", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "disbursed amount", "recoverable as part of original lien", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.power, "county and public corporation", "enter cooperative agreement on foreclosure sales", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s312_180 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.effect, "tax foreclosure sale to county", "does not affect possession during redemption", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "waste committed by or under former owner", "forfeits possession right and warrants punishment", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s312_190 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [], true⟩,
    ⟨⟨x21, "1", some 0⟩, [⟨.duty, "tax collector", "publish general notice of redemption expiration", [], [], "10 to 30 days before expiration", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.procedure, "tax collector", "include judgment date expiration date and warnings", [], [], "", "", "general published notice", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.duty, "tax collector", "publish notice in two weekly newspaper issues", [], [], "within 20-day period", "", "", [], ""⟩,
        ⟨.duty, "tax collector", "attach proof of publication to county deed", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "tax collector", "need not include property descriptions or owners", [], [], "", "", "general published notice", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s312_200 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.duty, "tax collector", "deed unredeemed properties to county", [], [], "after two-year period", "", "", [], ""⟩,
        ⟨.effect, "rights of redemption", "terminate upon execution of county deed", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "county or tax collector", "no return or confirmation required", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s312_210 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.right, "party", "appeal judgment or final order", [], [], "at hearing or within 30 days", "", "", [], ""⟩,
        ⟨.procedure, "Court of Appeals", "govern appeal under equitable appeal statutes", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s312_214 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.purpose, "state", "declare public policy on tax foreclosure title", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1", some 0⟩, [⟨.purpose, "state", "county foreclosure title shall have utmost stability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.purpose, "state", "owners have continuing duty to investigate foreclosure", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s312_216 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [], true⟩,
    ⟨⟨x25, "1", some 0⟩, [⟨.effect, "conclusively deemed noticed", "property has been and will be assessed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.effect, "conclusively deemed noticed", "tax became and will become delinquent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 2⟩, [⟨.effect, "conclusively deemed noticed", "tax became and will be a lien", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4", some 3⟩, [⟨.effect, "conclusively deemed noticed", "unpaid tax lien enforced by foreclosure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "5", some 4⟩, [⟨.effect, "conclusively deemed noticed", "tax foreclosure proceedings are in rem", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "6", some 5⟩, [⟨.effect, "conclusively deemed noticed", "owners have duty to investigate foreclosure", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s312_218 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [], true⟩,
    ⟨⟨x26, "1/a", some 1⟩, [⟨.effect, "county", "conclusively deemed in hostile constructive possession", [], [], "from date of deed execution", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/b", some 2⟩, [⟨.effect, "county", "conclusively deemed to have had constructive possession", [], [], "from date of deed execution", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/c", some 3⟩, [⟨.effect, "deed recording", "conclusively deemed notice to the world", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 4⟩, [⟨.right, "person claiming ownership", "remedy of ejectment against county", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s312_220 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.effect, "foreclosure judgment to county", "conclusive evidence of regularity and validity", [], ["taxes paid or property not assessable"], "", "", "", [], ""⟩,
        ⟨.effect, "foreclosure judgment to county", "prima facie evidence taxes unpaid and assessable", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "foreclosure judgment to county", "estops pre-existing objections to judgment or title", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s312_230 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.procedure, "claimant", "commence action within two years of judgment", [], [], "within two years of judgment", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.duty, "claimant against county or grantee", "pay charged taxes plus interim taxes into court", [], [], "with first pleading", "", "", [], ""⟩,
        ⟨.duty, "claimant against county title holder", "pay charged amount plus six percent interest", [], [], "with first pleading", "6 percent interest per year", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 2⟩, [⟨.effect, "this section", "construed as prescription and limitation statute", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s312_240 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.duty, "court", "determine value of county or purchaser improvements", [], [], "upon vacating foreclosure judgment", "", "", [], ""⟩,
        ⟨.duty, "court", "give judgment and collect from claimant", [], [], "before putting claimant in possession", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s312_250 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.effect, "ORS 312.010 to 312.240", "does not impair specified municipal corporation rights", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s312_260 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.right, "rightful owner or interested person", "conveyance of fraudulently concealed lands by purchase", ["county acquired title by tax foreclosure", "title fraudulently concealed or unlawfully held"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.permission, "rightful owner or interested person", "file notice of intention to purchase", [], [], "while county holds title", "", "county clerk of county", [], ""⟩,
        ⟨.procedure, "rightful owner or interested person", "acknowledge and record notice in deed records; serve copy on DA", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "rightful owner or interested person", "complete purchase by cash or agreement", [], [], "within 1 year of filing or final determination", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 2⟩, [⟨.exemption, "section", "lands dedicated to public use or conveyed before notice", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "purchaser under this section", "succeeds to county's contract interest", [], [], "", "", "lands sold to innocent purchaser under contract", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s312_270 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.effect, "conveyance to county", "vests title free from liens except municipal assessments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [⟨.effect, "private purchaser at county resale", "acquires title free of municipal assessments", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s312_290 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [⟨.power, "county court or commissioners", "sell property to defaulting city without notice", ["city defaulted on bonds", "unpaid assessments", "acquired by foreclosure"], [], "", "", "", [], ""⟩,
        ⟨.power, "county court or commissioners", "act for all interested taxing districts in sale", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s312_300 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [⟨.effect, "post-judgment proceedings or tax deeds", "not invalidated for irregularities omissions or defects", [], ["record owner actually misled to owner's injury"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s312_310 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.power, "county court or commissioners", "accept deeds to timber property in foreclosure", ["fire materially reduced value", "expediting harvest necessary"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [⟨.power, "county court or commissioners", "sell fire-damaged timber deemed in county's best interest", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county court or commissioners", "sell acquired lands as provided for tax-foreclosed lands", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 2⟩, [⟨.procedure, "county", "distribute timber proceeds under ORS 275.275", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "road use and other timber-related payments", "considered proceeds from sale of timber", [], [], "received after May 16, 1955", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "4", some 3⟩, [⟨.effect, "section", "applies only to single fire exceeding 10,000 acres", [], [], "", ">10,000 acres", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s312_360 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [⟨.effect, "sales of land for taxes", "declared legal and valid passing good title", [], [], "", "", "made to counties or public corporations", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 1⟩, [⟨.effect, "post-judgment proceedings or tax deeds", "not invalidated for irregularities omissions or defects", [], ["record owner actually misled to owner's injury"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s312_370 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [⟨.effect, "pre-1903 sheriff delinquent tax sales", "validated despite omitting place of sale in notice", [], [], "made before May 22, 1903", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s312_380 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "", none⟩, [⟨.effect, "failure to issue certificate of sale", "does not affect foreclosure proceeding", [], [], "before June 14, 1939", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s312_390 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "", none⟩, [⟨.permission, "mortgagee or recorded lienholder", "file request for notice of proposed sale", [], [], "", "", "city treasurer", [], ""⟩,
        ⟨.procedure, "mortgagee or recorded lienholder", "include required details and lien expiration date", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "city treasurer", "need not give notice after lien expiration", [], ["further request filed"], "", "", "", [], ""⟩,
        ⟨.duty, "city treasurer", "certify filing and deliver duplicate request", ["lienholder furnishes duplicate form"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s312_400 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "1", some 0⟩, [⟨.duty, "city treasurer", "give notice of proposed sale to lienholder", ["treasurer posts or publishes notice of sale"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2", some 1⟩, [⟨.duty, "city treasurer", "note mailing on record; make and keep certificate", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "certificate of mailing", "conclusive evidence that notice was mailed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3", some 2⟩, [⟨.procedure, "city treasurer", "mail notice to lienholder", [], [], "at least 21 days before sale", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "4", some 3⟩, [], true⟩,
    ⟨⟨x40, "4/a", some 4⟩, [⟨.procedure, "city treasurer", "include owner name in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "4/b", some 5⟩, [⟨.procedure, "city treasurer", "include property description in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "4/c", some 6⟩, [⟨.procedure, "city treasurer", "include sale date in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "4/d", some 7⟩, [⟨.procedure, "city treasurer", "include assessment description and amount unpaid in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "4/e", some 8⟩, [⟨.procedure, "city treasurer", "include amount necessary to prevent sale in notice", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s312_410 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "", none⟩, [⟨.effect, "failure to give notice", "renders deed void until notice given and 30 days elapse", [], [], "", "", "", [], ""⟩,
        ⟨.right, "mortgagee or lienholder", "redeem property", [], [], "within 30 days after notice given", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s312_420 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "", none⟩, [⟨.effect, "ORS 312.390 to 312.410", "apply to designated non-treasurer collecting officer", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s312_500 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "", none⟩, [], true⟩,
    ⟨⟨x43, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x43, "1/a/A", some 2⟩, [⟨.definition, "claimant", "owner of property on tax sale date", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/a/B", some 3⟩, [⟨.definition, "claimant", "former owner's estate, heirs, representative or successor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/b", some 4⟩, [], true⟩,
    ⟨⟨x43, "1/b/A", some 5⟩, [⟨.definition, "claimant", "excludes creditors or garnishers of claimant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/b/B", some 6⟩, [⟨.definition, "claimant", "excludes other persons holding interest in foreclosed property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/b/C", some 7⟩, [⟨.definition, "claimant", "excludes assignees of claimant's interest in surplus", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2", some 8⟩, [⟨.definition, "former owner", "owner described in subsection (1)(a)(A)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "3", some 9⟩, [⟨.definition, "surplus", "meaning given by ORS 312.530", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s312_510 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "", none⟩, [⟨.duty, "State Treasury", "make required notices available on website", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s312_515 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "", none⟩, [], true⟩,
    ⟨⟨x45, "1", some 0⟩, [⟨.duty, "county", "provide foreclosure notice to state and municipality", [], [], "on date proceedings instituted", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "2", some 1⟩, [⟨.duty, "county", "provide redemption expiration notice to state and municipality", [], [], "at least 1 year before expiration", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s312_520 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "1/a/A", some 2⟩, [⟨.power, "county", "retain property or transfer to nonprofit", [], [], "after redemption period expires", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "1/a/B", some 3⟩, [⟨.duty, "county", "procure appraisal from unaffiliated licensed appraiser", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "1/b", some 4⟩, [⟨.duty, "county", "sell un-retained property under subsections (2) and (3)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2/a", some 6⟩, [⟨.effect, "subsection (2)", "applies to primary residences in residential zone", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2/b", some 7⟩, [⟨.duty, "county", "list property with unaffiliated broker or agent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2/c", some 8⟩, [⟨.duty, "county", "procure appraisal from unaffiliated licensed appraiser", ["tax statement real market value exceeds $250,000"], [], "", ">$250,000", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2/d", some 9⟩, [⟨.duty, "county", "set list price at highest reasonably expected price", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "3/a", some 11⟩, [⟨.duty, "county", "conduct public high-bid auction", ["broker unable to agree, unable to sell, or nonresidential"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "3/a/A", some 12⟩, [], true⟩,
    ⟨⟨x46, "3/a/B", some 13⟩, [], true⟩,
    ⟨⟨x46, "3/a/C", some 14⟩, [], true⟩,
    ⟨⟨x46, "3/b", some 15⟩, [⟨.duty, "county", "sell property to highest bidder exceeding allowable costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "3/c", some 16⟩, [], true⟩,
    ⟨⟨x46, "3/c/A", some 17⟩, [⟨.duty, "county", "advertise in multiple listing service", [], [], "at least 30 days before auction", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "3/c/B", some 18⟩, [⟨.procedure, "county", "limit private auction fee to three percent of surplus", [], [], "", "3 percent of surplus", "", [], ""⟩], true⟩,
    ⟨⟨x46, "3/c/C", some 19⟩, [⟨.duty, "county", "require minimum bid of two-thirds fair market value", [], [], "", "two-thirds FMV", "", [], ""⟩], true⟩,
    ⟨⟨x46, "3/d", some 20⟩, [], true⟩,
    ⟨⟨x46, "3/d/A", some 21⟩, [⟨.effect, "fair market value", "real market value on most recent tax statement", [], [], "as of deeding to county", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "3/d/B", some 22⟩, [⟨.effect, "fair market value", "greater of appraised value or real market value", ["appraisal required under (1)(a)(B) or (2)(c)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "3/e", some 23⟩, [⟨.permission, "county", "include real-time online bidding process", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "4", some 24⟩, [⟨.duty, "county", "conduct second auction with starting bid at costs", ["property fails to sell at auction"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "5", some 25⟩, [⟨.power, "county", "forgive outstanding taxes and retain or transfer", ["property fails to sell at second auction"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "6", some 26⟩, [⟨.effect, "appraisal", "does not require redetermining ad valorem property tax values", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "7", some 27⟩, [⟨.exemption, "county disposition agreements", "exempt from Public Contracting Code", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "8", some 28⟩, [⟨.duty, "county treasurer", "deposit gross proceeds in separate interest-bearing account", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "interest earned on proceeds", "included in amount to be distributed", [], [], "", "", "", [], ""⟩], true⟩],
    [some 2, some 3, some 4, some 6, some 7, some 8, some 9, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28]⟩

noncomputable def c_s312_530 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "1", some 0⟩, [⟨.definition, "surplus", "value of disposed property less allowable county costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "2", some 1⟩, [⟨.procedure, "county", "determine surplus within 60 days of deposit or valuation", [], [], "within 60 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "3", some 2⟩, [], true⟩,
    ⟨⟨x47, "3/a", some 3⟩, [⟨.effect, "value of property", "fair market value under ORS 312.520 (3)(d)", [], [], "", "", "retained or transferred property", [], ""⟩], true⟩,
    ⟨⟨x47, "3/b", some 4⟩, [], true⟩,
    ⟨⟨x47, "3/b/A", some 5⟩, [⟨.effect, "value of property", "stated consideration on deed to bona fide purchaser", [], [], "", "", "property sold by real estate broker", [], ""⟩], true⟩,
    ⟨⟨x47, "3/b/B", some 6⟩, [⟨.effect, "value of property", "stated consideration on deed to bona fide purchaser", [], [], "", "", "property sold at auction", [], ""⟩], true⟩,
    ⟨⟨x47, "3/c", some 7⟩, [⟨.effect, "value of property", "amount forgiven under ORS 312.520 (5)", [], [], "", "", "property failing to sell at auction", [], ""⟩], true⟩,
    ⟨⟨x47, "4", some 8⟩, [], true⟩,
    ⟨⟨x47, "4/a", some 9⟩, [⟨.effect, "allowable costs", "judgment amount under ORS 312.090 and post-judgment interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "4/b", some 10⟩, [⟨.effect, "allowable costs", "post-judgment taxes and interest through conveyance or claim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "4/b/A", some 11⟩, [], true⟩,
    ⟨⟨x47, "4/b/B", some 12⟩, [], true⟩,
    ⟨⟨x47, "4/c", some 13⟩, [⟨.effect, "allowable costs", "additional costs under ORS 275.275 (1)(a) to (c)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "4/d", some 14⟩, [⟨.effect, "allowable costs", "costs reimbursing municipal corporation claim under ORS 275.130", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "4/e", some 15⟩, [⟨.effect, "allowable costs", "penalties under ORS 312.990 or actual nuisance abatement costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "4/f", some 16⟩, [⟨.effect, "allowable costs", "reasonable foreclosure and disposition fees in lieu of penalty", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "5", some 17⟩, [⟨.duty, "county", "provide claimant itemized accounting of deducted costs", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s312_540 : Coverage :=
  ⟨x48, [
    ⟨⟨x48, "1", some 0⟩, [⟨.right, "claimant", "entitled to return of determined surplus", [], [], "as of property disposition date", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "2", some 1⟩, [⟨.procedure, "claimant", "claim surplus with State Treasurer under ORS 98.392/98.396", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "3/a", some 3⟩, [⟨.duty, "State Treasurer", "allow claim by heirs or representatives", ["deceased former owner estate not probated"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "3/b", some 4⟩, [⟨.procedure, "claimant", "include death certificate, will, statement, beneficiaries, shares, signatures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "3/b/A", some 5⟩, [], true⟩,
    ⟨⟨x48, "3/b/B", some 6⟩, [], true⟩,
    ⟨⟨x48, "3/b/C", some 7⟩, [], true⟩,
    ⟨⟨x48, "3/b/D", some 8⟩, [], true⟩,
    ⟨⟨x48, "3/b/E", some 9⟩, [], true⟩,
    ⟨⟨x48, "3/b/F", some 10⟩, [], true⟩,
    ⟨⟨x48, "3/c", some 11⟩, [⟨.effect, "resident heir for over one year", "presumed authorized to receive surplus for heirs", ["multiple heirs, no contrary agreement or nonresident objection"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "4", some 12⟩, [⟨.prohibition, "claimant", "claim interest in surplus before claim arises", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "5/a", some 14⟩, [⟨.right, "person other than claimant", "claim surplus based on valid lien or debt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "5/b", some 15⟩, [⟨.effect, "purported assignment of claim", "void", [], ["assignment protecting claimant's interests"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "6", some 16⟩, [⟨.effect, "ORS 312.500 to 312.560", "does not extinguish outstanding debts of former owner", [], ["extinguished property taxes"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 14, some 15, some 16]⟩

noncomputable def c_s312_550 : Coverage :=
  ⟨x49, [
    ⟨⟨x49, "1", some 0⟩, [⟨.duty, "county", "deliver surplus notice to claimant, Treasury, DOR, DOJ, municipality", [], [], "within 60 days after claim arises", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x49, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x49, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x49, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x49, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x49, "2", some 6⟩, [], true⟩,
    ⟨⟨x49, "2/a", some 7⟩, [⟨.duty, "county", "include specified 14-point capitalized text in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "2/b", some 8⟩, [], true⟩,
    ⟨⟨x49, "2/b/A", some 9⟩, [⟨.procedure, "county", "include amount of surplus owed in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "2/b/B", some 10⟩, [⟨.procedure, "county", "include explanation of who may be claimant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "2/b/C", some 11⟩, [⟨.procedure, "county", "include explanation of claim process", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "2/b/D", some 12⟩, [⟨.procedure, "county", "include right and deadline for writ of review", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "2/b/E", some 13⟩, [⟨.duty, "county", "include translation referral in five foreign languages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "3", some 14⟩, [⟨.duty, "state and county", "publish surplus, property description, claimant names, process", [], [], "", "", "websites of state and county", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s312_560 : Coverage :=
  ⟨x50, [
    ⟨⟨x50, "1", some 0⟩, [⟨.effect, "surplus", "is unclaimed property under ORS 98.302-98.436", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "2/a", some 2⟩, [⟨.duty, "county governing body", "file report and deliver surplus to Treasurer", [], ["paragraph (b) of this subsection"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "2/b", some 3⟩, [⟨.duty, "county governing body", "file report and deliver surplus", [], [], "within 30 days after surplus determined", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "3", some 4⟩, [], true⟩,
    ⟨⟨x50, "3/a", some 5⟩, [⟨.duty, "county governing body", "include ORS 98.352 (2) information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "3/b", some 6⟩, [⟨.duty, "county governing body", "include itemized accounting of allowable costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "4", some 7⟩, [⟨.power, "State Treasurer", "adopt rules governing reports under section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "5/a", some 9⟩, [⟨.prohibition, "any person", "maintain action for damages for authorized performance", [], ["paragraph (b) of this subsection"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "5/b", some 10⟩, [⟨.exemption, "damages claim", "immunity inapplicable to gross negligence fraud abuse", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 9, some 10]⟩

noncomputable def c_s312_990 : Coverage :=
  ⟨x51, [
    ⟨⟨x51, "", none⟩, [⟨.penalty, "former owner or permitted actor", "fine not less than twice wasted value", [], [], "", "", "property described in ORS 312.180", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s312_005, c_s312_010, c_s312_020, c_s312_030, c_s312_040, c_s312_050, c_s312_060, c_s312_070, c_s312_080, c_s312_090, c_s312_100, c_s312_110, c_s312_120, c_s312_122, c_s312_125, c_s312_130, c_s312_140, c_s312_150, c_s312_160, c_s312_170, c_s312_180, c_s312_190, c_s312_200, c_s312_210, c_s312_214, c_s312_216, c_s312_218, c_s312_220, c_s312_230, c_s312_240, c_s312_250, c_s312_260, c_s312_270, c_s312_290, c_s312_300, c_s312_310, c_s312_360, c_s312_370, c_s312_380, c_s312_390, c_s312_400, c_s312_410, c_s312_420, c_s312_500, c_s312_510, c_s312_515, c_s312_520, c_s312_530, c_s312_540, c_s312_550, c_s312_560, c_s312_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s312_005, c_s312_010, c_s312_020, c_s312_030, c_s312_040, c_s312_050, c_s312_060, c_s312_070, c_s312_080, c_s312_090, c_s312_100, c_s312_110, c_s312_120, c_s312_122, c_s312_125, c_s312_130, c_s312_140, c_s312_150, c_s312_160, c_s312_170, c_s312_180, c_s312_190, c_s312_200, c_s312_210, c_s312_214, c_s312_216, c_s312_218, c_s312_220, c_s312_230, c_s312_240, c_s312_250, c_s312_260, c_s312_270, c_s312_290, c_s312_300, c_s312_310, c_s312_360, c_s312_370, c_s312_380, c_s312_390, c_s312_400, c_s312_410, c_s312_420, c_s312_500, c_s312_510, c_s312_515, c_s312_520, c_s312_530, c_s312_540, c_s312_550, c_s312_560, c_s312_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T312.N0
