import UsLaw.Kernel.Norm
import States.OR.Code.T208.S0

namespace States.OR.Rules.Code.T208.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T208.«s208.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T208.«s208.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T208.«s208.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T208.«s208.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T208.«s208.060»
noncomputable abbrev x5 : Sec := States.OR.Code.T208.«s208.070»
noncomputable abbrev x6 : Sec := States.OR.Code.T208.«s208.080»
noncomputable abbrev x7 : Sec := States.OR.Code.T208.«s208.090»
noncomputable abbrev x8 : Sec := States.OR.Code.T208.«s208.110»
noncomputable abbrev x9 : Sec := States.OR.Code.T208.«s208.140»
noncomputable abbrev x10 : Sec := States.OR.Code.T208.«s208.150»
noncomputable abbrev x11 : Sec := States.OR.Code.T208.«s208.170»
noncomputable abbrev x12 : Sec := States.OR.Code.T208.«s208.990»

noncomputable def c_s208_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.duty, "county treasurer", "receive county moneys and disburse them", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s208_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.duty, "county treasurer", "pay county orders when presented", ["money in treasury"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county treasurer", "indorse unpayable order not paid", ["no funds when presented"], [], "", "", "", [], ""⟩,
        ⟨.power, "county court", "prescribe interest rate below legal rate", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "show court-prescribed interest rate on orders", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "order interest", "ceases upon notice by publication", ["treasurer has $15,000 county funds"], [], "", "$15,000", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s208_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.duty, "county treasurer", "redeem orders by priority of presentment", [], [], "", "", "", [], ""⟩,
        ⟨.right, "county order holder", "pay county taxes with orders", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "county treasurer", "pay order balance above tax", ["outstanding orders unpaid for funds"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s208_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.duty, "county treasurer", "note interest paid on redeemed order", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county treasurer", "enter interest amount distinct from principal", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s208_060 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.power, "county treasurer", "cancel received warrant upon court order", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s208_070 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.duty, "county treasurer", "keep distinct accounts for separate funds", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s208_080 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.duty, "county treasurer", "keep books subject to court inspection", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county treasurer", "exhibit office money to court", [], [], "at least once a year", "", "", [], ""⟩,
        ⟨.right, "county court", "inspect treasurer books and examine office", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s208_090 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [], true⟩,
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "county treasurer", "file monthly cash on hand statement", [], [], "by 10th of calendar month", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.duty, "county treasurer", "file monthly bank deposit statement", [], [], "by 10th of calendar month", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.duty, "county treasurer", "file monthly bank security statement", [], [], "by 10th of calendar month", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 3⟩, [⟨.duty, "county treasurer", "file monthly warrant indebtedness statement", [], [], "by 10th of calendar month", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s208_110 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], true⟩,
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "county treasurer", "credit fees and trust moneys properly", [], ["tax moneys"], "", "", "counties 100,000 or more", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "county treasurer", "keep trust fund for public officers", [], [], "", "", "counties 100,000 or more", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.duty, "county treasurer", "pay trust money upon officer order", [], [], "", "", "counties 100,000 or more", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 3⟩, [⟨.duty, "county treasurer", "receive officer instruments for collection only", [], [], "", "", "counties 100,000 or more", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 4⟩, [⟨.duty, "county treasurer", "charge unpaid returned instrument to officer", [], [], "", "", "counties 100,000 or more", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s208_140 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.duty, "county treasurer", "make annual settlement with county court", [], [], "regular January term", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s208_150 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.duty, "county treasurer", "deliver public property to successor", [], [], "expiration of term", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s208_170 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.power, "county treasurer and deputy", "administer oaths in discharge of duties", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s208_990 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.penalty, "county treasurer", "Class A violation", ["failing ORS 208.020 for 10 days"], [], "10 days", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s208_010, c_s208_020, c_s208_030, c_s208_040, c_s208_060, c_s208_070, c_s208_080, c_s208_090, c_s208_110, c_s208_140, c_s208_150, c_s208_170, c_s208_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s208_010, c_s208_020, c_s208_030, c_s208_040, c_s208_060, c_s208_070, c_s208_080, c_s208_090, c_s208_110, c_s208_140, c_s208_150, c_s208_170, c_s208_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T208.N0
