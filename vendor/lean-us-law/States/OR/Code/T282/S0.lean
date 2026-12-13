import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T282
open UsLaw

noncomputable def «s282.010» : Sec := ⟨"/us/or/code/t282/s282.010", .inForce, []⟩
noncomputable def «s282.020» : Sec := ⟨"/us/or/code/t282/s282.020", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("2/b/A", .inForce), ("2/b/B", .inForce), ("3", .inForce)]⟩
noncomputable def «s282.025» : Sec := ⟨"/us/or/code/t282/s282.025", .inForce, []⟩
noncomputable def «s282.030» : Sec := ⟨"/us/or/code/t282/s282.030", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s282.040» : Sec := ⟨"/us/or/code/t282/s282.040", .inForce, []⟩
noncomputable def «s282.045» : Sec := ⟨"/us/or/code/t282/s282.045", .inForce, []⟩
noncomputable def «s282.050» : Sec := ⟨"/us/or/code/t282/s282.050", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s282.060» : Sec := ⟨"/us/or/code/t282/s282.060", .inForce, []⟩
noncomputable def «s282.065» : Sec := ⟨"/us/or/code/t282/s282.065", .repealed, []⟩
noncomputable def «s282.070» : Sec := ⟨"/us/or/code/t282/s282.070", .repealed, []⟩
noncomputable def «s282.075» : Sec := ⟨"/us/or/code/t282/s282.075", .repealed, []⟩
noncomputable def «s282.076» : Sec := ⟨"/us/or/code/t282/s282.076", .inForce, []⟩
noncomputable def «s282.080» : Sec := ⟨"/us/or/code/t282/s282.080", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s282.090» : Sec := ⟨"/us/or/code/t282/s282.090", .repealed, []⟩
noncomputable def «s282.100» : Sec := ⟨"/us/or/code/t282/s282.100", .repealed, []⟩
noncomputable def «s282.110» : Sec := ⟨"/us/or/code/t282/s282.110", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s282.120» : Sec := ⟨"/us/or/code/t282/s282.120", .repealed, []⟩
noncomputable def «s282.130» : Sec := ⟨"/us/or/code/t282/s282.130", .repealed, []⟩
noncomputable def «s282.140» : Sec := ⟨"/us/or/code/t282/s282.140", .repealed, []⟩
noncomputable def «s282.150» : Sec := ⟨"/us/or/code/t282/s282.150", .inForce, []⟩
noncomputable def «s282.210» : Sec := ⟨"/us/or/code/t282/s282.210", .inForce, [("1", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("2/c", .inForce)]⟩
noncomputable def «s282.220» : Sec := ⟨"/us/or/code/t282/s282.220", .inForce, []⟩
noncomputable def «s282.230» : Sec := ⟨"/us/or/code/t282/s282.230", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s282.990» : Sec := ⟨"/us/or/code/t282/s282.990", .inForce, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s282.010», «s282.020», «s282.025», «s282.030», «s282.040», «s282.045», «s282.050», «s282.060», «s282.065», «s282.070», «s282.075», «s282.076», «s282.080», «s282.090», «s282.100», «s282.110», «s282.120», «s282.130», «s282.140», «s282.150», «s282.210», «s282.220», «s282.230», «s282.990»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t282/s282.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"025", ["025"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩, ⟨"045", ["045"]⟩, ⟨"050", ["050"]⟩, ⟨"060", ["060"]⟩, ⟨"065", ["065"]⟩, ⟨"070", ["070"]⟩, ⟨"075", ["075"]⟩, ⟨"076", ["076"]⟩, ⟨"080", ["080"]⟩, ⟨"090", ["090"]⟩, ⟨"100", ["100"]⟩, ⟨"110", ["110"]⟩, ⟨"120", ["120"]⟩, ⟨"130", ["130"]⟩, ⟨"140", ["140"]⟩, ⟨"150", ["150"]⟩, ⟨"210", ["210"]⟩, ⟨"220", ["220"]⟩, ⟨"230", ["230"]⟩, ⟨"990", ["990"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T282
