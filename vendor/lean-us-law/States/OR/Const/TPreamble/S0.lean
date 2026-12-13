import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Const.TPreamble
open UsLaw

noncomputable def «sPreamble» : Sec := ⟨"/us/or/const/tPreamble/sPreamble", .inForce, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«sPreamble»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/const/tPreamble/s", "", "", secs,
  [⟨"", ["Preamble"]⟩], by decide +kernel⟩
end S0

end States.OR.Const.TPreamble
