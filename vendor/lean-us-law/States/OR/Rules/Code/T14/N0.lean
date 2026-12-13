import UsLaw.Kernel.Norm
import States.OR.Code.T14.S0

namespace States.OR.Rules.Code.T14.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T14.«s14.030»
noncomputable abbrev x1 : Sec := States.OR.Code.T14.«s14.040»
noncomputable abbrev x2 : Sec := States.OR.Code.T14.«s14.050»
noncomputable abbrev x3 : Sec := States.OR.Code.T14.«s14.060»
noncomputable abbrev x4 : Sec := States.OR.Code.T14.«s14.080»
noncomputable abbrev x5 : Sec := States.OR.Code.T14.«s14.110»
noncomputable abbrev x6 : Sec := States.OR.Code.T14.«s14.120»
noncomputable abbrev x7 : Sec := States.OR.Code.T14.«s14.130»
noncomputable abbrev x8 : Sec := States.OR.Code.T14.«s14.160»
noncomputable abbrev x9 : Sec := States.OR.Code.T14.«s14.165»
noncomputable abbrev x10 : Sec := States.OR.Code.T14.«s14.175»
noncomputable abbrev x11 : Sec := States.OR.Code.T14.«s14.210»
noncomputable abbrev x12 : Sec := States.OR.Code.T14.«s14.250»
noncomputable abbrev x13 : Sec := States.OR.Code.T14.«s14.260»
noncomputable abbrev x14 : Sec := States.OR.Code.T14.«s14.270»
noncomputable abbrev x15 : Sec := States.OR.Code.T14.«s14.275»

