import UsLaw.Kernel.Norm
import States.OR.Code.T55.S0

namespace States.OR.Rules.Code.T55.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T55.«s55.150»
noncomputable abbrev x1 : Sec := States.OR.Code.T55.«s55.155»
noncomputable abbrev x2 : Sec := States.OR.Code.T55.«s55.160»
noncomputable abbrev x3 : Sec := States.OR.Code.T55.«s55.165»
noncomputable abbrev x4 : Sec := States.OR.Code.T55.«s55.170»
noncomputable abbrev x5 : Sec := States.OR.Code.T55.«s55.175»
noncomputable abbrev x6 : Sec := States.OR.Code.T55.«s55.180»
noncomputable abbrev x7 : Sec := States.OR.Code.T55.«s55.185»
noncomputable abbrev x8 : Sec := States.OR.Code.T55.«s55.190»
noncomputable abbrev x9 : Sec := States.OR.Code.T55.«s55.195»
noncomputable abbrev x10 : Sec := States.OR.Code.T55.«s55.200»
noncomputable abbrev x11 : Sec := States.OR.Code.T55.«s55.250»
noncomputable abbrev x12 : Sec := States.OR.Code.T55.«s55.255»
noncomputable abbrev x13 : Sec := States.OR.Code.T55.«s55.260»
noncomputable abbrev x14 : Sec := States.OR.Code.T55.«s55.265»
noncomputable abbrev x15 : Sec := States.OR.Code.T55.«s55.270»
noncomputable abbrev x16 : Sec := States.OR.Code.T55.«s55.275»
noncomputable abbrev x17 : Sec := States.OR.Code.T55.«s55.280»
noncomputable abbrev x18 : Sec := States.OR.Code.T55.«s55.285»
noncomputable abbrev x19 : Sec := States.OR.Code.T55.«s55.300»
noncomputable abbrev x20 : Sec := States.OR.Code.T55.«s55.305»
noncomputable abbrev x21 : Sec := States.OR.Code.T55.«s55.310»
noncomputable abbrev x22 : Sec := States.OR.Code.T55.«s55.315»
noncomputable abbrev x23 : Sec := States.OR.Code.T55.«s55.320»
noncomputable abbrev x24 : Sec := States.OR.Code.T55.«s55.325»
noncomputable abbrev x25 : Sec := States.OR.Code.T55.«s55.330»
noncomputable abbrev x26 : Sec := States.OR.Code.T55.«s55.335»

