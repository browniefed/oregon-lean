import UsLaw.Kernel.Norm
import States.OR.Code.T661.S0

namespace States.OR.Rules.Code.T661.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T661.«s661.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T661.«s661.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T661.«s661.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T661.«s661.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T661.«s661.045»
noncomputable abbrev x5 : Sec := States.OR.Code.T661.«s661.210»
noncomputable abbrev x6 : Sec := States.OR.Code.T661.«s661.220»
noncomputable abbrev x7 : Sec := States.OR.Code.T661.«s661.230»
noncomputable abbrev x8 : Sec := States.OR.Code.T661.«s661.250»
noncomputable abbrev x9 : Sec := States.OR.Code.T661.«s661.260»
noncomputable abbrev x10 : Sec := States.OR.Code.T661.«s661.270»
noncomputable abbrev x11 : Sec := States.OR.Code.T661.«s661.280»
noncomputable abbrev x12 : Sec := States.OR.Code.T661.«s661.990»

noncomputable def c_s661_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.right, "working men and women", "organize and carry on labor unions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s661_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.effect, "labor of a human being", "not a commodity or article", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.effect, "right to enter employment relation", "personal and not property right", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s661_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.prohibition, "court of this state", "indict, prosecute or try lawful combination", [], ["act itself forbidden if single"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s661_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.prohibition, "collective bargaining agent", "charge fees creating excessive fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "collective bargaining agent", "keep accurate books itemizing receipts expenditures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.right, "union member", "inspect books, records, accounts and accounting", [], [], "at all reasonable times", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 3⟩, [⟨.power, "circuit courts and judges", "enforce section through injunctions and orders", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s661_045 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.purpose, "State of Oregon", "allow private union security agreements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.purpose, "Legislative Assembly", "exercise authority under NLRA section 14(b)", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s661_210 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [], true⟩,
    ⟨⟨x5, "1", some 0⟩, [⟨.prohibition, "person", "counterfeit, imitate, utter or circulate label", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.prohibition, "person", "possess goods with counterfeit label intended sale", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.prohibition, "person", "knowingly sell goods with counterfeit label", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.prohibition, "person", "possess packaged goods with counterfeit label", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s661_220 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.prohibition, "person", "unauthorizedly use or display genuine union label", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.prohibition, "person", "unauthorizedly use union name or seal", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s661_230 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.permission, "person, association or union", "file application to register label or mark", [], [], "", "", "Secretary of State", [], ""⟩,
        ⟨.duty, "Secretary of State", "evaluate application under ORS 647.029 and 647.035", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "determine whether mark is in use", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Secretary of State", "issue certificate of registration under ORS 647.045", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [], true⟩,
    ⟨⟨x7, "2/a", some 2⟩, [⟨.effect, "certificate of registration", "effective for term in ORS 647.055", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b", some 3⟩, [⟨.effect, "certificate of registration", "subject to renewal under ORS 647.055", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/c", some 4⟩, [⟨.effect, "certificate of registration", "subject to cancellation under ORS 647.075", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 5⟩, [⟨.duty, "Secretary of State", "collect fees under ORS 647.009", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 6⟩, [⟨.effect, "certificate of registration", "has same effect as mark certificate", [], [], "", "", "court action in this state", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 7⟩, [⟨.duty, "person", "bring action under ORS 647.077 procedures", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s661_250 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [⟨.right, "person, association or union", "bring action enjoining counterfeit marks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.right, "person, association or union", "bring action enjoining unauthorized genuine mark use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 3⟩, [⟨.power, "court", "grant injunction restraining counterfeit or unauthorized use", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "award plaintiff just and reasonable damages", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "require defendants to pay all derived profits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 4⟩, [⟨.duty, "court", "order delivery of counterfeits for destruction", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s661_260 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.effect, "person making false registration representation", "liable in damages to injured entitled party", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.penalty, "person making false registration representation", "Class C misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s661_270 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.right, "officer or member", "commence and prosecute suits for association", ["association or union unincorporated"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s661_280 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.power, "court", "award reasonable attorney fees to prevailing party", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s661_990 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.penalty, "violator of ORS 661.040", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.penalty, "violator of ORS 661.210 or 661.220", "Class C misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s661_010, c_s661_020, c_s661_030, c_s661_040, c_s661_045, c_s661_210, c_s661_220, c_s661_230, c_s661_250, c_s661_260, c_s661_270, c_s661_280, c_s661_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s661_010, c_s661_020, c_s661_030, c_s661_040, c_s661_045, c_s661_210, c_s661_220, c_s661_230, c_s661_250, c_s661_260, c_s661_270, c_s661_280, c_s661_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T661.N0
