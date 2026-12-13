import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T177
open UsLaw

noncomputable def «s177.010» : Sec := ⟨"/us/or/code/t177/s177.010", .inForce, []⟩
noncomputable def «s177.020» : Sec := ⟨"/us/or/code/t177/s177.020", .inForce, []⟩
noncomputable def «s177.030» : Sec := ⟨"/us/or/code/t177/s177.030", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
noncomputable def «s177.040» : Sec := ⟨"/us/or/code/t177/s177.040", .inForce, []⟩
noncomputable def «s177.050» : Sec := ⟨"/us/or/code/t177/s177.050", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)]⟩
noncomputable def «s177.060» : Sec := ⟨"/us/or/code/t177/s177.060", .inForce, []⟩
noncomputable def «s177.065» : Sec := ⟨"/us/or/code/t177/s177.065", .inForce, [("1", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("2/c", .inForce)]⟩
noncomputable def «s177.070» : Sec := ⟨"/us/or/code/t177/s177.070", .inForce, []⟩
noncomputable def «s177.075» : Sec := ⟨"/us/or/code/t177/s177.075", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("2/c", .inForce), ("2/d", .inForce), ("2/e", .inForce)]⟩
noncomputable def «s177.080» : Sec := ⟨"/us/or/code/t177/s177.080", .inForce, []⟩
noncomputable def «s177.090» : Sec := ⟨"/us/or/code/t177/s177.090", .repealed, []⟩
noncomputable def «s177.100» : Sec := ⟨"/us/or/code/t177/s177.100", .repealed, []⟩
noncomputable def «s177.110» : Sec := ⟨"/us/or/code/t177/s177.110", .inForce, []⟩
noncomputable def «s177.120» : Sec := ⟨"/us/or/code/t177/s177.120", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
noncomputable def «s177.130» : Sec := ⟨"/us/or/code/t177/s177.130", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s177.140» : Sec := ⟨"/us/or/code/t177/s177.140", .inForce, []⟩
noncomputable def «s177.150» : Sec := ⟨"/us/or/code/t177/s177.150", .inForce, []⟩
noncomputable def «s177.170» : Sec := ⟨"/us/or/code/t177/s177.170", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
noncomputable def «s177.180» : Sec := ⟨"/us/or/code/t177/s177.180", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/a", .inForce), ("3/b", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("6/a", .inForce), ("6/b", .inForce), ("6/c", .inForce), ("7", .inForce), ("8", .inForce)]⟩
noncomputable def «s177.190» : Sec := ⟨"/us/or/code/t177/s177.190", .inForce, []⟩
noncomputable def «s177.200» : Sec := ⟨"/us/or/code/t177/s177.200", .renumbered, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s177.010», «s177.020», «s177.030», «s177.040», «s177.050», «s177.060», «s177.065», «s177.070», «s177.075», «s177.080», «s177.090», «s177.100», «s177.110», «s177.120», «s177.130», «s177.140», «s177.150», «s177.170», «s177.180», «s177.190», «s177.200»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t177/s177.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩, ⟨"050", ["050"]⟩, ⟨"060", ["060"]⟩, ⟨"065", ["065"]⟩, ⟨"070", ["070"]⟩, ⟨"075", ["075"]⟩, ⟨"080", ["080"]⟩, ⟨"090", ["090"]⟩, ⟨"100", ["100"]⟩, ⟨"110", ["110"]⟩, ⟨"120", ["120"]⟩, ⟨"130", ["130"]⟩, ⟨"140", ["140"]⟩, ⟨"150", ["150"]⟩, ⟨"170", ["170"]⟩, ⟨"180", ["180"]⟩, ⟨"190", ["190"]⟩, ⟨"200", ["200"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T177
