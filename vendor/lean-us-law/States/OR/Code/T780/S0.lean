import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T780
open UsLaw

noncomputable def «s780.010» : Sec := ⟨"/us/or/code/t780/s780.010", .inForce, []⟩
noncomputable def «s780.020» : Sec := ⟨"/us/or/code/t780/s780.020", .inForce, []⟩
noncomputable def «s780.030» : Sec := ⟨"/us/or/code/t780/s780.030", .inForce, []⟩
noncomputable def «s780.040» : Sec := ⟨"/us/or/code/t780/s780.040", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s780.050» : Sec := ⟨"/us/or/code/t780/s780.050", .inForce, []⟩
noncomputable def «s780.060» : Sec := ⟨"/us/or/code/t780/s780.060", .inForce, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s780.010», «s780.020», «s780.030», «s780.040», «s780.050», «s780.060»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t780/s780.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩, ⟨"050", ["050"]⟩, ⟨"060", ["060"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T780
