import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Admin.T699
open UsLaw

noncomputable def «s699-010-0010» : Sec := ⟨"/us/or/admin/t699/s699-010-0010", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s699-010-0020» : Sec := ⟨"/us/or/admin/t699/s699-010-0020", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce), ("11", .inForce), ("12", .inForce)]⟩
noncomputable def «s699-010-0030» : Sec := ⟨"/us/or/admin/t699/s699-010-0030", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s699-010-0040» : Sec := ⟨"/us/or/admin/t699/s699-010-0040", .inForce, []⟩
noncomputable def «s699-010-0050» : Sec := ⟨"/us/or/admin/t699/s699-010-0050", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/a/A", .inForce), ("1/a/B", .inForce), ("1/a/C", .inForce), ("1/a/D", .inForce), ("1/a/E", .inForce), ("1/a/F", .inForce), ("1/b", .inForce), ("1/b/A", .inForce), ("1/b/B", .inForce), ("1/b/C", .inForce), ("1/b/D", .inForce), ("1/b/E", .inForce), ("1/b/F", .inForce), ("1/b/G", .inForce), ("1/c", .inForce), ("1/d", .inForce), ("1/e", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce)]⟩
noncomputable def «s699-010-0060» : Sec := ⟨"/us/or/admin/t699/s699-010-0060", .inForce, []⟩
noncomputable def «s699-010-0070» : Sec := ⟨"/us/or/admin/t699/s699-010-0070", .inForce, []⟩
noncomputable def «s699-010-0080» : Sec := ⟨"/us/or/admin/t699/s699-010-0080", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s699-010-0090» : Sec := ⟨"/us/or/admin/t699/s699-010-0090", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s699-010-0100» : Sec := ⟨"/us/or/admin/t699/s699-010-0100", .inForce, []⟩
noncomputable def «s699-020-0010» : Sec := ⟨"/us/or/admin/t699/s699-020-0010", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)]⟩
noncomputable def «s699-020-0020» : Sec := ⟨"/us/or/admin/t699/s699-020-0020", .inForce, []⟩
noncomputable def «s699-020-0030» : Sec := ⟨"/us/or/admin/t699/s699-020-0030", .inForce, [("1", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("2/c", .inForce), ("2/d", .inForce), ("2/e", .inForce), ("2/f", .inForce), ("2/g", .inForce)]⟩
noncomputable def «s699-020-0040» : Sec := ⟨"/us/or/admin/t699/s699-020-0040", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/a/A", .inForce), ("1/a/B", .inForce), ("1/a/C", .inForce), ("1/a/D", .inForce), ("1/a/E", .inForce), ("1/a/F", .inForce), ("1/b", .inForce), ("1/b/A", .inForce), ("1/b/B", .inForce), ("1/b/B/i", .inForce), ("1/b/B/ii", .inForce), ("1/b/C", .inForce), ("1/b/D", .inForce), ("1/b/E", .inForce), ("1/b/F", .inForce), ("1/b/G", .inForce), ("1/c", .inForce), ("1/d", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce)]⟩
noncomputable def «s699-020-0050» : Sec := ⟨"/us/or/admin/t699/s699-020-0050", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce)]⟩
noncomputable def «s699-020-0060» : Sec := ⟨"/us/or/admin/t699/s699-020-0060", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s699-020-0070» : Sec := ⟨"/us/or/admin/t699/s699-020-0070", .inForce, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s699-010-0010», «s699-010-0020», «s699-010-0030», «s699-010-0040», «s699-010-0050», «s699-010-0060», «s699-010-0070», «s699-010-0080», «s699-010-0090», «s699-010-0100», «s699-020-0010», «s699-020-0020», «s699-020-0030», «s699-020-0040», «s699-020-0050», «s699-020-0060», «s699-020-0070»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/admin/t699/s699-", "", "", secs,
  [⟨"010", ["010-0010", "010-0020", "010-0030", "010-0040", "010-0050", "010-0060", "010-0070", "010-0080", "010-0090", "010-0100"]⟩, ⟨"020", ["020-0010", "020-0020", "020-0030", "020-0040", "020-0050", "020-0060", "020-0070"]⟩], by decide +kernel⟩
end S0

end States.OR.Admin.T699
