import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T99
open UsLaw

noncomputable def «s99.010» : Sec := ⟨"/us/or/code/t99/s99.010", .inForce, []⟩
noncomputable def «s99.020» : Sec := ⟨"/us/or/code/t99/s99.020", .inForce, []⟩
noncomputable def «s99.030» : Sec := ⟨"/us/or/code/t99/s99.030", .inForce, []⟩
noncomputable def «s99.040» : Sec := ⟨"/us/or/code/t99/s99.040", .inForce, []⟩
noncomputable def «s99.050» : Sec := ⟨"/us/or/code/t99/s99.050", .inForce, []⟩
noncomputable def «s99.060» : Sec := ⟨"/us/or/code/t99/s99.060", .inForce, []⟩
noncomputable def «s99.070» : Sec := ⟨"/us/or/code/t99/s99.070", .repealed, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s99.010», «s99.020», «s99.030», «s99.040», «s99.050», «s99.060», «s99.070»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t99/s99.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩, ⟨"050", ["050"]⟩, ⟨"060", ["060"]⟩, ⟨"070", ["070"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T99
