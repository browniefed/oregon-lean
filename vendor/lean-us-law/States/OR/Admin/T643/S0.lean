import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Admin.T643
open UsLaw

noncomputable def «s643-001-0000» : Sec := ⟨"/us/or/admin/t643/s643-001-0000", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("4/a", .inForce), ("4/b", .inForce), ("4/c", .inForce)]⟩
noncomputable def «s643-001-0020» : Sec := ⟨"/us/or/admin/t643/s643-001-0020", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s643-010-0010» : Sec := ⟨"/us/or/admin/t643/s643-010-0010", .inForce, []⟩
noncomputable def «s643-010-0015» : Sec := ⟨"/us/or/admin/t643/s643-010-0015", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s643-010-0020» : Sec := ⟨"/us/or/admin/t643/s643-010-0020", .inForce, []⟩
noncomputable def «s643-010-0025» : Sec := ⟨"/us/or/admin/t643/s643-010-0025", .inForce, []⟩
noncomputable def «s643-010-0030» : Sec := ⟨"/us/or/admin/t643/s643-010-0030", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s643-030-0010» : Sec := ⟨"/us/or/admin/t643/s643-030-0010", .inForce, []⟩
noncomputable def «s643-030-0020» : Sec := ⟨"/us/or/admin/t643/s643-030-0020", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("2/c", .inForce), ("2/d", .inForce)]⟩
noncomputable def «s643-030-0030» : Sec := ⟨"/us/or/admin/t643/s643-030-0030", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)]⟩
noncomputable def «s643-030-0040» : Sec := ⟨"/us/or/admin/t643/s643-030-0040", .inForce, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s643-001-0000», «s643-001-0020», «s643-010-0010», «s643-010-0015», «s643-010-0020», «s643-010-0025», «s643-010-0030», «s643-030-0010», «s643-030-0020», «s643-030-0030», «s643-030-0040»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/admin/t643/s643-", "", "", secs,
  [⟨"001", ["001-0000", "001-0020"]⟩, ⟨"010", ["010-0010", "010-0015", "010-0020", "010-0025", "010-0030"]⟩, ⟨"030", ["030-0010", "030-0020", "030-0030", "030-0040"]⟩], by decide +kernel⟩
end S0

end States.OR.Admin.T643
