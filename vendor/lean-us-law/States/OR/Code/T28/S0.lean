import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T28
open UsLaw

noncomputable def «s28.010» : Sec := ⟨"/us/or/code/t28/s28.010", .inForce, []⟩
noncomputable def «s28.020» : Sec := ⟨"/us/or/code/t28/s28.020", .inForce, []⟩
noncomputable def «s28.030» : Sec := ⟨"/us/or/code/t28/s28.030", .inForce, []⟩
noncomputable def «s28.040» : Sec := ⟨"/us/or/code/t28/s28.040", .repealed, []⟩
noncomputable def «s28.050» : Sec := ⟨"/us/or/code/t28/s28.050", .inForce, []⟩
noncomputable def «s28.060» : Sec := ⟨"/us/or/code/t28/s28.060", .inForce, []⟩
noncomputable def «s28.070» : Sec := ⟨"/us/or/code/t28/s28.070", .inForce, []⟩
noncomputable def «s28.080» : Sec := ⟨"/us/or/code/t28/s28.080", .inForce, []⟩
noncomputable def «s28.090» : Sec := ⟨"/us/or/code/t28/s28.090", .inForce, []⟩
noncomputable def «s28.100» : Sec := ⟨"/us/or/code/t28/s28.100", .inForce, []⟩
noncomputable def «s28.110» : Sec := ⟨"/us/or/code/t28/s28.110", .inForce, []⟩
noncomputable def «s28.120» : Sec := ⟨"/us/or/code/t28/s28.120", .inForce, []⟩
noncomputable def «s28.130» : Sec := ⟨"/us/or/code/t28/s28.130", .inForce, []⟩
noncomputable def «s28.140» : Sec := ⟨"/us/or/code/t28/s28.140", .inForce, []⟩
noncomputable def «s28.150» : Sec := ⟨"/us/or/code/t28/s28.150", .inForce, []⟩
noncomputable def «s28.160» : Sec := ⟨"/us/or/code/t28/s28.160", .inForce, []⟩
noncomputable def «s28.200» : Sec := ⟨"/us/or/code/t28/s28.200", .inForce, []⟩
noncomputable def «s28.205» : Sec := ⟨"/us/or/code/t28/s28.205", .inForce, []⟩
noncomputable def «s28.210» : Sec := ⟨"/us/or/code/t28/s28.210", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s28.215» : Sec := ⟨"/us/or/code/t28/s28.215", .inForce, []⟩
noncomputable def «s28.220» : Sec := ⟨"/us/or/code/t28/s28.220", .inForce, []⟩
noncomputable def «s28.225» : Sec := ⟨"/us/or/code/t28/s28.225", .inForce, []⟩
noncomputable def «s28.230» : Sec := ⟨"/us/or/code/t28/s28.230", .inForce, []⟩
noncomputable def «s28.235» : Sec := ⟨"/us/or/code/t28/s28.235", .inForce, []⟩
noncomputable def «s28.240» : Sec := ⟨"/us/or/code/t28/s28.240", .inForce, []⟩
noncomputable def «s28.245» : Sec := ⟨"/us/or/code/t28/s28.245", .inForce, []⟩
noncomputable def «s28.250» : Sec := ⟨"/us/or/code/t28/s28.250", .inForce, []⟩
noncomputable def «s28.255» : Sec := ⟨"/us/or/code/t28/s28.255", .inForce, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s28.010», «s28.020», «s28.030», «s28.040», «s28.050», «s28.060», «s28.070», «s28.080», «s28.090», «s28.100», «s28.110», «s28.120», «s28.130», «s28.140», «s28.150», «s28.160», «s28.200», «s28.205», «s28.210», «s28.215», «s28.220», «s28.225», «s28.230», «s28.235», «s28.240», «s28.245», «s28.250», «s28.255»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t28/s28.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩, ⟨"050", ["050"]⟩, ⟨"060", ["060"]⟩, ⟨"070", ["070"]⟩, ⟨"080", ["080"]⟩, ⟨"090", ["090"]⟩, ⟨"100", ["100"]⟩, ⟨"110", ["110"]⟩, ⟨"120", ["120"]⟩, ⟨"130", ["130"]⟩, ⟨"140", ["140"]⟩, ⟨"150", ["150"]⟩, ⟨"160", ["160"]⟩, ⟨"200", ["200"]⟩, ⟨"205", ["205"]⟩, ⟨"210", ["210"]⟩, ⟨"215", ["215"]⟩, ⟨"220", ["220"]⟩, ⟨"225", ["225"]⟩, ⟨"230", ["230"]⟩, ⟨"235", ["235"]⟩, ⟨"240", ["240"]⟩, ⟨"245", ["245"]⟩, ⟨"250", ["250"]⟩, ⟨"255", ["255"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T28
