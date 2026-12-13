import UsLaw.Kernel.Norm
import States.OR.Code.T473.S0

namespace States.OR.Rules.Code.T473.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T473.«s473.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T473.«s473.015»
noncomputable abbrev x2 : Sec := States.OR.Code.T473.«s473.020»
noncomputable abbrev x3 : Sec := States.OR.Code.T473.«s473.030»
noncomputable abbrev x4 : Sec := States.OR.Code.T473.«s473.035»
noncomputable abbrev x5 : Sec := States.OR.Code.T473.«s473.045»
noncomputable abbrev x6 : Sec := States.OR.Code.T473.«s473.046»
noncomputable abbrev x7 : Sec := States.OR.Code.T473.«s473.047»
noncomputable abbrev x8 : Sec := States.OR.Code.T473.«s473.050»
noncomputable abbrev x9 : Sec := States.OR.Code.T473.«s473.060»
noncomputable abbrev x10 : Sec := States.OR.Code.T473.«s473.065»
noncomputable abbrev x11 : Sec := States.OR.Code.T473.«s473.070»
noncomputable abbrev x12 : Sec := States.OR.Code.T473.«s473.080»
noncomputable abbrev x13 : Sec := States.OR.Code.T473.«s473.090»
noncomputable abbrev x14 : Sec := States.OR.Code.T473.«s473.100»
noncomputable abbrev x15 : Sec := States.OR.Code.T473.«s473.110»
noncomputable abbrev x16 : Sec := States.OR.Code.T473.«s473.120»
noncomputable abbrev x17 : Sec := States.OR.Code.T473.«s473.130»
noncomputable abbrev x18 : Sec := States.OR.Code.T473.«s473.140»
noncomputable abbrev x19 : Sec := States.OR.Code.T473.«s473.150»
noncomputable abbrev x20 : Sec := States.OR.Code.T473.«s473.160»
noncomputable abbrev x21 : Sec := States.OR.Code.T473.«s473.170»
noncomputable abbrev x22 : Sec := States.OR.Code.T473.«s473.180»
noncomputable abbrev x23 : Sec := States.OR.Code.T473.«s473.190»
noncomputable abbrev x24 : Sec := States.OR.Code.T473.«s473.990»
noncomputable abbrev x25 : Sec := States.OR.Code.T473.«s473.992»

