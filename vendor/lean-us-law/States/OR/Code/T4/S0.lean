import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T4
open UsLaw

noncomputable def «s4.010» : Sec := ⟨"/us/or/code/t4/s4.010", .renumbered, []⟩
noncomputable def «s4.105» : Sec := ⟨"/us/or/code/t4/s4.105", .renumbered, []⟩
noncomputable def «s4.110» : Sec := ⟨"/us/or/code/t4/s4.110", .repealed, []⟩
noncomputable def «s4.120» : Sec := ⟨"/us/or/code/t4/s4.120", .renumbered, []⟩
noncomputable def «s4.130» : Sec := ⟨"/us/or/code/t4/s4.130", .repealed, []⟩
noncomputable def «s4.140» : Sec := ⟨"/us/or/code/t4/s4.140", .repealed, []⟩
noncomputable def «s4.150» : Sec := ⟨"/us/or/code/t4/s4.150", .repealed, []⟩
noncomputable def «s4.160» : Sec := ⟨"/us/or/code/t4/s4.160", .repealed, []⟩
noncomputable def «s4.170» : Sec := ⟨"/us/or/code/t4/s4.170", .repealed, []⟩
noncomputable def «s4.180» : Sec := ⟨"/us/or/code/t4/s4.180", .repealed, []⟩
noncomputable def «s4.190» : Sec := ⟨"/us/or/code/t4/s4.190", .repealed, []⟩
noncomputable def «s4.200» : Sec := ⟨"/us/or/code/t4/s4.200", .repealed, []⟩
noncomputable def «s4.210» : Sec := ⟨"/us/or/code/t4/s4.210", .repealed, []⟩
noncomputable def «s4.220» : Sec := ⟨"/us/or/code/t4/s4.220", .repealed, []⟩
noncomputable def «s4.230» : Sec := ⟨"/us/or/code/t4/s4.230", .repealed, []⟩
noncomputable def «s4.240» : Sec := ⟨"/us/or/code/t4/s4.240", .repealed, []⟩
noncomputable def «s4.242» : Sec := ⟨"/us/or/code/t4/s4.242", .repealed, []⟩
noncomputable def «s4.244» : Sec := ⟨"/us/or/code/t4/s4.244", .repealed, []⟩
noncomputable def «s4.248» : Sec := ⟨"/us/or/code/t4/s4.248", .repealed, []⟩
noncomputable def «s4.250» : Sec := ⟨"/us/or/code/t4/s4.250", .repealed, []⟩
noncomputable def «s4.260» : Sec := ⟨"/us/or/code/t4/s4.260", .repealed, []⟩
noncomputable def «s4.265» : Sec := ⟨"/us/or/code/t4/s4.265", .repealed, []⟩
noncomputable def «s4.270» : Sec := ⟨"/us/or/code/t4/s4.270", .repealed, []⟩
noncomputable def «s4.410» : Sec := ⟨"/us/or/code/t4/s4.410", .renumbered, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s4.010», «s4.105», «s4.110», «s4.120», «s4.130», «s4.140», «s4.150», «s4.160», «s4.170», «s4.180», «s4.190», «s4.200», «s4.210», «s4.220», «s4.230», «s4.240», «s4.242», «s4.244», «s4.248», «s4.250», «s4.260», «s4.265», «s4.270», «s4.410»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t4/s4.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"105", ["105"]⟩, ⟨"110", ["110"]⟩, ⟨"120", ["120"]⟩, ⟨"130", ["130"]⟩, ⟨"140", ["140"]⟩, ⟨"150", ["150"]⟩, ⟨"160", ["160"]⟩, ⟨"170", ["170"]⟩, ⟨"180", ["180"]⟩, ⟨"190", ["190"]⟩, ⟨"200", ["200"]⟩, ⟨"210", ["210"]⟩, ⟨"220", ["220"]⟩, ⟨"230", ["230"]⟩, ⟨"240", ["240"]⟩, ⟨"242", ["242"]⟩, ⟨"244", ["244"]⟩, ⟨"248", ["248"]⟩, ⟨"250", ["250"]⟩, ⟨"260", ["260"]⟩, ⟨"265", ["265"]⟩, ⟨"270", ["270"]⟩, ⟨"410", ["410"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T4
