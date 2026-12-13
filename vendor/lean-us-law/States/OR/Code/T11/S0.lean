import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T11
open UsLaw

noncomputable def «s11.010» : Sec := ⟨"/us/or/code/t11/s11.010", .repealed, []⟩
noncomputable def «s11.020» : Sec := ⟨"/us/or/code/t11/s11.020", .repealed, []⟩
noncomputable def «s11.030» : Sec := ⟨"/us/or/code/t11/s11.030", .renumbered, []⟩
noncomputable def «s11.040» : Sec := ⟨"/us/or/code/t11/s11.040", .repealed, []⟩
noncomputable def «s11.050» : Sec := ⟨"/us/or/code/t11/s11.050", .repealed, []⟩
noncomputable def «s11.060» : Sec := ⟨"/us/or/code/t11/s11.060", .repealed, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s11.010», «s11.020», «s11.030», «s11.040», «s11.050», «s11.060»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t11/s11.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩, ⟨"050", ["050"]⟩, ⟨"060", ["060"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T11
