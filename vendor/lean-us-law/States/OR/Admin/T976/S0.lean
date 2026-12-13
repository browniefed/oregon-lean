import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Admin.T976
open UsLaw

noncomputable def «s976-001-0010» : Sec := ⟨"/us/or/admin/t976/s976-001-0010", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
noncomputable def «s976-001-0020» : Sec := ⟨"/us/or/admin/t976/s976-001-0020", .inForce, []⟩
noncomputable def «s976-002-0010» : Sec := ⟨"/us/or/admin/t976/s976-002-0010", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s976-002-0020» : Sec := ⟨"/us/or/admin/t976/s976-002-0020", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s976-002-0030» : Sec := ⟨"/us/or/admin/t976/s976-002-0030", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s976-002-0040» : Sec := ⟨"/us/or/admin/t976/s976-002-0040", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce)]⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s976-001-0010», «s976-001-0020», «s976-002-0010», «s976-002-0020», «s976-002-0030», «s976-002-0040»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/admin/t976/s976-", "", "", secs,
  [⟨"001", ["001-0010", "001-0020"]⟩, ⟨"002", ["002-0010", "002-0020", "002-0030", "002-0040"]⟩], by decide +kernel⟩
end S0

end States.OR.Admin.T976
