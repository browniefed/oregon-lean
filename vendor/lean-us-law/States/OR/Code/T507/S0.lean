import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T507
open UsLaw

noncomputable def «s507.010» : Sec := ⟨"/us/or/code/t507/s507.010", .inForce, []⟩
noncomputable def «s507.020» : Sec := ⟨"/us/or/code/t507/s507.020", .inForce, []⟩
noncomputable def «s507.030» : Sec := ⟨"/us/or/code/t507/s507.030", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s507.040» : Sec := ⟨"/us/or/code/t507/s507.040", .inForce, []⟩
noncomputable def «s507.050» : Sec := ⟨"/us/or/code/t507/s507.050", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s507.010», «s507.020», «s507.030», «s507.040», «s507.050»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t507/s507.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩, ⟨"050", ["050"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T507
