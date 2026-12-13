import UsLaw.Kernel.Norm
import States.OR.Code.T323.S0

namespace States.OR.Rules.Code.T323.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T323.«s323.730»
noncomputable abbrev x1 : Sec := States.OR.Code.T323.«s323.740»
noncomputable abbrev x2 : Sec := States.OR.Code.T323.«s323.800»
noncomputable abbrev x3 : Sec := States.OR.Code.T323.«s323.803»
noncomputable abbrev x4 : Sec := States.OR.Code.T323.«s323.804»
noncomputable abbrev x5 : Sec := States.OR.Code.T323.«s323.806»
noncomputable abbrev x6 : Sec := States.OR.Code.T323.«s323.807»
noncomputable abbrev x7 : Sec := States.OR.Code.T323.«s323.810»
noncomputable abbrev x8 : Sec := States.OR.Code.T323.«s323.813»
noncomputable abbrev x9 : Sec := States.OR.Code.T323.«s323.816»
noncomputable abbrev x10 : Sec := States.OR.Code.T323.«s323.850»
noncomputable abbrev x11 : Sec := States.OR.Code.T323.«s323.853»
noncomputable abbrev x12 : Sec := States.OR.Code.T323.«s323.856»
noncomputable abbrev x13 : Sec := States.OR.Code.T323.«s323.859»
noncomputable abbrev x14 : Sec := States.OR.Code.T323.«s323.862»
noncomputable abbrev x15 : Sec := States.OR.Code.T323.«s323.865»

