import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T149
open UsLaw

noncomputable def «s149.010» : Sec := ⟨"/us/or/code/t149/s149.010", .renumbered, []⟩
noncomputable def «s149.020» : Sec := ⟨"/us/or/code/t149/s149.020", .renumbered, []⟩
noncomputable def «s149.030» : Sec := ⟨"/us/or/code/t149/s149.030", .renumbered, []⟩
noncomputable def «s149.040» : Sec := ⟨"/us/or/code/t149/s149.040", .repealed, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s149.010», «s149.020», «s149.030», «s149.040»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t149/s149.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T149
