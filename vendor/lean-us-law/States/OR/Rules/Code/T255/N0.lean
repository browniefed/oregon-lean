import UsLaw.Kernel.Norm
import States.OR.Code.T255.S0

namespace States.OR.Rules.Code.T255.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T255.«s255.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T255.«s255.012»
noncomputable abbrev x2 : Sec := States.OR.Code.T255.«s255.022»
noncomputable abbrev x3 : Sec := States.OR.Code.T255.«s255.035»
noncomputable abbrev x4 : Sec := States.OR.Code.T255.«s255.045»
noncomputable abbrev x5 : Sec := States.OR.Code.T255.«s255.055»
noncomputable abbrev x6 : Sec := States.OR.Code.T255.«s255.062»
noncomputable abbrev x7 : Sec := States.OR.Code.T255.«s255.069»
noncomputable abbrev x8 : Sec := States.OR.Code.T255.«s255.075»
noncomputable abbrev x9 : Sec := States.OR.Code.T255.«s255.085»
noncomputable abbrev x10 : Sec := States.OR.Code.T255.«s255.115»
noncomputable abbrev x11 : Sec := States.OR.Code.T255.«s255.125»
noncomputable abbrev x12 : Sec := States.OR.Code.T255.«s255.135»
noncomputable abbrev x13 : Sec := States.OR.Code.T255.«s255.140»
noncomputable abbrev x14 : Sec := States.OR.Code.T255.«s255.145»
noncomputable abbrev x15 : Sec := States.OR.Code.T255.«s255.155»
noncomputable abbrev x16 : Sec := States.OR.Code.T255.«s255.165»
noncomputable abbrev x17 : Sec := States.OR.Code.T255.«s255.175»
noncomputable abbrev x18 : Sec := States.OR.Code.T255.«s255.185»
noncomputable abbrev x19 : Sec := States.OR.Code.T255.«s255.205»
noncomputable abbrev x20 : Sec := States.OR.Code.T255.«s255.215»
noncomputable abbrev x21 : Sec := States.OR.Code.T255.«s255.235»
noncomputable abbrev x22 : Sec := States.OR.Code.T255.«s255.245»
noncomputable abbrev x23 : Sec := States.OR.Code.T255.«s255.288»
noncomputable abbrev x24 : Sec := States.OR.Code.T255.«s255.291»
noncomputable abbrev x25 : Sec := States.OR.Code.T255.«s255.295»
noncomputable abbrev x26 : Sec := States.OR.Code.T255.«s255.305»
noncomputable abbrev x27 : Sec := States.OR.Code.T255.«s255.325»
noncomputable abbrev x28 : Sec := States.OR.Code.T255.«s255.335»
noncomputable abbrev x29 : Sec := States.OR.Code.T255.«s255.345»
noncomputable abbrev x30 : Sec := States.OR.Code.T255.«s255.400»
noncomputable abbrev x31 : Sec := States.OR.Code.T255.«s255.405»
noncomputable abbrev x32 : Sec := States.OR.Code.T255.«s255.411»
noncomputable abbrev x33 : Sec := States.OR.Code.T255.«s255.416»
noncomputable abbrev x34 : Sec := States.OR.Code.T255.«s255.424»

