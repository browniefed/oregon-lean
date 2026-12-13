import UsLaw.Kernel.Norm
import States.OR.Code.T550.S0

namespace States.OR.Rules.Code.T550.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T550.«s550.150»
noncomputable abbrev x1 : Sec := States.OR.Code.T550.«s550.160»
noncomputable abbrev x2 : Sec := States.OR.Code.T550.«s550.170»
noncomputable abbrev x3 : Sec := States.OR.Code.T550.«s550.180»
noncomputable abbrev x4 : Sec := States.OR.Code.T550.«s550.190»
noncomputable abbrev x5 : Sec := States.OR.Code.T550.«s550.195»
noncomputable abbrev x6 : Sec := States.OR.Code.T550.«s550.196»
noncomputable abbrev x7 : Sec := States.OR.Code.T550.«s550.200»
noncomputable abbrev x8 : Sec := States.OR.Code.T550.«s550.210»
noncomputable abbrev x9 : Sec := States.OR.Code.T550.«s550.220»
noncomputable abbrev x10 : Sec := States.OR.Code.T550.«s550.230»
noncomputable abbrev x11 : Sec := States.OR.Code.T550.«s550.240»
noncomputable abbrev x12 : Sec := States.OR.Code.T550.«s550.250»
noncomputable abbrev x13 : Sec := States.OR.Code.T550.«s550.260»
noncomputable abbrev x14 : Sec := States.OR.Code.T550.«s550.270»
noncomputable abbrev x15 : Sec := States.OR.Code.T550.«s550.280»
noncomputable abbrev x16 : Sec := States.OR.Code.T550.«s550.290»
noncomputable abbrev x17 : Sec := States.OR.Code.T550.«s550.300»
noncomputable abbrev x18 : Sec := States.OR.Code.T550.«s550.310»
noncomputable abbrev x19 : Sec := States.OR.Code.T550.«s550.312»
noncomputable abbrev x20 : Sec := States.OR.Code.T550.«s550.314»
noncomputable abbrev x21 : Sec := States.OR.Code.T550.«s550.320»
noncomputable abbrev x22 : Sec := States.OR.Code.T550.«s550.330»
noncomputable abbrev x23 : Sec := States.OR.Code.T550.«s550.340»
noncomputable abbrev x24 : Sec := States.OR.Code.T550.«s550.350»
noncomputable abbrev x25 : Sec := States.OR.Code.T550.«s550.360»
noncomputable abbrev x26 : Sec := States.OR.Code.T550.«s550.362»
noncomputable abbrev x27 : Sec := States.OR.Code.T550.«s550.370»
noncomputable abbrev x28 : Sec := States.OR.Code.T550.«s550.380»
noncomputable abbrev x29 : Sec := States.OR.Code.T550.«s550.390»
noncomputable abbrev x30 : Sec := States.OR.Code.T550.«s550.400»
noncomputable abbrev x31 : Sec := States.OR.Code.T550.«s550.410»

