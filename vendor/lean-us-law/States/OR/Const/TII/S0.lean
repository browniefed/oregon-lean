import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Const.TII
open UsLaw

noncomputable def «s1» : Sec := ⟨"/us/or/const/tII/s1", .inForce, []⟩
noncomputable def «s10» : Sec := ⟨"/us/or/const/tII/s10", .inForce, []⟩
noncomputable def «s11» : Sec := ⟨"/us/or/const/tII/s11", .inForce, []⟩
noncomputable def «s12» : Sec := ⟨"/us/or/const/tII/s12", .inForce, []⟩
noncomputable def «s13» : Sec := ⟨"/us/or/const/tII/s13", .inForce, []⟩
noncomputable def «s14» : Sec := ⟨"/us/or/const/tII/s14", .inForce, []⟩
noncomputable def «s14a» : Sec := ⟨"/us/or/const/tII/s14a", .inForce, []⟩
noncomputable def «s15» : Sec := ⟨"/us/or/const/tII/s15", .inForce, []⟩
noncomputable def «s16» : Sec := ⟨"/us/or/const/tII/s16", .inForce, []⟩
noncomputable def «s17» : Sec := ⟨"/us/or/const/tII/s17", .inForce, []⟩
noncomputable def «s18» : Sec := ⟨"/us/or/const/tII/s18", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce)]⟩
noncomputable def «s2» : Sec := ⟨"/us/or/const/tII/s2", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("2", .inForce)]⟩
noncomputable def «s22» : Sec := ⟨"/us/or/const/tII/s22", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
noncomputable def «s23» : Sec := ⟨"/us/or/const/tII/s23", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
noncomputable def «s24» : Sec := ⟨"/us/or/const/tII/s24", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s3» : Sec := ⟨"/us/or/const/tII/s3", .inForce, []⟩
noncomputable def «s4» : Sec := ⟨"/us/or/const/tII/s4", .inForce, []⟩
noncomputable def «s5» : Sec := ⟨"/us/or/const/tII/s5", .inForce, []⟩
noncomputable def «s6» : Sec := ⟨"/us/or/const/tII/s6", .repealed, []⟩
noncomputable def «s7» : Sec := ⟨"/us/or/const/tII/s7", .inForce, []⟩
noncomputable def «s8» : Sec := ⟨"/us/or/const/tII/s8", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("1/d", .inForce)]⟩
noncomputable def «s9» : Sec := ⟨"/us/or/const/tII/s9", .inForce, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s1», «s10», «s11», «s12», «s13», «s14», «s14a», «s15», «s16», «s17», «s18», «s2», «s22», «s23», «s24», «s3», «s4», «s5», «s6», «s7», «s8», «s9»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/const/tII/s", "", "", secs,
  [⟨"1", ["1"]⟩, ⟨"10", ["10"]⟩, ⟨"11", ["11"]⟩, ⟨"12", ["12"]⟩, ⟨"13", ["13"]⟩, ⟨"14", ["14", "14a"]⟩, ⟨"15", ["15"]⟩, ⟨"16", ["16"]⟩, ⟨"17", ["17"]⟩, ⟨"18", ["18"]⟩, ⟨"2", ["2"]⟩, ⟨"22", ["22"]⟩, ⟨"23", ["23"]⟩, ⟨"24", ["24"]⟩, ⟨"3", ["3"]⟩, ⟨"4", ["4"]⟩, ⟨"5", ["5"]⟩, ⟨"6", ["6"]⟩, ⟨"7", ["7"]⟩, ⟨"8", ["8"]⟩, ⟨"9", ["9"]⟩], by decide +kernel⟩
end S0

end States.OR.Const.TII
