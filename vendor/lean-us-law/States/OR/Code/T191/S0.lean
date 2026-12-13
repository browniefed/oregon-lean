import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T191
open UsLaw

noncomputable def «s191.010» : Sec := ⟨"/us/or/code/t191/s191.010", .inForce, []⟩
noncomputable def «s191.020» : Sec := ⟨"/us/or/code/t191/s191.020", .inForce, []⟩
noncomputable def «s191.030» : Sec := ⟨"/us/or/code/t191/s191.030", .inForce, []⟩
noncomputable def «s191.040» : Sec := ⟨"/us/or/code/t191/s191.040", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s191.050» : Sec := ⟨"/us/or/code/t191/s191.050", .repealed, []⟩
noncomputable def «s191.110» : Sec := ⟨"/us/or/code/t191/s191.110", .repealed, []⟩
noncomputable def «s191.120» : Sec := ⟨"/us/or/code/t191/s191.120", .repealed, []⟩
noncomputable def «s191.130» : Sec := ⟨"/us/or/code/t191/s191.130", .repealed, []⟩
noncomputable def «s191.140» : Sec := ⟨"/us/or/code/t191/s191.140", .repealed, []⟩
noncomputable def «s191.150» : Sec := ⟨"/us/or/code/t191/s191.150", .repealed, []⟩
noncomputable def «s191.160» : Sec := ⟨"/us/or/code/t191/s191.160", .repealed, []⟩
noncomputable def «s191.170» : Sec := ⟨"/us/or/code/t191/s191.170", .repealed, []⟩
noncomputable def «s191.180» : Sec := ⟨"/us/or/code/t191/s191.180", .repealed, []⟩
noncomputable def «s191.990» : Sec := ⟨"/us/or/code/t191/s191.990", .repealed, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s191.010», «s191.020», «s191.030», «s191.040», «s191.050», «s191.110», «s191.120», «s191.130», «s191.140», «s191.150», «s191.160», «s191.170», «s191.180», «s191.990»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t191/s191.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩, ⟨"050", ["050"]⟩, ⟨"110", ["110"]⟩, ⟨"120", ["120"]⟩, ⟨"130", ["130"]⟩, ⟨"140", ["140"]⟩, ⟨"150", ["150"]⟩, ⟨"160", ["160"]⟩, ⟨"170", ["170"]⟩, ⟨"180", ["180"]⟩, ⟨"990", ["990"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T191
