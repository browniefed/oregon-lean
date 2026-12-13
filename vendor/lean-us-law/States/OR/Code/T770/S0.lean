import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T770
open UsLaw

noncomputable def «s770.210» : Sec := ⟨"/us/or/code/t770/s770.210", .renumbered, []⟩
noncomputable def «s770.230» : Sec := ⟨"/us/or/code/t770/s770.230", .renumbered, []⟩
noncomputable def «s770.240» : Sec := ⟨"/us/or/code/t770/s770.240", .renumbered, []⟩
noncomputable def «s770.260» : Sec := ⟨"/us/or/code/t770/s770.260", .renumbered, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s770.210», «s770.230», «s770.240», «s770.260»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t770/s770.", "", "", secs,
  [⟨"210", ["210"]⟩, ⟨"230", ["230"]⟩, ⟨"240", ["240"]⟩, ⟨"260", ["260"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T770
