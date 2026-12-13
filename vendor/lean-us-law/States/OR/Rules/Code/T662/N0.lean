import UsLaw.Kernel.Norm
import States.OR.Code.T662.S0

namespace States.OR.Rules.Code.T662.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T662.«s662.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T662.«s662.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T662.«s662.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T662.«s662.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T662.«s662.050»
noncomputable abbrev x5 : Sec := States.OR.Code.T662.«s662.060»
noncomputable abbrev x6 : Sec := States.OR.Code.T662.«s662.070»
noncomputable abbrev x7 : Sec := States.OR.Code.T662.«s662.080»
noncomputable abbrev x8 : Sec := States.OR.Code.T662.«s662.090»
noncomputable abbrev x9 : Sec := States.OR.Code.T662.«s662.100»
noncomputable abbrev x10 : Sec := States.OR.Code.T662.«s662.110»
noncomputable abbrev x11 : Sec := States.OR.Code.T662.«s662.120»
noncomputable abbrev x12 : Sec := States.OR.Code.T662.«s662.130»
noncomputable abbrev x13 : Sec := States.OR.Code.T662.«s662.205»
noncomputable abbrev x14 : Sec := States.OR.Code.T662.«s662.215»
noncomputable abbrev x15 : Sec := States.OR.Code.T662.«s662.225»
noncomputable abbrev x16 : Sec := States.OR.Code.T662.«s662.405»
noncomputable abbrev x17 : Sec := States.OR.Code.T662.«s662.415»
noncomputable abbrev x18 : Sec := States.OR.Code.T662.«s662.425»
noncomputable abbrev x19 : Sec := States.OR.Code.T662.«s662.435»
noncomputable abbrev x20 : Sec := States.OR.Code.T662.«s662.445»
noncomputable abbrev x21 : Sec := States.OR.Code.T662.«s662.455»
noncomputable abbrev x22 : Sec := States.OR.Code.T662.«s662.805»
noncomputable abbrev x23 : Sec := States.OR.Code.T662.«s662.810»
noncomputable abbrev x24 : Sec := States.OR.Code.T662.«s662.815»
noncomputable abbrev x25 : Sec := States.OR.Code.T662.«s662.820»
noncomputable abbrev x26 : Sec := States.OR.Code.T662.«s662.825»
noncomputable abbrev x27 : Sec := States.OR.Code.T662.«s662.992»

