import UsLaw.Kernel.Norm
import States.OR.Code.T129.S0

namespace States.OR.Rules.Code.T129.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T129.«s129.200»
noncomputable abbrev x1 : Sec := States.OR.Code.T129.«s129.205»
noncomputable abbrev x2 : Sec := States.OR.Code.T129.«s129.210»
noncomputable abbrev x3 : Sec := States.OR.Code.T129.«s129.215»
noncomputable abbrev x4 : Sec := States.OR.Code.T129.«s129.220»
noncomputable abbrev x5 : Sec := States.OR.Code.T129.«s129.225»
noncomputable abbrev x6 : Sec := States.OR.Code.T129.«s129.250»
noncomputable abbrev x7 : Sec := States.OR.Code.T129.«s129.255»
noncomputable abbrev x8 : Sec := States.OR.Code.T129.«s129.270»
noncomputable abbrev x9 : Sec := States.OR.Code.T129.«s129.275»
noncomputable abbrev x10 : Sec := States.OR.Code.T129.«s129.280»
noncomputable abbrev x11 : Sec := States.OR.Code.T129.«s129.300»
noncomputable abbrev x12 : Sec := States.OR.Code.T129.«s129.305»
noncomputable abbrev x13 : Sec := States.OR.Code.T129.«s129.308»
noncomputable abbrev x14 : Sec := States.OR.Code.T129.«s129.310»
noncomputable abbrev x15 : Sec := States.OR.Code.T129.«s129.315»
noncomputable abbrev x16 : Sec := States.OR.Code.T129.«s129.320»
noncomputable abbrev x17 : Sec := States.OR.Code.T129.«s129.325»
noncomputable abbrev x18 : Sec := States.OR.Code.T129.«s129.350»
noncomputable abbrev x19 : Sec := States.OR.Code.T129.«s129.355»
noncomputable abbrev x20 : Sec := States.OR.Code.T129.«s129.360»
noncomputable abbrev x21 : Sec := States.OR.Code.T129.«s129.365»
noncomputable abbrev x22 : Sec := States.OR.Code.T129.«s129.370»
noncomputable abbrev x23 : Sec := States.OR.Code.T129.«s129.375»
noncomputable abbrev x24 : Sec := States.OR.Code.T129.«s129.380»
noncomputable abbrev x25 : Sec := States.OR.Code.T129.«s129.385»
noncomputable abbrev x26 : Sec := States.OR.Code.T129.«s129.400»
noncomputable abbrev x27 : Sec := States.OR.Code.T129.«s129.405»
noncomputable abbrev x28 : Sec := States.OR.Code.T129.«s129.410»
noncomputable abbrev x29 : Sec := States.OR.Code.T129.«s129.415»
noncomputable abbrev x30 : Sec := States.OR.Code.T129.«s129.420»
noncomputable abbrev x31 : Sec := States.OR.Code.T129.«s129.425»
noncomputable abbrev x32 : Sec := States.OR.Code.T129.«s129.450»

