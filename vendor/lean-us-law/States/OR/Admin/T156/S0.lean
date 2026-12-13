import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Admin.T156
open UsLaw

noncomputable def «s156-001-0000» : Sec := ⟨"/us/or/admin/t156/s156-001-0000", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/a", .inForce), ("3/b", .inForce), ("3/c", .inForce), ("3/d", .inForce)]⟩
noncomputable def «s156-001-0005» : Sec := ⟨"/us/or/admin/t156/s156-001-0005", .inForce, []⟩
noncomputable def «s156-010-0000» : Sec := ⟨"/us/or/admin/t156/s156-010-0000", .inForce, [("1", .inForce), ("2", .inForce)]⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s156-001-0000», «s156-001-0005», «s156-010-0000»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/admin/t156/s156-", "", "", secs,
  [⟨"001", ["001-0000", "001-0005"]⟩, ⟨"010", ["010-0000"]⟩], by decide +kernel⟩
end S0

end States.OR.Admin.T156
