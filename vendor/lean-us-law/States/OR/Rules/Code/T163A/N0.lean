import UsLaw.Kernel.Norm
import States.OR.Code.T163A.S0

namespace States.OR.Rules.Code.T163A.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T163A.«s163A.005»
noncomputable abbrev x1 : Sec := States.OR.Code.T163A.«s163A.010»
noncomputable abbrev x2 : Sec := States.OR.Code.T163A.«s163A.015»
noncomputable abbrev x3 : Sec := States.OR.Code.T163A.«s163A.020»
noncomputable abbrev x4 : Sec := States.OR.Code.T163A.«s163A.025»
noncomputable abbrev x5 : Sec := States.OR.Code.T163A.«s163A.030»
noncomputable abbrev x6 : Sec := States.OR.Code.T163A.«s163A.035»
noncomputable abbrev x7 : Sec := States.OR.Code.T163A.«s163A.040»
noncomputable abbrev x8 : Sec := States.OR.Code.T163A.«s163A.045»
noncomputable abbrev x9 : Sec := States.OR.Code.T163A.«s163A.050»
noncomputable abbrev x10 : Sec := States.OR.Code.T163A.«s163A.055»
noncomputable abbrev x11 : Sec := States.OR.Code.T163A.«s163A.060»
noncomputable abbrev x12 : Sec := States.OR.Code.T163A.«s163A.065»
noncomputable abbrev x13 : Sec := States.OR.Code.T163A.«s163A.100»
noncomputable abbrev x14 : Sec := States.OR.Code.T163A.«s163A.105»
noncomputable abbrev x15 : Sec := States.OR.Code.T163A.«s163A.110»
noncomputable abbrev x16 : Sec := States.OR.Code.T163A.«s163A.115»
noncomputable abbrev x17 : Sec := States.OR.Code.T163A.«s163A.125»
noncomputable abbrev x18 : Sec := States.OR.Code.T163A.«s163A.130»
noncomputable abbrev x19 : Sec := States.OR.Code.T163A.«s163A.135»
noncomputable abbrev x20 : Sec := States.OR.Code.T163A.«s163A.140»
noncomputable abbrev x21 : Sec := States.OR.Code.T163A.«s163A.145»
noncomputable abbrev x22 : Sec := States.OR.Code.T163A.«s163A.150»
noncomputable abbrev x23 : Sec := States.OR.Code.T163A.«s163A.200»
noncomputable abbrev x24 : Sec := States.OR.Code.T163A.«s163A.205»
noncomputable abbrev x25 : Sec := States.OR.Code.T163A.«s163A.210»
noncomputable abbrev x26 : Sec := States.OR.Code.T163A.«s163A.215»
noncomputable abbrev x27 : Sec := States.OR.Code.T163A.«s163A.220»
noncomputable abbrev x28 : Sec := States.OR.Code.T163A.«s163A.225»
noncomputable abbrev x29 : Sec := States.OR.Code.T163A.«s163A.230»
noncomputable abbrev x30 : Sec := States.OR.Code.T163A.«s163A.235»

