import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Admin.T180
open UsLaw

noncomputable def «s180-001-0000» : Sec := ⟨"/us/or/admin/t180/s180-001-0000", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("4/a", .inForce), ("4/b", .inForce), ("4/c", .inForce), ("4/d", .inForce), ("5", .inForce)]⟩
noncomputable def «s180-001-0001» : Sec := ⟨"/us/or/admin/t180/s180-001-0001", .inForce, []⟩
noncomputable def «s180-001-0002» : Sec := ⟨"/us/or/admin/t180/s180-001-0002", .inForce, []⟩
noncomputable def «s180-001-0003» : Sec := ⟨"/us/or/admin/t180/s180-001-0003", .inForce, []⟩
noncomputable def «s180-001-0004» : Sec := ⟨"/us/or/admin/t180/s180-001-0004", .inForce, [("1", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/a/A", .inForce), ("2/a/B", .inForce), ("2/a/C", .inForce), ("2/b", .inForce), ("2/b/A", .inForce), ("2/b/B", .inForce), ("2/b/C", .inForce), ("2/c", .inForce), ("2/d", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("7/a", .inForce), ("7/b", .inForce), ("7/b/A", .inForce), ("7/b/B", .inForce)]⟩
noncomputable def «s180-001-0005» : Sec := ⟨"/us/or/admin/t180/s180-001-0005", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s180-001-0006» : Sec := ⟨"/us/or/admin/t180/s180-001-0006", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("1/c/A", .inForce), ("1/c/B", .inForce), ("1/c/C", .inForce), ("1/c/D", .inForce), ("1/c/E", .inForce), ("1/c/F", .inForce), ("1/c/G", .inForce), ("1/d", .inForce), ("1/d/A", .inForce), ("1/d/B", .inForce), ("1/d/C", .inForce), ("1/e", .inForce), ("1/f", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("2/c", .inForce), ("3", .inForce), ("3/a", .inForce), ("3/b", .inForce), ("3/b/A", .inForce), ("3/b/B", .inForce), ("3/b/C", .inForce), ("3/c", .inForce), ("4", .inForce), ("5", .inForce)]⟩
noncomputable def «s180-001-0007» : Sec := ⟨"/us/or/admin/t180/s180-001-0007", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("1/d", .inForce), ("1/e", .inForce), ("2", .inForce), ("3", .inForce), ("3/a", .inForce), ("3/b", .inForce), ("3/c", .inForce), ("3/d", .inForce), ("3/e", .inForce), ("3/f", .inForce)]⟩
noncomputable def «s180-001-0008» : Sec := ⟨"/us/or/admin/t180/s180-001-0008", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s180-001-0009» : Sec := ⟨"/us/or/admin/t180/s180-001-0009", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce)]⟩
noncomputable def «s180-001-0010» : Sec := ⟨"/us/or/admin/t180/s180-001-0010", .inForce, []⟩
noncomputable def «s180-001-0011» : Sec := ⟨"/us/or/admin/t180/s180-001-0011", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce)]⟩
noncomputable def «s180-001-0012» : Sec := ⟨"/us/or/admin/t180/s180-001-0012", .inForce, []⟩
noncomputable def «s180-001-0013» : Sec := ⟨"/us/or/admin/t180/s180-001-0013", .inForce, [("1", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("2/b/A", .inForce), ("2/b/B", .inForce), ("3", .inForce), ("4", .inForce)]⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s180-001-0000», «s180-001-0001», «s180-001-0002», «s180-001-0003», «s180-001-0004», «s180-001-0005», «s180-001-0006», «s180-001-0007», «s180-001-0008», «s180-001-0009», «s180-001-0010», «s180-001-0011», «s180-001-0012», «s180-001-0013»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/admin/t180/s180-001-", "", "", secs,
  [⟨"0000", ["0000"]⟩, ⟨"0001", ["0001"]⟩, ⟨"0002", ["0002"]⟩, ⟨"0003", ["0003"]⟩, ⟨"0004", ["0004"]⟩, ⟨"0005", ["0005"]⟩, ⟨"0006", ["0006"]⟩, ⟨"0007", ["0007"]⟩, ⟨"0008", ["0008"]⟩, ⟨"0009", ["0009"]⟩, ⟨"0010", ["0010"]⟩, ⟨"0011", ["0011"]⟩, ⟨"0012", ["0012"]⟩, ⟨"0013", ["0013"]⟩], by decide +kernel⟩
end S0

end States.OR.Admin.T180
