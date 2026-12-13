import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T120
open UsLaw

noncomputable def «s120.130» : Sec := ⟨"/us/or/code/t120/s120.130", .renumbered, []⟩
noncomputable def «s120.140» : Sec := ⟨"/us/or/code/t120/s120.140", .repealed, []⟩
noncomputable def «s120.150» : Sec := ⟨"/us/or/code/t120/s120.150", .repealed, []⟩
noncomputable def «s120.210» : Sec := ⟨"/us/or/code/t120/s120.210", .renumbered, []⟩
noncomputable def «s120.220» : Sec := ⟨"/us/or/code/t120/s120.220", .renumbered, []⟩
noncomputable def «s120.230» : Sec := ⟨"/us/or/code/t120/s120.230", .renumbered, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s120.130», «s120.140», «s120.150», «s120.210», «s120.220», «s120.230»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t120/s120.", "", "", secs,
  [⟨"130", ["130"]⟩, ⟨"140", ["140"]⟩, ⟨"150", ["150"]⟩, ⟨"210", ["210"]⟩, ⟨"220", ["220"]⟩, ⟨"230", ["230"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T120
