import UsLaw.Kernel.Norm
import States.OR.Code.T246.S0

namespace States.OR.Rules.Code.T246.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T246.«s246.012»
noncomputable abbrev x1 : Sec := States.OR.Code.T246.«s246.021»
noncomputable abbrev x2 : Sec := States.OR.Code.T246.«s246.022»
noncomputable abbrev x3 : Sec := States.OR.Code.T246.«s246.025»
noncomputable abbrev x4 : Sec := States.OR.Code.T246.«s246.046»
noncomputable abbrev x5 : Sec := States.OR.Code.T246.«s246.110»
noncomputable abbrev x6 : Sec := States.OR.Code.T246.«s246.120»
noncomputable abbrev x7 : Sec := States.OR.Code.T246.«s246.140»
noncomputable abbrev x8 : Sec := States.OR.Code.T246.«s246.150»
noncomputable abbrev x9 : Sec := States.OR.Code.T246.«s246.160»
noncomputable abbrev x10 : Sec := States.OR.Code.T246.«s246.170»
noncomputable abbrev x11 : Sec := States.OR.Code.T246.«s246.179»
noncomputable abbrev x12 : Sec := States.OR.Code.T246.«s246.185»
noncomputable abbrev x13 : Sec := States.OR.Code.T246.«s246.190»
noncomputable abbrev x14 : Sec := States.OR.Code.T246.«s246.200»
noncomputable abbrev x15 : Sec := States.OR.Code.T246.«s246.210»
noncomputable abbrev x16 : Sec := States.OR.Code.T246.«s246.245»
noncomputable abbrev x17 : Sec := States.OR.Code.T246.«s246.250»
noncomputable abbrev x18 : Sec := States.OR.Code.T246.«s246.270»
noncomputable abbrev x19 : Sec := States.OR.Code.T246.«s246.410»
noncomputable abbrev x20 : Sec := States.OR.Code.T246.«s246.520»
noncomputable abbrev x21 : Sec := States.OR.Code.T246.«s246.530»
noncomputable abbrev x22 : Sec := States.OR.Code.T246.«s246.540»
noncomputable abbrev x23 : Sec := States.OR.Code.T246.«s246.550»
noncomputable abbrev x24 : Sec := States.OR.Code.T246.«s246.560»
noncomputable abbrev x25 : Sec := States.OR.Code.T246.«s246.565»
noncomputable abbrev x26 : Sec := States.OR.Code.T246.«s246.570»
noncomputable abbrev x27 : Sec := States.OR.Code.T246.«s246.580»
noncomputable abbrev x28 : Sec := States.OR.Code.T246.«s246.590»
noncomputable abbrev x29 : Sec := States.OR.Code.T246.«s246.600»
noncomputable abbrev x30 : Sec := States.OR.Code.T246.«s246.710»
noncomputable abbrev x31 : Sec := States.OR.Code.T246.«s246.820»
noncomputable abbrev x32 : Sec := States.OR.Code.T246.«s246.910»

