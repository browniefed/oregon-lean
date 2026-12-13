import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T96
open UsLaw

noncomputable def «s96.010» : Sec := ⟨"/us/or/code/t96/s96.010", .inForce, []⟩
noncomputable def «s96.020» : Sec := ⟨"/us/or/code/t96/s96.020", .inForce, []⟩
noncomputable def «s96.030» : Sec := ⟨"/us/or/code/t96/s96.030", .inForce, []⟩
noncomputable def «s96.040» : Sec := ⟨"/us/or/code/t96/s96.040", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s96.050» : Sec := ⟨"/us/or/code/t96/s96.050", .inForce, []⟩
noncomputable def «s96.060» : Sec := ⟨"/us/or/code/t96/s96.060", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s96.070» : Sec := ⟨"/us/or/code/t96/s96.070", .repealed, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s96.010», «s96.020», «s96.030», «s96.040», «s96.050», «s96.060», «s96.070»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t96/s96.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩, ⟨"050", ["050"]⟩, ⟨"060", ["060"]⟩, ⟨"070", ["070"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T96
