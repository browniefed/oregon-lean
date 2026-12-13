import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T148
open UsLaw

noncomputable def «s148.010» : Sec := ⟨"/us/or/code/t148/s148.010", .renumbered, []⟩
noncomputable def «s148.110» : Sec := ⟨"/us/or/code/t148/s148.110", .renumbered, []⟩
noncomputable def «s148.120» : Sec := ⟨"/us/or/code/t148/s148.120", .renumbered, []⟩
noncomputable def «s148.130» : Sec := ⟨"/us/or/code/t148/s148.130", .renumbered, []⟩
noncomputable def «s148.140» : Sec := ⟨"/us/or/code/t148/s148.140", .renumbered, []⟩
noncomputable def «s148.150» : Sec := ⟨"/us/or/code/t148/s148.150", .renumbered, []⟩
noncomputable def «s148.160» : Sec := ⟨"/us/or/code/t148/s148.160", .renumbered, []⟩
noncomputable def «s148.170» : Sec := ⟨"/us/or/code/t148/s148.170", .renumbered, []⟩
noncomputable def «s148.180» : Sec := ⟨"/us/or/code/t148/s148.180", .renumbered, []⟩
noncomputable def «s148.210» : Sec := ⟨"/us/or/code/t148/s148.210", .repealed, []⟩
noncomputable def «s148.220» : Sec := ⟨"/us/or/code/t148/s148.220", .repealed, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s148.010», «s148.110», «s148.120», «s148.130», «s148.140», «s148.150», «s148.160», «s148.170», «s148.180», «s148.210», «s148.220»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t148/s148.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"110", ["110"]⟩, ⟨"120", ["120"]⟩, ⟨"130", ["130"]⟩, ⟨"140", ["140"]⟩, ⟨"150", ["150"]⟩, ⟨"160", ["160"]⟩, ⟨"170", ["170"]⟩, ⟨"180", ["180"]⟩, ⟨"210", ["210"]⟩, ⟨"220", ["220"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T148
