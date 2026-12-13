import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Const.TIII
open UsLaw

noncomputable def «s1» : Sec := ⟨"/us/or/const/tIII/s1", .inForce, []⟩
noncomputable def «s2» : Sec := ⟨"/us/or/const/tIII/s2", .inForce, []⟩
noncomputable def «s3» : Sec := ⟨"/us/or/const/tIII/s3", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("1/d", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
noncomputable def «s4» : Sec := ⟨"/us/or/const/tIII/s4", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s1», «s2», «s3», «s4»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/const/tIII/s", "", "", secs,
  [⟨"1", ["1"]⟩, ⟨"2", ["2"]⟩, ⟨"3", ["3"]⟩, ⟨"4", ["4"]⟩], by decide +kernel⟩
end S0

end States.OR.Const.TIII
