import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Const.TIX
open UsLaw

noncomputable def «s1» : Sec := ⟨"/us/or/const/tIX/s1", .inForce, []⟩
noncomputable def «s1a» : Sec := ⟨"/us/or/const/tIX/s1a", .inForce, []⟩
noncomputable def «s1b» : Sec := ⟨"/us/or/const/tIX/s1b", .inForce, []⟩
noncomputable def «s1c» : Sec := ⟨"/us/or/const/tIX/s1c", .inForce, []⟩
noncomputable def «s10» : Sec := ⟨"/us/or/const/tIX/s10", .inForce, [("1", .inForce), ("1/2", .inForce), ("1/3", .inForce)]⟩
noncomputable def «s11» : Sec := ⟨"/us/or/const/tIX/s11", .inForce, [("1", .inForce)]⟩
noncomputable def «s12» : Sec := ⟨"/us/or/const/tIX/s12", .inForce, [("1", .inForce)]⟩
noncomputable def «s13» : Sec := ⟨"/us/or/const/tIX/s13", .inForce, []⟩
noncomputable def «s14» : Sec := ⟨"/us/or/const/tIX/s14", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("5/a", .inForce), ("5/b", .inForce), ("5/c", .inForce), ("5/d", .inForce), ("6", .inForce), ("6/a", .inForce), ("6/b", .inForce), ("7", .inForce), ("7/a", .inForce), ("7/b", .inForce), ("7/c", .inForce)]⟩
noncomputable def «s15» : Sec := ⟨"/us/or/const/tIX/s15", .inForce, []⟩
noncomputable def «s2» : Sec := ⟨"/us/or/const/tIX/s2", .inForce, []⟩
noncomputable def «s3» : Sec := ⟨"/us/or/const/tIX/s3", .inForce, []⟩
noncomputable def «s3a» : Sec := ⟨"/us/or/const/tIX/s3a", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("2/c", .inForce), ("2/d", .inForce), ("3", .inForce)]⟩
noncomputable def «s3b» : Sec := ⟨"/us/or/const/tIX/s3b", .inForce, []⟩
noncomputable def «s3~former» : Sec := ⟨"/us/or/const/tIX/s3~former", .repealed, []⟩
noncomputable def «s4» : Sec := ⟨"/us/or/const/tIX/s4", .inForce, []⟩
noncomputable def «s5» : Sec := ⟨"/us/or/const/tIX/s5", .inForce, []⟩
noncomputable def «s6» : Sec := ⟨"/us/or/const/tIX/s6", .inForce, []⟩
noncomputable def «s7» : Sec := ⟨"/us/or/const/tIX/s7", .inForce, []⟩
noncomputable def «s8» : Sec := ⟨"/us/or/const/tIX/s8", .inForce, []⟩
noncomputable def «s9» : Sec := ⟨"/us/or/const/tIX/s9", .inForce, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s1», «s1a», «s1b», «s1c», «s10», «s11», «s12», «s13», «s14», «s15», «s2», «s3», «s3a», «s3b», «s3~former», «s4», «s5», «s6», «s7», «s8», «s9»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/const/tIX/s", "", "", secs,
  [⟨"1", ["1", "1a", "1b", "1c"]⟩, ⟨"10", ["10"]⟩, ⟨"11", ["11"]⟩, ⟨"12", ["12"]⟩, ⟨"13", ["13"]⟩, ⟨"14", ["14"]⟩, ⟨"15", ["15"]⟩, ⟨"2", ["2"]⟩, ⟨"3", ["3", "3a", "3b", "3~former"]⟩, ⟨"4", ["4"]⟩, ⟨"5", ["5"]⟩, ⟨"6", ["6"]⟩, ⟨"7", ["7"]⟩, ⟨"8", ["8"]⟩, ⟨"9", ["9"]⟩], by decide +kernel⟩
end S0

end States.OR.Const.TIX
