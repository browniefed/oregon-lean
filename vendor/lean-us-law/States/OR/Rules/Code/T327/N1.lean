import UsLaw.Kernel.Norm
import States.OR.Code.T327.S0

namespace States.OR.Rules.Code.T327.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T327.«s327.620»
noncomputable abbrev x1 : Sec := States.OR.Code.T327.«s327.635»
noncomputable abbrev x2 : Sec := States.OR.Code.T327.«s327.645»
noncomputable abbrev x3 : Sec := States.OR.Code.T327.«s327.700»
noncomputable abbrev x4 : Sec := States.OR.Code.T327.«s327.705»
noncomputable abbrev x5 : Sec := States.OR.Code.T327.«s327.708»
noncomputable abbrev x6 : Sec := States.OR.Code.T327.«s327.711»
noncomputable abbrev x7 : Sec := States.OR.Code.T327.«s327.731»
noncomputable abbrev x8 : Sec := States.OR.Code.T327.«s327.800»
noncomputable abbrev x9 : Sec := States.OR.Code.T327.«s327.815»
noncomputable abbrev x10 : Sec := States.OR.Code.T327.«s327.820»
noncomputable abbrev x11 : Sec := States.OR.Code.T327.«s327.825»
noncomputable abbrev x12 : Sec := States.OR.Code.T327.«s327.827»
noncomputable abbrev x13 : Sec := States.OR.Code.T327.«s327.829»
noncomputable abbrev x14 : Sec := States.OR.Code.T327.«s327.831»
noncomputable abbrev x15 : Sec := States.OR.Code.T327.«s327.833»
noncomputable abbrev x16 : Sec := States.OR.Code.T327.«s327.835»
noncomputable abbrev x17 : Sec := States.OR.Code.T327.«s327.837»
noncomputable abbrev x18 : Sec := States.OR.Code.T327.«s327.839»
noncomputable abbrev x19 : Sec := States.OR.Code.T327.«s327.841»
noncomputable abbrev x20 : Sec := States.OR.Code.T327.«s327.843»
noncomputable abbrev x21 : Sec := States.OR.Code.T327.«s327.845»
noncomputable abbrev x22 : Sec := States.OR.Code.T327.«s327.850»
noncomputable abbrev x23 : Sec := States.OR.Code.T327.«s327.853»
noncomputable abbrev x24 : Sec := States.OR.Code.T327.«s327.856»
noncomputable abbrev x25 : Sec := States.OR.Code.T327.«s327.859»
noncomputable abbrev x26 : Sec := States.OR.Code.T327.«s327.862»
noncomputable abbrev x27 : Sec := States.OR.Code.T327.«s327.865»
noncomputable abbrev x28 : Sec := States.OR.Code.T327.«s327.868»
noncomputable abbrev x29 : Sec := States.OR.Code.T327.«s327.871»
noncomputable abbrev x30 : Sec := States.OR.Code.T327.«s327.874»
noncomputable abbrev x31 : Sec := States.OR.Code.T327.«s327.877»
noncomputable abbrev x32 : Sec := States.OR.Code.T327.«s327.880»
noncomputable abbrev x33 : Sec := States.OR.Code.T327.«s327.883»
noncomputable abbrev x34 : Sec := States.OR.Code.T327.«s327.886»
noncomputable abbrev x35 : Sec := States.OR.Code.T327.«s327.889»
noncomputable abbrev x36 : Sec := States.OR.Code.T327.«s327.892»
noncomputable abbrev x37 : Sec := States.OR.Code.T327.«s327.895»
noncomputable abbrev x38 : Sec := States.OR.Code.T327.«s327.910»
noncomputable abbrev x39 : Sec := States.OR.Code.T327.«s327.915»

