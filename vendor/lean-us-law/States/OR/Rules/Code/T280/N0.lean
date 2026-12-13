import UsLaw.Kernel.Norm
import States.OR.Code.T280.S0

namespace States.OR.Rules.Code.T280.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T280.«s280.040»
noncomputable abbrev x1 : Sec := States.OR.Code.T280.«s280.050»
noncomputable abbrev x2 : Sec := States.OR.Code.T280.«s280.055»
noncomputable abbrev x3 : Sec := States.OR.Code.T280.«s280.057»
noncomputable abbrev x4 : Sec := States.OR.Code.T280.«s280.060»
noncomputable abbrev x5 : Sec := States.OR.Code.T280.«s280.064»
noncomputable abbrev x6 : Sec := States.OR.Code.T280.«s280.070»
noncomputable abbrev x7 : Sec := States.OR.Code.T280.«s280.075»
noncomputable abbrev x8 : Sec := States.OR.Code.T280.«s280.080»
noncomputable abbrev x9 : Sec := States.OR.Code.T280.«s280.090»
noncomputable abbrev x10 : Sec := States.OR.Code.T280.«s280.145»
noncomputable abbrev x11 : Sec := States.OR.Code.T280.«s280.150»
noncomputable abbrev x12 : Sec := States.OR.Code.T280.«s280.410»
noncomputable abbrev x13 : Sec := States.OR.Code.T280.«s280.415»
noncomputable abbrev x14 : Sec := States.OR.Code.T280.«s280.420»
noncomputable abbrev x15 : Sec := States.OR.Code.T280.«s280.422»
noncomputable abbrev x16 : Sec := States.OR.Code.T280.«s280.424»
noncomputable abbrev x17 : Sec := States.OR.Code.T280.«s280.425»
noncomputable abbrev x18 : Sec := States.OR.Code.T280.«s280.430»
noncomputable abbrev x19 : Sec := States.OR.Code.T280.«s280.431»
noncomputable abbrev x20 : Sec := States.OR.Code.T280.«s280.432»
noncomputable abbrev x21 : Sec := States.OR.Code.T280.«s280.435»
noncomputable abbrev x22 : Sec := States.OR.Code.T280.«s280.440»
noncomputable abbrev x23 : Sec := States.OR.Code.T280.«s280.445»
noncomputable abbrev x24 : Sec := States.OR.Code.T280.«s280.450»
noncomputable abbrev x25 : Sec := States.OR.Code.T280.«s280.455»
noncomputable abbrev x26 : Sec := States.OR.Code.T280.«s280.460»
noncomputable abbrev x27 : Sec := States.OR.Code.T280.«s280.465»
noncomputable abbrev x28 : Sec := States.OR.Code.T280.«s280.470»
noncomputable abbrev x29 : Sec := States.OR.Code.T280.«s280.475»
noncomputable abbrev x30 : Sec := States.OR.Code.T280.«s280.480»
noncomputable abbrev x31 : Sec := States.OR.Code.T280.«s280.482»
noncomputable abbrev x32 : Sec := States.OR.Code.T280.«s280.485»
noncomputable abbrev x33 : Sec := States.OR.Code.T280.«s280.500»
noncomputable abbrev x34 : Sec := States.OR.Code.T280.«s280.505»
noncomputable abbrev x35 : Sec := States.OR.Code.T280.«s280.508»
noncomputable abbrev x36 : Sec := States.OR.Code.T280.«s280.518»

