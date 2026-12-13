import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T774
open UsLaw

noncomputable def «s774.010» : Sec := ⟨"/us/or/code/t774/s774.010", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩
noncomputable def «s774.020» : Sec := ⟨"/us/or/code/t774/s774.020", .inForce, []⟩
noncomputable def «s774.030» : Sec := ⟨"/us/or/code/t774/s774.030", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/a", .inForce), ("3/b", .inForce), ("3/c", .inForce), ("3/d", .inForce)]⟩
noncomputable def «s774.040» : Sec := ⟨"/us/or/code/t774/s774.040", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s774.060» : Sec := ⟨"/us/or/code/t774/s774.060", .inForce, []⟩
noncomputable def «s774.070» : Sec := ⟨"/us/or/code/t774/s774.070", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce)]⟩
noncomputable def «s774.110» : Sec := ⟨"/us/or/code/t774/s774.110", .inForce, []⟩
noncomputable def «s774.120» : Sec := ⟨"/us/or/code/t774/s774.120", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩
noncomputable def «s774.130» : Sec := ⟨"/us/or/code/t774/s774.130", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s774.140» : Sec := ⟨"/us/or/code/t774/s774.140", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s774.160» : Sec := ⟨"/us/or/code/t774/s774.160", .inForce, []⟩
noncomputable def «s774.180» : Sec := ⟨"/us/or/code/t774/s774.180", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s774.190» : Sec := ⟨"/us/or/code/t774/s774.190", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s774.210» : Sec := ⟨"/us/or/code/t774/s774.210", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s774.250» : Sec := ⟨"/us/or/code/t774/s774.250", .inForce, []⟩
noncomputable def «s774.990» : Sec := ⟨"/us/or/code/t774/s774.990", .inForce, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s774.010», «s774.020», «s774.030», «s774.040», «s774.060», «s774.070», «s774.110», «s774.120», «s774.130», «s774.140», «s774.160», «s774.180», «s774.190», «s774.210», «s774.250», «s774.990»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t774/s774.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩, ⟨"060", ["060"]⟩, ⟨"070", ["070"]⟩, ⟨"110", ["110"]⟩, ⟨"120", ["120"]⟩, ⟨"130", ["130"]⟩, ⟨"140", ["140"]⟩, ⟨"160", ["160"]⟩, ⟨"180", ["180"]⟩, ⟨"190", ["190"]⟩, ⟨"210", ["210"]⟩, ⟨"250", ["250"]⟩, ⟨"990", ["990"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T774
