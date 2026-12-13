import UsLaw.Kernel.Norm
import States.OR.Code.T82.S0

namespace States.OR.Rules.Code.T82.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T82.«s82.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T82.«s82.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T82.«s82.025»
noncomputable abbrev x3 : Sec := States.OR.Code.T82.«s82.150»
noncomputable abbrev x4 : Sec := States.OR.Code.T82.«s82.160»
noncomputable abbrev x5 : Sec := States.OR.Code.T82.«s82.170»

noncomputable def c_s82_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.effect, "interest rate on moneys due", "nine percent per annum", [], [], "", "9% per annum; u:parties agreed otherwise", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.effect, "interest rate on improperly retained money", "nine percent per annum", [], [], "", "9% per annum; u:parties agreed otherwise", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/c", some 3⟩, [⟨.effect, "interest rate on contract without rate", "nine percent per annum", [], [], "", "9% per annum", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 4⟩, [⟨.effect, "interest rate on money judgments", "nine percent per annum", [], [], "", "9% per annum; u:subsections 2(e), 2(f)", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/a", some 5⟩, [⟨.effect, "judgment interest", "accrues from entry date", [], ["judgment specifies another date"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b", some 6⟩, [⟨.effect, "judgment interest", "is simple interest", [], ["contract provides otherwise"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/c", some 7⟩, [⟨.effect, "post-judgment interest", "accrues on pre-judgment interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/d", some 8⟩, [⟨.effect, "judgment interest", "accrues on attorney fees and costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/e", some 9⟩, [⟨.effect, "judgment on contract over nine percent", "bears contract interest rate as of entry", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/f", some 10⟩, [⟨.effect, "medical malpractice judgment interest", "lesser of 5% or discount rate plus 3%", [], [], "", "lesser of 5% or discount rate + 3%", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 11⟩, [], true⟩,
    ⟨⟨x0, "3/a", some 12⟩, [⟨.prohibition, "any person", "charge over 12% or discount rate+5%", [], ["ORS 82.025", "a:business/farm loan $50,000 or less"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3/b", some 13⟩, [⟨.prohibition, "any person", "charge over 12% or discount rate+5%", [], ["ORS 82.025", "a:loan of $50,000 or less"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 14⟩, [⟨.penalty, "violator of subsection 3", "forfeits right to collect interest on loan", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "borrower on usurious loan", "required to repay only principal", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s82_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.effect, "extra borrower charge to lender", "deemed part of interest charged", [], [], "", "", "loan under ORS 82.010", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.procedure, "interest calculation under ORS 82.010", "compute commission for contract term", [], ["accelerated period or prepayment"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 2⟩, [], true⟩,
    ⟨⟨x1, "3/a", some 3⟩, [⟨.exemption, "security inspection and title expenses", "not deemed part of interest charged", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/b", some 4⟩, [⟨.exemption, "title examination fees", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3/c", some 5⟩, [⟨.exemption, "loan consummation paper costs", "= |", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s82_025 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.exemption, "financial institutions, trust companies, licensees, pawnbrokers", "exempt from ORS 82.010(3),(4) and 82.020", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.exemption, "HUD-approved mortgage insurance lenders", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.exemption, "first lien real property loans", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.exemption, "substantially equal real property loans", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 4⟩, [⟨.exemption, "government-backed or insured loans", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6", some 5⟩, [⟨.exemption, "tax qualified retirement plan loans", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "7", some 6⟩, [⟨.exemption, "bona fide securities sales", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "8", some 7⟩, [⟨.exemption, "broker-dealer debit balance interest charges", "= |", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s82_150 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], true⟩,
    ⟨⟨x3, "1", some 0⟩, [⟨.definition, "Loan", "personal, family or household loan of money", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.definition, "Loan agreement", "document setting forth loan terms", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s82_160 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "loan agreement", "contain 10-point bold/underlined prepayment notice", ["agreement provides repayment penalty"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.prohibition, "lender", "collect penalty for early repayment", ["agreement lacks required notice"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s82_170 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.duty, "loan agreement", "contain 10-point bold/underlined refusal notice", ["agreement authorizes lender prepayment refusal"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.prohibition, "lender", "refuse to accept early repayment", ["agreement lacks required notice"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s82_010, c_s82_020, c_s82_025, c_s82_150, c_s82_160, c_s82_170]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s82_010, c_s82_020, c_s82_025, c_s82_150, c_s82_160, c_s82_170].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T82.N0
