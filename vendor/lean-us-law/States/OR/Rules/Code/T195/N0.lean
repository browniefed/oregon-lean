import UsLaw.Kernel.Norm
import States.OR.Code.T195.S0

namespace States.OR.Rules.Code.T195.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T195.«s195.020»
noncomputable abbrev x1 : Sec := States.OR.Code.T195.«s195.025»
noncomputable abbrev x2 : Sec := States.OR.Code.T195.«s195.033»
noncomputable abbrev x3 : Sec := States.OR.Code.T195.«s195.036»
noncomputable abbrev x4 : Sec := States.OR.Code.T195.«s195.040»
noncomputable abbrev x5 : Sec := States.OR.Code.T195.«s195.060»
noncomputable abbrev x6 : Sec := States.OR.Code.T195.«s195.065»
noncomputable abbrev x7 : Sec := States.OR.Code.T195.«s195.070»
noncomputable abbrev x8 : Sec := States.OR.Code.T195.«s195.075»
noncomputable abbrev x9 : Sec := States.OR.Code.T195.«s195.080»
noncomputable abbrev x10 : Sec := States.OR.Code.T195.«s195.085»
noncomputable abbrev x11 : Sec := States.OR.Code.T195.«s195.110»
noncomputable abbrev x12 : Sec := States.OR.Code.T195.«s195.115»
noncomputable abbrev x13 : Sec := States.OR.Code.T195.«s195.120»
noncomputable abbrev x14 : Sec := States.OR.Code.T195.«s195.125»
noncomputable abbrev x15 : Sec := States.OR.Code.T195.«s195.205»
noncomputable abbrev x16 : Sec := States.OR.Code.T195.«s195.210»
noncomputable abbrev x17 : Sec := States.OR.Code.T195.«s195.215»
noncomputable abbrev x18 : Sec := States.OR.Code.T195.«s195.220»
noncomputable abbrev x19 : Sec := States.OR.Code.T195.«s195.225»
noncomputable abbrev x20 : Sec := States.OR.Code.T195.«s195.235»
noncomputable abbrev x21 : Sec := States.OR.Code.T195.«s195.250»
noncomputable abbrev x22 : Sec := States.OR.Code.T195.«s195.253»
noncomputable abbrev x23 : Sec := States.OR.Code.T195.«s195.256»
noncomputable abbrev x24 : Sec := States.OR.Code.T195.«s195.260»
noncomputable abbrev x25 : Sec := States.OR.Code.T195.«s195.300»
noncomputable abbrev x26 : Sec := States.OR.Code.T195.«s195.301»
noncomputable abbrev x27 : Sec := States.OR.Code.T195.«s195.305»
noncomputable abbrev x28 : Sec := States.OR.Code.T195.«s195.308»
noncomputable abbrev x29 : Sec := States.OR.Code.T195.«s195.310»
noncomputable abbrev x30 : Sec := States.OR.Code.T195.«s195.312»
noncomputable abbrev x31 : Sec := States.OR.Code.T195.«s195.314»
noncomputable abbrev x32 : Sec := States.OR.Code.T195.«s195.316»
noncomputable abbrev x33 : Sec := States.OR.Code.T195.«s195.318»
noncomputable abbrev x34 : Sec := States.OR.Code.T195.«s195.320»
noncomputable abbrev x35 : Sec := States.OR.Code.T195.«s195.322»
noncomputable abbrev x36 : Sec := States.OR.Code.T195.«s195.324»
noncomputable abbrev x37 : Sec := States.OR.Code.T195.«s195.326»
noncomputable abbrev x38 : Sec := States.OR.Code.T195.«s195.328»
noncomputable abbrev x39 : Sec := States.OR.Code.T195.«s195.330»
noncomputable abbrev x40 : Sec := States.OR.Code.T195.«s195.332»
noncomputable abbrev x41 : Sec := States.OR.Code.T195.«s195.334»
noncomputable abbrev x42 : Sec := States.OR.Code.T195.«s195.336»
noncomputable abbrev x43 : Sec := States.OR.Code.T195.«s195.500»
noncomputable abbrev x44 : Sec := States.OR.Code.T195.«s195.505»
noncomputable abbrev x45 : Sec := States.OR.Code.T195.«s195.510»
noncomputable abbrev x46 : Sec := States.OR.Code.T195.«s195.515»
noncomputable abbrev x47 : Sec := States.OR.Code.T195.«s195.520»
noncomputable abbrev x48 : Sec := States.OR.Code.T195.«s195.530»
noncomputable abbrev x49 : Sec := States.OR.Code.T195.«s195.850»
noncomputable abbrev x50 : Sec := States.OR.Code.T195.«s195.860»
noncomputable abbrev x51 : Sec := States.OR.Code.T195.«s195.870»
noncomputable abbrev x52 : Sec := States.OR.Code.T195.«s195.900»
noncomputable abbrev x53 : Sec := States.OR.Code.T195.«s195.902»
noncomputable abbrev x54 : Sec := States.OR.Code.T195.«s195.912»

