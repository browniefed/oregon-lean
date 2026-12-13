import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Admin.T925
open UsLaw

noncomputable def «s925-100-0001» : Sec := ⟨"/us/or/admin/t925/s925-100-0001", .inForce, []⟩
noncomputable def «s925-100-0002» : Sec := ⟨"/us/or/admin/t925/s925-100-0002", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce)]⟩
noncomputable def «s925-100-0003» : Sec := ⟨"/us/or/admin/t925/s925-100-0003", .inForce, [("1", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("2/c", .inForce), ("2/d", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("5/a", .inForce), ("5/b", .inForce), ("6", .inForce), ("6/a", .inForce), ("6/b", .inForce), ("6/c", .inForce), ("6/d", .inForce), ("6/e", .inForce), ("6/f", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce)]⟩
noncomputable def «s925-200-0010» : Sec := ⟨"/us/or/admin/t925/s925-200-0010", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("7/a", .inForce), ("7/b", .inForce), ("7/c", .inForce)]⟩
noncomputable def «s925-200-0020» : Sec := ⟨"/us/or/admin/t925/s925-200-0020", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("1/d", .inForce), ("1/e", .inForce), ("1/f", .inForce), ("1/g", .inForce), ("1/h", .inForce), ("1/i", .inForce), ("1/j", .inForce), ("1/k", .inForce), ("1/l", .inForce), ("1/m", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/a/A", .inForce), ("2/a/B", .inForce), ("2/b", .inForce), ("2/c", .inForce), ("2/d", .inForce), ("2/e", .inForce), ("2/f", .inForce), ("2/g", .inForce), ("2/h", .inForce), ("2/i", .inForce), ("2/i/A", .inForce), ("2/i/B", .inForce), ("2/j", .inForce), ("2/j/A", .inForce), ("2/j/A/i", .inForce), ("2/j/A/ii", .inForce), ("2/j/B", .inForce), ("2/j/C", .inForce), ("2/j/D", .inForce), ("2/k", .inForce), ("2/k/A", .inForce), ("2/k/A/i", .inForce), ("2/k/A/i/I", .inForce), ("2/k/A/i/II", .inForce), ("2/k/A/i/III", .inForce), ("2/k/A/i/IV", .inForce), ("2/k/A/i/V", .inForce), ("2/k/A/ii", .inForce), ("2/k/B", .inForce), ("2/k/B/i", .inForce), ("2/k/B/ii", .inForce), ("2/k/B/iii", .inForce), ("2/k/C", .inForce), ("2/k/C/i", .inForce), ("2/k/C/ii", .inForce), ("2/k/C/iii", .inForce), ("2/k/C/iv", .inForce), ("2/k/D", .inForce), ("2/k/D/i", .inForce), ("2/k/D/ii", .inForce), ("2/k/D/iii", .inForce), ("2/k/D/iv", .inForce), ("2/k/D/v", .inForce), ("2/k/D/vi", .inForce), ("2/l", .inForce), ("2/l/A", .inForce), ("2/l/B", .inForce), ("2/m", .inForce), ("2/n", .inForce)]⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s925-100-0001», «s925-100-0002», «s925-100-0003», «s925-200-0010», «s925-200-0020»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/admin/t925/s925-", "", "", secs,
  [⟨"100", ["100-0001", "100-0002", "100-0003"]⟩, ⟨"200", ["200-0010", "200-0020"]⟩], by decide +kernel⟩
end S0

end States.OR.Admin.T925
