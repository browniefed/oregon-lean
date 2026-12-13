import States.OR.Admin.T291.S0
import States.OR.Admin.T291.S1
import States.OR.Admin.T291.S2
import States.OR.Admin.T291.S3

/-! The index of every section number of the unit (in force or not), joined from the parts in its structure
files (`IndexPart`), checked when this file is built to run from the unit's first section to its last. -/

namespace States.OR.Admin.T291.Idx
open UsLaw

noncomputable def index : Index := ⟨false, "/us/or/admin/t291/s291-",
  [States.OR.Admin.T291.S0.index, States.OR.Admin.T291.S1.index, States.OR.Admin.T291.S2.index, States.OR.Admin.T291.S3.index], by decide +kernel⟩

end States.OR.Admin.T291.Idx
