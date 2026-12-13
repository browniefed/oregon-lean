import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T587
open UsLaw

noncomputable def «s587.010» : Sec := ⟨"/us/or/code/t587/s587.010", .inForce, []⟩
noncomputable def «s587.020» : Sec := ⟨"/us/or/code/t587/s587.020", .inForce, []⟩
noncomputable def «s587.030» : Sec := ⟨"/us/or/code/t587/s587.030", .inForce, []⟩
noncomputable def «s587.040» : Sec := ⟨"/us/or/code/t587/s587.040", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
noncomputable def «s587.050» : Sec := ⟨"/us/or/code/t587/s587.050", .inForce, []⟩
noncomputable def «s587.060» : Sec := ⟨"/us/or/code/t587/s587.060", .repealed, []⟩
noncomputable def «s587.070» : Sec := ⟨"/us/or/code/t587/s587.070", .repealed, []⟩
noncomputable def «s587.080» : Sec := ⟨"/us/or/code/t587/s587.080", .repealed, []⟩
noncomputable def «s587.090» : Sec := ⟨"/us/or/code/t587/s587.090", .inForce, []⟩
noncomputable def «s587.100» : Sec := ⟨"/us/or/code/t587/s587.100", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("1/d", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s587.110» : Sec := ⟨"/us/or/code/t587/s587.110", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce)]⟩
noncomputable def «s587.120» : Sec := ⟨"/us/or/code/t587/s587.120", .inForce, []⟩
noncomputable def «s587.130» : Sec := ⟨"/us/or/code/t587/s587.130", .inForce, []⟩
noncomputable def «s587.140» : Sec := ⟨"/us/or/code/t587/s587.140", .inForce, []⟩
noncomputable def «s587.150» : Sec := ⟨"/us/or/code/t587/s587.150", .inForce, []⟩
noncomputable def «s587.160» : Sec := ⟨"/us/or/code/t587/s587.160", .inForce, []⟩
noncomputable def «s587.170» : Sec := ⟨"/us/or/code/t587/s587.170", .repealed, []⟩
noncomputable def «s587.180» : Sec := ⟨"/us/or/code/t587/s587.180", .repealed, []⟩
noncomputable def «s587.190» : Sec := ⟨"/us/or/code/t587/s587.190", .inForce, []⟩
noncomputable def «s587.990» : Sec := ⟨"/us/or/code/t587/s587.990", .inForce, [("1", .inForce), ("2", .inForce)]⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s587.010», «s587.020», «s587.030», «s587.040», «s587.050», «s587.060», «s587.070», «s587.080», «s587.090», «s587.100», «s587.110», «s587.120», «s587.130», «s587.140», «s587.150», «s587.160», «s587.170», «s587.180», «s587.190», «s587.990»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t587/s587.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩, ⟨"050", ["050"]⟩, ⟨"060", ["060"]⟩, ⟨"070", ["070"]⟩, ⟨"080", ["080"]⟩, ⟨"090", ["090"]⟩, ⟨"100", ["100"]⟩, ⟨"110", ["110"]⟩, ⟨"120", ["120"]⟩, ⟨"130", ["130"]⟩, ⟨"140", ["140"]⟩, ⟨"150", ["150"]⟩, ⟨"160", ["160"]⟩, ⟨"170", ["170"]⟩, ⟨"180", ["180"]⟩, ⟨"190", ["190"]⟩, ⟨"990", ["990"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T587
