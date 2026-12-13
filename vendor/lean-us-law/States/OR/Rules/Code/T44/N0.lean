import UsLaw.Kernel.Norm
import States.OR.Code.T44.S0

namespace States.OR.Rules.Code.T44.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T44.«s44.080»
noncomputable abbrev x1 : Sec := States.OR.Code.T44.«s44.090»
noncomputable abbrev x2 : Sec := States.OR.Code.T44.«s44.150»
noncomputable abbrev x3 : Sec := States.OR.Code.T44.«s44.240»
noncomputable abbrev x4 : Sec := States.OR.Code.T44.«s44.320»
noncomputable abbrev x5 : Sec := States.OR.Code.T44.«s44.370»
noncomputable abbrev x6 : Sec := States.OR.Code.T44.«s44.415»
noncomputable abbrev x7 : Sec := States.OR.Code.T44.«s44.510»
noncomputable abbrev x8 : Sec := States.OR.Code.T44.«s44.520»
noncomputable abbrev x9 : Sec := States.OR.Code.T44.«s44.530»
noncomputable abbrev x10 : Sec := States.OR.Code.T44.«s44.540»
noncomputable abbrev x11 : Sec := States.OR.Code.T44.«s44.545»
noncomputable abbrev x12 : Sec := States.OR.Code.T44.«s44.547»
noncomputable abbrev x13 : Sec := States.OR.Code.T44.«s44.550»
noncomputable abbrev x14 : Sec := States.OR.Code.T44.«s44.552»
noncomputable abbrev x15 : Sec := States.OR.Code.T44.«s44.554»
noncomputable abbrev x16 : Sec := States.OR.Code.T44.«s44.556»
noncomputable abbrev x17 : Sec := States.OR.Code.T44.«s44.558»
noncomputable abbrev x18 : Sec := States.OR.Code.T44.«s44.560»
noncomputable abbrev x19 : Sec := States.OR.Code.T44.«s44.562»
noncomputable abbrev x20 : Sec := States.OR.Code.T44.«s44.564»
noncomputable abbrev x21 : Sec := States.OR.Code.T44.«s44.566»

