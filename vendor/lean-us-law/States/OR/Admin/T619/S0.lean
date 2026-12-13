import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Admin.T619
open UsLaw

noncomputable def «s619-001-0010» : Sec := ⟨"/us/or/admin/t619/s619-001-0010", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
noncomputable def «s619-001-0020» : Sec := ⟨"/us/or/admin/t619/s619-001-0020", .inForce, []⟩
noncomputable def «s619-001-0030» : Sec := ⟨"/us/or/admin/t619/s619-001-0030", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s619-001-0040» : Sec := ⟨"/us/or/admin/t619/s619-001-0040", .inForce, [("1", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("3", .inForce), ("3/a", .inForce), ("3/b", .inForce), ("3/c", .inForce)]⟩
noncomputable def «s619-001-0050» : Sec := ⟨"/us/or/admin/t619/s619-001-0050", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s619-001-0060» : Sec := ⟨"/us/or/admin/t619/s619-001-0060", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s619-001-0010», «s619-001-0020», «s619-001-0030», «s619-001-0040», «s619-001-0050», «s619-001-0060»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/admin/t619/s619-001-", "", "", secs,
  [⟨"0010", ["0010"]⟩, ⟨"0020", ["0020"]⟩, ⟨"0030", ["0030"]⟩, ⟨"0040", ["0040"]⟩, ⟨"0050", ["0050"]⟩, ⟨"0060", ["0060"]⟩], by decide +kernel⟩
end S0

end States.OR.Admin.T619
