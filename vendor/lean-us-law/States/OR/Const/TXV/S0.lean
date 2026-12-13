import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Const.TXV
open UsLaw

noncomputable def «s1» : Sec := ⟨"/us/or/const/tXV/s1", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s10» : Sec := ⟨"/us/or/const/tXV/s10", .inForce, [("1", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("2/c", .inForce), ("2/d", .inForce), ("3", .inForce), ("3/a", .inForce), ("3/b", .inForce), ("3/c", .inForce), ("3/d", .inForce), ("4", .inForce), ("5", .inForce), ("5/a", .inForce), ("5/b", .inForce), ("5/c", .inForce), ("6", .inForce), ("6/a", .inForce), ("6/b", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce), ("11", .inForce), ("12", .inForce), ("12/a", .inForce), ("12/b", .inForce), ("12/c", .inForce), ("13", .inForce), ("13/a", .inForce), ("13/b", .inForce), ("13/c", .inForce), ("14", .inForce), ("15", .inForce), ("16", .inForce)]⟩
noncomputable def «s2» : Sec := ⟨"/us/or/const/tXV/s2", .inForce, []⟩
noncomputable def «s3» : Sec := ⟨"/us/or/const/tXV/s3", .inForce, []⟩
noncomputable def «s4» : Sec := ⟨"/us/or/const/tXV/s4", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("4/a", .inForce), ("4/b", .inForce), ("4/c", .inForce), ("4/d", .inForce), ("5", .inForce), ("5/a", .inForce), ("5/b", .inForce), ("6", .inForce), ("6/a", .inForce), ("6/a/A", .inForce), ("6/a/B", .inForce), ("6/a/C", .inForce), ("6/b", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce)]⟩
noncomputable def «s4a» : Sec := ⟨"/us/or/const/tXV/s4a", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("1/d", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("2/c", .inForce), ("3", .inForce)]⟩
noncomputable def «s4b» : Sec := ⟨"/us/or/const/tXV/s4b", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("1/d", .inForce), ("1/e", .inForce), ("1/f", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("2/c", .inForce), ("2/d", .inForce), ("3", .inForce), ("3/a", .inForce), ("3/b", .inForce), ("3/c", .inForce), ("3/d", .inForce), ("3/e", .inForce), ("3/f", .inForce)]⟩
noncomputable def «s4c» : Sec := ⟨"/us/or/const/tXV/s4c", .inForce, []⟩
noncomputable def «s4d» : Sec := ⟨"/us/or/const/tXV/s4d", .repealed, []⟩
noncomputable def «s4e» : Sec := ⟨"/us/or/const/tXV/s4e", .repealed, []⟩
noncomputable def «s4f» : Sec := ⟨"/us/or/const/tXV/s4f", .inForce, [("1", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("2/c", .inForce), ("3", .inForce)]⟩
noncomputable def «s5» : Sec := ⟨"/us/or/const/tXV/s5", .inForce, []⟩
noncomputable def «s5a» : Sec := ⟨"/us/or/const/tXV/s5a", .inForce, []⟩
noncomputable def «s6» : Sec := ⟨"/us/or/const/tXV/s6", .inForce, []⟩
noncomputable def «s7» : Sec := ⟨"/us/or/const/tXV/s7", .inForce, []⟩
noncomputable def «s8» : Sec := ⟨"/us/or/const/tXV/s8", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s8a» : Sec := ⟨"/us/or/const/tXV/s8a", .omitted, []⟩
noncomputable def «s8~former» : Sec := ⟨"/us/or/const/tXV/s8~former", .repealed, []⟩
noncomputable def «s9» : Sec := ⟨"/us/or/const/tXV/s9", .inForce, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s1», «s10», «s2», «s3», «s4», «s4a», «s4b», «s4c», «s4d», «s4e», «s4f», «s5», «s5a», «s6», «s7», «s8», «s8a», «s8~former», «s9»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/const/tXV/s", "", "", secs,
  [⟨"1", ["1"]⟩, ⟨"10", ["10"]⟩, ⟨"2", ["2"]⟩, ⟨"3", ["3"]⟩, ⟨"4", ["4", "4a", "4b", "4c", "4d", "4e", "4f"]⟩, ⟨"5", ["5", "5a"]⟩, ⟨"6", ["6"]⟩, ⟨"7", ["7"]⟩, ⟨"8", ["8", "8a", "8~former"]⟩, ⟨"9", ["9"]⟩], by decide +kernel⟩
end S0

end States.OR.Const.TXV
