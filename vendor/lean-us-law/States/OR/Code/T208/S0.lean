import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T208
open UsLaw

noncomputable def «s208.010» : Sec := ⟨"/us/or/code/t208/s208.010", .inForce, []⟩
noncomputable def «s208.020» : Sec := ⟨"/us/or/code/t208/s208.020", .inForce, []⟩
noncomputable def «s208.030» : Sec := ⟨"/us/or/code/t208/s208.030", .inForce, []⟩
noncomputable def «s208.040» : Sec := ⟨"/us/or/code/t208/s208.040", .inForce, []⟩
noncomputable def «s208.050» : Sec := ⟨"/us/or/code/t208/s208.050", .repealed, []⟩
noncomputable def «s208.060» : Sec := ⟨"/us/or/code/t208/s208.060", .inForce, []⟩
noncomputable def «s208.070» : Sec := ⟨"/us/or/code/t208/s208.070", .inForce, []⟩
noncomputable def «s208.080» : Sec := ⟨"/us/or/code/t208/s208.080", .inForce, []⟩
noncomputable def «s208.090» : Sec := ⟨"/us/or/code/t208/s208.090", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
noncomputable def «s208.100» : Sec := ⟨"/us/or/code/t208/s208.100", .repealed, []⟩
noncomputable def «s208.110» : Sec := ⟨"/us/or/code/t208/s208.110", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩
noncomputable def «s208.120» : Sec := ⟨"/us/or/code/t208/s208.120", .repealed, []⟩
noncomputable def «s208.130» : Sec := ⟨"/us/or/code/t208/s208.130", .repealed, []⟩
noncomputable def «s208.140» : Sec := ⟨"/us/or/code/t208/s208.140", .inForce, []⟩
noncomputable def «s208.150» : Sec := ⟨"/us/or/code/t208/s208.150", .inForce, []⟩
noncomputable def «s208.160» : Sec := ⟨"/us/or/code/t208/s208.160", .repealed, []⟩
noncomputable def «s208.170» : Sec := ⟨"/us/or/code/t208/s208.170", .inForce, []⟩
noncomputable def «s208.180» : Sec := ⟨"/us/or/code/t208/s208.180", .repealed, []⟩
noncomputable def «s208.190» : Sec := ⟨"/us/or/code/t208/s208.190", .repealed, []⟩
noncomputable def «s208.200» : Sec := ⟨"/us/or/code/t208/s208.200", .repealed, []⟩
noncomputable def «s208.205» : Sec := ⟨"/us/or/code/t208/s208.205", .repealed, []⟩
noncomputable def «s208.210» : Sec := ⟨"/us/or/code/t208/s208.210", .repealed, []⟩
noncomputable def «s208.220» : Sec := ⟨"/us/or/code/t208/s208.220", .repealed, []⟩
noncomputable def «s208.990» : Sec := ⟨"/us/or/code/t208/s208.990", .inForce, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s208.010», «s208.020», «s208.030», «s208.040», «s208.050», «s208.060», «s208.070», «s208.080», «s208.090», «s208.100», «s208.110», «s208.120», «s208.130», «s208.140», «s208.150», «s208.160», «s208.170», «s208.180», «s208.190», «s208.200», «s208.205», «s208.210», «s208.220», «s208.990»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t208/s208.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩, ⟨"050", ["050"]⟩, ⟨"060", ["060"]⟩, ⟨"070", ["070"]⟩, ⟨"080", ["080"]⟩, ⟨"090", ["090"]⟩, ⟨"100", ["100"]⟩, ⟨"110", ["110"]⟩, ⟨"120", ["120"]⟩, ⟨"130", ["130"]⟩, ⟨"140", ["140"]⟩, ⟨"150", ["150"]⟩, ⟨"160", ["160"]⟩, ⟨"170", ["170"]⟩, ⟨"180", ["180"]⟩, ⟨"190", ["190"]⟩, ⟨"200", ["200"]⟩, ⟨"205", ["205"]⟩, ⟨"210", ["210"]⟩, ⟨"220", ["220"]⟩, ⟨"990", ["990"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T208
