import UsLaw.Kernel.Norm
import States.OR.Code.T539.S0

namespace States.OR.Rules.Code.T539.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T539.«s539.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T539.«s539.010»
noncomputable abbrev x2 : Sec := States.OR.Code.T539.«s539.015»
noncomputable abbrev x3 : Sec := States.OR.Code.T539.«s539.021»
noncomputable abbrev x4 : Sec := States.OR.Code.T539.«s539.030»
noncomputable abbrev x5 : Sec := States.OR.Code.T539.«s539.040»
noncomputable abbrev x6 : Sec := States.OR.Code.T539.«s539.070»
noncomputable abbrev x7 : Sec := States.OR.Code.T539.«s539.081»
noncomputable abbrev x8 : Sec := States.OR.Code.T539.«s539.090»
noncomputable abbrev x9 : Sec := States.OR.Code.T539.«s539.100»
noncomputable abbrev x10 : Sec := States.OR.Code.T539.«s539.110»
noncomputable abbrev x11 : Sec := States.OR.Code.T539.«s539.120»
noncomputable abbrev x12 : Sec := States.OR.Code.T539.«s539.130»
noncomputable abbrev x13 : Sec := States.OR.Code.T539.«s539.140»
noncomputable abbrev x14 : Sec := States.OR.Code.T539.«s539.150»
noncomputable abbrev x15 : Sec := States.OR.Code.T539.«s539.160»
noncomputable abbrev x16 : Sec := States.OR.Code.T539.«s539.170»
noncomputable abbrev x17 : Sec := States.OR.Code.T539.«s539.180»
noncomputable abbrev x18 : Sec := States.OR.Code.T539.«s539.190»
noncomputable abbrev x19 : Sec := States.OR.Code.T539.«s539.200»
noncomputable abbrev x20 : Sec := States.OR.Code.T539.«s539.210»
noncomputable abbrev x21 : Sec := States.OR.Code.T539.«s539.220»
noncomputable abbrev x22 : Sec := States.OR.Code.T539.«s539.230»
noncomputable abbrev x23 : Sec := States.OR.Code.T539.«s539.240»
noncomputable abbrev x24 : Sec := States.OR.Code.T539.«s539.300»
noncomputable abbrev x25 : Sec := States.OR.Code.T539.«s539.310»
noncomputable abbrev x26 : Sec := States.OR.Code.T539.«s539.320»
noncomputable abbrev x27 : Sec := States.OR.Code.T539.«s539.330»
noncomputable abbrev x28 : Sec := States.OR.Code.T539.«s539.340»
noncomputable abbrev x29 : Sec := States.OR.Code.T539.«s539.350»
noncomputable abbrev x30 : Sec := States.OR.Code.T539.«s539.360»

