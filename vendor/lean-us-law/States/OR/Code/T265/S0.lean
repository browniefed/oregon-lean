import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T265
open UsLaw

noncomputable def «s265.005» : Sec := ⟨"/us/or/code/t265/s265.005", .inForce, []⟩
noncomputable def «s265.010» : Sec := ⟨"/us/or/code/t265/s265.010", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s265.020» : Sec := ⟨"/us/or/code/t265/s265.020", .inForce, []⟩
noncomputable def «s265.030» : Sec := ⟨"/us/or/code/t265/s265.030", .repealed, []⟩
noncomputable def «s265.040» : Sec := ⟨"/us/or/code/t265/s265.040", .repealed, []⟩
noncomputable def «s265.050» : Sec := ⟨"/us/or/code/t265/s265.050", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
noncomputable def «s265.060» : Sec := ⟨"/us/or/code/t265/s265.060", .repealed, []⟩
noncomputable def «s265.070» : Sec := ⟨"/us/or/code/t265/s265.070", .repealed, []⟩
noncomputable def «s265.075» : Sec := ⟨"/us/or/code/t265/s265.075", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
noncomputable def «s265.080» : Sec := ⟨"/us/or/code/t265/s265.080", .repealed, []⟩
noncomputable def «s265.090» : Sec := ⟨"/us/or/code/t265/s265.090", .repealed, []⟩
noncomputable def «s265.100» : Sec := ⟨"/us/or/code/t265/s265.100", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s265.110» : Sec := ⟨"/us/or/code/t265/s265.110", .repealed, []⟩
noncomputable def «s265.120» : Sec := ⟨"/us/or/code/t265/s265.120", .inForce, []⟩
noncomputable def «s265.130» : Sec := ⟨"/us/or/code/t265/s265.130", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s265.135» : Sec := ⟨"/us/or/code/t265/s265.135", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("2", .inForce)]⟩
noncomputable def «s265.140» : Sec := ⟨"/us/or/code/t265/s265.140", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce)]⟩
noncomputable def «s265.150» : Sec := ⟨"/us/or/code/t265/s265.150", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s265.160» : Sec := ⟨"/us/or/code/t265/s265.160", .inForce, []⟩
noncomputable def «s265.170» : Sec := ⟨"/us/or/code/t265/s265.170", .repealed, []⟩
noncomputable def «s265.200» : Sec := ⟨"/us/or/code/t265/s265.200", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("2", .inForce), ("3", .inForce), ("3/a", .inForce), ("3/b", .inForce), ("3/c", .inForce), ("4", .inForce), ("4/a", .inForce), ("4/b", .inForce), ("4/c", .inForce), ("4/d", .inForce)]⟩
noncomputable def «s265.210» : Sec := ⟨"/us/or/code/t265/s265.210", .repealed, []⟩
noncomputable def «s265.220» : Sec := ⟨"/us/or/code/t265/s265.220", .repealed, []⟩
noncomputable def «s265.230» : Sec := ⟨"/us/or/code/t265/s265.230", .repealed, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s265.005», «s265.010», «s265.020», «s265.030», «s265.040», «s265.050», «s265.060», «s265.070», «s265.075», «s265.080», «s265.090», «s265.100», «s265.110», «s265.120», «s265.130», «s265.135», «s265.140», «s265.150», «s265.160», «s265.170», «s265.200», «s265.210», «s265.220», «s265.230»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t265/s265.", "", "", secs,
  [⟨"005", ["005"]⟩, ⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩, ⟨"050", ["050"]⟩, ⟨"060", ["060"]⟩, ⟨"070", ["070"]⟩, ⟨"075", ["075"]⟩, ⟨"080", ["080"]⟩, ⟨"090", ["090"]⟩, ⟨"100", ["100"]⟩, ⟨"110", ["110"]⟩, ⟨"120", ["120"]⟩, ⟨"130", ["130"]⟩, ⟨"135", ["135"]⟩, ⟨"140", ["140"]⟩, ⟨"150", ["150"]⟩, ⟨"160", ["160"]⟩, ⟨"170", ["170"]⟩, ⟨"200", ["200"]⟩, ⟨"210", ["210"]⟩, ⟨"220", ["220"]⟩, ⟨"230", ["230"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T265
