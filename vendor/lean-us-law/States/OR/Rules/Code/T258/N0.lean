import UsLaw.Kernel.Norm
import States.OR.Code.T258.S0

namespace States.OR.Rules.Code.T258.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T258.«s258.006»
noncomputable abbrev x1 : Sec := States.OR.Code.T258.«s258.016»
noncomputable abbrev x2 : Sec := States.OR.Code.T258.«s258.026»
noncomputable abbrev x3 : Sec := States.OR.Code.T258.«s258.036»
noncomputable abbrev x4 : Sec := States.OR.Code.T258.«s258.046»
noncomputable abbrev x5 : Sec := States.OR.Code.T258.«s258.055»
noncomputable abbrev x6 : Sec := States.OR.Code.T258.«s258.063»
noncomputable abbrev x7 : Sec := States.OR.Code.T258.«s258.065»
noncomputable abbrev x8 : Sec := States.OR.Code.T258.«s258.075»
noncomputable abbrev x9 : Sec := States.OR.Code.T258.«s258.085»
noncomputable abbrev x10 : Sec := States.OR.Code.T258.«s258.150»
noncomputable abbrev x11 : Sec := States.OR.Code.T258.«s258.161»
noncomputable abbrev x12 : Sec := States.OR.Code.T258.«s258.171»
noncomputable abbrev x13 : Sec := States.OR.Code.T258.«s258.181»
noncomputable abbrev x14 : Sec := States.OR.Code.T258.«s258.190»
noncomputable abbrev x15 : Sec := States.OR.Code.T258.«s258.200»
noncomputable abbrev x16 : Sec := States.OR.Code.T258.«s258.211»
noncomputable abbrev x17 : Sec := States.OR.Code.T258.«s258.221»
noncomputable abbrev x18 : Sec := States.OR.Code.T258.«s258.231»
noncomputable abbrev x19 : Sec := States.OR.Code.T258.«s258.241»
noncomputable abbrev x20 : Sec := States.OR.Code.T258.«s258.250»
noncomputable abbrev x21 : Sec := States.OR.Code.T258.«s258.260»
noncomputable abbrev x22 : Sec := States.OR.Code.T258.«s258.270»
noncomputable abbrev x23 : Sec := States.OR.Code.T258.«s258.280»
noncomputable abbrev x24 : Sec := States.OR.Code.T258.«s258.290»
noncomputable abbrev x25 : Sec := States.OR.Code.T258.«s258.300»

