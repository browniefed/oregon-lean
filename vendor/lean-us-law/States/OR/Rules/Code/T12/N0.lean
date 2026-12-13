import UsLaw.Kernel.Norm
import States.OR.Code.T12.S0

namespace States.OR.Rules.Code.T12.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T12.«s12.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T12.«s12.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T12.«s12.040»
noncomputable abbrev x3 : Sec := States.OR.Code.T12.«s12.050»
noncomputable abbrev x4 : Sec := States.OR.Code.T12.«s12.060»
noncomputable abbrev x5 : Sec := States.OR.Code.T12.«s12.070»
noncomputable abbrev x6 : Sec := States.OR.Code.T12.«s12.080»
noncomputable abbrev x7 : Sec := States.OR.Code.T12.«s12.085»
noncomputable abbrev x8 : Sec := States.OR.Code.T12.«s12.090»
noncomputable abbrev x9 : Sec := States.OR.Code.T12.«s12.100»
noncomputable abbrev x10 : Sec := States.OR.Code.T12.«s12.110»
noncomputable abbrev x11 : Sec := States.OR.Code.T12.«s12.115»
noncomputable abbrev x12 : Sec := States.OR.Code.T12.«s12.117»
noncomputable abbrev x13 : Sec := States.OR.Code.T12.«s12.118»
noncomputable abbrev x14 : Sec := States.OR.Code.T12.«s12.120»
noncomputable abbrev x15 : Sec := States.OR.Code.T12.«s12.125»
noncomputable abbrev x16 : Sec := States.OR.Code.T12.«s12.130»
noncomputable abbrev x17 : Sec := States.OR.Code.T12.«s12.132»
noncomputable abbrev x18 : Sec := States.OR.Code.T12.«s12.135»
noncomputable abbrev x19 : Sec := States.OR.Code.T12.«s12.137»
noncomputable abbrev x20 : Sec := States.OR.Code.T12.«s12.140»
noncomputable abbrev x21 : Sec := States.OR.Code.T12.«s12.150»
noncomputable abbrev x22 : Sec := States.OR.Code.T12.«s12.155»
noncomputable abbrev x23 : Sec := States.OR.Code.T12.«s12.160»
noncomputable abbrev x24 : Sec := States.OR.Code.T12.«s12.170»
noncomputable abbrev x25 : Sec := States.OR.Code.T12.«s12.180»
noncomputable abbrev x26 : Sec := States.OR.Code.T12.«s12.190»
noncomputable abbrev x27 : Sec := States.OR.Code.T12.«s12.195»
noncomputable abbrev x28 : Sec := States.OR.Code.T12.«s12.200»
noncomputable abbrev x29 : Sec := States.OR.Code.T12.«s12.210»
noncomputable abbrev x30 : Sec := States.OR.Code.T12.«s12.220»
noncomputable abbrev x31 : Sec := States.OR.Code.T12.«s12.230»
noncomputable abbrev x32 : Sec := States.OR.Code.T12.«s12.240»
noncomputable abbrev x33 : Sec := States.OR.Code.T12.«s12.250»
noncomputable abbrev x34 : Sec := States.OR.Code.T12.«s12.270»
noncomputable abbrev x35 : Sec := States.OR.Code.T12.«s12.272»
noncomputable abbrev x36 : Sec := States.OR.Code.T12.«s12.274»
noncomputable abbrev x37 : Sec := States.OR.Code.T12.«s12.276»
noncomputable abbrev x38 : Sec := States.OR.Code.T12.«s12.278»
noncomputable abbrev x39 : Sec := States.OR.Code.T12.«s12.280»
noncomputable abbrev x40 : Sec := States.OR.Code.T12.«s12.282»
noncomputable abbrev x41 : Sec := States.OR.Code.T12.«s12.410»
noncomputable abbrev x42 : Sec := States.OR.Code.T12.«s12.420»
noncomputable abbrev x43 : Sec := States.OR.Code.T12.«s12.430»
noncomputable abbrev x44 : Sec := States.OR.Code.T12.«s12.440»
noncomputable abbrev x45 : Sec := States.OR.Code.T12.«s12.450»
noncomputable abbrev x46 : Sec := States.OR.Code.T12.«s12.460»
noncomputable abbrev x47 : Sec := States.OR.Code.T12.«s12.470»
noncomputable abbrev x48 : Sec := States.OR.Code.T12.«s12.480»

