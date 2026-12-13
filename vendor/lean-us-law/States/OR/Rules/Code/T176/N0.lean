import UsLaw.Kernel.Norm
import States.OR.Code.T176.S0

namespace States.OR.Rules.Code.T176.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T176.«s176.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T176.«s176.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T176.«s176.110»
noncomputable abbrev x3 : Sec := States.OR.Code.T176.«s176.200»
noncomputable abbrev x4 : Sec := States.OR.Code.T176.«s176.250»
noncomputable abbrev x5 : Sec := States.OR.Code.T176.«s176.260»
noncomputable abbrev x6 : Sec := States.OR.Code.T176.«s176.262»
noncomputable abbrev x7 : Sec := States.OR.Code.T176.«s176.264»
noncomputable abbrev x8 : Sec := States.OR.Code.T176.«s176.267»
noncomputable abbrev x9 : Sec := States.OR.Code.T176.«s176.268»
noncomputable abbrev x10 : Sec := States.OR.Code.T176.«s176.300»
noncomputable abbrev x11 : Sec := States.OR.Code.T176.«s176.303»
noncomputable abbrev x12 : Sec := States.OR.Code.T176.«s176.306»
noncomputable abbrev x13 : Sec := States.OR.Code.T176.«s176.309»
noncomputable abbrev x14 : Sec := States.OR.Code.T176.«s176.312»
noncomputable abbrev x15 : Sec := States.OR.Code.T176.«s176.350»
noncomputable abbrev x16 : Sec := States.OR.Code.T176.«s176.353»
noncomputable abbrev x17 : Sec := States.OR.Code.T176.«s176.740»
noncomputable abbrev x18 : Sec := States.OR.Code.T176.«s176.750»
noncomputable abbrev x19 : Sec := States.OR.Code.T176.«s176.755»
noncomputable abbrev x20 : Sec := States.OR.Code.T176.«s176.760»
noncomputable abbrev x21 : Sec := States.OR.Code.T176.«s176.765»
noncomputable abbrev x22 : Sec := States.OR.Code.T176.«s176.770»
noncomputable abbrev x23 : Sec := States.OR.Code.T176.«s176.775»
noncomputable abbrev x24 : Sec := States.OR.Code.T176.«s176.780»
noncomputable abbrev x25 : Sec := States.OR.Code.T176.«s176.785»
noncomputable abbrev x26 : Sec := States.OR.Code.T176.«s176.790»
noncomputable abbrev x27 : Sec := States.OR.Code.T176.«s176.795»
noncomputable abbrev x28 : Sec := States.OR.Code.T176.«s176.800»
noncomputable abbrev x29 : Sec := States.OR.Code.T176.«s176.805»
noncomputable abbrev x30 : Sec := States.OR.Code.T176.«s176.809»
noncomputable abbrev x31 : Sec := States.OR.Code.T176.«s176.815»
noncomputable abbrev x32 : Sec := States.OR.Code.T176.«s176.820»
noncomputable abbrev x33 : Sec := States.OR.Code.T176.«s176.990»

