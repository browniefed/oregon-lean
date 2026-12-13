import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Admin.T952
open UsLaw

noncomputable def «s952-001-0001» : Sec := ⟨"/us/or/admin/t952/s952-001-0001", .inForce, []⟩
noncomputable def «s952-001-0003» : Sec := ⟨"/us/or/admin/t952/s952-001-0003", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("1/d", .inForce), ("1/d/A", .inForce), ("1/d/B", .inForce), ("2", .inForce)]⟩
noncomputable def «s952-001-0005» : Sec := ⟨"/us/or/admin/t952/s952-001-0005", .inForce, [("1", .inForce)]⟩
noncomputable def «s952-001-0010» : Sec := ⟨"/us/or/admin/t952/s952-001-0010", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce), ("11", .inForce), ("12", .inForce), ("13", .inForce), ("14", .inForce), ("15", .inForce), ("16", .inForce), ("17", .inForce), ("18", .inForce), ("19", .inForce), ("20", .inForce), ("21", .inForce), ("21/a", .inForce), ("21/b", .inForce), ("21/c", .inForce), ("22", .inForce), ("23", .inForce), ("24", .inForce), ("25", .inForce), ("26", .inForce), ("27", .inForce)]⟩
noncomputable def «s952-001-0020» : Sec := ⟨"/us/or/admin/t952/s952-001-0020", .inForce, []⟩
noncomputable def «s952-001-0030» : Sec := ⟨"/us/or/admin/t952/s952-001-0030", .inForce, []⟩
noncomputable def «s952-001-0040» : Sec := ⟨"/us/or/admin/t952/s952-001-0040", .inForce, [("1", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce)]⟩
noncomputable def «s952-001-0050» : Sec := ⟨"/us/or/admin/t952/s952-001-0050", .inForce, [("1", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("2/c", .inForce), ("2/d", .inForce), ("3", .inForce), ("4", .inForce)]⟩
noncomputable def «s952-001-0060» : Sec := ⟨"/us/or/admin/t952/s952-001-0060", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s952-001-0070» : Sec := ⟨"/us/or/admin/t952/s952-001-0070", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("8/a", .inForce), ("8/b", .inForce), ("8/c", .inForce), ("8/d", .inForce), ("8/e", .inForce), ("8/f", .inForce), ("8/g", .inForce), ("8/h", .inForce), ("9", .inForce), ("10", .inForce), ("11", .inForce), ("12", .inForce), ("12/a", .inForce), ("12/b", .inForce)]⟩
noncomputable def «s952-001-0080» : Sec := ⟨"/us/or/admin/t952/s952-001-0080", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("1/c/a", .inForce), ("1/c/b", .inForce), ("2", .inForce)]⟩
noncomputable def «s952-001-0090» : Sec := ⟨"/us/or/admin/t952/s952-001-0090", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/a", .inForce), ("3/b", .inForce), ("3/c", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce)]⟩
noncomputable def «s952-001-0100» : Sec := ⟨"/us/or/admin/t952/s952-001-0100", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("2/c", .inForce), ("3", .inForce)]⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s952-001-0001», «s952-001-0003», «s952-001-0005», «s952-001-0010», «s952-001-0020», «s952-001-0030», «s952-001-0040», «s952-001-0050», «s952-001-0060», «s952-001-0070», «s952-001-0080», «s952-001-0090», «s952-001-0100»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/admin/t952/s952-001-", "", "", secs,
  [⟨"0001", ["0001"]⟩, ⟨"0003", ["0003"]⟩, ⟨"0005", ["0005"]⟩, ⟨"0010", ["0010"]⟩, ⟨"0020", ["0020"]⟩, ⟨"0030", ["0030"]⟩, ⟨"0040", ["0040"]⟩, ⟨"0050", ["0050"]⟩, ⟨"0060", ["0060"]⟩, ⟨"0070", ["0070"]⟩, ⟨"0080", ["0080"]⟩, ⟨"0090", ["0090"]⟩, ⟨"0100", ["0100"]⟩], by decide +kernel⟩
end S0

end States.OR.Admin.T952
