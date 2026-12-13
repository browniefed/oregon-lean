import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T544
open UsLaw

noncomputable def «s544.010» : Sec := ⟨"/us/or/code/t544/s544.010", .repealed, []⟩
noncomputable def «s544.020» : Sec := ⟨"/us/or/code/t544/s544.020", .repealed, []⟩
noncomputable def «s544.030» : Sec := ⟨"/us/or/code/t544/s544.030", .renumbered, []⟩
noncomputable def «s544.040» : Sec := ⟨"/us/or/code/t544/s544.040", .renumbered, []⟩
noncomputable def «s544.050» : Sec := ⟨"/us/or/code/t544/s544.050", .renumbered, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s544.010», «s544.020», «s544.030», «s544.040», «s544.050»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t544/s544.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩, ⟨"050", ["050"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T544
