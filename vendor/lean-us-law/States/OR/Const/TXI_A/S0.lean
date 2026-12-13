import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Const.TXI_A
open UsLaw

noncomputable def «s1» : Sec := ⟨"/us/or/const/tXI-A/s1", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("1/d", .inForce), ("1/e", .inForce), ("2", .inForce)]⟩
noncomputable def «s2» : Sec := ⟨"/us/or/const/tXI-A/s2", .inForce, []⟩
noncomputable def «s3» : Sec := ⟨"/us/or/const/tXI-A/s3", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("1/d", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("2/c", .inForce), ("3", .inForce)]⟩
noncomputable def «s4» : Sec := ⟨"/us/or/const/tXI-A/s4", .inForce, []⟩
noncomputable def «s5» : Sec := ⟨"/us/or/const/tXI-A/s5", .inForce, []⟩
noncomputable def «s6» : Sec := ⟨"/us/or/const/tXI-A/s6", .inForce, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s1», «s2», «s3», «s4», «s5», «s6»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/const/tXI-A/s", "", "", secs,
  [⟨"1", ["1"]⟩, ⟨"2", ["2"]⟩, ⟨"3", ["3"]⟩, ⟨"4", ["4"]⟩, ⟨"5", ["5"]⟩, ⟨"6", ["6"]⟩], by decide +kernel⟩
end S0

end States.OR.Const.TXI_A
