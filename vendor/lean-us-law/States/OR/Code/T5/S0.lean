import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T5
open UsLaw

noncomputable def «s5.010» : Sec := ⟨"/us/or/code/t5/s5.010", .inForce, []⟩
noncomputable def «s5.020» : Sec := ⟨"/us/or/code/t5/s5.020", .inForce, []⟩
noncomputable def «s5.030» : Sec := ⟨"/us/or/code/t5/s5.030", .inForce, []⟩
noncomputable def «s5.040» : Sec := ⟨"/us/or/code/t5/s5.040", .repealed, []⟩
noncomputable def «s5.050» : Sec := ⟨"/us/or/code/t5/s5.050", .repealed, []⟩
noncomputable def «s5.060» : Sec := ⟨"/us/or/code/t5/s5.060", .inForce, []⟩
noncomputable def «s5.070» : Sec := ⟨"/us/or/code/t5/s5.070", .repealed, []⟩
noncomputable def «s5.080» : Sec := ⟨"/us/or/code/t5/s5.080", .inForce, []⟩
noncomputable def «s5.090» : Sec := ⟨"/us/or/code/t5/s5.090", .inForce, [("1", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce)]⟩
noncomputable def «s5.100» : Sec := ⟨"/us/or/code/t5/s5.100", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("2", .inForce)]⟩
noncomputable def «s5.105» : Sec := ⟨"/us/or/code/t5/s5.105", .inForce, []⟩
noncomputable def «s5.110» : Sec := ⟨"/us/or/code/t5/s5.110", .inForce, []⟩
noncomputable def «s5.120» : Sec := ⟨"/us/or/code/t5/s5.120", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s5.125» : Sec := ⟨"/us/or/code/t5/s5.125", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)]⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s5.010», «s5.020», «s5.030», «s5.040», «s5.050», «s5.060», «s5.070», «s5.080», «s5.090», «s5.100», «s5.105», «s5.110», «s5.120», «s5.125»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t5/s5.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩, ⟨"050", ["050"]⟩, ⟨"060", ["060"]⟩, ⟨"070", ["070"]⟩, ⟨"080", ["080"]⟩, ⟨"090", ["090"]⟩, ⟨"100", ["100"]⟩, ⟨"105", ["105"]⟩, ⟨"110", ["110"]⟩, ⟨"120", ["120"]⟩, ⟨"125", ["125"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T5
