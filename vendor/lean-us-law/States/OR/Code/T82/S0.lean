import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T82
open UsLaw

noncomputable def «s82.005» : Sec := ⟨"/us/or/code/t82/s82.005", .repealed, []⟩
noncomputable def «s82.010» : Sec := ⟨"/us/or/code/t82/s82.010", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("2/c", .inForce), ("2/d", .inForce), ("2/e", .inForce), ("2/f", .inForce), ("3", .inForce), ("3/a", .inForce), ("3/b", .inForce), ("4", .inForce)]⟩
noncomputable def «s82.020» : Sec := ⟨"/us/or/code/t82/s82.020", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/a", .inForce), ("3/b", .inForce), ("3/c", .inForce)]⟩
noncomputable def «s82.025» : Sec := ⟨"/us/or/code/t82/s82.025", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce)]⟩
noncomputable def «s82.110» : Sec := ⟨"/us/or/code/t82/s82.110", .repealed, []⟩
noncomputable def «s82.115» : Sec := ⟨"/us/or/code/t82/s82.115", .repealed, []⟩
noncomputable def «s82.117» : Sec := ⟨"/us/or/code/t82/s82.117", .repealed, []⟩
noncomputable def «s82.120» : Sec := ⟨"/us/or/code/t82/s82.120", .repealed, []⟩
noncomputable def «s82.125» : Sec := ⟨"/us/or/code/t82/s82.125", .repealed, []⟩
noncomputable def «s82.130» : Sec := ⟨"/us/or/code/t82/s82.130", .repealed, []⟩
noncomputable def «s82.140» : Sec := ⟨"/us/or/code/t82/s82.140", .repealed, []⟩
noncomputable def «s82.150» : Sec := ⟨"/us/or/code/t82/s82.150", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s82.160» : Sec := ⟨"/us/or/code/t82/s82.160", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s82.170» : Sec := ⟨"/us/or/code/t82/s82.170", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s82.300» : Sec := ⟨"/us/or/code/t82/s82.300", .repealed, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s82.005», «s82.010», «s82.020», «s82.025», «s82.110», «s82.115», «s82.117», «s82.120», «s82.125», «s82.130», «s82.140», «s82.150», «s82.160», «s82.170», «s82.300»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t82/s82.", "", "", secs,
  [⟨"005", ["005"]⟩, ⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"025", ["025"]⟩, ⟨"110", ["110"]⟩, ⟨"115", ["115"]⟩, ⟨"117", ["117"]⟩, ⟨"120", ["120"]⟩, ⟨"125", ["125"]⟩, ⟨"130", ["130"]⟩, ⟨"140", ["140"]⟩, ⟨"150", ["150"]⟩, ⟨"160", ["160"]⟩, ⟨"170", ["170"]⟩, ⟨"300", ["300"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T82
