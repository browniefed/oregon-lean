import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Admin.T198
open UsLaw

noncomputable def «s198-001-0000» : Sec := ⟨"/us/or/admin/t198/s198-001-0000", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/a", .inForce), ("3/b", .inForce), ("3/c", .inForce), ("3/d", .inForce)]⟩
noncomputable def «s198-001-0005» : Sec := ⟨"/us/or/admin/t198/s198-001-0005", .inForce, []⟩
noncomputable def «s198-001-0010» : Sec := ⟨"/us/or/admin/t198/s198-001-0010", .inForce, [("1", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("3", .inForce), ("4", .inForce), ("4/a", .inForce), ("4/a/A", .inForce), ("4/a/B", .inForce), ("4/a/C", .inForce), ("4/b", .inForce), ("4/b/A", .inForce), ("4/b/B", .inForce), ("4/c", .inForce), ("4/c/A", .inForce), ("4/c/B", .inForce), ("4/c/C", .inForce), ("4/d", .inForce), ("4/d/A", .inForce), ("4/d/B", .inForce), ("4/d/C", .inForce)]⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s198-001-0000», «s198-001-0005», «s198-001-0010»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/admin/t198/s198-001-", "", "", secs,
  [⟨"0000", ["0000"]⟩, ⟨"0005", ["0005"]⟩, ⟨"0010", ["0010"]⟩], by decide +kernel⟩
end S0

end States.OR.Admin.T198
