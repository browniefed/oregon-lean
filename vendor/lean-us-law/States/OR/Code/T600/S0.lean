import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T600
open UsLaw

noncomputable def «s600.010» : Sec := ⟨"/us/or/code/t600/s600.010", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s600.020» : Sec := ⟨"/us/or/code/t600/s600.020", .repealed, []⟩
noncomputable def «s600.030» : Sec := ⟨"/us/or/code/t600/s600.030", .repealed, []⟩
noncomputable def «s600.040» : Sec := ⟨"/us/or/code/t600/s600.040", .repealed, []⟩
noncomputable def «s600.050» : Sec := ⟨"/us/or/code/t600/s600.050", .repealed, []⟩
noncomputable def «s600.060» : Sec := ⟨"/us/or/code/t600/s600.060", .repealed, []⟩
noncomputable def «s600.070» : Sec := ⟨"/us/or/code/t600/s600.070", .repealed, []⟩
noncomputable def «s600.080» : Sec := ⟨"/us/or/code/t600/s600.080", .repealed, []⟩
noncomputable def «s600.090» : Sec := ⟨"/us/or/code/t600/s600.090", .repealed, []⟩
noncomputable def «s600.095» : Sec := ⟨"/us/or/code/t600/s600.095", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
noncomputable def «s600.100» : Sec := ⟨"/us/or/code/t600/s600.100", .repealed, []⟩
noncomputable def «s600.105» : Sec := ⟨"/us/or/code/t600/s600.105", .inForce, []⟩
noncomputable def «s600.110» : Sec := ⟨"/us/or/code/t600/s600.110", .repealed, []⟩
noncomputable def «s600.120» : Sec := ⟨"/us/or/code/t600/s600.120", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s600.125» : Sec := ⟨"/us/or/code/t600/s600.125", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)]⟩
noncomputable def «s600.150» : Sec := ⟨"/us/or/code/t600/s600.150", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("3", .inForce), ("3/a", .inForce), ("3/b", .inForce), ("3/c", .inForce), ("3/d", .inForce), ("3/e", .inForce), ("3/f", .inForce), ("4", .inForce)]⟩
noncomputable def «s600.990» : Sec := ⟨"/us/or/code/t600/s600.990", .inForce, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s600.010», «s600.020», «s600.030», «s600.040», «s600.050», «s600.060», «s600.070», «s600.080», «s600.090», «s600.095», «s600.100», «s600.105», «s600.110», «s600.120», «s600.125», «s600.150», «s600.990»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t600/s600.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩, ⟨"050", ["050"]⟩, ⟨"060", ["060"]⟩, ⟨"070", ["070"]⟩, ⟨"080", ["080"]⟩, ⟨"090", ["090"]⟩, ⟨"095", ["095"]⟩, ⟨"100", ["100"]⟩, ⟨"105", ["105"]⟩, ⟨"110", ["110"]⟩, ⟨"120", ["120"]⟩, ⟨"125", ["125"]⟩, ⟨"150", ["150"]⟩, ⟨"990", ["990"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T600
