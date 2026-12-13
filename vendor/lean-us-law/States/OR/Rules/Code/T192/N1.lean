import UsLaw.Kernel.Norm
import States.OR.Code.T192.S0

namespace States.OR.Rules.Code.T192.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T192.«s192.620»
noncomputable abbrev x1 : Sec := States.OR.Code.T192.«s192.630»
noncomputable abbrev x2 : Sec := States.OR.Code.T192.«s192.640»
noncomputable abbrev x3 : Sec := States.OR.Code.T192.«s192.650»
noncomputable abbrev x4 : Sec := States.OR.Code.T192.«s192.655»
noncomputable abbrev x5 : Sec := States.OR.Code.T192.«s192.660»
noncomputable abbrev x6 : Sec := States.OR.Code.T192.«s192.665»
noncomputable abbrev x7 : Sec := States.OR.Code.T192.«s192.670»
noncomputable abbrev x8 : Sec := States.OR.Code.T192.«s192.672»
noncomputable abbrev x9 : Sec := States.OR.Code.T192.«s192.680»
noncomputable abbrev x10 : Sec := States.OR.Code.T192.«s192.685»
noncomputable abbrev x11 : Sec := States.OR.Code.T192.«s192.690»
noncomputable abbrev x12 : Sec := States.OR.Code.T192.«s192.695»
noncomputable abbrev x13 : Sec := States.OR.Code.T192.«s192.700»
noncomputable abbrev x14 : Sec := States.OR.Code.T192.«s192.705»
noncomputable abbrev x15 : Sec := States.OR.Code.T192.«s192.715»
noncomputable abbrev x16 : Sec := States.OR.Code.T192.«s192.720»
noncomputable abbrev x17 : Sec := States.OR.Code.T192.«s192.725»
noncomputable abbrev x18 : Sec := States.OR.Code.T192.«s192.730»
noncomputable abbrev x19 : Sec := States.OR.Code.T192.«s192.735»
noncomputable abbrev x20 : Sec := States.OR.Code.T192.«s192.740»
noncomputable abbrev x21 : Sec := States.OR.Code.T192.«s192.745»
noncomputable abbrev x22 : Sec := States.OR.Code.T192.«s192.750»
noncomputable abbrev x23 : Sec := States.OR.Code.T192.«s192.755»
noncomputable abbrev x24 : Sec := States.OR.Code.T192.«s192.760»
noncomputable abbrev x25 : Sec := States.OR.Code.T192.«s192.800»
noncomputable abbrev x26 : Sec := States.OR.Code.T192.«s192.805»
noncomputable abbrev x27 : Sec := States.OR.Code.T192.«s192.810»
noncomputable abbrev x28 : Sec := States.OR.Code.T192.«s192.820»
noncomputable abbrev x29 : Sec := States.OR.Code.T192.«s192.822»
noncomputable abbrev x30 : Sec := States.OR.Code.T192.«s192.826»
noncomputable abbrev x31 : Sec := States.OR.Code.T192.«s192.828»
noncomputable abbrev x32 : Sec := States.OR.Code.T192.«s192.832»
noncomputable abbrev x33 : Sec := States.OR.Code.T192.«s192.834»
noncomputable abbrev x34 : Sec := States.OR.Code.T192.«s192.836»
noncomputable abbrev x35 : Sec := States.OR.Code.T192.«s192.842»
noncomputable abbrev x36 : Sec := States.OR.Code.T192.«s192.844»
noncomputable abbrev x37 : Sec := States.OR.Code.T192.«s192.846»
noncomputable abbrev x38 : Sec := States.OR.Code.T192.«s192.848»
noncomputable abbrev x39 : Sec := States.OR.Code.T192.«s192.852»
noncomputable abbrev x40 : Sec := States.OR.Code.T192.«s192.854»
noncomputable abbrev x41 : Sec := States.OR.Code.T192.«s192.856»
noncomputable abbrev x42 : Sec := States.OR.Code.T192.«s192.858»
noncomputable abbrev x43 : Sec := States.OR.Code.T192.«s192.860»
noncomputable abbrev x44 : Sec := States.OR.Code.T192.«s192.865»
noncomputable abbrev x45 : Sec := States.OR.Code.T192.«s192.868»