noncomputable def c_s255_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "County clerk", "county clerk or official in charge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "District board", "governing body of a district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "District election", "any election authorized or required by district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "District elections authority", "body or officer authorized to call election", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [], true⟩,
    ⟨⟨x0, "5/a", some 5⟩, [⟨.definition, "Elections officer", "county clerk of district administrative office county", [], [], "", "", "district in multiple counties", [], ""⟩], true⟩,
    ⟨⟨x0, "5/b", some 6⟩, [⟨.definition, "Elections officer", "county clerk", [], [], "", "", "district wholly within county", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 7⟩, [⟨.definition, "Elector", "individual qualified to vote under Oregon Constitution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 8⟩, [], true⟩,
    ⟨⟨x0, "7/a", some 9⟩, [⟨.definition, "Measure", "proposed law submitted at election", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7/b", some 10⟩, [⟨.definition, "Measure", "Act or part submitted at election", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7/c", some 11⟩, [⟨.definition, "Measure", "Oregon Constitution revision or amendment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7/d", some 12⟩, [⟨.definition, "Measure", "local special or municipal legislation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7/e", some 13⟩, [⟨.definition, "Measure", "proposition or question submitted at election", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8", some 14⟩, [⟨.definition, "Regular district election", "annual election of district board members", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "9", some 15⟩, [⟨.definition, "School district", "common union-high ESD or community-college district", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s255_012 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], true⟩,
    ⟨⟨x1, "1", some 0⟩, [⟨.definition, "district", "domestic water supply district under chapter 264", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.definition, "district", "cemetery maintenance district under chapter 265", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.definition, "district", "park and recreation district under chapter 266", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 3⟩, [⟨.definition, "district", "mass transit district under 267.010 to 267.394", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 4⟩, [⟨.definition, "district", "transportation district under 267.510 to 267.650", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6", some 5⟩, [⟨.definition, "district", "metropolitan service district under chapter 268", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "7", some 6⟩, [⟨.definition, "district", "translator district under 354.605 to 354.715", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "8", some 7⟩, [⟨.definition, "district", "library district under 357.216 to 357.286", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "9", some 8⟩, [⟨.definition, "district", "county road district under 371.055 to 371.110", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "10", some 9⟩, [⟨.definition, "district", "special road district under 371.305 to 371.360", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "11", some 10⟩, [⟨.definition, "district", "road assessment district under 371.405 to 371.535", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "12", some 11⟩, [⟨.definition, "district", "highway lighting district under chapter 372", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "13", some 12⟩, [⟨.definition, "district", "health district under 440.305 to 440.410", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "14", some 13⟩, [⟨.definition, "district", "sanitary district under 450.005 to 450.245", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "15", some 14⟩, [⟨.definition, "district", "sanitary authority water authority or joint authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "16", some 15⟩, [⟨.definition, "district", "county service district under chapter 451", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "17", some 16⟩, [⟨.definition, "district", "rural fire protection district under chapter 478", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "18", some 17⟩, [⟨.definition, "district", "airport district under chapter 838", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "19", some 18⟩, [⟨.definition, "district", "geothermal heating district under chapter 523", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "20", some 19⟩, [⟨.definition, "district", "water improvement district under chapter 552", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "21", some 20⟩, [⟨.definition, "district", "water control district under chapter 553", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "22", some 21⟩, [⟨.definition, "district", "weather modification district under 558.200 to 558.440", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "23", some 22⟩, [⟨.definition, "district", "livestock district under 607.005 to 607.051", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "24", some 23⟩, [⟨.definition, "district", "port under specified ORS chapter 777 sections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "25", some 24⟩, [⟨.definition, "district", "Port of Portland established by ORS 778.010", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "26", some 25⟩, [⟨.definition, "district", "school district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "27", some 26⟩, [⟨.definition, "district", "territory proposed to be added to district", [], ["territory within a city"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "28", some 27⟩, [⟨.definition, "district", "soil and water conservation district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "29", some 28⟩, [⟨.definition, "district", "heritage district under 358.442 to 358.474", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "30", some 29⟩, [⟨.definition, "district", "radio and data district under 403.500-403.542", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "31", some 30⟩, [⟨.definition, "district", "sand control district under 555.500 to 555.535", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "32", some 31⟩, [⟨.definition, "district", "community college district under chapter 341", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "33", some 32⟩, [⟨.definition, "district", "9-1-1 communications district under 403.300-403.380", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "34", some 33⟩, [⟨.definition, "district", "urban flood safety and water quality district", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33]⟩

noncomputable def c_s255_022 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.procedure, "district elections official", "conduct district election in accordance with chapter", [], ["specifically provided otherwise"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.effect, "election laws", "apply to district elections", [], ["ORS chapter 251 unless specifically applicable"], "", "", "", [], ""⟩,
        ⟨.procedure, "district elections official", "conduct district elections nearly as general elections", [], ["otherwise provided by this chapter"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.procedure, "district elections official", "nominate and elect candidates under chapter 249", [], ["otherwise provided by forming operating law"], "", "", "metropolitan service district elected office", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s255_035 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.permission, "elections officer", "request advice and assistance from district authority", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "district elections authority or officer", "furnish requested advice and assistance maximally", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s255_045 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.duty, "district board", "send certified copy of boundary change", [], [], "immediately", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s255_055 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.power, "elections officer", "delegate district election conduct responsibility", ["proper conduct and no elector inconvenience"], ["ORS 255.400 to 255.424"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1", some 0⟩, [], true⟩,
    ⟨⟨x5, "2", some 1⟩, [], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s255_062 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.duty, "district elections authority", "specify election date in order calling election", [], ["specifically provided otherwise"], "", "", "", [], ""⟩,
        ⟨.procedure, "district elections authority", "hold election on valid district election date", [], ["specifically provided otherwise"], "within statutory range after order date", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s255_069 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "elections officer", "deliver board member update form to authority", [], [], "115th or 135th day before election", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.duty, "district elections authority", "return board member update form to officer", [], [], "105th or 125th day before election", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.duty, "elections officer", "prepare notice using form and available info", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "elections officer", "prepare notice using current information", ["form not returned timely"], [], "", "", "", [], ""⟩,
        ⟨.duty, "elections officer", "prepare corrected notice", ["form returned after deadline"], [], "", "", "", [], ""⟩,
        ⟨.effect, "district", "liable for corrected notice costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 3⟩, [⟨.duty, "elections officer", "retain completed forms in file", [], [], "at least four years", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 4⟩, [⟨.duty, "elections officer", "certify form information to other county clerks", ["district in more than one county"], [], "immediately", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6", some 5⟩, [⟨.power, "Secretary of State", "establish forms and recordkeeping procedures by rule", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s255_075 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "elections officer", "publish notice of district board election", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "elections officer", "deliver notice to newspaper for printing", [], [], "not later than 40th day before", "", "", [], ""⟩,
        ⟨.duty, "newspaper", "print notice once in next available edition", [], [], "after filing deadline", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x8, "2/a/A", some 3⟩, [⟨.permission, "elections officer", "publish notice on county website", [], [], "minimum of seven days", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/a/B", some 4⟩, [⟨.permission, "elections officer", "mail notice to each district elector", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b", some 5⟩, [⟨.duty, "elections officer", "give alternative notice", [], [], "not later than 40th day before", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/c", some 6⟩, [⟨.procedure, "elections officer", "give notice by prepaid mail", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "district elections officer", "prove mailing by affidavit stating time place", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 7⟩, [⟨.power, "Secretary of State", "establish notice preparation recordkeeping rules", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s255_085 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1/a", some 1⟩, [⟨.duty, "district elections authority", "deliver election notice and ballot title", [], [], "not later than 61st day before", "", "", [], ""⟩,
        ⟨.duty, "district elections authority", "prepare ballot title with county or district attorney", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "district elections authority", "include ballot title with measure submission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [⟨.duty, "elections officer", "file notice copy with Secretary of State", [], [], "", "", "local option tax or GO bond", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 3⟩, [], true⟩,
    ⟨⟨x9, "2/a", some 4⟩, [⟨.duty, "district elections authority", "include bond purpose in measure election notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/b", some 5⟩, [⟨.duty, "district elections authority", "include amount and term in bond notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/c", some 6⟩, [⟨.duty, "district elections authority", "include kind of bonds in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/d", some 7⟩, [⟨.duty, "district elections authority", "include ORS 450.905 requirements in notice", ["bond election authorized by ORS 450.900"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/e", some 8⟩, [⟨.duty, "district elections authority", "include ballot title in bond notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/a", some 10⟩, [⟨.duty, "elections officer", "publish initiative or referendum notice in newspaper", [], [], "in next available edition", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/b", some 11⟩, [⟨.duty, "elections officer", "publish referred measure notice in newspaper", [], [], "in next available edition", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/c", some 12⟩, [⟨.permission, "elections officer", "publish notice on county website", [], [], "minimum of seven days", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 10, some 11, some 12]⟩

noncomputable def c_s255_115 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.definition, "district", "district in Oregon Constitution Article IV section 1(5)", [], [], "", "", "ORS 255.125 to 255.205", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s255_125 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.purpose, "ORS 255.135 to 255.205", "carry out Oregon Constitution Article IV section 1", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "ORS 255.135 to 255.205", "apply to district initiative or referendum powers", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s255_135 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "petitioner", "file prospective petition with elections officer", [], [], "before circulating petition", "", "", [], ""⟩,
        ⟨.duty, "elections officer", "date and time stamp prospective petition", [], [], "immediately", "", "", [], ""⟩,
        ⟨.duty, "elections officer", "specify circulating petition form; retain prospective petition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.duty, "cover of petition", "designate up to three chief petitioners", [], [], "", "maximum 3 persons", "", [], ""⟩,
        ⟨.duty, "cover of petition", "contain Secretary of State instructions for circulators", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Secretary of State", "adopt circulator instructions by rule", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "cover of referendum petition", "contain title described in ORS 255.145(1)", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "cover of initiative petition", "contain ORS 255.145(3) ballot title", [], ["circuit court reviewed ballot title"], "", "", "", [], ""⟩,
        ⟨.duty, "cover of initiative petition", "contain court certified title", ["circuit court reviewed ballot title"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.duty, "chief petitioners", "declare if persons paid for signatures", [], [], "", "", "with prospective petition", [], ""⟩,
        ⟨.duty, "chief petitioners", "notify filing officer of payment status change", [], [], "within 10 days of knowledge", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/a", some 3⟩, [⟨.effect, "notification requirement", "applies if paid circulators used contrary to statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/b", some 4⟩, [⟨.effect, "notification requirement", "applies if no paid circulators used contrary to statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/a", some 6⟩, [⟨.duty, "initiative signature sheet", "contain caption of ballot title", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "referendum signature sheet", "contain ordinance number and adoption date", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4/b", some 7⟩, [⟨.duty, "signature sheet", "state paid circulator notice", ["persons paid to obtain signatures"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5", some 8⟩, [⟨.duty, "initiative or referendum petition", "use cover reverse side for signatures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "6", some 9⟩, [⟨.prohibition, "elections officer", "count more than 20 signatures per sheet", [], [], "", "maximum 20 signatures", "", [], ""⟩], true⟩,
    ⟨⟨x12, "6/a", some 10⟩, [⟨.duty, "circulator", "certify witnessing each individual signing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "6/b", some 11⟩, [⟨.duty, "circulator", "certify believing each signer registered district elector", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "7", some 12⟩, [⟨.prohibition, "circulators", "gather initiative signatures exceeding two years", [], ["otherwise provided by district ordinance"], "", "2 years", "", [], ""⟩], true⟩,
    ⟨⟨x12, "8", some 13⟩, [⟨.prohibition, "elections officer", "accept petition violating subsection (7)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "9", some 14⟩, [⟨.duty, "petitioner", "file initiative petition not under 90 days before election", [], [], "not under 90 days before election", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "10", some 15⟩, [⟨.duty, "circulator", "carry full measure copy; allow inspection upon request", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s255_140 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "elections officer", "determine constitutional compliance of initiative", [], [], "within 5 business days", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.duty, "elections officer", "proceed under ORS 255.145", ["initiative complies with constitution"], [], "", "", "", [], ""⟩,
        ⟨.duty, "elections officer", "include constitutional compliance statement in publication", ["initiative complies with constitution"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.duty, "elections officer", "notify petitioner by certified mail of noncompliance", ["initiative does not comply"], [], "immediately", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 3⟩, [⟨.right, "dissatisfied elector", "petition circuit court to overturn determination", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "dissatisfied elector", "file petition within seven business days after title filed", ["challenging compliance finding"], [], "within 7 business days", "", "", [], ""⟩,
        ⟨.procedure, "dissatisfied elector", "file petition within seven business days after determination", ["challenging noncompliance finding"], [], "within 7 business days", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 4⟩, [⟨.effect, "circuit court review", "first and final expeditious review", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s255_145 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "elections officer", "authorize circulation containing measure title", [], [], "", "", "prospective referendum petition", [], ""⟩,
        ⟨.duty, "elections officer", "send copy of prospective petition to DA", [], [], "immediately", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.duty, "elections officer", "send prospective initiative copy to DA", [], [], "within 6 business days; if constitutional", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/a", some 3⟩, [⟨.duty, "district attorney", "provide ballot title and send to elections officer", [], [], "within 5 business days", "", "", [], ""⟩,
        ⟨.effect, "district attorney ballot title", "ballot title printed on ballot", [], ["court certifies different", "clerical correction needed"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/b", some 4⟩, [⟨.definition, "clerical correction", "typographical arithmetical or grammatical text error", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 5⟩, [⟨.duty, "elections officer", "furnish ballot title copy to chief petitioner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5/a", some 7⟩, [⟨.duty, "elections officer", "publish receipt notice and review deadline in newspaper", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5/b", some 8⟩, [⟨.permission, "elections officer", "publish receipt notice on county website", [], [], "minimum seven days", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 7, some 8]⟩

noncomputable def c_s255_155 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.right, "dissatisfied elector", "petition circuit court for different ballot title", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "dissatisfied elector", "name DA or elections authority as respondent; file timely", [], [], "within 7 business days", "", "", [], ""⟩,
        ⟨.duty, "circuit court", "review title, hear arguments, certify compliant title", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.duty, "elector filing petition", "notify county clerk in writing of filing", [], [], "by 5 pm next business day", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.effect, "circuit court review", "first and final expeditious review", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s255_165 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [⟨.duty, "initiative petition", "have signatures of at least 15 percent of votes", [], ["specified large districts", "route/schedule/fare"], "", "at least 15 percent", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b", some 2⟩, [⟨.duty, "referendum petition", "have signatures of at least 10 percent of votes", [], ["specified large districts", "route/schedule/fare"], "", "at least 10 percent", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 3⟩, [], true⟩,
    ⟨⟨x16, "2/a", some 4⟩, [⟨.duty, "initiative petition", "have signatures of at least six percent of votes", [], [], "", "at least 6 percent", "specified large districts; not route/schedule/fare", [], ""⟩], true⟩,
    ⟨⟨x16, "2/b", some 5⟩, [⟨.duty, "referendum petition", "have signatures of at least four percent of votes", [], [], "", "at least 4 percent", "specified large districts; not route/schedule/fare", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 6⟩, [⟨.duty, "referendum petitioner", "file petition within 30 days of ordinance adoption", [], ["specified large districts", "route/schedule/fare"], "not later than 30th day", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 7⟩, [⟨.duty, "referendum petitioner", "file petition within 90 days of ordinance adoption", [], [], "not later than 90th day", "", "specified large districts; not route/schedule/fare", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s255_175 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "petitioner", "file petition containing only original signatures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.prohibition, "elections officer", "accept petition with under 100 percent signatures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 2⟩, [⟨.power, "Secretary of State", "designate statistical sampling technique by rule", ["petition signatures exceeding 4500"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "elections officer", "reject petition unless two samplings establish deficiency", ["petition signatures exceeding 4500"], [], "", "", "", [], ""⟩,
        ⟨.duty, "elections officer", "include more signatures in second sampling", ["petition signatures exceeding 4500"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 3⟩, [⟨.power, "Secretary of State", "employ professional assistance for sampling technique", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s255_185 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.duty, "district", "hold measure election on specified date", [], ["district not holding regular elections"], "", "", "petition with verified signatures", [], ""⟩,
        ⟨.effect, "election date", "between next available and first election post 40 days", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.duty, "district", "hold measure election on next available date", [], [], "", "", "district not holding regular district elections", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s255_205 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.duty, "elections officer", "retain signature sheets with copy of measure", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "elections officer", "preserve approved measure permanently and signatures six years", ["measure approved by electors"], [], "", "6 years", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s255_215 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.permission, "elections officer", "give notice by prepaid mail to each elector", [], ["ORS 255.085 newspaper publication"], "", "", "", [], ""⟩,
        ⟨.procedure, "elections officer", "mail notice within three days of ballot title", [], [], "within 3 days of title receipt", "", "", [], ""⟩,
        ⟨.duty, "elections officer", "prove mailing by affidavit stating time and place", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s255_235 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [], true⟩,
    ⟨⟨x21, "1", some 0⟩, [], true⟩,
    ⟨⟨x21, "1/a", some 1⟩, [⟨.procedure, "candidate", "nominate by petition signed by electors", [], ["ORS 255.400 to 255.424"], "", "lesser of 25 or 10 percent", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/b", some 2⟩, [⟨.procedure, "candidate", "nominate by declaration of candidacy with $10 fee", [], ["ORS 255.400 to 255.424"], "", "$10", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 3⟩, [], true⟩,
    ⟨⟨x21, "2/a", some 4⟩, [⟨.procedure, "candidate", "file petition or declaration 40 to 61 days before", ["regular or first board election"], [], "40 to 61 days before election", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/b", some 5⟩, [⟨.procedure, "candidate", "file petition or declaration 40 to 70 days before", ["primary or general election date"], [], "40 to 70 days before election", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 6⟩, [⟨.duty, "nominating petition or declaration", "contain information specified in ORS 249.031", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 7⟩, [], true⟩,
    ⟨⟨x21, "4/a", some 8⟩, [⟨.duty, "Secretary of State", "ensure templates allow candidate race and ethnicity option", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4/b", some 9⟩, [⟨.duty, "Secretary of State", "ensure templates allow candidate residence address limitation option", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "5", some 10⟩, [⟨.duty, "petition or declaration", "state position or zone number", [], [], "", "", "district assigning position or zone numbers", [], ""⟩], true⟩,
    ⟨⟨x21, "6", some 11⟩, [⟨.exemption, "nominating petitions", "ORS 249.009(1)(b) and 249.061 do not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "7", some 12⟩, [⟨.right, "nominee", "withdraw nomination by filing signed written statement", [], [], "by 5 p.m. filing deadline", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s255_245 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.power, "Secretary of State", "provide vacancy nominating schedule by rule", ["vacancy occurs within specified window"], ["ORS 255.400 to 255.424"], "", "", "", [], ""⟩,
        ⟨.permission, "Secretary of State", "waive publication of notice and sample ballots", ["vacancy occurs within specified window"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "require vacancy notice by most reasonable means", ["vacancy occurs within specified window"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s255_288 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.duty, "elections officer", "provide map of proposed boundary changes", [], [], "", "", "boundary question submitted to vote", [], ""⟩], true⟩,
    ⟨⟨x23, "1", some 0⟩, [⟨.procedure, "elections officer", "print boundary map in voters' pamphlet", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.procedure, "elections officer", "include boundary map with ballot", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s255_291 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.duty, "elections authority", "state position or zone number on ballot", [], [], "", "", "district assigning position or zone numbers", [], ""⟩,
        ⟨.duty, "elections authority", "list candidate name only for designated position", [], [], "", "", "district assigning position or zone numbers", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s255_295 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.duty, "elections officer", "prepare and deliver vote abstract", [], [], "not later than 27th day", "", "", [], ""⟩,
        ⟨.duty, "district elections authority", "determine result of election from abstract", [], [], "not later than 45th day", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.power, "elections officer", "issue certificate of election", ["elections authority gave written result notice"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s255_305 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.duty, "district", "pay expenses incurred for district election", [], ["ORS 198.775, 261.210 and 568.542"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.duty, "districts holding same-day election", "equitably apportion election expenses among districts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [], true⟩,
    ⟨⟨x26, "3/a", some 3⟩, [⟨.power, "Secretary of State", "designate expense apportionment formula by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3/b", some 4⟩, [⟨.power, "Secretary of State", "designate chargeable categories of election expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s255_325 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.duty, "Secretary of State", "require noncompliant districts to comply by rule", [], ["ORS 255.400 to 255.424"], "", "", "", [], ""⟩,
        ⟨.power, "Secretary of State", "require adjusting or staggering board member terms", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s255_335 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [], true⟩,
    ⟨⟨x28, "1", some 0⟩, [⟨.duty, "district", "hold regular election on third Tuesday in May", [], ["ORS 255.400 to 255.424"], "each odd-numbered year", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.prohibition, "district", "conduct more than one board election per year", [], ["ORS 255.400 to 255.424"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 2⟩, [⟨.duty, "district", "hold first regular election on next regular date", [], ["ORS 255.400 to 255.424"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "4", some 3⟩, [⟨.effect, "board member term", "commences July 1 next; expires June 30", [], ["ORS 255.400 to 255.424"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "5", some 4⟩, [⟨.duty, "district board", "hold organizational meeting by July 31", [], ["ORS 255.400 to 255.424"], "not later than July 31", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s255_345 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [], true⟩,
    ⟨⟨x29, "1/a", some 1⟩, [⟨.procedure, "district elections authority", "hold special election on second Tuesday in March", [], ["emergency repair measure under subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/b", some 2⟩, [⟨.procedure, "district elections authority", "hold special election on third Tuesday in May", [], ["emergency repair measure under subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/c", some 3⟩, [⟨.procedure, "district elections authority", "hold special election on fourth Tuesday in August", [], ["emergency repair measure under subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/d", some 4⟩, [⟨.procedure, "district elections authority", "hold special election first Tuesday post first Monday November", [], ["emergency repair measure under subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 5⟩, [⟨.permission, "district elections authority", "hold special election on other date by resolution", ["measure finances repairs to damaged property"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 6⟩, [⟨.definition, "district elections authority", "body or officer authorized to call district election", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s255_400 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [], true⟩,
    ⟨⟨x30, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x30, "1/a/A", some 2⟩, [⟨.definition, "board of a qualifying district", "district school board under ORS 332.002", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/a/B", some 3⟩, [⟨.definition, "board of a qualifying district", "board of education service district under 334.003", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/a/C", some 4⟩, [⟨.definition, "board of a qualifying district", "board as defined in ORS 341.005", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/b", some 5⟩, [⟨.exemption, "board of pilot education service district", "excluded from board of a qualifying district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 6⟩, [⟨.definition, "polarized voting", "electoral choices differing between protected class and others", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 7⟩, [⟨.definition, "protected class", "class distinguished by race, color, or language", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4/a", some 9⟩, [], true⟩,
    ⟨⟨x30, "4/a/A", some 10⟩, [⟨.definition, "qualifying district", "school district defined in ORS 332.002", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4/a/B", some 11⟩, [⟨.definition, "qualifying district", "education service district under ORS 334.003", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4/a/C", some 12⟩, [⟨.definition, "qualifying district", "community college district under ORS 341.005", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4/b", some 13⟩, [⟨.exemption, "pilot education service district", "excluded from qualifying district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "5", some 14⟩, [⟨.definition, "qualifying district election", "nomination and election of qualifying district board", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s255_405 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [], true⟩,
    ⟨⟨x31, "1/a", some 1⟩, [⟨.prohibition, "qualifying district", "conduct election impairing protected class voting rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/b", some 2⟩, [⟨.power, "board of qualifying district", "authorize change to electoral system", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board of qualifying district", "consider county clerk recommendations before authorizing change", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 3⟩, [⟨.duty, "Secretary of State", "include statutory information in election manuals", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "publish guide on internet website", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/a", some 4⟩, [⟨.procedure, "elector", "notify board and bring compliance action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/b", some 5⟩, [⟨.procedure, "board and qualifying district", "options and timelines upon receiving notice", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s255_411 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [], true⟩,
    ⟨⟨x32, "1/a", some 1⟩, [⟨.effect, "qualifying district", "violates ORS 255.405", ["polarized voting", "protected class rights impaired"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/b", some 2⟩, [⟨.effect, "qualifying district", "violates ORS 255.405", ["polarized voting", "protected class rights impaired"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 3⟩, [⟨.right, "individual elector", "file action alleging violation", [], [], "", "", "Marion County or district circuit court", [], ""⟩], true⟩,
    ⟨⟨x32, "2/a", some 4⟩, [], true⟩,
    ⟨⟨x32, "2/b", some 5⟩, [], true⟩,
    ⟨⟨x32, "2/c", some 6⟩, [], true⟩,
    ⟨⟨x32, "3", some 7⟩, [], true⟩,
    ⟨⟨x32, "3/a", some 8⟩, [⟨.procedure, "action filed under section", "subject to filing fee under ORS 21.145", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3/b", some 9⟩, [⟨.procedure, "action filed under section", "tried and decided by judge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "4", some 10⟩, [⟨.power, "judge", "find violation without geographic compactness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "5", some 11⟩, [⟨.duty, "court", "analyze qualifying district elections for polarized voting", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "prior elections", "more probative than post-filing elections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "6", some 12⟩, [⟨.effect, "proof of discriminatory intent", "not required to find violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "7", some 13⟩, [], true⟩,
    ⟨⟨x32, "7/a", some 14⟩, [⟨.effect, "history of discrimination", "probative to establish violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "7/b", some 15⟩, [⟨.effect, "dilutive voting practices", "probative to establish violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "7/c", some 16⟩, [⟨.effect, "denial of financial access", "probative to establish violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "7/d", some 17⟩, [⟨.effect, "effects of past discrimination", "probative to establish violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "7/e", some 18⟩, [⟨.effect, "racial appeals in campaigns", "probative to establish violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "8/a", some 20⟩, [⟨.power, "court", "order remedy necessary to cure violation", ["judge finds ORS 255.405 violation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "8/b", some 21⟩, [], true⟩,
    ⟨⟨x32, "8/b/A", some 22⟩, [⟨.prohibition, "court order", "apply to first election after order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "8/b/B", some 23⟩, [⟨.effect, "court order", "apply to subsequent elections", [], ["otherwise ordered by court"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "9", some 24⟩, [⟨.duty, "court", "award prevailing individual fees, costs, expenses", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "qualifying district", "receive costs or expenses", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "award district fees if bad faith found", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 20, some 21, some 22, some 23, some 24]⟩

noncomputable def c_s255_416 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [], true⟩,
    ⟨⟨x33, "1/a", some 1⟩, [⟨.duty, "board of qualifying district", "provide public notice of proposed remedy", [], [], "prior to vote", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/b/A", some 3⟩, [⟨.duty, "board of qualifying district", "hold two public hearings on composition", [], [], "within 60 calendar days; before draft maps", "at least 2 hearings", "", [], ""⟩,
        ⟨.permission, "board of qualifying district", "conduct outreach to encourage public participation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/b/B", some 4⟩, [⟨.procedure, "board of qualifying district", "conduct hearings before draft map drawn", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/c", some 5⟩, [], true⟩,
    ⟨⟨x33, "1/c/A", some 6⟩, [⟨.duty, "board of qualifying district", "make draft maps publicly available", [], [], "prior to vote", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/c/B", some 7⟩, [⟨.duty, "board of qualifying district", "make boundary methodology publicly available", [], [], "prior to vote", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/c/C", some 8⟩, [⟨.duty, "board of qualifying district", "make potential election sequence publicly available", [], [], "prior to vote", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/d", some 9⟩, [⟨.duty, "board of qualifying district", "hold two hearings on draft maps", [], [], "within 60 calendar days; before vote", "at least 2 hearings", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/e/A", some 11⟩, [⟨.duty, "board of qualifying district", "make final map and methodologies available", [], [], "at least seven days before consideration", "7 days", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/e/B", some 12⟩, [⟨.duty, "board of qualifying district", "make revised map and methodologies available", [], [], "at least seven days before consideration", "7 days", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 13⟩, [], true⟩,
    ⟨⟨x33, "2/a", some 14⟩, [⟨.prohibition, "new electoral system", "apply to first election after vote", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2/b", some 15⟩, [⟨.effect, "new electoral system", "apply to subsequent qualifying district elections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 16⟩, [⟨.duty, "board of qualifying district", "consult county clerk and consider recommendations", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s255_424 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.duty, "individual intending to file", "notify board by certified mail", [], [], "prior to filing action", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1/a", some 1⟩, [⟨.procedure, "notice", "be in writing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1/b", some 2⟩, [⟨.procedure, "notice", "identify individual and contact information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1/c", some 3⟩, [⟨.procedure, "notice", "identify protected class", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1/d", some 4⟩, [⟨.procedure, "notice", "include proposed remedy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 5⟩, [⟨.prohibition, "individual sending notice", "commence enforcement action", [], [], "within 90 days of board notice receipt", "90 days", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 6⟩, [⟨.power, "board of qualifying district", "pass resolution of intention to alter system", [], [], "within 90 days of notice receipt", "90 days", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3/a", some 7⟩, [⟨.procedure, "resolution", "set forth specific compliance steps", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3/b", some 8⟩, [⟨.procedure, "resolution", "set forth compliance time frame", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "4", some 9⟩, [⟨.prohibition, "individual sending notice", "commence enforcement action", ["board passes resolution within 90 days"], [], "within 90 days of resolution passage", "90 days", "", [], ""⟩], true⟩,
    ⟨⟨x34, "5/a", some 11⟩, [⟨.right, "individual sending notice", "demand reimbursement of research costs", ["board establishes new electoral system"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "5/a/A", some 12⟩, [⟨.procedure, "demand", "be in writing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "5/a/B", some 13⟩, [⟨.procedure, "demand", "be received within 30 days of resolution", [], [], "", "30 days", "", [], ""⟩], true⟩,
    ⟨⟨x34, "5/a/C", some 14⟩, [⟨.procedure, "demand", "include supporting financial documentation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "5/b", some 15⟩, [⟨.power, "board of qualifying district", "request additional documentation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "6/a", some 17⟩, [], true⟩,
    ⟨⟨x34, "6/a/A", some 18⟩, [⟨.duty, "board of qualifying district", "reimburse reasonable costs", [], [], "within 60 days of demand", "60 days", "", [], ""⟩], true⟩,
    ⟨⟨x34, "6/a/B", some 19⟩, [⟨.duty, "board of qualifying district", "reimburse mutually agreed amount", [], [], "within 60 days of demand", "60 days", "", [], ""⟩], true⟩,
    ⟨⟨x34, "6/b", some 20⟩, [], true⟩,
    ⟨⟨x34, "6/b/A", some 21⟩, [⟨.duty, "board of qualifying district", "reimburse each demanding individual reasonable costs", [], [], "within 60 days of demand", "60 days", "", [], ""⟩], true⟩,
    ⟨⟨x34, "6/b/B", some 22⟩, [⟨.duty, "board of qualifying district", "reimburse each demanding individual agreed amount", [], [], "within 60 days of demand", "60 days", "", [], ""⟩], true⟩,
    ⟨⟨x34, "6/c/A", some 24⟩, [⟨.effect, "total reimbursement amount", "may not exceed $30,000", [], ["small school districts"], "", "up to $30,000", "", [], ""⟩], true⟩,
    ⟨⟨x34, "6/c/B", some 25⟩, [⟨.effect, "total reimbursement amount", "may not exceed $5,000", ["school district with 500 or fewer students"], [], "", "up to $5,000", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 11, some 12, some 13, some 14, some 15, some 17, some 18, some 19, some 20, some 21, some 22, some 24, some 25]⟩

noncomputable def all : List Coverage := [c_s255_005, c_s255_012, c_s255_022, c_s255_035, c_s255_045, c_s255_055, c_s255_062, c_s255_069, c_s255_075, c_s255_085, c_s255_115, c_s255_125, c_s255_135, c_s255_140, c_s255_145, c_s255_155, c_s255_165, c_s255_175, c_s255_185, c_s255_205, c_s255_215, c_s255_235, c_s255_245, c_s255_288, c_s255_291, c_s255_295, c_s255_305, c_s255_325, c_s255_335, c_s255_345, c_s255_400, c_s255_405, c_s255_411, c_s255_416, c_s255_424]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s255_005, c_s255_012, c_s255_022, c_s255_035, c_s255_045, c_s255_055, c_s255_062, c_s255_069, c_s255_075, c_s255_085, c_s255_115, c_s255_125, c_s255_135, c_s255_140, c_s255_145, c_s255_155, c_s255_165, c_s255_175, c_s255_185, c_s255_205, c_s255_215, c_s255_235, c_s255_245, c_s255_288, c_s255_291, c_s255_295, c_s255_305, c_s255_325, c_s255_335, c_s255_345, c_s255_400, c_s255_405, c_s255_411, c_s255_416, c_s255_424].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T255.N0
