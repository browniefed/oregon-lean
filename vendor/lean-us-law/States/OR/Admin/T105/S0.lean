import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Admin.T105
open UsLaw

noncomputable def «s105-001-0000» : Sec := ⟨"/us/or/admin/t105/s105-001-0000", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/a", .inForce), ("3/b", .inForce), ("3/c", .inForce), ("3/d", .inForce), ("3/e", .inForce), ("4", .inForce)]⟩
noncomputable def «s105-001-0005» : Sec := ⟨"/us/or/admin/t105/s105-001-0005", .inForce, []⟩
noncomputable def «s105-020-0001» : Sec := ⟨"/us/or/admin/t105/s105-020-0001", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s105-020-0015» : Sec := ⟨"/us/or/admin/t105/s105-020-0015", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
noncomputable def «s105-040-0001» : Sec := ⟨"/us/or/admin/t105/s105-040-0001", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/a/A", .inForce), ("1/a/B", .inForce), ("1/a/B/i", .inForce), ("1/a/B/ii", .inForce), ("1/b", .inForce), ("1/b/A", .inForce), ("1/b/B", .inForce), ("1/c", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("2/c", .inForce), ("2/d", .inForce), ("2/e", .inForce), ("2/f", .inForce), ("2/g", .inForce), ("2/h", .inForce), ("2/i", .inForce), ("2/j", .inForce), ("3", .inForce), ("4", .inForce)]⟩
noncomputable def «s105-050-0003» : Sec := ⟨"/us/or/admin/t105/s105-050-0003", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("6/a", .inForce), ("6/b", .inForce), ("6/c", .inForce), ("6/d", .inForce), ("7", .inForce)]⟩
noncomputable def «s105-050-0004» : Sec := ⟨"/us/or/admin/t105/s105-050-0004", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/b/A", .inForce), ("1/b/B", .inForce), ("1/b/C", .inForce), ("1/b/D", .inForce), ("1/c", .inForce), ("1/d", .inForce), ("1/d/A", .inForce), ("1/d/B", .inForce), ("1/e", .inForce), ("1/f", .inForce), ("1/g", .inForce), ("1/h", .inForce), ("1/i", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩
noncomputable def «s105-050-0025» : Sec := ⟨"/us/or/admin/t105/s105-050-0025", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("1/d", .inForce), ("2", .inForce), ("3", .inForce), ("3/a", .inForce), ("3/b", .inForce), ("3/c", .inForce), ("3/d", .inForce), ("3/e", .inForce), ("3/f", .inForce)]⟩
noncomputable def «s105-050-0030» : Sec := ⟨"/us/or/admin/t105/s105-050-0030", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("1/d", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("2/c", .inForce), ("2/d", .inForce), ("2/e", .inForce), ("2/f", .inForce)]⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s105-001-0000», «s105-001-0005», «s105-020-0001», «s105-020-0015», «s105-040-0001», «s105-050-0003», «s105-050-0004», «s105-050-0025», «s105-050-0030»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/admin/t105/s105-", "", "", secs,
  [⟨"001", ["001-0000", "001-0005"]⟩, ⟨"020", ["020-0001", "020-0015"]⟩, ⟨"040", ["040-0001"]⟩, ⟨"050", ["050-0003", "050-0004", "050-0025", "050-0030"]⟩], by decide +kernel⟩
end S0

end States.OR.Admin.T105
