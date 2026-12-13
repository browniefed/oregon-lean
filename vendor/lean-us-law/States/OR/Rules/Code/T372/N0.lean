import UsLaw.Kernel.Norm
import States.OR.Code.T372.S0

namespace States.OR.Rules.Code.T372.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T372.«s372.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T372.«s372.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T372.«s372.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T372.«s372.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T372.«s372.045»
noncomputable abbrev x5 : Sec := States.OR.Code.T372.«s372.090»
noncomputable abbrev x6 : Sec := States.OR.Code.T372.«s372.140»
noncomputable abbrev x7 : Sec := States.OR.Code.T372.«s372.150»
noncomputable abbrev x8 : Sec := States.OR.Code.T372.«s372.170»
noncomputable abbrev x9 : Sec := States.OR.Code.T372.«s372.175»
noncomputable abbrev x10 : Sec := States.OR.Code.T372.«s372.180»
noncomputable abbrev x11 : Sec := States.OR.Code.T372.«s372.190»
noncomputable abbrev x12 : Sec := States.OR.Code.T372.«s372.200»
noncomputable abbrev x13 : Sec := States.OR.Code.T372.«s372.210»
noncomputable abbrev x14 : Sec := States.OR.Code.T372.«s372.220»
noncomputable abbrev x15 : Sec := States.OR.Code.T372.«s372.240»
noncomputable abbrev x16 : Sec := States.OR.Code.T372.«s372.260»
noncomputable abbrev x17 : Sec := States.OR.Code.T372.«s372.270»
noncomputable abbrev x18 : Sec := States.OR.Code.T372.«s372.280»
noncomputable abbrev x19 : Sec := States.OR.Code.T372.«s372.310»
noncomputable abbrev x20 : Sec := States.OR.Code.T372.«s372.360»
noncomputable abbrev x21 : Sec := States.OR.Code.T372.«s372.400»
noncomputable abbrev x22 : Sec := States.OR.Code.T372.«s372.410»
noncomputable abbrev x23 : Sec := States.OR.Code.T372.«s372.420»
noncomputable abbrev x24 : Sec := States.OR.Code.T372.«s372.430»
noncomputable abbrev x25 : Sec := States.OR.Code.T372.«s372.450»
noncomputable abbrev x26 : Sec := States.OR.Code.T372.«s372.460»
noncomputable abbrev x27 : Sec := States.OR.Code.T372.«s372.470»
noncomputable abbrev x28 : Sec := States.OR.Code.T372.«s372.480»

