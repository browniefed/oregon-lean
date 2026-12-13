import UsLaw.Kernel.Norm
import States.OR.Code.T182.S0

namespace States.OR.Rules.Code.T182.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T182.«s182.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T182.«s182.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T182.«s182.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T182.«s182.035»
noncomputable abbrev x4 : Sec := States.OR.Code.T182.«s182.040»
noncomputable abbrev x5 : Sec := States.OR.Code.T182.«s182.050»
noncomputable abbrev x6 : Sec := States.OR.Code.T182.«s182.060»
noncomputable abbrev x7 : Sec := States.OR.Code.T182.«s182.072»
noncomputable abbrev x8 : Sec := States.OR.Code.T182.«s182.080»
noncomputable abbrev x9 : Sec := States.OR.Code.T182.«s182.090»
noncomputable abbrev x10 : Sec := States.OR.Code.T182.«s182.100»
noncomputable abbrev x11 : Sec := States.OR.Code.T182.«s182.105»
noncomputable abbrev x12 : Sec := States.OR.Code.T182.«s182.109»
noncomputable abbrev x13 : Sec := States.OR.Code.T182.«s182.112»
noncomputable abbrev x14 : Sec := States.OR.Code.T182.«s182.116»
noncomputable abbrev x15 : Sec := States.OR.Code.T182.«s182.119»
noncomputable abbrev x16 : Sec := States.OR.Code.T182.«s182.151»
noncomputable abbrev x17 : Sec := States.OR.Code.T182.«s182.152»
noncomputable abbrev x18 : Sec := States.OR.Code.T182.«s182.162»
noncomputable abbrev x19 : Sec := States.OR.Code.T182.«s182.164»
noncomputable abbrev x20 : Sec := States.OR.Code.T182.«s182.166»
noncomputable abbrev x21 : Sec := States.OR.Code.T182.«s182.168»
noncomputable abbrev x22 : Sec := States.OR.Code.T182.«s182.365»
noncomputable abbrev x23 : Sec := States.OR.Code.T182.«s182.375»
noncomputable abbrev x24 : Sec := States.OR.Code.T182.«s182.380»
noncomputable abbrev x25 : Sec := States.OR.Code.T182.«s182.385»
noncomputable abbrev x26 : Sec := States.OR.Code.T182.«s182.390»
noncomputable abbrev x27 : Sec := States.OR.Code.T182.«s182.395»
noncomputable abbrev x28 : Sec := States.OR.Code.T182.«s182.400»
noncomputable abbrev x29 : Sec := States.OR.Code.T182.«s182.415»
noncomputable abbrev x30 : Sec := States.OR.Code.T182.«s182.425»
noncomputable abbrev x31 : Sec := States.OR.Code.T182.«s182.435»
noncomputable abbrev x32 : Sec := States.OR.Code.T182.«s182.454»
noncomputable abbrev x33 : Sec := States.OR.Code.T182.«s182.456»
noncomputable abbrev x34 : Sec := States.OR.Code.T182.«s182.460»
noncomputable abbrev x35 : Sec := States.OR.Code.T182.«s182.462»
noncomputable abbrev x36 : Sec := States.OR.Code.T182.«s182.464»
noncomputable abbrev x37 : Sec := States.OR.Code.T182.«s182.466»
noncomputable abbrev x38 : Sec := States.OR.Code.T182.«s182.468»
noncomputable abbrev x39 : Sec := States.OR.Code.T182.«s182.470»
noncomputable abbrev x40 : Sec := States.OR.Code.T182.«s182.472»
noncomputable abbrev x41 : Sec := States.OR.Code.T182.«s182.500»
noncomputable abbrev x42 : Sec := States.OR.Code.T182.«s182.515»
noncomputable abbrev x43 : Sec := States.OR.Code.T182.«s182.525»
noncomputable abbrev x44 : Sec := States.OR.Code.T182.«s182.535»
noncomputable abbrev x45 : Sec := States.OR.Code.T182.«s182.538»
noncomputable abbrev x46 : Sec := States.OR.Code.T182.«s182.542»
noncomputable abbrev x47 : Sec := States.OR.Code.T182.«s182.543»
noncomputable abbrev x48 : Sec := States.OR.Code.T182.«s182.545»
noncomputable abbrev x49 : Sec := States.OR.Code.T182.«s182.550»
noncomputable abbrev x50 : Sec := States.OR.Code.T182.«s182.555»
noncomputable abbrev x51 : Sec := States.OR.Code.T182.«s182.557»

