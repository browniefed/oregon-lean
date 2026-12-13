import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T22
open UsLaw

noncomputable def «s22.010» : Sec := ⟨"/us/or/code/t22/s22.010", .inForce, []⟩
noncomputable def «s22.020» : Sec := ⟨"/us/or/code/t22/s22.020", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s22.030» : Sec := ⟨"/us/or/code/t22/s22.030", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s22.040» : Sec := ⟨"/us/or/code/t22/s22.040", .inForce, []⟩
noncomputable def «s22.050» : Sec := ⟨"/us/or/code/t22/s22.050", .inForce, []⟩
noncomputable def «s22.060» : Sec := ⟨"/us/or/code/t22/s22.060", .inForce, []⟩
noncomputable def «s22.070» : Sec := ⟨"/us/or/code/t22/s22.070", .inForce, []⟩
noncomputable def «s22.090» : Sec := ⟨"/us/or/code/t22/s22.090", .inForce, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s22.010», «s22.020», «s22.030», «s22.040», «s22.050», «s22.060», «s22.070», «s22.090»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t22/s22.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩, ⟨"050", ["050"]⟩, ⟨"060", ["060"]⟩, ⟨"070", ["070"]⟩, ⟨"090", ["090"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T22
