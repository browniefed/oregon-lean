import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T270
open UsLaw

noncomputable def «s270.005» : Sec := ⟨"/us/or/code/t270/s270.005", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce)]⟩
noncomputable def «s270.010» : Sec := ⟨"/us/or/code/t270/s270.010", .inForce, [("1", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("2/b/A", .inForce), ("2/b/B", .inForce), ("2/b/C", .inForce)]⟩
noncomputable def «s270.015» : Sec := ⟨"/us/or/code/t270/s270.015", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s270.020» : Sec := ⟨"/us/or/code/t270/s270.020", .inForce, []⟩
noncomputable def «s270.025» : Sec := ⟨"/us/or/code/t270/s270.025", .inForce, []⟩
noncomputable def «s270.030» : Sec := ⟨"/us/or/code/t270/s270.030", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s270.100» : Sec := ⟨"/us/or/code/t270/s270.100", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/b/A", .inForce), ("1/b/A/i", .inForce), ("1/b/A/i/I", .inForce), ("1/b/A/i/II", .inForce), ("1/b/A/ii", .inForce), ("1/b/B", .inForce), ("1/c", .inForce), ("1/c/a", .inForce), ("1/c/b", .inForce), ("1/d", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("4/a", .inForce), ("4/b", .inForce), ("4/c", .inForce), ("4/d", .inForce), ("4/e", .inForce), ("4/f", .inForce), ("4/g", .inForce), ("4/h", .inForce), ("5", .inForce), ("6", .inForce), ("6/a", .inForce), ("6/b", .inForce), ("6/c", .inForce)]⟩
noncomputable def «s270.105» : Sec := ⟨"/us/or/code/t270/s270.105", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s270.110» : Sec := ⟨"/us/or/code/t270/s270.110", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/b/A", .inForce), ("1/b/B", .inForce), ("1/b/C", .inForce), ("1/c", .inForce), ("1/d", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("4/a", .inForce), ("4/b", .inForce), ("4/c", .inForce), ("4/d", .inForce)]⟩
noncomputable def «s270.120» : Sec := ⟨"/us/or/code/t270/s270.120", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("6/a", .inForce), ("6/b", .inForce)]⟩
noncomputable def «s270.130» : Sec := ⟨"/us/or/code/t270/s270.130", .inForce, []⟩
noncomputable def «s270.135» : Sec := ⟨"/us/or/code/t270/s270.135", .inForce, []⟩
noncomputable def «s270.140» : Sec := ⟨"/us/or/code/t270/s270.140", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s270.150» : Sec := ⟨"/us/or/code/t270/s270.150", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("4/1", .inForce), ("4/2", .inForce)]⟩
noncomputable def «s270.155» : Sec := ⟨"/us/or/code/t270/s270.155", .inForce, []⟩
noncomputable def «s270.165» : Sec := ⟨"/us/or/code/t270/s270.165", .inForce, []⟩
noncomputable def «s270.180» : Sec := ⟨"/us/or/code/t270/s270.180", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("4", .inForce), ("5", .inForce)]⟩
noncomputable def «s270.190» : Sec := ⟨"/us/or/code/t270/s270.190", .inForce, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s270.005», «s270.010», «s270.015», «s270.020», «s270.025», «s270.030», «s270.100», «s270.105», «s270.110», «s270.120», «s270.130», «s270.135», «s270.140», «s270.150», «s270.155», «s270.165», «s270.180», «s270.190»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t270/s270.", "", "", secs,
  [⟨"005", ["005"]⟩, ⟨"010", ["010"]⟩, ⟨"015", ["015"]⟩, ⟨"020", ["020"]⟩, ⟨"025", ["025"]⟩, ⟨"030", ["030"]⟩, ⟨"100", ["100"]⟩, ⟨"105", ["105"]⟩, ⟨"110", ["110"]⟩, ⟨"120", ["120"]⟩, ⟨"130", ["130"]⟩, ⟨"135", ["135"]⟩, ⟨"140", ["140"]⟩, ⟨"150", ["150"]⟩, ⟨"155", ["155"]⟩, ⟨"165", ["165"]⟩, ⟨"180", ["180"]⟩, ⟨"190", ["190"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T270