noncomputable def c_s473_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.definition, "ORS chapter 473 definitions", "definitions provided by ORS 471.001", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s473_015 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.definition, "cider", "fermented apple or pear beverage 0.5-8.5% ABV", [], [], "", "0.5 to 8.5% ABV", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s473_020 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.duty, "OLCC", "administer ORS chapter 473", [], [], "", "", "", [], ""⟩,
        ⟨.power, "OLCC", "prescribe forms and make rules and regulations", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s473_030 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.effect, "malt beverage manufacturer or importing distributor", "taxed $2.60 per 31-gallon barrel", [], [], "", "$2.60 per 31 gallons", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.effect, "direct to retailer permit holder", "taxed $2.60 per 31-gallon barrel", [], [], "", "$2.60 per 31 gallons", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/c", some 3⟩, [⟨.effect, "direct shipper permit holder", "taxed $2.60 per 31-gallon barrel", [], [], "", "$2.60 per 31 gallons", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 4⟩, [], true⟩,
    ⟨⟨x3, "2/a", some 5⟩, [⟨.effect, "wine manufacturer or importing distributor", "taxed 65 cents per gallon", [], [], "", "65 cents per gallon", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 6⟩, [⟨.effect, "direct to retailer permit holder", "taxed 65 cents per gallon wine", [], [], "", "65 cents per gallon", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/c", some 7⟩, [⟨.effect, "direct shipper permit holder", "taxed 65 cents per gallon wine", [], [], "", "65 cents per gallon", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 8⟩, [], true⟩,
    ⟨⟨x3, "3/a", some 9⟩, [⟨.effect, "manufacturer or importing distributor", "taxed 10 cents per gallon high-alcohol", ["wine over 16% ABV"], [], "", "10 cents per gallon", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/b", some 10⟩, [⟨.effect, "direct to retailer permit holder", "taxed 10 cents per gallon high-alcohol", ["wine over 16% ABV"], [], "", "10 cents per gallon", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/c", some 11⟩, [⟨.effect, "direct shipper permit holder", "taxed 10 cents per gallon high-alcohol", ["wine over 16% ABV"], [], "", "10 cents per gallon", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/a", some 13⟩, [], true⟩,
    ⟨⟨x3, "4/a/A", some 14⟩, [⟨.effect, "wine manufacturer or importing distributor", "taxed two cents per gallon", [], [], "", "2 cents per gallon", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/a/B", some 15⟩, [⟨.effect, "direct to retailer permit holder", "taxed two cents per gallon wine", [], [], "", "2 cents per gallon", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/a/C", some 16⟩, [⟨.effect, "direct shipper permit holder", "taxed two cents per gallon wine", [], [], "", "2 cents per gallon", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/b", some 17⟩, [⟨.appropriation, "OLCC", "pay collected 4/a moneys to Wine Board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 18⟩, [⟨.effect, "malt beverage tax rates", "apply proportionately to smaller containers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "6/a", some 20⟩, [], true⟩,
    ⟨⟨x3, "6/a/A", some 21⟩, [⟨.effect, "manufacturer wine or malt beverage volume", "measures taxes imposed by section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "6/a/B", some 22⟩, [⟨.effect, "direct to retailer transported volume", "measures taxes imposed by section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "6/a/C", some 23⟩, [⟨.effect, "direct shipper delivered volume", "measures taxes imposed by section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "6/b", some 24⟩, [⟨.exemption, "producer", "no tax until sufficiently aged for retail", ["unsold at production plant"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 13, some 14, some 15, some 16, some 17, some 18, some 20, some 21, some 22, some 23, some 24]⟩

noncomputable def c_s473_035 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.effect, "cider manufacturer or importing distributor", "taxed $2.60 per 31-gallon barrel", [], [], "", "$2.60 per 31 gallons", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.effect, "direct to retailer permit holder", "taxed $2.60 per 31-gallon barrel", [], [], "", "$2.60 per 31 gallons", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/c", some 3⟩, [⟨.effect, "direct shipper permit holder", "taxed $2.60 per 31-gallon barrel", [], [], "", "$2.60 per 31 gallons", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 4⟩, [⟨.effect, "cider taxation", "rate not less than malt beverage tax", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 5⟩, [⟨.effect, "cider tax rate", "applies proportionately to smaller containers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4/a", some 7⟩, [], true⟩,
    ⟨⟨x4, "4/a/A", some 8⟩, [⟨.effect, "manufacturer cider volume", "measures tax imposed by section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4/a/B", some 9⟩, [⟨.effect, "direct to retailer transported cider volume", "measures tax imposed by section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4/a/C", some 10⟩, [⟨.effect, "direct shipper delivered cider volume", "measures tax imposed by section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4/b", some 11⟩, [⟨.exemption, "producer", "no tax until sufficiently aged for retail", ["unsold at production plant"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s473_045 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.effect, "sale or winery use", "agricultural products for wine taxed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.effect, "vinifera varieties of grapes", "taxed $25 per ton", [], [], "", "$25 per ton", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.effect, "imported vinifera or hybrid grape products", "taxed $25 per ton equivalent grapes", [], [], "", "$25 per ton; 150 gal/ton", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.effect, "other wine-making products", "taxed $.021 per gallon of wine", [], [], "", "$.021 per gallon", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/a", some 5⟩, [⟨.effect, "seller and purchasing winery", "each levied $12.50 per ton tax", [], ["ORS 473.046"], "", "$12.50 per ton", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/b", some 6⟩, [⟨.duty, "licensed purchasing winery", "pay $25 tax and deduct $12.50", [], [], "", "$25 per ton; $12.50 deduction", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/c", some 7⟩, [⟨.duty, "seller to unlicensed winery", "report sale and pay $12.50 tax", [], [], "", "$12.50 per ton", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6", some 8⟩, [⟨.duty, "OLCC", "collect winery deductions for Wine Board", [], [], "", "", "", [], ""⟩,
        ⟨.power, "OLCC", "retain sufficient collection costs", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "OLCC", "transfer remainder to Wine Board", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "violator", "penalty under ORS 473.992", ["failure to pay tax"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "7", some 9⟩, [⟨.exemption, "out-of-state bulk buyer", "exempt from tax upon resale", ["winery deducted and paid tax"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8", some 10⟩, [⟨.effect, "taxes under section", "levied at winery purchase or importation", [], ["subsection (4) tax"], "", "", "", [], ""⟩,
        ⟨.effect, "subsection (4) tax", "levied when wine is made", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "9", some 11⟩, [⟨.duty, "taxpayer", "pay taxes to commission in two installments", [], [], "Dec 31 and June 30", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "10", some 12⟩, [⟨.power, "OLCC", "adopt rules for carrying out section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s473_046 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.exemption, "winery purchasing grape products", "exempt from ORS 473.045 (5) tax", ["qualifies under 1 and 2"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1", some 0⟩, [⟨.effect, "grapes", "used for wine produced in partial AVA", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.effect, "wine", "does not use Oregon or wholly-Oregon AVA", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s473_047 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.definition, "qualified marketing activity", "wine promotion approved by Wine Board", [], ["brand or specific winery promotion"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x7, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x7, "2", some 4⟩, [⟨.right, "wine manufacturer, distributor or permit holder", "tax credit for qualified marketing expenditures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 5⟩, [⟨.effect, "credit amount", "28 percent of sum under (3)(a)-(b)", [], [], "", "28 percent", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/a", some 6⟩, [⟨.effect, "sum component A", "100 percent of marketing cost up-to-cap", [], [], "", "100% cost; 40,000 gallons", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/b", some 7⟩, [⟨.effect, "sum component B", "25 percent of tax on excess sales", [], [], "", "25% tax; over 40,000 gallons", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 8⟩, [⟨.effect, "credit amount", "capped at next calendar year liability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 9⟩, [⟨.duty, "credit claimant", "submit Wine Board certificate with return", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "credit claimant", "claim credit on OLCC form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6", some 10⟩, [⟨.procedure, "credit claimant", "claim credit monthly until exhausted or year-end", [], [], "calendar year following activity", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "7", some 11⟩, [⟨.power, "Oregon Wine Board", "adopt rules defining qualified marketing activity", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s473_050 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.procedure, "taxpayer", "compute privilege tax under ORS 473.030/473.035", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1", some 0⟩, [⟨.prohibition, "state", "tax beverage more than once", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.exemption, "state sales or exports", "exempt from privilege tax", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.exemption, "brewery giveaways and military sales", "exempt from malt beverage tax", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 3⟩, [⟨.exemption, "unfit or unsalable beverages", "exempt from privilege tax", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 4⟩, [⟨.exemption, "small US wine manufacturer", "first 40,000 gallons exempt from tax", [], [], "", "40,000 gallons; under 100,000", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s473_060 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "taxpayer", "pay privilege taxes to commission", [], [], "before statement deadline or 20th", "", "", [], ""⟩,
        ⟨.penalty, "delinquent taxpayer", "ten percent penalty plus monthly interest", [], [], "", "10 percent; 1 percent monthly", "", [], ""⟩,
        ⟨.power, "OLCC", "refund erroneous tax payments", [], [], "", "", "", [], ""⟩,
        ⟨.power, "OLCC", "waive or refund tax on exempt beverages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.power, "OLCC", "waive interest or penalty for good faith", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.prohibition, "OLCC", "assess interest or penalty after 36 months", [], ["fraud"], "after 36 months", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 3⟩, [⟨.right, "taxpayer", "appeal tax as contested case", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s473_065 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.permission, "low-liability manufacturer or permit holder", "deposit prior liability cash in lieu bond", ["prior liability under $1,000"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.right, "depositing manufacturer or permit holder", "request refund or apply excess deposit", ["actual liability less than deposit"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.duty, "depositing manufacturer or permit holder", "pay additional amount owed", ["actual liability exceeds deposit"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 3⟩, [⟨.duty, "OLCC", "waive required bond for eligible licensees", [], ["presents unusual nonpayment risk", "not 4/a or 4/b"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4/a", some 4⟩, [⟨.effect, "licensee or permit holder", "eligible if no prior and no current liability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4/b", some 5⟩, [⟨.effect, "new licensee or permit holder", "eligible if no expected current liability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4/b/A", some 6⟩, [⟨.definition, "business", "a winery", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4/b/B", some 7⟩, [⟨.definition, "business", "business licensed under ORS 471.227", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4/b/C", some 8⟩, [⟨.definition, "business", "a warehouse", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4/b/D", some 9⟩, [⟨.definition, "business", "business permitted under ORS 471.274", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4/b/E", some 10⟩, [⟨.definition, "business", "business permitted under ORS 471.282", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s473_070 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [⟨.duty, "manufacturer", "file monthly statement of quantities", [], [], "on or before 20th each month", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [⟨.duty, "direct to retailer permit holder", "file monthly statement of transported quantities", [], [], "on or before 20th each month", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/c", some 3⟩, [⟨.duty, "direct shipper permit holder", "file quarterly statement of delivered quantities", [], [], "on or before 20th each month", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 4⟩, [⟨.permission, "qualifying manufacturer or permit holder", "file single annual statement of wine", [], [], "on or before January 20", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 5⟩, [], true⟩,
    ⟨⟨x11, "3/a", some 6⟩, [⟨.power, "Oregon Liquor and Cannabis Commission", "establish electronic procedures for statement filing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/b", some 7⟩, [⟨.power, "Oregon Liquor and Cannabis Commission", "establish electronic procedures for tax payment", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s473_080 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.duty, "Oregon Liquor and Cannabis Commission", "estimate quantities and assess privilege tax", ["statement omitted or false"], [], "", "", "", [], ""⟩,
        ⟨.effect, "manufacturer or permit holder", "estopped from complaining of estimated amount", ["statement omitted or false"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s473_090 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.effect, "privilege tax", "constitutes lien and execution against property", [], [], "", "", "property of manufacturer or permit holder", [], ""⟩,
        ⟨.effect, "tax lien", "paramount to all private encumbrances", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s473_100 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "Oregon Liquor and Cannabis Commission", "seize and sell property at auction", ["privilege tax delinquent"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.procedure, "Oregon Liquor and Cannabis Commission", "mail and publish notice of intended sale", [], [], "at least 10 days before sale", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s473_110 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.procedure, "Oregon Liquor and Cannabis Commission", "sell property and deliver conveyance deed", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "unsold seized property", "may be left at owner's risk", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Liquor and Cannabis Commission", "return excess sale proceeds to owner", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Liquor and Cannabis Commission", "withhold excess proceeds pending court determination", ["prior notice of lien filed"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Liquor and Cannabis Commission", "deposit excess proceeds with State Treasurer", ["owner receipt not available"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s473_120 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "Oregon Liquor and Cannabis Commission", "immediately transmit notice of delinquency to AG", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Attorney General", "proceed at once to collect sums due", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.effect, "state remedies in ORS 473.090-473.120", "are cumulative and non-exclusive", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s473_130 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.effect, "certified commission assessment", "is prima facie evidence of tax delinquency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1", some 0⟩, [], true⟩,
    ⟨⟨x17, "2", some 1⟩, [], true⟩,
    ⟨⟨x17, "3", some 2⟩, [], true⟩,
    ⟨⟨x17, "4", some 3⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s473_140 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.duty, "manufacturer or permit holder", "keep complete and accurate sales records", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Liquor and Cannabis Commission", "prescribe statement delivery by distributors", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "distributor and purchaser", "preserve records and statements three years", [], [], "", "3 years", "", [], ""⟩,
        ⟨.duty, "distributor and purchaser", "offer records for inspection upon demand", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s473_150 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.power, "Oregon Liquor and Cannabis Commission", "examine records and appoint enforcement staff", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.duty, "permit holder and manufacturer", "maintain records three years and provide copies", [], [], "", "3 years", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s473_160 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.duty, "person transporting wine cider malt beverages", "keep true and accurate transport record", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "person transporting wine cider malt beverages", "open transport records to inspection", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Liquor and Cannabis Commission", "require sworn returns of transport records", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s473_170 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], true⟩,
    ⟨⟨x21, "1/a", some 1⟩, [⟨.prohibition, "manufacturer or permit holder", "fail to pay privilege tax when due", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/b", some 2⟩, [⟨.prohibition, "manufacturer or permit holder", "falsify statement required by ORS 473.070", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 3⟩, [], true⟩,
    ⟨⟨x21, "2/a", some 4⟩, [⟨.prohibition, "person", "refuse to permit commission inspection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/b", some 5⟩, [⟨.prohibition, "person", "fail to keep prescribed books of account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/c", some 6⟩, [⟨.prohibition, "person", "fail to preserve books for three years", [], [], "", "3 years", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/d", some 7⟩, [⟨.prohibition, "person", "alter cancel or obliterate book entries", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s473_180 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.exemption, "interstate and foreign commerce", "provisions of chapter do not apply", [], ["permitted under US Constitution and laws"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s473_190 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.prohibition, "county or city", "impose fee or tax on alcoholic liquors", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s473_990 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.penalty, "violator of ORS 473.170 (1)", "Class B misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.penalty, "violator of ORS 473.170 (2)", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s473_992 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.penalty, "person failing to pay tax", "Class C misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s473_005, c_s473_015, c_s473_020, c_s473_030, c_s473_035, c_s473_045, c_s473_046, c_s473_047, c_s473_050, c_s473_060, c_s473_065, c_s473_070, c_s473_080, c_s473_090, c_s473_100, c_s473_110, c_s473_120, c_s473_130, c_s473_140, c_s473_150, c_s473_160, c_s473_170, c_s473_180, c_s473_190, c_s473_990, c_s473_992]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s473_005, c_s473_015, c_s473_020, c_s473_030, c_s473_035, c_s473_045, c_s473_046, c_s473_047, c_s473_050, c_s473_060, c_s473_065, c_s473_070, c_s473_080, c_s473_090, c_s473_100, c_s473_110, c_s473_120, c_s473_130, c_s473_140, c_s473_150, c_s473_160, c_s473_170, c_s473_180, c_s473_190, c_s473_990, c_s473_992].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T473.N0