noncomputable def c_s550_150 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.purpose, "Legislative Assembly", "create district for ORS 550.170(1) purposes", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s550_160 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], true⟩,
    ⟨⟨x1, "1", some 0⟩, [⟨.definition, "Board of directors", "nine-member board under ORS 550.195", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.definition, "District", "urban flood safety and water quality district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.definition, "Elector", "qualified voter under Constitution residing in district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 3⟩, [⟨.definition, "File for record", "file document for recording with clerk", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 4⟩, [⟨.definition, "Green infrastructure", "infrastructure adapted to wet weather management", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5/a", some 5⟩, [], true⟩,
    ⟨⟨x1, "5/b", some 6⟩, [], true⟩,
    ⟨⟨x1, "5/c", some 7⟩, [], true⟩,
    ⟨⟨x1, "5/d", some 8⟩, [], true⟩,
    ⟨⟨x1, "6", some 9⟩, [⟨.definition, "Initial district board", "17-member appointed board under ORS 550.190(1)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "7", some 10⟩, [⟨.definition, "Land or tract of land", "real property, including improvements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "8", some 11⟩, [⟨.definition, "Landscape resilience", "ability of landscape to sustain ecological functions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "9", some 12⟩, [⟨.definition, "Managed floodplain", "portion of historic Columbia River floodplain managed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "10", some 13⟩, [⟨.definition, "Public body", "meaning given that term in ORS 174.109", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "11", some 14⟩, [⟨.definition, "Works", "flood control structures, facilities, improvements, and property", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s550_170 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.establishment, "Legislative Assembly", "creates urban flood safety and water quality district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x2, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x2, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x2, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x2, "1/f", some 6⟩, [], true⟩,
    ⟨⟨x2, "1/g", some 7⟩, [], true⟩,
    ⟨⟨x2, "1/h", some 8⟩, [], true⟩,
    ⟨⟨x2, "2/a", some 10⟩, [⟨.effect, "district boundaries", "portion of Multnomah County in growth boundary", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "cities and taxing districts", "included within district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/b", some 11⟩, [⟨.duty, "district", "file boundary change with assessor and Department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 12⟩, [⟨.effect, "ORS 550.150 to 550.410", "does not impair vested water rights", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 10, some 11, some 12]⟩

noncomputable def c_s550_180 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1/a", some 1⟩, [⟨.power, "elector or landowner", "bring proceeding authorized under ORS 33.710", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.effect, "proceeding", "governed by ORS 33.720", [], ["otherwise provided in this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/c", some 3⟩, [⟨.effect, "district", "considered municipal corporation under ORS 33.710", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 4⟩, [⟨.procedure, "proceeding", "brought in Multnomah County Circuit Court", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "board of directors", "named as defendant in proceeding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 5⟩, [⟨.procedure, "party", "serve summons personally or by publication", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "jurisdiction", "complete 10 days after publication completes", [], [], "within 10 days", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s550_190 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.establishment, "initial district board", "consists of 17 appointed directors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.duty, "Portland city council", "appoint one director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.duty, "Gresham city council", "appoint one director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/c", some 3⟩, [⟨.duty, "Fairview city council", "appoint one director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/d", some 4⟩, [⟨.duty, "Troutdale city council", "appoint one director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/e", some 5⟩, [⟨.duty, "Wood Village city council", "appoint one director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/f", some 6⟩, [⟨.duty, "Metro Council", "appoint one director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/g", some 7⟩, [⟨.duty, "Multnomah County commissioners", "appoint one director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/h", some 8⟩, [⟨.duty, "Port of Portland commissioners", "appoint one director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/i", some 9⟩, [⟨.duty, "Multnomah County DD1 supervisors", "appoint one director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/j", some 10⟩, [⟨.duty, "Peninsula DD1 supervisors", "appoint one director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/k", some 11⟩, [⟨.duty, "Peninsula DD2 supervisors", "appoint one director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/L", some 12⟩, [⟨.duty, "Sandy Drainage board", "appoint one director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/m", some 13⟩, [⟨.duty, "Governor", "appoint one neighborhood resident director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/n", some 14⟩, [⟨.duty, "Governor", "appoint one private sector business director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/o", some 15⟩, [⟨.duty, "Governor", "appoint three public interest nonprofit directors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/o/A", some 16⟩, [], true⟩,
    ⟨⟨x4, "1/o/B", some 17⟩, [], true⟩,
    ⟨⟨x4, "2", some 18⟩, [⟨.power, "initial district board", "exercise board powers to organize district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/a", some 20⟩, [⟨.duty, "initial district board", "elect chair at first meeting", [], [], "", "", "", [], ""⟩,
        ⟨.power, "chair", "preside, appoint subcommittees, set agenda", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/b", some 21⟩, [⟨.effect, "majority of directors", "constitutes quorum for business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 22⟩, [⟨.power, "remaining directors", "fill vacancy by majority vote", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5/a", some 24⟩, [⟨.duty, "directors of initial board", "serve until replacement board takes office", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5/b", some 25⟩, [⟨.duty, "initial district board", "call for appointment and election of board", [], [], "within six months of revenues", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5/c", some 26⟩, [⟨.duty, "initial district board", "file resolution with elections officer and Governor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6", some 27⟩, [⟨.permission, "first elected directors", "elected at special election", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 20, some 21, some 22, some 24, some 25, some 26, some 27]⟩

noncomputable def c_s550_195 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.establishment, "board of directors", "consists of nine voting directors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [⟨.procedure, "electors", "elect one director at large", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [⟨.procedure, "electors", "elect four directors at large", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b/A", some 3⟩, [], true⟩,
    ⟨⟨x5, "1/b/B", some 4⟩, [], true⟩,
    ⟨⟨x5, "1/b/C", some 5⟩, [], true⟩,
    ⟨⟨x5, "1/c/A", some 7⟩, [⟨.duty, "Governor", "appoint four directors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/c/A/i", some 8⟩, [], true⟩,
    ⟨⟨x5, "1/c/A/ii", some 9⟩, [], true⟩,
    ⟨⟨x5, "1/c/A/iii", some 10⟩, [], true⟩,
    ⟨⟨x5, "1/c/A/iv", some 11⟩, [], true⟩,
    ⟨⟨x5, "1/c/B", some 12⟩, [⟨.duty, "Governor", "provide board opportunity to recommend individuals", [], [], "before making appointments", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 13⟩, [⟨.procedure, "elected director", "elected at regular district election", [], [], "", "4-year term", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 14⟩, [⟨.procedure, "appointed director", "appointed for four-year term", [], [], "", "4-year term", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4/a/A", some 17⟩, [⟨.duty, "board of directors", "fill vacancy among elected directors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4/a/B", some 18⟩, [⟨.duty, "Governor", "fill vacancy among appointed directors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4/b", some 19⟩, [⟨.duty, "replacement director", "serve remainder of unexpired term", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 17, some 18, some 19]⟩

noncomputable def c_s550_196 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1/a", some 1⟩, [⟨.procedure, "first elected directors", "determine terms by lot", [], ["ORS 550.195 (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [⟨.duty, "first directors elected otherwise", "take office upon certification; serve until post-election June 30", ["elected not at regular district election"], ["paragraph (a)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/a", some 4⟩, [⟨.duty, "Governor-appointed first directors", "serve terms ending with regular-elected directors' terms", [], ["ORS 550.195 (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b", some 5⟩, [⟨.duty, "Governor", "determine which directors appointed for two/four-year terms", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 4, some 5]⟩

noncomputable def c_s550_200 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "directors", "meet to qualify directors and elect officers", [], [], "as soon as practicable", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.duty, "directors", "elect chair and vice chair from number", [], [], "", "", "", [], ""⟩,
        ⟨.power, "chair and vice chair", "exercise authority granted by board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.duty, "board of directors", "meet at necessary or convenient times and places", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 3⟩, [⟨.effect, "majority of directors", "constitutes quorum for business transaction", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s550_210 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], true⟩,
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "board of directors", "manage and conduct affairs of district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.power, "board of directors", "employ agents and employees; fix compensation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.power, "board of directors", "establish reasonable bylaws and rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 3⟩, [⟨.power, "board of directors", "adopt necessary or convenient ordinances", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 4⟩, [⟨.duty, "board of directors", "establish and maintain funds and accounts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "6", some 5⟩, [⟨.duty, "board of directors", "obtain annual audit of district books", [], [], "annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "7", some 6⟩, [⟨.duty, "board of directors", "fix location of principal office within district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "8", some 7⟩, [⟨.duty, "board of directors", "keep record of all proceedings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "9", some 8⟩, [⟨.duty, "board of directors", "file for record all required documents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "10", some 9⟩, [⟨.power, "board of directors", "establish and amend managed floodplain boundaries", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "11", some 10⟩, [⟨.duty, "board of directors", "consider equity and inclusion in administration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "12", some 11⟩, [⟨.power, "board of directors", "call elections within district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "13", some 12⟩, [⟨.power, "board of directors", "do other acts necessary for duties", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s550_220 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [], true⟩,
    ⟨⟨x9, "1", some 0⟩, [⟨.power, "board of directors", "appoint advisory committees to advise on operations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.power, "board of directors", "appoint advisory committees for community outreach", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.power, "board of directors", "appoint advisory committees on other beneficial matters", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s550_230 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [], true⟩,
    ⟨⟨x10, "1", some 0⟩, [⟨.power, "district", "have and use a seal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.power, "district", "have perpetual succession", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.power, "district", "sue and be sued in own name", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 3⟩, [⟨.power, "district", "acquire and dispose of real and personal property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5", some 4⟩, [⟨.power, "district", "enter into intergovernmental agreements for works", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "6", some 5⟩, [⟨.power, "district", "enter into contracts with federal government", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "7", some 6⟩, [⟨.power, "district", "build, construct, operate and maintain works", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "8", some 7⟩, [⟨.power, "district", "enter into contracts; employ agents, engineers, attorneys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "9", some 8⟩, [⟨.power, "district", "enter into contracts or grant agreements with nonprofits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "10", some 9⟩, [⟨.power, "district", "acquire and maintain water and water rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "11", some 10⟩, [⟨.power, "district", "enforce authority and protect works against nuisances", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "12", some 11⟩, [⟨.power, "district", "effect dissolution and merger of drainage entities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "13", some 12⟩, [⟨.power, "district", "do other acts necessary to exercise powers", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s550_240 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.effect, "ORS 35.015 to 35.530", "govern district exercise of eminent domain", [], ["otherwise provided in this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [], true⟩,
    ⟨⟨x11, "2/a", some 2⟩, [⟨.power, "district", "condemn property within managed floodplain", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/b", some 3⟩, [⟨.power, "district", "condemn property outside floodplain for flood control", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 4⟩, [⟨.power, "district", "condemn property devoted to public use", ["mandated by law, agreement, or approved"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 5⟩, [⟨.effect, "just compensation", "based on pre-dedication zoning designation", ["property dedicated to open space"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s550_250 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.effect, "district activities", "deemed urban services under ORS 195.065", ["managing flood safety, water quality, surface water"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s550_260 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1/a", some 1⟩, [⟨.duty, "district", "prepare coordinated watershed and habitat improvement plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b", some 2⟩, [⟨.permission, "district", "seek funding from other sources", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/a", some 4⟩, [], true⟩,
    ⟨⟨x13, "2/a/A", some 5⟩, [⟨.duty, "district", "include existing and proposed works in plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/a/B", some 6⟩, [⟨.duty, "district", "demonstrate basis for coordination and planning", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b", some 7⟩, [⟨.duty, "district", "base plan and works on critical data assessments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/a", some 9⟩, [⟨.duty, "initial district board", "consider scope and cost impact of plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/b", some 10⟩, [⟨.duty, "board of directors", "complete plan within three years", [], [], "within three years of commencing terms", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 11⟩, [⟨.duty, "district", "review and update plan every 10 years", [], [], "at least every 10 years", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 4, some 5, some 6, some 7, some 9, some 10, some 11]⟩

noncomputable def c_s550_270 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.power, "district", "undertake construction upon board approval", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.duty, "board of directors", "obtain engineering plans for engineered works", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s550_280 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.definition, "district", "contracting agency under ORS 279A.010", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s550_290 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [⟨.power, "district", "construct works across streets or public lands", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b", some 2⟩, [⟨.power, "district", "construct works across streams, watercourses, ground water", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 3⟩, [⟨.duty, "district", "comply with all applicable permitting and regulatory requirements", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s550_300 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], true⟩,
    ⟨⟨x17, "1/a", some 1⟩, [⟨.power, "board of directors", "finance works by assessments under ORS 550.310", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b", some 2⟩, [⟨.power, "board of directors", "finance works by service and user charges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/c", some 3⟩, [⟨.power, "board of directors", "finance works by general obligation bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/d", some 4⟩, [⟨.power, "board of directors", "finance works by assessments under ORS 550.312", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/e", some 5⟩, [⟨.power, "board of directors", "finance works by intergovernmental fee under ORS 550.314", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/f", some 6⟩, [⟨.power, "board of directors", "finance works by other lawful means", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/g", some 7⟩, [⟨.power, "board of directors", "finance works by combination of authorized means", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 8⟩, [⟨.prohibition, "board of directors", "levy local option taxes under ORS 280.040-280.145", [], ["subsection (1) of this section"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s550_310 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.power, "district", "assess works costs against benefited lands", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board of directors", "determine general fund and assessment portions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.duty, "board of directors", "apportion assessments by special and peculiar benefit", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board of directors", "defer assessments on undeveloped parcels", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [⟨.duty, "board of directors", "afford opportunity for hearing on assessment objections", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "board of directors", "impose proposed assessment", ["signed by >50% landowners representing >50% territory"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 3⟩, [⟨.power, "board of directors", "issue works bonds for installment assessment applications", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s550_312 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1/a", some 1⟩, [⟨.power, "board of directors", "impose annual charge for operating and maintaining works", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b", some 2⟩, [⟨.duty, "board of directors", "determine total required revenues including estimated delinquencies", ["board elects to impose charge"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/c", some 3⟩, [⟨.effect, "total amount determined", "assessment on all benefited lands", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x19, "1/d/A", some 5⟩, [⟨.effect, "benefited portion of parcel", "subject to assessment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/d/B", some 6⟩, [⟨.effect, "public body lands", "subject to assessment", [], ["ORS 307.090"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/e", some 7⟩, [⟨.effect, "parcel under one acre", "assessed as one acre", [], [], "", "<1 acre as 1 acre", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 8⟩, [], true⟩,
    ⟨⟨x19, "2/a", some 9⟩, [⟨.power, "board of directors", "adopt method for apportioning assessments by ordinance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/b", some 10⟩, [⟨.power, "board of directors", "adopt apportionment method based on existing drainage district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/a", some 12⟩, [], true⟩,
    ⟨⟨x19, "3/a/A", some 13⟩, [⟨.duty, "board of directors", "prepare list of assessments and apportionments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/a/B", some 16⟩, [⟨.duty, "board of directors", "file notice certifying assessments with county assessor", [], [], "not later than July 15 annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/b", some 17⟩, [⟨.duty, "county assessor", "place assessments on assessment and tax roll", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4/a", some 19⟩, [⟨.procedure, "tax collector", "collect and enforce assessments as property taxes", [], ["subsection (5) of this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4/b", some 20⟩, [⟨.duty, "tax collector", "account for assessments separately from other taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4/c", some 21⟩, [⟨.duty, "county treasurer", "pay over assessment moneys to district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "5/a", some 23⟩, [⟨.power, "board of directors", "provide by resolution for direct assessment and collection", ["exempt property or public body lands"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "5/b", some 24⟩, [⟨.duty, "district", "cooperate with county assessor on direct billing", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 12, some 13, some 16, some 17, some 19, some 20, some 21, some 23, some 24]⟩

noncomputable def c_s550_314 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1/a", some 1⟩, [⟨.power, "board of directors", "impose flood safety intergovernmental fee by ordinance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/b", some 2⟩, [⟨.purpose, "flood safety fee", "compensate district for overall fixed costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/a", some 4⟩, [⟨.duty, "district", "base fee on population of cities/counties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/b", some 5⟩, [⟨.permission, "district", "increase fee by allowed formula", [], [">3% or CPI-U percentage change"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/b/A", some 6⟩, [], false⟩,
    ⟨⟨x20, "2/b/B", some 7⟩, [], false⟩,
    ⟨⟨x20, "3", some 8⟩, [⟨.power, "city or county", "impose tax, fee or charge to pay fee", [], ["conflicting charter or ordinance"], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s550_320 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1/a", some 1⟩, [⟨.power, "district", "annually levy tax for general obligation bonds", [], [], "annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/b", some 2⟩, [⟨.duty, "district", "apply tax solely to bond principal and interest", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "district", "apply unobligated funds to bond debt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 3⟩, [⟨.definition, "district", "municipal corporation for ORS 294.305 to 294.565", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "district", "file written notice with county assessor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3]⟩

noncomputable def c_s550_330 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], true⟩,
    ⟨⟨x22, "1/a", some 1⟩, [⟨.power, "board of directors", "impose service charges, fees or rates by ordinance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/b", some 2⟩, [⟨.power, "board of directors", "impose user charges, fees and tolls by ordinance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 3⟩, [⟨.duty, "board of directors", "base charges and tolls on costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 4⟩, [⟨.power, "board of directors", "adopt differential charges or rates for unique areas", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 5⟩, [], true⟩,
    ⟨⟨x22, "4/a", some 6⟩, [⟨.duty, "board of directors", "set outside-floodplain charges commensurate with benefits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4/b", some 7⟩, [⟨.duty, "board of directors", "set outside-floodplain charges commensurate with actual costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5", some 8⟩, [⟨.power, "district", "enter intergovernmental agreements to collect charges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "6", some 9⟩, [⟨.power, "board of directors", "issue revenue bonds by pledging charges or tolls", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s550_340 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1/a", some 1⟩, [⟨.power, "district", "issue general obligation bonds upon elector approval", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "district", "issue GO bonds exceeding 2% real market value", [], [], "", "<=2% real market value", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x23, "1/b/A", some 3⟩, [⟨.permission, "district", "issue bonds solely for Article XI/11 capital", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b/B", some 4⟩, [⟨.permission, "district", "issue bonds solely for Article XI/11b capital", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b/C", some 5⟩, [⟨.permission, "district", "issue bonds solely for Article XI/11L capital", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 6⟩, [⟨.procedure, "district", "issue all general obligation bonds under ORS 287A", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s550_350 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.power, "district", "enter into loan agreement with state/federal agency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.power, "district", "agree to impose, collect and assign assessments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [⟨.right, "lending agency", "apply for writ of mandamus in Multnomah Circuit", ["district fails to perform agreement"], [], "", "", "", [], ""⟩,
        ⟨.effect, "costs of writ", "charged to and collected from assessed lands", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "4", some 3⟩, [⟨.duty, "district", "file for record certificate of loan agreement", [], [], "upon execution of loan agreement", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s550_360 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1/a", some 1⟩, [⟨.power, "district board of directors", "dissolve drainage district or corporation", [], [], "", "", "operating entirely within district boundaries", [], ""⟩], true⟩,
    ⟨⟨x25, "1/b", some 2⟩, [⟨.effect, "dissolution date", "not later than 180 days", [], [], "after dissolution resolution adopted", "180 days", "", [], ""⟩], true⟩,
    ⟨⟨x25, "1/c", some 3⟩, [⟨.effect, "dissolved district or corporation", "annexed and merged into district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/a", some 5⟩, [⟨.duty, "dissolved district or corporation", "transfer duties contracts assets and liabilities", [], [], "upon dissolution", "", "", [], ""⟩,
        ⟨.duty, "urban flood safety district", "assume duties contracts assets and liabilities", [], [], "upon dissolution", "", "", [], ""⟩,
        ⟨.duty, "urban flood safety district", "continue former services to residents owners", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/b", some 6⟩, [⟨.definition, "assets", "real and personal property interests", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/c", some 7⟩, [⟨.definition, "liabilities", "obligation to defend and indemnify personnel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 8⟩, [⟨.power, "district board of directors", "initiate dissolution by resolution", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "district board of directors", "consider dissolution resolution without sufficient funding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4/a", some 10⟩, [⟨.duty, "board and governing bodies", "meet to negotiate debt distribution plan", [], [], "as soon as practicable", "", "", [], ""⟩,
        ⟨.permission, "debt distribution plan", "provide any distribution of indebtedness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4/b", some 11⟩, [⟨.duty, "board of directors", "serve as ex officio board", [], ["plan agreed and no territory liable"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4/c", some 12⟩, [⟨.prohibition, "board of directors", "impose charges or fees on territory", ["received moneys usable for indebtedness"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4/d", some 13⟩, [⟨.duty, "urban flood safety district", "seek consent from known debt holders", [], [], "before finalizing debt distribution plan", "", "", [], ""⟩,
        ⟨.duty, "debt distribution plan", "provide payment of nonconsenting holders", ["consent not reached by dissolution"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4/e", some 14⟩, [⟨.effect, "territory of dissolved entity", "not relieved of outstanding agreed indebtedness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "5", some 15⟩, [⟨.duty, "governing body of entity", "transfer all assets to district", [], [], "after paying debts or obtaining consents", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "6", some 16⟩, [⟨.power, "board of directors", "create zone committee", ["requested by entity or board discretion"], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 5, some 6, some 7, some 8, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s550_362 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.duty, "initial district board members", "continue to serve", [], [], "until replaced by board of directors", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.duty, "initial district board", "appoint replacement director", ["position vacant before directors take office"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s550_370 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.duty, "district", "publish notice in newspaper of circulation", [], ["subsection 2"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.exemption, "election notice", "section 550.370 does not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s550_380 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.effect, "ORS chapter 255", "governs director elections and district elections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.right, "electors", "exercise initiative and referendum powers", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s550_390 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [], true⟩,
    ⟨⟨x29, "1/a", some 1⟩, [⟨.penalty, "any person", "guilty of waterway pollution", ["places rubbish or refuse in waterway"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/b", some 2⟩, [⟨.penalty, "any person", "guilty of waterway pollution", ["pollutes waterway or conduit"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/c", some 3⟩, [⟨.penalty, "any person", "guilty of waterway pollution", ["obstructs waterway or conduit"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 4⟩, [⟨.penalty, "violator", "Class C misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s550_400 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.right, "district or injured person", "bring civil action against polluter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.right, "prevailing plaintiff", "recover remediation costs actually incurred", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s550_410 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.definition, "actionable condition", "condition on property impairing district works", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.right, "district", "bring civil action in circuit court", ["actionable condition exists"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 2⟩, [], true⟩,
    ⟨⟨x31, "3/a", some 3⟩, [⟨.permission, "district", "request injunctive relief", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3/b", some 4⟩, [⟨.permission, "district", "request authority to enter and abate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3/c", some 5⟩, [⟨.permission, "district", "request remediation costs and damages", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def all : List Coverage := [c_s550_150, c_s550_160, c_s550_170, c_s550_180, c_s550_190, c_s550_195, c_s550_196, c_s550_200, c_s550_210, c_s550_220, c_s550_230, c_s550_240, c_s550_250, c_s550_260, c_s550_270, c_s550_280, c_s550_290, c_s550_300, c_s550_310, c_s550_312, c_s550_314, c_s550_320, c_s550_330, c_s550_340, c_s550_350, c_s550_360, c_s550_362, c_s550_370, c_s550_380, c_s550_390, c_s550_400, c_s550_410]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s550_150, c_s550_160, c_s550_170, c_s550_180, c_s550_190, c_s550_195, c_s550_196, c_s550_200, c_s550_210, c_s550_220, c_s550_230, c_s550_240, c_s550_250, c_s550_260, c_s550_270, c_s550_280, c_s550_290, c_s550_300, c_s550_310, c_s550_312, c_s550_314, c_s550_320, c_s550_330, c_s550_340, c_s550_350, c_s550_360, c_s550_362, c_s550_370, c_s550_380, c_s550_390, c_s550_400, c_s550_410].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T550.N0
