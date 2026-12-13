import UsLaw.Kernel.Norm
import States.OR.Const.TXI_A.S0

namespace States.OR.Rules.Const.TXI_A.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Const.TXI_A.«s1»
noncomputable abbrev x1 : Sec := States.OR.Const.TXI_A.«s2»
noncomputable abbrev x2 : Sec := States.OR.Const.TXI_A.«s3»
noncomputable abbrev x3 : Sec := States.OR.Const.TXI_A.«s4»
noncomputable abbrev x4 : Sec := States.OR.Const.TXI_A.«s5»
noncomputable abbrev x5 : Sec := States.OR.Const.TXI_A.«s6»

noncomputable def c_s1 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.power, "State of Oregon", "lend credit for War Veterans' Fund", [], [], "", "up to 8 percent cash value", "", [], ""⟩,
        ⟨.procedure, "State of Oregon", "require secured repayment for fund advancement", [], ["appropriations under paragraphs a to e"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.appropriation, "Director of Veterans' Affairs", "aid veterans' organizations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.appropriation, "Director of Veterans' Affairs", "train county service officers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/c", some 3⟩, [⟨.appropriation, "Director of Veterans' Affairs", "aid counties with veterans' service programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/d", some 4⟩, [⟨.appropriation, "Director of Veterans' Affairs", "perform duties as conservator of estates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/e", some 5⟩, [⟨.appropriation, "Director of Veterans' Affairs", "provide services to veterans and survivors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 6⟩, [⟨.power, "Director of Veterans' Affairs", "establish loan standards and priorities", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s2 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.power, "State of Oregon", "issue bonds for War Veterans' Fund", [], [], "", "amount authorized by section 1", "", [], ""⟩,
        ⟨.effect, "bonds", "direct obligations of state", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s3 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.prohibition, "any person", "receive War Veterans' Fund money", [], ["qualified veterans and eligible spouses"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.right, "veteran", "receive loan", ["resides in Oregon at application"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.right, "veteran", "receive loan", ["veteran defined by Oregon law"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c", some 3⟩, [⟨.right, "veteran", "receive loan", ["honorable active duty service"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/d", some 4⟩, [⟨.right, "veteran", "receive loan", ["satisfies funding source requirements"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a", some 6⟩, [⟨.right, "spouse of qualified veteran", "receive loan", ["MIA or POW", "resides in Oregon"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/b", some 7⟩, [⟨.right, "surviving spouse", "receive loan", ["veteran died on active duty"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/c", some 8⟩, [⟨.effect, "surviving spouse eligibility", "terminates upon remarriage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 9⟩, [⟨.definition, "active duty", "active service excluding certain schooling", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s4 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.duty, "State of Oregon", "levy annual ad valorem property tax", [], [], "", "not to exceed 2 mills", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s5 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.effect, "conflicting constitutional provisions", "repealed to extent of conflict", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s6 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.power, "State of Oregon", "issue refunding bonds", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "State of Oregon", "exceed aggregate bond limitation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s1, c_s2, c_s3, c_s4, c_s5, c_s6]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s1, c_s2, c_s3, c_s4, c_s5, c_s6].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Const.TXI_A.N0