noncomputable def c_s182_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.effect, "board or commission member", "forfeits office", ["fails to attend two consecutive meetings"], ["illness or valid reason judged by Governor"], "", "", "", [], ""⟩,
        ⟨.duty, "Governor", "immediately appoint successor", ["office forfeited"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s182_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], true⟩,
    ⟨⟨x1, "1", some 0⟩, [⟨.duty, "secretary or clerk", "give written meeting notice to members", [], [], "at least 10 days before", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.duty, "secretary or clerk", "report absent members to Governor", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s182_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.prohibition, "state department, board or commission", "knowingly employ person advocating violent overthrow", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.duty, "state department, board or commission", "immediately discharge employee committing prohibited offense", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.right, "person denied or discharged", "appeal under State Personnel Relations Law", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s182_035 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "state agency", "conduct employment records check through State Police", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.effect, "check through LEDS", "meets requirements of section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s182_040 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "state boards and commissions", "pay counties same fees as others", ["supported by fees, fines, licenses, nonproperty taxes"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [], true⟩,
    ⟨⟨x4, "2/a", some 2⟩, [⟨.exemption, "BOLI wage claims services", "ORS 182.040 to 182.060 do not apply", [], ["fees required in ORS 205.320"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b", some 3⟩, [⟨.exemption, "enumerated statutory provisions", "ORS 182.040 to 182.060 do not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s182_050 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.exemption, "state board or commission", "need not pay county in advance", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county officer", "charge fee upon request", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county officer", "supply quarterly itemized statement of services", [], [], "first days of Jan, Apr, Jul, Oct", "", "", [], ""⟩,
        ⟨.duty, "board or commission", "promptly pay amount due county", [], [], "upon receipt of statement", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s182_060 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.duty, "county clerk", "record real property instrument on request", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "return receipt showing legal charge", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s182_072 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.duty, "executive department agency", "require direct payment for licenses by rule", ["contract with public body for licensing", "conditions met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1", some 0⟩, [⟨.effect, "software condition", "functioning licensing software approved by DAS", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.effect, "payment condition", "agency pays public body contract amounts", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s182_080 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.effect, "repeal or amendment of statute", "does not impair prior rights or liabilities", [], ["otherwise specifically provided by law"], "", "", "", [], ""⟩,
        ⟨.power, "Secretary of State", "determine, collect and disburse moneys due", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.appropriation, "unexpended General Fund appropriation", "transferred to Secretary of State", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Secretary of State", "request transfer of agency funds or receipts", ["unexpended appropriation insufficient"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s182_090 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "court", "award petitioner reasonable fees and expenses", ["petitioner prevails", "agency lacked reasonable basis"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.appropriation, "fees and expenses award", "paid from available state agency funds", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "withhold attorney fees from award", ["agency action substantially justified or unjust"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.definition, "civil judicial proceeding", "noncriminal proceeding before court of this state", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s182_100 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.purpose, "State of Oregon", "leader in affirmative action", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "appointive authorities", "implement affirmative action policy in appointments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.duty, "Director of Affirmative Action", "assist appointing authorities in implementing policy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.definition, "affirmative action", "method of eliminating effects of discrimination", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s182_105 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.permission, "state agency", "provide child care tax benefit information", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s182_109 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [], true⟩,
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "state agencies", "review rules and policies regarding disabilities", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "state agencies", "revise rules to reflect positive approach", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.duty, "state agencies", "encourage education about worth of disabled persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.duty, "state agencies", "avoid negative stereotypes and labels in correspondence", [], ["required by statute or federal law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 3⟩, [⟨.duty, "state agencies", "use term \"person with a disability\"", [], ["required by statute or federal law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "5", some 4⟩, [⟨.duty, "state agencies", "develop and seek input from disabled persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "6", some 5⟩, [⟨.duty, "state agencies", "foster corrective measures in media texts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "7", some 6⟩, [⟨.duty, "state agencies", "use \"person with a disability\" in rules", [], [], "on or after January 1, 2006", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s182_112 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.duty, "state agency", "take property title in name of Oregon", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s182_116 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.duty, "public body", "allow selection of multiple races or ethnicities", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s182_119 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "agency of state government", "mail notice to post office box address", ["box address is last known or requested"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.effect, "notice mailed to PO box", "complete and adequate service by mail", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.effect, "noncompliant mailing", "valid if notice received by individual", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 3⟩, [⟨.effect, "subsection (1)", "applies separately to each division keeping addresses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s182_151 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [], true⟩,
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "state agencies", "assess impact on family stability and marriage", [], [], "", "", "formulating policies and rules", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.duty, "state agencies", "assess impact on parental rights and authority", [], [], "", "", "formulating policies and rules", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [⟨.duty, "state agencies", "assess impact on family functions", [], [], "", "", "formulating policies and rules", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 3⟩, [⟨.duty, "state agencies", "assess economic impact on family budget", [], [], "", "", "formulating policies and rules", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 4⟩, [⟨.duty, "state agencies", "assess whether activity suitable for family", [], [], "", "", "formulating policies and rules", [], ""⟩], true⟩,
    ⟨⟨x16, "6", some 5⟩, [⟨.duty, "state agencies", "assess message sent concerning family status", [], [], "", "", "formulating policies and rules", [], ""⟩], true⟩,
    ⟨⟨x16, "7", some 6⟩, [⟨.duty, "state agencies", "assess message sent to young people", [], [], "", "", "formulating policies and rules", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s182_152 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.effect, "ORS 182.151", "creates no enforceable right or benefit", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s182_162 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [], true⟩,
    ⟨⟨x18, "1", some 0⟩, [⟨.definition, "State agency", "meaning given in ORS 358.635", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.definition, "Tribe", "federally recognized Indian tribe in Oregon", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s182_164 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], true⟩,
    ⟨⟨x19, "1/a", some 1⟩, [⟨.duty, "state agency", "identify individuals responsible for tribal programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b", some 2⟩, [⟨.duty, "state agency", "establish process to identify tribal programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/c", some 3⟩, [⟨.duty, "state agency", "promote communication with tribes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/d", some 4⟩, [⟨.duty, "state agency", "promote positive government-to-government relations with tribes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/e", some 5⟩, [⟨.duty, "state agency", "notify agency employees of tribal statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 6⟩, [⟨.duty, "state agency", "include tribal representatives in program development", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 7⟩, [⟨.duty, "state agency", "make reasonable effort to cooperate with tribes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s182_166 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.duty, "DAS", "train agency managers communicating with tribes", [], [], "at least once a year", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.duty, "Governor", "convene meeting with agency and tribal representatives", [], [], "once a year", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.duty, "state agency", "report tribal activities to Governor and Commission", [], [], "no later than December 15 annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/a", some 3⟩, [⟨.effect, "agency report", "must include agency policy under ORS 182.164", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/b", some 4⟩, [⟨.effect, "agency report", "must include responsible individuals' names", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/c", some 5⟩, [⟨.effect, "agency report", "must include tribal program identification process", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/d", some 6⟩, [⟨.effect, "agency report", "must include communication and relation efforts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/e", some 7⟩, [⟨.effect, "agency report", "must include description of required training", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/f", some 8⟩, [⟨.effect, "agency report", "must include employee notification method", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s182_168 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.effect, "ORS 182.162 to 182.168", "creates no right of action or review", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s182_365 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "encourage and reward government efficiency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [], true⟩,
    ⟨⟨x22, "2/a", some 2⟩, [⟨.definition, "Agency or unit", "entity with identifiable separable budget for credit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/b", some 3⟩, [⟨.definition, "Department", "Oregon Department of Administrative Services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/c", some 4⟩, [⟨.definition, "Director", "Director of the Oregon Department of Administrative Services", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s182_375 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.establishment, "State Treasury", "creates State Productivity Improvement Revolving Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "all moneys in fund", "continuously appropriated to DAS for loans, grants", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "interest on fund earnings", "credited to fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [], true⟩,
    ⟨⟨x23, "2/a", some 2⟩, [⟨.appropriation, "DAS Operating Fund", "transfer up to $500,000 to fund", [], [], "", "up to $500,000", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/b", some 3⟩, [⟨.appropriation, "productivity improvement savings", "constitute fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 4⟩, [⟨.appropriation, "agency or unit savings", "50 percent credited to revolving fund", [], [], "", "50 percent", "", [], ""⟩,
        ⟨.appropriation, "agency credit", "treated as continuously appropriated in next biennium", ["not used in savings biennium"], [], "", "", "", [], ""⟩,
        ⟨.exemption, "fund expenditures", "exempt from allotment and budgetary procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 5⟩, [⟨.exemption, "fund expenditures", "not within base budget expenditure limitations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5", some 6⟩, [⟨.effect, "productivity improvement project", "may include authorized training and development", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "6", some 7⟩, [⟨.power, "DAS", "require different repayment schedule for training", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "7", some 8⟩, [⟨.duty, "agencies and units", "report quarterly to DAS on project implementation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s182_380 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.appropriation, "budget savings", "50 percent credited to General Fund or dedicated", [], [], "", "50 percent", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s182_385 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.duty, "state agency or unit", "identify reduced expenses from improved efficiency", [], [], "", "", "in budget for following biennium", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s182_390 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.duty, "agency or unit", "present efficiency plan to DAS for approval", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "authorized loans, grants or funds", "exempt from expenditure limitations and legislative review", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.procedure, "efficiency plan", "include long-range objectives, vacant positions, accomplishments", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s182_395 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.exemption, "new programs mandated or assigned", "ineligible for credit savings under program", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s182_400 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.duty, "DAS", "report on productivity program to Legislative Assembly", [], [], "prior to January 1 odd-numbered years", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s182_415 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [], true⟩,
    ⟨⟨x29, "1", some 0⟩, [⟨.definition, "Furnishings", "furniture for occupancy of household", [], ["specified appliances", "gifts", "executive residence"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.definition, "Housing", "dwellings, apartments, pads on monthly tenancy", [], ["forestry guard stations", "dormitory facilities"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 2⟩, [⟨.definition, "Dormitory", "student housing or specified agency sleeping facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 3⟩, [⟨.definition, "State agency", "meaning given in ORS 291.002", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s182_425 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.duty, "state agency providing housing", "collect rental based on fair rental value", [], ["reductions authorized under ORS 182.435"], "", "", "", [], ""⟩,
        ⟨.procedure, "state agency providing housing", "credit collected rentals to agency's account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.prohibition, "state agency", "provide furnishings with agency housing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 2⟩, [⟨.duty, "state agency", "reexamine fair rental value periodically", [], [], "at least once every five years", "", "", [], ""⟩,
        ⟨.duty, "state agency", "adjust rental annually by real estate changes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4", some 3⟩, [⟨.effect, "determination of net rental", "considered personnel action under ORS 240.086", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s182_435 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.permission, "agency providing housing", "adopt schedule of rental value reductions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/a", some 1⟩, [⟨.effect, "isolation", "reduction up to 20 percent allowed", [], [], "", "up to 20%", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/b", some 2⟩, [⟨.effect, "invasion of privacy", "reduction up to 30 percent allowed", [], [], "", "up to 30%", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/c", some 3⟩, [⟨.effect, "agency need for specific location", "reduction up to 50 percent allowed", [], [], "", "up to 50%", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/d", some 4⟩, [⟨.effect, "inequity with salary", "reduction correcting inequity allowed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 5⟩, [⟨.duty, "agency providing housing", "prepare report on fair rental values", [], [], "", "", "", [], ""⟩,
        ⟨.right, "public", "inspect fair rental value report", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s182_454 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.effect, "listed semi-independent state agencies", "subject to ORS 182.456 to 182.472", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1", some 0⟩, [], true⟩,
    ⟨⟨x32, "2", some 1⟩, [], true⟩,
    ⟨⟨x32, "3", some 2⟩, [], true⟩,
    ⟨⟨x32, "4", some 3⟩, [], true⟩,
    ⟨⟨x32, "5", some 4⟩, [], true⟩,
    ⟨⟨x32, "6", some 5⟩, [], true⟩,
    ⟨⟨x32, "7", some 6⟩, [], true⟩,
    ⟨⟨x32, "8", some 7⟩, [], true⟩,
    ⟨⟨x32, "9", some 8⟩, [], true⟩,
    ⟨⟨x32, "10", some 9⟩, [], true⟩,
    ⟨⟨x32, "11", some 10⟩, [], true⟩,
    ⟨⟨x32, "12", some 11⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s182_456 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [], true⟩,
    ⟨⟨x33, "1", some 0⟩, [⟨.definition, "Board", "semi-independent state agency in ORS 182.454", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [⟨.definition, "License", "forms of permission to pursue regulated occupation", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s182_460 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.exemption, "board", "exempt from specified statutes", [], ["subsections (2) and (3)", "otherwise provided"], "", "", "", [], ""⟩,
        ⟨.effect, "board", "subject to other nonconflicting state agency statutes", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "board's employees", "included in Public Employees Retirement System", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [], true⟩,
    ⟨⟨x34, "2/a", some 2⟩, [⟨.effect, "board", "subject to ORS 240.309 and 240.321", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/b", some 3⟩, [⟨.effect, "board", "subject to ORS 279A.250 to 279A.290", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/c", some 4⟩, [⟨.effect, "board", "subject to ORS 282.210 to 282.230", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2/d", some 5⟩, [⟨.effect, "board", "subject to ORS 293.240", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 6⟩, [⟨.effect, "Oregon Board of Optometry and others", "subject to ORS chapter 240", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "4", some 7⟩, [⟨.power, "board", "contract with state agency for duties", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "state agency", "charge board exceeding actual cost of services", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "state agency", "not required to provide board services", [], ["voluntary agreement or contract"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "5", some 8⟩, [⟨.duty, "board", "adopt personnel, contracting and purchasing policies", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Administrative Services", "review board policies for legal compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "6", some 9⟩, [⟨.right, "directors and employees of board", "receive benefits and retain state employment rights", [], ["otherwise provided by law"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s182_462 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1/a", some 1⟩, [⟨.duty, "board", "adopt biennial budgets using specified classifications", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "board", "budget not subject to legislative approval", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/b", some 2⟩, [⟨.procedure, "board", "adopt budget under ORS chapter 183", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board", "hold public hearing before budget action", [], ["otherwise provided in this paragraph"], "", "", "", [], ""⟩,
        ⟨.duty, "board", "give hearing notice to license holders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/c", some 3⟩, [⟨.duty, "board", "follow GAAP and keep disclosed financial records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/d", some 4⟩, [⟨.duty, "board", "prepare annual financial statement for public", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board", "provide statement to Administrative Services Department", [], [], "within 90 days after fiscal year", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/e", some 5⟩, [⟨.power, "board", "donate civil penalty revenue to General Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 6⟩, [⟨.duty, "specified boards", "present adopted budget to legislative officers", [], [], "by February 1 of odd-numbered years", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s182_464 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.duty, "Secretary of State", "contract with boards on review schedules", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Secretary of State", "contract with or accept review by CPA", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s182_466 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [], true⟩,
    ⟨⟨x37, "1", some 0⟩, [⟨.power, "board", "sue and be sued in own name", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 1⟩, [⟨.power, "board", "enter contracts and handle real personal property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3", some 2⟩, [⟨.power, "board", "fix per diem and pay actual expenses", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board", "fix and pay expenses for advisory members", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "4", some 3⟩, [⟨.power, "board", "set fee amounts and establish rules", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "board", "set fees exceeding necessary function costs", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board", "hold public hearing prior to fee action", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board", "give notice to licensees prior to hearing", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "board", "adopt fees in conjunction with budget", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "5", some 4⟩, [⟨.power, "board", "adopt procedures and requirements governing licenses", [], ["other statutory provisions"], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s182_468 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [⟨.power, "board", "select and appoint administrator", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board", "fix qualifications and compensation for administrator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [⟨.prohibition, "administrator of a board", "be voting member of that board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3", some 2⟩, [⟨.power, "administrator of a board", "employ persons determined necessary by board", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s182_470 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [⟨.duty, "board", "deposit moneys into account under specified statutes", [], ["statute pursuant to ORS 182.462(1)(e)"], "", "", "", [], ""⟩,
        ⟨.appropriation, "account moneys", "continuously appropriated to board for functions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [⟨.power, "board", "invest collected moneys with executive approval", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2/a", some 2⟩, [⟨.effect, "board investments", "limited to investments in ORS 294.035", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2/b", some 3⟩, [⟨.effect, "board investments", "subject to maturity limitations in ORS 294.135", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2/c", some 4⟩, [⟨.effect, "board investments", "subject to prohibitions in ORS 294.145", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "3", some 5⟩, [⟨.appropriation, "interest earned", "available to board per annual budget", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "4", some 6⟩, [⟨.appropriation, "board expenses", "paid from collected or earned moneys", ["approved by chairperson, president, or administrator"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s182_472 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "", none⟩, [⟨.duty, "board", "submit biennial report to designated officials", [], [], "not later than April 1 even-numbered years", "", "", [], ""⟩,
        ⟨.duty, "Legislative Fiscal Officer", "review reports and submit statement to committees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1", some 0⟩, [⟨.procedure, "report", "include most recent audit or review", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2", some 1⟩, [⟨.procedure, "report", "include actual and adopted budgets", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2/a", some 2⟩, [⟨.procedure, "report", "show beginning and ending biennial balances", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2/b", some 3⟩, [⟨.procedure, "report", "describe material changes between biennia", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2/c", some 4⟩, [⟨.procedure, "report", "describe budget public hearing process", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2/d", some 5⟩, [⟨.procedure, "report", "describe current fees and proposed changes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3", some 6⟩, [⟨.procedure, "report", "describe adopted temporary and permanent rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "4", some 7⟩, [⟨.procedure, "report", "describe consumer protection actions taken", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "5", some 8⟩, [⟨.procedure, "report", "describe licensing activities during prior biennium", ["board issues licenses"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "5/a", some 9⟩, [⟨.procedure, "report", "include number of license applications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "5/b", some 10⟩, [⟨.procedure, "report", "include number of licenses issued", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "5/c", some 11⟩, [⟨.procedure, "report", "include number of examinations conducted", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "5/d", some 12⟩, [⟨.procedure, "report", "include average licensing processing time", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "5/e", some 13⟩, [⟨.procedure, "report", "include complaint counts and types", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "5/f", some 14⟩, [⟨.procedure, "report", "include investigation counts and types", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "5/g", some 15⟩, [⟨.procedure, "report", "include complaint resolution counts and types", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "5/h", some 16⟩, [⟨.procedure, "report", "include sanction counts and types", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "5/i", some 17⟩, [⟨.procedure, "report", "include average days to resolve investigation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "6", some 18⟩, [⟨.procedure, "report", "describe all other actions taken", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s182_500 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "1", some 0⟩, [⟨.duty, "executive ombudsman designee", "report quarterly in writing to Governor", [], [], "at least once each quarter", "", "", [], ""⟩,
        ⟨.procedure, "executive ombudsman designee", "include service summary and improvement recommendations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2", some 1⟩, [⟨.duty, "public bodies", "cooperate with and provide information to ombudsman", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "contractor with public body", "cooperate and provide contract-related information", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "executive agency or officer", "consult Attorney General regarding ombudsman disputes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x41, "2/b", some 3⟩, [], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s182_515 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "", none⟩, [], true⟩,
    ⟨⟨x42, "1", some 0⟩, [⟨.definition, "Agency", "specified corrections, youth, and health authorities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x42, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x42, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x42, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x42, "2", some 5⟩, [⟨.definition, "Cost-effective", "benefits exceed costs using CJC tool", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "3", some 6⟩, [⟨.definition, "Evidence-based program", "program using scientific research that is cost-effective", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "3/a", some 7⟩, [], true⟩,
    ⟨⟨x42, "3/b", some 8⟩, [], true⟩,
    ⟨⟨x42, "4/a", some 10⟩, [⟨.definition, "Program", "crime reduction or youth intervention service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "4/a/A", some 11⟩, [], true⟩,
    ⟨⟨x42, "4/a/B", some 12⟩, [], true⟩,
    ⟨⟨x42, "4/a/C", some 13⟩, [], true⟩,
    ⟨⟨x42, "4/b", some 14⟩, [⟨.exemption, "educational or basic medical programs", "excluded from definition of Program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "4/b/A", some 15⟩, [], true⟩,
    ⟨⟨x42, "4/b/B", some 16⟩, [], true⟩,
    ⟨⟨x42, "5", some 17⟩, [⟨.definition, "Scientifically based research", "research obtaining reliable knowledge through empirical methods", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "5/a", some 18⟩, [], true⟩,
    ⟨⟨x42, "5/b", some 19⟩, [], true⟩,
    ⟨⟨x42, "5/c", some 20⟩, [], true⟩,
    ⟨⟨x42, "5/d", some 21⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s182_525 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "1", some 0⟩, [⟨.duty, "agency", "spend at least 75 percent on evidence-based", [], [], "", "at least 75%", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2", some 1⟩, [⟨.duty, "agency", "submit biennial report on program expenditures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2/a", some 2⟩, [⟨.procedure, "agency", "include assessment of each expended program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2/b", some 3⟩, [⟨.procedure, "agency", "include state money percentage on evidence-based", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2/c", some 4⟩, [⟨.procedure, "agency", "include federal and other money percentage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2/d", some 5⟩, [⟨.procedure, "agency", "include description of compliance efforts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "3", some 6⟩, [⟨.procedure, "agency", "submit report to interim legislative committee", [], [], "by September 30 of even-numbered years", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "4", some 7⟩, [⟨.duty, "Legislative Assembly", "consider noncompliance when making future appropriations", ["spending over 25 percent non-evidence-based"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "5", some 8⟩, [⟨.power, "agency", "adopt rules to carry out section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s182_535 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "", none⟩, [], true⟩,
    ⟨⟨x44, "1", some 0⟩, [⟨.definition, "Community-supported natural resource collaborative", "collaborative group meeting specified public requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x44, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x44, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x44, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x44, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x44, "1/f", some 6⟩, [], true⟩,
    ⟨⟨x44, "2", some 7⟩, [⟨.definition, "Environmental burden", "environmental and health risks from cumulative effects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "2/a", some 8⟩, [], true⟩,
    ⟨⟨x44, "2/b", some 9⟩, [], true⟩,
    ⟨⟨x44, "2/c", some 10⟩, [], true⟩,
    ⟨⟨x44, "3", some 11⟩, [⟨.definition, "Environmental justice", "equal protection, fair treatment and meaningful involvement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "4", some 12⟩, [⟨.definition, "Environmental justice community", "communities of color, lower-income, or harmed communities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "5", some 13⟩, [⟨.definition, "Equity analysis", "analysis to evaluate environmental justice considerations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "6", some 14⟩, [⟨.definition, "Fair treatment", "no group bears disproportionate negative consequences", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "7", some 15⟩, [⟨.definition, "Meaningful involvement", "effective public involvement meeting specified criteria", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "7/a", some 16⟩, [], true⟩,
    ⟨⟨x44, "7/b", some 17⟩, [], true⟩,
    ⟨⟨x44, "7/c", some 18⟩, [], true⟩,
    ⟨⟨x44, "7/d", some 19⟩, [], true⟩,
    ⟨⟨x44, "8", some 20⟩, [⟨.definition, "Natural resource agency", "specified Oregon departments, commissions, and boards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "9", some 21⟩, [⟨.definition, "Remote community", "community with low density, high remoteness", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s182_538 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "1", some 0⟩, [⟨.establishment, "Governor", "establishes Environmental Justice Council", [], [], "", "", "office of the Governor", [], ""⟩,
        ⟨.duty, "Governor", "appoint 13 members to council", [], [], "", "13 members", "", [], ""⟩,
        ⟨.duty, "Governor", "appoint members representing diverse groups", [], [], "", "", "Oregon", [], ""⟩], true⟩,
    ⟨⟨x45, "1/a", some 1⟩, [⟨.duty, "Governor", "appoint eight members with specified expertise", [], [], "", "8 members", "", [], ""⟩], true⟩,
    ⟨⟨x45, "1/a/A", some 2⟩, [], true⟩,
    ⟨⟨x45, "1/a/B", some 3⟩, [], true⟩,
    ⟨⟨x45, "1/a/C", some 4⟩, [], true⟩,
    ⟨⟨x45, "1/a/D", some 5⟩, [], true⟩,
    ⟨⟨x45, "1/a/E", some 6⟩, [], true⟩,
    ⟨⟨x45, "1/a/F", some 7⟩, [], true⟩,
    ⟨⟨x45, "1/a/G", some 8⟩, [], true⟩,
    ⟨⟨x45, "1/a/H", some 9⟩, [], true⟩,
    ⟨⟨x45, "1/a/I", some 10⟩, [], true⟩,
    ⟨⟨x45, "1/a/J", some 11⟩, [], true⟩,
    ⟨⟨x45, "1/a/K", some 12⟩, [], true⟩,
    ⟨⟨x45, "1/a/L", some 13⟩, [], true⟩,
    ⟨⟨x45, "1/b", some 14⟩, [⟨.duty, "Governor", "appoint members representing remote, rural, coastal communities", [], [], "", "at least 3 members", "", [], ""⟩,
        ⟨.power, "Governor", "solicit nominations from natural resource collaboratives", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "1/c", some 15⟩, [⟨.duty, "Governor", "appoint member nominated by Asian Pacific Commission", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x45, "1/d", some 16⟩, [⟨.duty, "Governor", "appoint member nominated by Black Affairs Commission", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x45, "1/e", some 17⟩, [⟨.duty, "Governor", "appoint member nominated by Hispanic Affairs Commission", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x45, "1/f", some 18⟩, [⟨.duty, "Governor", "appoint member nominated by Indian Services Commission", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x45, "1/g", some 19⟩, [⟨.duty, "Governor", "appoint youth representative aged 16 to 24", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x45, "2", some 20⟩, [⟨.duty, "council", "submit annual report to Governor and legislature", [], [], "annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "3", some 21⟩, [⟨.effect, "member term", "four years", [], ["youth representative term two years"], "", "4 years", "", [], ""⟩,
        ⟨.effect, "member", "serves at pleasure of Governor", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Governor", "appoint successor before term expiration", [], [], "begins January 1", "", "", [], ""⟩,
        ⟨.permission, "member", "be reappointed", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Governor", "fill vacancy for unexpired term", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "4", some 22⟩, [⟨.right, "council member", "compensation and expenses under ORS 292.495", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Governor", "claims paid from appropriated funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "5", some 23⟩, [⟨.duty, "council", "elect chairperson and vice chairperson", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "6", some 24⟩, [⟨.effect, "majority of council members", "constitutes quorum", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "7", some 25⟩, [⟨.duty, "council", "meet at specified times and places", [], [], "", "at least once every 3 months", "", [], ""⟩,
        ⟨.duty, "council", "meet upon call of chair or majority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "8", some 26⟩, [⟨.power, "office of the Governor", "enter interagency agreement with DEQ", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "9", some 27⟩, [⟨.duty, "natural resource and state agencies", "assist council and furnish information", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27]⟩

noncomputable def c_s182_542 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "1", some 0⟩, [], true⟩,
    ⟨⟨x46, "1/a", some 1⟩, [⟨.duty, "Environmental Justice Council", "advise and provide biannual report", [], [], "", "", "to Governor", [], ""⟩], true⟩,
    ⟨⟨x46, "1/b", some 2⟩, [⟨.duty, "Environmental Justice Council", "advise natural resource agencies on environmental justice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "1/c", some 3⟩, [⟨.duty, "Environmental Justice Council", "identify environmental justice communities with agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "1/d", some 4⟩, [⟨.duty, "Environmental Justice Council", "meet with communities and make recommendations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "1/e", some 5⟩, [⟨.duty, "Environmental Justice Council", "define environmental justice issues in state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "1/f", some 6⟩, [⟨.duty, "Environmental Justice Council", "provide consultation and review of proposed rules", ["requested by natural resource agency"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2", some 7⟩, [⟨.power, "council", "form work groups or consult with stakeholders", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s182_543 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "1", some 0⟩, [⟨.duty, "Environmental Justice Council", "identify items in report to officials", [], [], "", "", "Governor and Legislative Assembly", [], ""⟩], true⟩,
    ⟨⟨x47, "1/a", some 1⟩, [⟨.duty, "Environmental Justice Council", "provide state agency mapping tool guidance", [], [], "", "", "in report", [], ""⟩], true⟩,
    ⟨⟨x47, "1/b", some 2⟩, [⟨.duty, "Environmental Justice Council", "provide public participation best practices", [], [], "", "", "in report", [], ""⟩], true⟩,
    ⟨⟨x47, "1/c", some 3⟩, [⟨.duty, "Environmental Justice Council", "provide community consultation recommendations", [], [], "", "", "in report", [], ""⟩], true⟩,
    ⟨⟨x47, "1/d", some 4⟩, [⟨.duty, "Environmental Justice Council", "provide disparity reduction recommendations", [], [], "", "", "in report", [], ""⟩], true⟩,
    ⟨⟨x47, "1/e", some 5⟩, [⟨.duty, "Environmental Justice Council", "provide community identification guidelines", [], [], "", "", "in report", [], ""⟩], true⟩,
    ⟨⟨x47, "1/f", some 6⟩, [⟨.duty, "Environmental Justice Council", "provide benefit and burden evaluation guidelines", [], [], "", "", "in report", [], ""⟩], true⟩,
    ⟨⟨x47, "2", some 7⟩, [], true⟩,
    ⟨⟨x47, "2/a", some 8⟩, [⟨.permission, "council", "recommend approaches to integrate burden analysis", [], [], "", "", "in report", [], ""⟩], true⟩,
    ⟨⟨x47, "2/b", some 9⟩, [⟨.permission, "council", "include equity analysis methods in report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "2/c", some 10⟩, [⟨.permission, "council", "include data collection best practices in report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "2/d", some 11⟩, [⟨.permission, "council", "recommend criteria for research gaps in report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "3", some 12⟩, [⟨.duty, "council", "review and update report with agencies", [], [], "at least once every 5 years", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s182_545 : Coverage :=
  ⟨x48, [
    ⟨⟨x48, "", none⟩, [⟨.duty, "each natural resource agency", "ensure public participation in agency decisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "1", some 0⟩, [⟨.duty, "each natural resource agency", "consider environmental justice effects when acting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "2", some 1⟩, [⟨.duty, "each natural resource agency", "hold convenient hearings for affected communities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "3", some 2⟩, [⟨.duty, "each natural resource agency", "engage in public outreach in affected communities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "4", some 3⟩, [⟨.duty, "each natural resource agency", "create public advocate position", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "4/a", some 4⟩, [⟨.duty, "public advocate", "encourage public participation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "4/b", some 5⟩, [⟨.duty, "public advocate", "ensure agency considers environmental justice issues", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "4/c", some 6⟩, [⟨.duty, "public advocate", "inform agency of decision effects", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s182_550 : Coverage :=
  ⟨x49, [
    ⟨⟨x49, "", none⟩, [⟨.duty, "directors of natural resource agencies", "report annually on environmental justice efforts", [], [], "annually; s:to Council and Governor", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "1", some 0⟩, [], true⟩,
    ⟨⟨x49, "2", some 1⟩, [], true⟩,
    ⟨⟨x49, "3", some 2⟩, [], true⟩,
    ⟨⟨x49, "4", some 3⟩, [], true⟩,
    ⟨⟨x49, "5", some 4⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s182_555 : Coverage :=
  ⟨x50, [
    ⟨⟨x50, "1", some 0⟩, [⟨.duty, "Environmental Justice Council and entities", "develop environmental justice mapping tool", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "2", some 1⟩, [⟨.duty, "Environmental Justice Council", "conduct inclusive community engagement process", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Environmental Justice Council", "hold at least six regional meetings", [], [], "", "at least 6 meetings", "", [], ""⟩], true⟩,
    ⟨⟨x50, "2/a", some 2⟩, [⟨.duty, "Environmental Justice Council", "present work plan and proposals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "2/b", some 3⟩, [⟨.duty, "Environmental Justice Council", "receive community input and feedback", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "2/b/A", some 4⟩, [], true⟩,
    ⟨⟨x50, "2/b/B", some 5⟩, [], true⟩,
    ⟨⟨x50, "2/b/C", some 6⟩, [], true⟩,
    ⟨⟨x50, "2/b/D", some 7⟩, [], true⟩,
    ⟨⟨x50, "2/b/E", some 8⟩, [], true⟩,
    ⟨⟨x50, "2/b/F", some 9⟩, [], true⟩,
    ⟨⟨x50, "3", some 10⟩, [⟨.duty, "environmental justice mapping tool", "meet specified base and access requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "3/a", some 11⟩, [], true⟩,
    ⟨⟨x50, "3/b", some 12⟩, [], true⟩,
    ⟨⟨x50, "3/c", some 13⟩, [], true⟩,
    ⟨⟨x50, "3/d", some 14⟩, [], true⟩,
    ⟨⟨x50, "3/e", some 15⟩, [], true⟩,
    ⟨⟨x50, "4", some 16⟩, [⟨.duty, "office of Enterprise Information Services", "recommend data quality standards and methodologies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "5", some 17⟩, [⟨.duty, "council", "contract with INR to maintain tool", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "6", some 18⟩, [⟨.duty, "council", "review and update mapping tool", [], [], "at least once every 4 years", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s182_557 : Coverage :=
  ⟨x51, [
    ⟨⟨x51, "1", some 0⟩, [⟨.power, "natural resource agencies", "consider mapping tool results in rulemaking", [], ["subsection (2) of this section"], "", "", "", [], ""⟩,
        ⟨.duty, "natural resource agencies", "consider report recommendations when utilizing tool", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "2", some 1⟩, [⟨.power, "natural resource agency", "use mapping tool for enumerated purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x51, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x51, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x51, "2/d", some 5⟩, [], true⟩,
    ⟨⟨x51, "3/a", some 7⟩, [⟨.effect, "environmental justice mapping tool", "may inform policies and provide information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "3/b", some 8⟩, [⟨.effect, "environmental justice mapping tool", "is informational only", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "natural resource agency", "use mapping tool in permit decisions", [], ["required by state or federal law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "3/c", some 9⟩, [⟨.effect, "ORS 182.535 to 182.557", "does not limit agency authority", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9]⟩

noncomputable def all : List Coverage := [c_s182_010, c_s182_020, c_s182_030, c_s182_035, c_s182_040, c_s182_050, c_s182_060, c_s182_072, c_s182_080, c_s182_090, c_s182_100, c_s182_105, c_s182_109, c_s182_112, c_s182_116, c_s182_119, c_s182_151, c_s182_152, c_s182_162, c_s182_164, c_s182_166, c_s182_168, c_s182_365, c_s182_375, c_s182_380, c_s182_385, c_s182_390, c_s182_395, c_s182_400, c_s182_415, c_s182_425, c_s182_435, c_s182_454, c_s182_456, c_s182_460, c_s182_462, c_s182_464, c_s182_466, c_s182_468, c_s182_470, c_s182_472, c_s182_500, c_s182_515, c_s182_525, c_s182_535, c_s182_538, c_s182_542, c_s182_543, c_s182_545, c_s182_550, c_s182_555, c_s182_557]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s182_010, c_s182_020, c_s182_030, c_s182_035, c_s182_040, c_s182_050, c_s182_060, c_s182_072, c_s182_080, c_s182_090, c_s182_100, c_s182_105, c_s182_109, c_s182_112, c_s182_116, c_s182_119, c_s182_151, c_s182_152, c_s182_162, c_s182_164, c_s182_166, c_s182_168, c_s182_365, c_s182_375, c_s182_380, c_s182_385, c_s182_390, c_s182_395, c_s182_400, c_s182_415, c_s182_425, c_s182_435, c_s182_454, c_s182_456, c_s182_460, c_s182_462, c_s182_464, c_s182_466, c_s182_468, c_s182_470, c_s182_472, c_s182_500, c_s182_515, c_s182_525, c_s182_535, c_s182_538, c_s182_542, c_s182_543, c_s182_545, c_s182_550, c_s182_555].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s182_557].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T182.N0
