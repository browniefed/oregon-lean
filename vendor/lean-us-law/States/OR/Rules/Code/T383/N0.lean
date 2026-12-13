import UsLaw.Kernel.Norm
import States.OR.Code.T383.S0

namespace States.OR.Rules.Code.T383.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T383.«s383.001»
noncomputable abbrev x1 : Sec := States.OR.Code.T383.«s383.002»
noncomputable abbrev x2 : Sec := States.OR.Code.T383.«s383.003»
noncomputable abbrev x3 : Sec := States.OR.Code.T383.«s383.004»
noncomputable abbrev x4 : Sec := States.OR.Code.T383.«s383.005»
noncomputable abbrev x5 : Sec := States.OR.Code.T383.«s383.008»
noncomputable abbrev x6 : Sec := States.OR.Code.T383.«s383.009»
noncomputable abbrev x7 : Sec := States.OR.Code.T383.«s383.011»
noncomputable abbrev x8 : Sec := States.OR.Code.T383.«s383.014»
noncomputable abbrev x9 : Sec := States.OR.Code.T383.«s383.015»
noncomputable abbrev x10 : Sec := States.OR.Code.T383.«s383.017»
noncomputable abbrev x11 : Sec := States.OR.Code.T383.«s383.019»
noncomputable abbrev x12 : Sec := States.OR.Code.T383.«s383.025»
noncomputable abbrev x13 : Sec := States.OR.Code.T383.«s383.027»
noncomputable abbrev x14 : Sec := States.OR.Code.T383.«s383.035»
noncomputable abbrev x15 : Sec := States.OR.Code.T383.«s383.045»
noncomputable abbrev x16 : Sec := States.OR.Code.T383.«s383.055»
noncomputable abbrev x17 : Sec := States.OR.Code.T383.«s383.075»
noncomputable abbrev x18 : Sec := States.OR.Code.T383.«s383.150»
noncomputable abbrev x19 : Sec := States.OR.Code.T383.«s383.200»
noncomputable abbrev x20 : Sec := States.OR.Code.T383.«s383.205»
noncomputable abbrev x21 : Sec := States.OR.Code.T383.«s383.215»
noncomputable abbrev x22 : Sec := States.OR.Code.T383.«s383.225»
noncomputable abbrev x23 : Sec := States.OR.Code.T383.«s383.235»
noncomputable abbrev x24 : Sec := States.OR.Code.T383.«s383.245»

