import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T562
open UsLaw

noncomputable def «s562.910» : Sec := ⟨"/us/or/code/t562/s562.910", .repealed, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s562.910»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t562/s562.", "", "", secs,
  [⟨"910", ["910"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T562