noncomputable def c_s55_150 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.procedure, "party", "appeal violation proceeding to Court of Appeals", [], [], "", "", "justice court of record", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.procedure, "party", "appeal misdemeanor proceeding to Court of Appeals", [], [], "", "", "justice court of record", [], ""⟩], true⟩,
    ⟨⟨x0, "1/c", some 3⟩, [⟨.procedure, "party", "appeal civil action to Court of Appeals", [], [], "", "", "justice court of record", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 4⟩, [⟨.procedure, "party", "appeal proceeding or action to circuit court", [], [], "", "", "justice court not of record", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s55_155 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], true⟩,
    ⟨⟨x1, "1", some 0⟩, [⟨.definition, "matter", "entire case", [], [], "", "", "appeal from conviction and sentence", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.definition, "matter", "order or judgment appealed and necessary issues", [], [], "", "", "appeal from pretrial/post-trial order", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s55_160 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "appellant", "file and serve notice of appeal", [], ["subsection (2)"], "within 30 days of docket entry", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.duty, "appellant", "serve and file notice of appeal", ["motion for new trial/arrest filed"], [], "within 30 days of earlier date", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x2, "2/b", some 3⟩, [], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s55_165 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.duty, "notice of appeal", "state title of cause in justice court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.duty, "notice of appeal", "state name of each party and attorney", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/c", some 3⟩, [⟨.duty, "notice of appeal", "contain notice designating adverse parties to appeal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/d", some 4⟩, [⟨.duty, "notice of appeal", "identify appealed justice court order or judgment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/e", some 5⟩, [⟨.duty, "notice of appeal", "state appellant's address and email status", ["appellant not represented by attorney"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/f", some 6⟩, [⟨.duty, "notice of appeal", "state attorney's postal and email address", ["appellant represented by attorney"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/g", some 7⟩, [⟨.duty, "notice of appeal", "state address and email for other parties", ["known to appellant"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/h", some 8⟩, [⟨.duty, "notice of appeal", "contain signature of appellant or attorney", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/i", some 9⟩, [⟨.duty, "notice of appeal", "state claim trial court violated sentencing laws", ["appealing conviction on guilty/no contest plea"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 10⟩, [⟨.duty, "State Court Administrator", "create model notice of appeal form", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s55_170 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.duty, "appellant", "file notice of appeal with proof/acknowledgment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.duty, "appellant", "serve copy of notice on adverse party", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 3⟩, [], true⟩,
    ⟨⟨x4, "2/a", some 4⟩, [⟨.duty, "defendant appellant", "serve county attorney", ["case brought in county name"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b", some 5⟩, [⟨.duty, "defendant appellant", "serve district attorney", ["case brought in state name"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s55_175 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1/a", some 1⟩, [⟨.duty, "parties", "pay circuit court fees on appeal", [], [], "", "", "civil action or violation appeal", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [⟨.duty, "appellant", "tender filing fee or file waiver application", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "appellant", "use application described in ORS 21.685", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/c", some 3⟩, [⟨.duty, "justice court", "transmit fee or waiver application to circuit", [], [], "when submitting case record", "", "", [], ""⟩,
        ⟨.duty, "circuit court", "rule upon fee waiver or deferral application", [], [], "", "", "", [], ""⟩,
        ⟨.power, "circuit court", "waive or defer payment of filing fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 4⟩, [⟨.effect, "public entity or official party", "filing fee payment subject to ORS 20.140", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4]⟩

noncomputable def c_s55_180 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.effect, "circuit court", "has jurisdiction to exercise judicial authority", [], [], "upon filing notice of appeal", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.effect, "filing and service", "timely filing and service are jurisdictional", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "justice or circuit court", "waive or extend appeal time limits", [], ["otherwise provided in this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.effect, "appeal", "deemed perfected", ["filing, service, and record transfer"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [], true⟩,
    ⟨⟨x6, "4/a", some 4⟩, [⟨.effect, "appeal defect", "original filed with circuit court nonjurisdictional", ["copy timely served on justice court"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/b", some 5⟩, [⟨.effect, "service defect", "untimely service on adverse party nonjurisdictional", ["service failed from relying on 51.107 address"], [], "", "", "", [], ""⟩,
        ⟨.power, "circuit court", "extend time for proper service", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/c", some 6⟩, [⟨.effect, "prosecution service defect", "untimely service on prosecutor nonjurisdictional", [], [], "", "", "violation or misdemeanor case", [], ""⟩,
        ⟨.power, "circuit court", "extend time for prosecutor service", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s55_185 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "justice court", "submit case record to circuit court", [], [], "within 30 days after notice filed", "", "", [], ""⟩,
        ⟨.duty, "justice court", "submit case record to circuit court", ["defendant in custody"], [], "within 10 days after notice filed", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.power, "circuit court", "extend time for submitting case record", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.permission, "justice court", "submit record electronically", ["justice and circuit courts agree"], [], "", "", "", [], ""⟩,
        ⟨.duty, "justice court", "submit paper copy of record", ["circuit court disagrees to electronic form"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s55_190 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1/a", some 1⟩, [⟨.power, "circuit court", "dismiss improperly taken or perfected appeal", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "circuit court", "dismiss appeal for justice court record delay", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.prohibition, "circuit court", "assess merits of 55.165(1)(i) claim", [], [], "", "", "", [], ""⟩,
        ⟨.right, "appellant", "appeal improper dismissal based on claim assessment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 3⟩, [⟨.effect, "perfected appeal matter", "deemed pending for trial or hearing", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "circuit court", "hear and decide anew disregarding formal imperfections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 4⟩, [⟨.power, "circuit court", "allow party to amend pleadings", [], ["substantially changes issue or adds claim"], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4]⟩

noncomputable def c_s55_195 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "circuit court", "render judgment conclusively disposing of appeal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [], true⟩,
    ⟨⟨x9, "2/a", some 2⟩, [⟨.duty, "circuit court", "render judgment as if originally commenced", ["reversing or modifying any terms"], ["otherwise provided in 55.160-55.335"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/b", some 3⟩, [⟨.duty, "circuit court", "render judgment affirming and remanding", ["no terms reversed or modified"], ["otherwise provided in 55.160-55.335"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 4⟩, [⟨.power, "circuit court", "render proper judgment or remand for proceedings", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 5⟩, [], true⟩,
    ⟨⟨x9, "4/a", some 6⟩, [⟨.duty, "trial court administrator", "provide judgment copy to justice court", ["no party appeals judgment"], [], "within 40 days after judgment entry", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4/b", some 7⟩, [⟨.duty, "trial court administrator", "provide judgment copy to justice court", ["party appeals circuit court judgment"], [], "within 10 days after appellate judgment", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s55_200 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.effect, "appeal right", "does not prevent seeking writ of review", [], [], "", "", "under ORS 34.010 to 34.100", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s55_250 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [⟨.right, "defendant", "appeal conviction judgment and sentence", [], [], "", "", "violation or misdemeanor proceeding", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [⟨.right, "defendant", "appeal judgment or supplemental judgment for restitution", [], [], "", "", "violation or misdemeanor proceeding", [], ""⟩], true⟩,
    ⟨⟨x11, "1/c", some 3⟩, [⟨.right, "defendant", "appeal sentence on probation or suspension revocation", [], [], "", "", "violation or misdemeanor proceeding", [], ""⟩], true⟩,
    ⟨⟨x11, "1/d", some 4⟩, [⟨.right, "defendant", "appeal amended or corrected judgment or order", [], [], "", "", "violation or misdemeanor proceeding", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 5⟩, [⟨.right, "defendant", "appeal denial of relief from default", [], [], "", "", "violation proceeding", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 6⟩, [⟨.right, "defendant", "cross-appeal pretrial evidence suppression order", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "failure to cross-appeal", "does not waive right to appeal ruling", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s55_255 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [⟨.right, "prosecution", "appeal pretrial dismissal or set-aside order", [], [], "", "", "violation or misdemeanor proceeding", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [⟨.right, "prosecution", "appeal order allowing demurrer", [], [], "", "", "violation or misdemeanor proceeding", [], ""⟩], true⟩,
    ⟨⟨x12, "1/c", some 3⟩, [⟨.right, "prosecution", "appeal pretrial evidence suppression order", [], [], "", "", "violation or misdemeanor proceeding", [], ""⟩], true⟩,
    ⟨⟨x12, "1/d", some 4⟩, [⟨.right, "prosecution", "appeal pretrial return of seized things", [], [], "", "", "violation or misdemeanor proceeding", [], ""⟩], true⟩,
    ⟨⟨x12, "1/e", some 5⟩, [⟨.right, "prosecution", "appeal order arresting judgment", [], [], "", "", "violation or misdemeanor proceeding", [], ""⟩], true⟩,
    ⟨⟨x12, "1/f", some 6⟩, [⟨.right, "prosecution", "appeal post-finding dismissal or set-aside order", [], [], "", "", "violation or misdemeanor proceeding", [], ""⟩], true⟩,
    ⟨⟨x12, "1/g", some 7⟩, [⟨.right, "prosecution", "appeal order granting new trial", [], [], "", "", "violation or misdemeanor proceeding", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 8⟩, [⟨.right, "prosecution", "appeal order granting relief from default", [], [], "", "", "violation proceeding", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 9⟩, [⟨.prohibition, "state or county", "appeal violation dismissal for officer nonappearance", [], ["officer received timely notice of trial"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s55_260 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "circuit court", "try matter pursuant to circuit court statutes", [], [], "", "", "appeal of violation or misdemeanor", [], ""⟩,
        ⟨.power, "county or political subdivision", "provide prosecuting attorney", [], [], "", "", "ordinance or charter violation cases", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.power, "circuit court", "impose sentence within applicable statutory limits", ["defendant convicted on appeal"], [], "", "", "", [], ""⟩,
        ⟨.duty, "circuit court", "comply with ORS 153.018 to 153.021", ["defendant guilty of violation"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s55_265 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.power, "circuit court", "review appealed order and receive necessary evidence", [], ["judgment of conviction and sentence"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s55_270 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "circuit court", "treat guilty or no contest plea as accepted", [], [], "", "", "appeal of conviction on plea", [], ""⟩,
        ⟨.duty, "circuit court", "sentence defendant anew without determining error", ["claim of legal error included"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.duty, "both parties", "be bound by justice court sentencing agreement", [], [], "", "", "circuit court sentencing proceeding", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.duty, "circuit court", "sentence defendant anew", [], [], "", "", "appeal under ORS 55.250(1)(b)", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 3⟩, [], true⟩,
    ⟨⟨x15, "4/a", some 4⟩, [⟨.procedure, "circuit court", "proceed as in appeal from original order", [], [], "", "", "appeal under ORS 55.250(1)(d)", [], ""⟩], true⟩,
    ⟨⟨x15, "4/b", some 5⟩, [⟨.power, "circuit court", "review only amended part and affected parts", ["appeal filed after original deadline"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5/a", some 7⟩, [⟨.duty, "circuit court", "determine relief from default as if original", [], [], "", "", "appeal under 55.250(2) or 55.255(2)", [], ""⟩], true⟩,
    ⟨⟨x15, "5/b", some 8⟩, [⟨.power, "circuit court", "hear evidence or admit exhibits", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8]⟩

noncomputable def c_s55_275 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "circuit court", "render judgment under ORS 55.195(2)(a)", [], [], "", "", "defendant misdemeanor appeal under 55.250(1)", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.duty, "circuit court", "render judgment under 55.195(2)(b) or (3)", ["no term reversed or modified", "violation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [⟨.duty, "circuit court", "render judgment disposing of tried portion", [], [], "", "", "appeal under 55.250(1)(b) or (c)", [], ""⟩], true⟩,
    ⟨⟨x16, "4/a", some 4⟩, [], true⟩,
    ⟨⟨x16, "4/a/A", some 5⟩, [⟨.duty, "circuit court", "vacate judgment and remand to justice court", ["court determines relief granted"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/a/B", some 6⟩, [⟨.power, "circuit court", "retain case in circuit court", ["relief granted", "justice court rule adopted"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/b", some 7⟩, [⟨.power, "justice court", "adopt rule allowing case retention in circuit", ["circuit court presiding judge agrees"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 8⟩, [⟨.duty, "circuit court", "take jurisdiction and render judgment", ["either party requests", "prosecution appeal"], [], "", "", "", [], ""⟩,
        ⟨.duty, "circuit court", "render judgment on tried portion and remand", ["neither party requests full trial"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "6", some 9⟩, [⟨.duty, "circuit court", "render judgment reflecting decision and remanding", [], [], "", "", "appeal under ORS 55.255(1)(e)-(g)", [], ""⟩], true⟩,
    ⟨⟨x16, "7", some 10⟩, [⟨.duty, "circuit court", "vacate relief order and remand case", ["court denies relief", "prosecution appeal"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s55_280 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.effect, "misdemeanor appeal notice", "does not stay enforcement of judgment", [], ["conditions under paragraph (a) or (b)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/a", some 1⟩, [⟨.right, "defendant", "stay judgment by executing release agreement", [], [], "", "", "defendant sentenced to confinement", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b", some 2⟩, [⟨.right, "defendant", "stay judgment by giving undertaking security", [], [], "", "", "conviction of traffic crime", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 3⟩, [⟨.effect, "violation appeal notice", "does not automatically stay judgment enforcement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 4⟩, [⟨.effect, "section", "does not affect court stay authority", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s55_285 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [⟨.right, "party", "appeal circuit court order or judgment", [], [], "", "", "matter involving violation", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [⟨.right, "party", "appeal circuit court order or judgment", [], [], "", "", "matter involving misdemeanor", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 3⟩, [⟨.prohibition, "state", "appeal violation dismissal for officer nonappearance", [], ["officer received timely notice of trial"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s55_300 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.right, "party", "appeal judgment in civil action", [], ["judgment by confession or default"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/a", some 1⟩, [⟨.effect, "civil appeal right", "applies when sum or value is $100+", [], [], "", "$100 or more", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b", some 2⟩, [⟨.effect, "civil appeal right", "applies to real property recovery action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/a", some 4⟩, [⟨.right, "defendant", "appeal order denying relief from default", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/b", some 5⟩, [⟨.right, "plaintiff", "appeal order granting relief from default", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 5]⟩

noncomputable def c_s55_305 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1/a", some 1⟩, [⟨.definition, "undertaking", "written promise by appellant supported by security", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/b", some 2⟩, [⟨.duty, "surety", "have qualifications established by ORCP 82", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 3⟩, [⟨.duty, "appellant", "file undertaking for costs and disbursements", [], [], "within five days after appeal notice", "", "", [], ""⟩,
        ⟨.power, "court", "extend time to file undertaking", [], [], "", "", "justice or circuit court", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 4⟩, [⟨.duty, "appellant", "promise to pay affirmed money judgment", [], [], "", "", "undertaking to stay money judgment", [], ""⟩], true⟩,
    ⟨⟨x20, "4/a", some 6⟩, [⟨.right, "respondent", "object to sufficiency of undertaking", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4/b", some 7⟩, [⟨.duty, "respondent", "file objection pursuant to ORCP 82", [], [], "within 14 days after service", "", "", [], ""⟩,
        ⟨.power, "justice court", "extend time to file objection", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "justice court", "decide sufficiency of undertaking under ORCP 82", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5/a", some 9⟩, [⟨.duty, "tenant", "promise monthly fair market rent deposit", [], [], "", "", "staying possession judgment without bond", [], ""⟩,
        ⟨.power, "justice court", "determine fair market rental value", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5/b", some 10⟩, [⟨.duty, "tenant", "deposit fair market value monthly with court", [], [], "by specified date", "", "", [], ""⟩,
        ⟨.right, "landlord", "enforce judgment despite appeal", ["tenant fails to timely deposit"], [], "", "", "", [], ""⟩,
        ⟨.power, "justice court", "issue notice or writ of restitution", ["motion by landlord"], [], "", "", "", [], ""⟩,
        ⟨.effect, "stayed period", "excluded from ORS 105.159(3) 60-day period", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5/c", some 11⟩, [⟨.duty, "justice court", "disburse tenant deposit per circuit judgment", [], [], "on receipt of circuit judgment", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "6", some 12⟩, [⟨.duty, "circuit court", "enter judgment against appellant sureties", ["judgment given against appellant"], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 6, some 7, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s55_310 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.effect, "judgment in favor of appellant", "proceedings stayed by notice and costs undertaking", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s55_315 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.duty, "justice court", "recall execution by written notice", ["motion of party", "judgment stayed"], [], "", "", "", [], ""⟩,
        ⟨.duty, "officer", "return execution and release unsold property", ["upon recall"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s55_320 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.power, "respondent", "enforce contract money judgment despite stay", ["respondent files restitution undertaking"], [], "", "", "", [], ""⟩,
        ⟨.duty, "respondent", "file undertaking after at least two days' notice", [], [], "within five days after notice of appeal", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s55_325 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.duty, "justice court", "forward appeal notice and record to circuit", [], [], "within 10 days of notice filing", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [], true⟩,
    ⟨⟨x24, "2/a", some 2⟩, [⟨.duty, "circuit court", "set trial without first appearance", [], [], "15 to 30 days after receipt", "", "claim based on nonpayment", [], ""⟩], true⟩,
    ⟨⟨x24, "2/b", some 3⟩, [⟨.duty, "circuit court", "set trial without first appearance", [], [], "within 15 days after receipt", "", "other real property claims", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s55_330 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.duty, "circuit court", "render judgment including costs against appellant", ["appeal dismissed"], [], "", "", "", [], ""⟩,
        ⟨.duty, "circuit court", "give judgment against appellant's sureties", ["judgment given against appellant"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s55_335 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.right, "party", "appeal circuit court order or judgment", [], [], "", "", "under ORS chapter 19", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s55_150, c_s55_155, c_s55_160, c_s55_165, c_s55_170, c_s55_175, c_s55_180, c_s55_185, c_s55_190, c_s55_195, c_s55_200, c_s55_250, c_s55_255, c_s55_260, c_s55_265, c_s55_270, c_s55_275, c_s55_280, c_s55_285, c_s55_300, c_s55_305, c_s55_310, c_s55_315, c_s55_320, c_s55_325, c_s55_330, c_s55_335]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s55_150, c_s55_155, c_s55_160, c_s55_165, c_s55_170, c_s55_175, c_s55_180, c_s55_185, c_s55_190, c_s55_195, c_s55_200, c_s55_250, c_s55_255, c_s55_260, c_s55_265, c_s55_270, c_s55_275, c_s55_280, c_s55_285, c_s55_300, c_s55_305, c_s55_310, c_s55_315, c_s55_320, c_s55_325, c_s55_330, c_s55_335].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T55.N0
