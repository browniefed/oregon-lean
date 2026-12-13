import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Admin.T812
open UsLaw

noncomputable def «s812-030-0210» : Sec := ⟨"/us/or/admin/t812/s812-030-0210", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)]⟩
noncomputable def «s812-030-0220» : Sec := ⟨"/us/or/admin/t812/s812-030-0220", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s812-030-0223» : Sec := ⟨"/us/or/admin/t812/s812-030-0223", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩
noncomputable def «s812-030-0230» : Sec := ⟨"/us/or/admin/t812/s812-030-0230", .inForce, [("1", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("3", .inForce), ("4", .inForce)]⟩
noncomputable def «s812-030-0235» : Sec := ⟨"/us/or/admin/t812/s812-030-0235", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s812-030-0240» : Sec := ⟨"/us/or/admin/t812/s812-030-0240", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce)]⟩
noncomputable def «s812-030-0250» : Sec := ⟨"/us/or/admin/t812/s812-030-0250", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩
noncomputable def «s812-030-0300» : Sec := ⟨"/us/or/admin/t812/s812-030-0300", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("2/c", .inForce), ("3", .inForce), ("4", .inForce), ("4/a", .inForce), ("4/b", .inForce), ("5", .inForce)]⟩
noncomputable def «s812-032-0000» : Sec := ⟨"/us/or/admin/t812/s812-032-0000", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s812-032-0100» : Sec := ⟨"/us/or/admin/t812/s812-032-0100", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
noncomputable def «s812-032-0110» : Sec := ⟨"/us/or/admin/t812/s812-032-0110", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)]⟩
noncomputable def «s812-032-0115» : Sec := ⟨"/us/or/admin/t812/s812-032-0115", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("5/a", .inForce), ("5/b", .inForce), ("6", .inForce), ("7", .inForce)]⟩
noncomputable def «s812-032-0120» : Sec := ⟨"/us/or/admin/t812/s812-032-0120", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s812-032-0123» : Sec := ⟨"/us/or/admin/t812/s812-032-0123", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩
noncomputable def «s812-032-0130» : Sec := ⟨"/us/or/admin/t812/s812-032-0130", .inForce, [("1", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("3", .inForce), ("4", .inForce)]⟩
noncomputable def «s812-032-0135» : Sec := ⟨"/us/or/admin/t812/s812-032-0135", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s812-032-0140» : Sec := ⟨"/us/or/admin/t812/s812-032-0140", .inForce, [("1", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce)]⟩
noncomputable def «s812-032-0150» : Sec := ⟨"/us/or/admin/t812/s812-032-0150", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩

namespace S1
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s812-030-0210», «s812-030-0220», «s812-030-0223», «s812-030-0230», «s812-030-0235», «s812-030-0240», «s812-030-0250», «s812-030-0300», «s812-032-0000», «s812-032-0100», «s812-032-0110», «s812-032-0115», «s812-032-0120», «s812-032-0123», «s812-032-0130», «s812-032-0135», «s812-032-0140», «s812-032-0150»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/admin/t812/s812-", "/us/or/admin/t812/s812-030-0205", "", secs,
  [⟨"030", ["030-0210", "030-0220", "030-0223", "030-0230", "030-0235", "030-0240", "030-0250", "030-0300"]⟩, ⟨"032", ["032-0000", "032-0100", "032-0110", "032-0115", "032-0120", "032-0123", "032-0130", "032-0135", "032-0140", "032-0150"]⟩], by decide +kernel⟩
end S1

end States.OR.Admin.T812
