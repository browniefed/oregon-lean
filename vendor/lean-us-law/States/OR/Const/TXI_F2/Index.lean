import States.OR.Const.TXI_F2.S0

/-! The index of every section number of the unit (in force or not), joined from the parts in its structure
files (`IndexPart`), checked when this file is built to run from the unit's first section to its last. -/

namespace States.OR.Const.TXI_F2.Idx
open UsLaw

noncomputable def index : Index := ⟨false, "/us/or/const/tXI-F2/s",
  [States.OR.Const.TXI_F2.S0.index], by decide +kernel⟩

end States.OR.Const.TXI_F2.Idx