noncomputable def c_s176_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.procedure, "Governor", "term commences upon publication of returns or election", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Governor", "inaugurated by taking oath of office", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s176_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.effect, "Governor term of office", "ceases when declared-elected successor takes oath", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s176_110 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.power, "Governor-elect", "take necessary pre-term actions to exercise office", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.duty, "Governor-elect", "compile and prepare budget and tax expenditure report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.appropriation, "State", "pay expenses of Governor-elect from appropriated funds", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "inspect and audit Governor-elect expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s176_200 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.establishment, "State Treasury", "establishes Governor's Office Operating Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Office of the Governor", "continuously appropriates Operating Fund moneys for expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.power, "Office of the Governor", "receive public or private gifts, grants or contributions", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Office of the Governor", "deposit received moneys in Operating Fund", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s176_250 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.procedure, "person", "serve subpoena upon Governor through legal counsel or assistant", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s176_260 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.establishment, "State of Oregon", "establishes Law Enforcement Medal of Honor", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Governor or designee", "award medal to distinguished law enforcement officer", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Governor or designee", "award medal posthumously to representative of officer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.effect, "Law Enforcement Medal of Honor", "bronze shield and star suspended from navy ribbon", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s176_262 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.establishment, "Governor", "establishes Commission on Law Enforcement Medal of Honor", [], [], "", "7 members", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x6, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x6, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x6, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x6, "1/f", some 6⟩, [], true⟩,
    ⟨⟨x6, "1/g", some 7⟩, [], true⟩,
    ⟨⟨x6, "2", some 8⟩, [⟨.procedure, "Governor", "appoint members for four-year terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 9⟩, [], true⟩,
    ⟨⟨x6, "3/a", some 10⟩, [⟨.duty, "commission", "adopt qualification rules for Medal nominations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/b", some 11⟩, [⟨.duty, "commission", "meet at least once every six months", [], [], "every 6 months", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/c", some 12⟩, [⟨.duty, "commission", "nominate candidates for both Medals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 13⟩, [⟨.duty, "DPSST", "provide staff for commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 14⟩, [⟨.power, "commission", "seek and accept funds and assistance", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "commission", "pay received funds into State Treasury account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6", some 15⟩, [⟨.exemption, "member of commission", "no entitlement to compensation or expense reimbursement", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s176_264 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.establishment, "State Treasury", "establishes Law Enforcement Medal of Honor Account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Governor", "continuously appropriates account moneys for medal costs", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s176_267 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.establishment, "State of Oregon", "establishes Law Enforcement Medal of Ultimate Sacrifice", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Governor or designee", "award medal to family of deceased officer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.effect, "Medal of Ultimate Sacrifice", "bronze shield and star on gold-and-blue ribbon", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s176_268 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], true⟩,
    ⟨⟨x9, "1/a", some 1⟩, [⟨.definition, "Organ donor", "individual whose organ is anatomical gift", [], [], "", "", "ORS 97.951 to 97.982", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [⟨.definition, "Organ procurement organization", "meaning given in ORS 97.953", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 3⟩, [⟨.power, "office of the Governor", "present Oregon Gifts of Life Award", [], [], "annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 4⟩, [⟨.permission, "organ procurement organizations", "nominate individuals and submit documentation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 5⟩, [⟨.duty, "organ procurement organizations", "select recipients from nomination list", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "organ procurement organizations", "designate primary administrative organization by consensus", ["multiple organizations involved"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5", some 6⟩, [⟨.effect, "award", "only one presented per donor family", [], [], "", "1 award", "", [], ""⟩], true⟩,
    ⟨⟨x9, "6", some 7⟩, [⟨.duty, "organ procurement organizations", "seek permission from selected donor family", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s176_300 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.power, "Governor", "declare expected temporary disability", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Governor", "indicate start date, time, and estimated duration", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "designated successor", "commence serving as Acting Governor", [], [], "upon date and time specified", "", "", [], ""⟩,
        ⟨.duty, "Acting Governor", "immediately cease duties", [], [], "upon Governor declaring disability ended", "", "", [], ""⟩,
        ⟨.duty, "Governor", "resume performance of duties", [], [], "upon declaring disability ended", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s176_303 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [⟨.duty, "Chief Justice", "serve on disability evaluation panel", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Chief Judge of Court of Appeals", "serve on panel instead", ["Chief Justice unable or unwilling"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [⟨.duty, "judge of Supreme Court or Appeals", "serve on panel if designated", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/c", some 3⟩, [⟨.duty, "licensed physician", "serve on panel if designated by Governor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/d", some 4⟩, [⟨.duty, "licensed physician", "serve on panel if designated by dean", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/e", some 5⟩, [⟨.duty, "licensed physician", "serve on panel if designated by Director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 6⟩, [⟨.duty, "Governor", "designate member and two alternates", [], [], "as soon as possible after oath", "", "", [], ""⟩,
        ⟨.duty, "Governor", "file member and alternate names", [], [], "", "", "Secretary of State", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 7⟩, [⟨.duty, "Governor", "designate member and two alternates", [], [], "as soon as possible after oath", "", "", [], ""⟩,
        ⟨.duty, "Governor", "file member and alternate names", [], [], "", "", "Secretary of State", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 8⟩, [⟨.duty, "OHSU School of Medicine dean", "designate member and three alternates", [], [], "as soon as panel is convoked", "", "", [], ""⟩,
        ⟨.duty, "OHSU School of Medicine dean", "file member and alternate names", [], [], "", "", "Secretary of State", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 9⟩, [⟨.duty, "Director of Human Services", "designate member and three alternates", [], [], "as soon as panel is convoked", "", "", [], ""⟩,
        ⟨.duty, "Director of Human Services", "file member and alternate names", [], [], "", "", "Secretary of State", [], ""⟩], true⟩,
    ⟨⟨x11, "6", some 10⟩, [⟨.power, "Governor", "change designations", [], [], "before panel is convoked", "", "Secretary of State", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s176_306 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "disability evaluation panel", "be convoked", ["requested by at least two persons"], [], "", "at least 2", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x12, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x12, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x12, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x12, "2", some 6⟩, [⟨.procedure, "request for convocation", "be in writing and filed", [], [], "", "", "Secretary of State", [], ""⟩,
        ⟨.effect, "request for convocation", "effective upon filing", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "requesting persons", "indicate belief Governor suffers disabling disability", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s176_309 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "disability evaluation panel", "meet and examine Governor's disability", [], [], "as soon as possible after convocation", "", "", [], ""⟩,
        ⟨.duty, "panel physician members or appointees", "conduct medical examination of Governor", ["possible"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.exemption, "panel meetings", "exempt from ORS 192.610 to 192.705", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "panel records", "exempt from disclosure under ORS 192.311-192.478", [], ["panel's determination"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s176_312 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "disability evaluation panel", "find Governor unable to discharge duties", ["four or more members vote affirmative"], [], "", "at least 4", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.duty, "disability evaluation panel", "give written notice to line successor", ["finding Governor unable to discharge duties"], [], "", "", "", [], ""⟩,
        ⟨.duty, "line successor", "assume duties as Acting Governor", [], [], "after receiving notification", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.power, "Governor", "request disability evaluation panel be convoked", [], [], "while Acting Governor performs duties", "", "", [], ""⟩,
        ⟨.duty, "panel", "meet and reexamine Governor's disability", [], [], "as soon as possible after request", "", "", [], ""⟩,
        ⟨.duty, "panel", "find Governor able again", ["three or more members vote affirmative"], [], "", "at least 3", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s176_350 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.establishment, "Legislative Assembly", "creates Racial Justice Council", [], [], "", "", "Office of the Governor", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.establishment, "Legislative Assembly", "council membership", [], [], "", "Governor plus up to 40", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/a", some 2⟩, [⟨.duty, "Governor", "appoint members committed to racial equity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/b", some 3⟩, [⟨.duty, "Governor", "appoint members with underserved community connections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/c", some 4⟩, [⟨.duty, "Governor", "appoint members with specified policy experience", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/d", some 5⟩, [⟨.duty, "Governor", "appoint members reflecting Oregon diversity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 6⟩, [⟨.power, "Governor", "assign member as advocacy commission liaison", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4/a", some 8⟩, [⟨.duty, "Governor", "establish policy committees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4/b", some 9⟩, [⟨.duty, "Governor", "appoint each member to a committee", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Governor", "appoint nonmembers to committee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4/b/A", some 10⟩, [⟨.duty, "legislative or judicial public officials", "serve only as nonvoting committee members", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4/b/B", some 11⟩, [⟨.duty, "members of Legislative Assembly", "serve only if chambers equally represented", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4/c", some 12⟩, [⟨.duty, "committees", "report to council", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "council", "approve or disapprove committee recommendations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4/d", some 13⟩, [⟨.duty, "Governor", "appoint committee members reflecting Oregon diversity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5", some 14⟩, [⟨.effect, "council member term", "two years; eligible for reappointment", [], [], "", "2 years", "", [], ""⟩,
        ⟨.duty, "Governor", "appoint member for unexpired term", ["vacancy"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "6", some 15⟩, [⟨.prohibition, "council members", "receive compensation under ORS 292.495", [], [], "", "", "", [], ""⟩,
        ⟨.power, "chair", "reimburse council members for actual expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "7", some 16⟩, [⟨.procedure, "council", "official action requires modified consensus", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "8", some 17⟩, [⟨.duty, "council", "meet at call of chairperson", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "9", some 18⟩, [⟨.duty, "state government agencies", "assist council and furnish information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "10", some 19⟩, [⟨.duty, "council", "report annually to specified state officials", [], [], "at least once per year", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "11", some 20⟩, [], true⟩,
    ⟨⟨x15, "11/a", some 21⟩, [⟨.definition, "Advocacy commission", "specified Asian, Black, and Hispanic commissions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "11/b", some 22⟩, [⟨.definition, "Racial justice", "systematic fair treatment yielding equitable outcomes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s176_353 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "Racial Justice Council", "advise and recommend to Governor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [⟨.power, "Racial Justice Council", "recommend changes within racial justice framework", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b", some 2⟩, [⟨.power, "Racial Justice Council", "create action plans promoting racial justice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/c", some 3⟩, [⟨.power, "Racial Justice Council", "develop strategies institutionalizing racial justice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/d", some 4⟩, [⟨.power, "Racial Justice Council", "maintain communication with community leaders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/e", some 5⟩, [⟨.power, "Racial Justice Council", "identify areas of potential collaboration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/f", some 6⟩, [⟨.power, "Racial Justice Council", "direct collection of cross-sector data", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/g", some 7⟩, [⟨.power, "Racial Justice Council", "provide racial justice budget principles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/h", some 8⟩, [⟨.power, "Racial Justice Council", "monitor progress on recommended programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 9⟩, [⟨.duty, "Racial Justice Council", "advise and assist creating racial impact statements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 10⟩, [⟨.duty, "Racial Justice Council", "maintain communication with Legislative Assembly", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 11⟩, [⟨.definition, "racial justice", "meaning given in ORS 176.350", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s176_740 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.power, "Governor", "proclaim disaster or conflict caused deaths", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.effect, "missing person", "presumed dead in civil or administrative proceedings", ["person at place and unexplainably absent"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x17, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x17, "3", some 4⟩, [⟨.power, "court", "order Chief Medical Examiner report of death", [], [], "", "", "ORS chapter 117", [], ""⟩,
        ⟨.prohibition, "county registrar", "charge fee for receiving or issuing report", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Chief Medical Examiner", "indicate report submitted pursuant to court order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 5⟩, [⟨.effect, "this section", "does not affect special peril doctrine", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s176_750 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.definition, "energy resources", "electricity, gas, petroleum, coal, and energy sources", [], [], "", "", "ORS 176.750 to 176.815", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s176_755 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "declare lack of energy resources emergency threat", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.purpose, "Legislative Assembly", "declare necessity for orderly curtailment procedures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.purpose, "Legislative Assembly", "declare policy to assist President and states", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s176_760 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.power, "Governor", "obtain necessary information from producers and suppliers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x20, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x20, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x20, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x20, "2", some 5⟩, [⟨.power, "Governor", "subpoena witnesses and records and take depositions", ["state of emergency or inventory info"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 6⟩, [], true⟩,
    ⟨⟨x20, "3/a", some 7⟩, [⟨.duty, "Governor", "seek to avoid duplicating regulatory information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/b", some 8⟩, [⟨.duty, "Governor", "conform reporting procedures to existing regulations", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s176_765 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.duty, "Governor and recipients", "maintain designated information as confidential", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Governor", "disclose confidential information to unauthorized persons", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "court", "compel disclosure of confidential information", [], ["violation of subsection (5) prosecution"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.exemption, "Governor and recipients", "use confidential information for anonymized statistics", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.right, "subpoenaed person", "apply to circuit court for protective order", [], [], "", "", "ORCP 36 C", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 3⟩, [⟨.definition, "Governor", "individuals designated in writing by Governor", [], [], "", "", "ORS 176.765", [], ""⟩], true⟩,
    ⟨⟨x21, "5", some 4⟩, [⟨.penalty, "discloser of confidential information", "removal from office or dismissal", ["willful or criminal negligence"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s176_770 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.duty, "Governor", "establish standby energy curtailment priorities", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "involuntary curtailments", "ordered only by executive order", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s176_775 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.duty, "Governor", "state nature of shortage in proclamation", ["energy emergency proclamation declared"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s176_780 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [], true⟩,
    ⟨⟨x24, "1", some 0⟩, [⟨.power, "Governor", "direct reducing state energy resource usage", ["proclamation under ORS 176.775"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.power, "Governor", "direct promoting conservation, waste prevention, and salvage", ["proclamation under ORS 176.775"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [⟨.power, "Governor", "direct establishing federal compliance programs", ["proclamation under ORS 176.775"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s176_785 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.power, "Governor", "proclaim state of emergency", ["supply disruption threatens essential services", "after consultation"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Governor", "recite supply disruption nature with specificity", ["state of emergency proclaimed"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s176_790 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.effect, "proclamation of emergency", "continues in effect for 30 days", [], ["rescinded by Governor"], "", "30 days", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.effect, "proclamation", "renewed only by joint legislative resolution", [], ["60 days have elapsed"], "", "60 days", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s176_795 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.power, "Governor", "order involuntary energy curtailments, adjustments, allocations", ["during proclaimed emergency"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Governor", "order discriminatory curtailments within consumer class", [], [], "", "", "", [], ""⟩,
        ⟨.purpose, "Legislative Assembly", "curtailments apply uniformly and only when necessary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.procedure, "Governor", "order electrical/gas curtailments via PUC executive order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 2⟩, [], true⟩,
    ⟨⟨x27, "3/a", some 3⟩, [⟨.power, "Governor", "modify transportation routes and schedules", ["to conserve energy resources"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3/b", some 4⟩, [⟨.power, "Governor", "specify times and manner energy consumed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4", some 5⟩, [⟨.duty, "Governor", "give consideration to essential service establishments", [], ["orders under ORS 176.775 and 176.780"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "5", some 6⟩, [⟨.power, "Governor", "prescribe activities promoting energy conservation and salvage", ["during proclaimed emergency"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s176_800 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "no delegation of legislative spending power intended", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.effect, "powers of Governor", "additional to other statutory emergency powers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 2⟩, [⟨.purpose, "Legislative Assembly", "provisions remain effective for subsequent contracts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s176_805 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.effect, "proclamation, order or directive", "deemed a rule subject to ORS 183", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Court of Appeals", "determine validity pursuant to ORS 183.400", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.procedure, "Court of Appeals", "give proceeding precedence on docket", [], ["prior cases under specified statutes"], "", "", "", [], ""⟩,
        ⟨.power, "Court of Appeals", "appoint master to take evidence", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s176_809 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.duty, "Governor", "prepare statewide energy emergency contingency plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.definition, "energy emergency", "severe fuel shortage threatening essential services", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s176_815 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.duty, "Governor", "solicit local government suggestions for plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.duty, "Governor", "utilize local services with local approval", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s176_820 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.appropriation, "State Department of Energy", "continuous appropriation from Motor Vehicle Division Account", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s176_990 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [⟨.penalty, "violator of ORS 176.765 (5)", "Class A violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [⟨.penalty, "noncomplying person", "civil penalty up to $1,000 daily", [], [], "", "maximum $1,000 per day", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 2⟩, [⟨.power, "Governor", "direct reduction or termination of energy supply", [], [], "", "", "", [], ""⟩,
        ⟨.right, "noncomplying party", "restoration of supply upon compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4", some 3⟩, [⟨.power, "Governor", "apply to circuit court for equitable relief", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def all : List Coverage := [c_s176_010, c_s176_020, c_s176_110, c_s176_200, c_s176_250, c_s176_260, c_s176_262, c_s176_264, c_s176_267, c_s176_268, c_s176_300, c_s176_303, c_s176_306, c_s176_309, c_s176_312, c_s176_350, c_s176_353, c_s176_740, c_s176_750, c_s176_755, c_s176_760, c_s176_765, c_s176_770, c_s176_775, c_s176_780, c_s176_785, c_s176_790, c_s176_795, c_s176_800, c_s176_805, c_s176_809, c_s176_815, c_s176_820, c_s176_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s176_010, c_s176_020, c_s176_110, c_s176_200, c_s176_250, c_s176_260, c_s176_262, c_s176_264, c_s176_267, c_s176_268, c_s176_300, c_s176_303, c_s176_306, c_s176_309, c_s176_312, c_s176_350, c_s176_353, c_s176_740, c_s176_750, c_s176_755, c_s176_760, c_s176_765, c_s176_770, c_s176_775, c_s176_780, c_s176_785, c_s176_790, c_s176_795, c_s176_800, c_s176_805, c_s176_809, c_s176_815, c_s176_820, c_s176_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T176.N0
