import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Const.TXI_P
open UsLaw

noncomputable def «s1» : Sec := ⟨"/us/or/const/tXI-P/s1", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
noncomputable def «s2» : Sec := ⟨"/us/or/const/tXI-P/s2", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s3» : Sec := ⟨"/us/or/const/tXI-P/s3", .inForce, []⟩
noncomputable def «s4» : Sec := ⟨"/us/or/const/tXI-P/s4", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/a", .inForce), ("3/b", .inForce)]⟩
noncomputable def «s5» : Sec := ⟨"/us/or/const/tXI-P/s5", .inForce, []⟩
noncomputable def «s6» : Sec := ⟨"/us/or/const/tXI-P/s6", .inForce, []⟩
noncomputable def «s7» : Sec := ⟨"/us/or/const/tXI-P/s7", .inForce, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s1», «s2», «s3», «s4», «s5», «s6», «s7»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/const/tXI-P/s", "", "", secs,
  [⟨"1", ["1"]⟩, ⟨"2", ["2"]⟩, ⟨"3", ["3"]⟩, ⟨"4", ["4"]⟩, ⟨"5", ["5"]⟩, ⟨"6", ["6"]⟩, ⟨"7", ["7"]⟩], by decide +kernel⟩
end S0

end States.OR.Const.TXI_P