noncomputable def c_s372_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "County board", "board of county commissioners or county court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "County", "county where district or greatest highway located", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "District", "highway lighting district formed under this chapter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "District board or board of commissioners", "governing body of a district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.definition, "Highway", "any road or way open to travel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 5⟩, [⟨.definition, "Owner or landowner", "record title holder or recorded contract vendee", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s372_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.power, "abutting owners or electors", "organize highway lighting district", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s372_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.effect, "highway lighting district", "outside or partly inside city limits", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "district boundary lines", "include only territory abutting highway", [], [], "", "at least 600 feet", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s372_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], true⟩,
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "petition for formation", "set forth number of abutting owners", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "petition for formation", "set forth estimated initial costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.duty, "petition for formation", "set forth estimated annual maintenance costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 3⟩, [⟨.duty, "petition for formation", "set forth information informing public", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s372_045 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.power, "county board", "be established as district governing board", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county board", "act as district board thereafter", ["petition requests and district formed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.duty, "county board", "act as district board", ["petition filed requesting it", "after formation"], [], "", "", "", [], ""⟩,
        ⟨.permission, "district board or landowners", "present petition to county board", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "landowners' petition", "signed by 50 percent front footage", [], [], "", "at least 50 percent", "", [], ""⟩,
        ⟨.duty, "landowners", "send petition copy to district board", [], [], "before filing with county board", "", "", [], ""⟩,
        ⟨.duty, "district board", "turn over books records files assets", ["county board becomes governing body"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county board", "become and act as district board", [], [], "upon delivery of records", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s372_090 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], true⟩,
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "county board", "order county engineer inspect proposed project", [], [], "upon filing formation petition", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "county board", "order county engineer file report", [], [], "on or before day specified", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s372_140 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], true⟩,
    ⟨⟨x6, "1", some 0⟩, [⟨.power, "highway lighting district", "make contracts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.power, "highway lighting district", "hold receive and dispose of property", [], [], "", "", "within and without boundaries", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.power, "highway lighting district", "do all acts necessary or convenient", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [⟨.power, "highway lighting district", "sue and be sued", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 4⟩, [⟨.power, "highway lighting district", "exercise local government property powers", [], [], "", "", "within and without boundaries", [], ""⟩], true⟩,
    ⟨⟨x6, "6", some 5⟩, [⟨.power, "highway lighting district", "purchase electric energy poles fixtures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "7", some 6⟩, [], true⟩,
    ⟨⟨x6, "7/a", some 7⟩, [⟨.power, "highway lighting district", "contract for lighting facilities construction maintenance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "7/b", some 8⟩, [⟨.power, "highway lighting district", "contract for lighting facilities renewal upkeep", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "7/c", some 9⟩, [⟨.power, "highway lighting district", "contract for use of lighting facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "8", some 10⟩, [⟨.power, "highway lighting district", "contract with Department of Transportation", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s372_150 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "district", "submit plans to Department of Transportation", [], [], "before acquiring or installing equipment", "", "", [], ""⟩,
        ⟨.power, "Department of Transportation", "approve plans and specifications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.duty, "district", "maintain illumination equipment in cooperation", [], [], "", "", "state highway", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s372_170 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.power, "district", "assess levy and collect assessments", [], [], "", "maximum $1 per front foot", "all taxable real property", [], ""⟩,
        ⟨.duty, "district", "apply proceeds to district purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.power, "district", "assess levy and collect special assessment", [], [], "", "sufficient for initial cost", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s372_175 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.duty, "district", "file approved boundary change", [], [], "", "", "county assessor and Department", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s372_180 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "district board", "estimate assessments and return to officer", [], [], "annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.effect, "district assessments", "payable same time collected by county", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county tax collector", "turn over collected assessments to district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.duty, "county officer", "extend district levy like city taxes", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "district levy", "subject to ORS 310.150 limits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 3⟩, [⟨.effect, "property", "subject to sale for nonpayment", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s372_190 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.exemption, "railroad right of way", "not subject to assessment", [], ["abuts highway at grade crossing"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s372_200 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.effect, "district power", "vested in five commissioners", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county board", "appoint each commissioner for four years", [], ["ORS 372.210"], "", "4-year term", "", [], ""⟩,
        ⟨.duty, "county board", "appoint five commissioners in formation order", [], [], "", "5 commissioners", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.duty, "commissioner", "be elector of district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.power, "county board", "appoint qualified landowner commissioner", ["fewer than 10 registered electors"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s372_210 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "commissioners", "meet and organize taking oath", [], [], "within 10 days after order", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.procedure, "commissioners first appointed", "determine length of terms by lot", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "commissioner terms", "staggered over one to three years", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.duty, "county board", "appoint successor for expiring commissioner", [], [], "each year during December", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 3⟩, [⟨.effect, "commissioner", "automatically disqualified", ["ceases to be elector or owner"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county board", "appoint successor to fill vacancy", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s372_220 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "district board", "hold meetings within district", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "district board", "hold annual regular meeting in January", [], [], "annually in January", "", "", [], ""⟩,
        ⟨.power, "district board", "hold special meetings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.duty, "district board", "choose president secretary and treasurer", [], [], "at time of organization", "", "", [], ""⟩,
        ⟨.effect, "officers", "hold office until January meeting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.effect, "majority of board", "constitutes quorum", [], [], "", "", "", [], ""⟩,
        ⟨.power, "any member", "preside at meeting in president's absence", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s372_240 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.power, "district board", "employ persons at fixed remuneration", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s372_260 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "district board", "deposit district moneys in designated banks", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "district", "pay out moneys by check", ["previously ordered by board vote"], [], "", "", "", [], ""⟩,
        ⟨.duty, "treasurer and president", "sign and countersign checks", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "district", "keep receipt or voucher on file", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.duty, "officers", "make and file annual reports", [], [], "annually", "", "", [], ""⟩,
        ⟨.duty, "district", "publish itemized financial statement in newspaper", [], [], "at least once each year", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s372_270 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.duty, "district board", "enter proceedings in record book", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "district board", "preserve records open to public inspection", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s372_280 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.power, "electors of district", "exercise initiative and referendum powers", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s372_310 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.permission, "landowner", "annex land abutting highway to district", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "petition for annexation", "set forth information required by ORS 372.040", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s372_360 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [], true⟩,
    ⟨⟨x20, "1", some 0⟩, [⟨.duty, "county board", "appoint five electors to first board", [], ["subsection (2)"], "", "", "consolidated district", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.power, "county board", "appoint qualified landowner as commissioner", ["fewer than 10 registered electors"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s372_400 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.right, "landowners within district", "petition county board for area withdrawal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.duty, "county board", "fix hearing on withdrawal petition", ["signed by 10 percent front footage"], [], "31 to 50 days after receipt", "", "", [], ""⟩,
        ⟨.duty, "county board", "publish notice in newspaper twice", [], [], "at least 10 days before hearing", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s372_410 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.duty, "petitioners", "deposit publication and boundary description costs", [], [], "at time of filing petition", "", "", [], ""⟩,
        ⟨.duty, "petitioners", "give written notice to district secretary", [], [], "within five days after filing", "", "", [], ""⟩,
        ⟨.duty, "petitioners", "furnish copy of petition to secretary", [], [], "within five days after filing", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s372_420 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.duty, "county board", "order withdrawal of contiguous area", ["no remonstrance filed at hearing"], [], "", "", "", [], ""⟩,
        ⟨.power, "county board", "deny petition or change boundaries", ["remonstrance filed"], [], "", "", "", [], ""⟩,
        ⟨.power, "county board", "reduce boundaries", ["reduces remonstrance", "meets statutory criteria"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/a", some 1⟩, [⟨.effect, "county board", "find withdrawn lands cannot be benefited", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b", some 2⟩, [⟨.effect, "county board", "find remaining lands meet ORS 372.030", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 3⟩, [⟨.duty, "county board", "enter order withdrawing area", ["petition is granted"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s372_430 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.exemption, "withdrawn area", "free from subsequent assessments and taxes", [], [], "after entry of withdrawal order", "", "", [], ""⟩,
        ⟨.duty, "county", "tax withdrawn area for existing debt", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "proportionate share of debt", "based on pre-withdrawal assessed valuation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s372_450 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [], true⟩,
    ⟨⟨x25, "1", some 0⟩, [⟨.permission, "owners of 50 percent front footage", "initiate district dissolution by petition", [], [], "", "not less than 50 percent", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.permission, "district board", "initiate dissolution by resolution", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s372_460 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [], true⟩,
    ⟨⟨x26, "1/a", some 1⟩, [⟨.duty, "district board", "find outstanding indebtedness and holders", ["dissolution proposed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/b", some 2⟩, [⟨.duty, "district board", "find estimated cost of dissolution", ["dissolution proposed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/c", some 3⟩, [⟨.duty, "district board", "find assets of district", ["dissolution proposed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/d", some 4⟩, [⟨.duty, "district board", "find statement of delinquent tax lands", ["dissolution proposed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/e", some 5⟩, [⟨.duty, "district board", "find unpaid taxes assessments and assets", ["dissolution proposed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 6⟩, [⟨.duty, "district board", "propose plan of dissolution and liquidation", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "district board", "transfer assets to county service district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 7⟩, [⟨.duty, "district board", "file findings and plan with clerk", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s372_470 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.duty, "district board", "file petition or resolution with county", [], [], "after complying with ORS 372.460", "", "", [], ""⟩,
        ⟨.prohibition, "district board", "file proposal without assent or provision", [], ["provision made for payment"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.duty, "county board", "fix time and cause hearing notice", [], [], "30 to 50 days after filing", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/a", some 2⟩, [⟨.duty, "county board", "post notice in three public places", [], [], "at least 15 days before hearing", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/b", some 3⟩, [⟨.duty, "county board", "publish notice in newspaper three times", [], [], "last at least 5 days before", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 4⟩, [⟨.duty, "county board", "include specified dissolution details in notice", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s372_480 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.duty, "county board", "grant petition and order dissolution", ["in best interest of district"], [], "", "", "", [], ""⟩,
        ⟨.power, "county board", "deny dissolution petition", [], [], "", "", "", [], ""⟩,
        ⟨.establishment, "district board", "constitutes board of trustees upon dissolution", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board of trustees", "dispose of property and pay debts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.power, "board of trustees", "convey all assets to service district", ["service district assumes all indebtedness"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 2⟩, [⟨.duty, "board of trustees", "turn over surplus funds to treasurer", [], ["county service district assumption"], "", "", "", [], ""⟩,
        ⟨.power, "board of trustees", "levy taxes to liquidate indebtedness", ["assets insufficient"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "4", some 3⟩, [⟨.duty, "board of trustees", "execute and file sworn dissolution statement", [], [], "upon completing liquidation", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def all : List Coverage := [c_s372_010, c_s372_020, c_s372_030, c_s372_040, c_s372_045, c_s372_090, c_s372_140, c_s372_150, c_s372_170, c_s372_175, c_s372_180, c_s372_190, c_s372_200, c_s372_210, c_s372_220, c_s372_240, c_s372_260, c_s372_270, c_s372_280, c_s372_310, c_s372_360, c_s372_400, c_s372_410, c_s372_420, c_s372_430, c_s372_450, c_s372_460, c_s372_470, c_s372_480]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s372_010, c_s372_020, c_s372_030, c_s372_040, c_s372_045, c_s372_090, c_s372_140, c_s372_150, c_s372_170, c_s372_175, c_s372_180, c_s372_190, c_s372_200, c_s372_210, c_s372_220, c_s372_240, c_s372_260, c_s372_270, c_s372_280, c_s372_310, c_s372_360, c_s372_400, c_s372_410, c_s372_420, c_s372_430, c_s372_450, c_s372_460, c_s372_470, c_s372_480].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T372.N0
