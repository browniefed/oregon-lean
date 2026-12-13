import UsLaw.Kernel.Norm
import States.OR.Code.T647.S0

namespace States.OR.Rules.Code.T647.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T647.«s647.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T647.«s647.009»
noncomputable abbrev x2 : Sec := States.OR.Code.T647.«s647.015»
noncomputable abbrev x3 : Sec := States.OR.Code.T647.«s647.017»
noncomputable abbrev x4 : Sec := States.OR.Code.T647.«s647.024»
noncomputable abbrev x5 : Sec := States.OR.Code.T647.«s647.029»
noncomputable abbrev x6 : Sec := States.OR.Code.T647.«s647.035»
noncomputable abbrev x7 : Sec := States.OR.Code.T647.«s647.045»
noncomputable abbrev x8 : Sec := States.OR.Code.T647.«s647.055»
noncomputable abbrev x9 : Sec := States.OR.Code.T647.«s647.065»
noncomputable abbrev x10 : Sec := States.OR.Code.T647.«s647.075»
noncomputable abbrev x11 : Sec := States.OR.Code.T647.«s647.077»
noncomputable abbrev x12 : Sec := States.OR.Code.T647.«s647.085»
noncomputable abbrev x13 : Sec := States.OR.Code.T647.«s647.095»
noncomputable abbrev x14 : Sec := States.OR.Code.T647.«s647.105»
noncomputable abbrev x15 : Sec := States.OR.Code.T647.«s647.107»
noncomputable abbrev x16 : Sec := States.OR.Code.T647.«s647.111»
noncomputable abbrev x17 : Sec := States.OR.Code.T647.«s647.115»
noncomputable abbrev x18 : Sec := States.OR.Code.T647.«s647.135»
noncomputable abbrev x19 : Sec := States.OR.Code.T647.«s647.140»
noncomputable abbrev x20 : Sec := States.OR.Code.T647.«s647.145»
noncomputable abbrev x21 : Sec := States.OR.Code.T647.«s647.150»
noncomputable abbrev x22 : Sec := States.OR.Code.T647.«s647.155»
noncomputable abbrev x23 : Sec := States.OR.Code.T647.«s647.700»
noncomputable abbrev x24 : Sec := States.OR.Code.T647.«s647.705»
noncomputable abbrev x25 : Sec := States.OR.Code.T647.«s647.708»
noncomputable abbrev x26 : Sec := States.OR.Code.T647.«s647.710»
noncomputable abbrev x27 : Sec := States.OR.Code.T647.«s647.715»
noncomputable abbrev x28 : Sec := States.OR.Code.T647.«s647.720»
noncomputable abbrev x29 : Sec := States.OR.Code.T647.«s647.725»
noncomputable abbrev x30 : Sec := States.OR.Code.T647.«s647.728»
noncomputable abbrev x31 : Sec := States.OR.Code.T647.«s647.730»

