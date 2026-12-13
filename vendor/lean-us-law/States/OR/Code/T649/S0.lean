import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T649
open UsLaw

noncomputable def «s649.010» : Sec := ⟨"/us/or/code/t649/s649.010", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s649.020» : Sec := ⟨"/us/or/code/t649/s649.020", .inForce, [("1", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("2/c", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩
noncomputable def «s649.030» : Sec := ⟨"/us/or/code/t649/s649.030", .inForce, []⟩
noncomputable def «s649.040» : Sec := ⟨"/us/or/code/t649/s649.040", .repealed, []⟩
noncomputable def «s649.050» : Sec := ⟨"/us/or/code/t649/s649.050", .inForce, []⟩
noncomputable def «s649.060» : Sec := ⟨"/us/or/code/t649/s649.060", .inForce, []⟩
noncomputable def «s649.070» : Sec := ⟨"/us/or/code/t649/s649.070", .repealed, []⟩
noncomputable def «s649.080» : Sec := ⟨"/us/or/code/t649/s649.080", .inForce, []⟩
noncomputable def «s649.090» : Sec := ⟨"/us/or/code/t649/s649.090", .repealed, []⟩
noncomputable def «s649.990» : Sec := ⟨"/us/or/code/t649/s649.990", .inForce, [("1", .inForce), ("2", .inForce)]⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s649.010», «s649.020», «s649.030», «s649.040», «s649.050», «s649.060», «s649.070», «s649.080», «s649.090», «s649.990»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t649/s649.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩, ⟨"050", ["050"]⟩, ⟨"060", ["060"]⟩, ⟨"070", ["070"]⟩, ⟨"080", ["080"]⟩, ⟨"090", ["090"]⟩, ⟨"990", ["990"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T649