noncomputable def c_s323_730 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.right, "Attorney General or permitted entity", "bring action to enforce or restrain violations", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s323_740 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.definition, "premises", "place of business licensed under this chapter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.definition, "premises", "place suspected for tobacco sale or distribution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 3⟩, [⟨.power, "Department of Revenue", "enter and examine premises when individual present", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "department personnel", "have reasonable cause individual present", ["outside regular business hours"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/a", some 4⟩, [⟨.power, "Department of Revenue", "enter and examine all business areas", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 5⟩, [⟨.power, "Department of Revenue", "enter and examine related storage areas off-premises", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 6⟩, [], true⟩,
    ⟨⟨x1, "3/a", some 7⟩, [⟨.power, "Department of Revenue", "examine tobacco sale or distribution business records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/b", some 8⟩, [⟨.power, "Department of Revenue", "examine records or equipment needed for compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/c", some 9⟩, [⟨.power, "Department of Revenue", "examine cigarettes or tobacco products", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 10⟩, [⟨.prohibition, "person", "interfere with or hinder entry or examination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 11⟩, [⟨.exemption, "residential area", "department may not enter or examine", [], ["non-residential lot or not nonconforming"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s323_800 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.definition, "adjusted for inflation", "increased per Master Settlement Agreement Exhibit C", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a", some 2⟩, [⟨.definition, "affiliate", "person owning, controlled by, or under common control", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x2, "2/b/A", some 4⟩, [⟨.definition, "owns, is owned, and ownership", "equity interest or equivalent of 10 percent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/b/B", some 5⟩, [⟨.definition, "person", "individual or any organization or group", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 6⟩, [⟨.definition, "allocable share", "Allocable Share defined in Master Settlement Agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/a", some 8⟩, [⟨.definition, "cigarette", "nicotine burning/heating product wrapped in paper", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/a/A", some 9⟩, [⟨.definition, "cigarette", "nicotine roll wrapped in non-tobacco paper", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/a/B", some 10⟩, [⟨.definition, "cigarette", "functional tobacco product likely offered as cigarette", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/a/C", some 11⟩, [⟨.definition, "cigarette", "roll wrapped in tobacco likely offered as cigarette", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/b", some 12⟩, [⟨.effect, "roll-your-own tobacco", "included in cigarette; 0.09 ounces constitutes one", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 13⟩, [], true⟩,
    ⟨⟨x2, "5/a", some 14⟩, [⟨.definition, "importer", "person receiving non-tax-paid foreign manufactured cigarettes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5/b", some 15⟩, [⟨.definition, "importer", "person removing cigarettes from customs bonded warehouse", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5/c", some 16⟩, [⟨.definition, "importer", "person smuggling or unlawfully bringing cigarettes into US", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6", some 17⟩, [⟨.definition, "Master Settlement Agreement", "1998 settlement between Oregon and tobacco manufacturers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "7", some 18⟩, [⟨.definition, "qualified escrow agreement", "escrow agreement described in ORS 180.415", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "8", some 19⟩, [⟨.definition, "qualified escrow fund", "unaffiliated financial institution escrow fund holding principal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "9", some 20⟩, [⟨.definition, "released claims", "Released Claims defined in Master Settlement Agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "10", some 21⟩, [⟨.definition, "releasing parties", "Releasing Parties defined in Master Settlement Agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "11/a", some 23⟩, [], true⟩,
    ⟨⟨x2, "11/a/A", some 24⟩, [⟨.definition, "tobacco product manufacturer", "entity manufacturing cigarettes for US sale", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "11/a/B", some 25⟩, [⟨.definition, "tobacco product manufacturer", "first purchaser anywhere for resale in US", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "11/a/C", some 26⟩, [⟨.definition, "tobacco product manufacturer", "successor of manufacturing or first-purchaser entity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "11/b", some 27⟩, [⟨.effect, "affiliate of tobacco manufacturer", "not manufacturer unless directly qualifying under paragraph (a)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "12/a", some 29⟩, [⟨.definition, "units sold", "tax-stamped or tax-due cigarettes sold in Oregon", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Revenue and AG", "promulgate rules to ascertain units sold", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "12/b", some 30⟩, [⟨.effect, "units sold", "excludes cigarettes state cannot tax under US law", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 2, some 3, some 4, some 5, some 6, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 23, some 24, some 25, some 26, some 27, some 29, some 30]⟩

noncomputable def c_s323_803 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.purpose, "State of Oregon", "smoking causes severe health concerns and deaths", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.purpose, "State of Oregon", "smoking creates state medical assistance legal obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.purpose, "State of Oregon", "state pays millions yearly for smoking illnesses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 3⟩, [⟨.purpose, "State of Oregon", "cigarette smoking burdens should be borne by manufacturers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 4⟩, [⟨.purpose, "State of Oregon", "Master Settlement Agreement obligates settled manufacturers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5/a", some 5⟩, [⟨.purpose, "State of Oregon", "settled manufacturers pay substantial sums to state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5/b", some 6⟩, [⟨.purpose, "State of Oregon", "settled manufacturers fund national public health foundation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5/c", some 7⟩, [⟨.purpose, "State of Oregon", "settled manufacturers reduce youth advertising and culture", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "6", some 8⟩, [⟨.purpose, "State of Oregon", "state public health obligations apply equally to all", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7", some 9⟩, [⟨.purpose, "State of Oregon", "requiring nonsettling manufacturers direct payments is state policy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7/a", some 10⟩, [⟨.purpose, "State of Oregon", "prevent short-term profiting and becoming judgment-proof", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7/b", some 11⟩, [⟨.purpose, "State of Oregon", "require manufacturers assume state healthcare costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7/c", some 12⟩, [⟨.purpose, "State of Oregon", "increase retail prices to reduce youth smoking", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7/d", some 13⟩, [⟨.purpose, "State of Oregon", "partially compensate state for smoking financial burdens", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s323_804 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.effect, "tobacco product manufacturer", "liable for equity assessment", [], ["complying Participating Manufacturer"], "", "", "Oregon sales after 2024-01-01", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.effect, "equity assessment", "$0.0188482 per unit sold adjusted inflation", [], [], "", "$0.0188482 per unit", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/a", some 3⟩, [⟨.duty, "liable tobacco product manufacturer", "certify compliance and remit assessment annually", [], [], "by April 15 following sales year", "", "", [], ""⟩,
        ⟨.duty, "liable tobacco product manufacturer", "submit amended certificates of compliance", ["sales or payment information changes"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/b", some 4⟩, [⟨.power, "Attorney General", "issue amended equity assessment notices", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "tobacco product manufacturer", "remit assessed amount to state", [], [], "within 30 days of amended notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/c", some 5⟩, [⟨.effect, "amounts recovered", "property of state; no other cause created", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "state", "deposit recovered amounts in Oregon Health Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/d", some 6⟩, [], true⟩,
    ⟨⟨x4, "3/d/A", some 7⟩, [⟨.right, "state", "bring claim against tobacco product manufacturer", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "funds paid to state", "credited dollar-for-dollar against judgment or settlement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/d/B", some 8⟩, [⟨.effect, "tobacco product manufacturer", "not relieved of other Oregon legal obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/e", some 9⟩, [⟨.right, "tobacco product manufacturer", "seek and receive credit or refund", [], [], "within one year after due date", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 10⟩, [⟨.power, "Attorney General", "sue manufacturer failing to remit amount due", [], [], "", "", "", [], ""⟩,
        ⟨.right, "Attorney General", "reasonable attorney fees, costs and expenses", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "state", "deposit fees, costs in Tobacco Enforcement Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5/a", some 12⟩, [⟨.penalty, "court", "impose civil penalty on manufacturer", ["violation of subsection (1)"], [], "", "up to 5% daily, max 100%", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5/b", some 13⟩, [⟨.penalty, "court", "impose civil penalty on manufacturer", ["knowing violation of subsection (1)"], [], "", "up to 15% daily, max 300%", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5/c", some 14⟩, [⟨.prohibition, "tobacco product manufacturer", "sell cigarettes to consumers in Oregon", ["second knowing violation", "max 2 years"], [], "", "", "", [], ""⟩,
        ⟨.effect, "failure to make required payment", "constitutes separate violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6", some 15⟩, [], true⟩,
    ⟨⟨x4, "6/a", some 16⟩, [⟨.effect, "importers", "jointly and severally liable for equity assessments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/b", some 17⟩, [⟨.power, "state", "sue importers to same extent as manufacturer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/c", some 18⟩, [⟨.effect, "cigarettes imported by importer", "constitute contraband subject to seizure and forfeiture", ["failure to remit within 15 days"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/d", some 19⟩, [⟨.duty, "nonparticipating foreign manufacturer", "provide importer declaration accepting liability and jurisdiction", [], [], "", "", "prescribed form", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s323_806 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [⟨.duty, "tobacco product manufacturer", "become Participating Manufacturer and perform obligations", [], ["electing escrow under (1)(b)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b/A", some 3⟩, [⟨.duty, "tobacco product manufacturer", "satisfy equity assessment and place amounts escrow", [], [], "annually by April 15", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b/A/i", some 4⟩, [⟨.effect, "escrow amount for 1999", "$0.0094241 per unit sold after 1999-10-23", [], [], "", "$0.0094241 per unit", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b/A/ii", some 5⟩, [⟨.effect, "escrow amount for 2000", "$0.0104712 per unit sold", [], [], "", "$0.0104712 per unit", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b/A/iii", some 6⟩, [⟨.effect, "escrow amount for 2001-2002", "$0.0136125 per unit sold", [], [], "", "$0.0136125 per unit", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b/A/iv", some 7⟩, [⟨.effect, "escrow amount for 2003-2006", "$0.0167539 per unit sold", [], [], "", "$0.0167539 per unit", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b/A/v", some 8⟩, [⟨.effect, "escrow amount for 2007-2023", "$0.0188482 per unit sold", [], [], "", "$0.0188482 per unit", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b/B", some 9⟩, [⟨.right, "tobacco product manufacturer", "receive interest or appreciation on escrow funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b/B/i", some 10⟩, [⟨.effect, "escrow funds", "released to pay judgment or settlement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b/B/ii", some 11⟩, [⟨.effect, "escrow funds", "released to pay equity assessment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b/B/iii", some 12⟩, [⟨.effect, "excess escrow funds", "released and revert to manufacturer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b/B/iv", some 13⟩, [⟨.effect, "unreleased escrow funds", "released to manufacturer after 25 years", [], [], "25 years after placement", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b/C", some 14⟩, [⟨.duty, "tobacco product manufacturer", "certify compliance annually to Attorney General", ["funds placed in escrow"], [], "", "", "", [], ""⟩,
        ⟨.power, "Attorney General", "bring civil action against noncompliant manufacturer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b/C/i", some 15⟩, [⟨.duty, "tobacco product manufacturer", "place required funds into escrow", [], [], "within 15 days", "", "", [], ""⟩,
        ⟨.penalty, "court", "impose civil penalty on manufacturer", [], [], "", "up to 5% daily, max 100%", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b/C/ii", some 16⟩, [⟨.duty, "tobacco product manufacturer", "place required funds into escrow", ["knowing violation"], [], "within 15 days", "", "", [], ""⟩,
        ⟨.penalty, "court", "impose civil penalty on manufacturer", ["knowing violation"], [], "", "up to 15% daily, max 300%", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b/C/iii", some 17⟩, [⟨.prohibition, "tobacco product manufacturer", "sell cigarettes to consumers in Oregon", ["second knowing violation", "max 2 years"], [], "", "", "", [], ""⟩,
        ⟨.effect, "failure to make annual deposit", "constitutes separate violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 18⟩, [], true⟩,
    ⟨⟨x5, "2/a", some 19⟩, [⟨.effect, "importers", "jointly and severally liable for escrow deposits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/b", some 20⟩, [⟨.power, "state", "sue importers to same extent as manufacturer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/c", some 21⟩, [⟨.effect, "cigarettes imported by importer", "constitute contraband subject to seizure and forfeiture", ["failure to deposit within 15 days"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/d", some 22⟩, [⟨.duty, "nonparticipating foreign manufacturer", "provide importer declaration accepting liability and jurisdiction", [], [], "", "", "prescribed form", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s323_807 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.permission, "tobacco product manufacturer", "assign interest in escrow funds to state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.effect, "assignment under subsection (1)", "permanent and irrevocable, applies to all moneys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.power, "parties to qualified escrow agreement", "amend agreement to execute assignment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [⟨.procedure, "assignor and assignee", "execute written assignment signed by parties", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "duly executed assignment", "enforceable after delivery to AG and bank", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 4⟩, [⟨.appropriation, "state", "deposit assigned funds in Oregon Health Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6", some 5⟩, [], true⟩,
    ⟨⟨x6, "6/a", some 6⟩, [⟨.right, "state", "bring claim against manufacturer", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "assigned funds", "credited dollar-for-dollar against judgment or settlement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6/b", some 7⟩, [⟨.effect, "tobacco product manufacturer", "not relieved of statutory obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "7", some 8⟩, [⟨.power, "Attorney General", "adopt implementation rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "8", some 9⟩, [⟨.permission, "financial institution", "petition circuit court for fund transfer order", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "financial institution", "serve petition on Attorney General at filing", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "order transfer of funds to health fund", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s323_810 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [], true⟩,
    ⟨⟨x7, "1", some 0⟩, [⟨.definition, "adjusted for inflation", "increased per Exhibit F Master Settlement formula", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.definition, "affiliate", "person owning, controlled by or under common control", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/a", some 2⟩, [⟨.definition, "owns, is owned and ownership", "ownership of 10 percent or more equity", [], [], "", "10 percent or more", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b", some 3⟩, [⟨.definition, "person", "individual, partnership, committee, association, corporation or group", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 4⟩, [⟨.definition, "qualified escrow fund", "escrow arrangement with qualifying financial institution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 5⟩, [⟨.definition, "released claims", "meaning in section II(gg) Master Settlement Agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 6⟩, [⟨.definition, "releasing parties", "meaning in section II(ii) Master Settlement Agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6", some 7⟩, [⟨.definition, "Smokeless Tobacco Master Settlement Agreement", "November 23 1998 settlement agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "7", some 8⟩, [⟨.definition, "smokeless tobacco products", "moist snuff or chewing tobacco", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "8/a", some 10⟩, [], true⟩,
    ⟨⟨x7, "8/a/A", some 11⟩, [⟨.definition, "tobacco product manufacturer", "entity manufacturing smokeless tobacco for US sale", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "8/a/B", some 12⟩, [⟨.definition, "tobacco product manufacturer", "first purchaser anywhere for resale in US", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "8/a/C", some 13⟩, [⟨.definition, "tobacco product manufacturer", "successor of manufacturer or first purchaser entity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "8/b", some 14⟩, [⟨.definition, "tobacco product manufacturer", "affiliate only if independently qualifying as manufacturer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "9", some 15⟩, [⟨.definition, "units sold", "number of individual containers sold in Oregon", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Revenue", "adopt rules to ascertain excise tax paid", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "unit container", "3.2 ounces moist snuff or 3.0 ounces chewing tobacco", [], [], "", "3.2 oz snuff, 3.0 oz chew", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s323_813 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.purpose, "General Assembly", "find smokeless tobacco use causes serious diseases", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.purpose, "General Assembly", "find smokeless tobacco use creates financial burdens", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.purpose, "General Assembly", "find state pays millions for related medical care", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 3⟩, [⟨.purpose, "General Assembly", "declare policy that manufacturers bear financial burdens", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 4⟩, [], true⟩,
    ⟨⟨x8, "5/a", some 5⟩, [⟨.purpose, "General Assembly", "find agreement obligates manufacturers to pay sums", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5/b", some 6⟩, [⟨.purpose, "General Assembly", "find agreement obligates manufacturers to fund foundation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5/c", some 7⟩, [⟨.purpose, "General Assembly", "find agreement obligates advertising and marketing changes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "6", some 8⟩, [⟨.purpose, "General Assembly", "declare policy requiring nonparticipating manufacturers establish reserve", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s323_816 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], true⟩,
    ⟨⟨x9, "1/a", some 1⟩, [⟨.duty, "tobacco product manufacturer", "comply with Master Settlement Agreement provisions", ["selling smokeless products in Oregon"], [], "after September 28, 2009", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [⟨.duty, "tobacco product manufacturer", "place required amount into qualified escrow", ["selling smokeless products in Oregon"], [], "annually by April 15", "$0.40 per unit adjusted", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 3⟩, [⟨.right, "tobacco product manufacturer", "receive interest or appreciation on escrowed funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/a", some 4⟩, [⟨.effect, "escrowed funds", "released to pay judgment or settlement", [], [], "", "", "State or releasing party claims", [], ""⟩], true⟩,
    ⟨⟨x9, "2/b", some 5⟩, [⟨.effect, "escrowed funds", "released to refund excess escrow amount", ["proves amount exceeded MSA payments"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/c", some 6⟩, [⟨.effect, "escrowed funds", "refunded to manufacturer after 25 years", [], ["released under (a) or (b)"], "after 25 years", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 9⟩, [⟨.duty, "tobacco product manufacturer", "certify compliance annually to Attorney General", ["elects to escrow funds"], [], "annually", "", "", [], ""⟩,
        ⟨.power, "Attorney General", "bring civil action for failure to escrow", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/a", some 10⟩, [⟨.duty, "noncompliant manufacturer", "place required funds into escrow", [], [], "within 15 days", "", "", [], ""⟩,
        ⟨.penalty, "court", "impose civil penalty to General Fund", [], [], "", "up to 5% daily, max 100%", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/b", some 11⟩, [⟨.duty, "knowing violator", "place required funds into escrow", [], [], "within 15 days", "", "", [], ""⟩,
        ⟨.penalty, "court", "impose civil penalty to General Fund", [], [], "", "up to 15% daily, max 300%", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/c", some 12⟩, [⟨.prohibition, "repeat knowing violator", "sell smokeless tobacco products in Oregon", [], [], "period not exceeding two years", "", "", [], ""⟩,
        ⟨.effect, "failure to deposit", "constitutes separate violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s323_850 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "ensure cigarettes manufactured for domestic consumption", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.purpose, "Legislative Assembly", "align state law with federal cigarette acts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s323_853 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [], true⟩,
    ⟨⟨x11, "1", some 0⟩, [⟨.definition, "Cigarette", "combustible nicotine product meeting specified criteria", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [⟨.definition, "Cigarette", "roll of tobacco wrapped in non-tobacco", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [⟨.definition, "Cigarette", "functional tobacco product likely offered as cigarette", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/c", some 3⟩, [⟨.definition, "Cigarette", "roll wrapped in tobacco likely cigarette", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 4⟩, [⟨.definition, "Cigarette", "includes roll-your-own tobacco", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "0.09 ounces roll-your-own", "constitutes one individual cigarette", [], [], "", "0.09 ounces", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 5⟩, [⟨.definition, "Cigarette distributor", "person selling cigarettes to tobacco retailer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 6⟩, [⟨.definition, "Package", "carton or container distributing cigarettes to consumers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 7⟩, [⟨.definition, "Tobacco product manufacturer", "meaning given in ORS 323.800", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6", some 8⟩, [⟨.definition, "Tobacco retailer", "person offering cigarettes for sale to public", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s323_856 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [⟨.prohibition, "any person", "affix tax stamp differing from federal law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [⟨.prohibition, "any person", "affix tax stamp to unlawfully imported package", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/c", some 3⟩, [⟨.prohibition, "any person", "affix tax stamp to export-labeled package", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/d", some 4⟩, [⟨.prohibition, "any person", "affix tax stamp to altered package", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 5⟩, [⟨.penalty, "seller or possessor", "commits offense of unstamped cigarette possession", ["stamp affixed in violation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 6⟩, [⟨.duty, "Department of Justice", "notify Department of Revenue of violation", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Revenue", "automatically suspend distributor license for 90 days", [], [], "for 90 days", "", "", [], ""⟩,
        ⟨.duty, "Department of Revenue", "revoke distributor license under ORS 323.140", ["subsequent violation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 7⟩, [⟨.power, "Oregon State Police", "seize, destroy or resell stamped packages", ["on or after notice date"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Department of Revenue", "refund or credit denominated stamp value", ["seizure, destruction or resale occurred"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5", some 8⟩, [⟨.effect, "violation of section", "unlawful practice under ORS 646.605-646.652", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s323_859 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], true⟩,
    ⟨⟨x13, "1/a", some 1⟩, [⟨.duty, "Department of Revenue", "issue notice of licensing provisions", [], [], "within 45 days post-10-23-1999", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b", some 2⟩, [⟨.duty, "Department of Revenue", "issue notice of penalties to retailers, distributors", [], [], "within 45 days post-10-23-1999", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 3⟩, [⟨.duty, "Department of Revenue", "specify enforcement date in notice", [], [], "60 to 90 days post-mailing", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 4⟩, [⟨.procedure, "Department of Revenue", "send written notice by first class mail", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 5⟩, [⟨.effect, "failure to receive notice", "no defense to suspension, revocation or seizure", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s323_862 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.power, "Department of Revenue", "disclose tobacco information to Attorney General", [], [], "", "", "ORS 323.800 to 323.807 enforcement", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s323_865 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.power, "Department of Justice", "adopt rules under ORS chapter 183", [], [], "", "", "ORS 323.850 to 323.862", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s323_730, c_s323_740, c_s323_800, c_s323_803, c_s323_804, c_s323_806, c_s323_807, c_s323_810, c_s323_813, c_s323_816, c_s323_850, c_s323_853, c_s323_856, c_s323_859, c_s323_862, c_s323_865]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s323_730, c_s323_740, c_s323_800, c_s323_803, c_s323_804, c_s323_806, c_s323_807, c_s323_810, c_s323_813, c_s323_816, c_s323_850, c_s323_853, c_s323_856, c_s323_859, c_s323_862, c_s323_865].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T323.N1
