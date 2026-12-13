import States.OR.Admin.T731.S0

/-! The index of every section number of the unit (in force or not), joined from the parts in its structure
files (`IndexPart`), checked when this file is built to run from the unit's first section to its last. -/

namespace States.OR.Admin.T731.Idx
open UsLaw

noncomputable def index : Index := ⟨false, "/us/or/admin/t731/s731-",
  [States.OR.Admin.T731.S0.index], by decide +kernel⟩

end States.OR.Admin.T731.Idx
