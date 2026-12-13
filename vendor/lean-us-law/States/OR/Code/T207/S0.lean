import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T207
open UsLaw

noncomputable def «s207.010» : Sec := ⟨"/us/or/code/t207/s207.010", .inForce, []⟩
noncomputable def «s207.030» : Sec := ⟨"/us/or/code/t207/s207.030", .repealed, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s207.010», «s207.030»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t207/s207.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"030", ["030"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T207
