import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T14
open UsLaw

noncomputable def «s14.010» : Sec := ⟨"/us/or/code/t14/s14.010", .repealed, []⟩
noncomputable def «s14.020» : Sec := ⟨"/us/or/code/t14/s14.020", .repealed, []⟩
noncomputable def «s14.030» : Sec := ⟨"/us/or/code/t14/s14.030", .inForce, []⟩
noncomputable def «s14.035» : Sec := ⟨"/us/or/code/t14/s14.035", .repealed, []⟩
noncomputable def «s14.040» : Sec := ⟨"/us/or/code/t14/s14.040", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩
noncomputable def «s14.050» : Sec := ⟨"/us/or/code/t14/s14.050", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s14.060» : Sec := ⟨"/us/or/code/t14/s14.060", .inForce, []⟩
noncomputable def «s14.070» : Sec := ⟨"/us/or/code/t14/s14.070", .repealed, []⟩
noncomputable def «s14.080» : Sec := ⟨"/us/or/code/t14/s14.080", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s14.110» : Sec := ⟨"/us/or/code/t14/s14.110", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("1/d", .inForce), ("2", .inForce)]⟩
noncomputable def «s14.120» : Sec := ⟨"/us/or/code/t14/s14.120", .inForce, []⟩
noncomputable def «s14.130» : Sec := ⟨"/us/or/code/t14/s14.130", .inForce, []⟩
noncomputable def «s14.140» : Sec := ⟨"/us/or/code/t14/s14.140", .repealed, []⟩
noncomputable def «s14.150» : Sec := ⟨"/us/or/code/t14/s14.150", .repealed, []⟩
noncomputable def «s14.160» : Sec := ⟨"/us/or/code/t14/s14.160", .inForce, []⟩
noncomputable def «s14.165» : Sec := ⟨"/us/or/code/t14/s14.165", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("5/a", .inForce), ("5/b", .inForce), ("5/c", .inForce), ("6", .inForce), ("7", .inForce), ("7/a", .inForce), ("7/b", .inForce), ("7/c", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce), ("10/a", .inForce), ("10/b", .inForce)]⟩
noncomputable def «s14.170» : Sec := ⟨"/us/or/code/t14/s14.170", .repealed, []⟩
noncomputable def «s14.175» : Sec := ⟨"/us/or/code/t14/s14.175", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s14.210» : Sec := ⟨"/us/or/code/t14/s14.210", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("1/d", .inForce), ("1/e", .inForce), ("2", .inForce)]⟩
noncomputable def «s14.220» : Sec := ⟨"/us/or/code/t14/s14.220", .repealed, []⟩
noncomputable def «s14.230» : Sec := ⟨"/us/or/code/t14/s14.230", .repealed, []⟩
noncomputable def «s14.240» : Sec := ⟨"/us/or/code/t14/s14.240", .repealed, []⟩
noncomputable def «s14.250» : Sec := ⟨"/us/or/code/t14/s14.250", .inForce, []⟩
noncomputable def «s14.260» : Sec := ⟨"/us/or/code/t14/s14.260", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("7/a", .inForce), ("7/b", .inForce), ("7/b/A", .inForce), ("7/b/B", .inForce), ("7/c", .inForce), ("7/d", .inForce), ("7/e", .inForce), ("7/f", .inForce)]⟩
noncomputable def «s14.270» : Sec := ⟨"/us/or/code/t14/s14.270", .inForce, []⟩
noncomputable def «s14.275» : Sec := ⟨"/us/or/code/t14/s14.275", .inForce, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s14.010», «s14.020», «s14.030», «s14.035», «s14.040», «s14.050», «s14.060», «s14.070», «s14.080», «s14.110», «s14.120», «s14.130», «s14.140», «s14.150», «s14.160», «s14.165», «s14.170», «s14.175», «s14.210», «s14.220», «s14.230», «s14.240», «s14.250», «s14.260», «s14.270», «s14.275»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t14/s14.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"035", ["035"]⟩, ⟨"040", ["040"]⟩, ⟨"050", ["050"]⟩, ⟨"060", ["060"]⟩, ⟨"070", ["070"]⟩, ⟨"080", ["080"]⟩, ⟨"110", ["110"]⟩, ⟨"120", ["120"]⟩, ⟨"130", ["130"]⟩, ⟨"140", ["140"]⟩, ⟨"150", ["150"]⟩, ⟨"160", ["160"]⟩, ⟨"165", ["165"]⟩, ⟨"170", ["170"]⟩, ⟨"175", ["175"]⟩, ⟨"210", ["210"]⟩, ⟨"220", ["220"]⟩, ⟨"230", ["230"]⟩, ⟨"240", ["240"]⟩, ⟨"250", ["250"]⟩, ⟨"260", ["260"]⟩, ⟨"270", ["270"]⟩, ⟨"275", ["275"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T14
