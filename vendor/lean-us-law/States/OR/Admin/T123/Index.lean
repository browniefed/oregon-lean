import States.OR.Admin.T123.S0
import States.OR.Admin.T123.S1
import States.OR.Admin.T123.S2

/-! The index of every section number of the unit (in force or not), joined from the parts in its structure
files (`IndexPart`), checked when this file is built to run from the unit's first section to its last. -/

namespace States.OR.Admin.T123.Idx
open UsLaw

noncomputable def index : Index := ⟨false, "/us/or/admin/t123/s123-",
  [States.OR.Admin.T123.S0.index, States.OR.Admin.T123.S1.index, States.OR.Admin.T123.S2.index], by decide +kernel⟩

end States.OR.Admin.T123.Idx