noncomputable def c_s246_012 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "ballot", "material on which votes are cast", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "county clerk", "county clerk or elections official", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "county governing body", "county court or board of commissioners", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "election", "any election held within this state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.definition, "elector", "individual qualified to vote under Constitution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 5⟩, [⟨.definition, "governing body", "governing body of state subdivision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 6⟩, [⟨.definition, "local elections official", "official authorized for local election functions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7/a", some 7⟩, [], false⟩,
    ⟨⟨x0, "7/b", some 8⟩, [], false⟩,
    ⟨⟨x0, "8", some 9⟩, [⟨.definition, "measure", "propositions, laws or amendments submitted", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8/a", some 10⟩, [], false⟩,
    ⟨⟨x0, "8/b", some 11⟩, [], false⟩,
    ⟨⟨x0, "8/c", some 12⟩, [], false⟩,
    ⟨⟨x0, "8/d", some 13⟩, [], false⟩,
    ⟨⟨x0, "8/e", some 14⟩, [], false⟩,
    ⟨⟨x0, "9", some 15⟩, [⟨.definition, "precinct", "any election precinct", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "10", some 16⟩, [⟨.definition, "vote tally system", "equipment to automatically tally marked ballots", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "11", some 17⟩, [⟨.definition, "voting machine", "device recording and totaling all votes", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s246_021 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.duty, "filing person", "deliver election document and fees", [], ["ORS 247.012 and subsection (2)"], "by 5 pm due date", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.right, "in-line individual", "permitted to file document", ["in line at 5 p.m."], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.permission, "filing person", "file election documents electronically or fax", [], ["ballots, registration cards, signature petitions"], "by 5 pm due date", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 3⟩, [], true⟩,
    ⟨⟨x1, "4/a", some 4⟩, [⟨.duty, "filing person", "receive electronic statement at Secretary's office", [], [], "by 11:59 pm due date", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/b", some 5⟩, [⟨.prohibition, "Secretary of State", "accept statement in non-electronic format", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 6⟩, [⟨.definition, "election document", "declarations, nominating petitions, pamphlets, campaign statements", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s246_022 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.power, "Secretary of State", "alter election document language by rule", [], ["materially changes meaning"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s246_025 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.right, "person with disability", "use signature stamp on election documents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "person with disability", "attest to need on Secretary's form", [], [], "when registering or updating", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s246_046 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.duty, "Secretary and county clerks", "diligently seek out election law violations", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s246_110 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.duty, "Secretary of State", "maintain uniform application of election laws", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s246_120 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.duty, "Secretary of State", "distribute directives; advise and instruct clerks", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "affected county clerk", "comply with directives or instructions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s246_140 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "Secretary of State", "conduct at least three election conferences", [], [], "biennially", "at least 3 conferences", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.duty, "Secretary of State", "conduct conferences after legislative adjournment", [], [], "by December 31 odd years", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.duty, "Secretary of State", "give written notice to county clerks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 3⟩, [⟨.duty, "county clerk or deputy", "attend at least one conference", [], [], "", "at least 1 conference", "", [], ""⟩,
        ⟨.duty, "county clerk or deputy", "comply with Secretary of State instructions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s246_150 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.power, "Secretary of State", "adopt rules administering election laws", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s246_160 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [], true⟩,
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "Secretary of State", "prepare and print election compilations digests", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.duty, "Secretary of State", "distribute compilations and supplies to clerks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.duty, "Secretary of State", "make compilations available free or cost", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s246_170 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.duty, "Secretary of State", "deposit receipts into Miscellaneous Receipts Account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Miscellaneous Receipts Account", "continuously appropriated to Secretary of State", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s246_179 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "Secretary of State", "reimburse clerk expenses from Emergency Board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.duty, "Secretary of State", "reimburse expenses of special congressional election", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/a", some 2⟩, [], false⟩,
    ⟨⟨x11, "2/b", some 3⟩, [⟨.duty, "Secretary of State", "reimburse expenses of state recall election", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "state office", "meaning given in ORS 249.002", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s246_185 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.establishment, "State Treasury", "Elections Fund", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Treasury", "invest Elections Fund moneys under statutes", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "interest and earnings", "credited to Elections Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [], true⟩,
    ⟨⟨x12, "2/a", some 2⟩, [⟨.appropriation, "Elections Fund", "consists of state appropriations for HAVA", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/b", some 3⟩, [⟨.appropriation, "Elections Fund", "consists of federal payments under HAVA", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/c", some 4⟩, [⟨.appropriation, "Elections Fund", "consists of other appropriated amounts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/d", some 5⟩, [⟨.appropriation, "Elections Fund", "consists of interest earned on deposits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 6⟩, [⟨.appropriation, "Elections Fund", "continuously appropriated for HAVA activities", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s246_190 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.power, "Secretary of State", "establish complaint procedures under HAVA", [], [], "", "", "administrative rules", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.duty, "complainant", "file Title III complaint under section rules", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "complainant", "file Title III complaint under ORS 260.345", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s246_200 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.effect, "county clerk", "only officer who may conduct elections", [], ["otherwise provided by law"], "", "", "", [], ""⟩,
        ⟨.definition, "conduct of an election", "establishing precincts, preparing ballots, processing votes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [], true⟩,
    ⟨⟨x14, "2/a", some 2⟩, [⟨.effect, "other elections officers", "may accept filings, prepare pamphlets, publish notices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/b", some 3⟩, [⟨.permission, "Secretary of State", "receive ballots under ORS 253.585", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s246_210 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.power, "county clerk", "supervise local elections officials", [], [], "", "", "administration of election laws", [], ""⟩,
        ⟨.permission, "county clerk", "assist local officials with administration questions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.duty, "two or more clerks", "cooperate to insure uniform supervision", ["supervising same local official"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s246_245 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.duty, "city governing body", "send certified copy of boundary change", [], [], "immediately", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s246_250 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.power, "county clerk", "employ personnel and procure facilities and supplies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.duty, "county governing body", "allow and pay clerk's necessary expenses", [], [], "", "", "out of county treasury", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 2⟩, [⟨.power, "county clerk and deputies", "administer oaths and affirmations", [], [], "", "", "election law administration", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s246_270 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.duty, "county clerk's office", "remain open from 7am to 8pm", [], [], "day of election", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s246_410 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1/a", some 1⟩, [⟨.duty, "Secretary of State", "prepare boundary guidelines after census", [], [], "after federal decennial census", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x19, "1/b/A", some 3⟩, [⟨.duty, "Secretary of State", "deliver directives to each county clerk", [], [], "before apportioning districts", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b/B", some 4⟩, [⟨.duty, "Secretary of State", "deliver directives to local redistricting body", [], [], "before apportioning districts", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/a", some 6⟩, [⟨.power, "county clerk", "create, combine, or divide precincts", [], [], "by 30th day before election", "maximum 10,000 electors", "", [], ""⟩,
        ⟨.duty, "county clerk", "fix boundaries and designate precincts by numbers/names", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/b", some 7⟩, [⟨.duty, "local government body", "fix electoral boundaries in accordance with directive", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 6, some 7]⟩

noncomputable def c_s246_520 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.effect, "election laws and charters", "apply to machine or tally elections", [], ["inconsistent with ORS 246.520-246.600"], "", "", "", [], ""⟩,
        ⟨.exemption, "conflicting law or charter", "inapplicable to machine or tally elections", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s246_530 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.power, "governing body", "procure approved voting machine or tally system", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "governing body", "use approved machine or system at elections", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s246_540 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.power, "county and municipal bodies", "jointly purchase, own, maintain voting equipment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.power, "two or more counties", "jointly use voting machines or tally systems", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s246_550 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.duty, "Secretary of State", "publicly examine submitted machines and tally systems", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.right, "owner or interested person", "submit machine or system for examination", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Secretary of State", "employ up to three expert assistants", [], [], "", "maximum 3 individuals", "", [], ""⟩,
        ⟨.duty, "submitting person", "pay compensation of expert assistants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 2⟩, [⟨.duty, "Secretary of State", "approve or reject equipment", [], [], "within 30 days after examination", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "make report with description, drawings, photographs", ["equipment approved"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "send copy of report to requesting body", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 3⟩, [⟨.permission, "elections authority", "use approved voting machine or tally system", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "elections authority", "use rejected machine or system at election", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "Secretary of State", "reexamining changed approved equipment", ["change does not impair system"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5", some 4⟩, [⟨.power, "Secretary of State", "revoke approval of noncomplying equipment", ["after consulting county clerks"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "elections authority", "use machine or system with revoked approval", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s246_560 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.power, "Secretary of State", "approve voting machine", [], ["machine fails listed requirements"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/a", some 1⟩, [⟨.effect, "voting machine requirement", "secures secrecy of voting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/b", some 2⟩, [⟨.effect, "voting machine requirement", "provides facilities for all candidates and measures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/c", some 3⟩, [⟨.effect, "voting machine requirement", "permits voting for authorized persons and measures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/d", some 4⟩, [⟨.effect, "voting machine requirement", "permits straight or split party voting", [], ["at primary election"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/e", some 5⟩, [⟨.effect, "voting machine requirement", "records votes on separate ballot", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/f", some 6⟩, [⟨.effect, "voting machine requirement", "bars multiple-candidate vote in single operation", [], ["presidential electors"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/g", some 7⟩, [⟨.effect, "voting machine requirement", "disconnects straight party from candidate pointers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/h", some 8⟩, [⟨.effect, "voting machine requirement", "duplicates votes onto paper record copy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/i", some 9⟩, [⟨.effect, "voting machine requirement", "allows viewing paper record without touching", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 10⟩, [], true⟩,
    ⟨⟨x24, "2/a", some 11⟩, [⟨.effect, "vote tally system requirement", "correctly counts properly marked votes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/b", some 12⟩, [⟨.effect, "vote tally system requirement", "ignores overvoted portions but counts rest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/c", some 13⟩, [⟨.effect, "vote tally system requirement", "accumulates precinct ballot and vote totals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/d", some 14⟩, [⟨.effect, "vote tally system requirement", "tallies party votes in primary election", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/e", some 15⟩, [⟨.effect, "vote tally system requirement", "accommodates procedure under ORS 254.155", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/f", some 16⟩, [⟨.effect, "vote tally system requirement", "automatically produces printed, marked, punched totals", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s246_565 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.effect, "computerized voting system", "subject to audit by Secretary of State", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.duty, "county clerk", "obtain and retain operating/maintenance instructions copy", [], [], "", "", "from manufacturer or vendor", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 2⟩, [⟨.duty, "county clerk", "keep log of component maintenance", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "distinguish maintenance during pre-test to certification period", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4", some 3⟩, [], true⟩,
    ⟨⟨x25, "4/a", some 4⟩, [⟨.definition, "Computer", "electronic device performing logical arithmetic memory functions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4/b", some 5⟩, [⟨.definition, "Computer network", "interconnection of communication lines with computer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4/c", some 6⟩, [⟨.definition, "Computer program", "series of instructions permitting computer functioning", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4/d", some 7⟩, [⟨.definition, "Computer software", "programs, procedures and documentation for computer operation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4/e", some 8⟩, [⟨.definition, "Computer system", "set of related computer equipment and software", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s246_570 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.power, "Secretary of State", "contract with county to sell voting systems", [], [], "up to five years", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "include security interest provision in sales agreement", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "security interest", "not released until sale completed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.power, "Secretary of State", "purchase voting systems using ORS 246.590 funds", ["after entering county agreement"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s246_580 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [], true⟩,
    ⟨⟨x27, "1", some 0⟩, [⟨.effect, "sale agreement terms", "annual payments of at least 20 percent", [], [], "on or before December 15", "at least 20 percent plus interest", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.effect, "sale agreement terms", "county pays maintenance, supplies, storage, transportation", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s246_590 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.power, "State Treasurer", "lend investment funds for acquiring voting equipment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/a", some 1⟩, [⟨.effect, "authorized loan purpose", "acquiring voting systems contracted for sale", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/b", some 2⟩, [⟨.effect, "authorized loan purpose", "acquiring computers for elector registration files", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 3⟩, [⟨.establishment, "Legislature", "creates Voting Machine Account in General Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "moneys in account", "continuously appropriated to Secretary of State", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/a", some 4⟩, [⟨.effect, "appropriation purpose", "purchase voting systems or computers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/b", some 5⟩, [⟨.effect, "appropriation purpose", "repayment of borrowed moneys plus interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 6⟩, [⟨.duty, "borrower", "repay loan within five years plus interest", [], [], "within five years", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s246_600 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.duty, "Secretary of State", "deposit county sale payments in account", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "repay State Treasurer annual amount plus interest", [], [], "by December 31 each year", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s246_710 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.power, "county governing body", "request Governor declare county elections emergency", ["county in fiscal distress"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.duty, "Governor", "consult Secretary of State regarding emergency declaration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 2⟩, [], true⟩,
    ⟨⟨x30, "3/a", some 3⟩, [⟨.power, "Governor", "declare county elections emergency", [], [], "within 14 days after consultation", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3/b", some 4⟩, [⟨.power, "Governor", "determine fiscal situation does not impair elections", [], [], "within 14 days after consultation", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4", some 5⟩, [⟨.duty, "Secretary of State", "provide minimally adequate election services in county", [], [], "as soon as practicable", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "5", some 6⟩, [⟨.duty, "Secretary of State", "seek reimbursement from Emergency Board", ["performing services under subsection (4)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "6", some 7⟩, [⟨.power, "county governing body or secretary", "request Governor determine fiscal adequacy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "7/a", some 9⟩, [], true⟩,
    ⟨⟨x30, "7/a/A", some 10⟩, [⟨.duty, "county", "resume conducting elections", [], [], "date determination issued under subsection (6)", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "7/a/B", some 11⟩, [⟨.duty, "county", "resume conducting elections", [], [], "two years after emergency declaration", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "7/b", some 12⟩, [⟨.power, "county governing body", "request declaration to ensure continuous services", [], [], "before or after two-year period", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s246_820 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.power, "Secretary of State", "apply to circuit court for compliance order", ["official fails to comply"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.duty, "court", "dispose of matter as soon as possible", [], [], "within five days of application", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 2⟩, [⟨.effect, "statutory remedy", "is cumulative and nonexclusive", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s246_910 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.right, "adversely affected person", "appeal official election action to circuit court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [⟨.procedure, "appellant", "file appeal within 60 days of service", [], [], "within 60 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3", some 2⟩, [⟨.right, "party to appeal", "appeal circuit court decision to Court of Appeals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "4", some 3⟩, [⟨.power, "courts", "give precedence to election appeals on dockets", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "5", some 4⟩, [⟨.effect, "appeal remedy", "is cumulative and nonexclusive", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def all : List Coverage := [c_s246_012, c_s246_021, c_s246_022, c_s246_025, c_s246_046, c_s246_110, c_s246_120, c_s246_140, c_s246_150, c_s246_160, c_s246_170, c_s246_179, c_s246_185, c_s246_190, c_s246_200, c_s246_210, c_s246_245, c_s246_250, c_s246_270, c_s246_410, c_s246_520, c_s246_530, c_s246_540, c_s246_550, c_s246_560, c_s246_565, c_s246_570, c_s246_580, c_s246_590, c_s246_600, c_s246_710, c_s246_820, c_s246_910]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s246_012, c_s246_021, c_s246_022, c_s246_025, c_s246_046, c_s246_110, c_s246_120, c_s246_140, c_s246_150, c_s246_160, c_s246_170, c_s246_179, c_s246_185, c_s246_190, c_s246_200, c_s246_210, c_s246_245, c_s246_250, c_s246_270, c_s246_410, c_s246_520, c_s246_530, c_s246_540, c_s246_550, c_s246_560, c_s246_565, c_s246_570, c_s246_580, c_s246_590, c_s246_600, c_s246_710, c_s246_820, c_s246_910].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T246.N0