noncomputable def c_s12_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.prohibition, "plaintiff", "commence action after statutory limitation period", [], ["different limitation prescribed by statute"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s12_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.effect, "action", "deemed commenced when complaint filed and served", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.effect, "action", "deemed commenced on complaint filing date", ["service occurs within 60 days"], [], "60 days after complaint filed", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s12_040 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "plaintiff", "commence suit within limitation for actions", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "real property interest suit", "subject to possession recovery action limitations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.prohibition, "plaintiff", "maintain patent suit after 10 years", [], ["commenced within 10 years of patent", "a:10 years"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.exemption, "equitable owner in possession", "defending possession not barred by section", [], [], "", "", "", [], ""⟩,
        ⟨.right, "equitable owner in possession", "plead equitable defense or seek injunction", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "right to defend possession", "not barred while possession action unbarred", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.effect, "suit on promise, fraud, mistake", "limitation commences upon promise or discovery", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s12_050 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.duty, "plaintiff", "commence real property action within 10 years", [], [], "within 10 years", "", "", [], ""⟩,
        ⟨.prohibition, "court", "maintain action without plaintiff possession within 10-years", [], [], "", "10 years", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s12_060 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.effect, "real property sales contract", "ceases being encumbrance after five years", [], ["enforcement action filed within 5 years", "a:5 years"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.effect, "installment sales contract", "matures when final minimum payment due", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s12_070 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "plaintiff", "commence action on judgment within 10 years", [], [], "within 10 years", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "plaintiff", "commence action on sealed instrument within 10-years", [], [], "within 10 years; i:entered before August 13, 1965", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s12_080 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "plaintiff", "commence contract action within six years", [], [], "within 6 years; u:ORS 12.070, 12.110, 12.135, 72.7250", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "plaintiff", "commence statutory liability action within six years", [], [], "within 6 years; u:penalty, forfeiture, ORS 12.110", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.duty, "plaintiff", "commence real property interference action within 6-years", [], [], "within 6 years; u:ORS 12.050, 12.060, 12.135, 12.137, 273.241", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [⟨.duty, "plaintiff", "commence personal property action within six years", [], [], "within 6 years; u:action mentioned in ORS 12.137", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s12_085 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "party", "commence proceedings against garnishee within one year", [], ["subsection (2)"], "within 1 year after delivery", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.duty, "party", "commence proceedings against garnishee within one year", ["writ delivered to personal representative"], [], "within 1 year after final distribution", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s12_090 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.effect, "action to recover account balance", "accrues from last charge or payment", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "interest, financing or carrying charges", "not deemed a charge", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s12_100 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "party", "commence action against sheriff or constable", [], ["action for an escape"], "within three years", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.duty, "party", "commence action for penalty or forfeiture", [], ["actions mentioned in ORS 12.110"], "within three years", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s12_110 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "party", "commence tort or injury action", [], [], "within two years", "", "", [], ""⟩,
        ⟨.effect, "action based on fraud or deceit", "limitation commences upon discovery", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.duty, "party", "commence statutory forfeiture or penalty action", [], [], "within two years", "", "to state or county", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.duty, "party", "commence action for overtime or premium", [], [], "within two years", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 3⟩, [⟨.duty, "party", "commence medical injury action within two years", [], [], "within 2 years from discovery", "", "", [], ""⟩,
        ⟨.duty, "party", "commence medical injury action within five years", [], [], "within 5 years from treatment; within 2 years after fraud discovery", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5", some 4⟩, [], true⟩,
    ⟨⟨x10, "5/a", some 5⟩, [⟨.duty, "party", "commence nuclear incident injury action", [], [], "within 2 years of discovering connection", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5/b", some 6⟩, [⟨.duty, "party", "commence nuclear incident injury action", [], [], "within 2 years of substantial change", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s12_115 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.prohibition, "party", "commence action for negligent injury", [], [], "more than 10 years after act", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.effect, "this section", "does not extend any limitation period", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s12_117 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [⟨.duty, "party", "commence child abuse action", [], [], "before age 40 or 5 years", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [⟨.permission, "party", "commence child sexual abuse action at anytime", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 3⟩, [], true⟩,
    ⟨⟨x12, "2/a", some 4⟩, [], true⟩,
    ⟨⟨x12, "2/a/A", some 5⟩, [⟨.definition, "child abuse", "adult conduct causing child physical injury", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/a/B", some 6⟩, [⟨.definition, "child abuse", "adult conduct causing child mental impairment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/b", some 7⟩, [], true⟩,
    ⟨⟨x12, "2/b/A", some 8⟩, [⟨.definition, "child sexual abuse", "rape of a child", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/b/B", some 9⟩, [⟨.definition, "child sexual abuse", "sexual abuse of a child", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/b/C", some 10⟩, [], true⟩,
    ⟨⟨x12, "2/b/C/i", some 11⟩, [⟨.definition, "child sexual abuse", "sexual exploitation depicting sexual conduct", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2/b/C/ii", some 12⟩, [⟨.definition, "child sexual abuse", "involving child in prostitution or commercial solicitation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 13⟩, [⟨.effect, "this section", "does not create or enlarge cause", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s12_118 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.permission, "party", "commence adult sexual assault action anytime", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [], true⟩,
    ⟨⟨x13, "2/a", some 2⟩, [⟨.definition, "sexual assault", "rape, sodomy, unlawful penetration or incest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b", some 3⟩, [⟨.definition, "sexual assault", "sexual abuse under ORS chapter 163", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/c", some 4⟩, [⟨.definition, "sexual assault", "sexual exploitation including trafficking or servitude", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 5⟩, [⟨.effect, "this section", "does not create or enlarge cause", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s12_120 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "party", "commence action for prisoner escape", [], [], "within one year", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.duty, "party", "commence action for libel or slander", [], [], "within one year", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s12_125 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.duty, "party", "commence rental agreement action within year", [], [], "within one year", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s12_130 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.duty, "party", "commence penalty action within one year", [], [], "within 1 year after offense", "", "", [], ""⟩,
        ⟨.power, "district attorney", "commence penalty action for state", ["not commenced by private party"], [], "within two years thereafter", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s12_132 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [], true⟩,
    ⟨⟨x17, "1/a", some 1⟩, [⟨.duty, "party", "commence appraisal action within two years", [], ["subsection (2)"], "within 2 years of knowledge", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b", some 2⟩, [⟨.duty, "party", "commence appraisal action within five years", [], ["subsection (2)"], "within 5 years of completion", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 3⟩, [⟨.exemption, "action based on fraud or misrepresentation", "subsection (1)(b) does not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s12_135 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [⟨.definition, "association of unit owners", "meaning given in ORS 100.005", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [⟨.definition, "homeowners association", "meaning given in ORS 94.550", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/c", some 3⟩, [⟨.definition, "large commercial structure", "meanings given in ORS 701.005", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/d", some 4⟩, [⟨.definition, "public body", "meaning given in ORS 174.109", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x18, "1/e/A", some 6⟩, [⟨.definition, "substantial completion", "date contractee accepts improvement in writing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/e/B", some 7⟩, [⟨.definition, "substantial completion", "date public body issues certificate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/e/C", some 8⟩, [⟨.definition, "substantial completion", "date owner occupies or uses improvement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 9⟩, [], true⟩,
    ⟨⟨x18, "2/a", some 10⟩, [⟨.duty, "nonpublic plaintiff", "commence construction action within applicable limitation", [], [], "applicable limitation period", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/b", some 11⟩, [⟨.duty, "nonpublic plaintiff", "commence small structure construction action", [], [], "within 10 years after completion", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/c", some 12⟩, [⟨.duty, "nonpublic plaintiff", "commence large commercial structure action", [], [], "within 6 years after completion", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 13⟩, [⟨.duty, "public body", "commence construction action within 10 years", [], [], "within 10 years after completion", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 14⟩, [], true⟩,
    ⟨⟨x18, "4/a", some 15⟩, [⟨.duty, "homeowners or unit owners association", "commence construction tort action within seven", [], [], "within 7 years after completion", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/b", some 16⟩, [⟨.duty, "homeowners or unit owners association", "commence construction tort action within year", ["defect discovered between 6 and 7"], [], "1 year after discovery", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5/a", some 18⟩, [], true⟩,
    ⟨⟨x18, "5/a/A", some 19⟩, [⟨.duty, "party or public body", "commence design professional action within two", [], [], "within 2 years from discovery", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5/a/B", some 20⟩, [⟨.duty, "party or public body", "commence design professional small structure action", [], [], "within 10 years after completion", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5/a/C", some 21⟩, [⟨.duty, "party or public body", "commence design professional large structure action", [], [], "within 6 years after completion", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5/b", some 22⟩, [⟨.effect, "subsection (5)", "applies to any person or body", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "6", some 23⟩, [⟨.effect, "improvement to real property", "abandoned on date under ORS 87.045", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "7", some 24⟩, [], true⟩,
    ⟨⟨x18, "7/a", some 25⟩, [⟨.effect, "this section", "applies to actions against manufactured dwelling sellers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "7/b", some 26⟩, [⟨.exemption, "person in possession and control", "this section does not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26]⟩

noncomputable def c_s12_137 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], true⟩,
    ⟨⟨x19, "1/a", some 1⟩, [⟨.duty, "party", "commence nuclear property damage action", [], [], "within 2 years of discovering connection", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b", some 2⟩, [⟨.duty, "party", "commence nuclear property damage action", [], [], "within 2 years of substantial change", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 3⟩, [⟨.definition, "nuclear incident", "meaning given in 42 U.S.C. 2014(q)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 4⟩, [⟨.prohibition, "party", "commence nuclear action after 30 years", [], [], "more than 30 years from incident", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s12_140 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.duty, "party", "commence action not otherwise provided for", [], [], "within 10 years", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s12_150 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.permission, "party", "commence action after return or concealment ends", ["defendant absent or concealed when accrued"], [], "", "", "", [], ""⟩,
        ⟨.effect, "time of absence or concealment", "not part of limitation period", ["defendant departs, resides out, or conceals"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s12_155 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.effect, "advance payment", "does not suspend limitation period", ["written notice given within 30 days"], [], "", "", "", [], ""⟩,
        ⟨.power, "Director of DCBS", "prescribe form of advance payment notice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.effect, "unnotified time after advance payment", "excluded from limitation period", ["notice required by subsection (1) omitted"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s12_160 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.effect, "statute of limitation", "tolled while person is under 18", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.prohibition, "court", "extend limitation more than five years", [], [], "", "5 years or 1 year after 18", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 2⟩, [⟨.effect, "statute of limitation", "tolled during disabling mental condition", [], ["subsection (4)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 3⟩, [⟨.prohibition, "court", "extend limitation more than five years", [], [], "", "5 years or 1 year after capacity", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5", some 4⟩, [⟨.effect, "medical expense action of parent", "tolled for same period as child", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s12_170 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.prohibition, "person", "use disability unless existing when accrued", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s12_180 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.effect, "statute of limitation", "attaches only after all coexisting disabilities removed", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s12_190 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.permission, "personal representative", "commence action after expiration within one year", ["person entitled to bring action dies"], [], "within 1 year after death", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/a", some 2⟩, [⟨.permission, "plaintiff", "commence action against personal representative", ["person liable dies before expiration"], [], "within 1 year after death", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/b", some 3⟩, [⟨.right, "party", "amend complaint to substitute personal representative", ["defendant dies within specified window"], [], "within 90 days after filing", "", "", [], ""⟩,
        ⟨.effect, "amendment under paragraph (b)", "relates back to filing date", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3]⟩

noncomputable def c_s12_195 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.duty, "person", "commence action within 180 days or statute", ["attorney died during agreed representation"], [], "within 180 days after attorney death", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1", some 0⟩, [], true⟩,
    ⟨⟨x27, "2", some 1⟩, [], true⟩,
    ⟨⟨x27, "3", some 2⟩, [], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s12_200 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.effect, "continuance of war", "excluded from limitation period for noncitizen", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s12_210 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.effect, "continuance of injunction or prohibition", "excluded from limitation period", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s12_220 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.permission, "plaintiff", "commence new action on same claim", ["prior action dismissed without merits determination", "defendant had notice within 60 days"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.effect, "new action under subsection (1)", "not subject to statute of limitations dismissal", ["commenced within 180 days of judgment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 2⟩, [⟨.prohibition, "plaintiff", "commence new action more than once", [], [], "", "1 time", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4", some 3⟩, [⟨.effect, "original defenses", "available in new action under this section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s12_230 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.effect, "acknowledgment or promise", "insufficient without writing signed by party", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "this section", "does not alter effect of payment", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s12_240 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.effect, "limitation on existing contract obligation", "commences from last payment made", ["payment made after becoming due"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s12_250 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [⟨.exemption, "actions by state, county or public corporation", "limitations in chapter do not apply", [], ["otherwise made applicable"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s12_270 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [⟨.effect, "boundary proceeding of governmental subdivision", "conclusively presumed valid one year after effective", [], [], "1 year after effective date", "", "", [], ""⟩,
        ⟨.prohibition, "any person", "commence direct or collateral attack on action", [], [], "after one year", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "1", some 0⟩, [], true⟩,
    ⟨⟨x34, "2", some 1⟩, [], true⟩,
    ⟨⟨x34, "3", some 2⟩, [], true⟩,
    ⟨⟨x34, "4", some 3⟩, [], true⟩,
    ⟨⟨x34, "5", some 4⟩, [], true⟩,
    ⟨⟨x34, "6", some 5⟩, [], true⟩,
    ⟨⟨x34, "7", some 6⟩, [], true⟩,
    ⟨⟨x34, "8", some 7⟩, [], true⟩,
    ⟨⟨x34, "9", some 8⟩, [], true⟩,
    ⟨⟨x34, "10", some 9⟩, [], true⟩,
    ⟨⟨x34, "11", some 10⟩, [], true⟩,
    ⟨⟨x34, "12", some 11⟩, [], true⟩,
    ⟨⟨x34, "13", some 12⟩, [], true⟩,
    ⟨⟨x34, "14", some 13⟩, [], true⟩,
    ⟨⟨x34, "15", some 14⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s12_272 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [⟨.prohibition, "person", "commence pesticide action without timely report", [], ["report filed and delivered per ORS 634.172"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/a", some 1⟩, [⟨.procedure, "person commencing action", "deliver report copy to responsible landowner or operator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/b", some 2⟩, [⟨.procedure, "person commencing action", "deliver report copy to person pesticide applied for", [], ["person applied for commences action"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 3⟩, [], true⟩,
    ⟨⟨x35, "2/a", some 4⟩, [⟨.definition, "Landowner", "county-recorded owner or contract purchaser of land", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2/b", some 5⟩, [⟨.definition, "Pesticide operator", "meaning given in ORS 634.006", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s12_274 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.duty, "plaintiff", "commence action against trustee within six years", [], [], "within 6 years of discovery", "", "", [], ""⟩,
        ⟨.prohibition, "plaintiff", "commence action after 10 years or 2 years", [], [], "10 years from act or 2 years post-account", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s12_276 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [⟨.duty, "plaintiff", "commence breast implant action within two years", [], [], "within 2 years of required discoveries", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x37, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x37, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x37, "2", some 4⟩, [⟨.exemption, "breast implant action", "exempt from other limitation or repose statutes", [], ["subsections (3) and (4)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "3", some 5⟩, [⟨.effect, "action against physician or facility", "remains subject to specified limitation statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "4", some 6⟩, [⟨.effect, "action against component or raw material supplier", "remains subject to specified limitation statutes", ["supplier met non-manufacturing conditions"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "4/a", some 7⟩, [⟨.effect, "component supplier", "did not manufacture breast implants", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "4/b", some 8⟩, [⟨.effect, "component supplier", "had no ownership relation to manufacturer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "5", some 9⟩, [⟨.duty, "plaintiff", "commence wrongful death action within two years", [], [], "within 2 years of earliest discovery", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "5/a", some 10⟩, [⟨.effect, "decedent", "discovery triggers wrongful death limitation period", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "5/b", some 11⟩, [⟨.effect, "personal representative for decedent", "discovery triggers wrongful death limitation period", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "5/c", some 12⟩, [⟨.effect, "beneficiary of action", "discovery triggers wrongful death limitation period", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s12_278 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [⟨.duty, "plaintiff", "commence sidesaddle gas tank injury action", [], [], "not later than two years after injury", "", "", [], ""⟩,
        ⟨.duty, "plaintiff", "commence sidesaddle gas tank death action", [], [], "not later than three years after death", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [⟨.exemption, "sidesaddle gas tank fire action", "exempt from other limitation or repose statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3", some 2⟩, [⟨.definition, "sidesaddle gas tank", "gas tank mounted outside pickup truck frame", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s12_280 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "", none⟩, [⟨.duty, "plaintiff", "commence land surveying action within two years", [], [], "within 2 years of discovery", "", "", [], ""⟩,
        ⟨.prohibition, "plaintiff", "commence action after 10 years", [], [], "10 years from map filing or work completion", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s12_282 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "1", some 0⟩, [⟨.duty, "plaintiff", "commence extendable equipment injury action", [], [], "within 2 years after injury occurs", "", "", [], ""⟩,
        ⟨.duty, "plaintiff", "commence extendable equipment death action", [], [], "within 3 years after death", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "2", some 1⟩, [⟨.exemption, "extendable equipment line contact action", "exempt from other limitation or repose statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "3", some 2⟩, [⟨.definition, "extendable equipment", "cranes, booms, or vehicles reaching power lines", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s12_410 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "", none⟩, [], true⟩,
    ⟨⟨x41, "1", some 0⟩, [⟨.definition, "Claim", "right of action asserted in civil action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2", some 1⟩, [⟨.definition, "State", "state, territory, Puerto Rico, or foreign country", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s12_420 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "", none⟩, [⟨.purpose, "ORS 12.410 to 12.480", "make uniform the law among enacting states", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s12_430 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "1", some 0⟩, [], true⟩,
    ⟨⟨x43, "1/a", some 1⟩, [⟨.effect, "limitation period of other state", "applies when claim substantively based on it", [], ["ORS 12.450"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "1/b", some 2⟩, [⟨.effect, "limitation period chosen by conflict rules", "applies when claim based on multiple states", [], ["ORS 12.450"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2", some 3⟩, [⟨.effect, "limitation period of this state", "applies to all other claims", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s12_440 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "", none⟩, [⟨.effect, "other state tolling and accrual rules", "apply in computing limitation period", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "court", "apply other state conflict of laws rules", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s12_450 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "", none⟩, [⟨.effect, "limitation period of this state", "applies if other state period unfair", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s12_460 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "", none⟩, [], true⟩,
    ⟨⟨x46, "1", some 0⟩, [⟨.effect, "ORS 12.410 to 12.480", "apply to claims accruing after January 1, 1988", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2", some 1⟩, [⟨.effect, "ORS 12.410 to 12.480", "apply to claims asserted after specified time", [], ["does not revive previously barred claim"], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s12_470 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "", none⟩, [⟨.effect, "provisions of ORS 12.410 to 12.480", "are severable upon invalidity", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s12_480 : Coverage :=
  ⟨x48, [
    ⟨⟨x48, "", none⟩, [⟨.definition, "Uniform Conflict of Laws-Limitations Act", "citation for ORS 12.410 to 12.480", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s12_010, c_s12_020, c_s12_040, c_s12_050, c_s12_060, c_s12_070, c_s12_080, c_s12_085, c_s12_090, c_s12_100, c_s12_110, c_s12_115, c_s12_117, c_s12_118, c_s12_120, c_s12_125, c_s12_130, c_s12_132, c_s12_135, c_s12_137, c_s12_140, c_s12_150, c_s12_155, c_s12_160, c_s12_170, c_s12_180, c_s12_190, c_s12_195, c_s12_200, c_s12_210, c_s12_220, c_s12_230, c_s12_240, c_s12_250, c_s12_270, c_s12_272, c_s12_274, c_s12_276, c_s12_278, c_s12_280, c_s12_282, c_s12_410, c_s12_420, c_s12_430, c_s12_440, c_s12_450, c_s12_460, c_s12_470, c_s12_480]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s12_010, c_s12_020, c_s12_040, c_s12_050, c_s12_060, c_s12_070, c_s12_080, c_s12_085, c_s12_090, c_s12_100, c_s12_110, c_s12_115, c_s12_117, c_s12_118, c_s12_120, c_s12_125, c_s12_130, c_s12_132, c_s12_135, c_s12_137, c_s12_140, c_s12_150, c_s12_155, c_s12_160, c_s12_170, c_s12_180, c_s12_190, c_s12_195, c_s12_200, c_s12_210, c_s12_220, c_s12_230, c_s12_240, c_s12_250, c_s12_270, c_s12_272, c_s12_274, c_s12_276, c_s12_278, c_s12_280, c_s12_282, c_s12_410, c_s12_420, c_s12_430, c_s12_440, c_s12_450, c_s12_460, c_s12_470, c_s12_480].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T12.N0
