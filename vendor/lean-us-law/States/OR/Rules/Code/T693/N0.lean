import UsLaw.Kernel.Norm
import States.OR.Code.T693.S0

namespace States.OR.Rules.Code.T693.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T693.«s693.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T693.«s693.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T693.«s693.025»
noncomputable abbrev x3 : Sec := States.OR.Code.T693.«s693.030»
noncomputable abbrev x4 : Sec := States.OR.Code.T693.«s693.040»
noncomputable abbrev x5 : Sec := States.OR.Code.T693.«s693.060»
noncomputable abbrev x6 : Sec := States.OR.Code.T693.«s693.070»
noncomputable abbrev x7 : Sec := States.OR.Code.T693.«s693.095»
noncomputable abbrev x8 : Sec := States.OR.Code.T693.«s693.103»
noncomputable abbrev x9 : Sec := States.OR.Code.T693.«s693.105»
noncomputable abbrev x10 : Sec := States.OR.Code.T693.«s693.111»
noncomputable abbrev x11 : Sec := States.OR.Code.T693.«s693.115»
noncomputable abbrev x12 : Sec := States.OR.Code.T693.«s693.120»
noncomputable abbrev x13 : Sec := States.OR.Code.T693.«s693.125»
noncomputable abbrev x14 : Sec := States.OR.Code.T693.«s693.135»
noncomputable abbrev x15 : Sec := States.OR.Code.T693.«s693.165»
noncomputable abbrev x16 : Sec := States.OR.Code.T693.«s693.180»
noncomputable abbrev x17 : Sec := States.OR.Code.T693.«s693.992»
noncomputable abbrev x18 : Sec := States.OR.Code.T693.«s693.994»

