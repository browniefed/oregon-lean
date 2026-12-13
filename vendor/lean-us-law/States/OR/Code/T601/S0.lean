import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T601
open UsLaw

noncomputable def «s601.010» : Sec := ⟨"/us/or/code/t601/s601.010", .inForce, []⟩
noncomputable def «s601.020» : Sec := ⟨"/us/or/code/t601/s601.020", .inForce, [("1", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce)]⟩
noncomputable def «s601.030» : Sec := ⟨"/us/or/code/t601/s601.030", .inForce, []⟩
noncomputable def «s601.040» : Sec := ⟨"/us/or/code/t601/s601.040", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s601.050» : Sec := ⟨"/us/or/code/t601/s601.050", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("2", .inForce)]⟩
noncomputable def «s601.060» : Sec := ⟨"/us/or/code/t601/s601.060", .inForce, []⟩
noncomputable def «s601.070» : Sec := ⟨"/us/or/code/t601/s601.070", .inForce, []⟩
noncomputable def «s601.080» : Sec := ⟨"/us/or/code/t601/s601.080", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s601.090» : Sec := ⟨"/us/or/code/t601/s601.090", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)]⟩
noncomputable def «s601.100» : Sec := ⟨"/us/or/code/t601/s601.100", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
noncomputable def «s601.110» : Sec := ⟨"/us/or/code/t601/s601.110", .inForce, []⟩
noncomputable def «s601.120» : Sec := ⟨"/us/or/code/t601/s601.120", .inForce, []⟩
noncomputable def «s601.130» : Sec := ⟨"/us/or/code/t601/s601.130", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s601.140» : Sec := ⟨"/us/or/code/t601/s601.140", .inForce, []⟩
noncomputable def «s601.990» : Sec := ⟨"/us/or/code/t601/s601.990", .inForce, [("1", .inForce), ("2", .inForce)]⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s601.010», «s601.020», «s601.030», «s601.040», «s601.050», «s601.060», «s601.070», «s601.080», «s601.090», «s601.100», «s601.110», «s601.120», «s601.130», «s601.140», «s601.990»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t601/s601.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩, ⟨"050", ["050"]⟩, ⟨"060", ["060"]⟩, ⟨"070", ["070"]⟩, ⟨"080", ["080"]⟩, ⟨"090", ["090"]⟩, ⟨"100", ["100"]⟩, ⟨"110", ["110"]⟩, ⟨"120", ["120"]⟩, ⟨"130", ["130"]⟩, ⟨"140", ["140"]⟩, ⟨"990", ["990"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T601
