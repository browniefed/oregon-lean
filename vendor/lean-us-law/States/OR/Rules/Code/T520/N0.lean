import UsLaw.Kernel.Norm
import States.OR.Code.T520.S0

namespace States.OR.Rules.Code.T520.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T520.«s520.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T520.«s520.017»
noncomputable abbrev x2 : Sec := States.OR.Code.T520.«s520.025»
noncomputable abbrev x3 : Sec := States.OR.Code.T520.«s520.027»
noncomputable abbrev x4 : Sec := States.OR.Code.T520.«s520.035»
noncomputable abbrev x5 : Sec := States.OR.Code.T520.«s520.045»
noncomputable abbrev x6 : Sec := States.OR.Code.T520.«s520.055»
noncomputable abbrev x7 : Sec := States.OR.Code.T520.«s520.095»
noncomputable abbrev x8 : Sec := States.OR.Code.T520.«s520.097»
noncomputable abbrev x9 : Sec := States.OR.Code.T520.«s520.125»
noncomputable abbrev x10 : Sec := States.OR.Code.T520.«s520.145»
noncomputable abbrev x11 : Sec := States.OR.Code.T520.«s520.155»
noncomputable abbrev x12 : Sec := States.OR.Code.T520.«s520.165»
noncomputable abbrev x13 : Sec := States.OR.Code.T520.«s520.175»
noncomputable abbrev x14 : Sec := States.OR.Code.T520.«s520.210»
noncomputable abbrev x15 : Sec := States.OR.Code.T520.«s520.220»
noncomputable abbrev x16 : Sec := States.OR.Code.T520.«s520.230»
noncomputable abbrev x17 : Sec := States.OR.Code.T520.«s520.240»
noncomputable abbrev x18 : Sec := States.OR.Code.T520.«s520.260»
noncomputable abbrev x19 : Sec := States.OR.Code.T520.«s520.270»
noncomputable abbrev x20 : Sec := States.OR.Code.T520.«s520.280»
noncomputable abbrev x21 : Sec := States.OR.Code.T520.«s520.290»
noncomputable abbrev x22 : Sec := States.OR.Code.T520.«s520.300»
noncomputable abbrev x23 : Sec := States.OR.Code.T520.«s520.310»
noncomputable abbrev x24 : Sec := States.OR.Code.T520.«s520.320»
noncomputable abbrev x25 : Sec := States.OR.Code.T520.«s520.330»
noncomputable abbrev x26 : Sec := States.OR.Code.T520.«s520.340»
noncomputable abbrev x27 : Sec := States.OR.Code.T520.«s520.350»
noncomputable abbrev x28 : Sec := States.OR.Code.T520.«s520.991»