noncomputable def c_s383_001 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "find transportation system essential to economic well-being", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.purpose, "Legislative Assembly", "find public revenues insufficient; alternative funding needed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.purpose, "Legislative Assembly", "find private funding should be encouraged", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.purpose, "Legislative Assembly", "find private entity alternatives exist for transportation facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.purpose, "Legislative Assembly", "find federal funding under 23 U.S.C. 129(a) available", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 5⟩, [⟨.purpose, "Legislative Assembly", "find federal-private mix leverages capital", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 6⟩, [⟨.purpose, "Legislative Assembly", "find private funding laws should be flexible", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8", some 7⟩, [⟨.purpose, "Legislative Assembly", "find toll imposition fair and impartial", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "9", some 8⟩, [], true⟩,
    ⟨⟨x0, "9/a", some 9⟩, [⟨.purpose, "Legislative Assembly", "find joint endeavors utilize private sector efficiencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "9/b", some 10⟩, [⟨.purpose, "Legislative Assembly", "find joint endeavors allow rapid capital formation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "9/c", some 11⟩, [⟨.purpose, "Legislative Assembly", "find joint endeavors require environmental compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "10", some 12⟩, [⟨.purpose, "Legislative Assembly", "find variable rate tolls appropriate for congestion reduction", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s383_002 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "find Interstate 5 replacement project in state interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.definition, "Interstate 5 bridge replacement project", "bistate multimodal corridor improvement project", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x1, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x1, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x1, "2/d", some 5⟩, [], true⟩,
    ⟨⟨x1, "3", some 6⟩, [⟨.power, "Oregon Transportation Commission", "enter agreements with Washington regarding replacement project", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 7⟩, [⟨.appropriation, "State of Oregon", "use replacement project tolls under Oregon Constitution Article IX, 3a", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 8⟩, [⟨.exemption, "Oregon toll revenues", "not subject to ORS 295.001 to 295.108", ["treasurer approval", "fully collateralized under agreement"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s383_003 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.definition, "Department", "Department of Transportation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.definition, "Electronic toll collection system", "toll collection system without booth stops using cameras/transponders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x2, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x2, "3", some 4⟩, [⟨.definition, "Interstate 5 bridge replacement project", "project described in ORS 383.002", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 5⟩, [⟨.definition, "Private entity", "nongovernmental entity or natural person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 6⟩, [⟨.definition, "Related facility", "property operating, serving or generating revenue for tollway", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5/a", some 7⟩, [], true⟩,
    ⟨⟨x2, "5/b", some 8⟩, [], true⟩,
    ⟨⟨x2, "5/c", some 9⟩, [], true⟩,
    ⟨⟨x2, "6", some 10⟩, [⟨.definition, "Toll", "fee or charge for use of tollway", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "7", some 11⟩, [⟨.definition, "Tollway", "transportation route designed for land vehicles assessing tolls", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "8", some 12⟩, [⟨.definition, "Tollway operator", "government unit or private entity responsible for tollway", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "9", some 13⟩, [⟨.definition, "Tollway project", "capital project involving developing, operating, equipping tollway", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "10", some 14⟩, [⟨.definition, "Tollway project revenue bonds", "revenue bonds designated under ORS 383.200", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "11", some 15⟩, [⟨.definition, "Unit of government", "federal, state, bistate or local governmental entities", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s383_004 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.prohibition, "any person", "establish toll", [], ["Oregon Transportation Commission approved", "subsection 3"], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Transportation Commission", "adopt rules for reviewing toll proposals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.duty, "Oregon Transportation Commission", "consider traffic amount and classification", [], [], "", "", "reviewing proposal to establish tolls", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.duty, "Oregon Transportation Commission", "consider proposed toll amounts and times", [], [], "", "", "reviewing proposal to establish tolls", [], ""⟩], true⟩,
    ⟨⟨x3, "1/c", some 3⟩, [⟨.duty, "Oregon Transportation Commission", "consider extent and improvements of tollway", [], [], "", "", "reviewing proposal to establish tolls", [], ""⟩], true⟩,
    ⟨⟨x3, "1/d", some 4⟩, [⟨.duty, "Oregon Transportation Commission", "consider location of toll collection systems", [], [], "", "", "reviewing proposal to establish tolls", [], ""⟩], true⟩,
    ⟨⟨x3, "1/e", some 5⟩, [⟨.duty, "Oregon Transportation Commission", "consider tollway construction and operating costs", [], [], "", "", "reviewing proposal to establish tolls", [], ""⟩], true⟩,
    ⟨⟨x3, "1/f", some 6⟩, [⟨.duty, "Oregon Transportation Commission", "consider tollway indebtedness, expenses and covenants", [], [], "", "", "reviewing proposal to establish tolls", [], ""⟩], true⟩,
    ⟨⟨x3, "1/g", some 7⟩, [⟨.duty, "Oregon Transportation Commission", "consider assets, equipment and services required", [], [], "", "", "reviewing proposal to establish tolls", [], ""⟩], true⟩,
    ⟨⟨x3, "1/h", some 8⟩, [⟨.duty, "Oregon Transportation Commission", "consider toll effective period", [], [], "", "", "reviewing proposal to establish tolls", [], ""⟩], true⟩,
    ⟨⟨x3, "1/i", some 9⟩, [⟨.duty, "Oregon Transportation Commission", "consider process for altering toll amount", [], [], "", "", "reviewing proposal to establish tolls", [], ""⟩], true⟩,
    ⟨⟨x3, "1/j", some 10⟩, [⟨.duty, "Oregon Transportation Commission", "consider method of collecting toll", [], [], "", "", "reviewing proposal to establish tolls", [], ""⟩], true⟩,
    ⟨⟨x3, "1/k", some 11⟩, [⟨.duty, "Oregon Transportation Commission", "consider fair private equity rate of return", [], [], "", "", "reviewing proposal to establish tolls", [], ""⟩], true⟩,
    ⟨⟨x3, "1/L", some 12⟩, [⟨.duty, "Oregon Transportation Commission", "consider traffic demand management", [], [], "", "", "reviewing proposal to establish tolls", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 13⟩, [], true⟩,
    ⟨⟨x3, "2/a", some 14⟩, [⟨.duty, "Oregon Transportation Commission", "maintain toll rates sufficient for bond obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 15⟩, [⟨.duty, "Oregon Transportation Commission", "maintain toll rates sufficient for indenture obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/c", some 16⟩, [⟨.duty, "Oregon Transportation Commission", "maintain toll rates sufficient for credit enhancements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/a", some 18⟩, [⟨.exemption, "city or county", "establish toll on jurisdictional highway", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/b", some 19⟩, [⟨.exemption, "Multnomah County", "establish toll on designated Willamette River bridges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/c", some 20⟩, [⟨.exemption, "Port of Hood River", "establish toll on operated Columbia River bridges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/d", some 21⟩, [⟨.exemption, "Port of Cascade Locks", "establish toll on operated Columbia River bridges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/e", some 22⟩, [⟨.exemption, "ORS 381.705 commission", "establish toll on operated Columbia River bridge", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 18, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s383_005 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.power, "Department of Transportation", "contract with entities for tollway projects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.power, "Department of Transportation", "enter design-build contracts with private entities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.power, "Department of Transportation", "enter leases or installment sales for property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/c", some 3⟩, [⟨.power, "Department of Transportation", "enter licenses or franchises for tollway operation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/d", some 4⟩, [⟨.power, "Department of Transportation", "enter financing agreements for tollway projects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/e", some 5⟩, [⟨.power, "Department of Transportation", "enter agreements for acquisition of land interests", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 6⟩, [⟨.power, "Department of Transportation", "operate tollways and collect tolls", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "operate tollways and collect tolls under agreements", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s383_008 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.establishment, "Interstate 5 Bridge Toll Account", "account in State Treasury established", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "interest earned", "credited to Interstate 5 Bridge Toll Account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Department of Transportation", "appropriated for Interstate 5 bridge replacement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.power, "Department of Transportation", "transfer moneys to Toll Program Fund", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s383_009 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.establishment, "Toll Program Fund", "fund established separate from General Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [⟨.appropriation, "Toll Program Fund", "consists of federal toll moneys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [⟨.appropriation, "Toll Program Fund", "consists of government or private entity moneys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/c", some 3⟩, [⟨.appropriation, "Toll Program Fund", "consists of agreement and lease revenues", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/d", some 4⟩, [⟨.appropriation, "Toll Program Fund", "consists of tolls and tollway revenues", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/e", some 5⟩, [⟨.appropriation, "Toll Program Fund", "consists of tollway project bond proceeds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/f", some 6⟩, [⟨.appropriation, "Toll Program Fund", "consists of transferred State Highway Fund moneys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/g", some 7⟩, [⟨.appropriation, "Toll Program Fund", "consists of gifts, donations, grants and contracts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/h", some 8⟩, [⟨.appropriation, "Toll Program Fund", "consists of investment interest earnings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/i", some 9⟩, [⟨.appropriation, "Toll Program Fund", "consists of civil penalties and administrative fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/j", some 10⟩, [⟨.appropriation, "Toll Program Fund", "consists of information fees paid under ORS 383.075", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/k", some 11⟩, [⟨.appropriation, "Toll Program Fund", "consists of legislative appropriations and transfers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/L", some 12⟩, [⟨.appropriation, "Toll Program Fund", "consists of federal, state or local moneys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/m", some 13⟩, [⟨.appropriation, "Toll Program Fund", "consists of Interstate 5 Bridge Toll Account transfers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 14⟩, [], true⟩,
    ⟨⟨x6, "2/a", some 15⟩, [⟨.permission, "Department of Transportation", "finance preliminary studies and reports", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b", some 16⟩, [⟨.permission, "Department of Transportation", "acquire land for tollways and facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/c", some 17⟩, [⟨.permission, "Department of Transportation", "finance construction, operation, improvement or repair", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/d", some 18⟩, [⟨.permission, "Department of Transportation", "make grants or loans to units of government", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/e", some 19⟩, [⟨.permission, "Department of Transportation", "make loans to private entities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/f", some 20⟩, [⟨.permission, "Department of Transportation", "pay principal, interest, costs and obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/g", some 21⟩, [⟨.permission, "Department of Transportation", "provide guaranty or security for financial obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/h", some 22⟩, [⟨.permission, "Department of Transportation", "pay department toll oversight and administration costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/i", some 23⟩, [⟨.permission, "Department of Transportation", "develop, implement and administer toll program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/j", some 24⟩, [⟨.permission, "Department of Transportation", "fund improvements reducing congestion, diversion or hazards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/k", some 25⟩, [⟨.permission, "Department of Transportation", "pay Interstate 5 bridge replacement costs", [], [], "", "", "Interstate 5 Bridge Toll Account transfers", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 26⟩, [], true⟩,
    ⟨⟨x6, "3/a", some 27⟩, [⟨.power, "Department of Transportation", "irrevocably pledge amounts credited to fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/b", some 28⟩, [⟨.power, "Department of Transportation", "establish subaccounts in fund and make covenants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/c", some 29⟩, [⟨.power, "Department of Transportation", "establish separate trust accounts and make covenants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 30⟩, [⟨.prohibition, "Department of Transportation", "pledge fund amounts for entity obligations", [], ["binding agreement reasonably assuring repayment"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 31⟩, [⟨.appropriation, "Department of Transportation", "continuously appropriated to department for authorized purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6", some 32⟩, [⟨.exemption, "local government or port", "deposit its tolls or toll revenues into fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "7", some 33⟩, [⟨.effect, "transferred highway fund moneys", "used only for Article IX section 3a purposes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33]⟩

noncomputable def c_s383_011 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "Department of Transportation", "require repossession terms in private tollway contracts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.power, "Department of Transportation", "exercise eminent domain for tollway projects", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s383_014 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.power, "Oregon Transportation Commission", "establish interoperability criteria for electronic toll systems", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s383_015 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.procedure, "Department of Transportation or others", "initiate tollway projects", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "charge private entity proposal administrative fee", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "administrative fees", "deposited into Toll Program Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.power, "Department of Transportation", "adopt rules to consider tollway project authorization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/a", some 2⟩, [⟨.duty, "Department of Transportation", "require consideration of local government opinions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/b", some 3⟩, [⟨.duty, "Department of Transportation", "require consideration of environmental and economic impact", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/c", some 4⟩, [⟨.duty, "Department of Transportation", "require consideration of nonstate funding availability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/d", some 5⟩, [⟨.duty, "Department of Transportation", "require consideration of revenue sufficiency likelihood", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/e", some 6⟩, [], true⟩,
    ⟨⟨x9, "2/e/A", some 7⟩, [⟨.duty, "Department of Transportation", "require consideration of relative project importance", [], [], "", "", "state-financed tollway projects", [], ""⟩], true⟩,
    ⟨⟨x9, "2/e/B", some 8⟩, [⟨.duty, "Department of Transportation", "require consideration of congestion and economic conditions", [], [], "", "", "state-financed tollway projects", [], ""⟩], true⟩,
    ⟨⟨x9, "2/f", some 9⟩, [⟨.duty, "Department of Transportation", "require consideration of effects on local street traffic", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 10⟩, [], true⟩,
    ⟨⟨x9, "3/a", some 11⟩, [⟨.power, "Department of Transportation", "authorize project based on sufficient revenues without public funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/b", some 12⟩, [⟨.power, "Department of Transportation", "authorize project based on operational sufficiency and justified public funding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 13⟩, [⟨.power, "Department of Transportation", "conduct or cause environmental and other studies", ["project qualifies for authorization"], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "study costs", "paid from Toll Program Fund reimbursed by financing", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s383_017 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.exemption, "tollways and related facilities", "ad valorem property taxation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.effect, "tollways", "considered state highways for law enforcement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s383_019 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "Department of Transportation", "require tollway safe maintenance and safe return", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.duty, "Department of Transportation", "require maintenance repair and reconstruction trust fund", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s383_025 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.exemption, "sensitive business commercial financial information", "disclosure under ORS 192.311 to 192.478", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s383_027 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.power, "public body", "issue revenue bonds for tollway project", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.power, "nonprofit corporation", "issue revenue bonds for tollway project", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.procedure, "public body or nonprofit", "issue revenue bonds pursuant to ORS chapter 287A", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s383_035 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "registered owner", "pay toll in accordance with department rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.duty, "violator", "pay toll and operator administrative fee", [], [], "when toll due not paid", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.power, "Department of Transportation", "impose civil penalty on nonpaying registered owner", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "adopt rule setting civil penalty amount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 3⟩, [⟨.power, "Department of Transportation", "remit or reduce civil penalty", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5", some 4⟩, [⟨.effect, "toll, fee or penalty", "personal joint and several liability of registered owners", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "6", some 5⟩, [⟨.power, "Department of Transportation", "refuse registration issuance or renewal for unpaid amounts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "7", some 6⟩, [], true⟩,
    ⟨⟨x14, "7/a", some 7⟩, [⟨.exemption, "exempted person", "paying toll", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "7/b", some 8⟩, [⟨.exemption, "reduced-toll person", "paying toll to extent of reduction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "8", some 9⟩, [⟨.procedure, "Department of Transportation", "impose civil penalties pursuant to ORS 183.745", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "9", some 10⟩, [⟨.power, "Department of Transportation", "agree to enforce interstate toll bridge charges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "10", some 11⟩, [⟨.power, "Department of Transportation", "agree with governments or private entities to enforce tolls", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "10/a", some 12⟩, [⟨.permission, "department and entities", "exchange information to identify nonpaying registered owners", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "10/b", some 13⟩, [⟨.power, "Department of Transportation", "refuse vehicle registration issuance or renewal on notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "10/c", some 14⟩, [⟨.power, "Department of Transportation", "issue or renew registration upon notice of payment", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s383_045 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "electronic toll collection system", "capture only images of vehicle and license plate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.effect, "recorded vehicle image", "prima facie evidence registered owner is driver", [], ["subsection (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.right, "rental or leasing owner", "elect to identify driver or pay toll, penalty and fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 3⟩, [⟨.right, "registered owner paying charges", "recover charges from driver, renter or lessee", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s383_055 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.power, "Oregon Transportation Commission", "establish process by rule for unpaid tolls, penalties and fees", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s383_075 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.exemption, "records and information", "disclosure under public records law", [], ["subsections (2) and (3)"], "", "", "", [], ""⟩,
        ⟨.duty, "records and information", "used solely for toll collection", [], ["subsections (2) and (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [], true⟩,
    ⟨⟨x17, "2/a", some 2⟩, [⟨.permission, "electronic toll collection system", "disclose info to account owner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/b", some 3⟩, [⟨.permission, "electronic toll collection system", "disclose info to collection agency or entity", [], [], "", "", "to collect tolls and fees", [], ""⟩], true⟩,
    ⟨⟨x17, "2/c", some 4⟩, [⟨.permission, "electronic toll collection system", "disclose info to department employees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/d", some 5⟩, [⟨.permission, "electronic toll collection system", "disclose info to tollway operator and employees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/e", some 6⟩, [⟨.permission, "electronic toll collection system", "disclose info to law enforcement officer", [], [], "", "", "in connection with toll enforcement", [], ""⟩], true⟩,
    ⟨⟨x17, "2/f", some 7⟩, [⟨.permission, "electronic toll collection system", "disclose info to ALJ or court", [], [], "", "", "in action relating to unpaid tolls", [], ""⟩], true⟩,
    ⟨⟨x17, "2/g", some 8⟩, [⟨.permission, "electronic toll collection system", "disclose info as requested for legal proceedings", [], [], "", "", "relates to use of tollway", [], ""⟩], true⟩,
    ⟨⟨x17, "2/h", some 9⟩, [⟨.permission, "electronic toll collection system", "disclose info to vehicle registration unit", [], [], "", "", "impose vehicle registration penalty", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 10⟩, [], true⟩,
    ⟨⟨x17, "3/a", some 11⟩, [⟨.permission, "photo enforcement system", "disclose info to registered vehicle owner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/b", some 12⟩, [⟨.permission, "photo enforcement system", "disclose info to department employees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/c", some 13⟩, [⟨.permission, "photo enforcement system", "disclose info to tollway operator and employees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/d", some 14⟩, [⟨.permission, "photo enforcement system", "disclose info to law enforcement officer", [], [], "", "", "in connection with toll enforcement", [], ""⟩], true⟩,
    ⟨⟨x17, "3/e", some 15⟩, [⟨.permission, "photo enforcement system", "disclose info to ALJ or court", [], [], "", "", "in action relating to unpaid tolls", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 16⟩, [⟨.power, "Department of Transportation", "charge reasonable fee for providing information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5", some 17⟩, [⟨.power, "Department of Transportation", "adopt rules specifying disclosure conditions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/a", some 18⟩, [⟨.procedure, "requester", "provide reasonable assurance of identity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/b", some 19⟩, [⟨.procedure, "requester", "provide assurance of intended uses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/c", some 20⟩, [⟨.procedure, "requester", "show subject gave permission for disclosure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/d", some 21⟩, [⟨.procedure, "requester", "submit written request in prescribed form", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s383_150 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.duty, "Oregon Transportation Commission", "establish toll program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.power, "Oregon Transportation Commission", "assess variable rate tolls", ["after Federal Highway Administration approval"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/a", some 2⟩, [⟨.purpose, "Oregon Transportation Commission", "manage congestion via variable tolls", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/b", some 3⟩, [⟨.purpose, "Oregon Transportation Commission", "partially or wholly fund highway", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 4⟩, [], true⟩,
    ⟨⟨x18, "3/a", some 5⟩, [⟨.duty, "Oregon Transportation Commission", "assess tolls on Interstate 205", [], [], "", "", "from Washington line to Interstate 5", [], ""⟩], true⟩,
    ⟨⟨x18, "3/b", some 6⟩, [⟨.duty, "Oregon Transportation Commission", "assess tolls on Interstate 5", [], [], "", "", "from Washington line to I-205", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 7⟩, [], true⟩,
    ⟨⟨x18, "4/a", some 8⟩, [⟨.duty, "Oregon Transportation Commission", "ensure tolls reduce traffic congestion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/b", some 9⟩, [⟨.duty, "Oregon Transportation Commission", "ensure tolls reduce congestion on connected highways", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/c", some 10⟩, [⟨.duty, "Oregon Transportation Commission", "ensure tolls improve safety on connected highways", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/d", some 11⟩, [⟨.duty, "Oregon Transportation Commission", "mitigate impacts to disadvantaged communities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5", some 12⟩, [], true⟩,
    ⟨⟨x18, "5/a", some 13⟩, [⟨.duty, "unit of government", "collaborate to determine toll impacts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5/b", some 14⟩, [⟨.duty, "unit of government", "collaborate to determine impact-reducing investments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5/c", some 15⟩, [⟨.duty, "unit of government", "periodically review identified investments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "6", some 16⟩, [⟨.duty, "Oregon Transportation Commission", "report to Joint Committee on Transportation", [], [], "before assessing tolls under subsection (3)", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "7", some 17⟩, [⟨.power, "Oregon Transportation Commission", "enter into toll agreements with Washington", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "8", some 18⟩, [⟨.definition, "highway", "meaning given in ORS 366.005", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s383_200 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.power, "State Treasurer", "issue and sell tollway project revenue bonds", ["request of Department of Transportation"], [], "", "", "", [], ""⟩,
        ⟨.effect, "tollway project revenue bonds", "not debt or general obligation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [], true⟩,
    ⟨⟨x19, "2/a", some 2⟩, [⟨.appropriation, "Department of Transportation", "use bond proceeds for ORS 383.009(2) costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/b", some 3⟩, [⟨.appropriation, "Department of Transportation", "use bond proceeds to fund required reserves", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/c", some 4⟩, [⟨.appropriation, "Department of Transportation", "use bond proceeds to pay issuance costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/d", some 5⟩, [⟨.appropriation, "Department of Transportation", "reimburse eligible tollway project costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 6⟩, [⟨.effect, "tollway project revenue bonds", "may be taxable or tax-exempt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 7⟩, [⟨.exemption, "bond owners", "state personal income taxes on bond interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "5", some 8⟩, [], true⟩,
    ⟨⟨x19, "5/a", some 9⟩, [⟨.power, "department and State Treasurer", "make covenants regarding financial and reserve requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "5/b", some 10⟩, [⟨.power, "department and State Treasurer", "make covenants regarding Toll Program Fund deposits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "5/c", some 11⟩, [⟨.power, "department and State Treasurer", "make covenants regarding additional bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6", some 12⟩, [⟨.prohibition, "state", "impair obligations of bond agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "7", some 13⟩, [], true⟩,
    ⟨⟨x19, "7/a", some 14⟩, [⟨.power, "department", "designate bond parity or subordinate status", ["approved by State Treasurer"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "7/a/A", some 15⟩, [⟨.procedure, "moneys under ORS 367.605", "first pay Highway User Tax Bonds service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "7/a/B", some 16⟩, [⟨.procedure, "moneys under ORS 367.605", "second pay tollway project revenue bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "7/b", some 17⟩, [⟨.power, "department", "designate bond security from additional revenues", ["approved by State Treasurer"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "8", some 18⟩, [⟨.prohibition, "bond holder", "compel payment of federal transportation funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "9", some 19⟩, [⟨.effect, "section authority", "supplemental to other bond issuance authority", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s383_205 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.effect, "moneys in Toll Program Fund", "pledged to tollway project revenue bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.power, "Department of Transportation", "designate additional revenues as security", ["approved by State Treasurer"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "set priority order for additional revenues", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/a", some 2⟩, [⟨.other, "moneys under ORS 367.605", "eligible as additional revenue", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/b", some 3⟩, [⟨.other, "federal moneys received by department", "eligible as additional revenue", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/c", some 4⟩, [⟨.other, "other legally available moneys", "eligible as additional revenue", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 5⟩, [⟨.effect, "pledge lien on Toll Program Fund", "superior to any other lien", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "moneys in Toll Program Fund", "applied first to principal and interest", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s383_215 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], true⟩,
    ⟨⟨x21, "1/a", some 1⟩, [⟨.power, "Department of Transportation", "pledge federal funds for bond payment", ["allowed by federal law"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/b", some 2⟩, [⟨.power, "Department of Transportation", "use federal funds for tollway costs", ["allowed by federal law"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/c", some 3⟩, [⟨.power, "Department of Transportation", "use federal funds to reimburse spent moneys", ["allowed by federal law"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 4⟩, [⟨.power, "Department of Transportation", "request federal funds deposited with bond trustee", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s383_225 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.duty, "Department of Transportation", "prepare revenue declaration or indenture", [], [], "before revenue bonds are issued", "", "", [], ""⟩,
        ⟨.duty, "Director of Transportation", "sign revenue declaration or indenture", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "approve revenue declaration or indenture", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [], true⟩,
    ⟨⟨x22, "2/a", some 2⟩, [⟨.power, "revenue declaration or indenture", "pledge moneys under ORS 383.205", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/b", some 3⟩, [⟨.power, "revenue declaration or indenture", "limit use of sale proceeds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/c", some 4⟩, [⟨.power, "revenue declaration or indenture", "make pledges concerning proceeds or moneys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/d", some 5⟩, [⟨.power, "revenue declaration or indenture", "limit or establish terms for additional bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/e", some 6⟩, [⟨.power, "revenue declaration or indenture", "provide procedures for amending bondholder contracts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/f", some 7⟩, [⟨.power, "revenue declaration or indenture", "establish trustee and vest powers in trust", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/g", some 8⟩, [⟨.power, "revenue declaration or indenture", "provide for matters affecting bond issuance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/h", some 9⟩, [⟨.power, "revenue declaration or indenture", "provide for debt service reserve", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/i", some 10⟩, [⟨.power, "revenue declaration or indenture", "provide for covenants under ORS 286A", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s383_235 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.power, "Department of Transportation", "establish reserve accounts for revenue bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.effect, "reserve account moneys", "subject to revenue declaration or indenture", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s383_245 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [], true⟩,
    ⟨⟨x24, "1/a", some 1⟩, [⟨.duty, "tollway project revenue bond", "contain statement that taxing power not pledged", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/b", some 2⟩, [⟨.procedure, "tollway project revenue bond", "issued as provided in ORS chapter 286A", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/c", some 3⟩, [⟨.duty, "tollway project revenue bond", "mature within expected economic life of project", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 4⟩, [⟨.power, "State Treasurer", "determine all aspects of bond sale", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def all : List Coverage := [c_s383_001, c_s383_002, c_s383_003, c_s383_004, c_s383_005, c_s383_008, c_s383_009, c_s383_011, c_s383_014, c_s383_015, c_s383_017, c_s383_019, c_s383_025, c_s383_027, c_s383_035, c_s383_045, c_s383_055, c_s383_075, c_s383_150, c_s383_200, c_s383_205, c_s383_215, c_s383_225, c_s383_235, c_s383_245]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s383_001, c_s383_002, c_s383_003, c_s383_004, c_s383_005, c_s383_008, c_s383_009, c_s383_011, c_s383_014, c_s383_015, c_s383_017, c_s383_019, c_s383_025, c_s383_027, c_s383_035, c_s383_045, c_s383_055, c_s383_075, c_s383_150, c_s383_200, c_s383_205, c_s383_215, c_s383_225, c_s383_235, c_s383_245].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T383.N0
