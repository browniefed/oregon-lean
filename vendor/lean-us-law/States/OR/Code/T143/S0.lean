import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T143
open UsLaw

noncomputable def «s143.010» : Sec := ⟨"/us/or/code/t143/s143.010", .renumbered, []⟩
noncomputable def «s143.020» : Sec := ⟨"/us/or/code/t143/s143.020", .repealed, []⟩
noncomputable def «s143.030» : Sec := ⟨"/us/or/code/t143/s143.030", .repealed, []⟩
noncomputable def «s143.040» : Sec := ⟨"/us/or/code/t143/s143.040", .renumbered, []⟩
noncomputable def «s143.050» : Sec := ⟨"/us/or/code/t143/s143.050", .renumbered, []⟩
noncomputable def «s143.060» : Sec := ⟨"/us/or/code/t143/s143.060", .renumbered, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s143.010», «s143.020», «s143.030», «s143.040», «s143.050», «s143.060»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t143/s143.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩, ⟨"050", ["050"]⟩, ⟨"060", ["060"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T143
