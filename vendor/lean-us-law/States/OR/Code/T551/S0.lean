import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T551
open UsLaw

noncomputable def «s551.010» : Sec := ⟨"/us/or/code/t551/s551.010", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s551.020» : Sec := ⟨"/us/or/code/t551/s551.020", .inForce, []⟩
noncomputable def «s551.030» : Sec := ⟨"/us/or/code/t551/s551.030", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s551.040» : Sec := ⟨"/us/or/code/t551/s551.040", .inForce, []⟩
noncomputable def «s551.050» : Sec := ⟨"/us/or/code/t551/s551.050", .inForce, []⟩
noncomputable def «s551.060» : Sec := ⟨"/us/or/code/t551/s551.060", .inForce, []⟩
noncomputable def «s551.070» : Sec := ⟨"/us/or/code/t551/s551.070", .inForce, []⟩
noncomputable def «s551.080» : Sec := ⟨"/us/or/code/t551/s551.080", .inForce, []⟩
noncomputable def «s551.090» : Sec := ⟨"/us/or/code/t551/s551.090", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
noncomputable def «s551.100» : Sec := ⟨"/us/or/code/t551/s551.100", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("1/d", .inForce), ("2", .inForce)]⟩
noncomputable def «s551.110» : Sec := ⟨"/us/or/code/t551/s551.110", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
noncomputable def «s551.120» : Sec := ⟨"/us/or/code/t551/s551.120", .inForce, []⟩
noncomputable def «s551.130» : Sec := ⟨"/us/or/code/t551/s551.130", .inForce, []⟩
noncomputable def «s551.140» : Sec := ⟨"/us/or/code/t551/s551.140", .inForce, []⟩
noncomputable def «s551.150» : Sec := ⟨"/us/or/code/t551/s551.150", .inForce, []⟩
noncomputable def «s551.160» : Sec := ⟨"/us/or/code/t551/s551.160", .inForce, []⟩
noncomputable def «s551.170» : Sec := ⟨"/us/or/code/t551/s551.170", .inForce, []⟩
noncomputable def «s551.180» : Sec := ⟨"/us/or/code/t551/s551.180", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("2", .inForce)]⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s551.010», «s551.020», «s551.030», «s551.040», «s551.050», «s551.060», «s551.070», «s551.080», «s551.090», «s551.100», «s551.110», «s551.120», «s551.130», «s551.140», «s551.150», «s551.160», «s551.170», «s551.180»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t551/s551.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩, ⟨"050", ["050"]⟩, ⟨"060", ["060"]⟩, ⟨"070", ["070"]⟩, ⟨"080", ["080"]⟩, ⟨"090", ["090"]⟩, ⟨"100", ["100"]⟩, ⟨"110", ["110"]⟩, ⟨"120", ["120"]⟩, ⟨"130", ["130"]⟩, ⟨"140", ["140"]⟩, ⟨"150", ["150"]⟩, ⟨"160", ["160"]⟩, ⟨"170", ["170"]⟩, ⟨"180", ["180"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T551
