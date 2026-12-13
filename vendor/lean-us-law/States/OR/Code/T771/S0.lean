import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T771
open UsLaw

noncomputable def «s771.010» : Sec := ⟨"/us/or/code/t771/s771.010", .renumbered, []⟩
noncomputable def «s771.020» : Sec := ⟨"/us/or/code/t771/s771.020", .renumbered, []⟩
noncomputable def «s771.030» : Sec := ⟨"/us/or/code/t771/s771.030", .repealed, []⟩
noncomputable def «s771.040» : Sec := ⟨"/us/or/code/t771/s771.040", .renumbered, []⟩
noncomputable def «s771.050» : Sec := ⟨"/us/or/code/t771/s771.050", .renumbered, []⟩
noncomputable def «s771.990» : Sec := ⟨"/us/or/code/t771/s771.990", .renumbered, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s771.010», «s771.020», «s771.030», «s771.040», «s771.050», «s771.990»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t771/s771.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩, ⟨"050", ["050"]⟩, ⟨"990", ["990"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T771
