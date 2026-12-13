import UsLaw.Kernel.Norm
import States.OR.Code.T419C.S0

namespace States.OR.Rules.Code.T419C.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T419C.«s419C.495»
noncomputable abbrev x1 : Sec := States.OR.Code.T419C.«s419C.498»
noncomputable abbrev x2 : Sec := States.OR.Code.T419C.«s419C.501»
noncomputable abbrev x3 : Sec := States.OR.Code.T419C.«s419C.504»
noncomputable abbrev x4 : Sec := States.OR.Code.T419C.«s419C.507»
noncomputable abbrev x5 : Sec := States.OR.Code.T419C.«s419C.510»
noncomputable abbrev x6 : Sec := States.OR.Code.T419C.«s419C.520»
noncomputable abbrev x7 : Sec := States.OR.Code.T419C.«s419C.522»
noncomputable abbrev x8 : Sec := States.OR.Code.T419C.«s419C.524»
noncomputable abbrev x9 : Sec := States.OR.Code.T419C.«s419C.527»
noncomputable abbrev x10 : Sec := States.OR.Code.T419C.«s419C.529»
noncomputable abbrev x11 : Sec := States.OR.Code.T419C.«s419C.530»
noncomputable abbrev x12 : Sec := States.OR.Code.T419C.«s419C.531»
noncomputable abbrev x13 : Sec := States.OR.Code.T419C.«s419C.532»
noncomputable abbrev x14 : Sec := States.OR.Code.T419C.«s419C.533»
noncomputable abbrev x15 : Sec := States.OR.Code.T419C.«s419C.535»
noncomputable abbrev x16 : Sec := States.OR.Code.T419C.«s419C.538»
noncomputable abbrev x17 : Sec := States.OR.Code.T419C.«s419C.540»
noncomputable abbrev x18 : Sec := States.OR.Code.T419C.«s419C.542»
noncomputable abbrev x19 : Sec := States.OR.Code.T419C.«s419C.550»
noncomputable abbrev x20 : Sec := States.OR.Code.T419C.«s419C.555»
noncomputable abbrev x21 : Sec := States.OR.Code.T419C.«s419C.558»
noncomputable abbrev x22 : Sec := States.OR.Code.T419C.«s419C.561»
noncomputable abbrev x23 : Sec := States.OR.Code.T419C.«s419C.570»
noncomputable abbrev x24 : Sec := States.OR.Code.T419C.«s419C.573»
noncomputable abbrev x25 : Sec := States.OR.Code.T419C.«s419C.575»
noncomputable abbrev x26 : Sec := States.OR.Code.T419C.«s419C.610»
noncomputable abbrev x27 : Sec := States.OR.Code.T419C.«s419C.613»
noncomputable abbrev x28 : Sec := States.OR.Code.T419C.«s419C.615»
noncomputable abbrev x29 : Sec := States.OR.Code.T419C.«s419C.616»
noncomputable abbrev x30 : Sec := States.OR.Code.T419C.«s419C.617»
noncomputable abbrev x31 : Sec := States.OR.Code.T419C.«s419C.620»
noncomputable abbrev x32 : Sec := States.OR.Code.T419C.«s419C.623»
noncomputable abbrev x33 : Sec := States.OR.Code.T419C.«s419C.626»
noncomputable abbrev x34 : Sec := States.OR.Code.T419C.«s419C.629»
noncomputable abbrev x35 : Sec := States.OR.Code.T419C.«s419C.653»
noncomputable abbrev x36 : Sec := States.OR.Code.T419C.«s419C.680»

