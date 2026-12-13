import UsLaw.Kernel.Norm
import States.OR.Code.T354.S0

namespace States.OR.Rules.Code.T354.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T354.«s354.090»
noncomputable abbrev x1 : Sec := States.OR.Code.T354.«s354.410»
noncomputable abbrev x2 : Sec := States.OR.Code.T354.«s354.420»
noncomputable abbrev x3 : Sec := States.OR.Code.T354.«s354.430»
noncomputable abbrev x4 : Sec := States.OR.Code.T354.«s354.435»
noncomputable abbrev x5 : Sec := States.OR.Code.T354.«s354.605»
noncomputable abbrev x6 : Sec := States.OR.Code.T354.«s354.615»
noncomputable abbrev x7 : Sec := States.OR.Code.T354.«s354.625»
noncomputable abbrev x8 : Sec := States.OR.Code.T354.«s354.635»
noncomputable abbrev x9 : Sec := States.OR.Code.T354.«s354.645»
noncomputable abbrev x10 : Sec := States.OR.Code.T354.«s354.650»
noncomputable abbrev x11 : Sec := States.OR.Code.T354.«s354.655»
noncomputable abbrev x12 : Sec := States.OR.Code.T354.«s354.665»
noncomputable abbrev x13 : Sec := States.OR.Code.T354.«s354.675»
noncomputable abbrev x14 : Sec := States.OR.Code.T354.«s354.680»
noncomputable abbrev x15 : Sec := States.OR.Code.T354.«s354.685»
noncomputable abbrev x16 : Sec := States.OR.Code.T354.«s354.690»
noncomputable abbrev x17 : Sec := States.OR.Code.T354.«s354.705»
noncomputable abbrev x18 : Sec := States.OR.Code.T354.«s354.715»
noncomputable abbrev x19 : Sec := States.OR.Code.T354.«s354.990»