noncomputable def c_s192_620 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.purpose, "Legislature", "publicly informed government decisions arrived at openly", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s192_630 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.duty, "governing body of public body", "hold meetings open to the public", [], ["ORS 192.610 to 192.705"], "", "", "", [], ""⟩,
        ⟨.right, "all persons", "attend any meeting", [], ["ORS 192.610 to 192.705"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.prohibition, "quorum of governing body", "meet in private to decide or deliberate", [], ["ORS 192.610 to 192.705"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.prohibition, "governing body", "meet where unlawful discrimination is practiced", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "place used by restricted organization", "permitted if restricted use not primary purpose", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/a", some 4⟩, [], true⟩,
    ⟨⟨x1, "4/a/A", some 5⟩, [⟨.procedure, "governing body of public body", "hold meetings within geographic boundaries of jurisdiction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/a/B", some 6⟩, [⟨.procedure, "governing body of public body", "hold meetings at administrative headquarters", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/a/C", some 7⟩, [⟨.procedure, "governing body of public body", "hold meetings at nearest practical location", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/a/D", some 8⟩, [⟨.procedure, "governing body of public body", "hold meetings within Indian country in Oregon", ["state, county, city or special district"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/b", some 9⟩, [⟨.permission, "governing body", "hold training sessions outside jurisdiction", ["no deliberations toward decision involved"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/c", some 10⟩, [⟨.procedure, "participating bodies", "hold joint meeting in participating jurisdiction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/d", some 11⟩, [⟨.permission, "governing body", "hold meetings in other locations", ["actual emergency necessitating immediate action"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5/a", some 13⟩, [⟨.effect, "inaccessible meeting or no interpreter effort", "discrimination on basis of disability", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "sole remedy for disability discrimination", "as provided in ORS 192.680", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5/b", some 14⟩, [⟨.duty, "person requesting interpreter", "give at least 48 hours' notice", [], [], "at least 48 hours before", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5/c", some 15⟩, [⟨.duty, "governing body", "make reasonable effort for interpreter", ["meeting on less than 48-hour notice"], ["emergency meetings"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5/d", some 16⟩, [⟨.duty, "Oregon Health Authority or agency", "try to refer only certified interpreters", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5/e", some 17⟩, [⟨.definition, "good faith effort", "arranging referral from qualified interpreter list", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s192_640 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "governing body of public body", "give public notice of regular meetings", [], [], "", "", "", [], ""⟩,
        ⟨.power, "governing body of public body", "consider additional subjects not on notice list", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.duty, "governing body", "give executive session notice citing statutory authorization", ["executive session only will be held"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.prohibition, "governing body", "hold special meeting without 24 hours' notice", [], [], "at least 24 hours' notice", "", "", [], ""⟩,
        ⟨.permission, "governing body", "hold emergency meeting on appropriate notice", ["actual emergency"], [], "", "", "", [], ""⟩,
        ⟨.duty, "governing body", "describe emergency justifying short notice in minutes", ["actual emergency"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s192_650 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "governing body of public body", "provide for recording or written minutes", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "governing body of public body", "full transcript or full recording not required", [], ["otherwise provided by law"], "", "", "", [], ""⟩,
        ⟨.duty, "governing body of public body", "make minutes or recordings available to public", [], [], "within a reasonable time", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.duty, "governing body of public body", "include all members present in minutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.duty, "governing body of public body", "include proposed measures and disposition in minutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/c", some 3⟩, [⟨.duty, "governing body of public body", "include vote results and individual votes", [], ["public bodies with over 25 members"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/d", some 4⟩, [⟨.duty, "governing body of public body", "include substance of discussion in minutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/e", some 5⟩, [⟨.duty, "governing body of public body", "reference discussed documents in minutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 6⟩, [⟨.duty, "governing body", "keep executive session minutes under subsection (1)", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "minutes of ORS 332.061 hearing", "contain only material not excluded under subsection(2)", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "governing body", "keep executive session record as recording", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "governing body", "exclude inconsistent material from executive session disclosure", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "examine excluded materials privately and determine admissibility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 7⟩, [⟨.effect, "reference to document in minutes", "does not affect public record status", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 8⟩, [⟨.power, "public body", "charge fee for preparing recording transcript", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s192_655 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.effect, "this section", "applies to high school district board meetings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.effect, "this section", "applies to education service district board meetings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/c", some 3⟩, [⟨.effect, "this section", "applies to community college district board meetings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/d", some 4⟩, [⟨.effect, "this section", "applies to public university trustees meetings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 5⟩, [], true⟩,
    ⟨⟨x4, "2/a", some 6⟩, [⟨.duty, "covered public body", "make video recording of governing entity meetings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b", some 7⟩, [⟨.duty, "covered public body", "post video recording on website or social media", [], [], "within seven days following meeting", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 8⟩, [⟨.permission, "covered public body", "post audio recording instead of video", ["facilities lack broadband Internet access"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 9⟩, [], true⟩,
    ⟨⟨x4, "4/a", some 10⟩, [⟨.exemption, "executive session portion of meeting", "exempt from video recording and posting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4/b", some 11⟩, [⟨.exemption, "small school district", "exempt from video recording and posting", ["resident ADM less than 50 students"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s192_660 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.power, "governing body of public body", "hold executive session during meeting", ["presiding officer identifies statutory authorization"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [], true⟩,
    ⟨⟨x5, "2/a", some 2⟩, [⟨.permission, "governing body of public body", "hold executive session to consider employment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/b", some 3⟩, [⟨.permission, "governing body of public body", "hold executive session to consider discipline", [], ["officer or employee requests open hearing"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/c", some 4⟩, [⟨.permission, "governing body of public body", "hold executive session on hospital medical staff", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/d", some 5⟩, [⟨.permission, "governing body of public body", "hold executive session for labor negotiations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/e", some 6⟩, [⟨.permission, "governing body of public body", "hold executive session for real property negotiations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/f", some 7⟩, [⟨.permission, "governing body of public body", "hold executive session for exempt public records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/g", some 8⟩, [⟨.permission, "governing body of public body", "hold executive session for competitive trade negotiations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/h", some 9⟩, [⟨.permission, "governing body of public body", "hold executive session to consult legal counsel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/i", some 10⟩, [⟨.permission, "governing body of public body", "hold executive session to evaluate chief executive", [], ["subject requests open hearing"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/j", some 11⟩, [⟨.permission, "governing body of public body", "hold executive session on public investment negotiations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/k", some 12⟩, [⟨.permission, "governing body of public body", "hold executive session on school safety matters", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/L", some 13⟩, [⟨.permission, "health professional regulatory board", "hold executive session on licensee conduct investigation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/m", some 14⟩, [⟨.permission, "State Landscape Architect Board", "hold executive session on registrant conduct investigation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/n", some 15⟩, [], true⟩,
    ⟨⟨x5, "2/n/A", some 16⟩, [⟨.permission, "governing body of public body", "hold executive session on nuclear plant security", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/n/B", some 17⟩, [⟨.permission, "governing body of public body", "hold executive session on radioactive transport security", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/n/C", some 18⟩, [], true⟩,
    ⟨⟨x5, "2/n/C/i", some 19⟩, [⟨.permission, "governing body of public body", "hold executive session on electricity system security", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/n/C/ii", some 20⟩, [⟨.permission, "governing body of public body", "hold executive session on gas system security", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/n/C/iii", some 21⟩, [⟨.permission, "governing body of public body", "hold executive session on hazardous substance security", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/n/C/iv", some 22⟩, [⟨.permission, "governing body of public body", "hold executive session on petroleum products security", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/n/C/v", some 23⟩, [⟨.permission, "governing body of public body", "hold executive session on sewage system security", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/n/C/vi", some 24⟩, [⟨.permission, "governing body of public body", "hold executive session on water system security", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/n/D", some 25⟩, [⟨.permission, "governing body of public body", "hold executive session on telecommunications security", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/n/E", some 26⟩, [⟨.permission, "governing body of public body", "hold executive session on data transmissions security", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/o", some 27⟩, [⟨.permission, "governing body of public body", "hold executive session on personnel and facility security", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/p", some 28⟩, [⟨.permission, "governing body of public body", "hold executive session on cybersecurity infrastructure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 29⟩, [⟨.duty, "labor negotiators", "conduct labor negotiations in open meetings", [], ["negotiators for both sides request executive"], "", "", "", [], ""⟩,
        ⟨.exemption, "executive session labor negotiations", "exempt from ORS 192.640 notice requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 30⟩, [⟨.right, "news media representatives", "attend executive sessions", [], ["labor negotiations", "ORS 332.061 (2) hearings"], "", "", "", [], ""⟩,
        ⟨.power, "governing body", "require specified executive session information undisclosed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 31⟩, [⟨.duty, "governing body", "bar news media party to litigation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6", some 32⟩, [⟨.prohibition, "governing body", "hold executive session to make final decision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "7", some 33⟩, [], true⟩,
    ⟨⟨x5, "7/a", some 34⟩, [⟨.exemption, "filling vacancy in elective office", "excluded from employment executive session exception", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "7/b", some 35⟩, [⟨.exemption, "filling vacancy on advisory group", "excluded from employment executive session exception", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "7/c", some 36⟩, [⟨.exemption, "general employment policies", "excluded from employment executive session exception", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "7/d", some 37⟩, [⟨.exemption, "employment of officers and employees", "excluded from employment executive session exception", [], ["advertising, procedures, and comment satisfied"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "7/d/A", some 38⟩, [], true⟩,
    ⟨⟨x5, "7/d/B", some 39⟩, [], true⟩,
    ⟨⟨x5, "7/d/C", some 40⟩, [], true⟩,
    ⟨⟨x5, "7/d/D", some 41⟩, [], true⟩,
    ⟨⟨x5, "8", some 42⟩, [⟨.prohibition, "governing body", "evaluate general agency goals in executive session", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "9", some 43⟩, [], true⟩,
    ⟨⟨x5, "9/a", some 44⟩, [⟨.effect, "ORS 676.175", "governs disclosure of health board investigation minutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "9/b", some 45⟩, [⟨.effect, "ORS 671.338", "governs disclosure of landscape board investigation minutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "10", some 46⟩, [⟨.prohibition, "Oregon Government Ethics Commission", "adopt rules defining news media representatives", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46]⟩

noncomputable def c_s192_665 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], true⟩,
    ⟨⟨x6, "1", some 0⟩, [⟨.right, "any person", "request Commission advisory opinion under ORS 244.280", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.right, "any person", "request staff advisory opinion under ORS 244.282", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.right, "any person", "request staff advice under ORS 244.284", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s192_670 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "governing body of public body", "conduct electronic meetings per statutory requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.duty, "governing body of public body", "provide public listening place or electronic means", [], ["executive session"], "", "", "", [], ""⟩,
        ⟨.other, "governing body of public body", "provided place need not contain member", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [], true⟩,
    ⟨⟨x7, "3/a", some 3⟩, [⟨.duty, "governing body of public body", "provide public opportunity to attend electronically", [], ["executive session"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/b", some 4⟩, [⟨.duty, "governing body of public body", "allow public oral testimony electronically", ["in-person oral testimony allowed", "u:executive session"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/c", some 5⟩, [⟨.duty, "governing body of public body", "allow public written testimony electronically", ["in-person written testimony allowed", "u:executive session"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 6⟩, [], true⟩,
    ⟨⟨x7, "4/a", some 7⟩, [⟨.effect, "subsection (3)", "applies to specified land use hearings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/b", some 8⟩, [⟨.exemption, "contested case hearings", "subsection (3) does not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s192_672 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.permission, "state board or commission", "meet through telephone or electronic means", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/a", some 2⟩, [⟨.exemption, "member", "no compensation or reimbursement for electronic attendance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b", some 3⟩, [⟨.power, "state board or commission", "compensate or reimburse electronic attendance discretionary", [], ["legislative assembly member"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/a", some 5⟩, [], true⟩,
    ⟨⟨x8, "3/a/A", some 6⟩, [⟨.duty, "state board or commission", "record and promptly publish videoconferenced meeting", [], [], "", "", "publicly accessible website", [], ""⟩], true⟩,
    ⟨⟨x8, "3/a/B", some 7⟩, [⟨.duty, "state board or commission", "record and promptly publish teleconferenced meeting", [], [], "", "", "publicly accessible website", [], ""⟩], true⟩,
    ⟨⟨x8, "3/b", some 8⟩, [⟨.exemption, "executive sessions and specified board hearings", "publishing requirement does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/c", some 9⟩, [⟨.effect, "publishing and recording requirements", "apply to specified Senate-confirmed executive boards", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s192_680 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.effect, "decision in violation of statutes", "voidable", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "reinstated compliant decision", "not voided and effective from adoption", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.right, "affected person", "sue in circuit court for compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.duty, "court", "void decision for intentional disregard or misconduct", ["intentional disregard or willful misconduct", "u:other equitable relief available"], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "order appropriate equitable relief", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "award reasonable attorney fees to successful plaintiff", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 3⟩, [⟨.effect, "willful misconduct member", "jointly and severally liable for fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5", some 4⟩, [⟨.procedure, "plaintiff", "commence suit within 60 days", [], [], "within 60 days of public record", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "6", some 5⟩, [⟨.effect, "ORS 192.680", "exclusive remedy for alleged violation", [], ["Oregon Government Ethics Commission proceedings"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s192_685 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1/a", some 1⟩, [⟨.permission, "complainant", "file violation complaint with ethics commission", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [⟨.power, "Oregon Government Ethics Commission", "proceed on own motion regarding violations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 3⟩, [⟨.prohibition, "complainant", "file complaint without grievance procedure compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/a", some 4⟩, [⟨.procedure, "complainant", "file complaint after public body denial response", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/b", some 5⟩, [⟨.procedure, "complainant", "file complaint after uncured admission response", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/c", some 6⟩, [⟨.procedure, "complainant", "file complaint after no timely response", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 7⟩, [⟨.duty, "complainant", "submit documentation of grievance actions and response", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Government Ethics Commission", "dismiss complaint not satisfying subsection (2)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 8⟩, [⟨.power, "Oregon Government Ethics Commission", "interview witnesses and review records", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "public body", "make executive session info available to commission", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "executive session information", "excluded from public disclosure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5", some 9⟩, [⟨.right, "public official", "reimbursement of costs and attorney fees", ["commission does not pursue complaint"], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s192_690 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [⟨.exemption, "Psychiatric Security Review and Parole Boards", "ORS 192.610 to 192.705 do not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [⟨.exemption, "state agency contested case deliberations", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/c", some 3⟩, [⟨.exemption, "Workers' Compensation and Employment Appeals Boards", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/d", some 4⟩, [⟨.exemption, "state lawyers assistance committee meetings", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/e", some 5⟩, [⟨.exemption, "personal and practice management committees", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/f", some 6⟩, [⟨.exemption, "county child abuse multidisciplinary teams", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/g", some 7⟩, [⟨.exemption, "child fatality review teams", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/h", some 8⟩, [⟨.exemption, "peer review committees", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/i", some 9⟩, [⟨.exemption, "mediation under ORS 36.252-36.268", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/j", some 10⟩, [⟨.exemption, "judicial proceedings", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/k", some 11⟩, [⟨.exemption, "OHSU Board specific confidential meetings", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/L", some 12⟩, [⟨.exemption, "OHSU faculty or staff committees", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/m", some 13⟩, [⟨.exemption, "Transfer Council subcommittee meetings", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/n", some 14⟩, [], true⟩,
    ⟨⟨x11, "1/n/A", some 15⟩, [⟨.exemption, "purely factual or educational communications", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/n/B", some 16⟩, [⟨.exemption, "unforeseeable matter communications", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/n/C", some 17⟩, [⟨.exemption, "nonsubstantive communications", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 18⟩, [⟨.exemption, "Energy Facility Siting Council security reviews", "= |", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s192_695 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.duty, "plaintiff", "present prima facie evidence of violation", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "burden of proof", "shifts to governing body after prima facie", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s192_700 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1/a", some 1⟩, [⟨.duty, "Oregon Government Ethics Commission", "annually prepare open meetings training", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Government Ethics Commission", "delegate preparation and presentation of trainings", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Oregon Government Ethics Commission", "approve delegated training content prior to presentation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b", some 2⟩, [⟨.power, "Oregon Government Ethics Commission", "present trainings live, online or prerecorded", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/a", some 4⟩, [⟨.duty, "governing body member", "attend training once per term and verify", ["fiscal year expenditures $1 million or more"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b", some 5⟩, [⟨.other, "governing body member", "encouraged to attend training", ["not required to attend"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 6⟩, [⟨.duty, "Oregon Government Ethics Commission", "adjust training expenditure threshold for inflation", [], [], "at least once every five years", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 7⟩, [⟨.exemption, "governing bodies of state government", "this section does not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s192_705 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.permission, "person", "file written grievance within 30 days", [], [], "within 30 days of violation", "", "", [], ""⟩,
        ⟨.duty, "person", "state identity and rule-required information in grievance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.duty, "public body", "provide written response within 21 days", [], [], "within 21 days of grievance receipt", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/a", some 2⟩, [⟨.procedure, "public body", "acknowledge receipt of grievance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/b/A", some 4⟩, [⟨.procedure, "public body", "deny facts or deny violation occurred", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/b/B", some 5⟩, [⟨.procedure, "public body", "admit facts but deny violation occurred", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/b/C", some 6⟩, [], true⟩,
    ⟨⟨x14, "2/b/C/i", some 7⟩, [⟨.procedure, "public body", "admit violation and rescind decision to cure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/b/C/ii", some 8⟩, [], true⟩,
    ⟨⟨x14, "2/b/C/ii/I", some 9⟩, [⟨.procedure, "public body", "acknowledge in public meeting decision was violation", [], [], "within 45 days of decision", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/b/C/ii/II", some 10⟩, [⟨.procedure, "public body", "state good cause not to rescind", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/b/C/ii/III", some 11⟩, [⟨.procedure, "public body", "modify practices to ensure no future violations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 12⟩, [⟨.duty, "public body", "send copy of grievance and response to commission", [], [], "at time of response", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s192_715 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.other, "ORS 192.715 to 192.760", "cited as Uniform Electronic Legal Material Act", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s192_720 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [], true⟩,
    ⟨⟨x16, "1", some 0⟩, [⟨.definition, "electronic", "technology with electrical digital or similar capabilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [], true⟩,
    ⟨⟨x16, "2/a", some 2⟩, [⟨.definition, "legal material", "Oregon Constitution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/b", some 3⟩, [⟨.definition, "legal material", "session laws published by Legislative Counsel", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/c", some 4⟩, [⟨.definition, "legal material", "Oregon Revised Statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/d", some 5⟩, [⟨.definition, "legal material", "Oregon Administrative Rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 6⟩, [], true⟩,
    ⟨⟨x16, "3/a", some 7⟩, [⟨.definition, "official publisher", "Legislative Counsel for Oregon Constitution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/b", some 8⟩, [⟨.definition, "official publisher", "Legislative Counsel for Oregon Laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/c", some 9⟩, [⟨.definition, "official publisher", "Legislative Counsel for ORS", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/d", some 10⟩, [⟨.definition, "official publisher", "Secretary of State for OAR", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 11⟩, [⟨.definition, "publish", "display, present or release to public", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 12⟩, [⟨.definition, "record", "information on tangible or retrievable medium", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "6", some 13⟩, [⟨.definition, "state", "state, territory or insular possession of US", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s192_725 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], true⟩,
    ⟨⟨x17, "1/a", some 1⟩, [⟨.duty, "official publisher", "designate electronic record as official", ["legal material published only electronically"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b", some 2⟩, [⟨.duty, "official publisher", "comply with ORS 192.730, 192.740 and 192.745", ["legal material published only electronically"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 3⟩, [⟨.power, "official publisher", "designate electronic record as official", ["complies with 192.730, 192.740 and 192.745"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s192_730 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.duty, "official publisher", "authenticate official electronic record", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "official publisher", "provide method to determine record is unaltered", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s192_735 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.effect, "authenticated electronic legal material", "presumed accurate copy of legal material", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.effect, "out-of-state authenticated electronic legal material", "presumed accurate copy of legal material", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.effect, "contesting party", "burden of proving record is not authentic", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s192_740 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.duty, "official publisher", "provide for preservation and security of record", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [], true⟩,
    ⟨⟨x20, "2/a", some 2⟩, [⟨.duty, "official publisher", "ensure integrity of preserved electronic record", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/b", some 3⟩, [⟨.duty, "official publisher", "provide for backup and disaster recovery", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/c", some 4⟩, [⟨.duty, "official publisher", "ensure continuing usability of preserved material", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s192_745 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.duty, "official publisher", "ensure material is permanently available to public", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s192_750 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [], true⟩,
    ⟨⟨x22, "1", some 0⟩, [⟨.duty, "official publisher", "consider standards and practices of other jurisdictions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.duty, "official publisher", "consider national standards on authentication and preservation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [⟨.duty, "official publisher", "consider needs of legal material users", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 3⟩, [⟨.duty, "official publisher", "consider views of officials and interested persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5", some 4⟩, [⟨.duty, "official publisher", "consider compatible authentication methods and technologies", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s192_755 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.duty, "court or agency", "consider need to promote uniform construction", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s192_760 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.effect, "ORS 192.715 to 192.760", "modify E-SIGN Act with specific exceptions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s192_800 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [], true⟩,
    ⟨⟨x25, "1", some 0⟩, [⟨.definition, "customer", "person transacting business with financial institution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.definition, "financial institution", "financial institution or trust company under 706.008", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 2⟩, [⟨.definition, "financial records", "document held by institution pertaining to customer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "4", some 3⟩, [⟨.definition, "subpoena", "judicial subpoena or subpoena duces tecum", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s192_805 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.power, "financial institution", "require reimbursement before producing documents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1", some 0⟩, [⟨.effect, "personnel costs", "reasonable at $30 per hour", [], [], "", "$30 per hour", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.effect, "reproduction costs", "reasonable at $1 per page", [], [], "", "$1 per page", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [⟨.effect, "travel expenses", "reasonable at 50 cents per mile", [], [], "", "50 cents per mile", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s192_810 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.exemption, "subpoenas under 192.583-192.607 or party litigation", "ORS 192.805 does not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s192_820 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [], true⟩,
    ⟨⟨x28, "1", some 0⟩, [], true⟩,
    ⟨⟨x28, "1/a", some 1⟩, [⟨.definition, "actual address", "residential work or school street address", [], [], "", "", "applicant's application", [], ""⟩], true⟩,
    ⟨⟨x28, "1/b", some 2⟩, [⟨.definition, "actual address", "county name or precinct name or number", [], [], "", "", "participant's residence or registration", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 3⟩, [⟨.definition, "Address Confidentiality Program", "program established under ORS 192.822", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 4⟩, [⟨.definition, "application assistant", "entity employee or volunteer assisting applicants", [], [], "", "", "designated under ORS 192.854", [], ""⟩], true⟩,
    ⟨⟨x28, "4", some 5⟩, [⟨.definition, "health care provider", "authorized provider of reproductive gender-affirming care", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "5", some 6⟩, [⟨.definition, "program participant", "individual accepted into Address Confidentiality Program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "6", some 7⟩, [⟨.definition, "public body", "meaning given in ORS 174.109", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "7", some 8⟩, [⟨.definition, "public record", "meaning given in ORS 192.311", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "8", some 9⟩, [⟨.definition, "substitute address", "address designated by Attorney General", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "9", some 10⟩, [], true⟩,
    ⟨⟨x28, "9/a", some 11⟩, [⟨.definition, "victim of a sexual offense", "individual victimized by specified sexual offenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "9/b", some 12⟩, [⟨.definition, "victim of a sexual offense", "individual designated by Attorney General rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "10", some 13⟩, [], true⟩,
    ⟨⟨x28, "10/a", some 14⟩, [⟨.definition, "victim of bias", "individual victimized by bias crime incident", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "10/b", some 15⟩, [⟨.definition, "victim of bias", "individual designated by Attorney General rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "11", some 16⟩, [], true⟩,
    ⟨⟨x28, "11/a", some 17⟩, [⟨.definition, "victim of domestic violence", "individual victim of defined domestic violence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "11/b", some 18⟩, [⟨.definition, "victim of domestic violence", "individual victim of defined abuse", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "11/c", some 19⟩, [⟨.definition, "victim of domestic violence", "individual designated by Attorney General rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "12", some 20⟩, [], true⟩,
    ⟨⟨x28, "12/a", some 21⟩, [⟨.definition, "victim of human trafficking", "individual victim of specified trafficking offense", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "12/b", some 22⟩, [⟨.definition, "victim of human trafficking", "individual designated by Attorney General rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "13", some 23⟩, [], true⟩,
    ⟨⟨x28, "13/a", some 24⟩, [⟨.definition, "victim of stalking", "individual victim of stalking under ORS 163.732", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "13/b", some 25⟩, [⟨.definition, "victim of stalking", "individual designated by Attorney General rule", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25]⟩

noncomputable def c_s192_822 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [], true⟩,
    ⟨⟨x29, "1/a", some 1⟩, [⟨.purpose, "Address Confidentiality Program", "protect confidentiality of actual address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/b", some 2⟩, [⟨.purpose, "Address Confidentiality Program", "prevent assailants finding provider or victim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 3⟩, [⟨.duty, "Attorney General", "designate substitute address for participant", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Attorney General", "act as agent for service and mail", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 4⟩, [⟨.exemption, "Attorney General", "not required to forward packages other mail", [], ["first-class certified or registered mail"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 5⟩, [⟨.exemption, "Attorney General", "not required to track mail records", [], ["certified or registered mail"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s192_826 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [], true⟩,
    ⟨⟨x30, "1/a", some 1⟩, [⟨.permission, "adult individual", "file application for program participation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/b", some 2⟩, [⟨.permission, "parent or guardian", "file application for residing minor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/c", some 3⟩, [⟨.permission, "guardian", "file application for incapacitated individual", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 4⟩, [⟨.procedure, "applicant and assistant", "date sign and verify application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 5⟩, [], true⟩,
    ⟨⟨x30, "3/a", some 6⟩, [⟨.duty, "applicant", "state victim status and safety fear", [], ["subsection 8"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3/b", some 7⟩, [], true⟩,
    ⟨⟨x30, "3/b/A", some 8⟩, [⟨.permission, "applicant", "submit government records as victim evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3/b/B", some 9⟩, [⟨.permission, "applicant", "submit victim assistance documentation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3/b/C", some 10⟩, [⟨.permission, "applicant", "submit religious medical or professional documentation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3/b/D", some 11⟩, [⟨.permission, "applicant", "submit other evidence determined by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3/c", some 12⟩, [⟨.duty, "applicant", "state disclosure would endanger safety", [], ["subsection 8"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3/d", some 13⟩, [], true⟩,
    ⟨⟨x30, "3/d/A", some 14⟩, [⟨.duty, "applicant", "state residence unknown to assailants", [], ["subsection 8"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3/d/B", some 15⟩, [⟨.duty, "applicant", "state will not disclose residence location", [], ["subsection 8"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3/e", some 16⟩, [⟨.duty, "applicant", "provide written consent for AG agency", [], ["subsection 8"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3/f", some 17⟩, [⟨.duty, "applicant", "provide mailing address and telephone number", [], ["subsection 8"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3/g", some 18⟩, [⟨.duty, "applicant", "provide actual address requested undisclosed", [], ["subsection 8"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3/h", some 19⟩, [⟨.duty, "applicant", "provide sworn statement application is true", [], ["subsection 8"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3/i", some 20⟩, [⟨.duty, "application assistant", "recommend applicant be program participant", [], ["subsection 8"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4", some 21⟩, [⟨.duty, "Attorney General", "certify applicant as program participant", ["properly completed application", "AG approved"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "5", some 22⟩, [⟨.duty, "Attorney General", "issue authorization card to program participant", [], [], "upon certification", "", "", [], ""⟩,
        ⟨.effect, "authorization card", "valid while participant remains certified", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "6", some 23⟩, [⟨.effect, "term of certification", "period determined by AG rule", [], ["withdrawn by participant", "canceled under ORS 192.834"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "6/a", some 24⟩, [⟨.procedure, "program participant", "withdraw certification by signed acknowledged request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "6/b", some 25⟩, [⟨.power, "Attorney General", "cancel certification under ORS 192.834", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "7", some 26⟩, [⟨.permission, "program participant", "renew certification by filing application", [], [], "at least 30 days prior", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "8", some 27⟩, [⟨.power, "Attorney General", "establish health care provider application requirements", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27]⟩

noncomputable def c_s192_828 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [], true⟩,
    ⟨⟨x31, "1/a", some 1⟩, [⟨.prohibition, "applicant or participant", "falsely attest disclosure would endanger safety", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/b", some 2⟩, [⟨.prohibition, "applicant or participant", "knowingly provide false information in application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 3⟩, [⟨.power, "Attorney General", "impose civil penalty up to $500", ["violation found after investigation"], [], "", "up to $500", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s192_832 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1", some 0⟩, [⟨.duty, "program participant", "notify AG of legal name change", [], [], "within 30 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 1⟩, [⟨.duty, "program participant", "notify AG of address telephone change", [], [], "within 10 days", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s192_834 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [], true⟩,
    ⟨⟨x33, "1/a", some 1⟩, [⟨.duty, "Attorney General", "cancel certification", ["participant violated ORS 192.828"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/b", some 2⟩, [⟨.duty, "Attorney General", "cancel certification", ["participant violated ORS 192.832"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/c", some 3⟩, [⟨.duty, "Attorney General", "cancel certification", ["forwarded qualifying mail returned undeliverable"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 4⟩, [⟨.duty, "Attorney General", "send cancellation notice with reasons rights", [], [], "upon cancellation", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 5⟩, [⟨.right, "program participant", "appeal cancellation decision", [], [], "within 30 days", "", "", [], ""⟩,
        ⟨.effect, "cancellation of certification", "not an order; not judicially reviewable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4", some 6⟩, [⟨.duty, "individual", "notify entities substitute address no longer used", ["certification canceled"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s192_836 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1/a", some 1⟩, [⟨.permission, "program participant", "request public bodies use substitute address", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1/b", some 2⟩, [⟨.exemption, "public body", "not responsible for requesting other entities use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1/c", some 3⟩, [⟨.exemption, "public body", "not responsible for modifying filed record", [], ["requested by program participant"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1/d", some 4⟩, [⟨.exemption, "Attorney General", "not responsible for making use requests", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 5⟩, [⟨.duty, "public body", "accept substitute address for new record", ["valid card submitted"], ["ORS 192.836", "ORS 192.842"], "", "", "", [], ""⟩,
        ⟨.duty, "public body", "use substitute address in ongoing actions", ["requested by program participant"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 6⟩, [⟨.permission, "public body", "request program waiver in writing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3/a", some 7⟩, [⟨.procedure, "public body", "explain why cannot meet statutory obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3/b", some 8⟩, [⟨.procedure, "public body", "affirm actual address used solely for requested", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "4", some 9⟩, [⟨.power, "Attorney General", "accept or deny waiver request in writing", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "waiver acceptance or denial", "not an order; not judicially reviewable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "5", some 10⟩, [⟨.permission, "any person", "use substitute address for residence address", [], ["ORS 192.820 to 192.868"], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s192_842 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.duty, "elections official", "use actual address for voter registration", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "elections official", "disclose actual address", [], ["ORS 192.820 to 192.868"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 1⟩, [⟨.duty, "elections official", "use substitute address for mailing ballot", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 2⟩, [⟨.duty, "school district", "use actual address for admission assignment", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "school district", "protect confidentiality of actual address", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "school district", "use substitute address in student records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "4", some 3⟩, [⟨.duty, "county clerk", "accept substitute address for marriage partnership", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s192_844 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [⟨.prohibition, "public body", "disclose actual address or telephone number", ["request received under ORS 192.836"], ["ORS 192.820 to 192.868"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 1⟩, [⟨.duty, "public body", "adopt procedure preventing unnecessary address disclosures", ["request received under ORS 192.836"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s192_846 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [⟨.permission, "program participant", "request substitute address on DOT records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/a", some 1⟩, [⟨.procedure, "program participant", "request on department form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/b", some 2⟩, [⟨.procedure, "program participant", "contain participant verification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 3⟩, [⟨.duty, "Department of Transportation", "remove actual address and use substitute", ["request and verification received"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Transportation", "note address shown is substitute address", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "program participant", "enter substitute address on DOT forms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3", some 4⟩, [⟨.duty, "individual", "notify department of address change", ["ceases to be certified"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s192_848 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [], true⟩,
    ⟨⟨x38, "1/a", some 1⟩, [⟨.power, "Attorney General", "disclose actual address or telephone number", ["court order on good cause"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Attorney General", "object to order and request hearing", [], [], "within three business days", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "1/b", some 2⟩, [⟨.exemption, "Attorney General", "disclose actual address for sex offender registration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 3⟩, [⟨.prohibition, "recipient of address", "disclose actual address or telephone number", [], ["permitted by court order"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3", some 4⟩, [⟨.duty, "Attorney General", "notify program participant of disclosure", [], [], "within one business day", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "4", some 5⟩, [⟨.power, "Attorney General", "verify participant status for official use", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s192_852 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [⟨.prohibition, "person", "obtain actual address through fraud misrepresentation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [⟨.prohibition, "employee of public body", "intentionally disclose actual address to unauthorized person", ["obtained in official duties", "known participant"], ["ORS 192.820-192.868", "federal law"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s192_854 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "1", some 0⟩, [⟨.power, "Attorney General", "designate entity employees volunteers application assistants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2", some 1⟩, [⟨.effect, "application assistance", "not considered legal advice", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s192_856 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "", none⟩, [⟨.effect, "prescribed period of 10 days or less", "add five days if served by mail", [], [], "", "plus 5 days", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s192_858 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "", none⟩, [], true⟩,
    ⟨⟨x42, "1", some 0⟩, [⟨.duty, "Attorney General", "disclose rights and obligations in writing", [], [], "prior to certification", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "2", some 1⟩, [⟨.duty, "Attorney General", "disclose term of certification in writing", [], [], "prior to certification", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s192_860 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "", none⟩, [⟨.power, "Attorney General", "adopt rules to carry out program", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s192_865 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "", none⟩, [⟨.penalty, "violator of ORS 192.852", "Class C misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s192_868 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "1", some 0⟩, [⟨.power, "Department of Justice", "solicit receive and administer program grants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x45, "2", some 1⟩, [⟨.duty, "Department of Justice", "deposit moneys in DOJ Operating Account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Department of Justice", "operating moneys continuously appropriated to DOJ", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s192_620, c_s192_630, c_s192_640, c_s192_650, c_s192_655, c_s192_660, c_s192_665, c_s192_670, c_s192_672, c_s192_680, c_s192_685, c_s192_690, c_s192_695, c_s192_700, c_s192_705, c_s192_715, c_s192_720, c_s192_725, c_s192_730, c_s192_735, c_s192_740, c_s192_745, c_s192_750, c_s192_755, c_s192_760, c_s192_800, c_s192_805, c_s192_810, c_s192_820, c_s192_822, c_s192_826, c_s192_828, c_s192_832, c_s192_834, c_s192_836, c_s192_842, c_s192_844, c_s192_846, c_s192_848, c_s192_852, c_s192_854, c_s192_856, c_s192_858, c_s192_860, c_s192_865, c_s192_868]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s192_620, c_s192_630, c_s192_640, c_s192_650, c_s192_655, c_s192_660, c_s192_665, c_s192_670, c_s192_672, c_s192_680, c_s192_685, c_s192_690, c_s192_695, c_s192_700, c_s192_705, c_s192_715, c_s192_720, c_s192_725, c_s192_730, c_s192_735, c_s192_740, c_s192_745, c_s192_750, c_s192_755, c_s192_760, c_s192_800, c_s192_805, c_s192_810, c_s192_820, c_s192_822, c_s192_826, c_s192_828, c_s192_832, c_s192_834, c_s192_836, c_s192_842, c_s192_844].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s192_846, c_s192_848, c_s192_852, c_s192_854, c_s192_856, c_s192_858, c_s192_860, c_s192_865, c_s192_868].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T192.N1