noncomputable def c_s44_080 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.right, "witness", "protected from improper questions and harsh demeanor", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "detain witness only as justice requires", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s44_090 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.exemption, "witness served subpoena in good faith", "exonerated from civil arrest during attendance", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "arrest contrary to section", "void", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "officer willfully arresting witness", "contempt of court; double damages to witness", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "officer willfully arresting witness", "liable to subpoenaing party for damages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.exemption, "arresting officer", "not liable without required affidavit from witness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/a", some 2⟩, [⟨.duty, "witness claiming exemption", "state subpoena details in required affidavit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 3⟩, [⟨.duty, "witness claiming exemption", "state non-procurement to avoid arrest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 4⟩, [⟨.power, "arresting officer", "take affidavit", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "arresting officer", "exonerated from liability upon taking affidavit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 5⟩, [⟨.power, "court, judge or officer", "discharge witness from arrest violating section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s44_150 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.power, "sheriff, deputy or appointee", "break into building or vessel and serve", ["witness concealed to prevent service"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s44_240 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "superintendent", "deliver confined witness to county sheriff", ["court orders removal and production"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "sheriff", "give signed receipt when taking witness custody", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "sheriff", "be responsible for witness custody until return", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "superintendent", "give signed receipt upon return of witness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.power, "superintendent", "give sheriff list of permitted communicators", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "sheriff", "permit communication only with designated persons", [], ["otherwise required by law", "upon receiving list"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 5⟩, [⟨.duty, "sheriff", "liable for expenses during witness custody", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "sheriff", "recover witness care costs from plaintiff", ["witness is party plaintiff"], [], "", "", "", [], ""⟩,
        ⟨.effect, "sheriff", "lien upon judgment for plaintiff", ["witness is party plaintiff"], [], "", "", "", [], ""⟩,
        ⟨.right, "sheriff", "entitled to witness fees and mileage", [], ["witness is party plaintiff"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 5]⟩

noncomputable def c_s44_320 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.power, "named court officers and reporters", "take testimony and administer oaths generally", [], [], "", "", "", [], ""⟩,
        ⟨.power, "authorized other persons", "take testimony and oaths in particular cases", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s44_370 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.effect, "witness", "presumed to speak truth", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "truth presumption", "overcome by manner, character, motives, contradiction", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "jury", "exclusive judges of witness credibility", ["trial is by jury"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s44_415 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.right, "witness", "receive $30 daily plus 25 cents/mile", [], ["subsection (2)", "reasonably available carrier cost"], "", "$30/day; 25 cents/mile", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.right, "witness", "receive $5 daily plus 8 cents/mile", ["criminal, public body proceeding", "carrier cost"], [], "", "$5/day; 8 cents/mile", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.definition, "public body", "state, city, county, school district, public corporation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s44_510 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [], true⟩,
    ⟨⟨x7, "1", some 0⟩, [⟨.definition, "information", "written, oral, pictorial, recorded news or data", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.definition, "medium of communication", "periodical, book, syndicate, broadcast, cable", [], ["governmental utterances or political publications"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.definition, "processing", "compiling, storing and editing of information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 3⟩, [⟨.definition, "published information", "any information disseminated to the public", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 4⟩, [⟨.definition, "unpublished information", "information not disseminated to the public", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s44_520 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [⟨.prohibition, "legislative, executive, judicial officer or body", "require medium person to disclose information source", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.prohibition, "legislative, executive, judicial officer or body", "require medium person to disclose unpublished information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 3⟩, [⟨.prohibition, "legislative, executive, judicial officer or body", "search papers, effects, premises of medium person", [], ["probable cause person committed crime"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s44_530 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.effect, "ORS 44.520", "applies regardless of prior disclosure elsewhere", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.effect, "ORS 44.520", "continues to apply after termination of medium connection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.exemption, "civil defamation defendant asserting defense", "ORS 44.520 (1) does not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s44_540 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.effect, "informant offering self as witness", "deemed consent to examine ORS 44.520 person", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s44_545 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "court", "expedite action and give precedence", ["child victim crime", "child witness", "good cause"], ["subsection (2)"], "", "", "", [], ""⟩,
        ⟨.duty, "judge", "consider child age and adverse delay impact", ["determining continuance"], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "make written findings and conclusions", ["granting continuance"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.exemption, "juvenile proceeding", "subsection (1) does not apply", [], ["termination of parental rights"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s44_547 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "attorney or party calling witness", "notify court of needed special accommodations", [], [], "at least 7 days before trial", "", "", [], ""⟩,
        ⟨.duty, "court", "order appropriate accommodations upon notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x12, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x12, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x12, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x12, "1/f", some 6⟩, [], true⟩,
    ⟨⟨x12, "2", some 7⟩, [⟨.definition, "developmental disability", "disability from intellectual or neurological impairment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/a", some 8⟩, [], true⟩,
    ⟨⟨x12, "2/b", some 9⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s44_550 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [], true⟩,
    ⟨⟨x13, "1", some 0⟩, [⟨.definition, "civil case", "proceeding other than criminal prosecution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.definition, "law enforcement unit", "city police, sheriff's department, university police", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x13, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x13, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x13, "3", some 5⟩, [⟨.definition, "police officer", "full-time peace officer enforcing criminal laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 6⟩, [⟨.definition, "tribunal", "body requiring witness attendance by subpoena", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s44_552 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.procedure, "party in civil case", "serve subpoena personally or on immediate superior", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/a", some 2⟩, [⟨.duty, "person issuing subpoena to officer", "indicate on face whether expert opinion asked", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/b", some 3⟩, [⟨.prohibition, "tribunal", "require expert opinion of officer", [], ["subpoena indicates expert opinion asked"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3]⟩

noncomputable def c_s44_554 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], true⟩,
    ⟨⟨x15, "1/a", some 1⟩, [⟨.right, "officer subpoenaed as expert", "receive normal salary from employing unit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/b", some 2⟩, [⟨.right, "officer subpoenaed as expert", "receive actual traveling expenses from employing unit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/a", some 4⟩, [⟨.duty, "subpoenaing party", "reimburse employing unit for officer compensation costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/b", some 5⟩, [⟨.duty, "subpoenaing party", "tender $160 per day with subpoena", [], [], "", "$160 per day", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/c", some 6⟩, [⟨.duty, "subpoenaing party", "tender $80 per day for telephone testimony", [], [], "", "$80 per day; prior arrangements made", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 7⟩, [⟨.effect, "excess tendered amount", "refunded if actual expenses are less", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4/a", some 9⟩, [⟨.duty, "subpoenaing party", "pay excess if actual expenses greater", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4/b", some 10⟩, [⟨.exemption, "subpoenaing party", "excess not payable", [], ["statement mailed within seven days"], "within seven days after final day", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5", some 11⟩, [⟨.prohibition, "court or tribunal", "require additional fee prior to continued appearance", ["continued on own motion"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 5, some 6, some 7, some 9, some 10, some 11]⟩

noncomputable def c_s44_556 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.right, "police officer or state police employee", "demand one-day payment in advance", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "court or tribunal", "compel attendance before demanded payment tendered", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s44_558 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.prohibition, "court or tribunal", "order officer to return for subsequent proceedings", [], ["party tenders same sum first"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s44_560 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.effect, "ORS 44.552, 44.554 and 44.558", "apply to officer deposition subpoenas", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s44_562 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.permission, "officer subpoenaed as expert", "agree with party to appear another time", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s44_564 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.right, "law enforcement unit or state police", "standing to sue to recover reimbursement funds", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s44_566 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.exemption, "proceeding with public body party", "ORS 44.550 to 44.566 do not apply", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "public body", "has meaning given in ORS 30.260", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s44_080, c_s44_090, c_s44_150, c_s44_240, c_s44_320, c_s44_370, c_s44_415, c_s44_510, c_s44_520, c_s44_530, c_s44_540, c_s44_545, c_s44_547, c_s44_550, c_s44_552, c_s44_554, c_s44_556, c_s44_558, c_s44_560, c_s44_562, c_s44_564, c_s44_566]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s44_080, c_s44_090, c_s44_150, c_s44_240, c_s44_320, c_s44_370, c_s44_415, c_s44_510, c_s44_520, c_s44_530, c_s44_540, c_s44_545, c_s44_547, c_s44_550, c_s44_552, c_s44_554, c_s44_556, c_s44_558, c_s44_560, c_s44_562, c_s44_564, c_s44_566].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T44.N0
