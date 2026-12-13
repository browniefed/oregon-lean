import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Const.TXI_E
open UsLaw

noncomputable def «s1» : Sec := ⟨"/us/or/const/tXI-E/s1", .inForce, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s1»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/const/tXI-E/s", "", "", secs,
  [⟨"1", ["1"]⟩], by decide +kernel⟩
end S0

end States.OR.Const.TXI_E