noncomputable def c_s14_030 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.power, "court", "exercise jurisdiction over foreign cause of action", [], ["specific recovery or injury to out-of-state land"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s14_040 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], true⟩,
    ⟨⟨x1, "1", some 0⟩, [⟨.procedure, "plaintiff", "commence action in county where property situated", [], [], "", "", "actions concerning real property", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.procedure, "plaintiff", "commence action in county where property situated", [], [], "", "", "recovery of distrained personal property", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.procedure, "plaintiff", "commence suit in county where property situated", [], [], "", "", "partition of real property", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 3⟩, [⟨.procedure, "plaintiff", "commence suit in county where property situated", [], [], "", "", "foreclosure on real property", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 4⟩, [⟨.procedure, "plaintiff", "commence suit in county where property situated", [], [], "", "", "adverse claim or contract on realty", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s14_050 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.procedure, "plaintiff", "commence action where cause arose", [], [], "", "", "recovery of statutory penalty or forfeiture", [], ""⟩,
        ⟨.permission, "plaintiff", "commence action in bordering county", [], [], "", "", "offense on multi-county water", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.procedure, "plaintiff", "commence action where cause arose", [], [], "", "", "action against public officer or assistant", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s14_060 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.permission, "plaintiff", "bring suit where cause of suit arose", [], [], "", "", "suit against state department or official; u:causes in ORS 14.040", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s14_080 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.procedure, "plaintiff", "commence action where defendants reside or arose", [], [], "", "", "actions not otherwise provided for", [], ""⟩,
        ⟨.effect, "party resident in multiple counties", "deemed resident of each county", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "plaintiff", "commence action in any county", ["no defendant resides in state"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.effect, "corporation or limited partnership", "deemed resident where conducting regular business", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "unauthorized foreign entity", "deemed not resident of any county", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.effect, "unincorporated association", "deemed resident where process agent resides", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s14_110 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.power, "court or judge", "change place of trial on party motion", ["affidavit shows grounds and no delay"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [⟨.effect, "ground for change of venue", "action not commenced in proper county", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [⟨.effect, "ground for change of venue", "judge is party, interested, or closely related", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/c", some 3⟩, [⟨.effect, "ground for change of venue", "convenience of witnesses and parties promoted", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/d", some 4⟩, [⟨.effect, "ground for change of venue", "judge or county inhabitants prejudiced against party", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 5⟩, [⟨.power, "anyone on behalf of party", "make required affidavit or declaration", ["moving party nonresident of county"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s14_120 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.procedure, "party", "make motion for change of venue", [], [], "after commencement and before trial; u:ORS 14.110 (1)(a) before answer", "", "", [], ""⟩,
        ⟨.duty, "court", "change venue to proper or convenient county", ["motion allowed"], [], "", "", "", [], ""⟩,
        ⟨.right, "party", "only one change of place of trial", [], ["causes not in existence at first"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s14_130 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.duty, "clerk", "promptly notify clerk of receiving court", ["place of trial changed"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s14_160 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.effect, "change of venue", "complete upon entry of order", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "court and parties", "proceed as though commenced in receiving court", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s14_165 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], true⟩,
    ⟨⟨x9, "1/a", some 1⟩, [⟨.duty, "circuit court", "transfer case to authorized court or tribunal", ["court lacks authority", "other authorized"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [⟨.duty, "circuit court", "refer question to Court of Appeals", ["court lacks authority", "doubt exists"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/c", some 3⟩, [⟨.duty, "circuit court", "dismiss action or proceeding", ["court lacks authority", "none authorized"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 4⟩, [], true⟩,
    ⟨⟨x9, "2/a", some 5⟩, [⟨.duty, "Court of Appeals", "transfer case to authorized court or tribunal", ["court lacks authority", "other authorized"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/b", some 6⟩, [⟨.duty, "Court of Appeals", "dismiss action or proceeding", ["court lacks authority", "none authorized"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 7⟩, [⟨.duty, "receiving court or tribunal", "refer question to Court of Appeals", ["determines not authorized to decide case"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 8⟩, [⟨.duty, "Court of Appeals", "adopt rules for referral of questions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5", some 9⟩, [], true⟩,
    ⟨⟨x9, "5/a", some 10⟩, [⟨.duty, "Court of Appeals", "transfer case to authorized court or tribunal", ["referral of question", "another authorized"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5/b", some 11⟩, [⟨.power, "Court of Appeals", "decide case", ["Court of Appeals is appropriate court"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5/c", some 12⟩, [⟨.duty, "Court of Appeals", "dismiss action or proceeding", ["referral of question", "none authorized"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "6", some 13⟩, [⟨.prohibition, "receiving court", "dismiss transferred case as untimely", ["timely filed in transferring court"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "7", some 14⟩, [⟨.duty, "court", "transfer case to appropriate court or tribunal", ["filed under reasonable interpretation of law"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "receiving court", "dismiss transferred case as untimely", ["subsections (7)(a) through (7)(c) satisfied"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "7/a", some 15⟩, [], true⟩,
    ⟨⟨x9, "7/b", some 16⟩, [], true⟩,
    ⟨⟨x9, "7/c", some 17⟩, [], true⟩,
    ⟨⟨x9, "8", some 18⟩, [⟨.duty, "transferring court", "send copy of order to each party", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "plaintiff", "file transfer order and pay fees", [], [], "within 10 days after entry of order", "", "", [], ""⟩,
        ⟨.duty, "plaintiff", "comply with receiving court pleading requirements", [], [], "within time allowed by receiving court", "", "", [], ""⟩,
        ⟨.exemption, "plaintiff", "not entitled to refund of filing fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "9", some 19⟩, [⟨.exemption, "action subject to ORS 34.102", "exempt from provisions of this section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "10", some 20⟩, [], true⟩,
    ⟨⟨x9, "10/a", some 21⟩, [⟨.definition, "Public body", "meaning given in ORS 192.311", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "10/b", some 22⟩, [⟨.definition, "Tribunal", "public body authorized to review decisions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s14_175 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.right, "party", "continue to prosecute action", ["conditions in subsections (1) to (3) met"], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "issue judgment on challenged act or practice", ["conditions in subsections (1) to (3) met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1", some 0⟩, [⟨.effect, "standing of party", "condition for continued prosecution of action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.effect, "capability of repetition", "condition for continued prosecution of action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.effect, "likely to evade judicial review", "condition for continued prosecution of action", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s14_210 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [⟨.prohibition, "judge", "act when party or directly interested", [], ["added after official action taken"], "", "", "", [], ""⟩,
        ⟨.duty, "court", "dismiss judge as party without prejudice", ["added after official action taken"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [⟨.prohibition, "judge", "act when absent from hearing of matter", [], ["ORS 2.111 and 2.570"], "", "", "", [], ""⟩,
        ⟨.power, "judge", "sign order or judgment for unavailable judge", ["for good cause"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/c", some 3⟩, [⟨.prohibition, "judge", "act when related within third degree", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/d", some 4⟩, [⟨.prohibition, "judge", "act when previously attorney in proceeding", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/e", some 5⟩, [⟨.prohibition, "judge", "act on appeal of own decision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 6⟩, [⟨.exemption, "application for venue change or order", "exempt from section disqualification", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "disqualification under (1)(c) and (d)", "deemed waived unless motion made", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s14_250 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.prohibition, "judge of circuit court", "sit when party or attorney alleges bias", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "presiding judge", "transfer cause, apply to CJ, or change venue", ["bias established"], [], "", "", "", [], ""⟩,
        ⟨.power, "attorneys", "stipulate in writing to make up issues", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s14_260 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.power, "party or attorney", "move for change of judge", [], [], "", "", "circuit court", [], ""⟩,
        ⟨.exemption, "party or attorney", "no specific grounds need be alleged", [], ["subsection (7) of this section"], "", "", "", [], ""⟩,
        ⟨.duty, "court", "allow motion for change of judge", [], ["judge challenges good faith"], "", "", "", [], ""⟩,
        ⟨.procedure, "disinterested judge", "hold hearing on challenged good faith", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "challenging judge", "bear burden of proving bad faith", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.procedure, "affiant", "file affidavit with motion", [], [], "before final determination or statutory deadline", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.prohibition, "party or attorney", "move to disqualify after substantive ruling", [], ["motion to extend time"], "", "", "", [], ""⟩,
        ⟨.prohibition, "party or attorney", "move after 5 days of assignment notice", [], [], "within 5 days of notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 3⟩, [⟨.procedure, "party or attorney", "file per ORS 14.270", [], [], "", "", "judicial districts 200,000 or more", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 4⟩, [⟨.procedure, "party or attorney", "file per ORS 14.270", [], ["circuit court adopts local rules", "s:districts 100,000 to 200,000"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "6", some 5⟩, [⟨.prohibition, "party or attorney", "make more than two applications", [], [], "", "2 applications", "", [], ""⟩], true⟩,
    ⟨⟨x13, "7/a", some 7⟩, [⟨.power, "elected judge", "request hearing before disinterested judge", ["motions effectively deny docket assignment"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "disinterested judge", "be from same judicial district", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "filing party or entity", "file supplemental affidavit providing specific grounds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "7/b", some 8⟩, [], true⟩,
    ⟨⟨x13, "7/b/A", some 9⟩, [⟨.duty, "disinterested judge", "inquire whether motions deny docket assignment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "7/b/B", some 10⟩, [⟨.duty, "disinterested judge", "inquire into reasonable good faith belief", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "filing party or entity", "bear burden of proof under subparagraph", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "7/c", some 11⟩, [⟨.procedure, "court", "decide motion under subsection (1)", ["motions do not deny docket"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "7/d", some 12⟩, [⟨.duty, "court", "grant motion", ["motions deny docket", "good faith shown"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "7/e", some 13⟩, [⟨.duty, "court", "deny motion", ["motions deny docket", "no good faith"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "7/f", some 14⟩, [⟨.power, "Chief Justice", "issue rules to implement subsection", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s14_270 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.procedure, "party or attorney", "move for change of judge", [], [], "at assignment of case", "", "", [], ""⟩,
        ⟨.procedure, "party or attorney", "give oral notice of intention", [], [], "file by next judicial day", "", "", [], ""⟩,
        ⟨.prohibition, "party or attorney", "disqualify judge after ruling", [], ["motion to extend time", "presiding judge self-reassignment"], "", "", "", [], ""⟩,
        ⟨.prohibition, "party or attorney", "make more than two applications", [], [], "", "2 applications", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s14_275 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.power, "party or attorney", "move to disqualify appellate judge", [], [], "", "", "Supreme Court or Court of Appeals", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s14_030, c_s14_040, c_s14_050, c_s14_060, c_s14_080, c_s14_110, c_s14_120, c_s14_130, c_s14_160, c_s14_165, c_s14_175, c_s14_210, c_s14_250, c_s14_260, c_s14_270, c_s14_275]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s14_030, c_s14_040, c_s14_050, c_s14_060, c_s14_080, c_s14_110, c_s14_120, c_s14_130, c_s14_160, c_s14_165, c_s14_175, c_s14_210, c_s14_250, c_s14_260, c_s14_270, c_s14_275].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T14.N0
