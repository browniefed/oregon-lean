import UsLaw.Kernel.Norm
import States.OR.Code.T133.S0

namespace States.OR.Rules.Code.T133.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T133.«s133.837»
noncomputable abbrev x1 : Sec := States.OR.Code.T133.«s133.839»
noncomputable abbrev x2 : Sec := States.OR.Code.T133.«s133.843»
noncomputable abbrev x3 : Sec := States.OR.Code.T133.«s133.845»
noncomputable abbrev x4 : Sec := States.OR.Code.T133.«s133.847»
noncomputable abbrev x5 : Sec := States.OR.Code.T133.«s133.853»
noncomputable abbrev x6 : Sec := States.OR.Code.T133.«s133.855»
noncomputable abbrev x7 : Sec := States.OR.Code.T133.«s133.857»
noncomputable abbrev x8 : Sec := States.OR.Code.T133.«s133.865»
noncomputable abbrev x9 : Sec := States.OR.Code.T133.«s133.870»
noncomputable abbrev x10 : Sec := States.OR.Code.T133.«s133.875»
noncomputable abbrev x11 : Sec := States.OR.Code.T133.«s133.992»

noncomputable def c_s133_837 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.power, "district attorney", "appoint agent to secure return upon waiver", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "state", "audit and pay agent accounts per 133.857", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s133_839 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.exemption, "extradited person", "civil process for same facts", [], [], "until conviction or reasonable return opportunity", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s133_843 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.right, "arrested person", "waive warrant and extradition procedures in writing", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "judge", "inform person of extradition and habeas rights", [], [], "before waiver executed", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a", some 2⟩, [⟨.duty, "judge", "forward consent to Governor; direct prisoner delivery", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/b", some 3⟩, [⟨.right, "accused person", "submit voluntarily to agent's custody", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/c", some 4⟩, [⟨.effect, "waiver procedure", "is not exclusive and does not limit powers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 5⟩, [⟨.power, "law enforcement agency", "deliver person without warrant to agent", ["prior waiver signed", "authenticated waiver received"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/a", some 6⟩, [], true⟩,
    ⟨⟨x2, "3/b", some 7⟩, [], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s133_845 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.effect, "ORS 133.743 to 133.857", "does not waive Oregon jurisdiction or custody", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s133_847 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.permission, "state", "try extradited person for other crimes", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s133_853 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.purpose, "ORS 133.743 to 133.855", "construed to make uniform law of states", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s133_855 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.definition, "Uniform Criminal Extradition Act", "ORS 133.743 to 133.833 and 133.839 to 133.855", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s133_857 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.appropriation, "state", "pay audited agent necessary expenses", ["approved by Governor"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s133_865 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.establishment, "Arrest and Return Account", "established separate from General Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.appropriation, "moneys in account", "continuously appropriated to Governor for extradition", [], ["subsection (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.appropriation, "moneys deposited under ORS 144.605", "continuously appropriated to Governor for retaking", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s133_870 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.prohibition, "law enforcement agency", "release booking photo", [], ["subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [], true⟩,
    ⟨⟨x9, "2/a", some 2⟩, [⟨.permission, "law enforcement agency", "release booking photo to depicted person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/b", some 3⟩, [⟨.permission, "law enforcement agency", "release booking photo to another agency", [], [], "", "", "law enforcement purpose", [], ""⟩], true⟩,
    ⟨⟨x9, "2/c", some 4⟩, [⟨.permission, "law enforcement agency", "release booking photo to public", ["law enforcement purpose determined"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/d", some 5⟩, [⟨.permission, "law enforcement agency", "release booking photo to state mental hospital", ["depicted person admitted"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/e", some 6⟩, [⟨.permission, "law enforcement agency", "release booking photo to proceeding party", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/f", some 7⟩, [⟨.permission, "law enforcement agency", "release booking photo to offense victim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/g", some 8⟩, [⟨.permission, "law enforcement agency", "release booking photo to court", ["part of pretrial release process"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/h", some 9⟩, [⟨.permission, "law enforcement agency", "release booking photo to licensed investigator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/i", some 10⟩, [⟨.permission, "law enforcement agency", "release booking photo upon conviction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 11⟩, [], true⟩,
    ⟨⟨x9, "3/a", some 12⟩, [⟨.definition, "Booking photo", "photograph taken for identification upon booking", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/b", some 13⟩, [⟨.definition, "Law enforcement agency", "meaning given in ORS 131.915", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3/c", some 14⟩, [⟨.definition, "Law enforcement officer", "officer, deputy, member or employee", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s133_875 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [⟨.duty, "publish-for-pay publication", "remove and destroy booking photo", [], ["subsection (2)"], "within 30 calendar days", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [⟨.prohibition, "publish-for-pay publication", "condition removal on fee over $50", [], ["subsection (2)"], "", "maximum $50", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x10, "1/c/A", some 4⟩, [⟨.effect, "publish-for-pay publication", "liable for legal costs and attorney fees", ["fails to remove as required"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/c/B", some 5⟩, [⟨.penalty, "publish-for-pay publication", "statutory damages of $500 per day", ["photo visible after 30-day deadline"], [], "", "$500 per day", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/a", some 7⟩, [⟨.duty, "publish-for-pay publication", "remove and destroy booking photo", ["subparagraphs (A) and (B) satisfied"], [], "within seven calendar days", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/a/A", some 8⟩, [], true⟩,
    ⟨⟨x10, "2/a/B", some 9⟩, [], true⟩,
    ⟨⟨x10, "2/b", some 10⟩, [⟨.prohibition, "publish-for-pay publication", "condition removal on payment of fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/c", some 11⟩, [], true⟩,
    ⟨⟨x10, "2/c/A", some 12⟩, [⟨.effect, "publish-for-pay publication", "liable for legal costs and attorney fees", ["fails to remove as required"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/c/B", some 13⟩, [⟨.penalty, "publish-for-pay publication", "statutory damages of $1,000 per day", ["photo visible after seven-day deadline"], [], "", "$1,000 per day", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2/d", some 14⟩, [⟨.penalty, "publish-for-pay publication", "prosecuted as theft by deception", ["seeking fee for photo removal"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 15⟩, [], true⟩,
    ⟨⟨x10, "3/a", some 16⟩, [⟨.definition, "Booking photo", "photograph taken for identification upon booking", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3/b", some 17⟩, [⟨.definition, "Publish-for-pay publication", "publication requiring fee to delete photo", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17]⟩

noncomputable def c_s133_992 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.penalty, "person", "Class A misdemeanor", ["maliciously causing warrant without probable cause"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.penalty, "person", "Class A misdemeanor", ["knowingly falsely certifying information or complaint"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s133_837, c_s133_839, c_s133_843, c_s133_845, c_s133_847, c_s133_853, c_s133_855, c_s133_857, c_s133_865, c_s133_870, c_s133_875, c_s133_992]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s133_837, c_s133_839, c_s133_843, c_s133_845, c_s133_847, c_s133_853, c_s133_855, c_s133_857, c_s133_865, c_s133_870, c_s133_875, c_s133_992].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T133.N1
