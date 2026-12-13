import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T605
open UsLaw

noncomputable def «s605.010» : Sec := ⟨"/us/or/code/t605/s605.010", .repealed, []⟩
noncomputable def «s605.020» : Sec := ⟨"/us/or/code/t605/s605.020", .repealed, []⟩
noncomputable def «s605.030» : Sec := ⟨"/us/or/code/t605/s605.030", .repealed, []⟩
noncomputable def «s605.040» : Sec := ⟨"/us/or/code/t605/s605.040", .renumbered, []⟩
noncomputable def «s605.990» : Sec := ⟨"/us/or/code/t605/s605.990", .repealed, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s605.010», «s605.020», «s605.030», «s605.040», «s605.990»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t605/s605.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩, ⟨"990", ["990"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T605