noncomputable def c_s163A_005 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "Another United States court", "specified federal, military, tribal or state court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x0, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x0, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x0, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x0, "1/f", some 6⟩, [], true⟩,
    ⟨⟨x0, "1/g", some 7⟩, [], true⟩,
    ⟨⟨x0, "2", some 8⟩, [⟨.definition, "Attends", "enrolled full-time or part-time", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/a", some 10⟩, [⟨.definition, "Correctional facility", "place used for confinement of persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/a/A", some 11⟩, [], true⟩,
    ⟨⟨x0, "3/a/B", some 12⟩, [], true⟩,
    ⟨⟨x0, "3/b", some 13⟩, [⟨.effect, "Correctional facility", "applies to state hospital or intensive facility", [], [], "", "", "persons detained under criminal or insanity provisions", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 14⟩, [⟨.definition, "Institution of higher education", "institution providing post-secondary education program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 15⟩, [], true⟩,
    ⟨⟨x0, "5/a", some 16⟩, [⟨.definition, "Sex crime", "rape in any degree", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/b", some 17⟩, [⟨.definition, "Sex crime", "sodomy in any degree", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/c", some 18⟩, [⟨.definition, "Sex crime", "unlawful sexual penetration in any degree", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/d", some 19⟩, [⟨.definition, "Sex crime", "sexual abuse in any degree", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/e", some 20⟩, [⟨.definition, "Sex crime", "incest with a child victim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/f", some 21⟩, [⟨.definition, "Sex crime", "using child in sexually explicit display", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/g", some 22⟩, [⟨.definition, "Sex crime", "encouraging child sexual abuse in any degree", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/h", some 23⟩, [⟨.definition, "Sex crime", "transporting child pornography into the state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/i", some 24⟩, [⟨.definition, "Sex crime", "paying for viewing child sexually explicit conduct", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/j", some 25⟩, [⟨.definition, "Sex crime", "compelling prostitution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/k", some 26⟩, [⟨.definition, "Sex crime", "promoting prostitution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/L", some 27⟩, [⟨.definition, "Sex crime", "kidnapping in first degree of victim under 18", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/m", some 28⟩, [⟨.definition, "Sex crime", "contributing to sexual delinquency of minor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/n", some 29⟩, [⟨.definition, "Sex crime", "sexual misconduct if offender at least 18", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/o", some 30⟩, [⟨.definition, "Sex crime", "possession of child sexually explicit materials", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/p", some 31⟩, [⟨.definition, "Sex crime", "kidnapping in second degree of child under 18", [], ["by parent", "juvenile court jurisdiction"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/q", some 32⟩, [⟨.definition, "Sex crime", "online sexual corruption of child", ["reasonably believed child > 5 years younger"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/r", some 33⟩, [⟨.definition, "Sex crime", "luring a minor", ["victim believed under 16 or younger", "judgment designates"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/r/A", some 34⟩, [], true⟩,
    ⟨⟨x0, "5/r/B", some 35⟩, [], true⟩,
    ⟨⟨x0, "5/s", some 36⟩, [⟨.definition, "Sex crime", "sexual assault of an animal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/t", some 37⟩, [⟨.definition, "Sex crime", "public or private indecency with prior sex conviction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/u", some 38⟩, [⟨.definition, "Sex crime", "trafficking in persons under ORS 163.266", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/v", some 39⟩, [⟨.definition, "Sex crime", "purchasing sex with minor designated or subsequent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/w", some 40⟩, [⟨.definition, "Sex crime", "invasion of personal privacy in first degree", ["court designates pursuant to ORS 163.701"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/x", some 41⟩, [⟨.definition, "Sex crime", "sexual abuse by fraudulent representation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/y", some 42⟩, [⟨.definition, "Sex crime", "abuse of a corpse in first degree", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/z", some 43⟩, [⟨.definition, "Sex crime", "attempt to commit listed sex crime", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/aa", some 44⟩, [⟨.definition, "Sex crime", "burglary with intent to commit listed crime", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5/bb", some 45⟩, [⟨.definition, "Sex crime", "conspiracy to commit listed sex crime", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 46⟩, [⟨.definition, "Sex offender", "person convicted or adjudicated of sex crime", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/a", some 47⟩, [], true⟩,
    ⟨⟨x0, "6/b", some 48⟩, [], true⟩,
    ⟨⟨x0, "6/c", some 49⟩, [], true⟩,
    ⟨⟨x0, "6/c/A", some 50⟩, [], true⟩,
    ⟨⟨x0, "6/c/B", some 51⟩, [], true⟩,
    ⟨⟨x0, "6/d", some 52⟩, [], true⟩,
    ⟨⟨x0, "7", some 53⟩, [⟨.definition, "Works or carries on a vocation", "employment for more than 14 days annually", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53]⟩

noncomputable def c_s163A_010 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.duty, "reporting agency", "complete sex offender registration form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.effect, "subsection (3)", "applies to persons discharged, paroled, released", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x1, "2/a/A", some 3⟩, [], true⟩,
    ⟨⟨x1, "2/a/B", some 4⟩, [], true⟩,
    ⟨⟨x1, "2/b", some 5⟩, [], true⟩,
    ⟨⟨x1, "2/b/A", some 6⟩, [], true⟩,
    ⟨⟨x1, "2/b/B", some 7⟩, [], true⟩,
    ⟨⟨x1, "2/c", some 8⟩, [], true⟩,
    ⟨⟨x1, "3/a", some 10⟩, [], true⟩,
    ⟨⟨x1, "3/a/A", some 11⟩, [⟨.duty, "sex offender", "report in person to designated law enforcement", [], [], "within 10 days of discharge/release", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/a/B", some 12⟩, [⟨.duty, "sex offender", "report in person to designated law enforcement", [], [], "within 10 days of address change", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/a/C", some 13⟩, [⟨.duty, "sex offender", "report in person to designated law enforcement", [], [], "within 10 days of legal name change", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/a/D", some 14⟩, [⟨.duty, "sex offender", "report in person to designated law enforcement", [], [], "annually within 10 days of birthday", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/a/E", some 15⟩, [⟨.duty, "sex offender", "report in person to designated law enforcement", [], [], "within 10 days of starting higher ed", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/a/F", some 16⟩, [⟨.duty, "sex offender", "report in person to designated law enforcement", [], [], "within 10 days of status change", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/a/G", some 17⟩, [⟨.duty, "sex offender", "report in person to designated law enforcement", [], [], "at least 21 days before travel", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/b", some 18⟩, [⟨.duty, "sex offender", "report subsequently in county of last residence", ["complied with initial report"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/c", some 19⟩, [⟨.power, "Oregon Youth Authority", "authorize youth to report directly to authority", [], [], "", "", "supervision or custody period", [], ""⟩], true⟩,
    ⟨⟨x1, "3/d", some 22⟩, [⟨.duty, "Oregon Youth Authority", "register person reporting to authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/e", some 23⟩, [⟨.effect, "reporting obligation", "terminates on reversal, vacation or pardon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 24⟩, [], true⟩,
    ⟨⟨x1, "4/a", some 25⟩, [], true⟩,
    ⟨⟨x1, "4/a/A", some 26⟩, [⟨.duty, "sex offender", "provide registration info and sign form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/a/B", some 27⟩, [⟨.duty, "sex offender", "submit to photograph and fingerprint requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/b", some 28⟩, [], true⟩,
    ⟨⟨x1, "4/b/A", some 29⟩, [⟨.duty, "designated law enforcement agency", "photograph person initially and annually", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/b/B", some 30⟩, [⟨.permission, "designated law enforcement agency", "photograph person or identifying marks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4/b/C", some 31⟩, [⟨.duty, "designated law enforcement agency", "fingerprint person if not on record", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31]⟩

noncomputable def c_s163A_015 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "reporting agency", "complete sex offender registration form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.effect, "subsection (4)", "applies to sex offender probationers or dischargees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x2, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x2, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x2, "2/c/A", some 5⟩, [], true⟩,
    ⟨⟨x2, "2/c/B", some 6⟩, [], true⟩,
    ⟨⟨x2, "3", some 7⟩, [⟨.duty, "court", "ensure offender completes obligation form", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "ensure form sent to State Police", [], [], "within three working days of completion", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/a", some 9⟩, [], true⟩,
    ⟨⟨x2, "4/a/A", some 10⟩, [⟨.duty, "sex offender", "report in person to designated law enforcement", [], [], "within 10 days of probation/discharge", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/a/B", some 11⟩, [⟨.duty, "sex offender", "report in person to designated law enforcement", [], [], "within 10 days of residence change", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/a/C", some 12⟩, [⟨.duty, "sex offender", "report in person to designated law enforcement", [], [], "within 10 days of legal name change", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/a/D", some 13⟩, [⟨.duty, "sex offender", "report in person to designated law enforcement", [], [], "annually within 10 days of birthday", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/a/E", some 14⟩, [⟨.duty, "sex offender", "report in person to designated law enforcement", [], [], "within 10 days of starting higher ed", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/a/F", some 15⟩, [⟨.duty, "sex offender", "report in person to designated law enforcement", [], [], "within 10 days of status change", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/a/G", some 16⟩, [⟨.duty, "sex offender", "report in person to designated law enforcement", [], [], "at least 21 days before travel", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/b", some 17⟩, [⟨.duty, "sex offender", "report subsequently in county of last residence", ["complied with initial report"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/c", some 18⟩, [⟨.effect, "reporting obligation", "terminates on reversal, vacation or pardon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 19⟩, [], true⟩,
    ⟨⟨x2, "5/a", some 20⟩, [], true⟩,
    ⟨⟨x2, "5/a/A", some 21⟩, [⟨.duty, "sex offender", "provide registration info and sign form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5/a/B", some 22⟩, [⟨.duty, "sex offender", "submit to photograph and fingerprint requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5/b", some 23⟩, [], true⟩,
    ⟨⟨x2, "5/b/A", some 24⟩, [⟨.duty, "designated law enforcement agency", "photograph person initially and annually", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5/b/B", some 25⟩, [⟨.permission, "designated law enforcement agency", "photograph person or identifying marks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5/b/C", some 26⟩, [⟨.duty, "designated law enforcement agency", "fingerprint person if not on record", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26]⟩

noncomputable def c_s163A_020 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x3, "1/a/A", some 2⟩, [⟨.duty, "in-moving sex offender", "report in person to designated law enforcement", [], ["otherwise required to report"], "within 10 days after moving", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/a/B", some 3⟩, [⟨.duty, "in-moving sex offender", "report in person to designated law enforcement", [], [], "within 10 days of residence change", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/a/C", some 4⟩, [⟨.duty, "in-moving sex offender", "report in person to designated law enforcement", [], [], "within 10 days of legal name change", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/a/D", some 5⟩, [⟨.duty, "in-moving sex offender", "report in person to designated law enforcement", [], [], "annually within 10 days of birthday", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/a/E", some 6⟩, [⟨.duty, "in-moving sex offender", "report in person to designated law enforcement", [], [], "within 10 days of starting higher ed", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/a/F", some 7⟩, [⟨.duty, "in-moving sex offender", "report in person to designated law enforcement", [], [], "within 10 days of status change", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/a/G", some 8⟩, [⟨.duty, "in-moving sex offender", "report in person to designated law enforcement", [], [], "at least 21 days before travel", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 9⟩, [⟨.duty, "in-moving sex offender", "report subsequently in county of last residence", ["complied with initial report"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/a", some 11⟩, [], true⟩,
    ⟨⟨x3, "2/a/A", some 12⟩, [⟨.duty, "nonresident attending school or working", "report in person to designated law enforcement", [], ["otherwise required to report"], "within 10 days of 1st day/14th", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/a/B", some 13⟩, [⟨.duty, "nonresident attending school or working", "report in person to designated law enforcement", [], [], "within 10 days of status change", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/a/C", some 14⟩, [⟨.duty, "nonresident attending school or working", "report in person to designated law enforcement", [], [], "within 10 days of legal name change", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 15⟩, [⟨.definition, "attends school", "enrollment in school full-time or part-time", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/a", some 17⟩, [], true⟩,
    ⟨⟨x3, "3/a/A", some 18⟩, [], true⟩,
    ⟨⟨x3, "3/a/A/i", some 19⟩, [⟨.duty, "resident convicted elsewhere", "report in person to designated law enforcement", [], ["otherwise required to report"], "within 10 days of facility release", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/a/A/ii", some 20⟩, [⟨.duty, "resident convicted elsewhere", "report in person to designated law enforcement", [], ["otherwise required to report"], "within 10 days of court release", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/a/B", some 21⟩, [⟨.duty, "resident convicted elsewhere", "report in person to designated law enforcement", [], [], "within 10 days of residence change", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/a/C", some 22⟩, [⟨.duty, "resident convicted elsewhere", "report in person to designated law enforcement", [], [], "within 10 days of legal name change", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/a/D", some 23⟩, [⟨.duty, "resident convicted elsewhere", "report in person to designated law enforcement", [], [], "annually within 10 days of birthday", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/a/E", some 24⟩, [⟨.duty, "resident convicted elsewhere", "report in person to designated law enforcement", [], [], "within 10 days of starting higher ed", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/a/F", some 25⟩, [⟨.duty, "resident convicted elsewhere", "report in person to designated law enforcement", [], [], "within 10 days of status change", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/a/G", some 26⟩, [⟨.duty, "resident convicted elsewhere", "report in person to designated law enforcement", [], [], "at least 21 days before travel", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/b", some 27⟩, [⟨.duty, "resident convicted elsewhere", "report subsequently in county of last residence", ["complied with initial report"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 28⟩, [⟨.duty, "reporting agency", "complete sex offender registration form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 29⟩, [⟨.effect, "reporting obligation", "terminates on reversal, vacation or pardon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "6", some 30⟩, [⟨.effect, "subsections (1) to (5)", "apply to person convicted in another court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "6/a", some 31⟩, [], true⟩,
    ⟨⟨x3, "6/b", some 32⟩, [], true⟩,
    ⟨⟨x3, "7", some 33⟩, [], true⟩,
    ⟨⟨x3, "7/a", some 34⟩, [], true⟩,
    ⟨⟨x3, "7/a/A", some 35⟩, [⟨.duty, "sex offender", "provide registration info and sign form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7/a/B", some 36⟩, [⟨.duty, "sex offender", "submit to photograph and fingerprint requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7/b", some 37⟩, [], true⟩,
    ⟨⟨x3, "7/b/A", some 38⟩, [⟨.duty, "designated law enforcement agency", "photograph person initially, annually, and upon changes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7/b/B", some 39⟩, [⟨.permission, "designated law enforcement agency", "photograph person or identifying marks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7/b/C", some 40⟩, [⟨.duty, "designated law enforcement agency", "fingerprint person if not on record", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 11, some 12, some 13, some 14, some 15, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40]⟩

noncomputable def c_s163A_025 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "adjudicated juvenile sex offender", "report as sex offender under subsections (2)-(4)", [], ["juvenile court order under 163A.130/135"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.duty, "adjudicated juvenile sex offender", "report as sex offender", ["ordered to report under ORS 163A.030"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.duty, "adjudicated juvenile sex offender", "report as sex offender", ["adjudicated and jurisdiction ended before August 12, 2015"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/c", some 3⟩, [⟨.duty, "adjudicated juvenile sex offender", "report as sex offender", ["adjudicated pre-8/12/2015", "jurisdiction ended 8/12/2015-4/4/2016"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/d", some 4⟩, [⟨.duty, "adjudicated juvenile sex offender", "report as sex offender", ["adjudicated in another US court under 18"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 5⟩, [], true⟩,
    ⟨⟨x4, "2/a", some 6⟩, [⟨.duty, "resident juvenile sex offender", "report in person to designated law enforcement", ["ordered under ORS 163A.030"], [], "within 10 days of court order", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b", some 7⟩, [], true⟩,
    ⟨⟨x4, "2/b/A", some 8⟩, [], true⟩,
    ⟨⟨x4, "2/b/A/i", some 9⟩, [⟨.duty, "resident juvenile sex offender", "report in county of residence", ["nonresident at adjudication", "Class A/B felony"], [], "within 10 days of moving in", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b/A/ii", some 10⟩, [⟨.duty, "resident juvenile sex offender", "report in county of residence", ["resident at adjudication", "Class A/B felony"], [], "within 10 days of release/probation", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b/B", some 11⟩, [], true⟩,
    ⟨⟨x4, "2/b/B/i", some 12⟩, [⟨.duty, "resident juvenile sex offender", "report in county of residence", ["nonresident at adjudication", "Class C felony"], [], "within 6 months of moving in", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b/B/ii", some 13⟩, [⟨.duty, "resident juvenile sex offender", "report in county of residence", ["resident at adjudication", "Class C felony"], [], "within 10 days of release/probation", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/c", some 14⟩, [⟨.duty, "resident juvenile sex offender", "report in person to designated law enforcement", ["described in (1)(c)", "no pre-4/4/2016 report"], [], "within 120 days after April 4, 2016", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 15⟩, [], true⟩,
    ⟨⟨x4, "3/a", some 16⟩, [⟨.duty, "registered sex offender", "report in person in county of residence", [], [], "within 10 days of residence change", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/b", some 17⟩, [⟨.duty, "registered sex offender", "report in person in county of residence", [], [], "within 10 days of legal name change", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/c", some 18⟩, [⟨.duty, "registered sex offender", "report annually in person", [], [], "within 10 days of birth date", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/d", some 19⟩, [⟨.duty, "registered sex offender", "report in person in county of residence", [], [], "within 10 days of higher ed attendance/work", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/e", some 20⟩, [⟨.duty, "registered sex offender", "report in person in county of residence", [], [], "within 10 days of higher ed change", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/f", some 21⟩, [⟨.duty, "registered sex offender", "report in person in county of residence", [], [], "at least 21 days before foreign travel", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 22⟩, [], true⟩,
    ⟨⟨x4, "4/a", some 23⟩, [⟨.duty, "out-of-state resident working/attending school", "report in county of work or school", [], [], "within 10 days after starting", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4/b", some 24⟩, [⟨.duty, "out-of-state resident working/attending school", "report in county of work or school", [], [], "within 10 days after change", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4/c", some 25⟩, [⟨.duty, "out-of-state resident working/attending school", "report in county of work or school", [], [], "within 10 days after name change", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 26⟩, [⟨.duty, "reporting agency", "complete sex offender registration form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6", some 27⟩, [], true⟩,
    ⟨⟨x4, "6/a", some 28⟩, [], true⟩,
    ⟨⟨x4, "6/a/A", some 29⟩, [⟨.duty, "reporting person", "provide necessary information and sign form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/B", some 30⟩, [⟨.duty, "reporting person", "submit to requirements of paragraph (b)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/b", some 31⟩, [], true⟩,
    ⟨⟨x4, "6/b/A", some 32⟩, [⟨.duty, "law enforcement or youth agency", "photograph person at initial and annual report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/b/B", some 33⟩, [⟨.power, "law enforcement or youth agency", "photograph person, scars, marks or tattoos", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/b/C", some 34⟩, [⟨.duty, "law enforcement or youth agency", "fingerprint person if not in State Police files", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "7", some 35⟩, [⟨.effect, "obligation to report", "terminated if adjudication reversed or vacated", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "8", some 36⟩, [], true⟩,
    ⟨⟨x4, "8/a", some 37⟩, [⟨.power, "Oregon Youth Authority", "authorize committed youth to report to authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "8/b", some 38⟩, [⟨.power, "county juvenile department", "authorize youth to report to department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "8/c", some 39⟩, [⟨.duty, "authority or department", "register person reporting under this subsection", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39]⟩

noncomputable def c_s163A_030 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1/a", some 1⟩, [⟨.duty, "juvenile court", "hold sex offender reporting hearing", [], ["subsection (6) of this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/a/A", some 2⟩, [⟨.duty, "juvenile court", "hold reporting hearing", ["adjudicated on or after August 12, 2015"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/a/B", some 3⟩, [⟨.duty, "juvenile court", "hold reporting hearing", ["adjudicated pre-8/12/2015", "jurisdiction on 4/4/2016"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 4⟩, [], true⟩,
    ⟨⟨x5, "1/b/A", some 5⟩, [⟨.procedure, "juvenile court", "hold hearing before jurisdiction termination", [], ["continued for good cause"], "6-month period before termination", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b/B", some 6⟩, [⟨.procedure, "juvenile court", "hold hearing after receiving board notice", [], ["continued for good cause"], "6 months after receiving board notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/c", some 7⟩, [⟨.duty, "juvenile court", "notify person of right to hearing", [], [], "upon finding juvenile within jurisdiction", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/a", some 9⟩, [⟨.duty, "supervising county or state agency", "notify person and court of pending termination", ["termination likely within six months"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/b", some 10⟩, [⟨.duty, "Psychiatric Security Review Board", "notify juvenile court of early discharge", [], [], "within 3 business days of discharge", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 11⟩, [], true⟩,
    ⟨⟨x5, "3/a", some 12⟩, [⟨.duty, "juvenile court", "appoint attorney for person", [], [], "upon receipt of notice under subsection (2)", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/b", some 13⟩, [⟨.duty, "juvenile court", "set initial hearing date", [], [], "upon receipt of notice under subsection (2)", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3/c", some 14⟩, [⟨.duty, "juvenile court", "notify parties, department, or board of hearing", [], [], "at least 60 days before hearing", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4/a", some 16⟩, [⟨.right, "subject of hearing", "represented by suitable appointed attorney at state expense", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4/b", some 17⟩, [], true⟩,
    ⟨⟨x5, "4/b/A", some 18⟩, [⟨.power, "juvenile court", "continue appointment of disposition attorney", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4/b/B", some 19⟩, [⟨.power, "juvenile court", "reappoint disposition attorney prior to hearing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4/b/C", some 20⟩, [⟨.power, "juvenile court", "appoint or reappoint attorney upon request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/a", some 22⟩, [⟨.duty, "district attorney", "notify victim of right to appear/be heard", [], [], "prior to hearing", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/b", some 23⟩, [], true⟩,
    ⟨⟨x5, "5/b/A", some 24⟩, [⟨.duty, "Psychiatric Security Review Board", "notify mental health agency of hearing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/b/B", some 25⟩, [⟨.duty, "Psychiatric Security Review Board", "notify person's board defense attorney of hearing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/b/C", some 26⟩, [⟨.duty, "Psychiatric Security Review Board", "notify assistant attorney general of hearing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6/a", some 28⟩, [⟨.permission, "person", "waive right to hearing", ["received notice and consulted attorney"], [], "", "", "", [], ""⟩,
        ⟨.duty, "juvenile court", "order sex offender reporting under 163A.025", ["person knowingly waived hearing"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6/b", some 29⟩, [⟨.power, "juvenile court", "order sex offender reporting under 163A.025", ["person fails to appear at hearing"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "7", some 30⟩, [], true⟩,
    ⟨⟨x5, "7/a", some 31⟩, [⟨.right, "parties, victim, person, agency", "opportunity to be heard at hearing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "7/b", some 32⟩, [⟨.duty, "subject of hearing", "prove rehabilitation by clear and convincing evidence", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "juvenile court", "order reporting if burden of proof unmet", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8", some 33⟩, [⟨.power, "juvenile court", "consider enumerated factors in determining rehabilitation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8/a", some 34⟩, [⟨.power, "juvenile court", "consider physical or emotional injury to victim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8/b", some 35⟩, [⟨.power, "juvenile court", "consider nature of underlying act", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8/c", some 36⟩, [⟨.power, "juvenile court", "consider use or threat of force", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8/d", some 37⟩, [⟨.power, "juvenile court", "consider premeditation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8/e", some 38⟩, [⟨.power, "juvenile court", "consider abuse of position of authority/trust", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8/f", some 39⟩, [⟨.power, "juvenile court", "consider age, age difference, and number of victims", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8/g", some 40⟩, [⟨.power, "juvenile court", "consider vulnerability of victim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8/h", some 41⟩, [⟨.power, "juvenile court", "consider other criminal acts before and after", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8/i", some 42⟩, [⟨.power, "juvenile court", "consider statements by victim or victim's parents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8/j", some 43⟩, [⟨.power, "juvenile court", "consider acceptance of personal responsibility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8/k", some 44⟩, [⟨.power, "juvenile court", "consider restitution or efforts to mitigate harm", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8/L", some 45⟩, [⟨.power, "juvenile court", "consider completion of sex offender treatment program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8/L/A", some 46⟩, [⟨.power, "juvenile court", "consider treatment duration and extent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8/L/B", some 47⟩, [⟨.power, "juvenile court", "consider treatment provider reports and recommendations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8/L/C", some 48⟩, [⟨.power, "juvenile court", "consider compliance with treatment requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8/L/D", some 49⟩, [⟨.power, "juvenile court", "consider quality and thoroughness of treatment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8/m", some 50⟩, [⟨.power, "juvenile court", "consider academic and employment history", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8/n", some 51⟩, [⟨.power, "juvenile court", "consider drug or alcohol use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8/o", some 52⟩, [⟨.power, "juvenile court", "consider history of indecency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8/p", some 53⟩, [⟨.power, "juvenile court", "consider compliance with supervision terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8/q", some 54⟩, [⟨.power, "juvenile court", "consider psychological examination results", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8/r", some 55⟩, [⟨.power, "juvenile court", "consider public protection afforded by registration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8/s", some 56⟩, [⟨.power, "juvenile court", "consider any other relevant factors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "9", some 57⟩, [⟨.power, "juvenile court", "receive relevant evidence regardless of evidence rules", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "relevant evidence", "meaning given in ORS 40.150", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "10/a", some 59⟩, [⟨.duty, "supervising agency or board", "file records and materials with court", [], ["good cause shown"], "at least 45 days before hearing", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "10/a/A", some 60⟩, [⟨.duty, "supervising agency or board", "file evaluations and treatment records", [], [], "at least 45 days before hearing", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "10/a/B", some 61⟩, [⟨.duty, "supervising agency or board", "file polygraph examination materials and records", [], [], "at least 45 days before hearing", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "10/a/C", some 62⟩, [⟨.duty, "supervising agency or board", "file Psychiatric Security Review Board exhibit file", [], [], "at least 45 days before hearing", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "10/b", some 63⟩, [⟨.duty, "juvenile court", "make filed materials available to parties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "11/a", some 65⟩, [⟨.duty, "juvenile court", "ensure person completes form and send to State Police", [], [], "sent within 3 business days of completion", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "11/b", some 66⟩, [⟨.duty, "juvenile court", "ensure order sent to State Police", [], [], "within 3 business days of entry", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "12", some 67⟩, [⟨.effect, "juvenile court", "retains jurisdiction over person for this section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "13", some 68⟩, [⟨.definition, "parties", "person, state, and temporarily committed care agency", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 9, some 10, some 11, some 12, some 13, some 14, some 16, some 17, some 18, some 19, some 20, some 22, some 23, some 24, some 25, some 26, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56, some 57, some 59, some 60, some 61, some 62, some 63, some 65, some 66, some 67, some 68]⟩

noncomputable def c_s163A_035 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "registering agency", "use forms and procedures adopted by State Police", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of State Police", "include spaces for names and address on form", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "registering agency or official", "forward registration information to department", [], [], "within 3 working days after registration", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "Department of State Police", "enter sex offender information into LEDS", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of State Police", "remove LEDS sex offender info if vacated/pardoned", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.permission, "Law Enforcement Data System", "send sex offender information to NCIC", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [⟨.duty, "Department of State Police", "verify address of sexually violent dangerous offender", ["person no longer under supervision"], [], "every 90 days", "", "", [], ""⟩,
        ⟨.duty, "sexually violent dangerous offender", "sign and return verification form to department", [], [], "within 10 days after receiving", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 4⟩, [⟨.duty, "Department of State Police", "assess unsupervised sex offender $70 fee annually", [], [], "", "$70", "", [], ""⟩,
        ⟨.appropriation, "Department of State Police", "continuously appropriated fee revenue for statutory duties", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s163A_040 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [⟨.penalty, "sex offender", "guilty of failure to report", ["fails to make initial report"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [⟨.penalty, "sex offender", "guilty of failure to report", ["fails to report higher ed attendance/work"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/c", some 3⟩, [⟨.penalty, "sex offender", "guilty of failure to report", ["fails to report education/employment change"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/d", some 4⟩, [⟨.penalty, "sex offender", "guilty of failure to report", ["fails to report move and new address"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/e", some 5⟩, [⟨.penalty, "sex offender", "guilty of failure to report", ["fails to report legal change of name"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/f", some 6⟩, [⟨.penalty, "sex offender", "guilty of failure to report", ["fails to make annual report"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/g", some 7⟩, [⟨.penalty, "sex offender", "guilty of failure to report", ["fails to provide complete/accurate info"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/h", some 8⟩, [⟨.penalty, "sex offender", "guilty of failure to report", ["fails to sign registration form"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/i", some 9⟩, [⟨.penalty, "sex offender", "guilty of failure to report", ["fails to participate in risk assessment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/j", some 10⟩, [⟨.penalty, "sex offender", "guilty of failure to report", ["fails to submit to fingerprinting/photograph"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/k", some 11⟩, [⟨.penalty, "sex offender", "guilty of failure to report", ["fails to report intended foreign travel"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/a", some 13⟩, [⟨.right, "defendant", "affirmative defense for reporting in new county", [], [], "within 10 days of residence change", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b", some 14⟩, [⟨.right, "defendant", "affirmative defense for reporting in Marion County", [], [], "within 10 days of moving in", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/c", some 15⟩, [⟨.right, "defendant", "affirmative defense for reporting in Marion County", [], [], "within 6 months of moving in", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/d", some 16⟩, [⟨.right, "defendant", "affirmative defense for reporting in Marion County", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/e", some 17⟩, [⟨.right, "defendant", "affirmative defense for reporting in resident county", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/f", some 18⟩, [⟨.right, "defendant", "affirmative defense if registered by youth authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/g", some 19⟩, [⟨.right, "defendant", "affirmative defense if registered by youth authority/department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/a", some 24⟩, [⟨.penalty, "offender", "Class A misdemeanor for failure to report", [], ["paragraph (b) of this subsection"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/b", some 25⟩, [], true⟩,
    ⟨⟨x7, "3/b/A", some 26⟩, [⟨.penalty, "offender", "Class C felony for initial report failure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/b/B", some 27⟩, [⟨.penalty, "offender", "Class C felony for specified failures", ["underlying reporting crime is felony"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 28⟩, [⟨.penalty, "person", "violation for failure to return address form", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 24, some 25, some 26, some 27, some 28]⟩

noncomputable def c_s163A_045 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.purpose, "ORS 163A.005 to 163A.235", "assist law enforcement in preventing sex offenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.power, "Department of State Police", "adopt rules carrying out statutory responsibilities", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s163A_050 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "court", "notify person of sex offender reporting obligation", ["convicted or guilty except for insanity"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.duty, "sex offender", "complete form documenting reporting obligation and risk assessment", [], [], "at initial intake", "", "", [], ""⟩,
        ⟨.duty, "Department of State Police", "develop and provide form", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "person responsible for intake", "send completed form to Department of State Police", [], [], "within 3 working days after completion", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s163A_055 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.duty, "Department of State Police", "notify other state's criminal justice agency", ["reporting person moving to another state"], [], "", "", "", [], ""⟩,
        ⟨.exemption, "Department of State Police", "not responsible for registering or tracking moved person", ["person moved from this state"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s163A_060 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [⟨.duty, "supervising or classifying agency", "provide presentence investigations to State Police", [], [], "at termination of supervision; for profiling", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [⟨.duty, "supervising or classifying agency", "provide violation reports to State Police", [], [], "at termination of supervision; for profiling", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/c", some 3⟩, [⟨.duty, "supervising or classifying agency", "provide parole and probation orders to State Police", [], [], "at termination of supervision; for profiling", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/d", some 4⟩, [⟨.duty, "supervising or classifying agency", "provide parole conditions and corrections records", [], [], "at termination of supervision; for profiling", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/e", some 5⟩, [⟨.duty, "supervising or classifying agency", "provide sex offender risk assessments", [], [], "at termination of supervision; for profiling", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/f", some 6⟩, [⟨.power, "supervising or classifying agency", "provide other determined appropriate information", [], ["disclosure prohibited by law", "t:at termination of supervision"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 7⟩, [⟨.duty, "Oregon Youth Authority and juvenile departments", "provide file access to State Police", [], [], "", "", "for purpose of offender profiling", [], ""⟩], true⟩,
    ⟨⟨x11, "3/a", some 9⟩, [⟨.prohibition, "Oregon State Police", "disclose information received under subsection 1 or 2", [], ["as otherwise provided by law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/b", some 12⟩, [⟨.power, "Department of State Police", "release derived methodology and behavior profiles", [], [], "", "", "to local law enforcement agencies", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 9, some 12]⟩

noncomputable def c_s163A_065 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.effect, "public agency and employees", "immune from civil and criminal liability", ["good faith performance of duties"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s163A_100 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.power, "Board of Parole and Post-Prison Supervision", "adopt sex offender risk assessment methodology rule", [], [], "", "", "consultation with community corrections agencies", [], ""⟩,
        ⟨.power, "Board of Parole and Post-Prison Supervision", "consider exclusively risk at release, sentencing or discharge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1", some 0⟩, [⟨.definition, "level one sex offender", "presents lowest risk requiring limited notification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.definition, "level two sex offender", "presents moderate risk requiring moderate notification", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [⟨.definition, "level three sex offender", "presents highest risk requiring widest notification", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s163A_105 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "Board of Parole and Post-Prison Supervision", "assess person utilizing risk assessment methodology", [], [], "before release from custody", "", "", [], ""⟩,
        ⟨.procedure, "Board of Parole and Post-Prison Supervision", "place person in classification level", [], [], "before release from custody", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.duty, "supervisory authority", "assess person and place in risk level", [], [], "within 90 days after release or probation", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/a", some 3⟩, [⟨.duty, "Psychiatric Security Review Board", "assess person and place in risk level", [], [], "within 90 days of release or discharge", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/a/A", some 4⟩, [], true⟩,
    ⟨⟨x14, "3/a/B", some 5⟩, [], true⟩,
    ⟨⟨x14, "3/a/C", some 6⟩, [], true⟩,
    ⟨⟨x14, "3/a/D", some 7⟩, [], true⟩,
    ⟨⟨x14, "3/b", some 8⟩, [⟨.exemption, "Psychiatric Security Review Board", "need not complete initial classification reassessment", ["Board of Parole previously completed assessment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/c", some 9⟩, [⟨.duty, "court", "notify Psychiatric Security Review Board", ["conditionally releasing or discharging person"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3/d", some 10⟩, [⟨.duty, "Psychiatric Security Review Board", "notify Board of Parole and Post-Prison Supervision", [], ["guilty except for insanity of reporting sex crime", "t:within 7 days after release or discharge"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4/a", some 12⟩, [⟨.duty, "Board of Parole and Post-Prison Supervision", "assess and classify out-of-state convict", [], [], "within 90 days after receiving notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4/a/A", some 13⟩, [], true⟩,
    ⟨⟨x14, "4/a/B", some 14⟩, [], true⟩,
    ⟨⟨x14, "4/b", some 15⟩, [⟨.duty, "Board of Parole and Post-Prison Supervision", "assess and classify unassessed released convict", [], [], "within 90 days after release", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5", some 16⟩, [⟨.duty, "classifying agency", "notify State Police of assessment results", [], [], "within 3 business days after classification", "", "", [], ""⟩,
        ⟨.duty, "Department of State Police", "enter assessment results into LEDS", [], [], "upon receipt", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "6", some 17⟩, [⟨.power, "classifying board or authority", "reassess or reclassify placed person", ["factual mistake", "custody violation", "new arrest"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "6/a", some 18⟩, [], true⟩,
    ⟨⟨x14, "6/b", some 19⟩, [], true⟩,
    ⟨⟨x14, "7/a", some 21⟩, [⟨.right, "level two or three offender", "petition classifying authority for review", [], ["good cause shown", "t:within 60 days of notice"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "7/b", some 22⟩, [⟨.effect, "time for filing review petition", "extended at most 60 days past annual report", ["good cause shown", "a:60 days"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "7/c", some 23⟩, [⟨.duty, "classifying board or authority", "afford person opportunity to be heard", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "7/d", some 24⟩, [⟨.duty, "classifying board or authority", "classify person based on available information", [], [], "after notice and opportunity to be heard", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "7/e", some 25⟩, [⟨.definition, "good cause", "notice not received due to transience, housing, mental health", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "8/a", some 27⟩, [⟨.duty, "classifying board or authority", "classify person as level three sex offender", ["person failed or refused assessment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "8/b", some 28⟩, [⟨.duty, "classifying board or authority", "perform assessment and classify person", ["classified level three offender agrees to participate"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "9", some 29⟩, [⟨.power, "Board of Parole and Psychiatric Security Review Board", "adopt rules to carry out section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 21, some 22, some 23, some 24, some 25, some 27, some 28, some 29]⟩

noncomputable def c_s163A_110 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.effect, "ORS 163A.105", "applies to persons with initial reporting trigger", ["trigger on or after January 1, 2014"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [], true⟩,
    ⟨⟨x15, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x15, "2/a/A", some 3⟩, [⟨.definition, "event triggering obligation to make initial report", "discharge or release from Oregon correctional facility", [], [], "", "", "initial report under ORS 163A.010 (3)(a)(A)", [], ""⟩], true⟩,
    ⟨⟨x15, "2/a/B", some 4⟩, [⟨.definition, "event triggering obligation to make initial report", "parole to Oregon after out-of-state sex conviction", [], [], "", "", "initial report under ORS 163A.010 (3)(a)(A)", [], ""⟩], true⟩,
    ⟨⟨x15, "2/a/C", some 5⟩, [⟨.definition, "event triggering obligation to make initial report", "discharge by court under ORS 161.329", [], [], "", "", "initial report under ORS 163A.010 (3)(a)(A)", [], ""⟩], true⟩,
    ⟨⟨x15, "2/b", some 6⟩, [⟨.definition, "event triggering obligation to make initial report", "discharge, release or probation by court or transfer", [], [], "", "", "initial report under ORS 163A.015 (4)(a)(A)", [], ""⟩], true⟩,
    ⟨⟨x15, "2/b/A", some 7⟩, [], true⟩,
    ⟨⟨x15, "2/b/B", some 8⟩, [], true⟩,
    ⟨⟨x15, "2/c", some 9⟩, [⟨.definition, "event triggering obligation to make initial report", "moving into this state", [], [], "", "", "initial report under ORS 163A.020 (1)(a)(A)", [], ""⟩], true⟩,
    ⟨⟨x15, "2/d", some 10⟩, [⟨.definition, "event triggering obligation to make initial report", "first day school or 14th day employment", [], [], "", "", "initial report under ORS 163A.020 (2)(a)(A)", [], ""⟩], true⟩,
    ⟨⟨x15, "2/e", some 11⟩, [], true⟩,
    ⟨⟨x15, "2/e/A", some 12⟩, [⟨.definition, "event triggering obligation to make initial report", "discharge or release from correctional or detention facility", [], [], "", "", "initial report under ORS 163A.020 (3)(a)(A)", [], ""⟩], true⟩,
    ⟨⟨x15, "2/e/B", some 13⟩, [⟨.definition, "event triggering obligation to make initial report", "discharge, release or probation by another court", [], [], "", "", "initial report under ORS 163A.020 (3)(a)(A)", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s163A_115 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [], true⟩,
    ⟨⟨x16, "1", some 0⟩, [], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [⟨.duty, "classifying board or authority", "classify sexually violent dangerous offender as level three", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b", some 2⟩, [⟨.prohibition, "sexually violent dangerous offender", "receive reporting relief or reclassification as level two", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 3⟩, [⟨.prohibition, "person convicted or GEI of listed offense", "receive relief from reporting obligation under ORS 163A.125", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2/a", some 4⟩, [], true⟩,
    ⟨⟨x16, "2/b", some 5⟩, [], true⟩,
    ⟨⟨x16, "2/c", some 6⟩, [], true⟩,
    ⟨⟨x16, "2/d", some 7⟩, [], true⟩,
    ⟨⟨x16, "2/e", some 8⟩, [], true⟩,
    ⟨⟨x16, "3", some 9⟩, [⟨.prohibition, "person classified under 2013 Oregon Laws", "receive relief from reporting obligation under ORS 163A.125", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s163A_125 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1/a", some 1⟩, [⟨.permission, "convicted level one sex offender", "petition Parole Board for reporting relief", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b", some 2⟩, [⟨.permission, "insanity-acquitted level one sex offender", "petition PSRB for reporting relief", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/c/A", some 4⟩, [⟨.procedure, "level one sex offender", "file relief petition", [], ["subparagraph (B)"], "no sooner than 5 years", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/c/B", some 7⟩, [⟨.procedure, "reclassified level one sex offender", "file relief petition", [], [], "no sooner than 5 years", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/d", some 8⟩, [⟨.prohibition, "out-of-state offender", "petition in Oregon", [], ["convicting jurisdiction permits petition"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/a", some 10⟩, [⟨.permission, "convicted level three sex offender", "petition Parole Board for level two", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/b", some 11⟩, [⟨.permission, "insanity-acquitted level three sex offender", "petition PSRB for level two", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/c", some 12⟩, [⟨.permission, "convicted level two sex offender", "petition Parole Board for level one", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/d", some 13⟩, [⟨.permission, "insanity-acquitted level two sex offender", "petition PSRB for level one", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/e", some 14⟩, [⟨.procedure, "sex offender seeking reclassification", "file petition", [], [], "no sooner than 10 years", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/a", some 16⟩, [⟨.duty, "Parole Board or PSRB", "deny petition", ["subsequent person felony or misdemeanor"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3/b", some 17⟩, [⟨.duty, "appropriate board", "deny reclassification petition", ["previously reclassified under (2)(a) or (b)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/a", some 19⟩, [⟨.duty, "Parole Board or PSRB", "hold hearing and relieve reporting", ["clear and convincing proof", "u:subsection (3)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/a/A", some 20⟩, [⟨.definition, "reoffense criteria", "person statistically unlikely to reoffend", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/a/B", some 21⟩, [⟨.definition, "threat criteria", "person poses no public safety threat", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/b/A", some 23⟩, [⟨.duty, "Parole Board or PSRB", "hold hearing and reclassify level two", ["low or moderate risk", "u:subsection (3)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4/b/B", some 24⟩, [⟨.duty, "Parole Board or PSRB", "hold hearing and reclassify level one", ["low risk", "u:subsection (3)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5", some 25⟩, [], true⟩,
    ⟨⟨x17, "5/a", some 26⟩, [⟨.duty, "Parole Board or PSRB", "consider violence nature and degree", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/b", some 27⟩, [⟨.duty, "Parole Board or PSRB", "consider age and victim count", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/c", some 28⟩, [⟨.duty, "Parole Board or PSRB", "consider person age at offense", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/d", some 29⟩, [⟨.duty, "Parole Board or PSRB", "consider time passed and offense-free period", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/e", some 30⟩, [⟨.duty, "Parole Board or PSRB", "consider supervision performance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/f", some 31⟩, [⟨.duty, "Parole Board or PSRB", "consider treatment program participation or completion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/g", some 32⟩, [⟨.duty, "Parole Board or PSRB", "consider employment and housing stability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/h", some 33⟩, [⟨.duty, "Parole Board or PSRB", "consider community and personal support system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/i", some 34⟩, [⟨.duty, "Parole Board or PSRB", "consider other criminal and noncriminal behavior", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/j", some 35⟩, [⟨.duty, "Parole Board or PSRB", "consider any other relevant factors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6/a", some 37⟩, [⟨.power, "Attorney General", "represent state at hearing", [], ["district attorney elects representation"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6/b", some 38⟩, [⟨.duty, "district attorney", "give written notice of election", ["electing to represent state"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6/c", some 39⟩, [⟨.duty, "district attorney", "cooperate with Attorney General", ["declining to represent state"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "7/a", some 41⟩, [⟨.duty, "Parole Board or PSRB", "forward relief or reclassification order", [], [], "", "", "Department of State Police", [], ""⟩], true⟩,
    ⟨⟨x17, "7/b", some 42⟩, [⟨.duty, "Department of State Police", "remove sex offender information from LEDS", [], [], "upon receipt of relief order", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "7/c", some 43⟩, [⟨.duty, "Department of State Police", "update LEDS to reflect reclassification", [], [], "upon receipt of reclassification order", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "8", some 44⟩, [⟨.power, "Parole Board and PSRB", "adopt rules and set filing fees", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "appropriate board", "fees deposited into General Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "9", some 45⟩, [⟨.definition, "supervision", "probation, parole or supervised conditional release", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 4, some 7, some 8, some 10, some 11, some 12, some 13, some 14, some 16, some 17, some 19, some 20, some 21, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 37, some 38, some 39, some 41, some 42, some 43, some 44, some 45]⟩

noncomputable def c_s163A_130 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [⟨.procedure, "in-state resident juvenile offender", "file relief petition in juvenile court", [], [], "", "", "court of adjudication", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [⟨.procedure, "out-of-state resident juvenile offender", "file relief petition in juvenile court", [], [], "", "", "county of school or work", [], ""⟩], true⟩,
    ⟨⟨x18, "1/c", some 3⟩, [⟨.procedure, "out-of-state reporting juvenile offender", "file relief petition in juvenile court", [], [], "", "", "court of adjudication", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 4⟩, [], true⟩,
    ⟨⟨x18, "2/a", some 5⟩, [⟨.procedure, "juvenile Class A/B felony offender", "file petition", [], [], "at least 2 years post-jurisdiction", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2/b", some 6⟩, [⟨.procedure, "juvenile Class C felony offender", "file petition", [], [], "at least 30 days pre-termination", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/a", some 8⟩, [⟨.power, "juvenile court", "transfer matter to supervising court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/b", some 9⟩, [⟨.effect, "juvenile court", "exclusive original jurisdiction under section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/c", some 10⟩, [⟨.effect, "juvenile, DA, juvenile department", "parties to petition hearing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 11⟩, [⟨.duty, "juvenile offender petitioner", "prove rehabilitation and safety by clear proof", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/a", some 12⟩, [⟨.permission, "juvenile court", "consider victim injury extent and impact", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/b", some 13⟩, [⟨.permission, "juvenile court", "consider nature of underlying act", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/c", some 14⟩, [⟨.permission, "juvenile court", "consider force use or threat", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/d", some 15⟩, [⟨.permission, "juvenile court", "consider whether act was premeditated", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/e", some 16⟩, [⟨.permission, "juvenile court", "consider abuse of trust or authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/f", some 17⟩, [⟨.permission, "juvenile court", "consider victim age, differences, count", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/g", some 18⟩, [⟨.permission, "juvenile court", "consider vulnerability of victim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/h", some 19⟩, [⟨.permission, "juvenile court", "consider other crimes and criminal activities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/i", some 20⟩, [⟨.permission, "juvenile court", "consider victim or parent statements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/j", some 21⟩, [⟨.permission, "juvenile court", "consider acceptance of personal responsibility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/k", some 22⟩, [⟨.permission, "juvenile court", "consider victim restitution and counseling efforts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/L", some 23⟩, [⟨.permission, "juvenile court", "consider sex offender treatment completion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/L/A", some 24⟩, [⟨.permission, "juvenile court", "consider treatment duration and extent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/L/B", some 25⟩, [⟨.permission, "juvenile court", "consider treatment provider reports and recommendations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/L/C", some 26⟩, [⟨.permission, "juvenile court", "consider compliance with treatment requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/L/D", some 27⟩, [⟨.permission, "juvenile court", "consider treatment quality and thoroughness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/m", some 28⟩, [⟨.permission, "juvenile court", "consider academic and employment history", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/n", some 29⟩, [⟨.permission, "juvenile court", "consider drug or alcohol use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/o", some 30⟩, [⟨.permission, "juvenile court", "consider history of indecency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/p", some 31⟩, [⟨.permission, "juvenile court", "consider compliance with supervision terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/q", some 32⟩, [⟨.permission, "juvenile court", "consider psychological examination results", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/r", some 33⟩, [⟨.permission, "juvenile court", "consider public protection from record existence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/s", some 34⟩, [⟨.permission, "juvenile court", "consider any other relevant factors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5", some 35⟩, [⟨.power, "juvenile court", "receive relevant evidence regardless of admissibility", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "relevant evidence", "evidence defined under ORS 40.150", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "6", some 36⟩, [⟨.right, "state", "have psychosexual evaluation conducted", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "state", "file notice of intent to evaluate", [], [], "", "", "", [], ""⟩,
        ⟨.power, "juvenile court", "direct selection of different evaluator", ["good cause shown"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "7", some 37⟩, [⟨.duty, "district attorney or juvenile department", "notify victim of petition and hearing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "8/a", some 39⟩, [], true⟩,
    ⟨⟨x18, "8/a/A", some 40⟩, [⟨.duty, "juvenile court", "hold hearing within specified period", [], [], "60 to 120 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "8/a/B", some 41⟩, [⟨.duty, "juvenile court", "hold hearing within specified period", [], [], "90 to 150 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "8/b", some 42⟩, [⟨.power, "juvenile court", "extend time for hearing", ["good cause shown"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "9/a", some 44⟩, [⟨.duty, "juvenile court", "grant petition", ["clear and convincing proof"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "9/b", some 45⟩, [⟨.prohibition, "juvenile court", "grant petition", [], [], "before jurisdiction is terminated", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "10", some 46⟩, [⟨.duty, "relieved juvenile offender", "send certified order to State Police", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "11", some 47⟩, [⟨.permission, "state and juvenile offender", "stipulate no petition for relief", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "12", some 48⟩, [⟨.duty, "court", "appoint counsel for petitioner", ["requested", "under (2)(b) pre-termination"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 39, some 40, some 41, some 42, some 44, some 45, some 46, some 47, some 48]⟩

noncomputable def c_s163A_135 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], true⟩,
    ⟨⟨x19, "1/a", some 1⟩, [⟨.procedure, "in-state resident juvenile offender", "file relief petition in juvenile court", [], [], "", "", "county of residence", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b", some 2⟩, [⟨.procedure, "out-of-state resident juvenile offender", "file relief petition in juvenile court", [], [], "", "", "county of school or work", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 3⟩, [], true⟩,
    ⟨⟨x19, "2/a", some 4⟩, [⟨.procedure, "out-of-state Class A/B offender", "file petition", [], [], "at least 2 years post-termination", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2/b", some 5⟩, [⟨.procedure, "out-of-state Class C offender", "file petition", [], [], "at least 30 days pre-termination", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 6⟩, [], true⟩,
    ⟨⟨x19, "3/a", some 7⟩, [⟨.duty, "juvenile offender petitioner", "submit release for juvenile court petition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/b", some 8⟩, [⟨.duty, "juvenile offender petitioner", "submit release for dispositional report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/c", some 9⟩, [⟨.duty, "juvenile offender petitioner", "submit release for adjudication order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/d", some 10⟩, [⟨.duty, "juvenile offender petitioner", "submit release for other court documents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/e", some 11⟩, [⟨.duty, "juvenile offender petitioner", "submit release for police report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/f", some 12⟩, [⟨.duty, "juvenile offender petitioner", "submit release for jurisdiction termination order", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3/g", some 13⟩, [⟨.duty, "juvenile offender petitioner", "submit release for treatment records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 14⟩, [⟨.duty, "juvenile offender petitioner", "prove rehabilitation and safety clearly", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "5", some 15⟩, [⟨.duty, "court", "hold hearing", [], ["continuance for good cause", "t:90 to 150 days"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6", some 16⟩, [⟨.prohibition, "court", "grant petition for waiver-eligible act", [], ["public safety interest"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "7", some 17⟩, [⟨.exemption, "lifetime registrant in offense jurisdiction", "exemption from section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "8", some 18⟩, [⟨.power, "court", "receive relevant evidence regardless of admissibility", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "relevant evidence", "evidence defined under ORS 40.150", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "9", some 19⟩, [⟨.duty, "court", "enter order relieving duty to report", ["satisfied by clear and convincing evidence"], [], "", "", "", [], ""⟩,
        ⟨.duty, "relieved person", "send certified order to State Police", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s163A_140 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.exemption, "qualifying sex offender", "not required to report", ["all conditions in subsections satisfied"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x20, "1/a/A", some 2⟩, [⟨.definition, "qualifying conviction", "conviction of rape in third degree", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/a/B", some 3⟩, [⟨.definition, "qualifying conviction", "conviction of sodomy in third degree", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/a/C", some 4⟩, [⟨.definition, "qualifying conviction", "conviction of sexual abuse third degree", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/a/D", some 5⟩, [⟨.definition, "qualifying conviction", "conviction of sexual abuse second degree", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/a/E", some 6⟩, [⟨.definition, "qualifying conviction", "conviction of contributing to delinquency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/a/F", some 7⟩, [⟨.definition, "qualifying conviction", "conviction of sexual misconduct", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/a/G", some 8⟩, [⟨.definition, "qualifying conviction", "attempt to commit listed offense", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/b", some 9⟩, [⟨.definition, "qualifying finding", "found guilty except for insanity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/c", some 10⟩, [⟨.definition, "qualifying juvenile act", "juvenile adjudication for listed offense", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/d", some 11⟩, [⟨.definition, "qualifying parole", "paroled to Oregon after out-of-state conviction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/a", some 13⟩, [⟨.definition, "age difference condition", "person less than 5 years older", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/b", some 14⟩, [⟨.definition, "consent condition", "lack of consent solely age-based", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/c", some 15⟩, [⟨.definition, "victim age condition", "victim at least 14 years old", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/d", some 16⟩, [⟨.definition, "criminal history condition", "no other sex offense convictions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/e", some 17⟩, [⟨.definition, "victim identity condition", "each conviction involved same victim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 18⟩, [⟨.definition, "court order condition", "court enters relief order", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s163A_145 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.duty, "court", "determine if person required to report", ["convicted or adjudicated under ORS 163A.140 (1)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.duty, "court", "enter order relieving reporting requirement", [], ["court finds ineligibility", "parties stipulate"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/a", some 2⟩, [⟨.effect, "court finding of ineligibility", "precludes order relieving reporting requirement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/b", some 3⟩, [⟨.effect, "stipulation to report", "precludes order relieving reporting requirement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 4⟩, [⟨.duty, "state", "prove person ineligible under ORS 163A.140", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 5⟩, [⟨.duty, "relieved person", "send certified order to State Police", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s163A_150 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], true⟩,
    ⟨⟨x22, "1/a", some 1⟩, [⟨.duty, "person seeking relief", "file petition and serve district attorney", ["convicted or adjudicated in state"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/b", some 2⟩, [⟨.duty, "person seeking relief", "file petition, declaration and serve prosecutor", ["convicted or adjudicated in federal court"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 3⟩, [⟨.duty, "petitioner", "pay filing fee under ORS 21.135", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "court", "schedule hearing and notify parties", [], [], "more than 90 days after filing", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/a", some 5⟩, [⟨.duty, "district attorney", "determine whether contesting request for relief", [], [], "upon receipt of petition", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/b", some 6⟩, [⟨.duty, "district attorney", "submit relieving order to court", ["relief uncontested"], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "grant petition", ["relief uncontested"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/c", some 7⟩, [⟨.duty, "district attorney", "notify person of contest", ["relief contested"], [], "within 90 days of receipt", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 8⟩, [⟨.duty, "person seeking relief", "prove eligibility under ORS 163A.140", [], [], "", "", "at hearing", [], ""⟩], true⟩,
    ⟨⟨x22, "5/a", some 10⟩, [], true⟩,
    ⟨⟨x22, "5/a/A", some 11⟩, [⟨.permission, "victim of offense", "testify voluntarily upon request", [], [], "", "", "at hearing", [], ""⟩], true⟩,
    ⟨⟨x22, "5/a/B", some 12⟩, [⟨.right, "person seeking relief", "compel victim testimony by subpoena order", [], [], "", "", "at hearing", [], ""⟩], true⟩,
    ⟨⟨x22, "5/b", some 13⟩, [⟨.procedure, "person seeking relief", "serve subpoena motion on district attorney", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5/c", some 14⟩, [⟨.power, "court", "issue subpoena order", ["victim testimony is material and favorable"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "5/d", some 15⟩, [⟨.power, "court", "allow victim appear by approved device", ["court grants subpoena order"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "6/a", some 17⟩, [⟨.duty, "court", "grant request for relief", ["person proves eligibility by preponderance"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "6/b", some 18⟩, [⟨.duty, "court", "deny request for relief", ["court does not find eligibility"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "7/a", some 20⟩, [⟨.duty, "relieved person", "send certified order to State Police", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "7/b", some 21⟩, [⟨.duty, "Department of State Police", "remove sex offender information from LEDS", [], [], "upon receipt of order", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "8", some 22⟩, [⟨.effect, "subsection (6) order", "not subject to appeal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "9", some 23⟩, [⟨.exemption, "relief hearing", "Oregon Evidence Code and ORCP inapplicable", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 7, some 8, some 10, some 11, some 12, some 13, some 14, some 15, some 17, some 18, some 20, some 21, some 22, some 23]⟩

noncomputable def c_s163A_200 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [], true⟩,
    ⟨⟨x23, "1/a", some 1⟩, [⟨.duty, "PSRB and OHA", "provide records to Board of Parole", [], ["ORS 179.505"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/b", some 2⟩, [⟨.duty, "PSRB and OHA", "provide records to Board of Parole", [], ["ORS 179.505"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "1/c", some 3⟩, [⟨.duty, "PSRB and OHA", "provide records to Board of Parole", [], ["ORS 179.505"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 4⟩, [⟨.prohibition, "Board of Parole", "release obtained records to another", [], ["authorized by law"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s163A_205 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [], true⟩,
    ⟨⟨x24, "1/a", some 1⟩, [⟨.duty, "Oregon Health Authority", "provide records to PSRB", [], ["ORS 179.505"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/b", some 2⟩, [⟨.duty, "Oregon Health Authority", "provide records to PSRB", [], ["ORS 179.505"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/c", some 3⟩, [⟨.duty, "Oregon Health Authority", "provide records to PSRB", [], ["ORS 179.505"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 4⟩, [⟨.prohibition, "PSRB", "release obtained records to another", [], ["authorized by law"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s163A_210 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.power, "OYA and juvenile department", "disclose reports and materials to boards", [], ["ORS 419A.257"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s163A_215 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1/a", some 1⟩, [⟨.duty, "notifying or supervising agency", "release information necessary to protect public", [], [], "upon request", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/b", some 2⟩, [⟨.power, "notifying or supervising agency", "release sex offender information to police", ["in public interest"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/c", some 3⟩, [⟨.power, "notifying or supervising agency", "release sex offender information to public", [], [], "", "", "under subsections (2) to (4)", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 4⟩, [], true⟩,
    ⟨⟨x26, "2/a", some 5⟩, [⟨.duty, "Department of State Police", "release sex offender information on website", ["level three sex offender"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/b", some 6⟩, [], true⟩,
    ⟨⟨x26, "2/b/A", some 7⟩, [⟨.permission, "supervising or notifying agency", "release information to cohabitant", ["level three sex offender"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/b/B", some 8⟩, [⟨.permission, "supervising or notifying agency", "release information to significant associate", ["level three sex offender"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/b/C", some 9⟩, [⟨.permission, "supervising or notifying agency", "release information to neighbors and places", ["level three sex offender"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/b/D", some 10⟩, [⟨.permission, "supervising or notifying agency", "release information to care facility", ["level three sex offender"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/b/E", some 11⟩, [⟨.permission, "supervising or notifying agency", "release information to media sources", ["level three sex offender"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 12⟩, [⟨.prohibition, "Department of State Police", "use Internet for PSRB supervisee", ["level three sex offender"], ["authorized by supervising agency"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4", some 13⟩, [⟨.permission, "supervising or notifying agency", "release information under (2)(b)(A) to (D)", ["level two sex offender"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "5", some 14⟩, [⟨.permission, "supervising or notifying agency", "release information under (2)(b)(A)", ["level one sex offender"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "6", some 15⟩, [], true⟩,
    ⟨⟨x26, "6/a", some 16⟩, [⟨.definition, "notifying agency", "specified state, city, county, university police", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "6/b", some 17⟩, [⟨.definition, "sex offender information", "information determined by State Police rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "6/c", some 18⟩, [⟨.definition, "supervising agency", "governmental entity supervising reporting person", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s163A_220 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [], true⟩,
    ⟨⟨x27, "1", some 0⟩, [⟨.duty, "Department of State Police", "consider contracting with vendor for website", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.duty, "Department of State Police", "consider adding links to other websites", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s163A_225 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1/a", some 1⟩, [⟨.duty, "police agencies", "release only specified limited information", ["first time juvenile supervision"], ["otherwise provided in section"], "upon request", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/a/A", some 2⟩, [⟨.definition, "limited information", "offender name and year of birth", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/a/B", some 3⟩, [⟨.definition, "limited information", "name and zip code of residence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/a/C", some 4⟩, [⟨.definition, "limited information", "supervising contact name and phone number", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/a/D", some 5⟩, [⟨.definition, "limited information", "names of higher education institutions attended", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "1/b", some 6⟩, [⟨.duty, "OYA or juvenile department", "release information necessary to protect public", [], [], "upon request", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 7⟩, [⟨.duty, "police agencies", "release information necessary to protect public", [], ["first-time juvenile supervision limits"], "upon request", "", "", [], ""⟩,
        ⟨.prohibition, "releasing entity", "release identity of sex crime victim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3/a", some 9⟩, [⟨.power, "Department of State Police", "make information available without request", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of State Police", "make first-time supervisee information searchable only", [], [], "", "", "by offender name", [], ""⟩,
        ⟨.power, "Department of State Police", "choose accessibility manner for other offenders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3/b", some 12⟩, [⟨.prohibition, "Department of State Police", "use Internet to release information", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 9, some 12]⟩

noncomputable def c_s163A_230 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1/a", some 1⟩, [⟨.duty, "Law Enforcement Data System", "assign person registry identification number", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/b", some 2⟩, [⟨.duty, "State Police", "issue victim ID and registry ID", [], [], "upon request and verification", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/b/A", some 3⟩, [], true⟩,
    ⟨⟨x29, "1/b/B", some 4⟩, [], true⟩,
    ⟨⟨x29, "2", some 5⟩, [⟨.establishment, "Department of State Police", "establish toll-free victim telephone line", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of State Police", "operate telephone line during working hours", [], [], "", "", "within state", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 6⟩, [⟨.penalty, "victim", "access to telephone line revoked", ["victim misuses or publishes information"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 7⟩, [⟨.duty, "Department of State Police", "provide rights notice and telephone info", [], [], "upon parole or offender notification", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s163A_235 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.duty, "supervising or notification agency", "enter into agreements resolving concerns", [], [], "upon agency request", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1", some 0⟩, [⟨.definition, "community notification", "disclosure of information to public", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.definition, "supervising agency", "entity supervising person required to report", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s163A_005, c_s163A_010, c_s163A_015, c_s163A_020, c_s163A_025, c_s163A_030, c_s163A_035, c_s163A_040, c_s163A_045, c_s163A_050, c_s163A_055, c_s163A_060, c_s163A_065, c_s163A_100, c_s163A_105, c_s163A_110, c_s163A_115, c_s163A_125, c_s163A_130, c_s163A_135, c_s163A_140, c_s163A_145, c_s163A_150, c_s163A_200, c_s163A_205, c_s163A_210, c_s163A_215, c_s163A_220, c_s163A_225, c_s163A_230, c_s163A_235]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s163A_005, c_s163A_010, c_s163A_015, c_s163A_020, c_s163A_025, c_s163A_030, c_s163A_035, c_s163A_040, c_s163A_045, c_s163A_050, c_s163A_055, c_s163A_060, c_s163A_065, c_s163A_100, c_s163A_105].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s163A_110, c_s163A_115, c_s163A_125, c_s163A_130, c_s163A_135, c_s163A_140, c_s163A_145, c_s163A_150, c_s163A_200, c_s163A_205, c_s163A_210, c_s163A_215, c_s163A_220, c_s163A_225, c_s163A_230, c_s163A_235].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T163A.N0