noncomputable def c_s520_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "condensate", "liquid hydrocarbons originally in gaseous phase", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "field", "area underlaid by pools", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "gas", "all natural gas and fluid hydrocarbons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "information hole", "hole drilled for information purposes only", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.definition, "oil", "crude petroleum and other liquid hydrocarbons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 5⟩, [⟨.definition, "person", "natural person, entity, or public body", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 6⟩, [⟨.definition, "pool", "underground reservoir with oil or gas", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8", some 7⟩, [⟨.definition, "owner", "person with right to drill pool", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "9", some 8⟩, [⟨.definition, "protect correlative rights", "afford reasonable opportunity to recover gas", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "10", some 9⟩, [⟨.definition, "seismic program", "collection of seismic exploration data", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "11", some 10⟩, [⟨.definition, "sidetrack", "reenter well to deviate well bore", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "12", some 11⟩, [⟨.definition, "unit area", "pools under unit operation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "13", some 12⟩, [⟨.definition, "underground reservoir", "subsurface formation suitable for gas storage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "14", some 13⟩, [⟨.definition, "underground storage", "injecting, storing, and withdrawing natural gas", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15", some 14⟩, [], true⟩,
    ⟨⟨x0, "15/a", some 15⟩, [⟨.definition, "waste of oil or gas", "improper dissipation of reservoir energy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15/b", some 16⟩, [⟨.definition, "waste of oil or gas", "inefficient storing causing unnecessary loss", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "16/a", some 18⟩, [⟨.definition, "well", "well drilled for oil or gas", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "16/b", some 19⟩, [⟨.definition, "well", "includes exploratory well for new pool", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "16/c", some 20⟩, [⟨.definition, "well", "excludes information hole or seismic hole", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 18, some 19, some 20]⟩

noncomputable def c_s520_017 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.effect, "application fee to drill well", "$5,000", [], [], "", "$5,000", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.effect, "fee to modify permit", "$5,000", [], [], "", "$5,000", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/c", some 3⟩, [⟨.effect, "annual renewal fee for permit", "$4,000", [], [], "", "$4,000", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/d", some 4⟩, [⟨.effect, "application fee for information hole", "up to $2,500 per five holes", [], [], "", "up to $2,500", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/e", some 5⟩, [⟨.effect, "approval fee for seismic program", "up to $2,500", [], [], "", "up to $2,500", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/f", some 6⟩, [⟨.duty, "permittee requesting transfer", "pay nonrefundable fee of $5,000", [], [], "at time of request", "$5,000", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 7⟩, [⟨.power, "governing board of department", "specify fee schedule for field designation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 8⟩, [⟨.appropriation, "department", "pay received moneys into State Treasury", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s520_025 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.prohibition, "any person", "drill or use unpermitted well", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "permittee", "maintain well under permit until reclaimed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.duty, "permittee", "provide department with annual report", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "permittee", "renew well permit by paying fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/a", some 3⟩, [⟨.duty, "department", "issue permit", ["methods and equipment comply with law"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b", some 4⟩, [⟨.power, "department", "refuse or revoke permit", ["methods or equipment noncompliant"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4]⟩

noncomputable def c_s520_027 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.prohibition, "any person", "drill hole without approval and fee", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "applicant", "submit application on department form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "person issued approval", "comply with approval terms and laws", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "department", "require information from seismic programs", [], [], "", "", "", [], ""⟩,
        ⟨.power, "department", "require submittal of information hole data", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "submittal of information hole data", "trade secret exempt from public disclosure", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s520_035 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.prohibition, "any person", "waste oil or gas", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s520_045 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.power, "State Department of Geology", "determine whether waste exists or threatens", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1", some 0⟩, [⟨.power, "State Department of Geology", "collect data", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.power, "State Department of Geology", "make investigations and inspections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.power, "State Department of Geology", "examine properties, leases, books and records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.power, "State Department of Geology", "examine, check, test and gauge wells", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 4⟩, [⟨.power, "State Department of Geology", "hold hearings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6", some 5⟩, [⟨.power, "State Department of Geology", "provide for records and reports", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "7", some 6⟩, [⟨.power, "State Department of Geology", "take action to enforce chapter", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s520_055 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.power, "governing board of department", "jurisdiction over persons and property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.power, "governing board of department", "adopt rules for surveys and sulfur", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s520_095 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.power, "governing board and department", "adopt rules and issue orders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1", some 0⟩, [⟨.power, "governing board and department", "regulate drilling, casing, plugging, and bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.power, "governing board and department", "compel filing of well logs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.power, "governing board and department", "prevent wells causing injury to property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 3⟩, [⟨.power, "governing board and department", "prevent drowning and irregular encroachment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 4⟩, [⟨.power, "governing board and department", "require efficient gas-oil ratios", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6", some 5⟩, [⟨.power, "governing board and department", "prevent blowouts, caving and seepage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "7", some 6⟩, [⟨.power, "governing board and department", "prevent fires", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "8", some 7⟩, [⟨.power, "governing board and department", "identify ownership of wells and facilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "9", some 8⟩, [⟨.power, "governing board and department", "regulate well stimulation and chemical treatment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "10", some 9⟩, [⟨.power, "governing board and department", "regulate secondary recovery methods", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "11", some 10⟩, [⟨.power, "governing board and department", "require filing of production volumes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "12", some 11⟩, [⟨.power, "governing board and department", "require protection of ground water", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "13", some 12⟩, [⟨.power, "governing board and department", "require disposal of salt water waste", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "14", some 13⟩, [⟨.power, "governing board and department", "require adequate well logging", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "15", some 14⟩, [⟨.power, "governing board and department", "regulate underground storage of natural gas", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "16", some 15⟩, [⟨.power, "governing board and department", "require mitigation of drilling impacts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "17", some 16⟩, [⟨.power, "governing board and department", "require performance bonds and financial security", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "18", some 17⟩, [⟨.power, "governing board and department", "regulate exploratory wells", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "19", some 18⟩, [⟨.power, "governing board and department", "regulate surveys and submerged resource removal", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s520_097 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.effect, "well logs and records", "trade secrets exempt from public disclosure", [], ["waived or court order"], "two years from abandonment", "", "", [], ""⟩,
        ⟨.prohibition, "department", "disclose drill cuttings and cores", [], ["waived or court order"], "two years from abandonment", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.power, "department", "extend nondisclosure period up to five years", [], [], "", "up to five years", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s520_125 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.power, "governing board", "summon witnesses, administer oaths, require records examination", [], [], "", "", "hearing or investigation before board", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.duty, "circuit court", "issue order to show cause for contempt", ["application by board for noncompliance"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.power, "governing board", "cause depositions of witnesses taken", [], [], "", "", "depositions in civil suits", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s520_145 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.right, "adversely affected person", "obtain judicial review under ORS chapter 183", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s520_155 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.prohibition, "person", "make false entry, omit entries, destroy records", ["evading chapter, rule, or order"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s520_165 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.prohibition, "person", "knowingly aid or abet chapter violation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s520_175 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.power, "governing board", "bring action to restrain violation", [], [], "", "", "circuit court where violation occurs", [], ""⟩,
        ⟨.power, "circuit court", "grant temporary or final injunctive relief", [], [], "", "", "without bond", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.right, "adversely affected person", "bring action to restrain violation", ["board fails within 60 days"], [], "after 60 days from request", "", "", [], ""⟩,
        ⟨.duty, "adversely affected person", "make board a party defendant", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "grant injunctive relief without bond", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s520_210 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "governing board", "establish spacing units for pool or field", ["necessary to prevent waste"], [], "", "", "", [], ""⟩,
        ⟨.power, "governing board", "divide pool into zones and units", ["necessary to prevent waste"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "governing board", "establish spacing units for injection/storage wells", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.effect, "spacing units", "result in efficient development; not smaller maximum", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.duty, "spacing order", "specify size, shape, and well location", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "owner", "apply for alternative well location", ["paying quantities or hazard burden"], [], "", "", "", [], ""⟩,
        ⟨.duty, "department", "notify adjacent mineral owners of application", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "adjacent mineral owner", "request hearing by board", [], [], "within 20 days in writing", "", "", [], ""⟩,
        ⟨.power, "department", "issue order approving drilling site", ["no hearing requested in 20 days"], [], "after 20 days", "", "", [], ""⟩,
        ⟨.duty, "board or department", "include provisions preventing excess production in order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 3⟩, [⟨.effect, "order establishing spacing units", "cover all lands underlaid by pool", [], [], "", "", "", [], ""⟩,
        ⟨.power, "governing board", "modify order to include additional areas", [], [], "", "", "", [], ""⟩,
        ⟨.power, "governing board", "modify order to increase size or wells", ["prevent waste, protect rights, efficient drainage"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s520_220 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.permission, "interested persons", "integrate tracts or interests in spacing unit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.duty, "governing board", "issue order integrating tracts or interests", ["application of interested person", "no voluntary"], [], "", "", "", [], ""⟩,
        ⟨.power, "governing board", "prescribe terms integrating royalty interests deemed integrated", ["in absence of voluntary agreement"], [], "", "", "", [], ""⟩,
        ⟨.effect, "integration order", "shall be just and reasonable", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s520_230 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.effect, "unit or cooperative development agreement", "authorized and not in restraint of trade", ["approved by governing board"], [], "", "", "", [], ""⟩,
        ⟨.effect, "failure to submit agreement", "does not imply violation of antitrust laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.permission, "parties", "submit unit development agreement for board approval", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "board approval", "constitutes complete defense to antitrust violation", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "failure to submit agreement", "does not imply violation of antitrust laws", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s520_240 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.power, "Department of State Lands lessees", "unite in cooperative or unit plan", ["determined necessary or advisable by department"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.power, "Department of State Lands", "alter lease requirements and make regulations", ["consent of holders of leases"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s520_260 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.permission, "governing board", "hold hearing on unit operation need", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "governing board", "hold hearing on unit operation need", ["application of any interested person"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.duty, "governing board", "order unit operation of pool", ["subsection 2/a and 2/b met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/a", some 2⟩, [⟨.effect, "board finding", "unit operation necessary to increase ultimate recovery", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/b", some 3⟩, [⟨.effect, "board finding", "additional recovery value exceeds additional operation cost", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s520_270 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [], true⟩,
    ⟨⟨x19, "1", some 0⟩, [⟨.effect, "unit operations plan", "describe pool or parts to be operated", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.effect, "unit operations plan", "state nature of contemplated operations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.effect, "unit operations plan", "allocate saved oil and gas to tracts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 3⟩, [⟨.effect, "unit operations plan", "provide for investment credits and charges adjustments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "5", some 4⟩, [⟨.effect, "unit operations plan", "state determination, allocation, and payment of costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6", some 5⟩, [⟨.effect, "unit operations plan", "provide for carrying or financing electing persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "7", some 6⟩, [⟨.effect, "unit operations plan", "provide for supervision with weighted voting by costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "8", some 7⟩, [⟨.effect, "unit operations plan", "specify commencement time, manner, and termination circumstances", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "9", some 8⟩, [⟨.effect, "unit operations plan", "include additional appropriate provisions protecting correlative rights", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s520_280 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.effect, "allocation of production", "accords with agreement of interested parties", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "governing board", "determine relative value of separately owned tracts", ["absence of agreement"], [], "", "", "", [], ""⟩,
        ⟨.effect, "production allocation", "proportion of tract value to unit value", ["absence of agreement"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.effect, "allocated unit production and proceeds", "property and income of allocated persons", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s520_290 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], true⟩,
    ⟨⟨x21, "1/a", some 1⟩, [⟨.duty, "governing board", "obtain 75 percent approvals for unitization", [], [], "", "75 percent costs and royalties", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/b", some 2⟩, [⟨.duty, "governing board", "make finding that plan was approved", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 3⟩, [⟨.duty, "governing board", "hold supplemental hearings on plan approval", ["plan not approved at order issuance"], [], "", "", "", [], ""⟩,
        ⟨.duty, "governing board", "revoke ineffective order after six months", [], ["board extends time for good cause"], "six months after order", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s520_300 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.power, "governing board", "amend unit operations order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1", some 0⟩, [⟨.exemption, "royalty owners", "approval of amendment affecting only owners", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [], true⟩,
    ⟨⟨x22, "2/a", some 2⟩, [⟨.prohibition, "governing board", "change oil and gas allocation percentage", [], ["consent of all tract owners"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2/b", some 3⟩, [⟨.prohibition, "governing board", "change cost allocation percentage", [], ["consent of all tract owners"], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s520_310 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.power, "governing board", "order unit operations embracing previous unit area", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "governing board", "treat previous unit area as single tract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.power, "governing board", "provide for unit operations on partial pool", ["no adverse effect on rest of pool"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s520_320 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.effect, "division order or sales contract", "not terminated by unit operations order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.effect, "unit operations order", "does not transfer title to oil/gas rights", [], ["parties affected agree"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [⟨.effect, "acquired property in unit operations", "property of owners in proportion of expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s520_330 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.effect, "operations in unit area", "deemed operations on each tract; fulfills obligations", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s520_340 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.purpose, "Legislative Assembly", "finds underground natural gas storage in public interest", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s520_350 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.effect, "underground stored natural gas", "property of utilizing natural gas company", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "surface or mineral owner", "interfere with, produce, or control stored gas", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.effect, "condemnation for gas storage", "without prejudice to owner drilling through reservoir", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "condemnation for gas storage", "without prejudice to owner for other uses", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "condemnor", "pay additional costs of protecting underground reservoir", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s520_991 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.penalty, "violator of chapter, rule, or order", "Class B misdemeanor", [], ["subject to ORS 153.022"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s520_005, c_s520_017, c_s520_025, c_s520_027, c_s520_035, c_s520_045, c_s520_055, c_s520_095, c_s520_097, c_s520_125, c_s520_145, c_s520_155, c_s520_165, c_s520_175, c_s520_210, c_s520_220, c_s520_230, c_s520_240, c_s520_260, c_s520_270, c_s520_280, c_s520_290, c_s520_300, c_s520_310, c_s520_320, c_s520_330, c_s520_340, c_s520_350, c_s520_991]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s520_005, c_s520_017, c_s520_025, c_s520_027, c_s520_035, c_s520_045, c_s520_055, c_s520_095, c_s520_097, c_s520_125, c_s520_145, c_s520_155, c_s520_165, c_s520_175, c_s520_210, c_s520_220, c_s520_230, c_s520_240, c_s520_260, c_s520_270, c_s520_280, c_s520_290, c_s520_300, c_s520_310, c_s520_320, c_s520_330, c_s520_340, c_s520_350, c_s520_991].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T520.N0