noncomputable def c_s327_620 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.duty, "Department of Administrative Services", "review accounts affecting federal education funds", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s327_635 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.duty, "Superintendent of Public Instruction", "enforce federal-grant construction labor standards", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s327_645 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "mandated programs impact school district revenues", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.purpose, "Legislative Assembly", "state should pay share of mandated expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s327_700 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], true⟩,
    ⟨⟨x3, "1", some 0⟩, [⟨.definition, "state education lottery bonds", "bonds authorized under ORS 327.711", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.definition, "state education projects", "instructional training and public school facilities projects", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s327_705 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.purpose, "Legislative Assembly", "authorize lottery bonds for state education projects", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State of Oregon", "issue lottery bonds under ORS 286A.560-286A.585", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "state lottery bond obligations", "restricted to net lottery proceeds", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "State of Oregon", "pledge faith, credit, or taxing power", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s327_708 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], true⟩,
    ⟨⟨x5, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "education projects create jobs and economic development", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x5, "2", some 3⟩, [⟨.purpose, "Legislative Assembly", "lottery net proceeds appropriate for education projects", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s327_711 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.permission, "Legislative Assembly", "pay lottery bond debt service from fund earnings", [], [], "after 1997-1999 biennium", "", "", [], ""⟩,
        ⟨.prohibition, "Legislative Assembly", "create lien or pledge of fund earnings", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "State of Oregon", "has no legal obligation to pay lottery bonds", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "earnings credited to Lottery Bond Fund", "reduce required unobligated net lottery proceeds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.power, "Superintendent of Public Instruction", "request issuance of state education lottery bonds", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "state education lottery bonds", "provide no more than $150 million net proceeds", [], [], "", "up to $150 million", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.establishment, "State Treasury", "School Capital Construction, Maintenance and Technology Fund", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "credit net proceeds to fund", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "credit investment earnings to fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Department of Education", "continuously appropriated moneys in fund", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Superintendent of Public Instruction", "submit written request to disburse grant moneys", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Director of DAS", "submit written request to pay bond-related costs", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s327_731 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "Superintendent of Public Instruction", "distribute fund moneys as project grants", [], [], "", "", "subject to board rules", [], ""⟩,
        ⟨.procedure, "Superintendent of Public Instruction", "distribute grants in one payment each distribution year", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "school districts", "use project grants for state education projects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.effect, "education project grant", "extended ADMw * (total available / statewide extended ADMw)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.duty, "school district", "deposit education project grant in separate account", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "school district", "apply amounts to state education projects or reserve", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 3⟩, [⟨.duty, "school districts", "take action to maintain lottery bond interest excludability", ["directed by DAS"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s327_800 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "State Board of Education", "identify and recommend strategic investment programs", [], [], "", "", "to Legislative Assembly", [], ""⟩], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x8, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x8, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x8, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x8, "1/f", some 6⟩, [], true⟩,
    ⟨⟨x8, "1/g", some 7⟩, [], true⟩,
    ⟨⟨x8, "1/h", some 8⟩, [], true⟩,
    ⟨⟨x8, "1/i", some 9⟩, [], true⟩,
    ⟨⟨x8, "1/j", some 10⟩, [], true⟩,
    ⟨⟨x8, "2", some 11⟩, [⟨.duty, "Department of Education", "distribute moneys received for strategic investments", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "Department of Education", "distribute moneys to specified public and private entities", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Education", "advance purposes in ORS 327.815 and 327.820", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 12⟩, [⟨.duty, "recipient of strategic investment moneys", "provide separate accounting for moneys", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "recipient of strategic investment moneys", "use moneys only for designated purpose", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4/a", some 14⟩, [⟨.power, "State Board of Education", "establish program requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4/b", some 15⟩, [⟨.duty, "State Board of Education", "develop timelines, performance measures and data requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 16⟩, [⟨.power, "State Board of Education and Early Learning Council", "adopt rules necessary to perform assigned duties", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Early Learning Council", "adopt rules consistent with section and board actions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 14, some 15, some 16]⟩

noncomputable def c_s327_815 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "State Board of Education", "establish Post-Secondary Aspirations Program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x9, "2", some 3⟩, [⟨.duty, "State Board of Education", "identify programs for strategic investments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/a", some 4⟩, [], true⟩,
    ⟨⟨x9, "2/b", some 5⟩, [], true⟩,
    ⟨⟨x9, "3", some 6⟩, [⟨.permission, "Department of Education", "distribute strategic investment moneys for specified purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/a", some 7⟩, [], true⟩,
    ⟨⟨x9, "3/b", some 8⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s327_820 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "State Board of Education", "establish Connecting to the World of Work Program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x10, "2", some 3⟩, [⟨.duty, "State Board of Education", "identify programs for strategic investments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/a", some 4⟩, [], true⟩,
    ⟨⟨x10, "2/b", some 5⟩, [], true⟩,
    ⟨⟨x10, "2/c", some 6⟩, [], true⟩,
    ⟨⟨x10, "3", some 7⟩, [⟨.permission, "Department of Education", "distribute strategic investment moneys for specified purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/a", some 8⟩, [], true⟩,
    ⟨⟨x10, "3/b", some 9⟩, [], true⟩,
    ⟨⟨x10, "3/c", some 10⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s327_825 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [], true⟩,
    ⟨⟨x11, "1", some 0⟩, [⟨.definition, "Early elementary grades", "any grade from prekindergarten through grade three", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.definition, "Elementary school", "district school or charter school with early elementary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.definition, "High-dosage tutoring", "tutoring meeting timing, frequency and model criteria", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/a", some 3⟩, [], true⟩,
    ⟨⟨x11, "3/b", some 4⟩, [], true⟩,
    ⟨⟨x11, "3/c", some 5⟩, [], true⟩,
    ⟨⟨x11, "4", some 6⟩, [⟨.definition, "Prekindergarten", "preschool or prekindergarten program provided by district/charter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/a", some 7⟩, [], true⟩,
    ⟨⟨x11, "4/b", some 8⟩, [], true⟩,
    ⟨⟨x11, "5", some 9⟩, [⟨.definition, "Preschool", "high-quality program for children ages three to five", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6", some 10⟩, [⟨.definition, "Public charter school", "non-virtual charter school established under ORS chapter 338", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6/a", some 11⟩, [], true⟩,
    ⟨⟨x11, "6/b", some 12⟩, [], true⟩,
    ⟨⟨x11, "7", some 13⟩, [⟨.definition, "Qualified tutor", "individual trained to implement high-dosage tutoring program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "8", some 14⟩, [⟨.definition, "Research-aligned literacy strategies", "literacy strategies meeting specified instructional criteria", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "8/a", some 15⟩, [], true⟩,
    ⟨⟨x11, "8/b", some 16⟩, [], true⟩,
    ⟨⟨x11, "8/c", some 17⟩, [], true⟩,
    ⟨⟨x11, "8/d", some 18⟩, [], true⟩,
    ⟨⟨x11, "9", some 19⟩, [⟨.definition, "Science of reading and writing", "convergence of research findings and explicit systematic instruction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "9/a", some 20⟩, [], true⟩,
    ⟨⟨x11, "9/b", some 21⟩, [], true⟩,
    ⟨⟨x11, "10", some 22⟩, [⟨.definition, "Student groups that have historically experienced academic disparities", "specified categories of historically underserved student groups", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "10/a", some 23⟩, [], true⟩,
    ⟨⟨x11, "10/b", some 24⟩, [], true⟩,
    ⟨⟨x11, "10/c", some 25⟩, [], true⟩,
    ⟨⟨x11, "10/d", some 26⟩, [], true⟩,
    ⟨⟨x11, "10/e", some 27⟩, [], true⟩,
    ⟨⟨x11, "10/f", some 28⟩, [], true⟩,
    ⟨⟨x11, "10/g", some 29⟩, [], true⟩,
    ⟨⟨x11, "10/g/A", some 30⟩, [], true⟩,
    ⟨⟨x11, "10/g/B", some 31⟩, [], true⟩,
    ⟨⟨x11, "10/h", some 32⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32]⟩

noncomputable def c_s327_827 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.establishment, "ORS 327.825 to 327.845", "Early Literacy Success Initiative", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.purpose, "Early Literacy Success Initiative", "advance early literacy and reduce disparities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x12, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x12, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x12, "2/d", some 5⟩, [], true⟩,
    ⟨⟨x12, "3", some 6⟩, [⟨.procedure, "Early Literacy Success Initiative", "accomplished through three specified statutory grant programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/a", some 7⟩, [], true⟩,
    ⟨⟨x12, "3/b", some 8⟩, [], true⟩,
    ⟨⟨x12, "3/c", some 9⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s327_829 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.establishment, "Department of Education", "Early Literacy Success School Grant program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.duty, "Department of Education", "award annual grants to eligible elementary schools", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x13, "2/a/A", some 3⟩, [⟨.duty, "grant recipient", "provide professional development to early elementary teachers, administrators", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/a/B", some 4⟩, [⟨.permission, "grant recipient", "provide professional development to assistants and other staff", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b", some 5⟩, [⟨.permission, "grant recipient", "provide extended learning programs in early elementary grades", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b/A", some 6⟩, [], true⟩,
    ⟨⟨x13, "2/b/B", some 7⟩, [], true⟩,
    ⟨⟨x13, "2/c", some 8⟩, [⟨.permission, "grant recipient", "provide high-dosage tutoring in early elementary grades", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/d", some 9⟩, [], true⟩,
    ⟨⟨x13, "2/d/A", some 10⟩, [⟨.permission, "grant recipient", "purchase culturally relevant curricula and materials", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/d/B", some 11⟩, [⟨.permission, "grant recipient", "provide curricula training for staff", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/e", some 12⟩, [⟨.permission, "grant recipient", "employ literacy specialists, coaches or interventionists", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 13⟩, [⟨.duty, "grant recipient", "use grant only for early elementary purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 14⟩, [⟨.power, "State Board of Education", "adopt rules for grant administration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4/a", some 15⟩, [], true⟩,
    ⟨⟨x13, "4/b", some 16⟩, [], true⟩,
    ⟨⟨x13, "4/c", some 17⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s327_831 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.right, "school district or public charter elementary", "apply for noncompetitive early literacy school grant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.duty, "applicant", "comply with statutory and board requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.duty, "applicant", "submit application including plan, inventory and engagement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/a", some 3⟩, [], true⟩,
    ⟨⟨x14, "3/a/A", some 4⟩, [], true⟩,
    ⟨⟨x14, "3/a/B", some 5⟩, [], true⟩,
    ⟨⟨x14, "3/a/C", some 6⟩, [], true⟩,
    ⟨⟨x14, "3/a/C/i", some 7⟩, [], true⟩,
    ⟨⟨x14, "3/a/C/ii", some 8⟩, [], true⟩,
    ⟨⟨x14, "3/a/C/iii", some 9⟩, [], true⟩,
    ⟨⟨x14, "3/b", some 10⟩, [], true⟩,
    ⟨⟨x14, "3/b/A", some 11⟩, [⟨.duty, "applicant", "ensure inventory assessments and tools are research-aligned", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/b/B", some 12⟩, [⟨.duty, "applicant", "include adoption date in inventory", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/c", some 13⟩, [], true⟩,
    ⟨⟨x14, "3/c/A", some 14⟩, [], true⟩,
    ⟨⟨x14, "3/c/B", some 15⟩, [], true⟩,
    ⟨⟨x14, "3/c/C", some 16⟩, [], true⟩,
    ⟨⟨x14, "4", some 17⟩, [⟨.procedure, "school district board or governing body", "approve application at open meeting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4/a", some 18⟩, [], true⟩,
    ⟨⟨x14, "4/b", some 19⟩, [], true⟩,
    ⟨⟨x14, "5", some 20⟩, [⟨.duty, "school district or public charter school", "align early literacy plan with SIA plan", [], [], "", "", "to greatest extent practicable", [], ""⟩], true⟩,
    ⟨⟨x14, "6", some 21⟩, [], true⟩,
    ⟨⟨x14, "6/a", some 22⟩, [⟨.duty, "Department of Education", "establish application timelines and forms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "6/b", some 23⟩, [⟨.duty, "Department of Education", "evaluate applications before awarding grant funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "6/c", some 24⟩, [⟨.duty, "Department of Education", "assist applicants in prioritizing early literacy investments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "6/d", some 25⟩, [⟨.duty, "Department of Education", "provide technical assistance in plan development", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25]⟩

noncomputable def c_s327_833 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "Department of Education", "award Early Literacy Success School Grant to applicant", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "grant recipient", "use grant moneys as described in ORS 327.829", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.right, "small school district", "receive minimum grant award", ["ADM of 50 or less"], [], "", "50 ADM or less", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.power, "State Board of Education", "adopt rules for distribution of grants", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s327_835 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "recipient of school grant", "submit annual report to Department", [], [], "annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [], true⟩,
    ⟨⟨x16, "2/a", some 2⟩, [⟨.duty, "recipient of school grant", "include progress toward literacy goals in report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/b", some 3⟩, [⟨.duty, "recipient of school grant", "include inventory of literacy resources in report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/c", some 4⟩, [⟨.duty, "recipient of school grant", "include evidence literacy resources used with fidelity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/d", some 5⟩, [⟨.duty, "recipient of school grant", "include evidence staff receive professional development", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/e", some 6⟩, [⟨.duty, "recipient of school grant", "include counts of staff receiving literacy development", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/f", some 7⟩, [⟨.duty, "recipient of school grant", "include participation and outcomes in extended learning", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/g", some 8⟩, [⟨.duty, "recipient of school grant", "include participation and outcomes in high-dosage tutoring", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/h", some 9⟩, [⟨.duty, "recipient of school grant", "include curricula used in report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 10⟩, [], true⟩,
    ⟨⟨x16, "3/a", some 11⟩, [⟨.duty, "Department of Education", "submit summary of grant program to committees", [], [], "prior to February 1 annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/b", some 12⟩, [⟨.duty, "Department of Education", "publish online inventory of early literacy resources", [], [], "prior to February 1 annually", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s327_837 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "Department of Education", "monitor school progress toward literacy goals", [], [], "", "", "ORS 327.831 (3)", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.duty, "Department of Education", "intervene when school fails literacy goals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 2⟩, [], true⟩,
    ⟨⟨x17, "3/a", some 3⟩, [⟨.duty, "Department of Education", "assist school in developing corrective plan", ["department intervenes under subsection (2)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/b", some 4⟩, [⟨.power, "Department of Education", "retain distribution and fund corrective plan", ["department intervenes under subsection (2)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/c", some 5⟩, [⟨.power, "Department of Education", "require school adopt board-listed instructional materials", ["department intervenes under subsection (2)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/d", some 6⟩, [⟨.power, "Department of Education", "require participation in identified training activities", ["department intervenes under subsection (2)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 7⟩, [⟨.duty, "school district or charter school", "continue intervention plan until sufficient sustained progress", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Education", "determine when sufficient progress achieved", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5", some 8⟩, [⟨.power, "Department of Education", "take additional action including withholding distributions", ["school continues failing progress goals"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s327_839 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.duty, "Department of Early Learning and Care", "establish and implement literacy plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [], true⟩,
    ⟨⟨x18, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x18, "2/a/A", some 3⟩, [⟨.purpose, "Birth Through Five Literacy Plan", "expand culturally specific programs through engagement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/a/B", some 4⟩, [⟨.purpose, "Birth Through Five Literacy Plan", "expand culturally specific programs through training", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/b", some 5⟩, [⟨.purpose, "Birth Through Five Literacy Plan", "promote capacity of equitable statewide programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/c", some 6⟩, [⟨.purpose, "Birth Through Five Literacy Plan", "expand tribal language revitalization efforts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 7⟩, [⟨.duty, "Department of Early Learning and Care", "distribute grants from literacy fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 8⟩, [⟨.duty, "Department of Early Learning and Care", "submit annual progress report to committees", [], [], "no later than December 31", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s327_841 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.establishment, "Birth Through Five Literacy Fund", "fund established in State Treasury", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [], true⟩,
    ⟨⟨x19, "2/a", some 2⟩, [⟨.appropriation, "Birth Through Five Literacy Fund", "consists of legislative appropriations or transfers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/b", some 3⟩, [⟨.appropriation, "Birth Through Five Literacy Fund", "consists of other deposited amounts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 4⟩, [⟨.appropriation, "moneys in fund", "continuously appropriated to department for literacy plan", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s327_843 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.duty, "Department of Education", "establish and administer community grant program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [], true⟩,
    ⟨⟨x20, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x20, "2/a/A", some 3⟩, [⟨.purpose, "Early Literacy Success Community Grant", "expand early literacy by encouraging engagement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/a/B", some 4⟩, [⟨.purpose, "Early Literacy Success Community Grant", "expand early literacy by providing training", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/b", some 5⟩, [⟨.purpose, "Early Literacy Success Community Grant", "develop equitable statewide parent and child programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/c", some 6⟩, [⟨.purpose, "Early Literacy Success Community Grant", "provide high-dosage tutoring and tutor training", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/d", some 7⟩, [⟨.purpose, "Early Literacy Success Community Grant", "expand tribal language revitalization efforts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 8⟩, [⟨.duty, "Department of Education", "distribute community grants under board rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/a", some 9⟩, [⟨.duty, "State Board of Education", "establish metrics of success in rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/b", some 10⟩, [], true⟩,
    ⟨⟨x20, "3/b/A", some 11⟩, [⟨.duty, "State Board of Education", "align rules with school grant program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/b/B", some 12⟩, [⟨.duty, "State Board of Education", "align rules with continuous improvement plans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/b/C", some 13⟩, [⟨.duty, "State Board of Education", "align rules with culturally specific support", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/c", some 14⟩, [⟨.duty, "State Board of Education", "adopt rules in consultation with tribes", ["grants under subsection (2)(d)"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s327_845 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.establishment, "Early Literacy Success Community Grant Fund", "fund established in State Treasury", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [], true⟩,
    ⟨⟨x21, "2/a", some 2⟩, [⟨.appropriation, "Early Literacy Success Community Grant Fund", "consists of legislative appropriations or transfers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/b", some 3⟩, [⟨.appropriation, "Early Literacy Success Community Grant Fund", "consists of other deposited amounts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 4⟩, [⟨.appropriation, "moneys in fund", "continuously appropriated to department for program", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s327_850 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.effect, "ORS 327.853 to 327.895", "known as High School Readiness Act", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s327_853 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [], true⟩,
    ⟨⟨x23, "1", some 0⟩, [⟨.definition, "Chronic absenteeism", "missing 10 percent or more school days", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.definition, "English Language Learner", "meaning given in ORS 336.079", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 2⟩, [⟨.definition, "High school student", "student enrolled in grades 9 through 12", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 3⟩, [⟨.definition, "Long term care or treatment facility", "day or residential treatment facility under statute", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5", some 4⟩, [], true⟩,
    ⟨⟨x23, "5/a", some 5⟩, [⟨.definition, "Program audit", "determining achievement of desired results or benefits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5/b", some 6⟩, [⟨.definition, "Program audit", "determining necessity or relevance of program objectives", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5/c", some 7⟩, [⟨.definition, "Program audit", "determining program duplication, overlap or conflicts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5/d", some 8⟩, [⟨.definition, "Program audit", "determining effectiveness of organizations, programs or functions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5/e", some 9⟩, [⟨.definition, "Program audit", "determining compliance with applicable laws and regulations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "6", some 10⟩, [], true⟩,
    ⟨⟨x23, "6/a", some 11⟩, [⟨.definition, "School district", "common or union high school district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "6/b", some 12⟩, [⟨.definition, "School district", "Oregon School for the Deaf", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "6/c", some 13⟩, [⟨.definition, "School district", "educational program under corrections or detention education", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "6/d", some 14⟩, [⟨.definition, "School district", "district providing services for treatment facility", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s327_856 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.establishment, "High School Readiness Fund", "fund established in State Treasury", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "interest earned by fund", "credited to General Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/a", some 2⟩, [⟨.duty, "Legislative Assembly", "appropriate at least $800 per student", [], [], "", "at least $800 per student", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/b", some 3⟩, [⟨.power, "Department of Education", "solicit and accept gifts and donations", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Education", "deposit received moneys in fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 4⟩, [⟨.appropriation, "moneys in fund", "continuously appropriated to Department of Education", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4]⟩

noncomputable def c_s327_859 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x25, "1/a/A", some 2⟩, [⟨.duty, "Department of Education", "apportion fund based on extended ADMw", [], [], "", "", "common or union high school districts", [], ""⟩], true⟩,
    ⟨⟨x25, "1/a/B", some 3⟩, [⟨.duty, "Department of Education", "apportion fund based on doubled ADM", [], [], "", "", "Deaf school and treatment facilities", [], ""⟩], true⟩,
    ⟨⟨x25, "1/a/C", some 4⟩, [⟨.duty, "Department of Education", "apportion fund based on ORS 327.026", [], [], "", "", "corrections and juvenile detention programs", [], ""⟩], true⟩,
    ⟨⟨x25, "1/b", some 5⟩, [⟨.power, "Department of Education", "determine and apply district average extended ADMw", ["unable to determine high school ADMw"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/a", some 7⟩, [⟨.effect, "amount available to fund", "increased each school year per Order 14-14", ["biennium school years starting July 2018"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/b", some 8⟩, [⟨.effect, "process in Executive Order 14-14", "applies if executive order becomes ineffective", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 7, some 8]⟩

noncomputable def c_s327_862 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.effect, "amounts available and apportioned", "in addition to regular biennial K-12 funding", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s327_865 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.duty, "school district", "use portion for career and technical education", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.definition, "establishment or expansion", "includes purchasing equipment, facilities and personnel costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 2⟩, [⟨.effect, "portion of funds used", "determined as provided by ORS 327.874", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s327_868 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.duty, "school district", "use portion for college-level educational opportunities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [], true⟩,
    ⟨⟨x28, "2/a/A", some 3⟩, [⟨.duty, "school district", "include advanced placement, IB or comparable courses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/a/B", some 4⟩, [⟨.duty, "school district", "include dual credit and accelerated college programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/b", some 5⟩, [⟨.duty, "school district", "assist students with college opportunity completion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/c", some 6⟩, [⟨.duty, "school district", "recruit, license, employ and train personnel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 7⟩, [⟨.effect, "portion of funds used", "determined as provided by ORS 327.874", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s327_871 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.duty, "school district", "use portion for dropout-prevention strategies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [], true⟩,
    ⟨⟨x29, "2/a", some 2⟩, [⟨.duty, "school district", "implement activities to reduce chronic absenteeism", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/b", some 3⟩, [⟨.duty, "school district", "maintain timely data systems on grades and absences", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/c", some 4⟩, [⟨.duty, "school district", "identify students at risk starting grade 8", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/d", some 5⟩, [⟨.duty, "school district", "provide academic and social supports for students", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/e", some 6⟩, [⟨.duty, "school district", "provide counseling and coaching on career options", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 7⟩, [⟨.effect, "portion of funds used", "determined as provided by ORS 327.874", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s327_874 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.duty, "school district", "establish or expand programs under specified sections", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "school district", "maintain programs established prior to December 2016", [], ["replacing expired grants or federal funds"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x30, "2/a/A", some 3⟩, [⟨.permission, "school district", "use all funds for any one purpose", [], [], "", "apportionment less than $100,000", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/a/B", some 4⟩, [⟨.duty, "school district", "fund career education and one other purpose", [], [], "", "$100,000 to under $350,000", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/a/C", some 5⟩, [⟨.duty, "school district", "fund all three designated purposes", [], [], "", "$350,000 or more", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/b", some 6⟩, [⟨.effect, "dollar thresholds in paragraph (a)", "increased each biennium under ORS 327.859 (2)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/c", some 7⟩, [⟨.exemption, "school district", "reallocate portions in second school year", ["apportionment increases in second year"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/d", some 8⟩, [⟨.permission, "school district", "use portion for more purposes than required", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 9⟩, [⟨.permission, "school district", "use up to 15 percent for eighth-grade", [], [], "", "up to 15 percent", "", [], ""⟩,
        ⟨.duty, "school district", "comply with subsection (2) distribution requirements", ["funds used under this subsection"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4", some 10⟩, [⟨.power, "school district", "give preference to STEM programs and opportunities", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s327_877 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [], true⟩,
    ⟨⟨x31, "1", some 0⟩, [⟨.duty, "school district", "meet board eligibility requirements under 327.883", ["to qualify for apportionment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.duty, "school district", "obtain approval of biennial plan", ["to qualify for apportionment"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s327_880 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [], true⟩,
    ⟨⟨x32, "1/a", some 1⟩, [⟨.duty, "Department of Education", "retain apportionment amount", ["school applies but does not qualify"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/b", some 2⟩, [⟨.duty, "Department of Education", "prepare corrective action plan for district", ["school applies but does not qualify"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 3⟩, [⟨.power, "Department of Education", "use retained amount to implement corrective plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3", some 4⟩, [⟨.duty, "Department of Education", "apportion unused retained amount to district", ["district qualifies in following year"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "4", some 5⟩, [⟨.duty, "Department of Education", "apportion retained amount to qualified districts", ["district fails to qualify next year or apply"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s327_883 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [⟨.power, "State Board of Education", "adopt rules on eligibility, plans, reporting, audits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [], true⟩,
    ⟨⟨x33, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x33, "2/a/A", some 3⟩, [⟨.duty, "school district", "include needs assessment and program explanation", [], [], "", "", "biennial plan", [], ""⟩], true⟩,
    ⟨⟨x33, "2/a/B", some 4⟩, [⟨.duty, "school district", "describe establishing or expanding qualifying programs", [], [], "", "", "biennial plan", [], ""⟩], true⟩,
    ⟨⟨x33, "2/a/C", some 5⟩, [⟨.duty, "school district", "include four-year plan under ORS 327.874", [], [], "", "", "biennial plan", [], ""⟩], true⟩,
    ⟨⟨x33, "2/b", some 6⟩, [], true⟩,
    ⟨⟨x33, "2/b/A", some 7⟩, [⟨.duty, "school district", "demonstrate sufficient data review time for grade 9", [], [], "", "", "biennial plan", [], ""⟩], true⟩,
    ⟨⟨x33, "2/b/B", some 8⟩, [⟨.duty, "school district", "demonstrate implementing practices reducing chronic absenteeism", [], [], "", "", "biennial plan", [], ""⟩], true⟩,
    ⟨⟨x33, "2/b/C", some 9⟩, [⟨.duty, "school district", "demonstrate assigning advanced courses based on qualifications", [], [], "", "", "biennial plan", [], ""⟩], true⟩,
    ⟨⟨x33, "2/b/D", some 10⟩, [⟨.duty, "school district", "demonstrate systems ensuring required courses for graduation", [], [], "", "", "biennial plan", [], ""⟩], true⟩,
    ⟨⟨x33, "2/c", some 11⟩, [], true⟩,
    ⟨⟨x33, "2/c/A", some 12⟩, [⟨.duty, "school district", "demonstrate cooperating with education partners", ["necessary for success of programs", "s:biennial plan"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2/c/B", some 13⟩, [⟨.duty, "school district", "demonstrate cooperating with qualifying nonprofits and organizations", ["necessary for success of programs", "s:biennial plan"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2/c/C", some 14⟩, [⟨.duty, "school district", "demonstrate consulting with Oregon Indian tribes", ["necessary for success of programs", "s:biennial plan"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2/c/D", some 15⟩, [⟨.duty, "school district", "demonstrate using evidence-based staffing and class sizes", ["necessary for success of programs", "s:biennial plan"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s327_886 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.power, "Department of Education", "retain up to 1.5 percent of fund", [], [], "biennium beginning July 1, 2017", "up to 1.5%", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [⟨.power, "Department of Education", "retain up to 1.25 percent of fund", [], [], "biennia beginning on/after July 1, 2019", "up to 1.25%", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s327_889 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.prohibition, "school district", "use over 5 percent apportionment for administration", [], [], "", "max 5%", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [⟨.prohibition, "school district", "use apportionment for non-qualifying activities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 2⟩, [], true⟩,
    ⟨⟨x35, "3/a", some 3⟩, [⟨.duty, "school district", "conduct annual analysis of student attendance", [], [], "", "", "grades 9 through 12", [], ""⟩], true⟩,
    ⟨⟨x35, "3/b", some 4⟩, [⟨.duty, "school district", "conduct annual analysis of discipline by race/ethnicity", [], [], "", "", "grades 9 through 12", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s327_892 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [], true⟩,
    ⟨⟨x36, "1", some 0⟩, [⟨.duty, "Department of Education", "monitor performance of apportioned school districts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 1⟩, [⟨.power, "Department of Education", "intervene to ensure appropriate use of apportionments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3", some 2⟩, [⟨.duty, "Department of Education", "facilitate continuous improvement by sharing best practices", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s327_895 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [⟨.duty, "Secretary of State", "conduct biennial financial and program audits", [], [], "by December 31, 2020 and biennially", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 1⟩, [⟨.duty, "Secretary of State", "submit audit reports to Legislative Assembly and Governor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s327_910 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "", none⟩, [], true⟩,
    ⟨⟨x38, "1", some 0⟩, [⟨.duty, "Department of Education", "enroll agricultural education students in National FFA Organization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [], true⟩,
    ⟨⟨x38, "2/a", some 2⟩, [⟨.duty, "Department of Education", "provide financial support for local leadership instruction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/b", some 3⟩, [⟨.duty, "Department of Education", "provide financial support for regional leadership training", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/c", some 4⟩, [⟨.duty, "Department of Education", "provide financial support for regional leadership conferences", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/d", some 5⟩, [⟨.duty, "Department of Education", "provide financial support for statewide officer training", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2/e", some 6⟩, [⟨.duty, "Department of Education", "provide financial support for officer recruitment and coaching", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3", some 7⟩, [⟨.duty, "Department of Education", "coordinate and host at least 24 competitive events", [], [], "", "minimum 24 events", "", [], ""⟩], true⟩,
    ⟨⟨x38, "4", some 8⟩, [⟨.duty, "Department of Education", "coordinate student recognition and awards programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "5", some 9⟩, [⟨.duty, "Department of Education", "work with Oregon State Fair for FFA participation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "6", some 10⟩, [⟨.duty, "Department of Education", "provide administration, communication, membership activities and management", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s327_915 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [⟨.duty, "Department of Education", "establish and administer summer grant program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [], true⟩,
    ⟨⟨x39, "2/a", some 2⟩, [⟨.duty, "school district", "demonstrate summer teacher holds valid agriculture endorsement", [], [], "", "", "grant application", [], ""⟩], true⟩,
    ⟨⟨x39, "2/b", some 3⟩, [⟨.duty, "school district", "demonstrate approved and reviewed calendar of activities", [], [], "", "", "grant application", [], ""⟩], true⟩,
    ⟨⟨x39, "2/c", some 4⟩, [⟨.duty, "school district", "demonstrate eight-hour school day with approved exceptions", [], [], "", "", "grant application", [], ""⟩], true⟩,
    ⟨⟨x39, "2/d", some 5⟩, [⟨.duty, "school district", "demonstrate filing schedules, monthly reports, and final report", [], [], "", "", "grant application", [], ""⟩], true⟩,
    ⟨⟨x39, "3", some 6⟩, [⟨.duty, "school district", "file final program report on specified date", [], [], "", "", "department forms", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def all : List Coverage := [c_s327_620, c_s327_635, c_s327_645, c_s327_700, c_s327_705, c_s327_708, c_s327_711, c_s327_731, c_s327_800, c_s327_815, c_s327_820, c_s327_825, c_s327_827, c_s327_829, c_s327_831, c_s327_833, c_s327_835, c_s327_837, c_s327_839, c_s327_841, c_s327_843, c_s327_845, c_s327_850, c_s327_853, c_s327_856, c_s327_859, c_s327_862, c_s327_865, c_s327_868, c_s327_871, c_s327_874, c_s327_877, c_s327_880, c_s327_883, c_s327_886, c_s327_889, c_s327_892, c_s327_895, c_s327_910, c_s327_915]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s327_620, c_s327_635, c_s327_645, c_s327_700, c_s327_705, c_s327_708, c_s327_711, c_s327_731, c_s327_800, c_s327_815, c_s327_820, c_s327_825, c_s327_827, c_s327_829, c_s327_831, c_s327_833, c_s327_835, c_s327_837, c_s327_839, c_s327_841, c_s327_843, c_s327_845, c_s327_850, c_s327_853, c_s327_856, c_s327_859, c_s327_862, c_s327_865, c_s327_868, c_s327_871, c_s327_874, c_s327_877, c_s327_880, c_s327_883, c_s327_886, c_s327_889, c_s327_892, c_s327_895, c_s327_910].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s327_915].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T327.N1