noncomputable def c_s662_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "labor dispute", "controversy concerning terms or representation in employment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [], true⟩,
    ⟨⟨x0, "2/a", some 2⟩, [⟨.effect, "case", "involves or grows out of labor dispute", ["involves persons in same industry or employer"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/a/A", some 3⟩, [], true⟩,
    ⟨⟨x0, "2/a/B", some 4⟩, [], true⟩,
    ⟨⟨x0, "2/a/C", some 5⟩, [], true⟩,
    ⟨⟨x0, "2/b", some 6⟩, [⟨.effect, "case", "involves or grows out of labor dispute", ["involves conflicting interests in labor dispute"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 7⟩, [], true⟩,
    ⟨⟨x0, "3/a", some 8⟩, [⟨.definition, "person participating or interested in dispute", "person against whom relief sought in industry", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/b", some 9⟩, [⟨.definition, "person participating or interested in dispute", "person with direct or indirect interest therein", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/c", some 10⟩, [⟨.definition, "person participating or interested in dispute", "member, officer or agent of industry association", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s662_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.purpose, "State of Oregon", "declare public policy as to labor organizations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1", some 0⟩, [⟨.purpose, "State of Oregon", "recognize unorganized worker helplessness under corporate conditions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.purpose, "State of Oregon", "protect worker freedom of association and bargaining", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.effect, "statutory definitions and limitations", "enacted upon state court jurisdiction", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s662_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.effect, "conflicting undertaking or promise", "contrary to public policy and unenforceable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.effect, "promise not to join or remain member", "contrary to public policy and unenforceable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.effect, "promise to withdraw upon union membership", "contrary to public policy and unenforceable", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s662_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.prohibition, "court or judge", "issue labor dispute injunction without strict conformity", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s662_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], true⟩,
    ⟨⟨x4, "1", some 0⟩, [⟨.prohibition, "court or judge", "enjoin ceasing work or remaining in employment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.prohibition, "court or judge", "enjoin joining or remaining labor organization member", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.prohibition, "court or judge", "enjoin paying or withholding strike benefits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 3⟩, [⟨.prohibition, "court or judge", "enjoin lawfully aiding person in court action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 4⟩, [⟨.prohibition, "court or judge", "enjoin giving nonfraudulent, nonviolent publicity to dispute", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6", some 5⟩, [⟨.prohibition, "court or judge", "enjoin peaceably assembling to promote dispute interests", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "7", some 6⟩, [⟨.prohibition, "court or judge", "enjoin advising or notifying intention to act", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "8", some 7⟩, [⟨.prohibition, "court or judge", "enjoin agreeing to do or not do acts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "9", some 8⟩, [⟨.prohibition, "court or judge", "enjoin nonfraudulently advising, urging or causing acts", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s662_060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.prohibition, "court or judge", "enjoin concerted acts as unlawful combination", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s662_070 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.exemption, "association, officer or member", "not liable for unlawful individual acts", [], ["clear proof of participation, authorization or ratification"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s662_080 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [], true⟩,
    ⟨⟨x7, "1", some 0⟩, [⟨.prohibition, "court or judge", "issue injunction without testimony and threat findings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.prohibition, "court or judge", "issue injunction without finding irreparable property injury", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.prohibition, "court or judge", "issue injunction without finding greater comparative injury", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 3⟩, [⟨.prohibition, "court or judge", "issue injunction without finding inadequate legal remedy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 4⟩, [⟨.prohibition, "court or judge", "issue injunction without finding inadequate police protection", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s662_090 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "court", "hold hearing after due personal notice", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "issue five-day ex parte temporary restraining order", ["unavoidable substantial irreparable property injury alleged"], [], "effective no longer than five days", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.prohibition, "court", "issue temporary injunction without complainant undertaking", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.effect, "undertaking", "signifies agreement for judgment against surety", [], [], "", "", "", [], ""⟩,
        ⟨.right, "party with claim on undertaking", "elect ordinary legal or equitable remedies", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s662_100 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.prohibition, "court", "grant injunction to noncompliant or unconciliatory complainant", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s662_110 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.prohibition, "court", "grant injunction without prior filed factual findings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.effect, "injunction in labor dispute", "prohibits only specifically complained and found acts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s662_120 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.duty, "court", "certify record to Supreme Court", ["party requests and files cost bond"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Supreme Court", "hear appeal with greatest possible expedition", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s662_130 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.right, "accused of contempt", "speedy and public impartial jury trial", [], ["contempt in presence of court or officer disobedience"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.right, "defendant in contempt proceeding", "demand retirement of attacked judge", [], ["attack occurred in court's presence"], "prior to contempt hearing", "", "", [], ""⟩,
        ⟨.duty, "judge", "proceed no further upon demand filing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.procedure, "court", "conduct contempt proceedings under ORS 33.015-33.155", [], ["subsections (1) and (2)"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s662_205 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [], true⟩,
    ⟨⟨x13, "1", some 0⟩, [⟨.definition, "employee", "individual performing services for wages or salary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.definition, "employer", "entity employing individual for wage or salary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.definition, "for duration of strike or lockout", "period one month before through month after", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 3⟩, [⟨.definition, "lockout", "employer refusal to permit work during dispute", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 4⟩, [⟨.definition, "professional strikebreaker", "person repeatedly offering strike replacement", [], ["owner, family of owner, supervisory personnel"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "6", some 5⟩, [⟨.definition, "strike", "concerted lawful refusal to perform work", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s662_215 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [], true⟩,
    ⟨⟨x14, "1", some 0⟩, [⟨.prohibition, "employer", "knowingly utilize professional strikebreaker", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.prohibition, "employer", "recruit strike replacements without required notice", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s662_225 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.prohibition, "professional strikebreaker", "knowingly become or offer replacement employment", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s662_405 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.purpose, "State of Oregon", "declare policy fostering collective bargaining and mediation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s662_415 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.establishment, "State Conciliation Service", "established within Employment Relations Board", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s662_425 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.duty, "conciliator", "set mediation session and invite parties", ["notified of dispute", "determines dispute exists"], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Conciliation Service", "charge mediation session fee under ORS 240.610", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "each party", "pay one-half of applicable mediation fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.permission, "conciliator", "offer mediation services", ["deems it in public interest"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [⟨.duty, "Employment Relations Board", "instruct conciliator to investigate public controversy", ["at request of Governor"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s662_435 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.duty, "State Conciliation Service and conciliator", "make services available to state and subdivisions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s662_445 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.duty, "State Conciliation Service", "maintain list of qualified arbitrators", ["parties request"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.duty, "applicant for arbitrator list", "pay $100 application fee", [], [], "", "$100", "", [], ""⟩,
        ⟨.duty, "included qualified arbitrator", "pay $150 annual fee", [], [], "", "$150", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.procedure, "State Conciliation Service", "deposit received fees to ERB Account", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s662_455 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.establishment, "conciliator", "head of State Conciliation Service", [], [], "", "", "", [], ""⟩,
        ⟨.power, "chairperson of ERB", "appoint conciliator", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s662_805 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [], true⟩,
    ⟨⟨x22, "1", some 0⟩, [⟨.definition, "Labor dispute", "controversy between employer and regular employee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.definition, "Perishable agricultural crops", "agricultural products maturing decomposing or decaying", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [⟨.definition, "Regular employee", "person employed for six calendar workdays", [], [], "", "6 workdays", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s662_810 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "declare policy on perishable agricultural crops", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.effect, "ORS 662.805 to 662.825", "does not prohibit collective bargaining rights", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s662_815 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.prohibition, "any person", "picket harvested crop site", [], ["regular employee immediately prior"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s662_820 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.duty, "employer harvesting perishable crops", "display conspicuous bilingual restriction notices", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s662_825 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.power, "circuit court", "enjoin unlawful picketing violations", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "circuit court", "precedence over all other civil actions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s662_992 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.penalty, "violator of ORS 662.225", "misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.penalty, "violator of ORS 662.215", "Class A violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s662_010, c_s662_020, c_s662_030, c_s662_040, c_s662_050, c_s662_060, c_s662_070, c_s662_080, c_s662_090, c_s662_100, c_s662_110, c_s662_120, c_s662_130, c_s662_205, c_s662_215, c_s662_225, c_s662_405, c_s662_415, c_s662_425, c_s662_435, c_s662_445, c_s662_455, c_s662_805, c_s662_810, c_s662_815, c_s662_820, c_s662_825, c_s662_992]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s662_010, c_s662_020, c_s662_030, c_s662_040, c_s662_050, c_s662_060, c_s662_070, c_s662_080, c_s662_090, c_s662_100, c_s662_110, c_s662_120, c_s662_130, c_s662_205, c_s662_215, c_s662_225, c_s662_405, c_s662_415, c_s662_425, c_s662_435, c_s662_445, c_s662_455, c_s662_805, c_s662_810, c_s662_815, c_s662_820, c_s662_825, c_s662_992].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T662.N0
