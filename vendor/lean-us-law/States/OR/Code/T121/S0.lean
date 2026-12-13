import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T121
open UsLaw

noncomputable def «s121.010» : Sec := ⟨"/us/or/code/t121/s121.010", .repealed, []⟩
noncomputable def «s121.020» : Sec := ⟨"/us/or/code/t121/s121.020", .renumbered, []⟩
noncomputable def «s121.090» : Sec := ⟨"/us/or/code/t121/s121.090", .renumbered, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s121.010», «s121.020», «s121.090»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t121/s121.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"090", ["090"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T121