noncomputable def c_s280_040 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.definition, "Local option tax", "tax under Article XI section 11 (4) or (7)(c)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.definition, "Subdivision", "entities empowered to levy ad valorem property taxes", [], ["education service district"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 3⟩, [], true⟩,
    ⟨⟨x0, "2/a", some 4⟩, [⟨.duty, "treasurer or financial officer", "keep non-general-operations tax revenues in separate fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b", some 5⟩, [⟨.duty, "subdivision", "expend revenues only for purpose imposed", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s280_050 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.appropriation, "subdivision", "obtain funds to finance authorized services, projects, property, equipment", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s280_055 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.appropriation, "county", "obtain funds to advance to county service district", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s280_057 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.prohibition, "community college or service district", "levy local option tax exceeding ad valorem reduction", [], [], "", "", "ORS 310.200 to 310.242", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s280_060 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.power, "subdivision", "levy local option taxes outside constitutional limit", ["approved by majority of electors"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.duty, "subdivision", "levy uniform annual amount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.duty, "subdivision", "compute annual levy at declared rate per thousand", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 3⟩, [⟨.power, "subdivision", "certify lesser amount or rate of tax", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "subdivision", "certify lesser amount or rate in written notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/a", some 5⟩, [⟨.duty, "electors", "authorize period not exceeding five or ten years", [], [], "", "5 years or 10 years", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/a/A", some 6⟩, [⟨.duty, "electors", "limit capital project tax to expected useful life", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/a/B", some 7⟩, [⟨.duty, "electors", "limit capital project tax to ten years", [], [], "", "10 years", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/b", some 8⟩, [⟨.effect, "local option tax for capital projects", "meets useful life requirement if weighted averages comply", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Revenue", "adopt rules for calculating estimated dollar weighted average", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4/a", some 10⟩, [⟨.duty, "subdivision", "submit capital project taxes over five years separately", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4/b", some 11⟩, [⟨.definition, "capital project", "acquisition or construction of land, buildings, improvements, equipment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 12⟩, [⟨.effect, "voter approval of tax stating bonds payable", "constitutes voter approval of bonds", [], [], "", "", "", [], ""⟩,
        ⟨.power, "taxing body", "issue bonds within estimated local option tax revenues", ["approved under Article XI section 11(8)"], [], "", "", "", [], ""⟩,
        ⟨.power, "taxing district", "pledge local option tax revenues and full faith", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 7, some 8, some 10, some 11, some 12]⟩

noncomputable def c_s280_064 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.power, "subdivision", "use local option tax revenues beyond levy period", ["used for elector-authorized purpose"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s280_070 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "county court or commissioners", "call county tax election on ORS 203.085 date", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "governing body of city", "call city tax election on ORS 221.230 date", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.duty, "governing body of subdivision", "call tax election on ORS 255.345 date", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/a", some 4⟩, [⟨.duty, "elections authority", "include tax increase statement in ballot title", [], ["paragraph (b)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/b", some 5⟩, [⟨.duty, "elections authority", "include renewal statement in renewal ballot title", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/c", some 6⟩, [⟨.procedure, "elections authority", "place statement after question; exclude from word count", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 7⟩, [], true⟩,
    ⟨⟨x6, "5/a", some 8⟩, [⟨.duty, "elections authority", "state period length in years in question", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5/b", some 9⟩, [⟨.duty, "elections authority", "state first fiscal year of imposition in question", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6", some 10⟩, [], true⟩,
    ⟨⟨x6, "6/a", some 11⟩, [⟨.duty, "elections authority", "state tax rate per $1,000 in question", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6/b", some 12⟩, [⟨.duty, "elections authority", "state first fiscal year of rate limitation in question", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "7", some 13⟩, [⟨.duty, "elections authority", "comply with ORS 250.036", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s280_075 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "subdivision", "state total dollar amount to be raised in ballot", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "subdivision", "include estimate statement if estimated tax impact included", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.exemption, "local option tax under ORS 280.060 (1)(b)", "exemption from subsection (1)", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "subdivision", "state annual dollar estimate for rate-based levy", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "excess collections above estimate", "considered budget resource in next fiscal year", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "bond authorization election", "exempt from section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.procedure, "elections authority", "add required statements to 175-word statement; exclude words", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s280_080 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], true⟩,
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "order, resolution or ordinance", "set forth purpose of tax levy expenditure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "order, resolution or ordinance", "set forth estimated total outlay for purpose", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.duty, "order, resolution or ordinance", "set forth period of time authorized by electors", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s280_090 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.procedure, "subdivision", "vote separately on multiple local option tax measures", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "subdivision", "submit more than four local option tax measures annually", [], [], "", "maximum 4 measures", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s280_145 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.permission, "subdivision", "levy serial levy under 1995 Edition law", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s280_150 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.permission, "incorporated cities, school districts and counties", "jointly acquire, construct, operate facilities and issue bonds", [], [], "", "", "", [], ""⟩,
        ⟨.power, "incorporated cities, school districts and counties", "appropriate money and issue bonds for joint facilities", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s280_410 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [⟨.definition, "economic development project", "properties used in revenue producing enterprise", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [⟨.definition, "economic development project", "multiple unit residential housing development", [], [], "", "", "qualifying land or tenants", [], ""⟩], true⟩,
    ⟨⟨x12, "1/c", some 3⟩, [⟨.exemption, "electrical energy facilities", "excluded from economic development project", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 4⟩, [⟨.definition, "eligible project", "project meeting city standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 5⟩, [⟨.definition, "city", "city with population of at least 70,000", [], [], "", "70,000 or more", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 6⟩, [], true⟩,
    ⟨⟨x12, "4/a", some 7⟩, [⟨.definition, "cost", "cost of construction and reconstruction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/b", some 8⟩, [⟨.definition, "cost", "cost of acquiring property and site improvements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/c", some 9⟩, [⟨.definition, "cost", "cost of demolishing, removing, or relocating structures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/d", some 10⟩, [⟨.definition, "cost", "cost of eligible machinery, equipment, financing charges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/e", some 11⟩, [⟨.definition, "cost", "cost of engineering and architectural surveys, plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/f", some 12⟩, [⟨.definition, "cost", "financing charges and interest before, during, after", [], [], "up to one year post-construction", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/g", some 13⟩, [⟨.definition, "cost", "consultant, legal, administrative, and relocation expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5", some 14⟩, [⟨.definition, "low income", "income not exceeding 80 percent of median", [], [], "", "<=80% of median", "", [], ""⟩], true⟩],
    [none, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s280_415 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [], true⟩,
    ⟨⟨x13, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "grant cities certain economic development powers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.purpose, "Legislative Assembly", "authorize revenue bonds for housing purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.purpose, "Legislative Assembly", "provide low-cost mortgage financing to prevent decay", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s280_420 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [], true⟩,
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "governing body of city", "adopt eligibility standards by ordinance", [], [], "before exercising powers", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/a", some 1⟩, [⟨.permission, "governing body of city", "consider density and area impact", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/b", some 2⟩, [⟨.permission, "governing body of city", "consider ability to support resulting services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/c", some 3⟩, [⟨.permission, "governing body of city", "consider effect on balanced economic development", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/d", some 4⟩, [⟨.permission, "governing body of city", "consider employment opportunities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/e", some 5⟩, [⟨.permission, "governing body of city", "consider suitability of areas for project types", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 6⟩, [⟨.duty, "governing body of city", "adopt application acceptance and processing procedures", [], [], "before exercising powers", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s280_422 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.exemption, "low income SRO housing projects", "exempt from eligible project standards", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s280_424 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.duty, "city", "conform bond-financed SRO housing to federal law", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s280_425 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [], true⟩,
    ⟨⟨x17, "1", some 0⟩, [⟨.power, "city", "acquire, construct, hold, improve eligible projects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.power, "city", "sell and convey eligible project properties", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "city", "impair bondholder rights when conveying properties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 2⟩, [⟨.power, "city", "make or participate in project loans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 3⟩, [⟨.power, "city", "purchase, sell, modify, or foreclose mortgages", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s280_430 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [], true⟩,
    ⟨⟨x18, "1", some 0⟩, [⟨.power, "city", "make loans or lease eligible projects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [⟨.duty, "borrower or lessee", "operate, repair, and maintain project", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [⟨.duty, "borrower or lessee", "charge rents sufficient to pay bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/c", some 3⟩, [⟨.procedure, "city and borrower", "terminate loan or lease upon bond payment", [], [], "not earlier than full payment", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/d", some 4⟩, [⟨.duty, "lessee", "pay rent without cancellation or abatement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/e", some 5⟩, [⟨.duty, "lessee", "provide adequate insurance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/f", some 6⟩, [⟨.duty, "lessee", "pay all taxes and special assessments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 7⟩, [⟨.power, "city", "enter into installment and land sale contracts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 8⟩, [⟨.power, "city", "pledge and assign project revenues to bondholders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 9⟩, [⟨.power, "city", "mortgage or encumber eligible projects", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "city", "obligate itself beyond the project", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5", some 10⟩, [⟨.power, "city", "purchase, service, and sell residential mortgages", [], [], "", "income <= 150% median", "", [], ""⟩,
        ⟨.duty, "city", "equitably allocate origination and servicing to lenders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "6", some 11⟩, [⟨.power, "city", "execute contracts and instruments for bond powers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "7", some 12⟩, [⟨.power, "city", "perform other necessary duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "8", some 13⟩, [⟨.power, "city", "contract with political subdivisions and state agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "9", some 14⟩, [⟨.power, "city", "accept federal loans or grants", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s280_431 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.prohibition, "any person", "sell SRO project without 30-year affordability", [], [], "30 years or mortgage term", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s280_432 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.prohibition, "cities", "refinance existing housing or allow ineligible assumptions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.prohibition, "owner-purchaser", "have multiple outstanding section 280.430(5) mortgages", [], [], "", "maximum 1 loan", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.prohibition, "city", "finance housing without non-discrimination child covenant", [], ["housing for 62 or older"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 3⟩, [⟨.duty, "city", "provide relocation plan for displaced persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5", some 4⟩, [⟨.prohibition, "city", "finance projects converting rental units to condos", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s280_435 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.prohibition, "city", "operate eligible project as a business", [], ["ORS 280.425 (2)"], "", "", "", [], ""⟩,
        ⟨.prohibition, "city", "expend funds other than authorized sources", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s280_440 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.power, "city", "authorize and issue project revenue bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.power, "city", "issue housing revenue bonds for multiple projects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [⟨.duty, "city", "designate underwriter, trustee, and bond counsel", [], [], "", "", "", [], ""⟩,
        ⟨.power, "city", "issue refunding bonds", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s280_445 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [], true⟩,
    ⟨⟨x23, "1", some 0⟩, [⟨.duty, "governing body of city", "consider bond market before issuing bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.duty, "governing body of city", "consider terms and conditions of proposed issue", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 2⟩, [⟨.duty, "governing body of city", "consider financial responsibility and capability of borrower", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 3⟩, [⟨.duty, "governing body of city", "consider other factors protecting city financial integrity", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s280_450 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.procedure, "city", "issue bonds under city charter and 287A", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "bond issues", "may mature within 40 years", [], [], "within 40 years", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s280_455 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.procedure, "city", "charge administrative expenses to bonds or revenues", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s280_460 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.power, "city", "refund bonds by issuing new bonds", [], [], "", "", "", [], ""⟩,
        ⟨.power, "city", "exchange refunding bonds or apply proceeds", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s280_465 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.effect, "bonds", "validity independent of underlying project proceedings", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "recital in bonds", "conclusive evidence of validity and regularity", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s280_470 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [], true⟩,
    ⟨⟨x28, "1", some 0⟩, [⟨.permission, "city", "include covenants on rents to be charged", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.permission, "city", "include covenants on use of revenues", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 2⟩, [⟨.permission, "city", "include covenants on sinking funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "4", some 3⟩, [⟨.permission, "city", "include covenants on maintenance and replacement funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "5", some 4⟩, [⟨.permission, "city", "include covenants on application of bond proceeds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "6", some 5⟩, [⟨.permission, "city", "include covenants on project mortgages or encumbrances", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "7", some 6⟩, [⟨.permission, "city", "include covenants on events of default", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "8", some 7⟩, [⟨.permission, "city", "include covenants on additional bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "9", some 8⟩, [⟨.permission, "city", "include covenants on project insurance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "10", some 9⟩, [⟨.permission, "city", "include covenants on books, accounts, and audits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "11", some 10⟩, [⟨.permission, "city", "include covenants on bond acceleration before maturity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "12", some 11⟩, [⟨.permission, "city", "include covenants on breach of obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "13", some 12⟩, [⟨.permission, "city", "include covenants on appointing trustee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "14", some 13⟩, [⟨.permission, "city", "include covenants on enforcement by bondholders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "15", some 14⟩, [⟨.permission, "city", "include covenants on amending authorizing official action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "16", some 15⟩, [⟨.permission, "city", "include covenants on subordinating bond security", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s280_475 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [], true⟩,
    ⟨⟨x29, "1/a", some 1⟩, [⟨.prohibition, "city", "pay bonds from unpledged funds", [], ["as provided in this section"], "", "", "", [], ""⟩,
        ⟨.exemption, "city", "no liability on revenue bonds", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "bondholders", "compel city taxing power to pay bonds", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "bondholders", "enforce bond payment against city property", [], ["mortgaged or encumbered project portions"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/b", some 2⟩, [⟨.effect, "revenue bonds", "not charge or lien on city property", [], ["encumbered eligible projects or portions"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 3⟩, [⟨.duty, "city", "recite revenue-only source and non-debt status", [], [], "", "", "each bond issued", [], ""⟩,
        ⟨.effect, "ORS 280.410 to 280.485", "does not impair bondholder covenant remedies", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s280_480 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.permission, "bondholder or trustee", "exercise specified powers for bondholders' benefit", [], ["contractual limitation"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1", some 0⟩, [⟨.permission, "bondholder or trustee", "enforce rights against city and officers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.permission, "bondholder or trustee", "require city to account as express trustee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 2⟩, [⟨.permission, "bondholder or trustee", "enjoin unlawful acts or rights violations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4", some 3⟩, [⟨.permission, "bondholder or trustee", "bring action upon the bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "5", some 4⟩, [⟨.permission, "bondholder or trustee", "foreclose mortgage or lien and sell security", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "6", some 5⟩, [⟨.right, "bondholder or trustee", "exercise remedies cumulatively without exhausting others", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s280_482 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.duty, "city", "report bond proceeds disposition", [], [], "biennially by February 1 odd-numbered year", "", "mortgage loans", [], ""⟩,
        ⟨.duty, "city", "identify population, income, residence, objectives achieved", [], [], "", "", "in biennial report", [], ""⟩,
        ⟨.duty, "Housing Stability Council", "review report and make comments known", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s280_485 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.effect, "ORS 280.410 to 280.485", "supplements authority for cities of 70,000+", [], [], "", "population 70,000 or more", "", [], ""⟩,
        ⟨.effect, "ORS 280.410 to 280.485", "does not abrogate other city powers", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s280_500 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [⟨.power, "county", "develop and implement economic development program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1", some 0⟩, [⟨.power, "county", "adopt economic development plan following hearings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/a", some 1⟩, [⟨.duty, "county", "reflect need for employment and income", [], [], "", "", "if plan adopted", [], ""⟩], true⟩,
    ⟨⟨x33, "1/b", some 2⟩, [⟨.duty, "county", "state goals and provide detailed program", [], [], "", "", "if plan adopted", [], ""⟩], true⟩,
    ⟨⟨x33, "1/c", some 3⟩, [⟨.duty, "county", "base plan on economic base analysis", [], [], "", "", "if plan adopted", [], ""⟩], true⟩,
    ⟨⟨x33, "1/d", some 4⟩, [⟨.duty, "county", "provide suitable industrial and commercial sites", [], [], "", "", "if plan adopted", [], ""⟩], true⟩,
    ⟨⟨x33, "1/e", some 5⟩, [⟨.duty, "county", "consider housing availability or expansion plans", [], [], "", "", "if plan adopted", [], ""⟩], true⟩,
    ⟨⟨x33, "1/f", some 6⟩, [⟨.duty, "county", "stress cost-effectiveness and timely government response", [], [], "", "", "if plan adopted", [], ""⟩], true⟩,
    ⟨⟨x33, "1/g", some 7⟩, [⟨.duty, "county", "set forth plan boundaries if different", [], [], "", "", "if plan adopted", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 8⟩, [⟨.power, "county", "assemble, hold and develop sites and facilities", [], [], "", "", "", [], ""⟩,
        ⟨.power, "county", "make real property available at fair market", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s280_505 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [], true⟩,
    ⟨⟨x34, "1", some 0⟩, [⟨.duty, "county", "provide city may include or exclude itself", [], [], "", "", "economic development plan", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [⟨.duty, "county", "assure participating city bodies are fairly represented", [], [], "", "", "economic development plan", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 2⟩, [⟨.duty, "county", "coordinate plan with other public programs", [], [], "", "", "economic development plan", [], ""⟩], true⟩,
    ⟨⟨x34, "4", some 3⟩, [⟨.duty, "county", "coordinate plan with local comprehensive plans", [], [], "", "", "economic development plan", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s280_508 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [⟨.power, "county", "dedicate moneys by ordinance for revolving fund", ["received for public purpose revolving fund"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1", some 0⟩, [⟨.duty, "county", "establish separate fund for loans or grants", [], [], "", "", "in ordinance", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [⟨.duty, "county", "specify public purpose and scope of uses", [], [], "", "", "in ordinance", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 2⟩, [⟨.duty, "county", "provide for fund asset distribution upon dissolution", [], [], "", "", "in ordinance", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s280_518 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.duty, "economic development program", "display state lottery financing conspicuously", ["financed with state lottery proceeds"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s280_040, c_s280_050, c_s280_055, c_s280_057, c_s280_060, c_s280_064, c_s280_070, c_s280_075, c_s280_080, c_s280_090, c_s280_145, c_s280_150, c_s280_410, c_s280_415, c_s280_420, c_s280_422, c_s280_424, c_s280_425, c_s280_430, c_s280_431, c_s280_432, c_s280_435, c_s280_440, c_s280_445, c_s280_450, c_s280_455, c_s280_460, c_s280_465, c_s280_470, c_s280_475, c_s280_480, c_s280_482, c_s280_485, c_s280_500, c_s280_505, c_s280_508, c_s280_518]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s280_040, c_s280_050, c_s280_055, c_s280_057, c_s280_060, c_s280_064, c_s280_070, c_s280_075, c_s280_080, c_s280_090, c_s280_145, c_s280_150, c_s280_410, c_s280_415, c_s280_420, c_s280_422, c_s280_424, c_s280_425, c_s280_430, c_s280_431, c_s280_432, c_s280_435, c_s280_440, c_s280_445, c_s280_450, c_s280_455, c_s280_460, c_s280_465, c_s280_470, c_s280_475, c_s280_480, c_s280_482, c_s280_485, c_s280_500, c_s280_505, c_s280_508, c_s280_518].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T280.N0
