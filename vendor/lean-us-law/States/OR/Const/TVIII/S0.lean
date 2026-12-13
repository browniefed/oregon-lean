import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Const.TVIII
open UsLaw

noncomputable def «s1» : Sec := ⟨"/us/or/const/tVIII/s1", .inForce, []⟩
noncomputable def «s2» : Sec := ⟨"/us/or/const/tVIII/s2", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("1/d", .inForce), ("1/e", .inForce), ("1/f", .inForce), ("1/g", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce)]⟩
noncomputable def «s3» : Sec := ⟨"/us/or/const/tVIII/s3", .inForce, []⟩
noncomputable def «s4» : Sec := ⟨"/us/or/const/tVIII/s4", .inForce, []⟩
noncomputable def «s5» : Sec := ⟨"/us/or/const/tVIII/s5", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s6» : Sec := ⟨"/us/or/const/tVIII/s6", .repealed, []⟩
noncomputable def «s7» : Sec := ⟨"/us/or/const/tVIII/s7", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s8» : Sec := ⟨"/us/or/const/tVIII/s8", .inForce, [("1", .inForce), ("2", .inForce)]⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s1», «s2», «s3», «s4», «s5», «s6», «s7», «s8»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/const/tVIII/s", "", "", secs,
  [⟨"1", ["1"]⟩, ⟨"2", ["2"]⟩, ⟨"3", ["3"]⟩, ⟨"4", ["4"]⟩, ⟨"5", ["5"]⟩, ⟨"6", ["6"]⟩, ⟨"7", ["7"]⟩, ⟨"8", ["8"]⟩], by decide +kernel⟩
end S0

end States.OR.Const.TVIII
