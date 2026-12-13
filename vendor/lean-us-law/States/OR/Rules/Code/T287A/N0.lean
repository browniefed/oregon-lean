import UsLaw.Kernel.Norm
import States.OR.Code.T287A.S0

namespace States.OR.Rules.Code.T287A.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T287A.«s287A.001»
noncomputable abbrev x1 : Sec := States.OR.Code.T287A.«s287A.010»
noncomputable abbrev x2 : Sec := States.OR.Code.T287A.«s287A.050»
noncomputable abbrev x3 : Sec := States.OR.Code.T287A.«s287A.100»
noncomputable abbrev x4 : Sec := States.OR.Code.T287A.«s287A.105»
noncomputable abbrev x5 : Sec := States.OR.Code.T287A.«s287A.140»
noncomputable abbrev x6 : Sec := States.OR.Code.T287A.«s287A.145»
noncomputable abbrev x7 : Sec := States.OR.Code.T287A.«s287A.150»
noncomputable abbrev x8 : Sec := States.OR.Code.T287A.«s287A.180»
noncomputable abbrev x9 : Sec := States.OR.Code.T287A.«s287A.195»
noncomputable abbrev x10 : Sec := States.OR.Code.T287A.«s287A.300»
noncomputable abbrev x11 : Sec := States.OR.Code.T287A.«s287A.310»
noncomputable abbrev x12 : Sec := States.OR.Code.T287A.«s287A.315»
noncomputable abbrev x13 : Sec := States.OR.Code.T287A.«s287A.325»
noncomputable abbrev x14 : Sec := States.OR.Code.T287A.«s287A.335»
noncomputable abbrev x15 : Sec := States.OR.Code.T287A.«s287A.339»
noncomputable abbrev x16 : Sec := States.OR.Code.T287A.«s287A.340»
noncomputable abbrev x17 : Sec := States.OR.Code.T287A.«s287A.343»
noncomputable abbrev x18 : Sec := States.OR.Code.T287A.«s287A.345»
noncomputable abbrev x19 : Sec := States.OR.Code.T287A.«s287A.350»
noncomputable abbrev x20 : Sec := States.OR.Code.T287A.«s287A.360»
noncomputable abbrev x21 : Sec := States.OR.Code.T287A.«s287A.365»
noncomputable abbrev x22 : Sec := States.OR.Code.T287A.«s287A.370»
noncomputable abbrev x23 : Sec := States.OR.Code.T287A.«s287A.375»
noncomputable abbrev x24 : Sec := States.OR.Code.T287A.«s287A.380»
noncomputable abbrev x25 : Sec := States.OR.Code.T287A.«s287A.472»
noncomputable abbrev x26 : Sec := States.OR.Code.T287A.«s287A.474»
noncomputable abbrev x27 : Sec := States.OR.Code.T287A.«s287A.482»
noncomputable abbrev x28 : Sec := States.OR.Code.T287A.«s287A.484»
noncomputable abbrev x29 : Sec := States.OR.Code.T287A.«s287A.486»
noncomputable abbrev x30 : Sec := States.OR.Code.T287A.«s287A.488»
noncomputable abbrev x31 : Sec := States.OR.Code.T287A.«s287A.630»
noncomputable abbrev x32 : Sec := States.OR.Code.T287A.«s287A.632»
noncomputable abbrev x33 : Sec := States.OR.Code.T287A.«s287A.634»
noncomputable abbrev x34 : Sec := States.OR.Code.T287A.«s287A.640»

