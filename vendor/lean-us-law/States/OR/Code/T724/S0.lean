import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T724
open UsLaw

noncomputable def «s724.320» : Sec := ⟨"/us/or/code/t724/s724.320", .repealed, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s724.320»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t724/s724.", "", "", secs,
  [⟨"320", ["320"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T724
