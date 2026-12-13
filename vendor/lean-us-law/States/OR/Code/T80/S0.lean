import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T80
open UsLaw

noncomputable def «s80.010» : Sec := ⟨"/us/or/code/t80/s80.010", .renumbered, []⟩
noncomputable def «s80.020» : Sec := ⟨"/us/or/code/t80/s80.020", .renumbered, []⟩
noncomputable def «s80.100» : Sec := ⟨"/us/or/code/t80/s80.100", .renumbered, []⟩
noncomputable def «s80.101» : Sec := ⟨"/us/or/code/t80/s80.101", .renumbered, []⟩
noncomputable def «s80.1010» : Sec := ⟨"/us/or/code/t80/s80.1010", .inForce, []⟩
noncomputable def «s80.1020» : Sec := ⟨"/us/or/code/t80/s80.1020", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/a/A", .inForce), ("1/a/B", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("1/c/A", .inForce), ("1/c/B", .inForce), ("1/d", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s80.103» : Sec := ⟨"/us/or/code/t80/s80.103", .renumbered, []⟩
noncomputable def «s80.1030» : Sec := ⟨"/us/or/code/t80/s80.1030", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s80.1040» : Sec := ⟨"/us/or/code/t80/s80.1040", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce)]⟩
noncomputable def «s80.1050» : Sec := ⟨"/us/or/code/t80/s80.1050", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/a/A", .inForce), ("1/a/B", .inForce), ("1/a/B/i", .inForce), ("1/a/B/ii", .inForce), ("1/b", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("3", .inForce), ("3/a", .inForce), ("3/b", .inForce), ("3/b/A", .inForce), ("3/b/B", .inForce), ("4", .inForce), ("5", .inForce), ("5/a", .inForce), ("5/b", .inForce), ("6", .inForce), ("7", .inForce)]⟩
noncomputable def «s80.106» : Sec := ⟨"/us/or/code/t80/s80.106", .renumbered, []⟩
noncomputable def «s80.1060» : Sec := ⟨"/us/or/code/t80/s80.1060", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("2/c", .inForce), ("2/d", .inForce), ("2/e", .inForce), ("3", .inForce), ("4", .inForce), ("4/a", .inForce), ("4/b", .inForce), ("4/c", .inForce), ("4/c/A", .inForce), ("4/c/B", .inForce), ("4/c/C", .inForce), ("5", .inForce), ("6", .inForce), ("6/a", .inForce), ("6/b", .inForce), ("6/c", .inForce), ("6/c/a", .inForce), ("6/c/b", .inForce), ("7", .inForce), ("8", .inForce)]⟩
noncomputable def «s80.1070» : Sec := ⟨"/us/or/code/t80/s80.1070", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/a", .inForce), ("3/b", .inForce), ("3/c", .inForce), ("3/c/a", .inForce), ("3/c/b", .inForce), ("3/d", .inForce), ("3/e", .inForce), ("4", .inForce), ("5", .inForce), ("5/1", .inForce), ("5/2", .inForce), ("6", .inForce)]⟩
noncomputable def «s80.109» : Sec := ⟨"/us/or/code/t80/s80.109", .renumbered, []⟩
noncomputable def «s80.112» : Sec := ⟨"/us/or/code/t80/s80.112", .renumbered, []⟩
noncomputable def «s80.115» : Sec := ⟨"/us/or/code/t80/s80.115", .renumbered, []⟩
noncomputable def «s80.118» : Sec := ⟨"/us/or/code/t80/s80.118", .renumbered, []⟩
noncomputable def «s80.121» : Sec := ⟨"/us/or/code/t80/s80.121", .renumbered, []⟩
noncomputable def «s80.124» : Sec := ⟨"/us/or/code/t80/s80.124", .renumbered, []⟩
noncomputable def «s80.127» : Sec := ⟨"/us/or/code/t80/s80.127", .renumbered, []⟩
noncomputable def «s80.130» : Sec := ⟨"/us/or/code/t80/s80.130", .renumbered, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s80.010», «s80.020», «s80.100», «s80.101», «s80.1010», «s80.1020», «s80.103», «s80.1030», «s80.1040», «s80.1050», «s80.106», «s80.1060», «s80.1070», «s80.109», «s80.112», «s80.115», «s80.118», «s80.121», «s80.124», «s80.127», «s80.130»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t80/s80.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"100", ["100"]⟩, ⟨"101", ["101"]⟩, ⟨"1010", ["1010"]⟩, ⟨"1020", ["1020"]⟩, ⟨"103", ["103"]⟩, ⟨"1030", ["1030"]⟩, ⟨"1040", ["1040"]⟩, ⟨"1050", ["1050"]⟩, ⟨"106", ["106"]⟩, ⟨"1060", ["1060"]⟩, ⟨"1070", ["1070"]⟩, ⟨"109", ["109"]⟩, ⟨"112", ["112"]⟩, ⟨"115", ["115"]⟩, ⟨"118", ["118"]⟩, ⟨"121", ["121"]⟩, ⟨"124", ["124"]⟩, ⟨"127", ["127"]⟩, ⟨"130", ["130"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T80
