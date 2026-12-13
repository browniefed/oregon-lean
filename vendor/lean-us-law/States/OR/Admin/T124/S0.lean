import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Admin.T124
open UsLaw

noncomputable def «s124-001-0010» : Sec := ⟨"/us/or/admin/t124/s124-001-0010", .inForce, []⟩
noncomputable def «s124-001-0020» : Sec := ⟨"/us/or/admin/t124/s124-001-0020", .inForce, [("1", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("2/c", .inForce), ("2/d", .inForce)]⟩
noncomputable def «s124-005-0010» : Sec := ⟨"/us/or/admin/t124/s124-005-0010", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/a", .inForce), ("3/a/A", .inForce), ("3/a/B", .inForce), ("3/a/C", .inForce), ("3/b", .inForce), ("3/c", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce), ("10/a", .inForce), ("10/b", .inForce), ("10/c", .inForce), ("10/d", .inForce), ("10/e", .inForce), ("10/f", .inForce), ("10/g", .inForce)]⟩
noncomputable def «s124-010-0010» : Sec := ⟨"/us/or/admin/t124/s124-010-0010", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)]⟩
noncomputable def «s124-010-0020» : Sec := ⟨"/us/or/admin/t124/s124-010-0020", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)]⟩
noncomputable def «s124-010-0030» : Sec := ⟨"/us/or/admin/t124/s124-010-0030", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s124-010-0040» : Sec := ⟨"/us/or/admin/t124/s124-010-0040", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("2/c", .inForce), ("2/d", .inForce), ("2/f", .inForce), ("3", .inForce)]⟩
noncomputable def «s124-010-0050» : Sec := ⟨"/us/or/admin/t124/s124-010-0050", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/a", .inForce), ("3/b", .inForce), ("3/c", .inForce), ("3/d", .inForce), ("3/e", .inForce), ("3/f", .inForce), ("4", .inForce), ("4/a", .inForce), ("4/b", .inForce), ("4/c", .inForce), ("4/d", .inForce), ("4/e", .inForce), ("4/f", .inForce), ("4/g", .inForce), ("4/h", .inForce), ("4/i", .inForce)]⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s124-001-0010», «s124-001-0020», «s124-005-0010», «s124-010-0010», «s124-010-0020», «s124-010-0030», «s124-010-0040», «s124-010-0050»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/admin/t124/s124-", "", "", secs,
  [⟨"001", ["001-0010", "001-0020"]⟩, ⟨"005", ["005-0010"]⟩, ⟨"010", ["010-0010", "010-0020", "010-0030", "010-0040", "010-0050"]⟩], by decide +kernel⟩
end S0

end States.OR.Admin.T124
