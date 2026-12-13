import States.OR.Code.T475B.S0
import States.OR.Code.T475B.S1

/-! The index of every section number of the unit (in force or not), joined from the parts in its structure
files (`IndexPart`), checked when this file is built to run from the unit's first section to its last. -/

namespace States.OR.Code.T475B.Idx
open UsLaw

noncomputable def index : Index := ⟨false, "/us/or/code/t475B/s475B.",
  [States.OR.Code.T475B.S0.index, States.OR.Code.T475B.S1.index], by decide +kernel⟩

end States.OR.Code.T475B.Idx