noncomputable def c_s693_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Apprentice plumber", "ORS apprentice employed by plumbing contractor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Board", "State Plumbing Board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "Journeyman plumber", "person holding valid journeyman plumber license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "Licensed plumbing contractor", "person licensed under ORS 447.010-447.156", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.definition, "Plumbing", "meaning given in ORS 447.010", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s693_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.exemption, "property owner", "chapter rules for work on owned building", [], ["subsection (2)", "i:complies with rules"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.exemption, "pump worker", "chapter rules for residential pump equipment", [], ["subsection (2)", "a:<= 7.5 horsepower"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/c", some 3⟩, [⟨.exemption, "drain installer", "chapter rules for unconnected exterior storm drains", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/d", some 4⟩, [⟨.exemption, "utility worker", "chapter rules for showerhead or aerator installation", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/e", some 5⟩, [⟨.exemption, "residential property owner or operator", "chapter rules for repairing existing plumbing", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/e/A", some 6⟩, [⟨.definition, "Repair", "restoring existing plumbing to safe operating condition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/e/B", some 7⟩, [⟨.definition, "Regular employee", "person completing required withholding or exemption statement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/f", some 8⟩, [⟨.exemption, "person", "chapter rules for exempt structure plumbing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/g", some 9⟩, [⟨.exemption, "person", "chapter rules for recreational vehicle plumbing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 10⟩, [⟨.prohibition, "person not journeyman or apprentice", "install, remodel or alter commercial plumbing", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "install, remodel or alter", "concealed plumbing changes or system configuration change", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 11⟩, [⟨.effect, "ORS 693.020", "applies to persons including public entities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 12⟩, [⟨.effect, "plumbing inspection requirements", "apply to persons under section", [], ["subsection (1)(d)"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s693_025 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "utility, provider or supplier", "furnish evidence of liability insurance to DCBS", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.duty, "utility contractor", "furnish evidence of liability insurance to DCBS", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.effect, "liability insurance amount", "minimum $25,000 bodily injury, $25,000 property damage", [], [], "", ">=$25,000 each", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 5⟩, [⟨.prohibition, "showerhead or aerator installer", "perform additional plumbing service without license", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "unlicensed installer", "civil penalty under ORS 693.992", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 6⟩, [⟨.duty, "utility, provider or supplier", "include license restriction clause in contracts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 5, some 6]⟩

noncomputable def c_s693_030 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.prohibition, "person", "engage in trade without journeyman license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [], true⟩,
    ⟨⟨x3, "2/a", some 2⟩, [⟨.prohibition, "licensed plumbing contractor", "permit unlicensed person as journeyman plumber", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 3⟩, [⟨.prohibition, "licensed plumbing contractor", "permit unqualified person as apprentice plumber", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/c", some 4⟩, [⟨.prohibition, "licensed plumbing contractor", "employ apprentice represented as journeyman plumber", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/d", some 5⟩, [⟨.prohibition, "licensed plumbing contractor", "charge journeyman wage for apprentice services", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s693_040 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.permission, "apprentice plumber", "work under journeyman plumber supervision", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s693_060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.duty, "State Plumbing Board", "issue license to qualifying applicant", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1", some 0⟩, [⟨.procedure, "applicant", "demonstrate fitness by examination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.procedure, "applicant", "comply with board rules under ORS 455.117", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.procedure, "applicant", "pay applicable application fee under ORS 693.135", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s693_070 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], true⟩,
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "license", "bear date of issue and expiration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "license", "bear assigned identification number", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s693_095 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.power, "State Plumbing Board", "adopt rules for supervising plumber licenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1", some 0⟩, [⟨.procedure, "journeyman plumber", "demonstrate supervisory and legal competency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.procedure, "journeyman plumber", "comply with board rules under ORS 455.117", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.procedure, "journeyman plumber", "pay applicable application fee under ORS 693.135", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s693_103 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [⟨.permission, "State Plumbing Board", "license limited specialty plumbers", ["demonstrates competency in specialty laws"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.permission, "State Plumbing Board", "license limited specialty plumbers", ["pays journeyman application fee"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 3⟩, [⟨.right, "limited specialty plumber licensee", "perform work in specific plumbing branch", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/a", some 5⟩, [⟨.duty, "State Plumbing Board", "establish limited water heater specialty license", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/b", some 6⟩, [⟨.duty, "State Plumbing Board", "include testing and training requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/c", some 7⟩, [⟨.effect, "subsection (3)", "does not affect water system connections", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 7]⟩

noncomputable def c_s693_105 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.procedure, "State Plumbing Board", "accord hearing under ORS chapter 183", ["proposing license refusal revocation suspension"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.procedure, "State Plumbing Board", "rules hearings orders review under ORS 183", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.procedure, "administrative law judge", "conduct hearings under section", [], [], "", "", "Office of Administrative Hearings", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s693_111 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.duty, "State Plumbing Board", "establish solar installer license by rule", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Plumbing Board", "impose fees for installer licenses", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s693_115 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.establishment, "State Plumbing Board", "established in DCBS with seven members", [], [], "", "7 members", "", [], ""⟩,
        ⟨.power, "Governor", "appoint board members with Senate confirmation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [], true⟩,
    ⟨⟨x11, "2/a", some 2⟩, [⟨.effect, "one board member", "journeyman plumber with 10+ years experience", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/b", some 3⟩, [⟨.effect, "one board member", "licensed plumbing contractor", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/c", some 4⟩, [⟨.effect, "one board member", "local plumbing inspector journeyman plumber", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/d", some 5⟩, [⟨.effect, "one board member", "registered professional mechanical engineer", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/e", some 6⟩, [⟨.effect, "one board member", "officer or employee of OHA", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/f", some 7⟩, [⟨.effect, "one board member", "plumbing equipment supplier or building official", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/g", some 8⟩, [⟨.effect, "one board member", "member of general public", [], [], "", "1 member", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 9⟩, [⟨.effect, "member term", "four years at pleasure of Governor", [], [], "", "4 years", "", [], ""⟩,
        ⟨.duty, "Governor", "appoint successor before term expires", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "member", "appointment to over two full terms", [], [], "", "2 full terms", "", [], ""⟩,
        ⟨.duty, "Governor", "appoint successor for unexpired term vacancy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 10⟩, [⟨.right, "board member", "receive compensation and expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s693_120 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.duty, "State Plumbing Board", "examine journeyman plumber license applicants", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Plumbing Board", "conduct examination in written form", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s693_125 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "State Plumbing Board", "select chairperson and vice chairperson", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.effect, "majority of members", "constitutes quorum for business", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s693_135 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.duty, "State Plumbing Board", "adopt rules establishing fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1", some 0⟩, [⟨.effect, "journeyman plumber application fee", "maximum $100", [], [], "", "max $100", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.effect, "journeyman plumber renewal fee", "maximum $50 per year", [], [], "", "max $50 per year", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.effect, "plumbing contractor application fee", "maximum $150", [], [], "", "max $150", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 3⟩, [⟨.effect, "plumbing contractor renewal fee", "maximum $150 per year", [], [], "", "max $150 per year", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5", some 4⟩, [⟨.effect, "supervising plumber application fee", "maximum $50", [], [], "", "max $50", "", [], ""⟩], true⟩,
    ⟨⟨x14, "6", some 5⟩, [⟨.effect, "supervising plumber renewal fee", "maximum $50 per year", [], [], "", "max $50 per year", "", [], ""⟩], true⟩,
    ⟨⟨x14, "7", some 6⟩, [⟨.effect, "continuing education renewal fee", "maximum $25 per year", [], [], "", "max $25 per year", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s693_165 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.duty, "DCBS or board", "pay receipts into Consumer Fund", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Consumer and Business Fund", "used only for designated plumbing administration", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s693_180 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.prohibition, "unlicensed plumbing service provider", "bring court action to recover fees", [], ["valid journeyman or apprentice"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1", some 0⟩, [], true⟩,
    ⟨⟨x16, "2", some 1⟩, [], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s693_992 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.power, "State Plumbing Board", "impose civil penalty for chapter violation", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "State Plumbing Board", "impose civil penalty under ORS 455.895", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s693_994 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.power, "State Plumbing Board", "impose civil penalty for specified violations", [], [], "", "max $5,000", "", [], ""⟩,
        ⟨.procedure, "State Plumbing Board", "impose civil penalties under ORS 183", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s693_010, c_s693_020, c_s693_025, c_s693_030, c_s693_040, c_s693_060, c_s693_070, c_s693_095, c_s693_103, c_s693_105, c_s693_111, c_s693_115, c_s693_120, c_s693_125, c_s693_135, c_s693_165, c_s693_180, c_s693_992, c_s693_994]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s693_010, c_s693_020, c_s693_025, c_s693_030, c_s693_040, c_s693_060, c_s693_070, c_s693_095, c_s693_103, c_s693_105, c_s693_111, c_s693_115, c_s693_120, c_s693_125, c_s693_135, c_s693_165, c_s693_180, c_s693_992, c_s693_994].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T693.N0
