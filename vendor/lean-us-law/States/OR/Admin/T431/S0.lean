import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Admin.T431
open UsLaw

noncomputable def «s431-121-2000» : Sec := ⟨"/us/or/admin/t431/s431-121-2000", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("4/a", .inForce), ("4/b", .inForce), ("4/c", .inForce), ("4/d", .inForce), ("4/e", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce), ("10/a", .inForce), ("10/b", .inForce), ("11", .inForce), ("12", .inForce), ("13", .inForce), ("14", .inForce), ("14/a", .inForce), ("14/b", .inForce), ("15", .inForce), ("16", .inForce), ("17", .inForce), ("18", .inForce), ("19", .inForce), ("20", .inForce), ("21", .inForce), ("22", .inForce)]⟩
noncomputable def «s431-121-2005» : Sec := ⟨"/us/or/admin/t431/s431-121-2005", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("1/d", .inForce), ("1/e", .inForce), ("1/f", .inForce), ("1/g", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)]⟩
noncomputable def «s431-121-2010» : Sec := ⟨"/us/or/admin/t431/s431-121-2010", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/a", .inForce), ("3/b", .inForce), ("3/c", .inForce), ("4", .inForce), ("4/a", .inForce), ("4/b", .inForce), ("4/c", .inForce), ("4/d", .inForce), ("4/e", .inForce), ("5", .inForce), ("5/a", .inForce), ("5/b", .inForce), ("6", .inForce)]⟩
noncomputable def «s431-121-2020» : Sec := ⟨"/us/or/admin/t431/s431-121-2020", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)]⟩
noncomputable def «s431-121-2030» : Sec := ⟨"/us/or/admin/t431/s431-121-2030", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
noncomputable def «s431-121-2050» : Sec := ⟨"/us/or/admin/t431/s431-121-2050", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("3", .inForce)]⟩
noncomputable def «s431-121-2065» : Sec := ⟨"/us/or/admin/t431/s431-121-2065", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s431-121-2000», «s431-121-2005», «s431-121-2010», «s431-121-2020», «s431-121-2030», «s431-121-2050», «s431-121-2065»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/admin/t431/s431-121-", "", "", secs,
  [⟨"2000", ["2000"]⟩, ⟨"2005", ["2005"]⟩, ⟨"2010", ["2010"]⟩, ⟨"2020", ["2020"]⟩, ⟨"2030", ["2030"]⟩, ⟨"2050", ["2050"]⟩, ⟨"2065", ["2065"]⟩], by decide +kernel⟩
end S0

end States.OR.Admin.T431
