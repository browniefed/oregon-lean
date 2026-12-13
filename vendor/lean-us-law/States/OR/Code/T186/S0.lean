import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T186
open UsLaw

noncomputable def «s186.010» : Sec := ⟨"/us/or/code/t186/s186.010", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s186.020» : Sec := ⟨"/us/or/code/t186/s186.020", .inForce, []⟩
noncomputable def «s186.023» : Sec := ⟨"/us/or/code/t186/s186.023", .inForce, [("1", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce)]⟩
noncomputable def «s186.025» : Sec := ⟨"/us/or/code/t186/s186.025", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("2", .inForce), ("3", .inForce), ("3/a", .inForce), ("3/b", .inForce), ("3/c", .inForce), ("4", .inForce), ("5", .inForce)]⟩
noncomputable def «s186.030» : Sec := ⟨"/us/or/code/t186/s186.030", .inForce, []⟩
noncomputable def «s186.040» : Sec := ⟨"/us/or/code/t186/s186.040", .inForce, []⟩
noncomputable def «s186.110» : Sec := ⟨"/us/or/code/t186/s186.110", .inForce, [("1", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("3", .inForce), ("3/a", .inForce), ("3/b", .inForce), ("3/c", .inForce), ("3/d", .inForce)]⟩
noncomputable def «s186.120» : Sec := ⟨"/us/or/code/t186/s186.120", .inForce, []⟩
noncomputable def «s186.130» : Sec := ⟨"/us/or/code/t186/s186.130", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s186.510» : Sec := ⟨"/us/or/code/t186/s186.510", .inForce, []⟩
noncomputable def «s186.520» : Sec := ⟨"/us/or/code/t186/s186.520", .inForce, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s186.010», «s186.020», «s186.023», «s186.025», «s186.030», «s186.040», «s186.110», «s186.120», «s186.130», «s186.510», «s186.520»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t186/s186.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"023", ["023"]⟩, ⟨"025", ["025"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩, ⟨"110", ["110"]⟩, ⟨"120", ["120"]⟩, ⟨"130", ["130"]⟩, ⟨"510", ["510"]⟩, ⟨"520", ["520"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T186
