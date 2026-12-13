import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Admin.T834
open UsLaw

noncomputable def «s834-020-0000» : Sec := ⟨"/us/or/admin/t834/s834-020-0000", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce)]⟩
noncomputable def «s834-030-0000» : Sec := ⟨"/us/or/admin/t834/s834-030-0000", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/a", .inForce), ("3/a/A", .inForce), ("3/a/B", .inForce), ("3/a/C", .inForce), ("3/a/D", .inForce), ("3/b", .inForce), ("3/b/A", .inForce), ("3/b/B", .inForce), ("3/c", .inForce), ("3/c/A", .inForce), ("3/c/B", .inForce)]⟩
noncomputable def «s834-030-0010» : Sec := ⟨"/us/or/admin/t834/s834-030-0010", .inForce, [("1", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("2/c", .inForce), ("2/d", .inForce), ("2/e", .inForce), ("3", .inForce), ("3/a", .inForce), ("3/b", .inForce), ("3/c", .inForce), ("3/d", .inForce), ("3/e", .inForce), ("4", .inForce), ("5", .inForce)]⟩
noncomputable def «s834-040-0000» : Sec := ⟨"/us/or/admin/t834/s834-040-0000", .inForce, [("1", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("2/c", .inForce), ("2/d", .inForce), ("2/d/A", .inForce), ("2/d/B", .inForce), ("2/d/C", .inForce), ("2/d/D", .inForce)]⟩
noncomputable def «s834-050-0000» : Sec := ⟨"/us/or/admin/t834/s834-050-0000", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("8/a", .inForce), ("8/b", .inForce), ("9", .inForce), ("10", .inForce), ("10/a", .inForce), ("10/b", .inForce), ("10/c", .inForce), ("11", .inForce)]⟩
noncomputable def «s834-050-0010» : Sec := ⟨"/us/or/admin/t834/s834-050-0010", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/a", .inForce), ("3/b", .inForce), ("3/c", .inForce), ("4", .inForce), ("5", .inForce), ("5/1", .inForce), ("5/2", .inForce)]⟩
noncomputable def «s834-060-0000» : Sec := ⟨"/us/or/admin/t834/s834-060-0000", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce)]⟩
noncomputable def «s834-060-0010» : Sec := ⟨"/us/or/admin/t834/s834-060-0010", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s834-020-0000», «s834-030-0000», «s834-030-0010», «s834-040-0000», «s834-050-0000», «s834-050-0010», «s834-060-0000», «s834-060-0010»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/admin/t834/s834-", "", "", secs,
  [⟨"020", ["020-0000"]⟩, ⟨"030", ["030-0000", "030-0010"]⟩, ⟨"040", ["040-0000"]⟩, ⟨"050", ["050-0000", "050-0010"]⟩, ⟨"060", ["060-0000", "060-0010"]⟩], by decide +kernel⟩
end S0

end States.OR.Admin.T834
