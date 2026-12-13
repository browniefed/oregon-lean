import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Const.TV
open UsLaw

noncomputable def «s1» : Sec := ⟨"/us/or/const/tV/s1", .inForce, []⟩
noncomputable def «s10» : Sec := ⟨"/us/or/const/tV/s10", .inForce, []⟩
noncomputable def «s11» : Sec := ⟨"/us/or/const/tV/s11", .inForce, []⟩
noncomputable def «s12» : Sec := ⟨"/us/or/const/tV/s12", .inForce, []⟩
noncomputable def «s13» : Sec := ⟨"/us/or/const/tV/s13", .inForce, []⟩
noncomputable def «s14» : Sec := ⟨"/us/or/const/tV/s14", .inForce, []⟩
noncomputable def «s15» : Sec := ⟨"/us/or/const/tV/s15", .inForce, []⟩
noncomputable def «s15a» : Sec := ⟨"/us/or/const/tV/s15a", .inForce, []⟩
noncomputable def «s15b» : Sec := ⟨"/us/or/const/tV/s15b", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
noncomputable def «s16» : Sec := ⟨"/us/or/const/tV/s16", .inForce, []⟩
noncomputable def «s17» : Sec := ⟨"/us/or/const/tV/s17", .inForce, []⟩
noncomputable def «s18» : Sec := ⟨"/us/or/const/tV/s18", .inForce, []⟩
noncomputable def «s2» : Sec := ⟨"/us/or/const/tV/s2", .inForce, []⟩
noncomputable def «s3» : Sec := ⟨"/us/or/const/tV/s3", .inForce, []⟩
noncomputable def «s4» : Sec := ⟨"/us/or/const/tV/s4", .inForce, []⟩
noncomputable def «s5» : Sec := ⟨"/us/or/const/tV/s5", .inForce, []⟩
noncomputable def «s6» : Sec := ⟨"/us/or/const/tV/s6", .inForce, []⟩
noncomputable def «s7» : Sec := ⟨"/us/or/const/tV/s7", .inForce, []⟩
noncomputable def «s8» : Sec := ⟨"/us/or/const/tV/s8", .repealed, []⟩
noncomputable def «s8a» : Sec := ⟨"/us/or/const/tV/s8a", .inForce, []⟩
noncomputable def «s9» : Sec := ⟨"/us/or/const/tV/s9", .inForce, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s1», «s10», «s11», «s12», «s13», «s14», «s15», «s15a», «s15b», «s16», «s17», «s18», «s2», «s3», «s4», «s5», «s6», «s7», «s8», «s8a», «s9»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/const/tV/s", "", "", secs,
  [⟨"1", ["1"]⟩, ⟨"10", ["10"]⟩, ⟨"11", ["11"]⟩, ⟨"12", ["12"]⟩, ⟨"13", ["13"]⟩, ⟨"14", ["14"]⟩, ⟨"15", ["15", "15a", "15b"]⟩, ⟨"16", ["16"]⟩, ⟨"17", ["17"]⟩, ⟨"18", ["18"]⟩, ⟨"2", ["2"]⟩, ⟨"3", ["3"]⟩, ⟨"4", ["4"]⟩, ⟨"5", ["5"]⟩, ⟨"6", ["6"]⟩, ⟨"7", ["7"]⟩, ⟨"8", ["8", "8a"]⟩, ⟨"9", ["9"]⟩], by decide +kernel⟩
end S0

end States.OR.Const.TV
