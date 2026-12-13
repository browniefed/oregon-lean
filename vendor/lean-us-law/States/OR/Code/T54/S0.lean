import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T54
open UsLaw

noncomputable def «s54.010» : Sec := ⟨"/us/or/code/t54/s54.010", .inForce, []⟩
noncomputable def «s54.020» : Sec := ⟨"/us/or/code/t54/s54.020", .inForce, []⟩
noncomputable def «s54.030» : Sec := ⟨"/us/or/code/t54/s54.030", .inForce, []⟩
noncomputable def «s54.040» : Sec := ⟨"/us/or/code/t54/s54.040", .inForce, []⟩
noncomputable def «s54.050» : Sec := ⟨"/us/or/code/t54/s54.050", .inForce, []⟩
noncomputable def «s54.060» : Sec := ⟨"/us/or/code/t54/s54.060", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
noncomputable def «s54.070» : Sec := ⟨"/us/or/code/t54/s54.070", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s54.080» : Sec := ⟨"/us/or/code/t54/s54.080", .repealed, []⟩
noncomputable def «s54.090» : Sec := ⟨"/us/or/code/t54/s54.090", .inForce, []⟩
noncomputable def «s54.100» : Sec := ⟨"/us/or/code/t54/s54.100", .inForce, []⟩
noncomputable def «s54.110» : Sec := ⟨"/us/or/code/t54/s54.110", .inForce, []⟩
noncomputable def «s54.120» : Sec := ⟨"/us/or/code/t54/s54.120", .inForce, []⟩
noncomputable def «s54.130» : Sec := ⟨"/us/or/code/t54/s54.130", .inForce, []⟩
noncomputable def «s54.140» : Sec := ⟨"/us/or/code/t54/s54.140", .inForce, []⟩
noncomputable def «s54.150» : Sec := ⟨"/us/or/code/t54/s54.150", .inForce, []⟩
noncomputable def «s54.160» : Sec := ⟨"/us/or/code/t54/s54.160", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s54.010», «s54.020», «s54.030», «s54.040», «s54.050», «s54.060», «s54.070», «s54.080», «s54.090», «s54.100», «s54.110», «s54.120», «s54.130», «s54.140», «s54.150», «s54.160»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t54/s54.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩, ⟨"050", ["050"]⟩, ⟨"060", ["060"]⟩, ⟨"070", ["070"]⟩, ⟨"080", ["080"]⟩, ⟨"090", ["090"]⟩, ⟨"100", ["100"]⟩, ⟨"110", ["110"]⟩, ⟨"120", ["120"]⟩, ⟨"130", ["130"]⟩, ⟨"140", ["140"]⟩, ⟨"150", ["150"]⟩, ⟨"160", ["160"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T54
