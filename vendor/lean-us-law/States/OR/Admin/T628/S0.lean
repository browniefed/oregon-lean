import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Admin.T628
open UsLaw

noncomputable def «s628-001-0000» : Sec := ⟨"/us/or/admin/t628/s628-001-0000", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("5/a", .inForce), ("5/a/A", .inForce), ("5/a/B", .inForce), ("5/a/C", .inForce), ("5/b", .inForce)]⟩
noncomputable def «s628-001-0005» : Sec := ⟨"/us/or/admin/t628/s628-001-0005", .inForce, []⟩
noncomputable def «s628-010-0005» : Sec := ⟨"/us/or/admin/t628/s628-010-0005", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce), ("11", .inForce), ("11/a", .inForce), ("11/b", .inForce), ("11/c", .inForce), ("12", .inForce), ("12/a", .inForce), ("12/b", .inForce), ("13", .inForce), ("13/a", .inForce), ("13/b", .inForce), ("13/c", .inForce), ("13/d", .inForce), ("13/e", .inForce), ("13/f", .inForce)]⟩
noncomputable def «s628-010-0010» : Sec := ⟨"/us/or/admin/t628/s628-010-0010", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/a", .inForce), ("3/b", .inForce), ("4", .inForce), ("5", .inForce)]⟩
noncomputable def «s628-010-0020» : Sec := ⟨"/us/or/admin/t628/s628-010-0020", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("8/a", .inForce), ("8/b", .inForce)]⟩
noncomputable def «s628-010-0030» : Sec := ⟨"/us/or/admin/t628/s628-010-0030", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("2/c", .inForce), ("2/d", .inForce), ("2/e", .inForce), ("2/f", .inForce), ("2/g", .inForce), ("2/h", .inForce), ("2/i", .inForce), ("2/j", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("6/a", .inForce), ("6/b", .inForce), ("6/c", .inForce), ("6/d", .inForce), ("7", .inForce)]⟩
noncomputable def «s628-010-0220» : Sec := ⟨"/us/or/admin/t628/s628-010-0220", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("2/c", .inForce), ("2/d", .inForce), ("2/e", .inForce), ("2/f", .inForce), ("2/g", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("8/a", .inForce), ("8/b", .inForce), ("8/c", .inForce), ("8/d", .inForce), ("8/e", .inForce), ("8/f", .inForce), ("8/g", .inForce), ("8/h", .inForce)]⟩
noncomputable def «s628-010-0230» : Sec := ⟨"/us/or/admin/t628/s628-010-0230", .inForce, []⟩
noncomputable def «s628-020-0000» : Sec := ⟨"/us/or/admin/t628/s628-020-0000", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
noncomputable def «s628-020-0010» : Sec := ⟨"/us/or/admin/t628/s628-020-0010", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
noncomputable def «s628-020-0020» : Sec := ⟨"/us/or/admin/t628/s628-020-0020", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s628-001-0000», «s628-001-0005», «s628-010-0005», «s628-010-0010», «s628-010-0020», «s628-010-0030», «s628-010-0220», «s628-010-0230», «s628-020-0000», «s628-020-0010», «s628-020-0020»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/admin/t628/s628-", "", "", secs,
  [⟨"001", ["001-0000", "001-0005"]⟩, ⟨"010", ["010-0005", "010-0010", "010-0020", "010-0030", "010-0220", "010-0230"]⟩, ⟨"020", ["020-0000", "020-0010", "020-0020"]⟩], by decide +kernel⟩
end S0

end States.OR.Admin.T628
