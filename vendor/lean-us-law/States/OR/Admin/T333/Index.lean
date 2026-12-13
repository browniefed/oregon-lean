import States.OR.Admin.T333.S0
import States.OR.Admin.T333.S1
import States.OR.Admin.T333.S2
import States.OR.Admin.T333.S3
import States.OR.Admin.T333.S4
import States.OR.Admin.T333.S5
import States.OR.Admin.T333.S6
import States.OR.Admin.T333.S7
import States.OR.Admin.T333.S8

/-! The index of every section number of the unit (in force or not), joined from the parts in its structure
files (`IndexPart`), checked when this file is built to run from the unit's first section to its last. -/

namespace States.OR.Admin.T333.Idx
open UsLaw

noncomputable def index : Index := ⟨false, "/us/or/admin/t333/s333-",
  [States.OR.Admin.T333.S0.index, States.OR.Admin.T333.S1.index, States.OR.Admin.T333.S2.index, States.OR.Admin.T333.S3.index, States.OR.Admin.T333.S4.index, States.OR.Admin.T333.S5.index, States.OR.Admin.T333.S6.index, States.OR.Admin.T333.S7.index, States.OR.Admin.T333.S8.index], by decide +kernel⟩

end States.OR.Admin.T333.Idx