noncomputable def c_s539_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.purpose, "Legislative Assembly", "set procedures for general stream adjudication", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.power, "Water Resources Director", "adopt rules for chapter under ORS 183", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s539_010 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.effect, "pre-1909 beneficial use of water", "creates vested right in riparian proprietor", [], ["abandoned for two continuous years"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.effect, "pre-1909 construction of works", "vests right in riparian proprietor", ["completed within reasonable time"], [], "", "", "", [], ""⟩,
        ⟨.power, "Water Resources Director", "determine time water devoted to beneficial use", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "water right under subsection (2)", "limited to quantity actually applied", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.exemption, "pre-1909 court decrees", "Water Rights Act does not affect priorities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 3⟩, [⟨.exemption, "pre-1909 initiated appropriations", "not impaired by Water Rights Act", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "claimant of pre-1909 right", "adjudicate rights under this chapter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 4⟩, [⟨.duty, "Water Resources Director", "prescribe time for application to beneficial use", ["good cause shown on application"], [], "", "", "", [], ""⟩,
        ⟨.power, "Water Resources Director", "extend time for applying water", ["good cause shown"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6", some 5⟩, [⟨.exemption, "pre-1909 attempted appropriations", "not voided for notice defects in adjudication", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "7", some 6⟩, [⟨.power, "Water Resources Department", "adjudicate federal reserved and non-statutory rights", [], [], "", "", "proceedings under this chapter", [], ""⟩], true⟩,
    ⟨⟨x1, "8", some 7⟩, [⟨.procedure, "claimant of rights under Act", "adjudicate rights in manner provided therein", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Water Rights Act", "bestow riparian rights absent pre-1909 rights", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s539_015 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.duty, "claimant or owner", "certify claim statements under oath", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Water Resources Director and assistant", "administer required oaths without charge", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Water Resources Director", "furnish blank claim forms without charge", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s539_021 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.power, "Water Resources Director", "determine relative rights of claimants", ["own motion or appropriator petition"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.power, "circuit court", "transfer water rights case to director", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s539_030 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.duty, "Water Resources Director", "prepare notice of stream investigation date", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Water Resources Director", "publish notice in two newspaper issues", [], [], "at least 10 days prior; in counties where stream situated", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s539_040 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "Water Resources Director", "prepare notice of hearing time and place", [], [], "after examination and measurements completed", "", "", [], ""⟩,
        ⟨.procedure, "Water Resources Director", "publish notice in two newspaper issues", [], [], "at least 30 days prior; in counties where stream situated", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "Water Resources Director", "send hearing notice by mail", [], [], "mailed at least 30 days prior", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/a", some 3⟩, [⟨.duty, "Water Resources Department", "provide notice and blank claim form", [], [], "", "", "Klamath Basin adjudication", [], ""⟩,
        ⟨.effect, "blank claim form", "requires substantially same info as registration statement", [], ["map by certified examiner"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/b", some 4⟩, [⟨.duty, "Water Resources Department", "specify right to contest claims only unadjudicated", [], [], "", "", "already adjudicated Klamath Basin", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4]⟩

noncomputable def c_s539_070 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.duty, "Water Resources Director", "begin taking testimony and continue until completed", [], [], "upon date named in notice", "", "", [], ""⟩,
        ⟨.power, "Water Resources Director", "adjourn taking testimony from time to time", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s539_081 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [⟨.duty, "owner or registrant", "pay irrigation use fee", [], [], "upon submitting statement or proof", "$4.10/acre to 100; $2.10/acre excess; min $210", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [⟨.duty, "owner or registrant", "pay power use fee", [], [], "upon submitting statement or proof", "$4.10, $1.70, $1.10, 80c per hp; min $615", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/c", some 3⟩, [⟨.duty, "owner or registrant", "pay mining or other use fee", [], [], "upon submitting statement or proof", "$1,020 first second-foot; $210 each additional", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 4⟩, [⟨.exemption, "federally recognized Indian tribe", "fees under subsection (1)", ["claiming undetermined in-stream vested right"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 5⟩, [⟨.right, "owner or registrant", "credit for permit examination and recording fees", ["right initiated under ORS chapter 537"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 6⟩, [⟨.procedure, "Water Resources Department", "deposit fees into General Fund dedicated account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/a", some 7⟩, [⟨.appropriation, "Water Resources Department", "use fees to register undetermined or reserved claims", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4/b", some 8⟩, [⟨.appropriation, "Water Resources Department", "use fees to determine filed or registered claims", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 9⟩, [⟨.prohibition, "Water Resources Director", "accept statement or proof for filing without fee", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Water Resources Director", "accept federal claim for filing without fee", ["federal government immune from fees"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s539_090 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.duty, "Water Resources Director", "give notice of open evidence inspection", [], [], "at once upon completing testimony", "", "", [], ""⟩,
        ⟨.duty, "Water Resources Director", "keep evidence open for inspection", [], [], "at least 10 days post-notice; at least 80 aggregate hours", "", "", [], ""⟩,
        ⟨.duty, "Water Resources Director", "state in notice county circuit court hearing", [], [], "", "", "county where stream situated", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s539_100 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.effect, "interested person in stream", "becomes party bound by adjudication", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "party contesting rights", "notify director in writing with verified grounds", [], [], "within 15 days after inspection period; max 20-day extension", "", "", [], ""⟩,
        ⟨.exemption, "non-claiming and non-contesting party", "need not participate further or receive notices", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "contestant", "serve statement of contest on contestee by mail", [], [], "upon filing statement of contest", "", "", [], ""⟩,
        ⟨.procedure, "contestant", "file proof of service with department", [], [], "as soon as possible after service", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s539_110 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.duty, "Water Resources Director", "fix time and place and notify parties", [], [], "hearing 30 to 60 days from service", "", "", [], ""⟩,
        ⟨.procedure, "Water Resources Director", "serve hearing notice personally or by mail", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Water Resources Director", "adjourn hearing upon reasonable notice", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Water Resources Director", "issue subpoenas and compel attendance and testimony", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Water Resources Director", "order taking of depositions and issue commissions", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "witnesses", "receive fees as provided in ORS 44.415 (2)", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "hearing evidence", "confined to subjects enumerated in notice", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "burden of establishing claim", "rests upon claimant whose claim is contested", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "Water Resources Director", "have evidence taken by appointed reporter", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s539_120 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.duty, "Water Resources Director", "examine stream and water diverting works", [], [], "at time specified in notice", "", "", [], ""⟩,
        ⟨.procedure, "Water Resources Director", "record observations and measurements in department records", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Water Resources Department", "make accurate map or plat of stream works", [], [], "", "scale not less than 1 inch/mile", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s539_130 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "Water Resources Director", "record findings of fact and determination order", [], [], "as soon as practicable", "", "", [], ""⟩,
        ⟨.duty, "Water Resources Director", "certify and file determination and evidence with court", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Water Resources Director", "file certified copy with clerks of tributary counties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.duty, "Water Resources Director", "procure court order fixing hearing time", [], [], "hearing at least 40 days after order", "", "", [], ""⟩,
        ⟨.procedure, "clerk of court", "forward certified order copy to department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.duty, "Water Resources Department", "notify appearing claimants of hearing by mail", [], [], "immediately upon receipt", "", "", [], ""⟩,
        ⟨.effect, "service of hearing notice", "complete upon deposit in post office", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Water Resources Department", "file proof of service with circuit court", [], [], "as soon as possible after mailing", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "4", some 3⟩, [⟨.effect, "department determination", "in full force from entry in records", [], ["stayed by stay bond under ORS 539.180"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s539_140 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.duty, "Water Resources Department", "issue water right certificate to each represented person", [], [], "upon final determination of rights", "", "", [], ""⟩,
        ⟨.duty, "Water Resources Department", "mail original certificate and maintain record in department", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s539_150 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.procedure, "circuit court", "proceedings like action not triable by jury", [], [], "", "", "", [], ""⟩,
        ⟨.right, "interested party", "file written exceptions to findings and determination", [], [], "prior to hearing under ORS 539.130", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.procedure, "exceptor", "serve verified exceptions on adverse contest parties", [], [], "prior to hearing", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.duty, "circuit court", "enter judgment affirming determination", ["no exceptions filed", "t:on day set for hearing"], [], "", "", "", [], ""⟩,
        ⟨.duty, "circuit court", "fix hearing time on exceptions", ["exceptions filed", "t:not less than 30 days thereafter"], [], "", "", "", [], ""⟩,
        ⟨.right, "all parties and director", "be heard upon consideration of exceptions", [], [], "", "", "", [], ""⟩,
        ⟨.power, "circuit court", "remand case to director or referee", [], [], "", "", "", [], ""⟩,
        ⟨.power, "circuit court", "require director to make further determination", [], [], "upon completion of remanded testimony", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 3⟩, [⟨.duty, "circuit court", "enter judgment affirming or modifying director order", [], [], "after final hearing", "", "", [], ""⟩,
        ⟨.power, "circuit court", "assess costs as considered just", [], ["costs against United States"], "", "", "", [], ""⟩,
        ⟨.right, "aggrieved party", "appeal to Court of Appeals", [], [], "notice filed within 60 days from entry", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s539_160 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.duty, "clerk of circuit court", "transmit certified decree copy to department", [], [], "upon entry of decree", "", "", [], ""⟩,
        ⟨.duty, "Water Resources Department", "maintain record of circuit court decree", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Water Resources Director", "issue instructions to watermasters in compliance", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s539_170 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.effect, "division of water from stream", "governed by director order", [], [], "pending circuit court hearing until decree transmitted", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s539_180 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.power, "any party", "stay operation of determination by bond or letter", [], [], "after entry of determination of record", "", "", [], ""⟩,
        ⟨.duty, "clerk of circuit court", "transmit certified copy of bond to department", [], [], "upon filing and approval", "", "", [], ""⟩,
        ⟨.duty, "Water Resources Department", "record bond copy and notify proper watermaster", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s539_190 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.right, "director or interested party", "apply to circuit court for rehearing", [], [], "within six months from decree date", "", "", [], ""⟩,
        ⟨.power, "circuit court", "make order fixing rehearing time and place", ["application states good grounds"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "clerk of circuit court", "mail written notice of rehearing application", [], [], "forthwith at petitioner expense", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s539_200 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.effect, "confirmed or modified determinations", "conclusive as to prior and existing rights", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s539_210 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.duty, "interested claimants", "appear and submit proof of claims", [], [], "when proceedings instituted", "", "", [], ""⟩,
        ⟨.effect, "non-appearing claimant", "forfeits rights and is barred from asserting", [], [], "", "", "", [], ""⟩,
        ⟨.right, "unnotified interested person", "file petition to intervene in proceedings", [], [], "within one year after director determination", "", "", [], ""⟩,
        ⟨.procedure, "petitioner", "include required claimant matters and lack-of-knowledge statement", [], [], "", "", "", [], ""⟩,
        ⟨.right, "petitioner", "intervene on equitable terms with full rights", [], [], "upon filing petition in intervention", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s539_220 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.power, "Water Resources Director", "open proofs and findings to public inspection", ["rights determined in different proceedings"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "contestant", "proceed under ORS 539.100 and 539.110", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "parties", "enter or maintain contest", [], ["claimants not parties to same original proceeding"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s539_230 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.duty, "Water Resources Director", "prepare general notice to file registration statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.procedure, "Water Resources Director", "publish notice at least two times", [], [], "", "", "newspapers in counties with unadjudicated rights", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [⟨.duty, "Water Resources Director", "use additional notice methods in rural counties", ["no newspaper of general circulation in county"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s539_240 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.duty, "person, corporation or agency", "file surface water registration statement", [], [], "on or before December 31, 1992", "", "office of Water Resources Department", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.duty, "Water Resources Director", "make available blank registration statement", ["upon request"], [], "", "", "", [], ""⟩,
        ⟨.duty, "claimant", "complete registration statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/a", some 2⟩, [⟨.definition, "registration statement contents", "name and mailing address of claimant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/b", some 3⟩, [⟨.definition, "registration statement contents", "claimed beneficial use and amount used", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/c", some 4⟩, [⟨.definition, "registration statement contents", "stream from which water is diverted", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/d", some 5⟩, [], true⟩,
    ⟨⟨x23, "2/d/A", some 6⟩, [⟨.definition, "registration statement contents", "diversion point location referencing established survey corner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/d/B", some 7⟩, [⟨.definition, "registration statement contents", "place of use location; irrigated acres count", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/e", some 8⟩, [⟨.definition, "registration statement contents", "time of commencement of claimed use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/f", some 9⟩, [⟨.definition, "registration statement contents", "construction times and capacity of works", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/g", some 10⟩, [⟨.definition, "registration statement contents", "place of use; acres irrigated per year", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2/h", some 11⟩, [⟨.definition, "registration statement contents", "period of year of usual water use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 12⟩, [⟨.effect, "failure to file registration statement", "creates rebuttable presumption of claim abandonment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 13⟩, [⟨.permission, "person failing to file", "file petition to rebut presumption", ["good cause shown"], [], "within one year after December 31, 1992", "", "", [], ""⟩,
        ⟨.power, "director", "schedule hearing or accept sworn statements", ["upon filing of petition"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "director", "deny petition without contested case hearing", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "director", "issue order authorizing registration statement filing", ["subject use appears after hearing/statements"], [], "", "", "", [], ""⟩,
        ⟨.duty, "petitioner", "submit fee of 1.5 times ORS 539.081 fee", [], [], "", "1.5 times fee", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5", some 14⟩, [⟨.duty, "director", "accept proper registration statements with fees", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "director", "indorse date of receipt on statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "6", some 15⟩, [], true⟩,
    ⟨⟨x23, "6/a", some 16⟩, [⟨.duty, "director", "enter indorsed statement in department record", ["statement complete and in proper form"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "6/b", some 17⟩, [⟨.duty, "director", "mail copy of indorsed statement to person", ["statement complete and in proper form"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "6/c", some 18⟩, [⟨.duty, "director", "include person or assignee in adjudication proceedings", ["statement complete and in proper form"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "7", some 19⟩, [⟨.right, "registrant", "continue appropriating surface water for beneficial use", ["upon entry of indorsed statement"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "registrant", "receive benefits of ORS 540.045 recorded right", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "8", some 20⟩, [⟨.effect, "recorded registration statement", "not final determination of matters stated", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "director indorsement", "not determination of validity", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "right under recorded statement", "subject to ORS 539.010 to 539.240 determination", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "right under recorded statement", "has tentative priority from claimed date", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "9", some 21⟩, [⟨.permission, "indorsed registration statement", "be assigned subject to conditions", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "assignment of statement", "not binding except between parties unless filed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "10", some 22⟩, [⟨.duty, "director", "examine pre-12/31/1994 submittals for substantial compliance", [], [], "", "", "", [], ""⟩,
        ⟨.power, "director", "accept registration substantially complying with subsection (2)", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "director", "notify claimant of deficiency setting submittal deadline", ["submittal incomplete or fees missing"], [], "deadline 30 to 180 days", "", "", [], ""⟩,
        ⟨.effect, "deficient statement", "considered void and returned to claimant", ["info or fees not timely submitted"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "11", some 25⟩, [⟨.power, "director", "adopt rules for changes to registered uses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 25]⟩

noncomputable def c_s539_300 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.purpose, "Legislative Assembly", "provide negotiations for Indian tribe water rights", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s539_310 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.power, "Water Resources Director", "negotiate federal reserved water rights with tribes", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Water Resources Director", "conduct all negotiations open to public", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [], true⟩,
    ⟨⟨x25, "2/a", some 2⟩, [⟨.duty, "Water Resources Director", "provide public notice of negotiations", [], [], "during negotiations", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/b", some 3⟩, [⟨.duty, "Water Resources Director", "allow public input through director", [], [], "during negotiations", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2/c", some 4⟩, [⟨.duty, "Water Resources Director", "provide regular progress reports to public", [], [], "during negotiations", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s539_320 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.duty, "Water Resources Director", "submit signed original completed agreement to court", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s539_330 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [], true⟩,
    ⟨⟨x27, "1/a", some 1⟩, [⟨.duty, "Water Resources Director", "notify affected right owners of court filing", ["upon filing agreement with court"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/b", some 2⟩, [⟨.duty, "Water Resources Director", "notify affected right owners of exception procedure", ["upon filing agreement with court"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 3⟩, [], true⟩,
    ⟨⟨x27, "2/a", some 4⟩, [⟨.permission, "director", "give notice by publication", [], ["registered mail required by court"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2/b", some 5⟩, [⟨.permission, "director", "give notice by any other necessary method", [], ["registered mail required by court"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s539_340 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.effect, "negotiated agreement", "ineffective until incorporated in final decree", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.duty, "court", "issue final decree incorporating agreement as submitted", ["exception not sustained"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 2⟩, [⟨.duty, "court", "remand agreement to director for further negotiation", ["exception sustained", "desired by parties"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s539_350 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [], true⟩,
    ⟨⟨x29, "1", some 0⟩, [⟨.duty, "Water Resources Director", "file amended agreement complying with ORS 539.320", [], [], "within 180 days after remand", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.permission, "Water Resources Director", "file motion to dismiss proceedings", [], [], "within 180 days after remand", "", "", [], ""⟩,
        ⟨.duty, "court", "grant motion to dismiss", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 2⟩, [⟨.permission, "Water Resources Director", "file stipulated motion for continuance up to 180 days", [], [], "within 180 days after remand", "up to 180 days", "", [], ""⟩,
        ⟨.duty, "parties", "submit amended agreement, dismissal or continuance motion", [], [], "within continuance period", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s539_360 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [], true⟩,
    ⟨⟨x30, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x30, "1/a/A", some 2⟩, [⟨.definition, "joint management entity", "entity composed of specified parties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/a/B", some 3⟩, [⟨.definition, "joint management entity", "entity overseeing settlement agreement implementation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/b", some 4⟩, [⟨.definition, "landowner entity", "entity formed under settlement agreement section 8", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/c", some 5⟩, [⟨.definition, "settlement agreement", "Upper Klamath Basin Comprehensive Agreement dated 4/18/2014", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 6⟩, [⟨.permission, "Water Resources Department", "participate in activities of joint management entity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/a", some 7⟩, [⟨.permission, "Water Resources Department", "assist formation of tax-exempt nonprofit corporation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/b", some 8⟩, [⟨.permission, "Water Resources Department", "draft and approve articles and bylaws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/c", some 9⟩, [⟨.permission, "Water Resources Department", "participate as voting board member", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2/d", some 10⟩, [⟨.permission, "Water Resources Department", "participate as technical team member", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def all : List Coverage := [c_s539_005, c_s539_010, c_s539_015, c_s539_021, c_s539_030, c_s539_040, c_s539_070, c_s539_081, c_s539_090, c_s539_100, c_s539_110, c_s539_120, c_s539_130, c_s539_140, c_s539_150, c_s539_160, c_s539_170, c_s539_180, c_s539_190, c_s539_200, c_s539_210, c_s539_220, c_s539_230, c_s539_240, c_s539_300, c_s539_310, c_s539_320, c_s539_330, c_s539_340, c_s539_350, c_s539_360]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s539_005, c_s539_010, c_s539_015, c_s539_021, c_s539_030, c_s539_040, c_s539_070, c_s539_081, c_s539_090, c_s539_100, c_s539_110, c_s539_120, c_s539_130, c_s539_140, c_s539_150, c_s539_160, c_s539_170, c_s539_180, c_s539_190, c_s539_200, c_s539_210, c_s539_220, c_s539_230, c_s539_240, c_s539_300, c_s539_310, c_s539_320, c_s539_330, c_s539_340, c_s539_350, c_s539_360].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T539.N0
