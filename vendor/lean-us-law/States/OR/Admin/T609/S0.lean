import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Admin.T609
open UsLaw

noncomputable def «s609-010-0100» : Sec := ⟨"/us/or/admin/t609/s609-010-0100", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)]⟩
noncomputable def «s609-010-0110» : Sec := ⟨"/us/or/admin/t609/s609-010-0110", .inForce, []⟩
noncomputable def «s609-010-0120» : Sec := ⟨"/us/or/admin/t609/s609-010-0120", .inForce, [("1", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("2/c", .inForce), ("2/d", .inForce), ("2/e", .inForce), ("2/f", .inForce), ("3", .inForce)]⟩
noncomputable def «s609-010-0130» : Sec := ⟨"/us/or/admin/t609/s609-010-0130", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("1/d", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("3", .inForce)]⟩
noncomputable def «s609-010-0140» : Sec := ⟨"/us/or/admin/t609/s609-010-0140", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/a", .inForce), ("3/b", .inForce), ("3/c", .inForce), ("3/d", .inForce), ("3/d/A", .inForce), ("3/d/B", .inForce), ("3/d/C", .inForce), ("3/d/D", .inForce), ("3/d/E", .inForce), ("3/e", .inForce), ("3/f", .inForce), ("3/g", .inForce), ("3/h", .inForce)]⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s609-010-0100», «s609-010-0110», «s609-010-0120», «s609-010-0130», «s609-010-0140»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/admin/t609/s609-010-", "", "", secs,
  [⟨"0100", ["0100"]⟩, ⟨"0110", ["0110"]⟩, ⟨"0120", ["0120"]⟩, ⟨"0130", ["0130"]⟩, ⟨"0140", ["0140"]⟩], by decide +kernel⟩
end S0

end States.OR.Admin.T609
