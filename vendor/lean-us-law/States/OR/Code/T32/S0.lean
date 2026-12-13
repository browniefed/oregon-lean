import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T32
open UsLaw

noncomputable def «s32.010» : Sec := ⟨"/us/or/code/t32/s32.010", .repealed, []⟩
noncomputable def «s32.020» : Sec := ⟨"/us/or/code/t32/s32.020", .repealed, []⟩
noncomputable def «s32.030» : Sec := ⟨"/us/or/code/t32/s32.030", .repealed, []⟩
noncomputable def «s32.040» : Sec := ⟨"/us/or/code/t32/s32.040", .repealed, []⟩
noncomputable def «s32.050» : Sec := ⟨"/us/or/code/t32/s32.050", .repealed, []⟩
noncomputable def «s32.060» : Sec := ⟨"/us/or/code/t32/s32.060", .repealed, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s32.010», «s32.020», «s32.030», «s32.040», «s32.050», «s32.060»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t32/s32.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩, ⟨"050", ["050"]⟩, ⟨"060", ["060"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T32
