import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Const.TVI
open UsLaw

noncomputable def «s1» : Sec := ⟨"/us/or/const/tVI/s1", .inForce, []⟩
noncomputable def «s10» : Sec := ⟨"/us/or/const/tVI/s10", .inForce, []⟩
noncomputable def «s2» : Sec := ⟨"/us/or/const/tVI/s2", .inForce, []⟩
noncomputable def «s3» : Sec := ⟨"/us/or/const/tVI/s3", .inForce, []⟩
noncomputable def «s4» : Sec := ⟨"/us/or/const/tVI/s4", .inForce, []⟩
noncomputable def «s5» : Sec := ⟨"/us/or/const/tVI/s5", .inForce, []⟩
noncomputable def «s6» : Sec := ⟨"/us/or/const/tVI/s6", .inForce, []⟩
noncomputable def «s7» : Sec := ⟨"/us/or/const/tVI/s7", .inForce, []⟩
noncomputable def «s8» : Sec := ⟨"/us/or/const/tVI/s8", .inForce, []⟩
noncomputable def «s9» : Sec := ⟨"/us/or/const/tVI/s9", .inForce, []⟩
noncomputable def «s9a» : Sec := ⟨"/us/or/const/tVI/s9a", .repealed, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s1», «s10», «s2», «s3», «s4», «s5», «s6», «s7», «s8», «s9», «s9a»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/const/tVI/s", "", "", secs,
  [⟨"1", ["1"]⟩, ⟨"10", ["10"]⟩, ⟨"2", ["2"]⟩, ⟨"3", ["3"]⟩, ⟨"4", ["4"]⟩, ⟨"5", ["5"]⟩, ⟨"6", ["6"]⟩, ⟨"7", ["7"]⟩, ⟨"8", ["8"]⟩, ⟨"9", ["9", "9a"]⟩], by decide +kernel⟩
end S0

end States.OR.Const.TVI