noncomputable def c_s354_090 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.effect, "Oregon Institute of Technology", "managing agency of FM radio station KTEC", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Institute of Technology", "prescribe standards conforming to federal regulations", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Institute of Technology", "make radio facilities available in training programs", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s354_410 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.definition, "ORS 354.410 to 354.430", "definitions set forth in section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1", some 0⟩, [⟨.definition, "Educational television and radio and distance learning", "direct teaching and instructional enrichment programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.definition, "Direct teaching", "instruction primarily by television radio or transmission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.definition, "Instructional enrichment", "supplementary instruction by television radio or transmission", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s354_420 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.purpose, "ORS 354.410 to 354.430", "encourage educational programming for public schools", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.permission, "school districts", "use educational broadcasting and distance learning", ["approved by state board"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s354_430 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], true⟩,
    ⟨⟨x3, "1", some 0⟩, [⟨.permission, "Department of Education", "stimulate school district interest in educational broadcasting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.permission, "Department of Education", "plan and produce suitable educational programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.permission, "Department of Education", "cooperate with stations and distance learning providers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 3⟩, [⟨.permission, "Department of Education", "assist school districts in program planning", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 4⟩, [⟨.permission, "Department of Education", "employ personnel and pay administrative expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "6", some 5⟩, [⟨.permission, "Department of Education", "contract and pay for professional services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7", some 6⟩, [⟨.permission, "Department of Education", "acquire and sell educational broadcast programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "8", some 7⟩, [⟨.duty, "Department of Education", "deposit received moneys in State Treasury", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Education", "use deposited moneys exclusively for section purposes", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s354_435 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.duty, "course providers", "submit distance learning course outlines to department", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s354_605 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.definition, "ORS 354.605 to 354.715", "definitions set forth in section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1", some 0⟩, [⟨.definition, "County board", "governing body of principal county", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.definition, "District", "translator district formed under ORS 354.605-354.715", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.definition, "District board", "governing board of a district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.definition, "Translator", "district-owned UHF facility or FCC-approved equipment", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "district", "provide automatic encoder to prevent signal deviation", ["transmits signals through VHF equipment"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s354_615 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.exemption, "community antenna systems and cable redistribution", "provisions of ORS 354.605 to 354.715", [], ["ORS 354.690 (5)"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s354_625 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.power, "State of Oregon", "create translator district in remote areas", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "translator transmitting facilities", "conform to FCC rules; not interfere", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.procedure, "district", "determine boundaries pursuant to ORS 198.720", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.power, "city electors or district board", "initiate annexation of surrounded city", ["city surrounded", "cable operating or ceased"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "city electors or district board", "satisfy requirements of ORS 198.705 to 198.845", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 3⟩, [⟨.procedure, "city", "submit annexation question to city electors", ["annexation question authorized"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 4⟩, [⟨.exemption, "district", "resubmit annexation question to city electors", ["cable television resumes operations in city"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s354_635 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "petitioners", "include system description and max charge", [], [], "", "", "petition to form translator district", [], ""⟩], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x8, "2", some 3⟩, [⟨.procedure, "petitioners", "file petition with county board; proceed", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s354_645 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.procedure, "district", "form and change organization under chapter 198", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s354_650 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [⟨.procedure, "ORS chapter 255", "governs nomination and election of board members", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [⟨.procedure, "ORS chapter 255", "governs conduct of district elections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 3⟩, [⟨.right, "electors of district", "exercise initiative and referendum powers", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s354_655 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.establishment, "district", "five-member district board", [], [], "", "5 members", "", [], ""⟩,
        ⟨.effect, "first board terms", "determined by lot; staggered across elections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.procedure, "district board", "hold organizational meeting and select officers", [], [], "after election and taking oath", "", "", [], ""⟩,
        ⟨.effect, "majority of members", "constitutes quorum for transaction of business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.effect, "district board member", "term of office is four years", [], ["subsection (1)"], "", "4 years", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 3⟩, [⟨.right, "members of district board", "receive actual and necessary expenses", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "members of district board", "receive compensation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 4⟩, [⟨.power, "district board", "fill vacancy pursuant to ORS 198.320", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s354_665 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [], true⟩,
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "district board", "manage and conduct affairs of district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.duty, "district board", "establish and maintain funds and accounts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.power, "district board", "establish reasonable rules for district administration", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s354_675 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [], true⟩,
    ⟨⟨x13, "1", some 0⟩, [⟨.permission, "translator district", "acquire real and personal property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.permission, "translator district", "sue and be sued in own name", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.permission, "translator district", "build, improve, operate, maintain public translators", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 3⟩, [⟨.permission, "translator district", "perform acts for television programming distribution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 4⟩, [⟨.permission, "translator district", "make contracts and employ personnel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "6", some 5⟩, [⟨.permission, "translator district", "apply for, accept, hold licenses or permits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "7", some 6⟩, [⟨.permission, "translator district", "transmit signals utilizing ATSC standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "8", some 7⟩, [⟨.permission, "translator district", "aggregate and distribute emergency alerts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "9", some 8⟩, [⟨.permission, "translator district", "transmit originating low power television signals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "10", some 9⟩, [⟨.permission, "translator district", "distribute video-on-demand content", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "11", some 10⟩, [], true⟩,
    ⟨⟨x13, "11/a", some 11⟩, [⟨.permission, "translator district", "distribute signals via alternative methods", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "11/b", some 12⟩, [⟨.permission, "translator district", "finance operations through sale of commercial matter", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s354_680 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.power, "district", "generate revenue through financial support acknowledgment", [], ["without broadcasting station permission"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.power, "district", "generate revenue through financial support acknowledgment", [], ["without content producer permission"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s354_685 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [], true⟩,
    ⟨⟨x15, "1", some 0⟩, [⟨.permission, "district board", "impose service charge on district property", ["authorized by electors"], [], "", "", "", [], ""⟩,
        ⟨.effect, "pre-May 7 1979 district", "considered to have received elector authorization", [], [], "before May 7, 1979", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.permission, "district board", "issue revenue bonds under ORS chapter 287A", ["authorized by electors"], [], "", "", "", [], ""⟩,
        ⟨.effect, "revenue bonds", "payable solely from net operating revenues", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "revenue bonds", "exempt from general obligation bond limitation", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "revenue bonds", "not a lien on district taxable property", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "revenue bonds", "contain provision stating payable solely from revenues", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s354_690 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.effect, "property owner", "liable to district for service charges", ["district broadcasts", "property receives signals"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.effect, "property owner", "liable to district for service charge", ["property surrounded by district", "intentional use"], [], "", "", "", [], ""⟩,
        ⟨.effect, "property owner", "deemed to have contracted with district", ["property surrounded by district", "intentional use"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [⟨.duty, "district", "determine receiving property, amount, payment method", [], [], "", "", "", [], ""⟩,
        ⟨.power, "district", "classify property according to signal uses", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "district", "prepare verified physical inspection report", [], [], "", "", "property surrounded by district", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 3⟩, [⟨.duty, "district", "mail notice with exemption declaration", [], [], "at least 30 days prior", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/a", some 4⟩, [⟨.exemption, "property owner", "exempt from service charge", ["receives adequate regional signals from elsewhere"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/b", some 5⟩, [⟨.exemption, "property owner", "exempt from service charge", ["property situation precludes signal use"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/c", some 6⟩, [⟨.exemption, "property owner", "exempt from service charge", ["television not used and no plans"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5/a", some 8⟩, [⟨.exemption, "CATV company property", "exempt from district service charge", ["carries signals by cable under FCC"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5/b", some 9⟩, [⟨.exemption, "State of Oregon property", "exempt from district service charge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "6", some 10⟩, [⟨.effect, "verified declaration", "exempts property for one year", [], [], "valid for one year; u:owner informs of changed circumstances", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "7", some 11⟩, [⟨.duty, "district", "certify delinquent charges with interest to assessor", [], [], "by July 15 annually", "interest at 2/3 of 1%", "", [], ""⟩,
        ⟨.duty, "county assessor", "enter delinquent charges and interest on roll", [], [], "next roll after July 15", "", "", [], ""⟩,
        ⟨.effect, "entered charges and interest", "charge and lien against real property", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "responsible person or district", "pay service charges to tax collector", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "tax collector", "collect charges as other taxes", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "tax collector", "deduct 10 percent of delinquent charges", [], [], "", "10 percent", "", [], ""⟩,
        ⟨.effect, "deducted amount", "included in county distribution percentage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "8", some 12⟩, [], true⟩,
    ⟨⟨x16, "8/a", some 13⟩, [⟨.power, "district board", "agree with owner on service charges", ["authorized by electors at election"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "8/b", some 14⟩, [⟨.power, "district board", "agree with owner on service charges", ["property in surrounded FCC-regulated city"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s354_705 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.power, "district board", "refer proposed maximum service charge increase", [], [], "", "", "emergency", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.power, "district board", "refer proposed additional or alternate financing", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s354_715 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.procedure, "district", "conduct proceedings under ORS 198.920 to 198.955", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s354_990 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.penalty, "property owner", "punished under ORS 162.085", ["knowingly makes false verified declaration"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s354_090, c_s354_410, c_s354_420, c_s354_430, c_s354_435, c_s354_605, c_s354_615, c_s354_625, c_s354_635, c_s354_645, c_s354_650, c_s354_655, c_s354_665, c_s354_675, c_s354_680, c_s354_685, c_s354_690, c_s354_705, c_s354_715, c_s354_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s354_090, c_s354_410, c_s354_420, c_s354_430, c_s354_435, c_s354_605, c_s354_615, c_s354_625, c_s354_635, c_s354_645, c_s354_650, c_s354_655, c_s354_665, c_s354_675, c_s354_680, c_s354_685, c_s354_690, c_s354_705, c_s354_715, c_s354_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T354.N0