noncomputable def c_s195_020 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.duty, "special districts", "exercise planning responsibilities under approved goals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.duty, "county or metropolitan district", "enter cooperative agreement with service district", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "county or metropolitan district", "enter cooperative agreement with any operating district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.duty, "city, county, metropolitan district", "enter cooperative agreement with service district", [], [], "", "", "within urban growth boundary", [], ""⟩,
        ⟨.permission, "city, county, metropolitan district", "enter cooperative agreement with other district", [], [], "", "", "within urban growth boundary", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.effect, "subsection (2) agreements", "conform to paragraphs (a)-(d), (f), (g)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/a", some 4⟩, [⟨.duty, "parties to agreement", "describe city or county district involvement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/b", some 5⟩, [⟨.duty, "parties to agreement", "describe district responsibilities in comprehensive planning", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/c", some 6⟩, [⟨.duty, "parties to agreement", "establish role and responsibilities for development approval", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/d", some 7⟩, [⟨.duty, "parties to agreement", "establish role and responsibilities for district interests", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/e", some 8⟩, [⟨.duty, "parties to agreement", "specify parties to urban service agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/f", some 9⟩, [⟨.duty, "parties to agreement", "describe metropolitan service district involvement", ["metropolitan district is party"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/g", some 10⟩, [⟨.duty, "parties to agreement", "contain other provisions required by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 11⟩, [⟨.effect, "subsections (2) and (3) agreements", "subject to commission review", [], [], "", "", "", [], ""⟩,
        ⟨.power, "commission", "provide by rule for periodic agreement review", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s195_025 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.duty, "each county", "coordinate county planning activities affecting land uses", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "metropolitan service district", "county review, advisory, and coordinative body", [], [], "", "", "Multnomah, Clackamas, and Washington", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.permission, "counties", "join together with adjacent counties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.duty, "commission", "review petition for regional planning agency", ["51 percent population petitions"], [], "", "", "", [], ""⟩,
        ⟨.duty, "commission", "call election to form agency", ["area forms reasonable planning unit"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "county clerk and commission", "conduct election under ORS chapter 255", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "regional planning agency", "established if majority votes favor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 3⟩, [⟨.permission, "voluntary association", "perform county review and coordination duties", ["ratified by county and cities"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s195_033 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.definition, "affected local government", "city or county with PSU population forecast", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.definition, "affected local government", "county with forecasted city or UGB", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c", some 3⟩, [⟨.definition, "affected local government", "local service district in forecast area", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 4⟩, [], true⟩,
    ⟨⟨x2, "2/a", some 5⟩, [⟨.duty, "center", "issue population forecast for each county", [], ["Multnomah, Clackamas, and Washington"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/b", some 6⟩, [⟨.duty, "center", "issue forecast for non-Metro county portions", [], [], "", "", "Multnomah, Clackamas, and Washington", [], ""⟩], true⟩,
    ⟨⟨x2, "2/c", some 7⟩, [⟨.duty, "center", "issue forecast for non-Metro UGB areas", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 8⟩, [⟨.duty, "local government", "apply current final forecast for plan changes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 9⟩, [⟨.duty, "center", "issue population forecasts at least quadrennially", [], [], "at least once every 4 years", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 10⟩, [], true⟩,
    ⟨⟨x2, "5/a", some 11⟩, [⟨.duty, "center", "consider and incorporate available local data", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5/b", some 12⟩, [⟨.duty, "center", "issue notice to affected governments and requesters", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5/c", some 13⟩, [⟨.duty, "center", "post methodology and data on website", [], [], "when notice is issued", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6", some 14⟩, [⟨.procedure, "population forecast", "forecast population for 50-year period", [], [], "", "50 years", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/a", some 15⟩, [⟨.procedure, "population forecast", "include forecasts for established intervals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/b", some 16⟩, [⟨.procedure, "population forecast", "include established population cohorts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/c", some 17⟩, [⟨.procedure, "population forecast", "segment data by race, ethnicity, disability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/d", some 18⟩, [⟨.procedure, "population forecast", "segregate information for tribal lands populations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "7", some 19⟩, [⟨.right, "public or affected government", "file objections within 45 days", [], [], "within 45 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "7/a", some 20⟩, [⟨.effect, "proposed population forecast", "becomes final", ["no objection received within 45 days"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "7/b", some 21⟩, [⟨.duty, "center", "review objections and issue final forecast", ["objection received within 45 days"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "8", some 22⟩, [⟨.power, "department", "require center to submit forecasting methodology", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "9", some 23⟩, [], false⟩,
    ⟨⟨x2, "9/a", some 24⟩, [⟨.effect, "final population forecast issuance", "not a land use decision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "9/b", some 25⟩, [⟨.effect, "final population forecast issuance", "final decision not subject to appeal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "10", some 26⟩, [⟨.duty, "commission", "adopt rules implementing population forecasting program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "11", some 27⟩, [⟨.appropriation, "commission", "allocate grant funds for forecasting program", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27]⟩

noncomputable def c_s195_036 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.duty, "Metro", "issue population forecast within its boundary", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "forecasted population data", "segmented by race, ethnicity, and disability", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s195_040 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.duty, "county governing body", "report comprehensive plan status to commission", [], [], "annually upon request", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1", some 0⟩, [⟨.procedure, "report", "include comprehensive plans and regulations copies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.procedure, "report", "include compliance progress statement and review", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s195_060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.definition, "district", "meaning in ORS 198.010 plus county service district", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s195_065 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "local governments and districts", "enter into urban service agreements", ["serving UGB area over 2,500"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [⟨.procedure, "urban service agreement", "specify future service providers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [⟨.procedure, "urban service agreement", "set forth functional role of providers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/c", some 3⟩, [⟨.procedure, "urban service agreement", "determine future service area for providers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/d", some 4⟩, [⟨.procedure, "urban service agreement", "assign responsibilities for planning, facilities, management", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/d/A", some 5⟩, [], false⟩,
    ⟨⟨x6, "1/d/B", some 6⟩, [], false⟩,
    ⟨⟨x6, "1/d/C", some 7⟩, [], false⟩,
    ⟨⟨x6, "1/e", some 8⟩, [⟨.procedure, "urban service agreement", "define terms of transitions and mergers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/f", some 9⟩, [⟨.procedure, "urban service agreement", "establish process for review and modification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/a", some 11⟩, [⟨.duty, "each county", "convene service representatives to negotiate agreement", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "each county", "establish two or more subareas inside UGB", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "each county", "notify metropolitan district of agreement meetings", ["service inside metropolitan district"], [], "", "", "", [], ""⟩,
        ⟨.duty, "metropolitan service district", "exercise review, advisory and coordination functions", ["service inside metropolitan district"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b", some 12⟩, [⟨.duty, "county", "consult with recognized community planning organizations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 13⟩, [⟨.effect, "service delivery structure decisions", "not land use decisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 14⟩, [], true⟩,
    ⟨⟨x6, "4/a", some 15⟩, [⟨.definition, "urban services", "sanitary sewers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/b", some 16⟩, [⟨.definition, "urban services", "water", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/c", some 17⟩, [⟨.definition, "urban services", "fire protection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/d", some 18⟩, [⟨.definition, "urban services", "parks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/e", some 19⟩, [⟨.definition, "urban services", "open space", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/f", some 20⟩, [⟨.definition, "urban services", "recreation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/g", some 21⟩, [⟨.definition, "urban services", "streets, roads, and mass transit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 22⟩, [⟨.effect, "agreement structure", "matter of local discretion", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s195_070 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "local governments and districts", "consider listed factors in establishing agreements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x7, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x7, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x7, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x7, "1/f", some 6⟩, [], true⟩,
    ⟨⟨x7, "1/g", some 7⟩, [], true⟩,
    ⟨⟨x7, "1/h", some 8⟩, [], true⟩,
    ⟨⟨x7, "1/i", some 9⟩, [], true⟩,
    ⟨⟨x7, "1/j", some 10⟩, [], true⟩,
    ⟨⟨x7, "2", some 11⟩, [⟨.effect, "extent of factor consideration", "matter of local discretion", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s195_075 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "urban service agreements", "provide for continuing adequate service level", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "urban service agreements", "specify affordable service for remaining portion", ["calls for significant territory reductions"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "local governments and districts", "consider effect on financial and operational integrity", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "urban service agreement", "address listed items", ["provides provider elimination, consolidation, reduction"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x8, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x8, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x8, "2/d", some 5⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s195_080 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.effect, "named statutes", "do not prevent planning or public connections", ["consistent with plans and regulations"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s195_085 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "local governments and districts", "demonstrate compliance with ORS 195.020, 195.065", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.power, "commission", "adjust compliance deadline for differing periodic reviews", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.duty, "parties to 1993 agreement", "demonstrate compliance with ORS 195.065", [], [], "by expiration or second periodic review", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 3⟩, [⟨.exemption, "Area 2 real property", "urban service agreement in effect does not apply", [], [], "", "", "April 1, 2014 agreement", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s195_110 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.definition, "large school district", "district with over 2,500 students enrolled", [], [], "", ">2,500 students", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [], true⟩,
    ⟨⟨x11, "2/a", some 2⟩, [⟨.duty, "city or county", "include school facility plan in comprehensive plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/b", some 3⟩, [⟨.duty, "city or county", "initiate planning activities with school district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 4⟩, [⟨.exemption, "city or county", "subsection (2)(a) requirements do not apply", ["<10 percent of district population"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 5⟩, [⟨.duty, "large school district", "select representative; notify city or county", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "city or county", "provide facilities; set planning activities time", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "representatives", "meet twice yearly; make written summary", [], ["all agree in writing"], "", "at least twice yearly", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5/a", some 7⟩, [⟨.duty, "school facility plan", "cover 10 years; include specified elements", [], [], "", "at least 10 years", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5/a/A", some 8⟩, [], true⟩,
    ⟨⟨x11, "5/a/B", some 9⟩, [], true⟩,
    ⟨⟨x11, "5/a/C", some 10⟩, [], true⟩,
    ⟨⟨x11, "5/a/D", some 11⟩, [], true⟩,
    ⟨⟨x11, "5/a/E", some 12⟩, [], true⟩,
    ⟨⟨x11, "5/a/E/i", some 13⟩, [], true⟩,
    ⟨⟨x11, "5/a/E/ii", some 14⟩, [], true⟩,
    ⟨⟨x11, "5/a/F", some 15⟩, [], true⟩,
    ⟨⟨x11, "5/a/G", some 16⟩, [], true⟩,
    ⟨⟨x11, "5/b", some 17⟩, [⟨.duty, "school facility plan", "include analysis of suitable land needed", [], [], "", "10-year period; inside UGB", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6", some 18⟩, [⟨.duty, "city, county and district", "cooperate to identify land and take actions", ["inadequate supply of suitable land", "10-year period"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "7", some 19⟩, [⟨.duty, "school facility plan", "provide integration of land dedication requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "8", some 20⟩, [], true⟩,
    ⟨⟨x11, "8/a", some 21⟩, [⟨.duty, "large school district", "identify facility needs in plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "8/b", some 22⟩, [⟨.duty, "large school district", "update plan during periodic review or agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "9/a", some 24⟩, [⟨.power, "district school board", "adopt objective school capacity criteria", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "large school district", "confer with cities and counties", [], [], "before adopting criteria", "", "", [], ""⟩,
        ⟨.duty, "affected city or county", "accept adopted capacity criteria as own", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "9/b", some 25⟩, [⟨.duty, "affected city or county", "provide notice to district of plan amendment", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "affected city or county", "implement coordinated process to identify sites", ["large school district requests"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "10", some 26⟩, [⟨.permission, "nonlarge school district", "adopt school facility plan under this section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "11", some 27⟩, [⟨.prohibition, "local government", "use school facility capacity for moratorium", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "12", some 28⟩, [⟨.effect, "this section", "confers no building moratorium power", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "13", some 29⟩, [⟨.permission, "city or county", "deny residential development application", ["school district raises issue", "based on adopted plan", "considered capacity options"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "13/a", some 30⟩, [], true⟩,
    ⟨⟨x11, "13/b", some 31⟩, [], true⟩,
    ⟨⟨x11, "13/c", some 32⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32]⟩

noncomputable def c_s195_115 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.duty, "city and county governing bodies", "work with school personnel on access barriers", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "cities, counties and districts", "develop plan funding barrier-reducing improvements", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s195_120 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "Oregon parks protection is statewide concern", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.duty, "LCDC", "adopt rules and goal amendments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x13, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x13, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x13, "3", some 5⟩, [⟨.duty, "rules and goal amendments", "provide for specified state park uses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/a", some 6⟩, [], true⟩,
    ⟨⟨x13, "3/b", some 7⟩, [], true⟩,
    ⟨⟨x13, "3/c", some 8⟩, [], true⟩,
    ⟨⟨x13, "3/d", some 9⟩, [], true⟩,
    ⟨⟨x13, "3/e", some 10⟩, [], true⟩,
    ⟨⟨x13, "3/f", some 11⟩, [], true⟩,
    ⟨⟨x13, "4", some 12⟩, [⟨.exemption, "local government", "need not adopt ORS 197.732 exception", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 13⟩, [⟨.duty, "local government", "comply with ORS 215.296 provisions", [], [], "", "", "in or adjacent to EFU zone", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s195_125 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.right, "existing uses and facilities", "allowed to continue in all state parks", [], [], "existing on July 25, 1997", "", "", [], ""⟩,
        ⟨.duty, "local government", "approve specified uses using clear criteria", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1", some 0⟩, [⟨.other, "repair and renovation", "subject only to clear objective criteria", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.other, "replacement of existing facilities", "subject only to clear objective criteria", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.other, "minor expansion of facilities", "subject only to clear objective criteria", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s195_205 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.power, "city or district", "annex territory providing an urban service", ["inside UGB", "contained in annexation plan"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x15, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x15, "2", some 3⟩, [⟨.power, "city or district", "submit annexation plan to vote", ["urban service and tax agreements exist"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/a", some 4⟩, [], true⟩,
    ⟨⟨x15, "2/a/A", some 5⟩, [], true⟩,
    ⟨⟨x15, "2/a/B", some 6⟩, [], true⟩,
    ⟨⟨x15, "2/b", some 7⟩, [], true⟩,
    ⟨⟨x15, "3", some 8⟩, [⟨.duty, "governing body of city/district", "hold public hearing on annexation plan", [], [], "prior to adopting plan", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 9⟩, [⟨.duty, "governing body of city/district", "publish notice of hearing weekly twice", [], [], "two successive weeks before hearing", "once each week", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5", some 10⟩, [⟨.duty, "governing body of city/district", "submit plan to electors", ["decides to proceed after hearing"], [], "", "", "", [], ""⟩,
        ⟨.permission, "governing body of city/district", "hold vote at general or special election", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s195_210 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "ballot title statement", "contain general description of proposed boundaries", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "ballot title statement", "exceed 150 words", [], [], "", "<=150 words", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.procedure, "elections officer", "give election notice containing boundary map", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s195_215 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "governing body of city/district", "determine election results from official figures", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "governing body of city", "declare adoption of annexation plan", ["majorities in territory and city approve"], [], "", "", "", [], ""⟩,
        ⟨.duty, "governing body of district", "certify election results to county", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county governing body", "declare adoption of annexation plan", ["majorities in territory and district approve"], [], "", "", "", [], ""⟩,
        ⟨.duty, "approving declaration", "contain legal description of annexed territory", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.effect, "annexation of tracts", "takes effect per adopted plan", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s195_220 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.duty, "annexation plan", "include timing, standards, schedules, and effects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x18, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x18, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x18, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x18, "2", some 6⟩, [⟨.duty, "annexation plan", "be consistent with comprehensive plans", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s195_225 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.duty, "boundary commission", "conduct advisory review of annexation plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.duty, "boundary commission", "disapprove noncompliant annexation plan by order", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "order of boundary commission", "describe noncompliance reasons with particularity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.power, "governing body of city/district", "amend and resubmit disapproved annexation plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 3⟩, [⟨.duty, "annexation plan", "be submitted to electors after review", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "5", some 4⟩, [⟨.exemption, "annexations in approved plan", "boundary commission approval not required", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6", some 5⟩, [⟨.duty, "city or district", "submit approved plan and proclamation", [], [], "", "", "boundary commission and county officials", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s195_235 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.effect, "ORS 195.205 to 195.225", "does not prohibit other annexation methods", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s195_250 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [], true⟩,
    ⟨⟨x21, "1", some 0⟩, [⟨.definition, "further review area", "land where site review should occur", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.definition, "landslide", "detached moving soil, rock or debris", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.definition, "rapidly moving landslide", "landslide difficult for people to escape", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s195_253 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [], true⟩,
    ⟨⟨x22, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "responsibility for landslide hazards is shared", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.purpose, "Legislative Assembly", "regulation restricted to reducing injury/death risk", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [⟨.effect, "ORS 195.250 to 195.260", "controlling state policy for rapidly moving landslides", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s195_256 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.purpose, "Legislative Assembly", "findings regarding rapidly moving landslide risks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1", some 0⟩, [], true⟩,
    ⟨⟨x23, "2", some 1⟩, [], true⟩,
    ⟨⟨x23, "3", some 2⟩, [], true⟩,
    ⟨⟨x23, "4", some 3⟩, [], true⟩,
    ⟨⟨x23, "4/a", some 4⟩, [], true⟩,
    ⟨⟨x23, "4/b", some 5⟩, [], true⟩,
    ⟨⟨x23, "4/c", some 6⟩, [], true⟩,
    ⟨⟨x23, "4/d", some 7⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s195_260 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [], true⟩,
    ⟨⟨x24, "1/a", some 1⟩, [⟨.duty, "local government", "protect public during emergencies per ORS 401.032", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/b", some 2⟩, [⟨.power, "local government", "require geotechnical report; provide coordinated review", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/c", some 3⟩, [⟨.duty, "local government", "regulate siting of human occupancy structures", [], ["ORS 455.310 and 455.315 exemptions"], "", "", "", [], ""⟩,
        ⟨.duty, "local government", "retain responsibility; not delegate decisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/d", some 4⟩, [⟨.power, "local government", "deny building permit request", ["geotechnical report shows parcel unsafe"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/e", some 5⟩, [⟨.duty, "local government", "maintain public record of geotechnical reports", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 6⟩, [], true⟩,
    ⟨⟨x24, "2/a", some 7⟩, [⟨.duty, "landowner", "sign and record statement waiving actions", ["allowed permit under subsection (1)(c)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/b", some 8⟩, [⟨.duty, "landowner", "record nonrevocable deed restriction waiving actions", ["allowed permit under subsection (1)(c)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 9⟩, [⟨.exemption, "risk from post-1999 construction", "ORS 527.710 (10) restrictions inapplicable", [], [], "on or after October 23, 1999", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "4", some 10⟩, [], true⟩,
    ⟨⟨x24, "4/a", some 11⟩, [], true⟩,
    ⟨⟨x24, "4/a/A", some 12⟩, [⟨.duty, "DOGAMI", "identify and map further review areas", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "4/a/B", some 13⟩, [⟨.duty, "DOGAMI", "provide public education regarding landslide hazards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "4/b", some 14⟩, [⟨.duty, "State Forestry Department", "regulate forest operations; assist siting reviews", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "4/c", some 15⟩, [⟨.power, "LCDC", "assist local governments with siting rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "4/d", some 16⟩, [⟨.duty, "ODOT", "provide warnings to motorists during risks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "4/e", some 17⟩, [⟨.duty, "OEM", "coordinate resources for landslide-related emergencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "5", some 18⟩, [⟨.duty, "state or local agency", "adopt landslide rules conforming to statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "6", some 19⟩, [⟨.prohibition, "state or local agency", "limit land use outside review areas", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "7", some 20⟩, [⟨.prohibition, "state agency", "adopt criteria more restrictive than local", [], ["ORS 527.710", "ocean and coastal goals"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s195_300 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [], true⟩,
    ⟨⟨x25, "1", some 0⟩, [⟨.definition, "Acquisition date", "date described in ORS 195.328", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [], true⟩,
    ⟨⟨x25, "2/a", some 2⟩, [⟨.definition, "Claim", "written demand filed under pre-2007 ORS 195.305", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/b", some 3⟩, [⟨.definition, "Claim", "written demand filed under ORS 195.305-195.314", [], [], "on or after December 6, 2007", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 4⟩, [⟨.definition, "Enacted", "enacted, adopted or amended", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4", some 5⟩, [⟨.definition, "Fair market value", "value of property determined under ORS 195.332", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "5", some 6⟩, [⟨.definition, "Farming practice", "meaning given in ORS 30.930", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "6", some 7⟩, [], true⟩,
    ⟨⟨x25, "6/a", some 8⟩, [⟨.definition, "Federal law", "statute, regulation, order, decree or federal policy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "6/b", some 9⟩, [⟨.definition, "Federal law", "requirement in plan or rule by compact", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "6/c", some 10⟩, [⟨.definition, "Federal law", "requirement in permit under federal statute or regulation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "7", some 11⟩, [⟨.definition, "File", "submit a document to a public entity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "8", some 12⟩, [⟨.definition, "Forest practice", "meaning given in ORS 527.620", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "9", some 13⟩, [⟨.definition, "Ground water restricted area", "critical or limited ground water area designated", [], [], "before December 6, 2007", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "10", some 14⟩, [], true⟩,
    ⟨⟨x25, "10/a", some 15⟩, [⟨.definition, "High-value farmland", "ORS 215.710 farmland in EFU or mixed zone", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "10/b", some 16⟩, [⟨.definition, "High-value farmland", "predominant Class III or IV soils listed", [], [], "", "", "west of U.S. Highway 101", [], ""⟩], true⟩,
    ⟨⟨x25, "10/b/A", some 17⟩, [⟨.definition, "High-value farmland", "Ettersburg Silt Loam or Croftland Silty Clay Loam", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "10/b/B", some 18⟩, [⟨.definition, "High-value farmland", "Klooqueth Silty Clay Loam or Winchuck Silt Loam", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "10/b/C", some 19⟩, [⟨.definition, "High-value farmland", "Huffling Silty Clay Loam", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "10/c", some 20⟩, [], true⟩,
    ⟨⟨x25, "10/c/A", some 21⟩, [⟨.definition, "High-value farmland", "EFU or mixed land under irrigation water permit", [], [], "on June 28, 2007", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "10/c/B", some 22⟩, [⟨.definition, "High-value farmland", "EFU or mixed land in ORS 540.505 district", [], [], "on June 28, 2007", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "10/c/C", some 23⟩, [⟨.definition, "High-value farmland", "EFU or mixed land in diking district", [], [], "on June 28, 2007", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "10/d", some 24⟩, [⟨.definition, "High-value farmland", "land containing at least five acres wine grapes", [], [], "", ">= 5 acres", "", [], ""⟩], true⟩,
    ⟨⟨x25, "10/e", some 25⟩, [], true⟩,
    ⟨⟨x25, "10/e/A", some 26⟩, [⟨.definition, "High-value farmland", "specified elevation, aspect, slope in Southern Oregon AVA", [], [], "", "", "27 C.F.R. 9.179", [], ""⟩], true⟩,
    ⟨⟨x25, "10/e/B", some 27⟩, [⟨.definition, "High-value farmland", "specified elevation, aspect, slope in Umpqua Valley AVA", [], [], "", "", "27 C.F.R. 9.89", [], ""⟩], true⟩,
    ⟨⟨x25, "10/e/C", some 28⟩, [⟨.definition, "High-value farmland", "specified elevation, aspect, slope in Willamette Valley AVA", [], [], "", "", "27 C.F.R. 9.90", [], ""⟩], true⟩,
    ⟨⟨x25, "10/f", some 29⟩, [], true⟩,
    ⟨⟨x25, "10/f/A", some 30⟩, [⟨.definition, "High-value farmland", "specified elevation, aspect, slope in Columbia Gorge AVA", [], [], "", "", "27 C.F.R. 9.178", [], ""⟩], true⟩,
    ⟨⟨x25, "10/f/B", some 31⟩, [⟨.definition, "High-value farmland", "specified elevation, aspect, slope in Rogue Valley AVA", [], [], "", "", "27 C.F.R. 9.132", [], ""⟩], true⟩,
    ⟨⟨x25, "10/f/C", some 32⟩, [⟨.definition, "High-value farmland", "specified elevation, aspect, slope in Columbia Valley AVA", [], [], "", "", "27 C.F.R. 9.74", [], ""⟩], true⟩,
    ⟨⟨x25, "10/f/D", some 33⟩, [⟨.definition, "High-value farmland", "specified elevation, aspect, slope in Walla Walla Valley", [], [], "", "", "27 C.F.R. 9.91", [], ""⟩], true⟩,
    ⟨⟨x25, "10/f/E", some 34⟩, [⟨.definition, "High-value farmland", "specified elevation, aspect, slope in Snake River Valley", [], [], "", "", "27 C.F.R. 9.208", [], ""⟩], true⟩,
    ⟨⟨x25, "11", some 35⟩, [], true⟩,
    ⟨⟨x25, "11/a", some 36⟩, [⟨.definition, "High-value forestland", "forest/mixed land producing >120 cu ft/acre/year", [], [], "", "", "western Oregon", [], ""⟩], true⟩,
    ⟨⟨x25, "11/b", some 37⟩, [⟨.definition, "High-value forestland", "forest/mixed land producing >85 cu ft/acre/year", [], [], "", "", "eastern Oregon", [], ""⟩], true⟩,
    ⟨⟨x25, "12", some 38⟩, [⟨.definition, "Home site approval", "approval of subdivision, partition or dwelling establishment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "13", some 39⟩, [], true⟩,
    ⟨⟨x25, "13/a", some 40⟩, [⟨.definition, "Just compensation", "relief under 2007-2010 session laws for regulations", [], [], "enacted on or before 2007-01-01", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "13/b", some 41⟩, [⟨.definition, "Just compensation", "relief under ORS 195.310 to 195.314", ["regulations enacted after January 1, 2007"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "14", some 42⟩, [], true⟩,
    ⟨⟨x25, "14/a", some 43⟩, [⟨.definition, "Land use regulation", "statute establishing minimum lot or parcel size", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "14/b", some 44⟩, [⟨.definition, "Land use regulation", "statute restricting residential use of private property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "14/c", some 45⟩, [⟨.definition, "Land use regulation", "city plan or ordinance restricting residential use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "14/d", some 46⟩, [⟨.definition, "Land use regulation", "county plan or ordinance restricting residential use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "14/e", some 47⟩, [], true⟩,
    ⟨⟨x25, "14/e/A", some 48⟩, [⟨.definition, "Land use regulation", "Oregon Forest Practices Act provision", [], [], "enacted on or after 2010-01-01", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "14/e/B", some 49⟩, [⟨.definition, "Land use regulation", "State Board of Forestry administrative rule", [], [], "enacted on or after 2010-01-01", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "14/e/C", some 50⟩, [⟨.definition, "Land use regulation", "other law or rule regulating forest practice", [], [], "enacted on or after 2010-01-01", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "14/f", some 51⟩, [⟨.definition, "Land use regulation", "ORS 561.191, ORS 568.900-568.933 or implementing rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "14/g", some 52⟩, [⟨.definition, "Land use regulation", "administrative rule or goal of LCDC", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "14/h", some 53⟩, [⟨.definition, "Land use regulation", "Metro functional plan restricting residential use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "15", some 54⟩, [⟨.definition, "Lawfully established unit of land", "meaning given in ORS 92.010", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "16", some 55⟩, [⟨.definition, "Lot", "meaning given in ORS 92.010", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "17", some 56⟩, [⟨.definition, "Measure 37 permit", "final local decision authorizing development under waiver", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "18", some 57⟩, [], true⟩,
    ⟨⟨x25, "18/a", some 58⟩, [⟨.definition, "Owner", "owner of fee title in deed records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "18/b", some 59⟩, [⟨.definition, "Owner", "purchaser under recorded land sale contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "18/c", some 60⟩, [⟨.definition, "Owner", "settlor of revocable trust, or trustee if irrevocable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "19", some 61⟩, [⟨.definition, "Parcel", "meaning given in ORS 92.010", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "20", some 62⟩, [⟨.definition, "Property", "claimed private real property and contiguous owned property", [], ["federal, tribal or public body land"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "21", some 63⟩, [⟨.definition, "Protection of public health and safety", "governmental authorization reducing risk of disaster or threat", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "22", some 64⟩, [⟨.definition, "Public entity", "the state, Metro, county or city", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "23", some 65⟩, [⟨.definition, "Waive or waiver", "action modifying or not applying land use regulation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "24", some 66⟩, [⟨.definition, "Zoned for residential use", "zoning with primary purpose single-unit residential use", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56, some 57, some 58, some 59, some 60, some 61, some 62, some 63, some 64, some 65, some 66]⟩

noncomputable def c_s195_301 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [], true⟩,
    ⟨⟨x26, "1/a", some 1⟩, [⟨.purpose, "Legislative Assembly", "find land use regulations burden property owners", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/b", some 2⟩, [⟨.purpose, "Legislative Assembly", "find necessary to amend statutes for just compensation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 3⟩, [⟨.purpose, "Legislative Assembly", "modify Ballot Measure 37 while retaining protections", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s195_305 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.right, "owner of property", "just compensation from enacting public entity", ["land use regulation reduces fair market value"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.effect, "just compensation", "based on reduction in fair market value", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 2⟩, [⟨.exemption, "land use regulation", "ORS 195.305(1) compensation does not apply", ["enacted prior to claimant's acquisition date"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3/a", some 3⟩, [⟨.exemption, "land use regulation", "ORS 195.305(1) does not apply", ["restricts common law public nuisance"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3/b", some 4⟩, [⟨.exemption, "land use regulation", "ORS 195.305(1) does not apply", ["protects public health and safety"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3/c", some 5⟩, [⟨.exemption, "land use regulation", "ORS 195.305(1) does not apply", ["required to comply with federal law"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3/d", some 6⟩, [⟨.exemption, "land use regulation", "ORS 195.305(1) does not apply", ["restricts pornography or nude dancing"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3/e", some 7⟩, [⟨.exemption, "land use regulation", "ORS 195.305(1) does not apply", ["rezones industrial for urban growth boundary"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3/f", some 8⟩, [⟨.exemption, "land use regulation", "ORS 195.305(1) does not apply", ["rezones land within urban growth boundary industrial"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4/a", some 10⟩, [⟨.procedure, "public entity or court", "construe subsection (3)(a) narrowly", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4/b", some 11⟩, [⟨.effect, "subsection (3)(b)", "inapplicable to post-2007 farm/forest regulation", [], ["primary purpose protects human health/safety"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4/c", some 12⟩, [⟨.effect, "subsection (3)(c)", "inapplicable to post-2007 farm/forest regulation", [], ["enacting entity lacks federal discretion"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "5", some 13⟩, [⟨.power, "public entity", "adopt or apply claim processing procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "6", some 14⟩, [⟨.duty, "enacting public entity", "provide just compensation under ORS 195.310-195.336", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "7", some 15⟩, [⟨.effect, "public entity compensation decisions", "are not land use decisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "8", some 16⟩, [⟨.effect, "statutory remedies", "in addition to constitutional remedies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "9", some 17⟩, [⟨.effect, "remaining portions of section", "remain in full force if portions invalid", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s195_308 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [], true⟩,
    ⟨⟨x28, "1", some 0⟩, [⟨.exemption, "specified statutes and implementing rules", "ORS 195.305(1) compensation not due", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [], true⟩,
    ⟨⟨x28, "2/a", some 2⟩, [⟨.exemption, "Board of Forestry rule", "ORS 195.305(1) compensation not due", ["part of ORS 527.711 package"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/b", some 3⟩, [⟨.exemption, "Board of Forestry rule", "ORS 195.305(1) compensation not due", ["adopted after considering adaptive management reports"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s195_310 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.permission, "person", "file claim for just compensation", ["post-2007 regulation reduces fair market value"], [], "after June 28, 2007", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/a", some 1⟩, [⟨.duty, "claimant", "be owner and obtain written consent from owners", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/b", some 2⟩, [⟨.procedure, "claimant", "desired use must be residential, farming, forest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/c", some 3⟩, [⟨.procedure, "claimant", "desired use restricted by post-2007 regulation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/d", some 4⟩, [⟨.procedure, "claimant", "fair market value reduced by post-2007 regulation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 5⟩, [⟨.effect, "reduction in fair market value", "formula = value decrease plus interest", [], [], "", "max $5000 claim preparation costs", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/a", some 6⟩, [⟨.duty, "appraisal", "be prepared by certified or registered person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/b", some 7⟩, [⟨.duty, "appraisal", "comply with Uniform Standards of Professional Appraisal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/c", some 8⟩, [⟨.duty, "appraisal", "determine highest and best use at enactment", [], ["claim based on ORS 195.300(14)(e)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 9⟩, [⟨.prohibition, "public entity", "grant relief", ["highest and best use was not restricted"], ["claim based on ORS 195.300(14)(e)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 10⟩, [], false⟩,
    ⟨⟨x29, "4/a", some 11⟩, [⟨.effect, "reduction in fair market value", "reduction on filing date for unit of land", [], [], "", "", "ORS 195.300(14)(e) claims", [], ""⟩], true⟩,
    ⟨⟨x29, "4/b", some 12⟩, [], true⟩,
    ⟨⟨x29, "4/b/A", some 13⟩, [⟨.procedure, "owner", "support reduction under subsection (2)", [], [], "", "", "ORS 195.300(14)(e) claims", [], ""⟩], true⟩,
    ⟨⟨x29, "4/b/B", some 14⟩, [⟨.procedure, "owner", "support reduction by timber appraisals", [], [], "", "", "ORS 195.300(14)(e) claims", [], ""⟩], true⟩,
    ⟨⟨x29, "5", some 15⟩, [], true⟩,
    ⟨⟨x29, "5/a", some 16⟩, [⟨.duty, "Metro, city or county", "compensate claimant for reduced value", [], ["authorizes use under subsection (5)(b)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "5/b", some 17⟩, [⟨.duty, "Metro, city or county", "authorize restricted use without regulation", [], ["compensates claimant under subsection (5)(a)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "6", some 18⟩, [], true⟩,
    ⟨⟨x29, "6/a", some 19⟩, [⟨.duty, "responsible state agency or DAS", "compensate claimant for reduced value", [], ["authorizes use under subsection (6)(b)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "6/b", some 20⟩, [⟨.duty, "responsible state agency or DAS", "authorize restricted use without regulation", [], ["compensates claimant under subsection (6)(a)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "7", some 21⟩, [⟨.effect, "authorized use", "legal status of lawful nonconforming use", [], [], "", "", "", [], ""⟩,
        ⟨.right, "claimant", "carry out authorized use", [], [], "", "", "", [], ""⟩,
        ⟨.power, "public entity", "waive only regulations enacted by that entity", [], [], "", "", "", [], ""⟩,
        ⟨.right, "claimant", "continue lawfully established authorized use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "8", some 22⟩, [⟨.right, "subsequent owner", "use authorization granted under (5)(b) or (6)(b)", [], [], "", "", "ORS 195.300(14)(e) claims", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s195_312 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.duty, "person filing claim", "file claim in manner provided by section", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "owners", "sign claim or provide signed consent", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "claimant", "file multiple claims per property and regulation", [], ["provided in subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [], true⟩,
    ⟨⟨x30, "2/a", some 2⟩, [⟨.procedure, "owner", "file claim only for lawfully established unit", [], [], "", "", "ORS 195.300(14)(e) claims", [], ""⟩], true⟩,
    ⟨⟨x30, "2/b", some 3⟩, [⟨.permission, "owner", "file separate claims for different units", [], [], "", "", "ORS 195.300(14)(e) claims", [], ""⟩], true⟩,
    ⟨⟨x30, "2/c", some 4⟩, [⟨.prohibition, "owner", "file multiple claims for same unit", [], [], "", "", "ORS 195.300(14)(e) claims", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 5⟩, [⟨.duty, "person filing claim", "file with enacting public entity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4", some 6⟩, [⟨.power, "Metro, cities, counties and DLCD", "impose review fee not exceeding actual cost", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "5", some 7⟩, [⟨.duty, "person filing claim", "file claim within five years of enactment", [], [], "within 5 years of enactment", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "6", some 8⟩, [⟨.duty, "public entity", "issue final determination within 180 days", [], [], "within 180 days of complete claim", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "7", some 9⟩, [⟨.duty, "claimant", "file with DLCD or local administrative office", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "8", some 10⟩, [], true⟩,
    ⟨⟨x30, "8/a", some 11⟩, [⟨.duty, "claim", "include name and address of each owner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "8/b", some 12⟩, [⟨.duty, "claim", "include tax lot, township, range, section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "8/c", some 13⟩, [⟨.duty, "claim", "include evidence of claimant's acquisition date", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "8/d", some 14⟩, [⟨.duty, "claim", "include citation to restricting land use regulation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "8/e", some 15⟩, [⟨.duty, "claim", "include description of desired restricted use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "8/f", some 16⟩, [⟨.duty, "claim", "include compliant appraisal of the property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "9", some 17⟩, [⟨.duty, "claimant", "include review fee imposed under subsection (4)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "10", some 18⟩, [⟨.duty, "public entity", "review claim for compliance", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "public entity", "notify claimant in writing of missing items", ["claim incomplete"], [], "within 60 days of receipt", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "10/a", some 19⟩, [⟨.effect, "claim", "complete upon receipt of missing information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "10/b", some 20⟩, [⟨.effect, "claim", "complete upon partial info and written notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "10/c", some 21⟩, [⟨.effect, "claim", "complete upon notice no info will be provided", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "11", some 22⟩, [⟨.effect, "claim", "deemed complete when filed", ["entity fails to notify within 60 days"], [], "within 60 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "12", some 23⟩, [⟨.effect, "claim", "deemed withdrawn", ["claimant fails to comply after notice"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23]⟩

noncomputable def c_s195_314 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [], true⟩,
    ⟨⟨x31, "1/a", some 1⟩, [⟨.duty, "public entity", "provide notice of claim to owners identified", [], [], "at least 30 days before", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/b", some 2⟩, [⟨.duty, "public entity", "provide notice to persons in ORS 197.797(2)", [], [], "at least 30 days before", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/c", some 3⟩, [⟨.duty, "public entity", "provide notice to Land Conservation Department", [], ["claim filed with department"], "at least 30 days before", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/d", some 4⟩, [⟨.duty, "public entity", "provide notice of claim to Metro", ["property within Metro urban growth boundary"], [], "at least 30 days before", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/e", some 5⟩, [⟨.duty, "public entity", "provide notice of claim to county", [], ["claim filed with county"], "at least 30 days before", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/f", some 6⟩, [⟨.duty, "public entity", "provide notice of claim to city", ["property within city boundary or planning area"], [], "at least 30 days before", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 7⟩, [], true⟩,
    ⟨⟨x31, "2/a", some 8⟩, [⟨.duty, "public entity", "describe claim and state hearing and deadline", [], [], "", "", "notice required under subsection (1)", [], ""⟩], true⟩,
    ⟨⟨x31, "2/b", some 9⟩, [⟨.duty, "public entity", "state judicial review limited to submitted evidence", [], [], "", "", "notice required under subsection (1)", [], ""⟩], true⟩,
    ⟨⟨x31, "2/c", some 10⟩, [⟨.duty, "public entity", "state judicial review requires specific issues raised", [], [], "", "", "notice required under subsection (1)", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 11⟩, [], true⟩,
    ⟨⟨x31, "3/a", some 12⟩, [⟨.procedure, "claim participant", "submit written evidence before hearing close", [], ["subsection (4)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3/b", some 13⟩, [⟨.procedure, "claim participant", "submit written evidence by notice date", ["public hearing not held"], ["subsection (4)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "4", some 14⟩, [⟨.right, "claimant", "request additional time for written response", [], [], "before close of testimony or deadline", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "5", some 15⟩, [⟨.duty, "public entity", "make record on review available to public", [], [], "before close of record", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "6", some 16⟩, [⟨.duty, "public entity", "mail final determination copy to participants", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "public entity", "forward memorandum of determination to county", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county", "record memorandum in deed records", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s195_316 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.duty, "county", "give notice of Measure 37 permit", [], [], "", "", "property outside urban growth boundary", [], ""⟩], true⟩,
    ⟨⟨x32, "1", some 0⟩, [⟨.duty, "county", "give notice to county assessor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [⟨.duty, "county", "give notice to water supplier district/municipality", ["water source within half mile"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3", some 2⟩, [⟨.duty, "county", "give notice to specified state departments", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s195_318 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [⟨.right, "person adversely affected", "obtain judicial review of final determination", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "person adversely affected", "commence state agency review in property's county", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "transfer proceedings to another county with jurisdiction", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "public entity final determination", "is not a land use decision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [], true⟩,
    ⟨⟨x33, "2/a", some 2⟩, [⟨.definition, "adversely affected", "property owner subject to final determination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2/b", some 3⟩, [⟨.definition, "adversely affected", "person timely submitting evidence or comments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 4⟩, [], true⟩,
    ⟨⟨x33, "3/a", some 5⟩, [⟨.effect, "judicial review", "limited to evidence in record at determination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3/b", some 6⟩, [⟨.effect, "judicial review", "available only for issues raised with specificity", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s195_320 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.duty, "Governor", "appoint Compensation and Conservation Ombudsman", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [], true⟩,
    ⟨⟨x34, "2/a", some 2⟩, [⟨.duty, "individual appointed", "be qualified to analyze planning and valuation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/b", some 3⟩, [⟨.duty, "individual appointed", "be qualified to facilitate dispute resolution", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s195_322 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.power, "ombudsman", "review proposed claim to ensure completeness", ["requested by intending claimant"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [⟨.power, "ombudsman", "facilitate resolution of claim issues", ["requested by claimant or reviewing entity"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s195_324 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [⟨.prohibition, "owner", "receive relief for pre-application land regulation", ["plan or UGB amendment approved"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 1⟩, [⟨.prohibition, "owner", "receive relief for pre-petition land regulation", ["city annexation petition approved"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s195_326 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [⟨.power, "certified or registered appraiser", "carry out statutory appraisals", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Land Conservation and Development", "retain persons to review appraisals", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s195_328 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [⟨.effect, "claimant acquisition date", "date owner per county deed records", [], ["provided in this section"], "", "", "", [], ""⟩,
        ⟨.effect, "claimant acquisition date", "earliest acquisition date among multiple claimants", ["multiple claimants with different dates"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [⟨.effect, "surviving spouse acquisition date", "later of marriage date or spouse acquisition", [], [], "", "", "", [], ""⟩,
        ⟨.right, "claimant or surviving spouse", "disclaim statutory relief via ORS 105 procedure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3", some 2⟩, [], true⟩,
    ⟨⟨x38, "3/a", some 3⟩, [⟨.effect, "claimant acquisition date", "unaffected by conveyance", ["reacquired within 10 days"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3/b", some 4⟩, [⟨.effect, "claimant acquisition date", "date of reacquisition", ["reacquired more than 10 days later"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "4", some 5⟩, [⟨.prohibition, "default judgment after Dec 2 2004", "alter claimant acquisition date", [], ["acquisition date after Dec 2 2004"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s195_330 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "", none⟩, [⟨.effect, "document", "filed on date received by public entity", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s195_332 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "", none⟩, [⟨.definition, "fair market value of property", "cash price between unforced buyer and seller", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "fair market value of property", "is actual value with all adaptations", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "fair market value of property", "excludes prospective, speculative or possible future value", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s195_334 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "", none⟩, [⟨.effect, "invalid statutory part", "does not affect remaining parts", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s195_336 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "1", some 0⟩, [⟨.establishment, "State Treasury", "Compensation and Conservation Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Department of Land Conservation and Development", "credit interest and designated moneys to fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2", some 1⟩, [⟨.appropriation, "Department of Land Conservation and Development", "continuously appropriates fund for claims and ombudsman", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s195_500 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "", none⟩, [], true⟩,
    ⟨⟨x43, "1", some 0⟩, [⟨.duty, "municipalities and counties", "develop camping policy recognizing social problem", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2", some 1⟩, [⟨.duty, "municipalities and counties", "implement policy ensuring humane removal", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s195_505 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "1", some 0⟩, [⟨.effect, "removal policy", "conform to section provisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "2", some 1⟩, [⟨.definition, "personal property", "item reasonably identifiable to individual with value", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "3", some 2⟩, [⟨.duty, "law enforcement officials", "post written notice at camping site entrances", [], ["subsection (9)"], "at least 72 hours before", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "4/a", some 4⟩, [⟨.duty, "law enforcement officials", "inform local social services agency of notice", [], [], "when 72-hour notice posted", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "4/b", some 5⟩, [⟨.permission, "local agency", "arrange outreach workers to assess assistance needs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "5/a", some 7⟩, [⟨.duty, "law enforcement/agency/outreach", "receive unclaimed personal property after removal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "5/b", some 8⟩, [], true⟩,
    ⟨⟨x44, "5/b/A", some 9⟩, [⟨.duty, "custodian of property", "store removed property in same community", [], [], "", "", "counties other than Multnomah", [], ""⟩], true⟩,
    ⟨⟨x44, "5/b/B", some 10⟩, [⟨.duty, "custodian of property", "store property within six blocks of transit", [], [], "", "", "Multnomah County", [], ""⟩], true⟩,
    ⟨⟨x44, "5/c", some 11⟩, [⟨.permission, "custodian of property", "immediately discard items without value or insanitary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "5/d", some 12⟩, [⟨.duty, "custodian of property", "give weapons, contraband or evidence to police", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "6", some 13⟩, [], true⟩,
    ⟨⟨x44, "6/a", some 14⟩, [⟨.duty, "law enforcement officials", "state storage location in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "6/b", some 15⟩, [⟨.duty, "law enforcement officials", "state phone number for storage info in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "6/c", some 16⟩, [⟨.duty, "law enforcement officials", "state agency contact info in notice", ["permanent location undetermined"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "7/a", some 18⟩, [⟨.duty, "custodian of property", "store unclaimed property orderly by individual", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "7/b", some 19⟩, [⟨.duty, "custodian of property", "store property reasonably available for 30 days", [], [], "", "30 days", "", [], ""⟩,
        ⟨.permission, "custodian of property", "dispose of or donate unclaimed property", [], [], "after 30 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "8", some 20⟩, [⟨.permission, "officials and outreach workers", "meet to assess notice and removal policy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "9/a", some 22⟩, [], true⟩,
    ⟨⟨x44, "9/a/A", some 23⟩, [⟨.exemption, "law enforcement officials", "72-hour notice requirement", ["reasonable belief of other illegal activities"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "9/a/B", some 24⟩, [⟨.exemption, "law enforcement officials", "72-hour notice requirement", ["exceptional emergency at camping site"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "9/b", some 25⟩, [⟨.power, "law enforcement officials", "post written notice 24 hours before removal", ["short-notice funeral at cemetery"], [], "at least 24 hours before", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "10", some 26⟩, [⟨.prohibition, "authorized person", "issue unlawful camping citation near notice", [], [], "within two hours of notice; within 200 feet", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "11", some 27⟩, [⟨.effect, "more protective local law", "preempts contrary provisions of this section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 5, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 18, some 19, some 20, some 22, some 23, some 24, some 25, some 26, some 27]⟩

noncomputable def c_s195_510 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "", none⟩, [], true⟩,
    ⟨⟨x45, "1", some 0⟩, [⟨.definition, "camping site", "excludes day use recreational public property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "2", some 1⟩, [⟨.definition, "camping site", "excludes designated campground under municipal agreement", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s195_515 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "1", some 0⟩, [⟨.power, "Department of Transportation", "enter intergovernmental property removal agreement with large city", [], [], "", "population 500,000 or more", "", [], ""⟩,
        ⟨.duty, "city", "prioritize personal property removal within highway right-of-way", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2", some 1⟩, [⟨.power, "parties to agreement", "provide alternative property removal and storage rules", [], ["ORS 377.650, 377.653, 377.655"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "3", some 2⟩, [], true⟩,
    ⟨⟨x46, "3/a", some 3⟩, [], true⟩,
    ⟨⟨x46, "3/a/A", some 4⟩, [⟨.duty, "parties to agreement", "require durable notice posted within 30 feet", [], [], "", "", "intergovernmental agreement", [], ""⟩], true⟩,
    ⟨⟨x46, "3/a/B", some 5⟩, [⟨.duty, "parties to agreement", "require notice dates of beginning and removal", [], [], "", "", "intergovernmental agreement", [], ""⟩], true⟩,
    ⟨⟨x46, "3/a/C", some 6⟩, [], true⟩,
    ⟨⟨x46, "3/a/C/i", some 7⟩, [⟨.duty, "parties to agreement", "require notice description of property access", [], [], "", "", "intergovernmental agreement", [], ""⟩], true⟩,
    ⟨⟨x46, "3/a/C/ii", some 8⟩, [⟨.duty, "parties to agreement", "require notice description of storage length", [], [], "", "", "intergovernmental agreement", [], ""⟩], true⟩,
    ⟨⟨x46, "3/b", some 9⟩, [⟨.duty, "parties to agreement", "require notice expiration after 10 days", [], [], "", "", "intergovernmental agreement", [], ""⟩], true⟩,
    ⟨⟨x46, "3/c", some 10⟩, [⟨.duty, "parties to agreement", "include severe weather protocol halting removal", [], [], "", "", "intergovernmental agreement", [], ""⟩], true⟩,
    ⟨⟨x46, "3/d", some 11⟩, [⟨.duty, "parties to agreement", "include inventorying and storage provisions", [], [], "", "", "intergovernmental agreement", [], ""⟩], true⟩,
    ⟨⟨x46, "3/e", some 12⟩, [⟨.duty, "parties to agreement", "include unclaimed property relinquishment provisions", [], [], "", "", "intergovernmental agreement", [], ""⟩], true⟩,
    ⟨⟨x46, "3/f", some 13⟩, [⟨.duty, "parties to agreement", "include impact reduction service provisions", [], [], "", "", "intergovernmental agreement", [], ""⟩], true⟩,
    ⟨⟨x46, "3/g", some 14⟩, [⟨.duty, "parties to agreement", "allow department performance if city fails", [], [], "", "", "intergovernmental agreement", [], ""⟩], true⟩,
    ⟨⟨x46, "4", some 15⟩, [], true⟩,
    ⟨⟨x46, "4/a", some 16⟩, [⟨.exemption, "city or department", "72-hour notice requirement", ["belief of illegal activities other camping"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "4/b", some 17⟩, [⟨.exemption, "city or department", "72-hour notice requirement", ["exceptional emergency"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "4/c", some 18⟩, [⟨.exemption, "city or department", "72-hour notice requirement", ["immediate danger to life or safety"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "5", some 19⟩, [⟨.duty, "city", "invite public comment on proposed agreement", [], [], "before adopting agreement or changes", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s195_520 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "1", some 0⟩, [⟨.power, "political subdivision", "allow overnight vehicular camping on entity property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "2", some 1⟩, [⟨.power, "political subdivision", "impose reasonable conditions including vehicle maximums", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "3", some 2⟩, [⟨.duty, "entities providing camping", "provide access to sanitary facilities", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s195_530 : Coverage :=
  ⟨x48, [
    ⟨⟨x48, "1", some 0⟩, [], true⟩,
    ⟨⟨x48, "1/a", some 1⟩, [⟨.definition, "city or county law", "excludes camp removal policies under ORS 195", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "1/b/A", some 3⟩, [⟨.definition, "keeping warm and dry", "using necessary survival measures outdoors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "1/b/B", some 4⟩, [⟨.definition, "keeping warm and dry", "excludes measures involving fire or flame", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "1/c", some 5⟩, [⟨.definition, "public property", "meaning given in ORS 131.705", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "2", some 6⟩, [⟨.duty, "city or county", "enact objectively reasonable outdoor regulations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "3", some 7⟩, [⟨.effect, "lack of objective reasonableness", "affirmative defense to outdoor regulation charge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "4", some 8⟩, [⟨.right, "person experiencing homelessness", "bring suit for injunctive or declaratory relief", [], [], "", "", "circuit court", [], ""⟩], true⟩,
    ⟨⟨x48, "5", some 9⟩, [⟨.procedure, "court", "determine reasonableness under totality of circumstances", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "6", some 10⟩, [⟨.power, "court", "award reasonable attorney fees to plaintiff", ["non-unique interest", "90-day notice given"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "6/a", some 11⟩, [], false⟩,
    ⟨⟨x48, "6/b", some 12⟩, [], false⟩,
    ⟨⟨x48, "7", some 13⟩, [⟨.effect, "section", "creates no right of monetary damages", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s195_850 : Coverage :=
  ⟨x49, [
    ⟨⟨x49, "", none⟩, [⟨.duty, "local government", "provide legal description courses of boundary changes", ["changes included in transit district"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s195_860 : Coverage :=
  ⟨x50, [
    ⟨⟨x50, "1", some 0⟩, [⟨.definition, "final engineering plans", "detailed infrastructure plans and reports requiring approval", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "2", some 1⟩, [], true⟩,
    ⟨⟨x50, "2/a", some 2⟩, [⟨.duty, "local government", "confirm completeness or specify needed materials", [], [], "within 30 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "2/b", some 3⟩, [⟨.duty, "local government", "complete review and decide permits", ["fees forms and bonds received"], [], "within 120 days after completion", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "2/b/A", some 4⟩, [], true⟩,
    ⟨⟨x50, "2/b/B", some 5⟩, [], true⟩,
    ⟨⟨x50, "2/b/C", some 6⟩, [], true⟩,
    ⟨⟨x50, "3", some 7⟩, [], true⟩,
    ⟨⟨x50, "3/a", some 8⟩, [⟨.effect, "review period", "tolled from correction direction until amended application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "3/b", some 9⟩, [⟨.permission, "applicant", "request one or more review extensions", [], [], "", "maximum 245 days total", "", [], ""⟩], true⟩,
    ⟨⟨x50, "4/a", some 11⟩, [⟨.right, "applicant", "file writ of mandamus under ORS 34.130", ["local government misses deadline"], [], "", "", "circuit court of county", [], ""⟩], true⟩,
    ⟨⟨x50, "4/b", some 12⟩, [⟨.power, "local government", "retain jurisdiction to decide application", [], [], "until mandamus petition filed", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "4/c", some 13⟩, [⟨.power, "circuit court", "jurisdiction for all decisions including settlement", ["petition filed under ORS 34.130"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "4/d", some 14⟩, [⟨.duty, "circuit court", "issue peremptory writ", [], ["approval violates local substantive regulations"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s195_870 : Coverage :=
  ⟨x51, [
    ⟨⟨x51, "1", some 0⟩, [], true⟩,
    ⟨⟨x51, "1/a", some 1⟩, [⟨.definition, "alarm system", "device or sensor alerting burglary or intrusion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "1/b", some 2⟩, [⟨.definition, "battery-charged fence", "fence interfacing with alarm system and battery-energized", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "1/c", some 3⟩, [⟨.definition, "IEC standards", "International Electrotechnical Commission standards by 2021-01-01", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "2", some 4⟩, [], true⟩,
    ⟨⟨x51, "2/a", some 5⟩, [⟨.duty, "battery-charged fence", "use battery of 12V DC maximum", [], [], "", "max 12 volts DC", "", [], ""⟩], true⟩,
    ⟨⟨x51, "2/b", some 6⟩, [⟨.duty, "battery-charged fence", "produce charge within IEC standards energizer limits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "2/c", some 7⟩, [⟨.duty, "battery-charged fence", "be surrounded by nonelectric perimeter fence", [], [], "", "not less than 5 feet", "", [], ""⟩], true⟩,
    ⟨⟨x51, "2/d", some 8⟩, [⟨.prohibition, "battery-charged fence", "exceed height limit", [], [], "", "max 10 feet or perimeter+2", "", [], ""⟩], true⟩,
    ⟨⟨x51, "2/e", some 9⟩, [⟨.duty, "battery-charged fence", "have electric fence warning signs", [], [], "", "intervals not over 30 feet", "", [], ""⟩], true⟩,
    ⟨⟨x51, "3", some 10⟩, [], true⟩,
    ⟨⟨x51, "3/a", some 11⟩, [⟨.prohibition, "local government", "prohibit battery-charged fence", [], ["state building code requirement", "residential use"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "3/b", some 12⟩, [⟨.prohibition, "local government", "impose inconsistent installation or operational requirements", [], ["state building code requirement", "residential use"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "3/c", some 13⟩, [⟨.prohibition, "local government", "require fence permit additional to alarm permit", [], ["state building code requirement", "residential use"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s195_900 : Coverage :=
  ⟨x52, [
    ⟨⟨x52, "", none⟩, [⟨.prohibition, "county or city governing body", "allow wind energy facility", [], ["proof of ORS 195.902(3)(a) compliance"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s195_902 : Coverage :=
  ⟨x53, [
    ⟨⟨x53, "1", some 0⟩, [], true⟩,
    ⟨⟨x53, "1/a", some 1⟩, [⟨.definition, "hub height", "distance from ground to rotor middle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "1/b", some 2⟩, [⟨.definition, "light-mitigating technology system", "FAA-approved system reducing obstruction lighting impact", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "1/c", some 3⟩, [⟨.definition, "maintenance", "activities keeping facility in efficient condition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "1/d", some 4⟩, [⟨.definition, "person", "developer owner or operator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "1/e", some 5⟩, [⟨.definition, "repower", "replace substantially all facility extending life", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "1/f", some 6⟩, [⟨.definition, "wind energy facility", "electric facility of five-plus wind turbines", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "1/f/A", some 7⟩, [], true⟩,
    ⟨⟨x53, "1/f/B", some 8⟩, [], true⟩,
    ⟨⟨x53, "2", some 9⟩, [⟨.prohibition, "wind energy facility", "commence or recommence operations", [], ["person meets subsection (3) requirements"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "3/a", some 11⟩, [⟨.duty, "person developing or repowering facility", "apply to FAA and FCC for system", ["FAA determination of no hazard"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "3/b", some 12⟩, [⟨.duty, "person developing or repowering facility", "install and use light-mitigating systems", ["FAA determination and FCC approval"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "3/b/A", some 13⟩, [⟨.procedure, "person developing or repowering facility", "install and use systems", [], [], "within 24 months from FAA determination", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "3/b/B", some 14⟩, [⟨.procedure, "person developing or repowering facility", "install and use systems", [], [], "within 24 months of later approval", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "3/b/B/i", some 15⟩, [], true⟩,
    ⟨⟨x53, "3/b/B/ii", some 16⟩, [], true⟩,
    ⟨⟨x53, "3/b/C", some 17⟩, [⟨.procedure, "person developing or repowering facility", "install as soon as reasonably practicable", ["delayed outside person's control"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "3/c", some 18⟩, [], true⟩,
    ⟨⟨x53, "3/c/A", some 19⟩, [⟨.exemption, "person developing or repowering facility", "install or use system", ["FAA determines hazard to air navigation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "3/c/B", some 20⟩, [⟨.exemption, "person developing or repowering facility", "install or use system", ["FAA misses 12-month decision deadline"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "3/c/C", some 21⟩, [⟨.exemption, "person developing or repowering facility", "install or use system", ["FCC does not issue approval"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "3/c/D", some 22⟩, [⟨.exemption, "person developing or repowering facility", "install or use system", ["FCC misses 12-month decision deadline"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "4", some 23⟩, [⟨.effect, "this section", "does not require conflicting federal mitigation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23]⟩

noncomputable def c_s195_912 : Coverage :=
  ⟨x54, [
    ⟨⟨x54, "1", some 0⟩, [], true⟩,
    ⟨⟨x54, "1/a", some 1⟩, [⟨.definition, "electric company", "qualifying electric company selling over 2M MWh", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "1/b", some 2⟩, [⟨.definition, "footprint", "actively managed area of right-of-way", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "1/c", some 3⟩, [⟨.definition, "transmission line", "electric transmission line of 57000-plus volts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "2", some 4⟩, [⟨.power, "local government", "make decision on transmission line upgrade", ["meets criteria of paragraphs (a) to (d)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "2/a", some 5⟩, [⟨.effect, "transmission line upgrade", "sited entirely within existing right-of-way or easement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "2/b", some 6⟩, [⟨.effect, "transmission line upgrade", "entails only grid enhancing technologies deployment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "2/c", some 7⟩, [⟨.effect, "transmission line upgrade", "does not expand footprint in protected areas", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "2/d", some 8⟩, [], true⟩,
    ⟨⟨x54, "2/d/A", some 9⟩, [⟨.effect, "transmission line upgrade", "does not add lines or substations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "2/d/B", some 10⟩, [⟨.effect, "transmission line upgrade", "modifications only within existing substation footprint", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "3", some 11⟩, [], true⟩,
    ⟨⟨x54, "3/a", some 12⟩, [⟨.effect, "upgrade decision", "subject only to clear objective standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "3/b", some 13⟩, [⟨.permission, "local government", "condition decision on energy department approvals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "3/c", some 14⟩, [⟨.effect, "upgrade decision", "not a land use decision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "3/d", some 15⟩, [⟨.prohibition, "local government", "subject decision to public hearing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "3/e", some 16⟩, [⟨.right, "person", "appeal decision only by writ of review", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def all : List Coverage := [c_s195_020, c_s195_025, c_s195_033, c_s195_036, c_s195_040, c_s195_060, c_s195_065, c_s195_070, c_s195_075, c_s195_080, c_s195_085, c_s195_110, c_s195_115, c_s195_120, c_s195_125, c_s195_205, c_s195_210, c_s195_215, c_s195_220, c_s195_225, c_s195_235, c_s195_250, c_s195_253, c_s195_256, c_s195_260, c_s195_300, c_s195_301, c_s195_305, c_s195_308, c_s195_310, c_s195_312, c_s195_314, c_s195_316, c_s195_318, c_s195_320, c_s195_322, c_s195_324, c_s195_326, c_s195_328, c_s195_330, c_s195_332, c_s195_334, c_s195_336, c_s195_500, c_s195_505, c_s195_510, c_s195_515, c_s195_520, c_s195_530, c_s195_850, c_s195_860, c_s195_870, c_s195_900, c_s195_902, c_s195_912]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s195_020, c_s195_025, c_s195_033, c_s195_036, c_s195_040, c_s195_060, c_s195_065, c_s195_070, c_s195_075, c_s195_080, c_s195_085, c_s195_110, c_s195_115, c_s195_120, c_s195_125, c_s195_205, c_s195_210, c_s195_215, c_s195_220, c_s195_225, c_s195_235, c_s195_250, c_s195_253, c_s195_256, c_s195_260, c_s195_300, c_s195_301, c_s195_305].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s195_308, c_s195_310, c_s195_312, c_s195_314, c_s195_316, c_s195_318, c_s195_320, c_s195_322, c_s195_324, c_s195_326, c_s195_328, c_s195_330, c_s195_332, c_s195_334, c_s195_336, c_s195_500, c_s195_505, c_s195_510, c_s195_515, c_s195_520, c_s195_530, c_s195_850, c_s195_860, c_s195_870, c_s195_900, c_s195_902, c_s195_912].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T195.N0
