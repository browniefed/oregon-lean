import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T7
open UsLaw

noncomputable def «s7.010» : Sec := ⟨"/us/or/code/t7/s7.010", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
noncomputable def «s7.015» : Sec := ⟨"/us/or/code/t7/s7.015", .inForce, []⟩
noncomputable def «s7.020» : Sec := ⟨"/us/or/code/t7/s7.020", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s7.030» : Sec := ⟨"/us/or/code/t7/s7.030", .repealed, []⟩
noncomputable def «s7.040» : Sec := ⟨"/us/or/code/t7/s7.040", .repealed, []⟩
noncomputable def «s7.050» : Sec := ⟨"/us/or/code/t7/s7.050", .repealed, []⟩
noncomputable def «s7.060» : Sec := ⟨"/us/or/code/t7/s7.060", .repealed, []⟩
noncomputable def «s7.070» : Sec := ⟨"/us/or/code/t7/s7.070", .inForce, []⟩
noncomputable def «s7.080» : Sec := ⟨"/us/or/code/t7/s7.080", .repealed, []⟩
noncomputable def «s7.090» : Sec := ⟨"/us/or/code/t7/s7.090", .inForce, []⟩
noncomputable def «s7.095» : Sec := ⟨"/us/or/code/t7/s7.095", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s7.110» : Sec := ⟨"/us/or/code/t7/s7.110", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s7.120» : Sec := ⟨"/us/or/code/t7/s7.120", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s7.124» : Sec := ⟨"/us/or/code/t7/s7.124", .inForce, [("1", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩
noncomputable def «s7.125» : Sec := ⟨"/us/or/code/t7/s7.125", .repealed, []⟩
noncomputable def «s7.130» : Sec := ⟨"/us/or/code/t7/s7.130", .inForce, []⟩
noncomputable def «s7.132» : Sec := ⟨"/us/or/code/t7/s7.132", .inForce, []⟩
noncomputable def «s7.140» : Sec := ⟨"/us/or/code/t7/s7.140", .inForce, []⟩
noncomputable def «s7.150» : Sec := ⟨"/us/or/code/t7/s7.150", .inForce, []⟩
noncomputable def «s7.160» : Sec := ⟨"/us/or/code/t7/s7.160", .inForce, []⟩
noncomputable def «s7.170» : Sec := ⟨"/us/or/code/t7/s7.170", .inForce, []⟩
noncomputable def «s7.210» : Sec := ⟨"/us/or/code/t7/s7.210", .repealed, []⟩
noncomputable def «s7.211» : Sec := ⟨"/us/or/code/t7/s7.211", .repealed, []⟩
noncomputable def «s7.215» : Sec := ⟨"/us/or/code/t7/s7.215", .repealed, []⟩
noncomputable def «s7.220» : Sec := ⟨"/us/or/code/t7/s7.220", .repealed, []⟩
noncomputable def «s7.225» : Sec := ⟨"/us/or/code/t7/s7.225", .repealed, []⟩
noncomputable def «s7.230» : Sec := ⟨"/us/or/code/t7/s7.230", .inForce, []⟩
noncomputable def «s7.240» : Sec := ⟨"/us/or/code/t7/s7.240", .inForce, [("1", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce)]⟩
noncomputable def «s7.250» : Sec := ⟨"/us/or/code/t7/s7.250", .inForce, [("1", .inForce), ("2", .inForce)]⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s7.010», «s7.015», «s7.020», «s7.030», «s7.040», «s7.050», «s7.060», «s7.070», «s7.080», «s7.090», «s7.095», «s7.110», «s7.120», «s7.124», «s7.125», «s7.130», «s7.132», «s7.140», «s7.150», «s7.160», «s7.170», «s7.210», «s7.211», «s7.215», «s7.220», «s7.225», «s7.230», «s7.240», «s7.250»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t7/s7.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"015", ["015"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩, ⟨"050", ["050"]⟩, ⟨"060", ["060"]⟩, ⟨"070", ["070"]⟩, ⟨"080", ["080"]⟩, ⟨"090", ["090"]⟩, ⟨"095", ["095"]⟩, ⟨"110", ["110"]⟩, ⟨"120", ["120"]⟩, ⟨"124", ["124"]⟩, ⟨"125", ["125"]⟩, ⟨"130", ["130"]⟩, ⟨"132", ["132"]⟩, ⟨"140", ["140"]⟩, ⟨"150", ["150"]⟩, ⟨"160", ["160"]⟩, ⟨"170", ["170"]⟩, ⟨"210", ["210"]⟩, ⟨"211", ["211"]⟩, ⟨"215", ["215"]⟩, ⟨"220", ["220"]⟩, ⟨"225", ["225"]⟩, ⟨"230", ["230"]⟩, ⟨"240", ["240"]⟩, ⟨"250", ["250"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T7
