import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Admin.T172
open UsLaw

noncomputable def «s172-001-0005» : Sec := ⟨"/us/or/admin/t172/s172-001-0005", .inForce, []⟩
noncomputable def «s172-005-0000» : Sec := ⟨"/us/or/admin/t172/s172-005-0000", .inForce, []⟩
noncomputable def «s172-005-0010» : Sec := ⟨"/us/or/admin/t172/s172-005-0010", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s172-005-0020» : Sec := ⟨"/us/or/admin/t172/s172-005-0020", .inForce, [("1", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("2/c", .inForce), ("2/d", .inForce), ("2/e", .inForce), ("3", .inForce), ("4", .inForce)]⟩
noncomputable def «s172-005-0030» : Sec := ⟨"/us/or/admin/t172/s172-005-0030", .inForce, []⟩
noncomputable def «s172-005-0040» : Sec := ⟨"/us/or/admin/t172/s172-005-0040", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s172-005-0045» : Sec := ⟨"/us/or/admin/t172/s172-005-0045", .inForce, [("a", .inForce), ("b", .inForce), ("c", .inForce)]⟩
noncomputable def «s172-005-0050» : Sec := ⟨"/us/or/admin/t172/s172-005-0050", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/a/i", .inForce), ("1/a/ii", .inForce), ("1/b", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s172-005-0060» : Sec := ⟨"/us/or/admin/t172/s172-005-0060", .inForce, []⟩
noncomputable def «s172-005-0065» : Sec := ⟨"/us/or/admin/t172/s172-005-0065", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/a", .inForce), ("3/b", .inForce), ("3/b/i", .inForce), ("3/b/ii", .inForce), ("3/b/iii", .inForce), ("3/b/iv", .inForce), ("3/c", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)]⟩
noncomputable def «s172-005-0070» : Sec := ⟨"/us/or/admin/t172/s172-005-0070", .inForce, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s172-001-0005», «s172-005-0000», «s172-005-0010», «s172-005-0020», «s172-005-0030», «s172-005-0040», «s172-005-0045», «s172-005-0050», «s172-005-0060», «s172-005-0065», «s172-005-0070»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/admin/t172/s172-", "", "", secs,
  [⟨"001", ["001-0005"]⟩, ⟨"005", ["005-0000", "005-0010", "005-0020", "005-0030", "005-0040", "005-0045", "005-0050", "005-0060", "005-0065", "005-0070"]⟩], by decide +kernel⟩
end S0

end States.OR.Admin.T172