noncomputable def c_s129_200 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.definition, "Uniform Principal and Income Act", "ORS chapter 129", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s129_205 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], true⟩,
    ⟨⟨x1, "1", some 0⟩, [⟨.definition, "Accounting period", "calendar year or fiduciary-selected 12-month period", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.definition, "Beneficiary", "heir, devisee, income beneficiary or remainder beneficiary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [⟨.definition, "Fiduciary", "personal representative or trustee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 3⟩, [⟨.definition, "Income", "money or property received as current return", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "5", some 4⟩, [⟨.definition, "Income beneficiary", "person payable net income of trust", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "6", some 5⟩, [⟨.definition, "Income interest", "right of beneficiary to net income", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "7", some 6⟩, [⟨.definition, "Mandatory income interest", "right to net income required distributed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "8", some 7⟩, [⟨.definition, "Net income", "allocated receipts minus disbursements plus/minus transfers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "9", some 8⟩, [⟨.definition, "Person", "individual or legal or commercial entity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "10", some 9⟩, [⟨.definition, "Principal", "property held for remainder beneficiary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "11", some 10⟩, [⟨.definition, "Remainder beneficiary", "person entitled to principal when interest ends", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "12", some 11⟩, [⟨.definition, "Terms of a trust", "manifestation of intent of settlor or decedent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "13", some 12⟩, [⟨.definition, "Trustee", "original, additional or successor trustee", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s129_210 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.duty, "fiduciary", "administer trust under terms or will", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.permission, "fiduciary", "administer trust exercising discretionary power", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c", some 3⟩, [⟨.duty, "fiduciary", "administer trust in accordance with chapter", [], ["contrary terms, will, or discretionary power"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/d", some 4⟩, [⟨.duty, "fiduciary", "allocate receipt or disbursement to principal", [], ["terms or chapter provide allocating rule"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 5⟩, [⟨.duty, "fiduciary", "administer trust or estate impartially", [], ["terms or will manifest favoring intent"], "", "", "", [], ""⟩,
        ⟨.effect, "determination under chapter", "presumed fair and reasonable to beneficiaries", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s129_215 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.power, "trustee", "adjust between principal and income", ["prudent investor", "refers to income", "unable to comply"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "trustee", "consider all relevant factors", [], [], "", "", "ORS 129.215 (1) adjustment", [], ""⟩], true⟩,
    ⟨⟨x3, "2/a", some 2⟩, [⟨.effect, "relevant factor", "nature, purpose, expected duration of trust", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 3⟩, [⟨.effect, "relevant factor", "intent of settlor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/c", some 4⟩, [⟨.effect, "relevant factor", "identity and circumstances of beneficiaries", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/d", some 5⟩, [⟨.effect, "relevant factor", "needs for liquidity, regularity, preservation, appreciation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/e", some 6⟩, [⟨.effect, "relevant factor", "trust assets composition, use, and origin", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/f", some 7⟩, [⟨.effect, "relevant factor", "allocated net income and principal asset values", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/g", some 8⟩, [⟨.effect, "relevant factor", "power to invade principal or accumulate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/h", some 9⟩, [⟨.effect, "relevant factor", "effect of economic conditions, inflation, deflation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/i", some 10⟩, [⟨.effect, "relevant factor", "anticipated tax consequences of adjustment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 11⟩, [], true⟩,
    ⟨⟨x3, "3/a", some 12⟩, [⟨.prohibition, "relevant factor", "adjust diminishing income interest of spouse", ["marital deduction would be allowed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/b", some 13⟩, [⟨.prohibition, "relevant factor", "adjust reducing actuarial value of interest", ["intended to qualify gift tax exclusion"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/c", some 14⟩, [⟨.prohibition, "relevant factor", "adjust changing fixed annuity or fraction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/d", some 15⟩, [⟨.prohibition, "relevant factor", "adjust from charitable set-aside amount", [], ["both income and principal set aside"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/e", some 16⟩, [⟨.prohibition, "relevant factor", "adjust if individual treated as owner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/f", some 17⟩, [⟨.prohibition, "relevant factor", "adjust if assets included in estate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/g", some 18⟩, [⟨.prohibition, "relevant factor", "adjust if trustee is a beneficiary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/h", some 19⟩, [⟨.prohibition, "relevant factor", "adjust if power released upon conversion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 20⟩, [⟨.power, "cotrustee", "make adjustment", ["subsection (3)(e)-(h) applies", "permitted by terms"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 21⟩, [⟨.power, "trustee", "release adjustment power permanently or temporarily", ["uncertain of subsection (3) tax results"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "6", some 22⟩, [⟨.effect, "trust terms limiting adjustment power", "do not affect section", [], ["terms clearly intended to deny power"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s129_220 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.prohibition, "court", "order fiduciary change discretionary power decision", [], ["decision was abuse of discretion"], "", "", "", [], ""⟩,
        ⟨.effect, "fiduciary's decision", "not abuse merely because court differed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [], true⟩,
    ⟨⟨x4, "2/a", some 2⟩, [⟨.effect, "fiduciary decisions subject to review", "decision transferring between principal and income", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2/b", some 3⟩, [⟨.effect, "fiduciary decisions subject to review", "decision regarding relevant factors and weight", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 4⟩, [], true⟩,
    ⟨⟨x4, "3/a", some 5⟩, [⟨.duty, "court", "order distribution restoring beneficiary", ["abuse resulted in insufficient distribution"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/b", some 6⟩, [⟨.duty, "court", "order withholding from distributions or return", ["abuse resulted in excessive distribution"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3/c", some 7⟩, [⟨.power, "court", "order fiduciary pay from own funds", ["unable to restore under (a)-(b)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 10⟩, [⟨.power, "court", "instruct fiduciary on proposed discretionary decision", ["petition filed by fiduciary"], [], "", "", "", [], ""⟩,
        ⟨.duty, "challenging beneficiary", "establish proposed action abuses discretion", ["fiduciary petition contains required disclosures"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 10]⟩

noncomputable def c_s129_225 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.definition, "beneficiary", "person with interest and legal capacity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/a", some 2⟩, [⟨.power, "trustee", "release adjustment power and convert to unitrust", [], ["expressly prohibited by trust terms"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/b", some 3⟩, [⟨.duty, "trustee", "give written notice to beneficiaries", [], [], "at least 60 days before", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2/c", some 4⟩, [⟨.prohibition, "trustee", "convert trust to unitrust", ["beneficiary objects in writing within 60 days"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 5⟩, [⟨.right, "trustee or beneficiary", "file petition for conversion to unitrust", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "order requested conversion to unitrust", ["accurately carries intent", "consistent with duties"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 6⟩, [], true⟩,
    ⟨⟨x5, "4/a", some 7⟩, [⟨.duty, "trustee", "invest as prudent investor seeking total return", [], [], "", "", "after conversion to unitrust", [], ""⟩], true⟩,
    ⟨⟨x5, "4/b", some 8⟩, [⟨.duty, "trustee", "make regular distributions under trust terms", [], [], "", "", "after conversion to unitrust", [], ""⟩,
        ⟨.effect, "trust income distribution provisions", "construed as four percent annual unitrust", [], [], "", "4 percent", "after conversion to unitrust", [], ""⟩], true⟩,
    ⟨⟨x5, "4/c", some 9⟩, [⟨.duty, "trustee", "use asset value on first business day", [], [], "", "", "after conversion to unitrust", [], ""⟩,
        ⟨.power, "trustee", "determine proration, contributions, estimates, omissions, administration", [], [], "", "", "after conversion to unitrust", [], ""⟩], true⟩,
    ⟨⟨x5, "4/d", some 10⟩, [⟨.prohibition, "fiduciary", "deduct expenses from unitrust distribution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4/e", some 11⟩, [⟨.procedure, "fiduciary", "pay distribution from net income, gains, principal", [], ["otherwise provided by trust terms"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4/f", some 12⟩, [⟨.effect, "conversion to unitrust", "does not affect principal distribution provisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 13⟩, [⟨.right, "trustee or beneficiary", "file petition for court order", [], [], "", "", "net income, valuation period, reconversion", [], ""⟩], true⟩,
    ⟨⟨x5, "5/a", some 14⟩, [⟨.power, "court", "order excess net income distribution", ["necessary to preserve tax benefit"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/b", some 15⟩, [⟨.power, "court", "select calculation period other than three years", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/c", some 16⟩, [⟨.power, "court", "order reconversion from unitrust", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "ORS 129.215 (1) adjustment power", "revived upon ordered reconversion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6", some 17⟩, [], true⟩,
    ⟨⟨x5, "6/a", some 18⟩, [⟨.prohibition, "trustee", "exercise unitrust power", ["permanently set aside for charitable deduction"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6/b", some 19⟩, [⟨.prohibition, "trustee", "exercise unitrust power", ["causes individual treated as owner"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6/c", some 20⟩, [⟨.prohibition, "trustee", "exercise unitrust power", ["causes assets subject to estate tax"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6/d", some 21⟩, [⟨.prohibition, "trustee", "exercise unitrust power", ["results in disallowance of marital deduction"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6/e", some 22⟩, [⟨.prohibition, "trustee", "exercise unitrust power", ["trustee is beneficiary of trust"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "7", some 23⟩, [⟨.power, "cotrustee", "possess and exercise unitrust powers", ["subsection (6) applies to other trustee"], [], "", "", "", [], ""⟩,
        ⟨.right, "trustee", "file petition requesting court order action", ["subsection (6) restricts all trustees"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23]⟩

noncomputable def c_s129_250 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [], true⟩,
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "fiduciary", "determine net income and net principal receipts", [], [], "", "", "specifically given property", [], ""⟩,
        ⟨.duty, "fiduciary", "distribute net income and principal receipts", [], [], "", "", "specifically given property", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [], true⟩,
    ⟨⟨x6, "2/a", some 2⟩, [⟨.duty, "fiduciary", "include income from property discharging liabilities", [], [], "", "", "remaining net income determination", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b", some 3⟩, [⟨.power, "fiduciary", "pay fees, costs, expenses, tax interest", [], [], "", "", "remaining net income determination", [], ""⟩,
        ⟨.prohibition, "fiduciary", "pay expenses from marital/charitable deduction income", ["causes reduction or loss of deduction"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/c", some 4⟩, [⟨.duty, "fiduciary", "pay debts, funeral, expenses, taxes from principal", [], [], "", "", "remaining net income determination", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 5⟩, [⟨.duty, "fiduciary", "distribute interest or amount on pecuniary amount", [], [], "", "", "outright pecuniary gift", [], ""⟩,
        ⟨.duty, "fiduciary", "distribute applicable law interest or amount", ["post-interest gift", "trust silent"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 6⟩, [⟨.duty, "fiduciary", "distribute remaining net income under ORS 129.255", [], [], "", "", "remaining net income", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 7⟩, [⟨.prohibition, "fiduciary", "reduce receipts for ORS 129.400/405 payment", [], ["payable from other assets or third-party"], "", "", "", [], ""⟩,
        ⟨.procedure, "fiduciary", "determine net income and principal receipts", [], [], "", "", "specifically given property", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s129_255 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.right, "beneficiary in ORS 129.250(4)", "fractional share of net income", [], [], "", "", "", [], ""⟩,
        ⟨.right, "beneficiary in ORS 129.250(4)", "undistributed net income since terminating event", ["multiple distributions of assets"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [], true⟩,
    ⟨⟨x7, "2/a", some 2⟩, [⟨.right, "beneficiary", "net income share based on assets", [], [], "", "", "immediately before distribution date", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b", some 3⟩, [⟨.procedure, "fiduciary", "calculate interest excluding specific gifts, pecuniary", [], [], "", "", "undistributed principal assets", [], ""⟩], true⟩,
    ⟨⟨x7, "2/c", some 4⟩, [⟨.procedure, "fiduciary", "calculate interest on aggregate asset value", [], [], "", "", "undistributed principal assets", [], ""⟩], true⟩,
    ⟨⟨x7, "2/d", some 5⟩, [⟨.power, "fiduciary", "use asset calculation date as distribution date", ["reasonably near actual distribution date"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 6⟩, [⟨.duty, "fiduciary", "maintain records of beneficiary income interests", ["undistributed collected net income remains"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 7⟩, [⟨.power, "fiduciary", "apply rules to realized net gain/loss", ["section applies to asset's income"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s129_270 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.right, "income beneficiary", "net income from start of income interest", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "income interest", "begins on trust date or asset date", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [], true⟩,
    ⟨⟨x8, "2/a", some 2⟩, [⟨.effect, "asset", "subject to trust on transfer date", [], [], "", "", "transferred during transferor's life", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b", some 3⟩, [⟨.effect, "asset", "subject to trust on testator's death", [], [], "", "", "transfer by will", [], ""⟩], true⟩,
    ⟨⟨x8, "2/c", some 4⟩, [⟨.effect, "asset", "subject to trust on individual's death", [], [], "", "", "transferred by third party", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 5⟩, [⟨.effect, "asset", "subject to successive interest day after end", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 6⟩, [⟨.effect, "income interest", "ends day before death or terminating event", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s129_275 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "trustee", "allocate income receipt or disbursement to principal", ["due date before death or interest"], ["ORS 129.250(1) applies"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.duty, "trustee", "allocate receipt or disbursement to income", ["periodic due date on/after start"], [], "", "", "", [], ""⟩,
        ⟨.duty, "trustee", "treat nonperiodic receipt as accruing daily; allocate", [], [], "", "", "accruing before death to principal", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.effect, "item of income or obligation", "due on required payment date", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "entity distributions", "deemed due on determination or declaration date", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "periodic due date", "regular intervals under lease, interest, or custom", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s129_280 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.definition, "undistributed income", "net income received before interest ends", [], ["due, accrued, or added to principal"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.duty, "trustee", "pay undistributed income to beneficiary or estate", ["mandatory income interest ends"], ["beneficiary power to revoke over 5%"], "", "", "", [], ""⟩,
        ⟨.duty, "trustee", "add revocable portion's income to principal", ["power to revoke over 5%"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.duty, "trustee", "prorate final payment of annuity or fraction", ["required by applicable tax law"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s129_300 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.definition, "entity", "corporation, partnership, LLC, RIC, REIT, organization", [], ["trust, estate, business, asset-backed security"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.duty, "trustee", "allocate money received from entity to income", [], ["otherwise provided in section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [], true⟩,
    ⟨⟨x11, "3/a", some 3⟩, [⟨.duty, "trustee", "allocate property other than money to principal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/b", some 4⟩, [⟨.duty, "trustee", "allocate money received for trust interest to principal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/c", some 5⟩, [⟨.duty, "trustee", "allocate money in total/partial liquidation to principal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/d", some 6⟩, [⟨.duty, "trustee", "allocate RIC or REIT capital gain to principal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 7⟩, [], true⟩,
    ⟨⟨x11, "4/a", some 8⟩, [⟨.effect, "money", "received in partial liquidation", ["entity indicates partial liquidation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4/b", some 9⟩, [⟨.effect, "money", "received in partial liquidation", ["distribution exceeds 20 percent gross assets"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 10⟩, [⟨.exemption, "money", "not partial liquidation up to income tax", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6", some 11⟩, [⟨.power, "trustee", "rely on entity statement about distribution", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s129_305 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.duty, "trustee", "allocate distributed trust or estate income/principal", [], ["purchased interest"], "", "", "", [], ""⟩,
        ⟨.effect, "receipt from investment entity trust", "governed by ORS 129.300 or 129.385", ["purchased or transferred interest"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s129_308 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.power, "trustee", "maintain separate business accounting records", ["best interest of all beneficiaries"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.power, "trustee", "determine business net cash receipts to retain", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "trustee", "account for net business sale proceeds as principal", [], ["retained for conduct of business"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 2⟩, [], true⟩,
    ⟨⟨x13, "3/a", some 3⟩, [⟨.permission, "trustee", "separately account for traditional business activities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/b", some 4⟩, [⟨.permission, "trustee", "separately account for farming", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/c", some 5⟩, [⟨.permission, "trustee", "separately account for raising and selling animals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/d", some 6⟩, [⟨.permission, "trustee", "separately account for rental property management", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/e", some 7⟩, [⟨.permission, "trustee", "separately account for mineral and resource extraction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/f", some 8⟩, [⟨.permission, "trustee", "separately account for timber operations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3/g", some 9⟩, [⟨.permission, "trustee", "separately account for ORS 129.380 activities", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s129_310 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [], true⟩,
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "trustee", "allocate lifetime, estate, and contract receipts to principal", [], ["allocated to income under chapter"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.duty, "trustee", "allocate receipts from disposition of principal to principal", [], [], "", "", "subject to ORS 129.300-129.385", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.duty, "trustee", "allocate reimbursement amounts from third parties to principal", [], ["based on loss of income"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 3⟩, [⟨.duty, "trustee", "allocate eminent domain proceeds to principal", [], ["separate award for income loss"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "5", some 4⟩, [⟨.duty, "trustee", "allocate net income with no beneficiary to principal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "6", some 5⟩, [⟨.duty, "trustee", "allocate other receipts to principal", [], [], "", "", "ORS 129.350 to 129.385", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s129_315 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.duty, "trustee", "allocate rent receipts to income", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "trustee", "add refundable deposits to principal", [], [], "held until contractual obligations satisfied", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s129_320 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "trustee", "allocate obligation interest to income", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.duty, "trustee", "allocate proceeds from obligation to principal", ["disposed more than one year after acquisition"], [], "", "", "", [], ""⟩,
        ⟨.duty, "trustee", "allocate excess value of short-term obligation to income", ["matures within one year of acquisition"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [⟨.exemption, "obligation", "section does not apply", [], [], "", "", "ORS 129.355, 129.360, 129.365, etc.", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s129_325 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "trustee", "allocate insurance proceeds to principal", [], ["subsection (2)"], "", "", "", [], ""⟩,
        ⟨.duty, "trustee", "allocate insurance dividends based on premium source", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.duty, "trustee", "allocate occupancy, income, or profit insurance to income", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 2⟩, [⟨.exemption, "contract", "section does not apply", ["ORS 129.355 applies"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s129_350 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.power, "trustee", "allocate insubstantial allocation entirely to principal", [], ["circumstances in ORS 129.215(3)"], "", "", "", [], ""⟩,
        ⟨.power, "cotrustee", "exercise insubstantial allocation power", [], [], "", "", "circumstances in ORS 129.215(4)", [], ""⟩], true⟩,
    ⟨⟨x18, "1", some 0⟩, [⟨.effect, "allocation", "presumed insubstantial", ["net income impact under 10 percent"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.effect, "allocation", "presumed insubstantial", ["producing asset value under 10 percent"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s129_355 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [], true⟩,
    ⟨⟨x19, "1/a", some 1⟩, [⟨.definition, "payment", "payment received over years or life", [], ["subsections (4)-(7) include any separate fund"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "1/b", some 2⟩, [⟨.definition, "separate fund", "annuity, IRA, pension, profit-sharing, or stock plan", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 3⟩, [⟨.duty, "trustee", "allocate interest or dividend payment to income", [], ["subsection (8) applies"], "", "", "", [], ""⟩,
        ⟨.duty, "trustee", "allocate non-interest balance of payment to principal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 4⟩, [⟨.duty, "trustee", "allocate 10 percent required payment to income", [], ["subsection (8) applies"], "", "", "", [], ""⟩,
        ⟨.duty, "trustee", "allocate nonrequired or total payment to principal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 5⟩, [], true⟩,
    ⟨⟨x19, "4/a", some 6⟩, [⟨.effect, "subsections (6) and (7)", "govern separate fund payments to marital trust", [], [], "", "", "26 U.S.C. 2056(b)(7)", [], ""⟩], true⟩,
    ⟨⟨x19, "4/b", some 7⟩, [⟨.effect, "subsections (6) and (7)", "govern separate fund payments to marital trust", [], [], "", "", "26 U.S.C. 2056(b)(5)", [], ""⟩], true⟩,
    ⟨⟨x19, "5", some 8⟩, [⟨.exemption, "series of payments", "subsections (4), (6), (7) do not apply", ["qualifies under 26 U.S.C. 2056(b)(7)(C)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "6", some 9⟩, [⟨.duty, "trustee", "determine internal income of separate fund", [], ["subsection (7) applies"], "", "", "", [], ""⟩,
        ⟨.duty, "trustee", "demand distribution and pay spouse internal income", ["request of surviving spouse"], [], "", "", "", [], ""⟩,
        ⟨.duty, "trustee", "allocate principal to income for excess internal income", ["request of surviving spouse"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "7", some 10⟩, [⟨.effect, "internal income", "deemed four percent of separate fund value", ["cannot determine income but knows value"], [], "", "", "", [], ""⟩,
        ⟨.effect, "internal income", "deemed product of interest rate and present value", ["cannot determine income or value"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "8/a", some 12⟩, [], true⟩,
    ⟨⟨x19, "8/a/A", some 13⟩, [⟨.effect, "zero coupon security value increase", "distributable as income", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "8/a/B", some 14⟩, [⟨.effect, "surrendered deferred annuity value increase", "distributable as income", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "8/a/C", some 15⟩, [⟨.effect, "surrendered life insurance contract value increase", "distributable as income", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "8/a/D", some 16⟩, [⟨.effect, "appreciating money obligation value increase", "distributable as income", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "8/b", some 17⟩, [⟨.procedure, "trustee", "distribute increase only upon receiving cash", [], [], "", "", "attributed first to increase", [], ""⟩], true⟩,
    ⟨⟨x19, "9", some 18⟩, [⟨.exemption, "payment", "section does not apply", ["ORS 129.360 applies"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 12, some 13, some 14, some 15, some 16, some 17, some 18]⟩

noncomputable def c_s129_360 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.definition, "liquidating asset", "asset whose value diminishes from limited duration", [], ["ORS 129.355-129.385, depreciation reserve"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.duty, "trustee", "allocate 10 percent liquidating asset receipts to income", [], [], "", "10 percent to income; 90 percent principal", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s129_365 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], true⟩,
    ⟨⟨x21, "1/a", some 1⟩, [⟨.duty, "trustee", "allocate nominal delay or annual rent to income", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/b", some 2⟩, [⟨.duty, "trustee", "allocate production payment interest factor to income; balance principal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/c", some 3⟩, [⟨.duty, "trustee", "allocate 90 percent royalty or bonus to principal", ["receipt is more than nominal"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/d", some 4⟩, [⟨.duty, "trustee", "allocate 90 percent working interest to principal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 5⟩, [⟨.duty, "trustee", "allocate renewable water receipts to income", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "trustee", "allocate 90 percent nonrenewable water receipts to principal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 6⟩, [⟨.effect, "chapter", "applies regardless of prior resource extraction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 7⟩, [⟨.power, "trustee", "allocate pre-2004 natural resource receipts under prior manner", ["trust owned interest on January 1, 2004"], [], "", "", "", [], ""⟩,
        ⟨.duty, "trustee", "allocate post-2004 natural resource receipts under chapter", ["acquired interest after January 1, 2004"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s129_370 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], true⟩,
    ⟨⟨x22, "1/a", some 1⟩, [⟨.duty, "trustee", "allocate net receipts to income", ["timber removed does not exceed growth rate"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/b", some 2⟩, [⟨.duty, "trustee", "allocate net receipts to principal", ["removal exceeds growth or sale of standing"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/c", some 3⟩, [⟨.duty, "trustee", "allocate receipts between income and principal", ["lease or contract to cut timber"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/d", some 6⟩, [⟨.duty, "trustee", "allocate advance payments to principal", [], ["allocated under paragraphs (a), (b), (c)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 7⟩, [⟨.duty, "trustee", "deduct and transfer depletion to principal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 8⟩, [⟨.effect, "chapter", "applies regardless of prior timber harvesting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 9⟩, [⟨.permission, "trustee", "allocate timber receipts under chapter or past manner", ["interest owned on January 1, 2004"], [], "", "", "", [], ""⟩,
        ⟨.duty, "trustee", "allocate timber receipts under chapter", ["interest acquired after January 1, 2004"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s129_375 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.power, "spouse", "require trustee to make productive or convert", ["marital deduction allowed", "insufficient beneficial enjoyment"], [], "", "", "", [], ""⟩,
        ⟨.power, "trustee", "decide action or combination to take", ["spouse requires under subsection (1)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.effect, "disposition proceeds", "are principal without regard to income produced", [], ["subsection (1)"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s129_380 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.definition, "derivative", "contract or instrument tied to asset value changes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.duty, "trustee", "allocate derivative receipts and disbursements to principal", [], ["accounting under ORS 129.308"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [⟨.duty, "trustee", "allocate option grant amount to principal", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "trustee", "pay option acquisition amount from principal", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "trustee", "allocate option exercise gain or loss to principal", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s129_385 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.definition, "asset-backed security", "asset valued on rights to collateral proceeds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.duty, "trustee", "allocate identified return to income, balance to principal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 2⟩, [⟨.duty, "trustee", "allocate single-period full liquidation payments to principal", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "trustee", "allocate ten percent to income, balance to principal", ["liquidation across multiple accounting periods"], [], "", "10 percent to income", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s129_400 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [], true⟩,
    ⟨⟨x26, "1/a", some 1⟩, [⟨.duty, "trustee", "disburse one-half regular trustee compensation from income", [], ["subsection (2) of this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/b", some 2⟩, [⟨.duty, "trustee", "disburse one-half advisory custodial compensation from income", [], ["subsection (2) of this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/c", some 3⟩, [⟨.duty, "trustee", "disburse one-half joint accounting and legal expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/d", some 4⟩, [⟨.duty, "trustee", "disburse all ordinary administration and management expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1/e", some 5⟩, [⟨.duty, "trustee", "disburse recurring insurance premiums from income", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/a", some 7⟩, [⟨.power, "trustee", "pay regular compensation out of income", ["charging principal impracticable or inadvisable"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "income of trust", "reimbursement from principal for paragraph payments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2/b", some 8⟩, [⟨.power, "trustee", "pay regular compensation out of principal", ["charging income impracticable or to increase income"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 9⟩, [⟨.power, "trustee", "charge expenses as directed by settlor", [], [], "during lifetime of revocable trust settlor", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 7, some 8, some 9]⟩

noncomputable def c_s129_405 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [], true⟩,
    ⟨⟨x27, "1/a", some 1⟩, [⟨.duty, "trustee", "disburse remaining portions of shared expenses from principal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/b", some 2⟩, [⟨.duty, "trustee", "disburse principal-based compensation and sale prep from principal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/c", some 3⟩, [⟨.duty, "trustee", "disburse trust debt principal payments from principal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/d", some 4⟩, [⟨.duty, "trustee", "disburse principal-focused proceeding expenses from principal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/e", some 5⟩, [⟨.duty, "trustee", "disburse non-income insurance policy premiums from principal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/f", some 6⟩, [⟨.duty, "trustee", "disburse estate, inheritance and transfer taxes from principal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "1/g", some 7⟩, [⟨.duty, "trustee", "disburse environmental compliance and remediation expenses from principal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 8⟩, [⟨.duty, "trustee", "transfer encumbered asset income from principal to income", ["income paid directly to creditor"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s129_410 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.definition, "depreciation", "wear, decay, corrosion or obsolescence reduction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.power, "trustee", "transfer reasonable net cash receipts to principal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/a", some 2⟩, [⟨.prohibition, "trustee", "transfer depreciation for beneficiary residence or property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/b", some 3⟩, [⟨.prohibition, "trustee", "transfer depreciation during decedent estate administration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2/c", some 4⟩, [⟨.prohibition, "trustee", "transfer depreciation under section when accounting under 129.308", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 5⟩, [⟨.exemption, "amount transferred to principal", "need not be held as separate fund", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s129_415 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.power, "trustee", "transfer amount from income to reimburse principal", ["makes or expects eligible principal disbursement"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2", some 1⟩, [], true⟩,
    ⟨⟨x29, "2/a", some 2⟩, [⟨.effect, "unusually large income expense paid from principal", "principal disbursement eligible for income reimbursement", [], ["reimbursed by third party"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/b", some 3⟩, [⟨.effect, "capital improvement to principal asset", "principal disbursement eligible for income reimbursement", [], ["reimbursed by third party"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/c", some 4⟩, [⟨.effect, "rental preparation disbursements", "principal disbursement eligible for income reimbursement", [], ["reimbursed by third party"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/d", some 5⟩, [⟨.effect, "secured debt payments exceeding depreciation transfers", "principal disbursement eligible for income reimbursement", [], ["reimbursed by third party"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "2/e", some 6⟩, [⟨.effect, "environmental disbursements described in ORS 129.405(1)(g)", "principal disbursement eligible for income reimbursement", [], ["reimbursed by third party"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 7⟩, [⟨.power, "trustee", "continue transferring reimbursement amounts to principal", ["asset becomes subject to successive income interest"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s129_420 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [⟨.duty, "trustee", "pay income-receipt tax from income", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 1⟩, [⟨.duty, "trustee", "pay principal-receipt tax from principal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3", some 2⟩, [], true⟩,
    ⟨⟨x30, "3/a", some 3⟩, [⟨.duty, "trustee", "pay entity tax from income", ["entity receipts allocated only to income"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3/b", some 4⟩, [⟨.duty, "trustee", "pay entity tax from principal", ["entity receipts allocated only to principal"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3/c", some 5⟩, [⟨.duty, "trustee", "pay entity tax proportionately from principal and income", ["entity receipts allocated to both"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3/d", some 6⟩, [⟨.duty, "trustee", "pay excess entity tax from principal", ["tax exceeds total entity receipts"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4", some 7⟩, [⟨.duty, "trustee", "adjust receipts for taxes reduced by beneficiary deduction", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s129_425 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [], true⟩,
    ⟨⟨x31, "1/a", some 1⟩, [⟨.power, "fiduciary", "adjust between principal and income for tax elections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/b", some 2⟩, [⟨.power, "fiduciary", "adjust between principal and income for transaction taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/c", some 3⟩, [⟨.power, "fiduciary", "adjust between principal and income for entity taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 4⟩, [⟨.duty, "benefiting estate, trust or beneficiary", "reimburse principal for increased estate taxes", ["income deduction reduces marital or charitable deduction"], [], "", "", "", [], ""⟩,
        ⟨.duty, "estate or trust", "reimburse principal from income", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s129_450 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.duty, "court or interpreter", "consider need to promote uniform law", [], [], "", "", "Oregon Uniform Principal and Income Act", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s129_200, c_s129_205, c_s129_210, c_s129_215, c_s129_220, c_s129_225, c_s129_250, c_s129_255, c_s129_270, c_s129_275, c_s129_280, c_s129_300, c_s129_305, c_s129_308, c_s129_310, c_s129_315, c_s129_320, c_s129_325, c_s129_350, c_s129_355, c_s129_360, c_s129_365, c_s129_370, c_s129_375, c_s129_380, c_s129_385, c_s129_400, c_s129_405, c_s129_410, c_s129_415, c_s129_420, c_s129_425, c_s129_450]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s129_200, c_s129_205, c_s129_210, c_s129_215, c_s129_220, c_s129_225, c_s129_250, c_s129_255, c_s129_270, c_s129_275, c_s129_280, c_s129_300, c_s129_305, c_s129_308, c_s129_310, c_s129_315, c_s129_320, c_s129_325, c_s129_350, c_s129_355, c_s129_360, c_s129_365, c_s129_370, c_s129_375, c_s129_380, c_s129_385, c_s129_400, c_s129_405, c_s129_410, c_s129_415, c_s129_420, c_s129_425, c_s129_450].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T129.N0
