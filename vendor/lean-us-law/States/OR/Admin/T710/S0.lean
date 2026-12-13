import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Admin.T710
open UsLaw

noncomputable def «s710-001-0000» : Sec := ⟨"/us/or/admin/t710/s710-001-0000", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("4/a", .inForce), ("4/b", .inForce), ("5", .inForce)]⟩
noncomputable def «s710-001-0005» : Sec := ⟨"/us/or/admin/t710/s710-001-0005", .inForce, []⟩
noncomputable def «s710-005-0005» : Sec := ⟨"/us/or/admin/t710/s710-005-0005", .inForce, []⟩
noncomputable def «s710-010-0000» : Sec := ⟨"/us/or/admin/t710/s710-010-0000", .inForce, []⟩
noncomputable def «s710-015-0000» : Sec := ⟨"/us/or/admin/t710/s710-015-0000", .inForce, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s710-001-0000», «s710-001-0005», «s710-005-0005», «s710-010-0000», «s710-015-0000»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/admin/t710/s710-", "", "", secs,
  [⟨"001", ["001-0000", "001-0005"]⟩, ⟨"005", ["005-0005"]⟩, ⟨"010", ["010-0000"]⟩, ⟨"015", ["015-0000"]⟩], by decide +kernel⟩
end S0

end States.OR.Admin.T710
