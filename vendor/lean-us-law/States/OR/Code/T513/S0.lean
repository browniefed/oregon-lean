import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T513
open UsLaw

noncomputable def «s513.010» : Sec := ⟨"/us/or/code/t513/s513.010", .inForce, []⟩
noncomputable def «s513.020» : Sec := ⟨"/us/or/code/t513/s513.020", .inForce, []⟩
noncomputable def «s513.030» : Sec := ⟨"/us/or/code/t513/s513.030", .inForce, []⟩
noncomputable def «s513.040» : Sec := ⟨"/us/or/code/t513/s513.040", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s513.050» : Sec := ⟨"/us/or/code/t513/s513.050", .repealed, []⟩
noncomputable def «s513.060» : Sec := ⟨"/us/or/code/t513/s513.060", .repealed, []⟩
noncomputable def «s513.070» : Sec := ⟨"/us/or/code/t513/s513.070", .repealed, []⟩
noncomputable def «s513.080» : Sec := ⟨"/us/or/code/t513/s513.080", .repealed, []⟩
noncomputable def «s513.090» : Sec := ⟨"/us/or/code/t513/s513.090", .repealed, []⟩
noncomputable def «s513.100» : Sec := ⟨"/us/or/code/t513/s513.100", .repealed, []⟩
noncomputable def «s513.990» : Sec := ⟨"/us/or/code/t513/s513.990", .repealed, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s513.010», «s513.020», «s513.030», «s513.040», «s513.050», «s513.060», «s513.070», «s513.080», «s513.090», «s513.100», «s513.990»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t513/s513.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩, ⟨"050", ["050"]⟩, ⟨"060", ["060"]⟩, ⟨"070", ["070"]⟩, ⟨"080", ["080"]⟩, ⟨"090", ["090"]⟩, ⟨"100", ["100"]⟩, ⟨"990", ["990"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T513