noncomputable def c_s419C_495 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.power, "Oregon Youth Authority", "place youth in correction facility", ["juvenile court so recommends"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.permission, "Oregon Youth Authority", "retain youth for commitment duration", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Oregon Youth Authority", "retain youth in facility after age 25", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.prohibition, "youth authority", "transfer or return youth after discharge", [], ["upon court order under this chapter"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.power, "youth authority", "return paroled youth or transfer between facilities", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s419C_498 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.power, "court", "place youth out of state", ["interstate compact, agreement or arrangement permits"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s419C_501 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "court", "fix duration of disposition", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "placement with DHS, youth authority or PSRB", "shall be for an indefinite period", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.prohibition, "court", "institutionalization exceed misdemeanor statutory crime period", [], [], "", "", "unclassified misdemeanor", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.prohibition, "court", "institutionalization exceed thirty days", [], [], "", "30 days", "Class C misdemeanor", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c", some 3⟩, [⟨.prohibition, "court", "institutionalization exceed six months", [], [], "", "6 months", "Class B misdemeanor", [], ""⟩], true⟩,
    ⟨⟨x2, "1/d", some 4⟩, [⟨.prohibition, "court", "institutionalization exceed 364 days", [], [], "", "364 days", "Class A misdemeanor", [], ""⟩], true⟩,
    ⟨⟨x2, "1/e", some 5⟩, [⟨.prohibition, "court", "commitment exceed five years", [], [], "", "5 years", "Class C felony", [], ""⟩], true⟩,
    ⟨⟨x2, "1/f", some 6⟩, [⟨.prohibition, "court", "commitment exceed ten years", [], [], "", "10 years", "Class B felony", [], ""⟩], true⟩,
    ⟨⟨x2, "1/g", some 7⟩, [⟨.prohibition, "court", "commitment exceed twenty years", [], [], "", "20 years", "Class A felony", [], ""⟩], true⟩,
    ⟨⟨x2, "1/h", some 8⟩, [⟨.effect, "commitment duration", "may be life", [], [], "", "", "murder or aggravated murder", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 9⟩, [⟨.prohibition, "court", "disposition extend beyond youth age 25", [], ["subsection (1)(h)"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s419C_504 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.power, "court", "place youth on probation up to five years", [], [], "", "5 years", "", [], ""⟩,
        ⟨.prohibition, "court", "extend probation beyond youth age 23", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s419C_507 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.power, "court", "direct medical/psychiatric exam, treatment, or care", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Human Services", "determine placement or services in consultation", ["mental health examination through OHA"], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "determine placement if agency objects", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "appoint DHS as guardian during examination/treatment", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s419C_510 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.duty, "Chief Justice of Supreme Court", "create advisory committee of three judges", [], [], "", "3 judges", "", [], ""⟩,
        ⟨.duty, "advisory committee", "study juvenile dispositions and recommend criteria", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "advisory committee", "consider protection of community in recommendations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "advisory committee", "consider offender accountability in recommendations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.duty, "advisory committee", "consider offender competency in recommendations", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s419C_520 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], true⟩,
    ⟨⟨x6, "1", some 0⟩, [⟨.definition, "conditional release", "includes monitoring mental and physical health treatment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [], true⟩,
    ⟨⟨x6, "2/a", some 2⟩, [⟨.definition, "qualifying mental disorder", "excludes abnormality manifested only by antisocial conduct", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b", some 3⟩, [⟨.definition, "qualifying mental disorder", "excludes abnormality constituting solely a personality disorder", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/c", some 4⟩, [⟨.definition, "qualifying mental disorder", "excludes abnormality constituting solely a conduct disorder", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 5⟩, [], true⟩,
    ⟨⟨x6, "3/a", some 6⟩, [⟨.definition, "serious mental condition", "condition requiring supervision/treatment; major depression", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/b", some 7⟩, [⟨.definition, "serious mental condition", "condition requiring supervision/treatment; bipolar disorder", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/c", some 8⟩, [⟨.definition, "serious mental condition", "condition requiring supervision/treatment; psychotic disorder", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s419C_522 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.effect, "qualifying mental disorder under ORS 419C.411", "affirmative defense", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s419C_524 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.prohibition, "youth", "introduce evidence on qualifying mental disorder", [], ["notice given", "evaluation report filed"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x8, "2", some 3⟩, [⟨.procedure, "youth", "file written notice of intent", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "youth", "file notice within 60 days of petition", ["youth not in detention", "u:good cause", "t:60 days"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "youth", "introduce defense evidence if notice untimely", [], ["court finds just cause"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 4⟩, [⟨.effect, "lack of counsel until after filing period", "constitutes just cause for untimely notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 5⟩, [⟨.effect, "filing notice of intent by detained youth", "express consent to continued detention", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 6⟩, [⟨.duty, "youth", "file evaluation report before trial", [], [], "before trial", "", "", [], ""⟩,
        ⟨.duty, "certified evaluator", "address insanity and dispositional determinations in report", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "youth", "introduce defense evidence if report missing", [], ["court finds just cause"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "6", some 9⟩, [⟨.definition, "certified evaluator", "psychiatrist or psychologist certified under ORS 161.392", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 9]⟩

noncomputable def c_s419C_527 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.power, "state", "have child psychiatrist or psychologist examine youth", ["notice filed or evidence introduced"], [], "", "", "", [], ""⟩,
        ⟨.duty, "state", "obtain examination within 60 days", [], ["court finds good cause", "t:60 days"], "", "", "", [], ""⟩,
        ⟨.duty, "state", "file notice of intention to examine", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "order youth to participate in examination", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "direct state select different examiner", ["youth objects for good cause shown"], [], "", "", "", [], ""⟩,
        ⟨.duty, "examiner", "provide copy of report to state", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "examination report", "report relating to history and prognosis", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s419C_529 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "court", "place young person under board jurisdiction", ["jurisdictional order entered", "qualifying mental condition found"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [], true⟩,
    ⟨⟨x10, "2/a", some 2⟩, [⟨.duty, "court", "commit young person to designated secure facility", ["young person not proper for release"], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "place young person under board jurisdiction", ["young person not proper for release"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/b", some 3⟩, [⟨.power, "court", "order young person conditionally released", ["adequately controlled", "necessary services available"], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "designate provider or agency to supervise", ["ordering conditional release"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "court", "notify provider or agency; give hearing opportunity", [], [], "prior to supervisor designation", "", "", [], ""⟩,
        ⟨.duty, "designated provider or agency", "assume supervision subject to board direction", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "designated provider or agency", "report monthly in writing to board", [], [], "no less than once per month", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/c", some 4⟩, [⟨.purpose, "court", "society protection is primary concern", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 5⟩, [⟨.power, "court", "order examinations or evaluations deemed necessary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 6⟩, [⟨.duty, "court", "notify board in writing of conditional release", [], [], "upon placing young person on release", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5", some 7⟩, [], true⟩,
    ⟨⟨x10, "5/a", some 8⟩, [⟨.duty, "court", "determine parent or guardian ability and willingness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5/a/A", some 9⟩, [⟨.duty, "court", "order parent or guardian sign consent form", ["parent able and willing"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5/a/B", some 10⟩, [⟨.duty, "court", "place young person in DHS legal custody", ["parent unable or unwilling"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5/b", some 11⟩, [⟨.duty, "court", "make specific findings regarding victim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5/c", some 12⟩, [⟨.duty, "court", "list persons wishing hearing notice in order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5/d", some 13⟩, [⟨.duty, "court", "determine on record act committed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5/e", some 14⟩, [⟨.duty, "court", "state on record relied qualifying mental disorder", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "6", some 15⟩, [⟨.duty, "department and authority", "consider care needs, resources, public safety", ["designating hospital or facility"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s419C_530 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.power, "Psychiatric Security Review Board", "exercise continuing jurisdiction over committed young person", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Psychiatric Security Review Board", "direct specific facility type, care, supervision", ["inappropriate placement creates substantial danger"], [], "", "", "", [], ""⟩,
        ⟨.duty, "department or authority", "handle actual placement of young person", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s419C_531 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "Psychiatric Security Review Board", "make reasonable effort to notify victim", ["court or board determines victim desires"], [], "", "", "", [], ""⟩,
        ⟨.exemption, "Psychiatric Security Review Board", "board dissemination of privileged information unauthorized", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.duty, "board", "afford victim opportunity to be heard", ["hearing involves act with a victim"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/a", some 3⟩, [⟨.right, "victim", "request board reconsider order", ["board failed notice or hearing duties"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/b", some 6⟩, [⟨.duty, "board", "grant victim's request for reconsideration", ["failed notice or hearing duties"], ["paragraph (c)"], "", "", "", [], ""⟩,
        ⟨.duty, "board", "consider victim statement on reconsideration", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "board", "consider unavailable previous hearing info on reconsideration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/c", some 7⟩, [], true⟩,
    ⟨⟨x12, "3/c/A", some 8⟩, [⟨.prohibition, "board", "grant reconsideration request after young person discharged", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/c/B", some 9⟩, [⟨.prohibition, "board", "grant reconsideration request after subsequent hearing held", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/c/C", some 10⟩, [⟨.prohibition, "board", "grant reconsideration request over 30 days late", [], [], "within 30 days after knowledge", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s419C_532 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "Psychiatric Security Review Board", "conduct hearings on discharge, release, commitment", [], [], "", "", "under ORS 419C.538, 419C.540, 419C.542", [], ""⟩,
        ⟨.duty, "Psychiatric Security Review Board", "make findings on issues before board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [], true⟩,
    ⟨⟨x13, "2/a", some 2⟩, [⟨.duty, "board", "determine whether young person has serious condition", [], [], "", "", "in every hearing", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b", some 3⟩, [⟨.duty, "board", "determine whether disorder presents substantial danger", [], [], "", "", "in every hearing", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 4⟩, [], true⟩,
    ⟨⟨x13, "3/a", some 5⟩, [⟨.duty, "board", "order discharge from commitment or conditional release", ["no longer has qualifying mental disorder"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/b", some 6⟩, [⟨.duty, "board", "order discharge from commitment or conditional release", ["no longer presents substantial danger"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 7⟩, [⟨.duty, "board", "order young person conditionally released", ["qualifying disorder, controllable, services available"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4/a", some 8⟩, [], true⟩,
    ⟨⟨x13, "4/a/A", some 9⟩, [], false⟩,
    ⟨⟨x13, "4/a/B", some 10⟩, [], false⟩,
    ⟨⟨x13, "4/b", some 11⟩, [], true⟩,
    ⟨⟨x13, "4/c", some 12⟩, [], true⟩,
    ⟨⟨x13, "5", some 13⟩, [⟨.duty, "board", "order young person committed to designated facility", ["qualifying disorder, not adequately controllable"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5/a/A", some 15⟩, [], true⟩,
    ⟨⟨x13, "5/a/B", some 16⟩, [], true⟩,
    ⟨⟨x13, "5/b", some 17⟩, [], true⟩,
    ⟨⟨x13, "6", some 18⟩, [⟨.purpose, "board", "society protection is primary concern", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "7", some 19⟩, [⟨.effect, "remission qualifying mental disorder", "considered qualifying mental disorder", ["may occasionally become active"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "8/a", some 21⟩, [⟨.power, "board", "appoint child psychiatrist or psychologist to report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "8/a/A/i", some 23⟩, [], true⟩,
    ⟨⟨x13, "8/a/A/ii", some 24⟩, [], true⟩,
    ⟨⟨x13, "8/a/B", some 25⟩, [⟨.duty, "examining psychiatrist or psychologist", "include opinion on conditions in report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "8/b", some 26⟩, [⟨.duty, "board", "appoint child psychiatrist or psychologist to review", ["board lacks required qualified member"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "9", some 29⟩, [⟨.power, "board", "determine discharge or release based on report", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board", "summon psychiatrist or psychologist for testimony", ["board member desires further information"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "10", some 30⟩, [⟨.duty, "board", "consider all available material relevant reliable evidence", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "board", "admit evidence commonly relied upon by persons", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "board", "take testimony upon oath or affirmation", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "presiding officer", "administer oaths and affirmations to witnesses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "11", some 31⟩, [⟨.effect, "standard of proof on all issues", "preponderance of the evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "12/a", some 33⟩, [⟨.duty, "board", "furnish written notice of hearing to parties", [], [], "reasonable time prior to hearing", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "12/a/A", some 34⟩, [], true⟩,
    ⟨⟨x13, "12/a/B", some 35⟩, [], true⟩,
    ⟨⟨x13, "12/a/C", some 36⟩, [], true⟩,
    ⟨⟨x13, "12/a/D", some 37⟩, [], true⟩,
    ⟨⟨x13, "12/a/E", some 38⟩, [], true⟩,
    ⟨⟨x13, "12/a/F", some 39⟩, [], true⟩,
    ⟨⟨x13, "12/b", some 40⟩, [⟨.duty, "board", "include time, nature, authority, rights in notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "12/b/A", some 41⟩, [], true⟩,
    ⟨⟨x13, "12/b/B", some 42⟩, [], true⟩,
    ⟨⟨x13, "12/b/C", some 43⟩, [], true⟩,
    ⟨⟨x13, "12/b/D", some 44⟩, [], true⟩,
    ⟨⟨x13, "13", some 45⟩, [], true⟩,
    ⟨⟨x13, "13/a", some 46⟩, [⟨.right, "young person", "appear at all proceedings except deliberations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "13/b", some 47⟩, [⟨.right, "young person", "cross-examine all witnesses appearing at hearing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "13/c", some 48⟩, [⟨.right, "young person", "subpoena witnesses and documents under ORS 161.395", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "13/d", some 49⟩, [⟨.right, "young person", "represented by suitable counsel; consultation; appointed counsel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "13/e", some 50⟩, [⟨.right, "young person", "examine considered information, documents, and reports", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "14", some 51⟩, [⟨.duty, "board", "keep record of all hearings", [], ["deliberations of the board"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "15", some 52⟩, [⟨.power, "board", "continue hearing for reasonable period", [], [], "", "not to exceed 60 days", "", [], ""⟩], true⟩,
    ⟨⟨x13, "16", some 53⟩, [⟨.duty, "board", "provide written notice of decision to parties", [], [], "within 30 days after hearing", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "17", some 54⟩, [⟨.duty, "board", "maintain current medical, social, delinquency history", [], [], "", "", "", [], ""⟩,
        ⟨.power, "board", "determine confidentiality of maintained records", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 15, some 16, some 17, some 18, some 19, some 21, some 23, some 24, some 25, some 26, some 29, some 30, some 31, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54]⟩

noncomputable def c_s419C_533 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.power, "Psychiatric Security Review Board", "adopt procedural and interpretive rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.duty, "Psychiatric Security Review Board", "adopt rules defining dangerous behavior", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.duty, "Psychiatric Security Review Board", "consult with DHS and OHA on rules", [], [], "before issuing for comment or adoption", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s419C_535 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "Psychiatric Security Review Board", "appoint suitable counsel for young person", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "counsel appointed", "satisfy minimum Public Defense Commission standards", [], [], "", "", "", [], ""⟩,
        ⟨.power, "executive director of commission", "determine and allow fair compensation and expenses", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "compensation payable to counsel", "not less than ORS 151.216 level", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "executive director of commission", "pay allowed compensation and expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.prohibition, "board", "order payment of appointed counsel costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.power, "Attorney General", "represent state at contested hearings", [], ["district attorney elects representation"], "", "", "", [], ""⟩,
        ⟨.duty, "district attorney of county", "cooperate with Attorney General in securing material", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "district attorney of county", "give timely written notice of election", ["district attorney elects representation"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s419C_538 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.power, "Psychiatric Security Review Board", "designate treatment provider or agency supervision", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Psychiatric Security Review Board", "notify provider and offer hearing", [], [], "prior to designation", "", "", [], ""⟩,
        ⟨.duty, "designated provider or agency", "assume supervision of young person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.power, "Psychiatric Security Review Board", "modify conditions or terminate release", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/a", some 3⟩, [⟨.power, "Psychiatric Security Review Board", "require reporting for evaluation", [], [], "", "", "conditional release", [], ""⟩,
        ⟨.power, "Psychiatric Security Review Board", "order cooperation and acceptance of treatment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/b", some 4⟩, [⟨.duty, "referred facility", "perform evaluation and report findings", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "referred facility", "include treatment recommendations in report", ["treatment is appropriate"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/c", some 5⟩, [⟨.duty, "referred facility", "furnish regular progress reports", ["treatment provided by facility"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/d", some 6⟩, [⟨.duty, "referred facility", "comply with conditions in board order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 7⟩, [⟨.power, "board or panel chairperson", "order return to hospital or facility", ["release violation or mental health changed"], [], "", "", "", [], ""⟩,
        ⟨.effect, "written order of board", "warrant for peace officer custody", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "peace officer", "execute return order", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Psychiatric Security Review Board", "conduct hearing", [], [], "within 20 days of return", "", "", [], ""⟩,
        ⟨.effect, "state", "burden of proving lack of fitness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 8⟩, [⟨.power, "designated officials or supervisors", "take or request custody", ["reasonable cause of substantial danger"], [], "", "", "", [], ""⟩,
        ⟨.duty, "designated officials or supervisors", "transport young person to facility immediately", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Psychiatric Security Review Board", "conduct hearing", [], [], "within 20 days of return", "", "", [], ""⟩,
        ⟨.effect, "state", "burden of proving lack of fitness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "6/a", some 10⟩, [⟨.right, "young person", "apply for discharge or modification", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Psychiatric Security Review Board", "conduct hearing", [], [], "within 60 days of application", "", "", [], ""⟩,
        ⟨.effect, "young person", "burden of proving fitness", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "young person", "apply more often than six months", [], [], "", "once every 6 months", "", [], ""⟩], true⟩,
    ⟨⟨x16, "6/b", some 11⟩, [⟨.duty, "Psychiatric Security Review Board", "conduct hearing on release conditions", ["application by provider or agency"], [], "", "", "", [], ""⟩,
        ⟨.duty, "applying provider or agency", "accompany application with factual report", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "state", "burden of proving lack of fitness", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 6, some 7, some 8, some 10, some 11]⟩

noncomputable def c_s419C_540 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], true⟩,
    ⟨⟨x17, "1/a", some 1⟩, [⟨.duty, "facility director", "apply for discharge or conditional release", ["no qualifying mental disorder"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b", some 2⟩, [⟨.duty, "facility director", "apply for discharge or conditional release", ["disorder not serious", "no danger"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/c", some 3⟩, [⟨.duty, "facility director", "apply for discharge or conditional release", ["controllable with supervision and treatment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 4⟩, [⟨.duty, "facility director", "include factual report in application", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "facility director", "include verified conditional release plan", ["application for conditional release"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Psychiatric Security Review Board", "hold hearing on application", [], [], "within 30 days of receipt", "", "", [], ""⟩,
        ⟨.procedure, "facility director", "send report copies to specified parties", [], [], "at least 10 days before hearing", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 5⟩, [⟨.power, "attorney representing state", "choose child psychiatrist or psychologist examiner", [], [], "prior to board decision", "", "", [], ""⟩,
        ⟨.duty, "examiner", "file written examination results with board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/a/A", some 7⟩, [⟨.duty, "examiner", "opine on serious mental condition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/a/B", some 8⟩, [⟨.duty, "examiner", "opine on qualifying disorder and danger", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/b", some 9⟩, [⟨.duty, "examiner", "opine if controllable with treatment services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 10⟩, [], true⟩,
    ⟨⟨x17, "4/a", some 11⟩, [⟨.right, "young person, parents or guardians", "apply for discharge or conditional release", ["no qualifying mental disorder"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/b", some 12⟩, [⟨.right, "young person, parents or guardians", "apply for discharge or conditional release", ["disorder not serious", "no danger"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/c", some 13⟩, [⟨.right, "young person, parents or guardians", "apply for discharge or conditional release", ["controllable with supervision and treatment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5", some 14⟩, [⟨.duty, "Psychiatric Security Review Board", "require report from facility director", ["application under subsection (4)"], [], "", "", "", [], ""⟩,
        ⟨.duty, "facility director", "prepare and transmit report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6", some 15⟩, [], true⟩,
    ⟨⟨x17, "6/a", some 16⟩, [⟨.effect, "applicant", "burden of proving fitness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6/b", some 17⟩, [⟨.effect, "state", "burden of proving lack of fitness", ["over two years since state burden"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "7", some 18⟩, [], true⟩,
    ⟨⟨x17, "7/a", some 19⟩, [⟨.prohibition, "any person", "apply within 90 days of hearing", [], [], "", "90 days", "", [], ""⟩], true⟩,
    ⟨⟨x17, "7/b", some 20⟩, [⟨.prohibition, "any person", "apply if another filed within 90 days", [], [], "", "90 days", "", [], ""⟩], true⟩,
    ⟨⟨x17, "8", some 21⟩, [⟨.duty, "Psychiatric Security Review Board", "hold hearing on application", [], [], "within 30 days after filing", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "9/a", some 23⟩, [⟨.prohibition, "board and facility director", "assess fees or costs against youth", [], ["treatment expenses"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "9/b", some 24⟩, [⟨.effect, "committed youth", "ability to pay determined under statutes", [], [], "", "", "Oregon State Hospital", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 23, some 24]⟩

noncomputable def c_s419C_542 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.prohibition, "state", "hold committed youth without initial hearing", [], [], "over 90 days from order", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.prohibition, "state", "hold committed youth without hearing", [], [], "over one year", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [⟨.duty, "Psychiatric Security Review Board", "bring conditionally released youth before board", [], [], "within 30 days after 3 years", "", "", [], ""⟩,
        ⟨.duty, "Psychiatric Security Review Board", "review status and determine discharge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 3⟩, [⟨.power, "Psychiatric Security Review Board", "discharge youth despite serious mental condition", [], ["danger exhibited or supervision required"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s419C_550 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [], true⟩,
    ⟨⟨x19, "1", some 0⟩, [⟨.right, "legal custodian", "physical custody and control of youth", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.duty, "legal custodian", "supply necessaries to youth", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.duty, "legal custodian", "provide care, education and discipline", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 3⟩, [⟨.power, "legal custodian", "authorize medical care and emergency surgery", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "5", some 4⟩, [⟨.duty, "legal custodian", "make reports and supply court information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6", some 5⟩, [⟨.power, "legal custodian", "apply for public benefits and assistance", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "legal custodian", "use benefits to care for youth", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "7", some 6⟩, [⟨.power, "legal custodian", "obtain and disclose necessary application info", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "legal custodian", "use information except for application", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s419C_555 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.power, "court", "grant guardianship of adjudicated youth", [], ["custody granted to Youth Authority"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s419C_558 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [], true⟩,
    ⟨⟨x21, "1", some 0⟩, [⟨.power, "appointed guardian", "authorize surgery for adjudicated youth", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.power, "appointed guardian", "authorize youth to enlist in military", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.power, "appointed guardian", "consent to marriage", ["youth at least 18"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 3⟩, [⟨.power, "appointed guardian", "make decisions of substantial legal significance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "5", some 4⟩, [⟨.duty, "appointed guardian", "make reports and supply court information", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s419C_561 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.effect, "appointed guardian", "guardian only and not conservator", [], ["appointed in ORS chapter 125 proceeding"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s419C_570 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1/a", some 1⟩, [⟨.effect, "parent or legal guardian", "subject to court jurisdiction", ["served with summons prior to adjudication"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/a/A", some 2⟩, [⟨.power, "court", "order parent to assist court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/a/B", some 3⟩, [⟨.power, "court", "require parent probation contract with juvenile department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b", some 4⟩, [⟨.duty, "juvenile department and parent", "develop supervision plan for youth on probation", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "review and ratify supervision plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 5⟩, [⟨.prohibition, "court", "revoke probation solely for parent failure", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s419C_573 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1/a", some 1⟩, [⟨.power, "court", "order parent education or counseling programs", ["parenting deficiency contributed", "best interests"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/a/A", some 2⟩, [], true⟩,
    ⟨⟨x24, "1/a/B", some 3⟩, [], true⟩,
    ⟨⟨x24, "1/b", some 4⟩, [⟨.permission, "court", "include parenting classes in programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/c", some 5⟩, [⟨.permission, "court", "order participation with youth or separately", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/d/A", some 7⟩, [⟨.prohibition, "court or county", "require parent fee for program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/d/B", some 8⟩, [⟨.permission, "youth, parent or guardian", "pay program fees via insurance or privately", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 9⟩, [⟨.prohibition, "court", "revoke probation solely for parent failure", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9]⟩

noncomputable def c_s419C_575 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.power, "court", "conduct special hearing on substance treatment", ["substance use significantly contributed"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "court", "give notice by special petition and summons", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "appoint counsel at state expense", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "order parent participation in treatment", ["in best interest of youth"], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "issue written disposition with findings", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "court", "impose counsel, evaluation or treatment fees", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "judge", "state precise terms orally and in writing", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s419C_610 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.power, "court", "modify or set aside orders", [], ["ORS 419C.613, 419C.615 and 419C.616"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.duty, "court", "make written findings for modification", ["order based on sex crime petition"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s419C_613 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.duty, "court", "grant notice and hearing before modification", [], ["deprived parent rights terminated without appeal"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.exemption, "court", "notice and hearing on foster transfer", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s419C_615 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [], true⟩,
    ⟨⟨x28, "1/a", some 1⟩, [⟨.right, "person", "petition to set aside order", ["substantial constitutional denial rendering void"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/b", some 2⟩, [⟨.right, "person", "petition to set aside order", ["unconstitutionality of underlying criminal statute"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 3⟩, [], true⟩,
    ⟨⟨x28, "2/a", some 4⟩, [⟨.procedure, "petitioner", "serve petition copy on district attorney", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "district attorney", "represent state in matter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/b", some 5⟩, [⟨.duty, "court", "decide issues raised on petition", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "receive proof by affidavits or other evidence", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "court", "take oral testimony by telephone", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "petitioner", "preponderance burden of proof", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/c", some 6⟩, [⟨.duty, "court", "set aside jurisdictional finding order", ["petitioner establishes statutory ground"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 7⟩, [⟨.right, "petitioner or state", "appeal order on petition", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "petitioner or state", "appeal under ORS 419A.200", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "4", some 8⟩, [⟨.effect, "this section", "does not limit Supreme Court habeas jurisdiction", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s419C_616 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [], true⟩,
    ⟨⟨x29, "1/a", some 1⟩, [⟨.effect, "failure to seek review or raise matters", "does not affect relief under ORS 419C.615", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "petitioner", "pursue proceeding while direct review available", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/b", some 2⟩, [⟨.prohibition, "petitioner", "assert ground without prior nonassertion exception", ["direct appellate review obtained"], [], "", "", "", [], ""⟩,
        ⟨.right, "petitioner", "assert unaddressed ground", ["unrepresented on review due to poverty"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 3⟩, [⟨.power, "court", "grant leave to withdraw petition", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "order amendments and extend pleading time", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 4⟩, [⟨.duty, "petitioner", "assert all relief grounds in petition", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "unasserted relief grounds", "deemed waived", [], ["could not reasonably be raised earlier"], "", "", "", [], ""⟩,
        ⟨.effect, "withdrawn prior petition", "no effect on right to subsequent petition", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s419C_617 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.procedure, "person seeking relief", "file petition", ["over 18", "no juvenile court jurisdiction"], ["grounds could not reasonably be raised"], "within two years", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1", some 0⟩, [⟨.effect, "date adjudication entered in register", "starts two-year limitation period", ["no appeal is taken"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.effect, "date appeal is final", "starts two-year limitation period", ["appeal is taken"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s419C_620 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [⟨.duty, "Oregon Youth Authority or agency", "file reports on youth with juvenile court", ["required by court"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 1⟩, [⟨.duty, "county juvenile department", "file report with juvenile court", ["six consecutive months under care", "2/a to 2/d met"], [], "", "6 consecutive months", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x31, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x31, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x31, "2/d", some 5⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s419C_623 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.duty, "youth authority, department or agency", "file reports required by ORS 419C.620", [], [], "as required by court or plan", "", "", [], ""⟩,
        ⟨.duty, "youth authority, department or agency", "file reports more frequently", ["court so orders"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/a", some 1⟩, [⟨.duty, "youth authority, department or agency", "include description of offenses necessitating placement", [], [], "", "", "in report", [], ""⟩], true⟩,
    ⟨⟨x32, "1/b", some 2⟩, [⟨.duty, "youth authority, department or agency", "include risk description and service needs analysis", [], [], "", "", "in report", [], ""⟩], true⟩,
    ⟨⟨x32, "1/c", some 3⟩, [⟨.duty, "youth authority, department or agency", "include proposed plan or modification and services", [], [], "", "", "in report", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 4⟩, [], true⟩,
    ⟨⟨x32, "2/a", some 5⟩, [⟨.duty, "county juvenile department", "include description of parental return efforts", [], [], "", "", "in report under 419C.620(2)", [], ""⟩], true⟩,
    ⟨⟨x32, "2/b", some 6⟩, [⟨.duty, "county juvenile department", "include description of care, treatment, supervision", [], [], "", "", "in report under 419C.620(2)", [], ""⟩], true⟩,
    ⟨⟨x32, "2/b/A", some 7⟩, [⟨.duty, "county juvenile department", "include placement safety description", [], [], "", "", "in report", [], ""⟩], true⟩,
    ⟨⟨x32, "2/b/B", some 8⟩, [⟨.duty, "county juvenile department", "include analysis of setting appropriateness and proximity", [], [], "", "", "in report", [], ""⟩], true⟩,
    ⟨⟨x32, "2/b/C", some 9⟩, [⟨.duty, "county juvenile department", "include effectiveness analysis of care and supervision", [], [], "", "", "in report", [], ""⟩], true⟩,
    ⟨⟨x32, "2/c", some 10⟩, [⟨.duty, "county juvenile department", "include progress alleviating causes of placement", [], [], "", "", "in report under 419C.620(2)", [], ""⟩], true⟩,
    ⟨⟨x32, "2/d", some 11⟩, [⟨.duty, "county juvenile department", "include timetable for return or care justification", ["continued substitute care recommended"], [], "", "", "in report under 419C.620(2)", [], ""⟩], true⟩,
    ⟨⟨x32, "3", some 12⟩, [⟨.exemption, "subsequent reports", "need not contain prior reported information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "4", some 15⟩, [⟨.procedure, "person filing subsequent report", "file with local citizen review board", ["case regularly reviewed by board"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 15]⟩

noncomputable def c_s419C_626 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [], true⟩,
    ⟨⟨x33, "1/a", some 1⟩, [⟨.power, "court", "hold hearing to review condition and jurisdiction", [], [], "upon receiving report", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/b", some 2⟩, [⟨.duty, "court", "hold hearing", ["hearing requested by designated party"], [], "within 30 days of request", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 3⟩, [⟨.power, "court", "hold review hearing at any time", [], [], "", "", "on own motion", [], ""⟩,
        ⟨.duty, "court", "hold review hearing at any time", ["requested by designated party"], ["good cause shown"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3/a", some 5⟩, [⟨.procedure, "court", "conduct hearing per ORS 419C.400, 405, 408", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3/b", some 8⟩, [⟨.duty, "court", "enter findings of fact", ["continuing out-of-home placement"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3/b/A", some 9⟩, [⟨.duty, "court", "state why out-of-home placement is necessary", [], [], "", "", "in findings", [], ""⟩], true⟩,
    ⟨⟨x33, "3/b/B", some 10⟩, [⟨.duty, "court", "state expected timetable for return home", [], [], "", "", "in findings", [], ""⟩], true⟩,
    ⟨⟨x33, "3/b/C", some 11⟩, [⟨.duty, "court", "state whether plan should be modified", [], [], "", "", "in findings", [], ""⟩], true⟩,
    ⟨⟨x33, "4", some 12⟩, [], true⟩,
    ⟨⟨x33, "4/a", some 13⟩, [⟨.duty, "court", "state whether youth is Indian child", ["requested by department", "report received"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4/b", some 14⟩, [⟨.duty, "court", "state reasonable or active reunification efforts", ["requested by department", "report received"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4/c", some 15⟩, [⟨.duty, "court", "state appropriateness of placement", ["requested by department", "report received"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4/d", some 16⟩, [⟨.duty, "court", "state extent of compliance with plan", ["requested by department", "report received"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4/e", some 17⟩, [⟨.duty, "court", "state extent of progress alleviating causes", ["requested by department", "report received"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "5", some 18⟩, [⟨.power, "court", "direct citizen review board review before review", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "6", some 19⟩, [⟨.right, "party", "appeal final decision under ORS 419A.200", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s419C_629 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [⟨.duty, "court", "send report to parents and give notice", [], ["surrendered for adoption", "rights terminated"], "", "", "", [], ""⟩,
        ⟨.power, "court", "order deleted information from parental report", ["not in youth's best interest"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s419C_653 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.power, "court", "order youth or person present at hearing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [⟨.duty, "court", "notify parties and interested parties of hearing", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "youth authority or custodian", "provide court whereabouts and identity of parties", ["court requests"], [], "", "", "", [], ""⟩,
        ⟨.duty, "district attorney or juvenile department", "notify victim of hearing time and place", ["victim requests notice"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s419C_680 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [⟨.prohibition, "minor", "be in public place", [], ["accompanied", "lawful pursuit", "emancipated"], "between 12 midnight and 4 a.m.", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/a", some 1⟩, [⟨.exemption, "minor", "accompanied by parent, guardian or adult custodian", [], [], "between 12 midnight and 4 a.m.", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/b", some 2⟩, [⟨.exemption, "minor", "engaged in lawful pursuit requiring presence", [], [], "between 12 midnight and 4 a.m.", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/c", some 3⟩, [⟨.exemption, "minor", "emancipated pursuant to ORS 419B.550-419B.558", [], [], "between 12 midnight and 4 a.m.", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 4⟩, [⟨.prohibition, "parent, guardian, or custodian", "allow minor in public place", [], ["exceptions in subsection (1)"], "between 12 midnight and 4 a.m.", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "3", some 5⟩, [⟨.power, "political subdivision", "regulate conduct of minors by local law", ["curfew restricted at least as much"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "4", some 8⟩, [⟨.power, "county court or commissioners", "provide curfew ordinance outside city", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "5", some 9⟩, [⟨.effect, "violating minor", "subject to custody and proceedings under chapter", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 8, some 9]⟩

noncomputable def all : List Coverage := [c_s419C_495, c_s419C_498, c_s419C_501, c_s419C_504, c_s419C_507, c_s419C_510, c_s419C_520, c_s419C_522, c_s419C_524, c_s419C_527, c_s419C_529, c_s419C_530, c_s419C_531, c_s419C_532, c_s419C_533, c_s419C_535, c_s419C_538, c_s419C_540, c_s419C_542, c_s419C_550, c_s419C_555, c_s419C_558, c_s419C_561, c_s419C_570, c_s419C_573, c_s419C_575, c_s419C_610, c_s419C_613, c_s419C_615, c_s419C_616, c_s419C_617, c_s419C_620, c_s419C_623, c_s419C_626, c_s419C_629, c_s419C_653, c_s419C_680]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s419C_495, c_s419C_498, c_s419C_501, c_s419C_504, c_s419C_507, c_s419C_510, c_s419C_520, c_s419C_522, c_s419C_524, c_s419C_527, c_s419C_529, c_s419C_530, c_s419C_531, c_s419C_532, c_s419C_533, c_s419C_535, c_s419C_538, c_s419C_540, c_s419C_542, c_s419C_550, c_s419C_555, c_s419C_558, c_s419C_561, c_s419C_570, c_s419C_573, c_s419C_575, c_s419C_610, c_s419C_613, c_s419C_615, c_s419C_616, c_s419C_617, c_s419C_620, c_s419C_623, c_s419C_626, c_s419C_629, c_s419C_653, c_s419C_680].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T419C.N1
