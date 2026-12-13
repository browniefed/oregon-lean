import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T606
open UsLaw

noncomputable def «s606.210» : Sec := ⟨"/us/or/code/t606/s606.210", .renumbered, []⟩
noncomputable def «s606.220» : Sec := ⟨"/us/or/code/t606/s606.220", .renumbered, []⟩
noncomputable def «s606.230» : Sec := ⟨"/us/or/code/t606/s606.230", .renumbered, []⟩
noncomputable def «s606.240» : Sec := ⟨"/us/or/code/t606/s606.240", .renumbered, []⟩
noncomputable def «s606.990» : Sec := ⟨"/us/or/code/t606/s606.990", .renumbered, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s606.210», «s606.220», «s606.230», «s606.240», «s606.990»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t606/s606.", "", "", secs,
  [⟨"210", ["210"]⟩, ⟨"220", ["220"]⟩, ⟨"230", ["230"]⟩, ⟨"240", ["240"]⟩, ⟨"990", ["990"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T606
