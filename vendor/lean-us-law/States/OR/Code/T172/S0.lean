import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T172
open UsLaw

noncomputable def «s172.010» : Sec := ⟨"/us/or/code/t172/s172.010", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
noncomputable def «s172.020» : Sec := ⟨"/us/or/code/t172/s172.020", .inForce, []⟩
noncomputable def «s172.100» : Sec := ⟨"/us/or/code/t172/s172.100", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s172.110» : Sec := ⟨"/us/or/code/t172/s172.110", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("1/d", .inForce), ("1/e", .inForce), ("1/f", .inForce), ("1/g", .inForce), ("1/h", .inForce), ("1/i", .inForce), ("1/j", .inForce), ("1/k", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce)]⟩
noncomputable def «s172.120» : Sec := ⟨"/us/or/code/t172/s172.120", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩
noncomputable def «s172.130» : Sec := ⟨"/us/or/code/t172/s172.130", .inForce, []⟩
noncomputable def «s172.140» : Sec := ⟨"/us/or/code/t172/s172.140", .inForce, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s172.010», «s172.020», «s172.100», «s172.110», «s172.120», «s172.130», «s172.140»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t172/s172.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"100", ["100"]⟩, ⟨"110", ["110"]⟩, ⟨"120", ["120"]⟩, ⟨"130", ["130"]⟩, ⟨"140", ["140"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T172
