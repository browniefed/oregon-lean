import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T657
open UsLaw

noncomputable def «s657.990» : Sec := ⟨"/us/or/code/t657/s657.990", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩

namespace S1
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s657.990»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t657/s657.", "/us/or/code/t657/s657.925", "", secs,
  [⟨"990", ["990"]⟩], by decide +kernel⟩
end S1

end States.OR.Code.T657
