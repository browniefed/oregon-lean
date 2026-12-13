import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Admin.T171
open UsLaw

noncomputable def «s171-001-0000» : Sec := ⟨"/us/or/admin/t171/s171-001-0000", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/a", .inForce), ("3/b", .inForce), ("3/c", .inForce), ("3/d", .inForce)]⟩
noncomputable def «s171-001-0005» : Sec := ⟨"/us/or/admin/t171/s171-001-0005", .inForce, []⟩
noncomputable def «s171-002-0000» : Sec := ⟨"/us/or/admin/t171/s171-002-0000", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("1/d", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s171-001-0000», «s171-001-0005», «s171-002-0000»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/admin/t171/s171-", "", "", secs,
  [⟨"001", ["001-0000", "001-0005"]⟩, ⟨"002", ["002-0000"]⟩], by decide +kernel⟩
end S0

end States.OR.Admin.T171
