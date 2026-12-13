import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Const.TVII_Amended
open UsLaw

noncomputable def «s1» : Sec := ⟨"/us/or/const/tVII-Amended/s1", .inForce, []⟩
noncomputable def «s1a» : Sec := ⟨"/us/or/const/tVII-Amended/s1a", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s2» : Sec := ⟨"/us/or/const/tVII-Amended/s2", .inForce, []⟩
noncomputable def «s2a» : Sec := ⟨"/us/or/const/tVII-Amended/s2a", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s2b» : Sec := ⟨"/us/or/const/tVII-Amended/s2b", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s3» : Sec := ⟨"/us/or/const/tVII-Amended/s3", .inForce, []⟩
noncomputable def «s4» : Sec := ⟨"/us/or/const/tVII-Amended/s4", .inForce, []⟩
noncomputable def «s5» : Sec := ⟨"/us/or/const/tVII-Amended/s5", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("1/d", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)]⟩
noncomputable def «s5~former» : Sec := ⟨"/us/or/const/tVII-Amended/s5~former", .repealed, []⟩
noncomputable def «s6» : Sec := ⟨"/us/or/const/tVII-Amended/s6", .inForce, []⟩
noncomputable def «s7» : Sec := ⟨"/us/or/const/tVII-Amended/s7", .inForce, []⟩
noncomputable def «s8» : Sec := ⟨"/us/or/const/tVII-Amended/s8", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("1/d", .inForce), ("1/e", .inForce), ("1/f", .inForce), ("2", .inForce)]⟩
noncomputable def «s9» : Sec := ⟨"/us/or/const/tVII-Amended/s9", .inForce, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s1», «s1a», «s2», «s2a», «s2b», «s3», «s4», «s5», «s5~former», «s6», «s7», «s8», «s9»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/const/tVII-Amended/s", "", "", secs,
  [⟨"1", ["1", "1a"]⟩, ⟨"2", ["2", "2a", "2b"]⟩, ⟨"3", ["3"]⟩, ⟨"4", ["4"]⟩, ⟨"5", ["5", "5~former"]⟩, ⟨"6", ["6"]⟩, ⟨"7", ["7"]⟩, ⟨"8", ["8"]⟩, ⟨"9", ["9"]⟩], by decide +kernel⟩
end S0

end States.OR.Const.TVII_Amended
