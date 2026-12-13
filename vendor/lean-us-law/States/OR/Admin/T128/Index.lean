import States.OR.Admin.T128.S0

/-! The index of every section number of the unit (in force or not), joined from the parts in its structure
files (`IndexPart`), checked when this file is built to run from the unit's first section to its last. -/

namespace States.OR.Admin.T128.Idx
open UsLaw

noncomputable def index : Index := ⟨false, "/us/or/admin/t128/s128-",
  [States.OR.Admin.T128.S0.index], by decide +kernel⟩

end States.OR.Admin.T128.Idx