noncomputable def c_s647_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Applicant", "person filing application to register mark", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "Dilution", "association arising from similarity to famous mark", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/a", some 2⟩, [⟨.effect, "Dilution", "includes impairment of distinctiveness by blurring", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b", some 3⟩, [⟨.effect, "Dilution", "includes harm to reputation by tarnishment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 4⟩, [⟨.definition, "Mark", "trademark or service mark registerable under chapter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 5⟩, [⟨.definition, "Person", "entity capable of suing or being sued", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 6⟩, [⟨.definition, "Registrant", "person issued registration of mark under chapter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 7⟩, [], true⟩,
    ⟨⟨x0, "6/a", some 8⟩, [⟨.definition, "Retail value", "regular selling price of finished product", [], [], "", "", "counterfeit components", [], ""⟩], true⟩,
    ⟨⟨x0, "6/b", some 9⟩, [⟨.definition, "Retail value", "regular selling price of item or service", [], [], "", "", "other counterfeit items or services", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 10⟩, [⟨.definition, "Service mark", "symbol identifying services and indicating source", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8", some 11⟩, [⟨.definition, "Trademark", "symbol identifying goods and indicating source", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "9", some 12⟩, [⟨.definition, "Trade name", "name identifying person's business or vocation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "10/a", some 14⟩, [⟨.definition, "Use", "bona fide use in ordinary trade course", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "10/b", some 15⟩, [⟨.definition, "Use", "excludes use merely reserving mark right", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 14, some 15]⟩

noncomputable def c_s647_009 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.duty, "Secretary of State", "collect ORS 56.140 fees", [], [], "", "", "filings and process service", [], ""⟩,
        ⟨.power, "Secretary of State", "collect ORS 56.140 fees", [], [], "", "", "copying public record and certifying facts", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s647_015 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.permission, "person using mark", "file mark registration application", [], [], "", "", "Secretary of State", [], ""⟩], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.duty, "applicant", "set forth name and business organization details", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.duty, "applicant", "set forth goods, services, mode and class", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c", some 3⟩, [⟨.duty, "applicant", "set forth first use dates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x2, "1/d/A", some 5⟩, [⟨.duty, "applicant", "state applicant owns the mark", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/d/B", some 6⟩, [⟨.duty, "applicant", "state mark is in use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/d/C", some 7⟩, [⟨.duty, "applicant", "state no known conflicting marks exist", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 8⟩, [], true⟩,
    ⟨⟨x2, "2/a", some 9⟩, [], true⟩,
    ⟨⟨x2, "2/a/A", some 10⟩, [⟨.duty, "applicant", "provide federal application filing date and number", ["required by Secretary of State"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a/B", some 11⟩, [⟨.duty, "applicant", "provide federal application status", ["required by Secretary of State"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a/C", some 12⟩, [⟨.duty, "applicant", "provide reasons registration refused or not obtained", ["required by Secretary of State"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/b", some 13⟩, [⟨.duty, "applicant", "provide drawing of mark", ["required by Secretary of State"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 14⟩, [⟨.duty, "applicant or representative", "sign and verify application under penalty perjury", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 15⟩, [⟨.duty, "applicant", "submit one specimen of mark actually used", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s647_017 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x3, "1/a/A", some 2⟩, [⟨.effect, "mark", "is in use on goods", ["placed on goods, containers, displays, tags"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/a/B", some 3⟩, [⟨.effect, "mark", "is in use on goods", ["placed on associated documents when impractical"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 4⟩, [⟨.effect, "mark", "is in use on services", ["used or displayed selling or advertising services"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 5⟩, [], true⟩,
    ⟨⟨x3, "2/a", some 6⟩, [⟨.effect, "mark", "abandoned", ["use discontinued with intent not to resume"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 7⟩, [⟨.effect, "mark", "abandoned", ["course of conduct causes lost significance"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 8⟩, [⟨.power, "person", "register program title or character as mark", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s647_024 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.power, "Secretary of State", "establish classes of goods and services", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "conform classes to USPTO classes to extent practicable", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "classes established", "may not limit or extend rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.permission, "single application", "include any or all actually used goods", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.power, "Secretary of State", "collect fee for each included class", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s647_029 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.power, "Secretary of State", "examine application for conformity", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "Secretary of State", "not required to conduct examination or investigation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.duty, "applicant", "provide additional pertinent information requested", [], [], "", "", "", [], ""⟩,
        ⟨.power, "applicant or Secretary of State", "amend application to conform or respond", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Secretary of State", "require applicant to submit new application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.power, "Secretary of State", "require disclaimer of unregisterable component", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "applicant", "voluntarily disclaim component of mark", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "applicant disclaimer", "does not prejudice or affect trademark rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.duty, "Secretary of State", "notify applicant and provide reasons for finding", ["applicant not entitled to register"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "provide reasonable time to reply or amend", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "applicant", "continue to amend application", [], [], "until refusal order or application abandonment", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4/a", some 4⟩, [⟨.effect, "amendment period", "ends upon final order refusing registration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4/b", some 5⟩, [⟨.effect, "amendment period", "ends upon applicant abandoning application", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 6⟩, [⟨.right, "applicant", "seek writ of mandamus to compel registration", ["Secretary of State refuses registration"], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "grant writ of mandamus", ["applicant proves statements and entitlement"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "court", "assess costs or damages against Secretary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6", some 7⟩, [⟨.duty, "Secretary of State", "grant priority in order of filing", ["concurrently processing conflicting applications"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "reject subsequent applications", ["registration granted to prior application"], [], "", "", "", [], ""⟩,
        ⟨.right, "rejected applicant", "bring action to cancel granted registration", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s647_035 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [⟨.prohibition, "Secretary of State", "register immoral, deceptive, or scandalous mark", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [⟨.prohibition, "Secretary of State", "register disparaging or falsely suggestive mark", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/c", some 3⟩, [⟨.prohibition, "Secretary of State", "register flag, coat of arms, or insignia", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/d", some 4⟩, [⟨.prohibition, "Secretary of State", "register living individual's identity without consent", [], ["individual gave written consent"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/e", some 5⟩, [⟨.prohibition, "Secretary of State", "register confusingly similar mark", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/a", some 7⟩, [], true⟩,
    ⟨⟨x6, "2/a/A", some 8⟩, [⟨.prohibition, "Secretary of State", "register merely descriptive or deceptively misdescriptive mark", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/a/B", some 9⟩, [⟨.prohibition, "Secretary of State", "register primarily geographically descriptive or misdescriptive mark", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/a/C", some 10⟩, [⟨.prohibition, "Secretary of State", "register primarily merely a surname", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b", some 11⟩, [⟨.power, "Secretary of State", "register mark that has become distinctive", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Secretary of State", "accept continuous five-year use as distinctiveness proof", [], [], "", "5 years", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s647_045 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "Secretary of State", "issue and deliver certificate of registration", ["applicant complies with chapter requirements"], [], "", "", "", [], ""⟩,
        ⟨.permission, "Secretary of State", "issue marked copy of application as certificate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [], true⟩,
    ⟨⟨x7, "2/a", some 2⟩, [⟨.duty, "certificate of registration", "show registrant name, address, and entity details", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b", some 3⟩, [⟨.duty, "certificate of registration", "show claimed first use dates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/c", some 4⟩, [⟨.duty, "certificate of registration", "show class and description of goods/services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/d", some 5⟩, [⟨.duty, "certificate of registration", "show reproduction of the mark", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/e", some 6⟩, [⟨.duty, "certificate of registration", "show registration date and term", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 7⟩, [⟨.effect, "certificate of registration or certified copy", "competent and sufficient proof of mark registration", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s647_055 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.effect, "registration of mark", "effective for term of five years", [], [], "", "5 years", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "renew registration for five-year terms", ["registrant meets renewal requirements"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [⟨.duty, "registrant", "submit verified renewal application", [], [], "within 180 days before expiration; a:180 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.duty, "registrant", "include verified statement that mark in use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/c", some 3⟩, [⟨.duty, "registrant", "include specimen showing actual mark use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 4⟩, [⟨.effect, "registration effective June 23, 2009", "remains in effect for remainder of term", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "registrant", "renew registration as provided in subsection (1)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 5⟩, [⟨.duty, "Secretary of State", "notify registrant in writing to renew registration", [], [], "before term of registration expires", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s647_065 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.effect, "mark and registration", "assignable with business goodwill", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.duty, "registrant", "sign written instrument to assign registration", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "registrant", "submit assignment instrument to Secretary of State", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Secretary of State", "issue certificate of registration to assignee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.effect, "unrecorded assignment", "void as against subsequent bona fide purchaser", [], ["submitted within 90 days or purchase", "a:90 days"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 3⟩, [⟨.permission, "registrant or applicant", "submit name change for filing", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Secretary of State", "issue certificate in assignee's name", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5", some 4⟩, [⟨.power, "Secretary of State", "receive for filing other signed written instruments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "6", some 5⟩, [⟨.effect, "acknowledgment or Secretary record", "prima facie evidence of execution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "7", some 6⟩, [⟨.power, "Secretary of State", "accept certified photocopy of instrument for filing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "8", some 7⟩, [⟨.duty, "Secretary of State", "keep public record of marks and instruments", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s647_075 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [⟨.duty, "Secretary of State", "cancel registration", ["voluntary cancellation request received"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [⟨.duty, "Secretary of State", "cancel registration", ["registration not renewed under ORS 647.055"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x10, "1/c/A", some 4⟩, [⟨.duty, "Secretary of State", "cancel registration", ["court orders or finds mark abandoned"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/c/B", some 5⟩, [⟨.duty, "Secretary of State", "cancel registration", ["court finds registrant not owner"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/c/C", some 6⟩, [⟨.duty, "Secretary of State", "cancel registration", ["court finds registration granted improperly"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/c/D", some 7⟩, [⟨.duty, "Secretary of State", "cancel registration", ["court finds registration obtained fraudulently"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/c/E", some 8⟩, [⟨.duty, "Secretary of State", "cancel registration", ["court finds mark is generic name"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/c/F", some 9⟩, [⟨.duty, "Secretary of State", "cancel registration", ["court finds likelihood of confusion with USPTO"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 10⟩, [⟨.prohibition, "Secretary of State", "cancel registration for area of concurrent registration", ["registrant proves concurrent USPTO registration"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s647_077 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.procedure, "party", "bring cancellation or mandamus in circuit court", [], [], "", "", "circuit court in this state", [], ""⟩,
        ⟨.effect, "action in mandamus", "based solely on Secretary of State record", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "party", "name Secretary of State in cancellation action", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "notify Secretary of State and permit intervention", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s647_085 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.prohibition, "person", "apply, obtain or maintain mark by fraud", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.effect, "violator", "liable for damages sustained from filing", [], [], "", "", "", [], ""⟩,
        ⟨.right, "injured party", "bring action for damages", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s647_095 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [], true⟩,
    ⟨⟨x13, "1/a", some 1⟩, [⟨.prohibition, "person", "use confusing reproduction of registered mark", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b", some 2⟩, [⟨.prohibition, "person", "apply infringing mark to packaging or advertisements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 3⟩, [⟨.penalty, "violator", "liable for ORS 647.105 remedies", [], ["no profits/damages unless intentional under (1)(b)"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s647_105 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.right, "mark owner", "bring civil action for injunction against infringement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/a", some 1⟩, [⟨.power, "court", "grant injunctions restraining infringement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/b", some 2⟩, [⟨.power, "court", "require defendant pay profits and owner damages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/c", some 3⟩, [⟨.power, "court", "order delivery and destruction of counterfeits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 4⟩, [⟨.power, "court", "award treble profits, damages, and attorney fees", ["defendant acted in bad faith or knowing"], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "award reasonable attorney fees to defendant", ["plaintiff acted in bad faith, vexatiously"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s647_107 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [], true⟩,
    ⟨⟨x15, "1/a", some 1⟩, [⟨.right, "owner of famous mark", "injunction against commercial use of mark", ["distinctive", "use began after fame", "dilution likely"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "1/b", some 2⟩, [⟨.right, "owner of famous mark", "injunction against commercial use of mark", ["distinctive", "use began after fame", "dilution likely"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 3⟩, [⟨.definition, "famous", "recognized by consuming public as source designation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/a", some 4⟩, [⟨.power, "court", "consider advertising duration extent and reach", [], [], "", "", "determining if mark is famous", [], ""⟩], true⟩,
    ⟨⟨x15, "2/b", some 5⟩, [⟨.power, "court", "consider sales amount volume and extent", [], [], "", "", "determining if mark is famous", [], ""⟩], true⟩,
    ⟨⟨x15, "2/c", some 6⟩, [⟨.power, "court", "consider actual recognition extent", [], [], "", "", "determining if mark is famous", [], ""⟩], true⟩,
    ⟨⟨x15, "2/d", some 7⟩, [⟨.power, "court", "consider state or federal registration status", [], [], "", "", "determining if mark is famous", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 8⟩, [⟨.right, "owner of famous mark", "injunctive relief throughout fame area", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "court", "order injunctive relief outside this state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 9⟩, [⟨.right, "owner of famous mark", "chapter remedies", ["willful intent to cause dilution"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5", some 10⟩, [⟨.prohibition, "owner of famous mark", "bring action for fair use", [], ["designation of source for user's goods"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5/a", some 11⟩, [], true⟩,
    ⟨⟨x15, "5/a/A", some 12⟩, [⟨.prohibition, "owner of famous mark", "bring action for comparative advertising use", [], ["designation of source for user's goods"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5/a/B", some 13⟩, [⟨.prohibition, "owner of famous mark", "bring action for parody or commentary use", [], ["designation of source for user's goods"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5/b", some 14⟩, [⟨.prohibition, "owner of famous mark", "bring action for noncommercial use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "5/c", some 15⟩, [⟨.prohibition, "owner of famous mark", "bring action for news reporting or commentary", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s647_111 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.power, "court", "order seizure of counterfeit goods", ["good cause and success shown", "undertaking posted"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.power, "court", "waive notice requirement and order seizure", ["good reason for proceeding without notice"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [⟨.duty, "plaintiff", "serve seizure order on affected person", [], [], "at time of seizure", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/a", some 3⟩, [⟨.procedure, "order of seizure", "set forth ordered seizure dates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/b", some 4⟩, [⟨.procedure, "order of seizure", "set forth description of counterfeit goods", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/c", some 5⟩, [⟨.procedure, "order of seizure", "set forth identity or authority of seizor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/d", some 6⟩, [⟨.procedure, "order of seizure", "set forth description of seizure locations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3/e", some 7⟩, [⟨.procedure, "order of seizure", "set forth hearing date within 10 days", [], [], "within 10 court days after seizure", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4", some 8⟩, [], true⟩,
    ⟨⟨x16, "4/a", some 9⟩, [⟨.effect, "plaintiff", "liable for proximate damages to interested person", ["seized goods are not counterfeit"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/b", some 10⟩, [⟨.effect, "plaintiff", "liable for defense costs of person", ["seized goods are not counterfeit"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/c", some 11⟩, [⟨.effect, "plaintiff", "liable for defense expenses including attorney fees", ["bad faith shown", "noncounterfeit goods"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/d", some 12⟩, [⟨.effect, "plaintiff", "liable for punitive damages if warranted", ["seized goods are not counterfeit"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "5", some 13⟩, [⟨.power, "person seeking recovery", "join surety on undertaking", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "surety", "jointly and severally bound with plaintiff", [], [], "", "limited to amount of undertaking", "", [], ""⟩], true⟩,
    ⟨⟨x16, "6", some 14⟩, [⟨.duty, "court", "set undertaking amount based on potential damages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "7", some 15⟩, [⟨.right, "person entitled to recover", "object to insufficiency of undertaking", [], [], "within 30 days after seizure", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "8", some 16⟩, [], true⟩,
    ⟨⟨x16, "8/a", some 17⟩, [⟨.duty, "plaintiff", "include statement that undertaking was filed", [], [], "", "", "in seizure motion", [], ""⟩], true⟩,
    ⟨⟨x16, "8/b", some 18⟩, [⟨.duty, "plaintiff", "include statement of right to object", [], [], "", "", "in seizure motion", [], ""⟩], true⟩,
    ⟨⟨x16, "8/c", some 19⟩, [⟨.duty, "plaintiff", "include statement that objection due in 30 days", [], [], "", "", "in seizure motion", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s647_115 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.effect, "chapter provisions", "do not adversely affect common law rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.effect, "enumeration of right or remedy", "does not affect criminal prosecution rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 2⟩, [⟨.purpose, "chapter", "trademark system consistent with federal law", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "federal construction of 15 USC 1051", "constitutes persuasive authority for interpreting chapter", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s647_135 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.penalty, "violator", "guilty of trademark counterfeiting", ["knowingly", "intent to sell", "without consent"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [], true⟩,
    ⟨⟨x18, "2/a", some 2⟩, [⟨.definition, "counterfeit", "identical or substantially indistinguishable mark", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/b", some 3⟩, [⟨.definition, "counterfeit", "used on genuine mark's goods type", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 4⟩, [⟨.exemption, "prior lawful user", "not guilty of trademark counterfeiting", ["lawful use prior to registration date"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s647_140 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], true⟩,
    ⟨⟨x19, "1/a", some 1⟩, [⟨.penalty, "violator", "guilty of third-degree trademark counterfeiting", ["ORS 647.135 violated", "not over 100 items"], [], "", "100 items or fewer", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b", some 2⟩, [⟨.penalty, "violator", "guilty of third-degree trademark counterfeiting", ["ORS 647.135 violated", "retail value <= $1,000"], [], "", "retail value <= $1,000", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 3⟩, [⟨.penalty, "person convicted", "Class A misdemeanor", [], [], "", "", "", [], ""⟩,
        ⟨.penalty, "corporation convicted", "fine up to $100,000", [], [], "", "maximum $100,000", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s647_145 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [], true⟩,
    ⟨⟨x20, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x20, "1/a/A", some 2⟩, [⟨.penalty, "violator", "guilty of second-degree trademark counterfeiting", ["ORS 647.135 violated", "one prior conviction"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/a/B", some 3⟩, [⟨.penalty, "violator", "guilty of second-degree trademark counterfeiting", ["ORS 647.135 violated", "101 to 999 items"], [], "", "101 to 999 items", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/a/C", some 4⟩, [⟨.penalty, "violator", "guilty of second-degree trademark counterfeiting", ["ORS 647.135 violated", "value $1,001 to $9,999"], [], "", "$1,001 to $9,999", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/b", some 5⟩, [⟨.penalty, "violator", "guilty of second-degree trademark counterfeiting", ["knowingly manufactures counterfeit with intent"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 6⟩, [⟨.penalty, "person convicted", "Class C felony", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/a", some 7⟩, [⟨.penalty, "corporation convicted", "fine up to $200,000", ["convicted under subsection (1)(a)(A)"], [], "", "maximum $200,000", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/b", some 8⟩, [⟨.penalty, "corporation convicted", "fine up to $200,000", ["convicted under (1)(b) with prior conviction"], [], "", "maximum $200,000", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s647_150 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], true⟩,
    ⟨⟨x21, "1/a", some 1⟩, [⟨.penalty, "violator", "guilty of first-degree trademark counterfeiting", ["two or more prior convictions"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/b", some 2⟩, [⟨.penalty, "violator", "guilty of first-degree trademark counterfeiting", ["1,000 or more items"], [], "", "1,000 or more items", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/c", some 3⟩, [⟨.penalty, "violator", "guilty of first-degree trademark counterfeiting", ["retail value $10,000 or more"], [], "", "$10,000 or more", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 4⟩, [⟨.penalty, "person convicted", "Class B felony", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s647_155 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], true⟩,
    ⟨⟨x22, "1/a", some 1⟩, [⟨.effect, "raw materials and equipment", "subject to seizure and forfeiture", [], [], "", "", "used for counterfeit items", [], ""⟩], true⟩,
    ⟨⟨x22, "1/b", some 2⟩, [⟨.effect, "conveyances", "subject to seizure and forfeiture", [], [], "", "", "used to transport counterfeit items", [], ""⟩], true⟩,
    ⟨⟨x22, "1/c", some 3⟩, [⟨.effect, "books records computers and data", "subject to seizure and forfeiture", [], [], "", "", "used in counterfeit production or sale", [], ""⟩], true⟩,
    ⟨⟨x22, "1/d", some 4⟩, [⟨.effect, "moneys instruments accounts and securities", "subject to seizure and forfeiture", [], [], "", "", "furnished in course of violation", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 5⟩, [⟨.effect, "items bearing counterfeit mark", "subject to seizure and disposition", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "holding agency", "release items to registrant or as directed", ["registrant so requests"], [], "", "", "", [], ""⟩,
        ⟨.duty, "holding agency", "destroy seized items", ["registrant does not direct disposition"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s647_700 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [], true⟩,
    ⟨⟨x23, "1", some 0⟩, [⟨.definition, "Copyright owner", "person owning copyright under 1976 Act", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.definition, "Perform", "disseminate musical work publicly or broadcast", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 2⟩, [⟨.definition, "Performing rights society", "entity licensing performance of musical work", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/a", some 3⟩, [⟨.definition, "Performing rights society", "includes ASCAP", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/b", some 4⟩, [⟨.definition, "Performing rights society", "includes BMI", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3/c", some 5⟩, [⟨.definition, "Performing rights society", "includes SESAC", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 6⟩, [⟨.definition, "Proprietor", "owner of business where music performed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "5", some 7⟩, [⟨.definition, "Royalty", "fee for musical work performance license", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s647_705 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [], true⟩,
    ⟨⟨x24, "1/a", some 1⟩, [⟨.duty, "performing rights society", "provide repertoire information at proprietor's request", [], [], "at least 72 hours before", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/b", some 2⟩, [⟨.duty, "performing rights society", "provide electronic list of works free", [], [], "at least 72 hours before", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/c", some 3⟩, [⟨.duty, "performing rights society", "provide schedule of rates and terms", [], [], "at least 72 hours before", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 4⟩, [⟨.prohibition, "performing rights society", "license musical work without annual filing", [], [], "annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 5⟩, [⟨.effect, "duty of Secretary of State", "is ministerial", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "Secretary of State", "review or verify contract contents", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s647_708 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.prohibition, "performing rights society", "collect royalties or contract without authorization", [], ["exempt by law from authorization"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s647_710 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [], true⟩,
    ⟨⟨x26, "1", some 0⟩, [⟨.procedure, "contract for royalties", "must be in writing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.procedure, "contract for royalties", "must be signed by parties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [], true⟩,
    ⟨⟨x26, "3/a", some 3⟩, [⟨.procedure, "contract for royalties", "must include proprietor name and locations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3/b", some 4⟩, [⟨.procedure, "contract for royalties", "must include performing rights society name", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3/c", some 5⟩, [⟨.procedure, "contract for royalties", "must include duration of contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3/d", some 6⟩, [⟨.procedure, "contract for royalties", "must include schedule of rates and terms", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s647_715 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [], true⟩,
    ⟨⟨x27, "1", some 0⟩, [], true⟩,
    ⟨⟨x27, "1/a", some 1⟩, [⟨.prohibition, "performing rights society", "enter business premises without providing identification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/b", some 2⟩, [⟨.prohibition, "performing rights society", "enter business premises without specifying purpose", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 3⟩, [⟨.prohibition, "performing rights society", "use abusive profane or obscene language", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 4⟩, [⟨.prohibition, "performing rights society", "communicate outside place during business hours", [], ["closed to public and proprietor agrees"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "4", some 5⟩, [⟨.prohibition, "performing rights society", "communicate directly after attorney notice", [], ["attorney fails to respond for 60+ days"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "5", some 6⟩, [⟨.prohibition, "performing rights society", "engage in disruptive coercive conduct", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "6", some 7⟩, [⟨.prohibition, "performing rights society", "use unfair or deceptive negotiating practices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "7", some 8⟩, [⟨.prohibition, "performing rights society", "fail to comply with statutory obligations", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s647_720 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.right, "any person", "bring action for damages injunction remedies", [], [], "", "", "violations of ORS 647.705 to 647.715", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.power, "court", "impose fine up to $1,000", ["willful violation"], [], "", "not more than $1,000", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s647_725 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.effect, "chapter rights and remedies", "cumulative to other statutory or common law", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s647_728 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.exemption, "performing rights society", "conduct investigations and inform proprietors", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s647_730 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.exemption, "FCC broadcasters cable and audiovisual synchronization", "ORS 647.700 to 647.730 do not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s647_005, c_s647_009, c_s647_015, c_s647_017, c_s647_024, c_s647_029, c_s647_035, c_s647_045, c_s647_055, c_s647_065, c_s647_075, c_s647_077, c_s647_085, c_s647_095, c_s647_105, c_s647_107, c_s647_111, c_s647_115, c_s647_135, c_s647_140, c_s647_145, c_s647_150, c_s647_155, c_s647_700, c_s647_705, c_s647_708, c_s647_710, c_s647_715, c_s647_720, c_s647_725, c_s647_728, c_s647_730]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s647_005, c_s647_009, c_s647_015, c_s647_017, c_s647_024, c_s647_029, c_s647_035, c_s647_045, c_s647_055, c_s647_065, c_s647_075, c_s647_077, c_s647_085, c_s647_095, c_s647_105, c_s647_107, c_s647_111, c_s647_115, c_s647_135, c_s647_140, c_s647_145, c_s647_150, c_s647_155, c_s647_700, c_s647_705, c_s647_708, c_s647_710, c_s647_715, c_s647_720, c_s647_725, c_s647_728, c_s647_730].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T647.N0