noncomputable def c_s287A_001 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "advance refunding bond", "bond paying outstanding bond year or more later", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [], true⟩,
    ⟨⟨x0, "2/a", some 2⟩, [⟨.definition, "agreement for exchange of interest rates", "contract for interest rate payments based on levels", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b", some 3⟩, [⟨.definition, "agreement for exchange of interest rates", "contract with provisions to hedge interest rate exposure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/a", some 5⟩, [⟨.definition, "bond", "contractual undertaking of public body to repay", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/b", some 6⟩, [⟨.definition, "bond", "not a credit enhancement device", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 7⟩, [⟨.definition, "capital construction", "meaning given term in ORS 310.140", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 8⟩, [⟨.definition, "capital costs", "meaning given term in ORS 310.140", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 9⟩, [⟨.definition, "capital improvements", "meaning given term in ORS 310.140", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7/a", some 11⟩, [⟨.definition, "credit enhancement device", "device enhancing creditworthiness liquidity or marketability of bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7/b", some 12⟩, [⟨.definition, "credit enhancement device", "not a bond", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8", some 13⟩, [⟨.definition, "current refunding bond", "bond paying outstanding bond under one year", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "9", some 14⟩, [⟨.definition, "forward current refunding", "agreement selling current refunding bonds delivered later", [], [], "one year or more", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "10", some 15⟩, [⟨.definition, "general obligation bond", "exempt bonded indebtedness secured by ad valorem taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "11", some 16⟩, [⟨.definition, "lawfully available funds", "public body revenues not dedicated to inconsistent use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "12", some 17⟩, [⟨.definition, "operative document", "document pledging revenue or property for bond", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "13", some 18⟩, [], true⟩,
    ⟨⟨x0, "13/a", some 19⟩, [⟨.definition, "pledge", "create lien on property under ORS 287A.140", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "13/b", some 20⟩, [⟨.definition, "pledge", "lien on property created under ORS 287A.140", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "13/c", some 21⟩, [⟨.definition, "pledge", "create lien on property under ORS 287A.310", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "13/d", some 22⟩, [⟨.definition, "pledge", "lien on property created under ORS 287A.310", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "14", some 23⟩, [], true⟩,
    ⟨⟨x0, "14/a", some 24⟩, [⟨.definition, "public body", "county of this state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "14/b", some 25⟩, [⟨.definition, "public body", "city of this state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "14/c", some 26⟩, [⟨.definition, "public body", "local service district under ORS 174.116 (2)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "14/d", some 27⟩, [⟨.definition, "public body", "special government body under ORS 174.117", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "14/e", some 28⟩, [⟨.definition, "public body", "Oregon Health and Science University", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "14/f", some 29⟩, [⟨.definition, "public body", "public university listed in ORS 352.002", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "14/g", some 30⟩, [⟨.definition, "public body", "political subdivision authorized to issue bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15", some 31⟩, [⟨.definition, "refunding bond", "advance current or forward current refunding bond", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "16", some 32⟩, [⟨.definition, "related bond", "bond with interest exchange or credit enhancement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "17", some 33⟩, [⟨.definition, "revenue", "fees tolls taxes rates charges and income", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "18", some 34⟩, [⟨.definition, "revenue bond", "bond not a general obligation bond", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "19", some 35⟩, [⟨.definition, "termination payment", "amount payable upon early interest agreement termination", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 5, some 6, some 7, some 8, some 9, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35]⟩

noncomputable def c_s287A_010 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.effect, "powers conveyed to public bodies", "are in addition to other powers", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s287A_050 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.power, "city", "issue general obligation bonds for capital construction", ["approved by city electors"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.power, "city", "issue general obligation bonds for capital costs", ["approved by city electors"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 3⟩, [⟨.prohibition, "city", "issue GO bonds exceeding 3 percent value", [], ["charter provides lesser limitation"], "", "3 percent RMV", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 4⟩, [], true⟩,
    ⟨⟨x2, "3/a", some 5⟩, [⟨.exemption, "local improvement assessment bonds", "exempt from subsection 2 limitation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b", some 6⟩, [], true⟩,
    ⟨⟨x2, "3/b/A", some 7⟩, [⟨.exemption, "water supply bonds", "exempt from subsection 2 limitation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b/B", some 8⟩, [⟨.exemption, "sewage collection or treatment bonds", "exempt from subsection 2 limitation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b/C", some 9⟩, [⟨.exemption, "hospital or infirmary bonds", "exempt from subsection 2 limitation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b/D", some 10⟩, [⟨.exemption, "gas power or lighting bonds", "exempt from subsection 2 limitation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b/E", some 11⟩, [⟨.exemption, "motor vehicle parking facility bonds", "exempt from subsection 2 limitation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s287A_100 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.power, "county", "issue general obligation bonds for capital construction", ["approved by county electors", "charter allows"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.power, "county", "issue general obligation bonds for capital costs", ["approved by county electors", "charter allows"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 3⟩, [⟨.prohibition, "county", "issue GO bonds exceeding 2 percent value", [], ["charter provides lesser limitation"], "", "2 percent RMV", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s287A_105 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.power, "county", "issue revenue bonds under 1 percent value", ["authorized by other law"], [], "", "1 percent RMV", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.power, "county", "issue revenue bonds within charter limitation", ["authorized by other law"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 3⟩, [⟨.exemption, "pension liability revenue bonds", "exempt from subsection 1 limitation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s287A_140 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "public body", "levy annual ad valorem tax for GO bonds", [], [], "", "amount sufficient for debt", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [], true⟩,
    ⟨⟨x5, "2/a", some 2⟩, [⟨.power, "public body", "use levy revenues only for bond payments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/b", some 3⟩, [⟨.prohibition, "public body", "divert levy taxes while bond debt unpaid", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/c", some 4⟩, [⟨.power, "public body", "transfer surplus levy moneys to designated fund", ["debt paid and no other expenses"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 5⟩, [⟨.effect, "levy revenues and earnings", "pledged as security for general obligation bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 6⟩, [⟨.effect, "pledge under section", "has effect of ORS 287A.310 pledge", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s287A_145 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [⟨.power, "court", "order public body replace misspent bond proceeds", ["court determines noncompliant expenditures"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [⟨.power, "court", "order public body use replaced moneys appropriately", ["court determines noncompliant expenditures"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 3⟩, [⟨.power, "court", "determine portion of future levies subject limits", ["body fails or unable to replace"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 4⟩, [⟨.prohibition, "any person", "file action for misspent proceeds under $5000", [], [], "", "less than $5,000", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s287A_150 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.power, "public body", "authorize revenue bonds by resolution or nonemergency ordinance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.prohibition, "public body", "sell nonemergency ordinance bonds before referral expires", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "public body", "sell nonemergency ordinance bonds without elector approval", ["electors refer nonemergency ordinance"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [], true⟩,
    ⟨⟨x7, "3/a", some 3⟩, [⟨.prohibition, "public body", "sell resolution revenue bonds within 60 days", [], [], "60 days after notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/b", some 4⟩, [⟨.duty, "public body", "provide in resolution that electors may petition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/b/A", some 5⟩, [⟨.duty, "public body", "place bond question on next election ballot", ["valid petitions from 5 percent electors"], [], "", "5 percent of electors", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/b/B", some 6⟩, [⟨.prohibition, "public body", "sell bonds without majority approval of electors", ["valid petitions from 5 percent electors"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 7⟩, [⟨.duty, "public body", "publish notice describing revenue bond purposes", [], [], "", "", "newspaper of general circulation", [], ""⟩], true⟩,
    ⟨⟨x7, "4/a", some 8⟩, [⟨.duty, "public body", "include adoption date and number in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/b", some 9⟩, [⟨.duty, "public body", "include expected revenue repayment source in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/c", some 10⟩, [⟨.duty, "public body", "include estimated bond principal amount in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/d", some 11⟩, [⟨.duty, "public body", "include elector referral procedures in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/e", some 12⟩, [⟨.duty, "public body", "include petition filing period in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/f", some 13⟩, [⟨.duty, "public body", "include resolution inspection availability in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 14⟩, [⟨.effect, "revenue bonds", "may be secured by property described", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6", some 15⟩, [⟨.power, "public body", "issue refunding bonds under ORS 287A.360 to 287A.380", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "refunding bonds", "exempt from subsections 1 to 5", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s287A_180 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [⟨.power, "public body", "issue short-term revenue bonds anticipating revenues", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.power, "public body", "issue short-term revenue bonds for interim financing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/c", some 3⟩, [⟨.power, "public body", "issue revenue bonds refunding section bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 4⟩, [], true⟩,
    ⟨⟨x8, "2/a", some 5⟩, [⟨.power, "public body", "pledge lawful revenues to secure section bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b", some 6⟩, [⟨.power, "public body", "obtain credit enhancement devices for section bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/c", some 7⟩, [⟨.power, "public body", "establish debt service reserves for section bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/d", some 8⟩, [⟨.power, "public body", "enter into protective covenants for bond owners", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 9⟩, [], true⟩,
    ⟨⟨x8, "3/a", some 10⟩, [⟨.duty, "public body", "mature revenue-anticipation or refunding bonds within 13 months", [], [], "within 13 months", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/b", some 11⟩, [⟨.prohibition, "public body", "issue revenue-anticipation bonds exceeding 80 percent revenues", [], [], "", "80 percent of revenues", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 12⟩, [⟨.duty, "public body", "mature grant-anticipation or interim bonds within 5 years", [], [], "within 5 years", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 13⟩, [⟨.exemption, "section bonds and credit devices", "exempt from debt limitations", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s287A_195 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], true⟩,
    ⟨⟨x9, "1/a", some 1⟩, [⟨.effect, "bond interest amount", "not counted in debt limit calculations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [⟨.effect, "discount bond", "only accreted value at issuance counted", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/c", some 3⟩, [⟨.effect, "bond issued to credit provider", "counted only to extent exceeding secured bond", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x9, "1/d/A", some 5⟩, [⟨.power, "public body", "deduct held money and investments from indebtedness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/d/B", some 6⟩, [⟨.power, "public body", "deduct defeased bond principal amount from indebtedness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 7⟩, [], true⟩,
    ⟨⟨x9, "2/a", some 8⟩, [⟨.definition, "bond is defeased", "irrevocable escrow sufficient to pay bond", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/b", some 9⟩, [⟨.definition, "bond is defeased", "compliance with authorizing documents' payment or defeasance provisions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s287A_300 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [⟨.power, "public body", "combine bonds and single disclosure document", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [⟨.power, "public body", "structure market and issue bonds in best interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/c", some 3⟩, [⟨.power, "public body", "sell bonds competitively negotiated or otherwise", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/d", some 4⟩, [⟨.power, "public body", "issue tax-exempt or non-tax-exempt bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/e", some 5⟩, [⟨.power, "public body", "establish maturities principal interest rates and terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/f", some 6⟩, [⟨.power, "public body", "determine form and content of disclosure documents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/g", some 7⟩, [⟨.power, "public body", "retain bond counsel and bond-related service providers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/h", some 8⟩, [⟨.power, "public body", "execute and deliver bond-related contracts and indentures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/i", some 9⟩, [⟨.power, "public body", "enter trust agreements and deposit moneys with trustees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/j", some 10⟩, [⟨.power, "public body", "enter covenants for bond owners or credit providers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/k", some 11⟩, [⟨.power, "public body", "enter tax exemption covenants for bond owners", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/L", some 12⟩, [⟨.power, "public body", "take action to comply with covenants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/m", some 13⟩, [⟨.power, "public body", "establish bond debt service reserves", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/n", some 14⟩, [⟨.power, "public body", "fund debt service reserves from proceeds or revenues", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/o", some 15⟩, [⟨.power, "public body", "specify individuals who may sign bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 16⟩, [⟨.power, "public body", "spend proceeds on bond issuance and administration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 17⟩, [⟨.duty, "public body", "give redemption notice as specified in documents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 18⟩, [⟨.power, "public body", "delegate subsection 1 authority to official or employee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5", some 19⟩, [⟨.duty, "bond signatories", "provide at least one signature manually", [], ["authenticated by manual signature"], "", "", "", [], ""⟩,
        ⟨.permission, "bond signatories", "provide all signatures in facsimile form", ["authenticated by manual signature"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s287A_310 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x11, "1/a/A", some 2⟩, [⟨.definition, "obligation", "a bond", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/a/B", some 3⟩, [⟨.definition, "obligation", "commitment connected with credit enhancement device", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/a/C", some 4⟩, [⟨.definition, "obligation", "agreement for exchange of interest rates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 5⟩, [], true⟩,
    ⟨⟨x11, "1/b/A", some 6⟩, [⟨.definition, "property", "real or personal property whenever acquired", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b/B", some 7⟩, [⟨.definition, "property", "revenues, contract rights, receivables or securities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 8⟩, [⟨.exemption, "pledge lien by public body", "Uniform Commercial Code does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 9⟩, [⟨.power, "public body", "pledge property as security for obligations", ["authorized to issue bonds"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 10⟩, [⟨.effect, "lien created by pledge", "valid and binding from pledge time", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "pledged property", "immediately subject to lien without delivery", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 11⟩, [⟨.effect, "pledge lien", "superior to all other claims", [], ["expressly provided otherwise"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6", some 12⟩, [], true⟩,
    ⟨⟨x11, "6/a", some 13⟩, [⟨.effect, "after-acquired pledged property", "subject to lien upon acquisition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6/b", some 14⟩, [⟨.effect, "lien on after-acquired property", "relates to time pledge originally made", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "7", some 15⟩, [⟨.power, "public body", "reserve right to pledge pledged property", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "subsequent pledge lien", "has priority specified in operative document", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "7/a", some 16⟩, [⟨.effect, "subsequent pledge lien", "has priority specified in operative document", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "7/b", some 17⟩, [⟨.effect, "subsequent pledge lien", "superior to other claims and liens", [], ["specified parity or subordinate pledge"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "8", some 18⟩, [⟨.power, "pledgee", "commence foreclosure action in court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "9", some 19⟩, [⟨.power, "pledgee", "foreclose lien by applying fund moneys", ["property is debt service fund"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s287A_315 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [⟨.power, "public body", "pledge full faith and credit", ["issuing general obligation bond"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [⟨.power, "public body", "pledge full faith and credit", ["obligation secured by available funds"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 3⟩, [], true⟩,
    ⟨⟨x12, "2/a", some 4⟩, [⟨.effect, "full faith and credit pledge", "promise to pay out of funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/b", some 5⟩, [⟨.effect, "full faith and credit pledge", "promise to levy sufficient tax", ["lawfully available funds insufficient"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 6⟩, [], true⟩,
    ⟨⟨x12, "3/a", some 7⟩, [⟨.right, "owner or trustee", "sue to compel appropriation of funds", ["public body fails to pay"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/b", some 8⟩, [⟨.right, "owner or trustee", "sue to compel tax levy", ["lawfully available funds insufficient"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 9⟩, [⟨.right, "owner or trustee", "initiate remedial sanction proceeding against officials", ["officials fail to comply"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5", some 10⟩, [⟨.effect, "full faith and credit pledge", "does not create lien on property", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s287A_325 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], true⟩,
    ⟨⟨x13, "1/a", some 1⟩, [⟨.purpose, "Legislative Assembly", "certain public body covenants be protected", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b", some 2⟩, [⟨.purpose, "Legislative Assembly", "covenants usually maintain debt service coverage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/c", some 3⟩, [⟨.purpose, "Legislative Assembly", "covenant rollback risks negatively affect bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 4⟩, [⟨.purpose, "Legislative Assembly", "covenants are material to bond security", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 5⟩, [⟨.effect, "elector-approved initiative or referendum", "no effect if impairing bond covenants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 6⟩, [], true⟩,
    ⟨⟨x13, "4/a", some 7⟩, [⟨.power, "public body", "enter rate covenants generating specific revenues", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4/b", some 8⟩, [⟨.power, "public body", "enter rate covenants maintaining credit ratings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4/c", some 9⟩, [⟨.power, "public body", "enter rate covenants covering expenses and debt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4/d", some 10⟩, [⟨.power, "public body", "enter rate covenants using established formula", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4/d/A", some 11⟩, [⟨.procedure, "formula", "determine rates by historical operating expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4/d/B", some 12⟩, [⟨.procedure, "formula", "determine rates by projected future expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4/d/C", some 13⟩, [⟨.procedure, "formula", "determine rates by depreciation funding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4/d/D", some 14⟩, [⟨.procedure, "formula", "determine rates by capital improvement costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4/d/E", some 15⟩, [⟨.procedure, "formula", "determine rates by contractual compliance costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4/d/F", some 16⟩, [⟨.procedure, "formula", "determine rates by regulatory compliance costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4/d/G", some 17⟩, [⟨.procedure, "formula", "determine rates by consultant reports", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4/d/H", some 18⟩, [⟨.procedure, "formula", "determine rates by debt service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4/d/I", some 19⟩, [⟨.procedure, "formula", "determine rates by reserves and working-capital", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 20⟩, [⟨.effect, "authorized rate covenant", "binding and enforceable contract against body", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s287A_335 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.definition, "counterparty", "entity entering interest rate exchange agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.power, "public body", "enter interest rate exchange agreement", ["public body finds agreement beneficial"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/a", some 2⟩, [⟨.power, "public body", "enter agreement managing exposure of existing bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/b", some 3⟩, [⟨.power, "public body", "enter agreement managing exposure of expected bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/c", some 4⟩, [⟨.power, "public body", "enter agreement managing exposure of substitute bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 7⟩, [], true⟩,
    ⟨⟨x14, "3/a", some 8⟩, [⟨.power, "public body", "treat adjusted rate for tax levies", ["agreement active and no default"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/b", some 9⟩, [⟨.power, "public body", "treat adjusted rate for other calculations", ["agreement active and no default"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 10⟩, [], true⟩,
    ⟨⟨x14, "4/a", some 11⟩, [⟨.effect, "agreement payments", "may be treated as interest payments", [], ["covenants applicable to bond"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4/b", some 12⟩, [⟨.effect, "agreement payments", "may be made from available moneys", [], ["covenants applicable to bond"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4/c", some 13⟩, [⟨.effect, "agreement payments", "rank in priority public body determines", [], ["covenants applicable to bond"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5", some 14⟩, [⟨.power, "public body", "obtain credit enhancement device for agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "6", some 15⟩, [], true⟩,
    ⟨⟨x14, "6/a", some 16⟩, [⟨.effect, "interest rate exchange agreement", "not debt for indebtedness limitation purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "6/b", some 17⟩, [⟨.effect, "interest rate exchange agreement", "subject only to limitations of section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "7", some 18⟩, [], true⟩,
    ⟨⟨x14, "7/a", some 19⟩, [⟨.power, "public body", "pay termination payment from revenue bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "7/b", some 20⟩, [⟨.prohibition, "public body", "pay termination payment from ad-valorem taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "8", some 21⟩, [⟨.power, "Oregon Municipal Debt Advisory Commission", "adopt rules establishing agreement requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "9", some 22⟩, [⟨.power, "public body", "create and fund reserves for agreements", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s287A_339 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.power, "public body", "lend bond proceeds for termination payment", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s287A_340 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.power, "public body", "obtain credit enhancement device and agreements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.power, "public body", "pay provider from lawful bond sources", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [⟨.power, "public body", "issue bond to provider for obligations", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s287A_343 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.power, "public body", "purchase, hold and remarket own bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.effect, "bond purchase under section", "does not extinguish bonds", [], ["written election to cancel"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s287A_345 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.exemption, "interest on public body bonds", "personal income tax under ORS 316", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s287A_350 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.exemption, "registered bond ownership records", "not public records under ORS 192.311", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s287A_360 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.power, "public body", "issue current refunding bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.power, "public body", "secure refunding bonds with available revenues", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [], true⟩,
    ⟨⟨x20, "3/a", some 3⟩, [⟨.power, "public body", "authorize refunding general obligation bonds", [], ["elector approval requirements"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/b", some 4⟩, [⟨.power, "public body", "authorize refunding revenue bonds", [], ["procedures in ORS 287A.150"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 5⟩, [], true⟩,
    ⟨⟨x20, "4/a", some 6⟩, [⟨.prohibition, "public body", "exceed elector maturity limits by six-months", [], [], "", "6 months", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4/b", some 7⟩, [⟨.prohibition, "public body", "exceed legal maturity limit by six-months", [], [], "", "6 months", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s287A_365 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.effect, "ORS 287A.360 to 287A.380", "preempt local advance and forward refundings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [], true⟩,
    ⟨⟨x21, "2/a", some 2⟩, [⟨.power, "public body", "issue advance or forward refunding bonds", [], [], "", "", "ORS 287A.360 to 287A.380", [], ""⟩], true⟩,
    ⟨⟨x21, "2/b", some 3⟩, [⟨.power, "public body", "issue advance or forward refunding bonds", [], [], "", "", "rules of State Treasurer", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 4⟩, [⟨.power, "public body", "secure refunding bonds with authorized revenues", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 5⟩, [], true⟩,
    ⟨⟨x21, "4/a", some 6⟩, [⟨.prohibition, "public body", "exceed elector maturity limits by six-months", [], [], "", "6 months", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4/b", some 7⟩, [⟨.prohibition, "public body", "exceed legal maturity limit by six-months", [], [], "", "6 months", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s287A_370 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.duty, "State Treasurer", "review advance or forward refunding plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.duty, "public body", "submit refunding plan to State Treasurer", [], [], "after adopting approving measure", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [⟨.duty, "State Treasurer", "advise public body whether plan approved", [], [], "within 30 business days", "", "", [], ""⟩,
        ⟨.effect, "refunding plan", "deemed approved", ["no notice within 30 business days"], [], "30 business days", "", "", [], ""⟩,
        ⟨.power, "public body", "issue refunding bonds under approved plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 3⟩, [⟨.power, "State Treasurer", "adopt rules regulating advance or forward refundings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5", some 4⟩, [⟨.power, "State Treasurer", "charge public bodies fees and expenses", [], [], "", "", "ORS 286A.014", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s287A_375 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], true⟩,
    ⟨⟨x23, "1/a", some 1⟩, [⟨.definition, "government obligations", "direct or guaranteed United States obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b", some 2⟩, [⟨.definition, "government obligations", "obligations issued by federal government instrumentality", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/c", some 3⟩, [⟨.definition, "government obligations", "debt obligations designated by administrative rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 4⟩, [], true⟩,
    ⟨⟨x23, "2/a", some 5⟩, [⟨.prohibition, "public body", "issue excess advance refunding bond amount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/b", some 6⟩, [⟨.prohibition, "public body", "issue excess advance refunding bond amount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 7⟩, [⟨.duty, "public body", "use excess proceeds to pay interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 8⟩, [⟨.power, "public body", "invest proceeds only in government obligations", [], [], "before applying bond proceeds", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5", some 9⟩, [⟨.duty, "public body", "make investments sufficient to pay bonds", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s287A_380 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.duty, "public body", "levy taxes for general obligation refundings", [], [], "", "", "ORS 287A.140", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.prohibition, "public body", "levy tax for defeased bonds", [], ["defeasing amounts are insufficient"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s287A_472 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.effect, "unpaid municipal warrants", "draw interest at legal rate", [], [], "", "", "", [], ""⟩,
        ⟨.power, "municipalities", "fix interest rate below legal rate", [], [], "", "", "", [], ""⟩,
        ⟨.power, "municipalities", "make warrant interest payable semiannually", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s287A_474 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.duty, "county fiscal officer", "prepare report of unpaid stale warrants", [], [], "issued over two years prior", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.right, "owner of warrant or check", "file claim with State Treasurer", ["warrant unpaid and listed"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s287A_482 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [], true⟩,
    ⟨⟨x27, "1", some 0⟩, [], true⟩,
    ⟨⟨x27, "1/a", some 1⟩, [⟨.definition, "county fiscal officer", "county accountant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/b", some 2⟩, [⟨.definition, "county fiscal officer", "county clerk in counties without accountant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 3⟩, [⟨.definition, "master warrant", "warrant drawn pursuant to ORS 287A.486", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s287A_484 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.power, "county fiscal officer", "issue master warrant to obtain money", ["county court or commissioners approves", "fund lacks sufficient moneys"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county fiscal officer", "obtain money only under ORS 287A.486", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s287A_486 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.duty, "county fiscal officer", "draw master warrant in claims amount", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "person accepting master warrant", "pay full warrant amount to treasurer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.appropriation, "county treasurer", "special fund to pay approved warrants", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s287A_488 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.prohibition, "county fiscal officer", "issue master warrant", [], ["taxes levied and being collected"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s287A_630 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.establishment, "Oregon Municipal Debt Advisory Commission", "created with seven members", [], [], "", "7 members", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/a", some 1⟩, [⟨.definition, "commission member", "State Treasurer or designee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x31, "1/b/A", some 3⟩, [⟨.power, "Governor", "appoint finance officer recommended by AOC", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/b/B", some 4⟩, [⟨.power, "Governor", "appoint finance officer recommended by LOC", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/b/C", some 5⟩, [⟨.power, "Governor", "appoint finance officer recommended by OSBA", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/c", some 6⟩, [⟨.power, "Governor", "appoint special districts representative", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/d", some 7⟩, [⟨.power, "Governor", "appoint two public members", [], [], "", "2 members", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 8⟩, [⟨.effect, "appointed member term", "four years at pleasure of Governor", [], [], "", "4 years", "", [], ""⟩,
        ⟨.right, "member", "eligible for reappointment for one term", [], [], "", "1 additional term", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 9⟩, [⟨.duty, "Governor", "appoint successor before term expires", [], [], "assume duties July 1 next", "", "", [], ""⟩,
        ⟨.duty, "Governor", "appoint vacancy replacement immediately for unexpired term", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "4", some 10⟩, [⟨.power, "Governor", "designate appointed member as chairperson", [], [], "one-year term", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "5", some 11⟩, [⟨.right, "appointed members", "compensation and expenses under ORS 292.495", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s287A_632 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [], true⟩,
    ⟨⟨x32, "1/a", some 1⟩, [⟨.duty, "commission", "meet at call of chairperson", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x32, "1/b/A", some 3⟩, [⟨.duty, "commission", "meet at request of majority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/b/B", some 4⟩, [⟨.duty, "commission", "meet at request of State Treasurer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/b/C", some 5⟩, [⟨.duty, "commission", "meet at request of Governor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 6⟩, [⟨.effect, "majority of all members", "constitutes quorum for business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3", some 7⟩, [⟨.duty, "office of State Treasurer", "provide administrative and clerical assistance", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s287A_634 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [], true⟩,
    ⟨⟨x33, "1/a", some 1⟩, [⟨.power, "commission", "assist state or public body with bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/b", some 2⟩, [⟨.power, "commission", "collect, maintain, provide public body data", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/c", some 3⟩, [⟨.power, "commission", "maintain bond data; serve as clearinghouse", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/d", some 4⟩, [⟨.power, "commission", "maintain contact with underwriters, agencies, investors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/e", some 5⟩, [⟨.power, "commission", "undertake or commission cost reduction studies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/f", some 6⟩, [⟨.power, "commission", "recommend changes to law and local practices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/g", some 7⟩, [⟨.power, "commission", "perform other required or authorized functions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/h", some 8⟩, [⟨.power, "commission", "adopt rules under ORS chapter 183", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 9⟩, [], true⟩,
    ⟨⟨x33, "2/a", some 10⟩, [⟨.duty, "commission", "publish periodic municipal bond newsletter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2/b", some 11⟩, [⟨.duty, "commission", "publish annual report evaluating operations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 12⟩, [⟨.power, "commission", "charge reasonable fees for subsection (1) services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4", some 13⟩, [⟨.duty, "commission", "transfer fee amounts to State Treasurer", [], [], "", "", "Miscellaneous Receipts Account", [], ""⟩,
        ⟨.appropriation, "moneys deposited in account", "continuously appropriated to State Treasurer", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s287A_640 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.power, "commission", "require prior notice of proposed bond issuance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [⟨.duty, "public body", "verify outstanding bond information upon request", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s287A_001, c_s287A_010, c_s287A_050, c_s287A_100, c_s287A_105, c_s287A_140, c_s287A_145, c_s287A_150, c_s287A_180, c_s287A_195, c_s287A_300, c_s287A_310, c_s287A_315, c_s287A_325, c_s287A_335, c_s287A_339, c_s287A_340, c_s287A_343, c_s287A_345, c_s287A_350, c_s287A_360, c_s287A_365, c_s287A_370, c_s287A_375, c_s287A_380, c_s287A_472, c_s287A_474, c_s287A_482, c_s287A_484, c_s287A_486, c_s287A_488, c_s287A_630, c_s287A_632, c_s287A_634, c_s287A_640]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s287A_001, c_s287A_010, c_s287A_050, c_s287A_100, c_s287A_105, c_s287A_140, c_s287A_145, c_s287A_150, c_s287A_180, c_s287A_195, c_s287A_300, c_s287A_310, c_s287A_315, c_s287A_325, c_s287A_335, c_s287A_339, c_s287A_340, c_s287A_343, c_s287A_345, c_s287A_350, c_s287A_360, c_s287A_365, c_s287A_370, c_s287A_375, c_s287A_380, c_s287A_472, c_s287A_474, c_s287A_482, c_s287A_484, c_s287A_486, c_s287A_488, c_s287A_630, c_s287A_632, c_s287A_634, c_s287A_640].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T287A.N0