noncomputable def c_s258_006 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Candidate", "candidate for nomination or election", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Contestant", "person filing contest petition under ORS 258.036", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [], true⟩,
    ⟨⟨x0, "3/a", some 3⟩, [⟨.definition, "Contestee", "all non-contestant candidates for nomination or office", [], [], "", "", "nomination or election contest", [], ""⟩], true⟩,
    ⟨⟨x0, "3/b", some 4⟩, [⟨.definition, "Contestee", "chief petitioner and persons involved in cause", [], [], "", "", "initiative measure contest", [], ""⟩], true⟩,
    ⟨⟨x0, "3/c", some 5⟩, [⟨.definition, "Contestee", "public officer subject to recall", [], [], "", "", "recall election contest", [], ""⟩], true⟩,
    ⟨⟨x0, "3/d", some 6⟩, [⟨.definition, "Contestee", "county clerk", ["cause is ORS 258.016 (6) or (7)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 7⟩, [⟨.definition, "County clerk", "county clerk or election official in charge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 8⟩, [⟨.definition, "Elector", "individual qualified under Oregon Constitution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 9⟩, [⟨.definition, "Full recount", "recount of all precincts in contest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 10⟩, [], true⟩,
    ⟨⟨x0, "7/a", some 11⟩, [⟨.definition, "Measure", "proposed law submitted at election", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7/b", some 12⟩, [⟨.definition, "Measure", "Act or part of Act submitted", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7/c", some 13⟩, [⟨.definition, "Measure", "constitutional revision or amendment submitted", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7/d", some 14⟩, [⟨.definition, "Measure", "local, special or municipal legislation submitted", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7/e", some 15⟩, [⟨.definition, "Measure", "proposition or question submitted", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8", some 16⟩, [], true⟩,
    ⟨⟨x0, "8/a", some 17⟩, [⟨.definition, "Partial recount", "recount of five percent of precincts", ["greater than three precincts"], [], "", "5 percent", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8/b", some 18⟩, [⟨.definition, "Partial recount", "recount of three specified precincts", ["greater than five percent"], [], "", "3 precincts", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s258_016 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.right, "authorized elector, candidate or official", "contest nomination, election, recall or measure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1", some 0⟩, [⟨.effect, "deliberate and material law violation", "ground for contest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.effect, "ineligibility of person elected", "ground for contest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.effect, "illegal votes", "ground for contest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 3⟩, [⟨.effect, "mistake or fraud in canvass", "ground for contest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 4⟩, [⟨.effect, "fraud in count of votes", "ground for contest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6", some 5⟩, [⟨.effect, "ballot distribution error by election official", "ground for contest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "7", some 6⟩, [⟨.effect, "challenge to eligible elector determination", "ground for contest", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s258_026 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.effect, "nomination or election of person", "set aside", ["knowledge or connivance in cause"], ["neither condition met"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.effect, "nomination or election of person", "set aside", ["illegal votes reduced below another candidate"], ["neither condition met"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 3⟩, [⟨.effect, "nomination or election of person", "set aside for distribution error", ["error changed winner outcome"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 4⟩, [], true⟩,
    ⟨⟨x2, "3/a", some 5⟩, [⟨.effect, "approval or rejection of measure", "set aside", ["subtracted votes reverse outcome"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b", some 6⟩, [⟨.effect, "approval or rejection of measure", "set aside for distribution error", ["distribution error reversed outcome"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 7⟩, [], true⟩,
    ⟨⟨x2, "4/a", some 8⟩, [⟨.effect, "result of recall election", "set aside", ["subtracted votes reverse result"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/b", some 9⟩, [⟨.effect, "result of recall election", "set aside for distribution error", ["distribution error reversed result"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s258_036 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.right, "person authorized to contest", "file petition of contest", [], [], "within 40 days or 7 days of recount", "40 days or 7 days", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.procedure, "person authorized to contest", "file with Circuit Court for Marion County", [], [], "", "", "specified state measures and high offices", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.procedure, "person authorized to contest", "file with circuit court of elector majority", [], [], "", "", "legislative, circuit judge or district attorney", [], ""⟩], true⟩,
    ⟨⟨x3, "1/c", some 3⟩, [⟨.procedure, "person authorized to contest", "file with circuit court of filing officer", [], [], "", "", "local offices or measures", [], ""⟩], true⟩,
    ⟨⟨x3, "1/d", some 4⟩, [⟨.procedure, "person authorized to contest", "file with circuit court of recall officer", [], [], "", "", "recall of public officer", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 5⟩, [], true⟩,
    ⟨⟨x3, "2/a", some 6⟩, [⟨.procedure, "petition of contest", "be verified; specify cause of contest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 7⟩, [⟨.procedure, "petition of contest", "specify names of all contestees", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s258_046 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "losing party", "pay costs, disbursements and attorney fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.duty, "county", "pay recanvass cost if contestant prevails", ["canvass mistake", "state or county contest"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.duty, "city", "pay recanvass cost if contestant prevails", ["canvass mistake", "city contest"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/c", some 3⟩, [⟨.duty, "other political subdivision", "pay recanvass cost if contestant prevails", ["canvass mistake", "subdivision contest"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 4⟩, [⟨.prohibition, "court", "assess fees against county clerk", [], ["specific finding of fault"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s258_055 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "contestant", "publish notice of petition in county newspaper", [], ["subsection (2) applies"], "within three business days of filing", "3 business days", "", [], ""⟩,
        ⟨.effect, "circuit court", "jurisdiction complete 10 days after published notice", [], ["subsection (2) applies"], "", "10 days", "", [], ""⟩,
        ⟨.right, "any interested person", "appear and contest proceeding validity", [], [], "within 10 days after notice published", "10 days", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [], true⟩,
    ⟨⟨x5, "2/a", some 2⟩, [⟨.exemption, "contestant", "publication requirement exempt", [], [], "", "", "state measure", [], ""⟩], true⟩,
    ⟨⟨x5, "2/b", some 3⟩, [⟨.exemption, "contestant", "publication requirement exempt", [], [], "", "", "presidential elector candidate", [], ""⟩], true⟩,
    ⟨⟨x5, "2/c", some 4⟩, [⟨.exemption, "contestant", "publication requirement exempt", [], [], "", "", "specified high federal or state offices", [], ""⟩], true⟩,
    ⟨⟨x5, "2/d", some 5⟩, [⟨.exemption, "contestant", "publication requirement exempt", [], [], "", "", "specified high state officer recalls", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 6⟩, [⟨.duty, "contestant", "serve petition copy by certified mail", [], [], "not later than two business days", "2 business days", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/a", some 7⟩, [⟨.duty, "contestant", "file petition copy with Secretary of State", ["Secretary not contestee", "state office/measure"], [], "not later than one business day", "1 business day", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/b", some 8⟩, [⟨.duty, "contestant", "file petition copy with county clerk", ["county clerk not contestee", "local contest"], [], "not later than one business day", "1 business day", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 9⟩, [⟨.duty, "circuit court", "fix hearing time; give written notice", [], [], "not later than fifth day before hearing", "5 days", "", [], ""⟩,
        ⟨.duty, "circuit court", "give contest proceeding precedence on docket", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 10⟩, [⟨.duty, "circuit court", "hear proceeding without jury; issue written findings", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "contestant", "burden of proof by clear and convincing evidence", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s258_063 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "circuit court", "render judgment affirming or setting aside recall", [], [], "after contest hearing", "", "", [], ""⟩,
        ⟨.procedure, "court", "hold special recall election", ["court sets aside recall results"], [], "within 35 days after judgment", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "county of clerk or official", "bear cost of special election", ["official committed ballot distribution error"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s258_065 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "circuit court", "render judgment affirming or setting aside election", [], [], "after contest hearing", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.duty, "circuit court", "declare nomination vacant", ["judgment sets aside nomination"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.effect, "incumbent", "remain in office until successor elected", ["judgment sets aside election"], ["subsection (4) of this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 3⟩, [⟨.duty, "circuit court", "declare office vacant", ["judgment sets aside election defeating incumbent"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 4⟩, [⟨.procedure, "elections official", "resubmit candidate names at special election", ["judgment under ORS 258.026 (2)"], [], "next available election date", "", "", [], ""⟩,
        ⟨.duty, "county of clerk or official", "bear cost of election", ["official committed ballot distribution error"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s258_075 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "circuit court", "render judgment on measure approval or rejection", [], ["subsection (4) of this section", "t:after contest hearing"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "circuit court", "direct measure resubmitted at special election", ["judgment sets aside approval or rejection"], [], "", "", "", [], ""⟩,
        ⟨.duty, "circuit court", "provide sufficient time for adequate notice", [], [], "in setting election date", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/a", some 2⟩, [⟨.permission, "circuit court", "set special election on second Tuesday March", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b", some 3⟩, [⟨.permission, "circuit court", "set special election on third Tuesday May", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/c", some 4⟩, [⟨.permission, "circuit court", "set special election on fourth Tuesday August", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/d", some 5⟩, [⟨.permission, "circuit court", "set special election on November date", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 6⟩, [⟨.duty, "county of clerk or official", "bear cost of special election", ["official committed ballot distribution error"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 7⟩, [⟨.duty, "court", "determine validity of elector participation challenge", ["contest under ORS 258.016 (7)"], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "rely on ORS chapter 247; receive testimony", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "order clerk redetermine electors and certify results", ["challenge valid and outcome-determinative"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s258_085 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.right, "party to contest proceeding", "appeal circuit court judgment to Court Appeals", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "appeal", "take precedence over other docket business", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s258_150 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "Secretary of State", "ensure recount procedures accurate, fast, cheap", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Secretary of State", "determine procedure to conduct simultaneous recounts", ["demands filed for multiple recounts"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/a", some 2⟩, [⟨.duty, "Secretary of State", "ensure recounts conducted consistently, transparently, accurately", [], [], "", "", "specified federal, state and judicial offices", [], ""⟩], true⟩,
    ⟨⟨x10, "2/b", some 3⟩, [⟨.duty, "county clerk", "notify Secretary of State of recount details", [], [], "", "", "recount described in paragraph (a)", [], ""⟩], true⟩,
    ⟨⟨x10, "2/b/A", some 4⟩, [], true⟩,
    ⟨⟨x10, "2/b/B", some 5⟩, [], true⟩,
    ⟨⟨x10, "2/b/C", some 6⟩, [], true⟩,
    ⟨⟨x10, "2/b/D", some 7⟩, [], true⟩,
    ⟨⟨x10, "2/c", some 8⟩, [⟨.duty, "Secretary of State", "review recount notices and processes for consistency", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "certify results reported by county clerks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/d", some 9⟩, [⟨.power, "Secretary of State", "adopt rules to implement subsection", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s258_161 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.right, "candidate or party officer", "file demand requiring recount in specified precincts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.right, "elector", "file demand requiring recount on measure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.right, "county clerk", "file demand requiring recount", [], ["cash deposit requirement"], "", "", "", [], ""⟩,
        ⟨.duty, "county of clerk", "pay cost of recount under subsection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 3⟩, [⟨.right, "person making demand", "specify partial or full recount in demand", [], ["subsection (9) of this section"], "", "", "", [], ""⟩,
        ⟨.duty, "person making demand", "specify precincts with cast votes", ["demanding partial recount"], [], "", "", "", [], ""⟩,
        ⟨.right, "person making demand", "file supplemental demand for remaining precincts", ["first demand was partial recount"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 4⟩, [⟨.duty, "person demanding recount", "accompany demand with cash deposit", [], ["subsections (3) and (6)", "a:$15 per precinct up to $8000"], "", "", "", [], ""⟩,
        ⟨.permission, "Secretary of State", "retain deposit without depositing in General Fund", [], [], "within 60 days after election", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6", some 5⟩, [⟨.power, "Secretary of State", "waive cash deposit requirement upon clerk application", ["outcome changes due to nondeliberate error"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county of clerk or official", "pay recount cost under subsection", ["official committed error"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "7", some 6⟩, [⟨.procedure, "person demanding recount", "file demand in form prescribed by Secretary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "8", some 7⟩, [⟨.procedure, "person demanding recount", "file first demand", [], ["subsection (9) of this section", "t:within 42 days after election"], "", "", "", [], ""⟩,
        ⟨.procedure, "person demanding recount", "file supplemental demand", [], [], "within 52 days after election", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "9", some 8⟩, [⟨.duty, "electors of presidential candidates", "file demand for full recount only", [], [], "within 5 business days after declaration", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s258_171 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.effect, "person making recount demand", "bound by original returns", [], ["person demands full recount", "subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.permission, "county clerk", "combine recounted votes with nonrecounted votes", ["demand made under ORS 258.161 (3)"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s258_181 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.prohibition, "elections officials", "conduct more than one recount", [], ["subsection (4) of this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.effect, "Secretary of State", "treat first received demand as recount demand", ["two or more measure demands filed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.effect, "Secretary of State", "treat highest-vote losing candidate demand as demand", ["multiple office demands filed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 3⟩, [⟨.right, "elector", "file supplemental demand under ORS 258.161", ["demand specifies partial recount"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s258_190 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "Secretary of State", "direct official or clerk conduct recount", [], [], "after recount demand filed", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.duty, "Secretary of State", "notify affected candidates of recount", [], [], "within 3 days after first demand", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.duty, "official conducting recount", "notify candidates or measure demandant of recount", [], [], "reasonable time before recount", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s258_200 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "official directed to recount", "appoint counting boards from county electors", [], [], "after receiving notice from Secretary", "", "", [], ""⟩,
        ⟨.prohibition, "official directed to recount", "appoint candidates for office voted upon", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "official directed to recount", "appoint counting board from single political party", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.duty, "official directed to recount", "compensate board members at minimum wage rate", [], [], "", "at least higher minimum wage", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s258_211 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "official directed to recount", "open ballot boxes only before counting board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.duty, "counting board", "conduct recount by hand", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/a", some 2⟩, [⟨.right, "candidate or authorized elector", "watch recount upon request", [], [], "", "", "nomination or office recount", [], ""⟩], true⟩,
    ⟨⟨x16, "2/b", some 3⟩, [⟨.right, "electors advocating or opposing measure", "watch recount upon request", [], [], "", "", "measure recount", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 4⟩, [], false⟩,
    ⟨⟨x16, "3/a", some 5⟩, [⟨.duty, "county clerk", "deposit voting machine paper record into box", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/b", some 6⟩, [⟨.effect, "paper record copies", "are ballots to be recounted", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s258_221 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "official directed to conduct recount", "complete recount as soon as practicable", [], [], "after demand is filed", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [], true⟩,
    ⟨⟨x17, "2/a", some 2⟩, [⟨.duty, "official directed to conduct recount", "certify abstract of votes to Secretary", ["full recount", "t:after completion of recount"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/b", some 3⟩, [⟨.duty, "official directed to conduct recount", "certify abstract to certificate or proclamation official", ["full recount", "t:after completion of recount"], [], "", "", "", [], ""⟩,
        ⟨.duty, "official responsible", "issue appropriate certificate or proclamation", ["full recount"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/c", some 4⟩, [⟨.duty, "official directed to conduct recount", "notify demandant by mail of result, cost", ["full recount"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 5⟩, [⟨.duty, "official directed to conduct recount", "certify recount cost to Secretary of State", [], [], "within 30 days after recount completion", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s258_231 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.permission, "certification of recount costs", "include board compensation, overtime, postage, security", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x18, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x18, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x18, "2", some 5⟩, [⟨.prohibition, "certification of recount costs", "include general administrative costs or allowances", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/a", some 6⟩, [], true⟩,
    ⟨⟨x18, "2/b", some 7⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s258_241 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.effect, "abstract of votes from recount", "is official return of election", ["full recount"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.prohibition, "official conducting recount", "certify abstract of votes recounted", ["partial recount", "u:ORS 258.171 (2)"], [], "", "", "", [], ""⟩,
        ⟨.effect, "abstract of original count", "is official return of election", ["partial recount", "u:ORS 258.171 (2)"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s258_250 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.duty, "Secretary of State", "refund deposit to demandant", ["outcome changed or plurality received"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.duty, "Secretary of State", "transfer deposit and excess to special account", ["full recount omitted or outcome unchanged"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x20, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x20, "2/b/A", some 4⟩, [], true⟩,
    ⟨⟨x20, "2/b/B", some 5⟩, [], true⟩,
    ⟨⟨x20, "3", some 6⟩, [⟨.appropriation, "special account moneys", "appropriated for recount reimbursement and refunds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 7⟩, [⟨.duty, "Secretary of State", "request DAS issue warrants for certified cost", [], [], "upon receiving signed certificate", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "refund remaining deposit to demandant", [], [], "upon receipt of DAS warrant", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5", some 8⟩, [⟨.duty, "person filing demand", "pay excess cost to Secretary of State", ["cost exceeds deposit", "no refund qualified"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s258_260 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.power, "Secretary of State", "collect allowable incurred costs", ["multicounty or statewide election recount demanded"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s258_270 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.procedure, "Secretary of State", "equitably apportion simultaneous recount costs among persons", ["two or more recounts simultaneous"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "determine apportionment with advice of recount official", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s258_280 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.duty, "Secretary of State", "order full recount for filed offices", ["equal high votes or difference <= 0.2%"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "order full recount for other offices", ["equal high votes or difference <= 0.2%"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x23, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x23, "2/a", some 4⟩, [⟨.duty, "Secretary of State", "order full recount for filed nonpartisan offices", ["votes differ from majority <= 0.2%"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "order full recount for other nonpartisan offices", ["votes differ from majority <= 0.2%"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/b", some 5⟩, [⟨.exemption, "certain specified county offices", "exemption from nonpartisan automatic recount rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 6⟩, [⟨.duty, "county, city, district or state", "pay cost of full automatic recount", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 5, some 6]⟩

noncomputable def c_s258_290 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.duty, "Secretary of State", "order full recount for filed measures", ["difference <= 0.2% total votes"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "order full recount for other measures", ["difference <= 0.2% total votes"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.duty, "state, county, city or district", "pay cost of full recount on measure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [⟨.exemption, "measure election", "exemption from automatic recount", ["less than 50% turnout under Constitution"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s258_300 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.duty, "elections officer preparing canvass", "notify Secretary of State of automatic recount", [], [], "immediately following canvass completion", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s258_006, c_s258_016, c_s258_026, c_s258_036, c_s258_046, c_s258_055, c_s258_063, c_s258_065, c_s258_075, c_s258_085, c_s258_150, c_s258_161, c_s258_171, c_s258_181, c_s258_190, c_s258_200, c_s258_211, c_s258_221, c_s258_231, c_s258_241, c_s258_250, c_s258_260, c_s258_270, c_s258_280, c_s258_290, c_s258_300]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s258_006, c_s258_016, c_s258_026, c_s258_036, c_s258_046, c_s258_055, c_s258_063, c_s258_065, c_s258_075, c_s258_085, c_s258_150, c_s258_161, c_s258_171, c_s258_181, c_s258_190, c_s258_200, c_s258_211, c_s258_221, c_s258_231, c_s258_241, c_s258_250, c_s258_260, c_s258_270, c_s258_280, c_s258_290, c_s258_300].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T258.N0
