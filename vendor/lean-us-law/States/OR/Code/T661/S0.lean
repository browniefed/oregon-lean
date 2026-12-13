import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T661
open UsLaw

noncomputable def «s661.010» : Sec := ⟨"/us/or/code/t661/s661.010", .inForce, []⟩
noncomputable def «s661.020» : Sec := ⟨"/us/or/code/t661/s661.020", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s661.030» : Sec := ⟨"/us/or/code/t661/s661.030", .inForce, []⟩
noncomputable def «s661.040» : Sec := ⟨"/us/or/code/t661/s661.040", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
noncomputable def «s661.045» : Sec := ⟨"/us/or/code/t661/s661.045", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s661.210» : Sec := ⟨"/us/or/code/t661/s661.210", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
noncomputable def «s661.220» : Sec := ⟨"/us/or/code/t661/s661.220", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s661.230» : Sec := ⟨"/us/or/code/t661/s661.230", .inForce, [("1", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("2/c", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩
noncomputable def «s661.240» : Sec := ⟨"/us/or/code/t661/s661.240", .repealed, []⟩
noncomputable def «s661.245» : Sec := ⟨"/us/or/code/t661/s661.245", .repealed, []⟩
noncomputable def «s661.250» : Sec := ⟨"/us/or/code/t661/s661.250", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s661.260» : Sec := ⟨"/us/or/code/t661/s661.260", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s661.270» : Sec := ⟨"/us/or/code/t661/s661.270", .inForce, []⟩
noncomputable def «s661.280» : Sec := ⟨"/us/or/code/t661/s661.280", .inForce, []⟩
noncomputable def «s661.990» : Sec := ⟨"/us/or/code/t661/s661.990", .inForce, [("1", .inForce), ("2", .inForce)]⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s661.010», «s661.020», «s661.030», «s661.040», «s661.045», «s661.210», «s661.220», «s661.230», «s661.240», «s661.245», «s661.250», «s661.260», «s661.270», «s661.280», «s661.990»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t661/s661.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩, ⟨"045", ["045"]⟩, ⟨"210", ["210"]⟩, ⟨"220", ["220"]⟩, ⟨"230", ["230"]⟩, ⟨"240", ["240"]⟩, ⟨"245", ["245"]⟩, ⟨"250", ["250"]⟩, ⟨"260", ["260"]⟩, ⟨"270", ["270"]⟩, ⟨"280", ["280"]⟩, ⟨"990", ["990"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T661
