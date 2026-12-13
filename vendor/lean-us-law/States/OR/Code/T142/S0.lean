import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T142
open UsLaw

noncomputable def «s142.010» : Sec := ⟨"/us/or/code/t142/s142.010", .inForce, []⟩
noncomputable def «s142.020» : Sec := ⟨"/us/or/code/t142/s142.020", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s142.030» : Sec := ⟨"/us/or/code/t142/s142.030", .inForce, []⟩
noncomputable def «s142.040» : Sec := ⟨"/us/or/code/t142/s142.040", .inForce, []⟩
noncomputable def «s142.050» : Sec := ⟨"/us/or/code/t142/s142.050", .inForce, []⟩
noncomputable def «s142.060» : Sec := ⟨"/us/or/code/t142/s142.060", .inForce, []⟩
noncomputable def «s142.070» : Sec := ⟨"/us/or/code/t142/s142.070", .inForce, []⟩
noncomputable def «s142.080» : Sec := ⟨"/us/or/code/t142/s142.080", .renumbered, []⟩
noncomputable def «s142.090» : Sec := ⟨"/us/or/code/t142/s142.090", .renumbered, []⟩
noncomputable def «s142.100» : Sec := ⟨"/us/or/code/t142/s142.100", .renumbered, []⟩
noncomputable def «s142.110» : Sec := ⟨"/us/or/code/t142/s142.110", .renumbered, []⟩
noncomputable def «s142.120» : Sec := ⟨"/us/or/code/t142/s142.120", .renumbered, []⟩
noncomputable def «s142.130» : Sec := ⟨"/us/or/code/t142/s142.130", .renumbered, []⟩
noncomputable def «s142.210» : Sec := ⟨"/us/or/code/t142/s142.210", .renumbered, []⟩
noncomputable def «s142.990» : Sec := ⟨"/us/or/code/t142/s142.990", .repealed, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s142.010», «s142.020», «s142.030», «s142.040», «s142.050», «s142.060», «s142.070», «s142.080», «s142.090», «s142.100», «s142.110», «s142.120», «s142.130», «s142.210», «s142.990»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t142/s142.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩, ⟨"050", ["050"]⟩, ⟨"060", ["060"]⟩, ⟨"070", ["070"]⟩, ⟨"080", ["080"]⟩, ⟨"090", ["090"]⟩, ⟨"100", ["100"]⟩, ⟨"110", ["110"]⟩, ⟨"120", ["120"]⟩, ⟨"130", ["130"]⟩, ⟨"210", ["210"]⟩, ⟨"990", ["990"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T142
