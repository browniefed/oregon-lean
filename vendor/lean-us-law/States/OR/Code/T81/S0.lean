import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T81
open UsLaw

noncomputable def «s81.010» : Sec := ⟨"/us/or/code/t81/s81.010", .inForce, []⟩
noncomputable def «s81.020» : Sec := ⟨"/us/or/code/t81/s81.020", .inForce, []⟩
noncomputable def «s81.030» : Sec := ⟨"/us/or/code/t81/s81.030", .inForce, []⟩
noncomputable def «s81.100» : Sec := ⟨"/us/or/code/t81/s81.100", .renumbered, []⟩
noncomputable def «s81.102» : Sec := ⟨"/us/or/code/t81/s81.102", .renumbered, []⟩
noncomputable def «s81.105» : Sec := ⟨"/us/or/code/t81/s81.105", .renumbered, []⟩
noncomputable def «s81.110» : Sec := ⟨"/us/or/code/t81/s81.110", .renumbered, []⟩
noncomputable def «s81.112» : Sec := ⟨"/us/or/code/t81/s81.112", .renumbered, []⟩
noncomputable def «s81.115» : Sec := ⟨"/us/or/code/t81/s81.115", .renumbered, []⟩
noncomputable def «s81.120» : Sec := ⟨"/us/or/code/t81/s81.120", .renumbered, []⟩
noncomputable def «s81.125» : Sec := ⟨"/us/or/code/t81/s81.125", .renumbered, []⟩
noncomputable def «s81.130» : Sec := ⟨"/us/or/code/t81/s81.130", .renumbered, []⟩
noncomputable def «s81.135» : Sec := ⟨"/us/or/code/t81/s81.135", .renumbered, []⟩
noncomputable def «s81.150» : Sec := ⟨"/us/or/code/t81/s81.150", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩
noncomputable def «s81.200» : Sec := ⟨"/us/or/code/t81/s81.200", .inForce, []⟩
noncomputable def «s81.203» : Sec := ⟨"/us/or/code/t81/s81.203", .inForce, []⟩
noncomputable def «s81.230» : Sec := ⟨"/us/or/code/t81/s81.230", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce)]⟩
noncomputable def «s81.233» : Sec := ⟨"/us/or/code/t81/s81.233", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s81.236» : Sec := ⟨"/us/or/code/t81/s81.236", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s81.239» : Sec := ⟨"/us/or/code/t81/s81.239", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/a", .inForce), ("3/b", .inForce), ("4", .inForce)]⟩
noncomputable def «s81.242» : Sec := ⟨"/us/or/code/t81/s81.242", .inForce, []⟩
noncomputable def «s81.245» : Sec := ⟨"/us/or/code/t81/s81.245", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s81.248» : Sec := ⟨"/us/or/code/t81/s81.248", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("1/d", .inForce), ("1/e", .inForce), ("1/f", .inForce), ("1/g", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)]⟩
noncomputable def «s81.251» : Sec := ⟨"/us/or/code/t81/s81.251", .inForce, [("1", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("2/c", .inForce), ("2/d", .inForce), ("3", .inForce), ("4", .inForce), ("4/a", .inForce), ("4/b", .inForce), ("4/c", .inForce), ("5", .inForce)]⟩
noncomputable def «s81.254» : Sec := ⟨"/us/or/code/t81/s81.254", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩
noncomputable def «s81.257» : Sec := ⟨"/us/or/code/t81/s81.257", .inForce, []⟩
noncomputable def «s81.260» : Sec := ⟨"/us/or/code/t81/s81.260", .inForce, []⟩
noncomputable def «s81.263» : Sec := ⟨"/us/or/code/t81/s81.263", .inForce, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s81.010», «s81.020», «s81.030», «s81.100», «s81.102», «s81.105», «s81.110», «s81.112», «s81.115», «s81.120», «s81.125», «s81.130», «s81.135», «s81.150», «s81.200», «s81.203», «s81.230», «s81.233», «s81.236», «s81.239», «s81.242», «s81.245», «s81.248», «s81.251», «s81.254», «s81.257», «s81.260», «s81.263»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t81/s81.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"100", ["100"]⟩, ⟨"102", ["102"]⟩, ⟨"105", ["105"]⟩, ⟨"110", ["110"]⟩, ⟨"112", ["112"]⟩, ⟨"115", ["115"]⟩, ⟨"120", ["120"]⟩, ⟨"125", ["125"]⟩, ⟨"130", ["130"]⟩, ⟨"135", ["135"]⟩, ⟨"150", ["150"]⟩, ⟨"200", ["200"]⟩, ⟨"203", ["203"]⟩, ⟨"230", ["230"]⟩, ⟨"233", ["233"]⟩, ⟨"236", ["236"]⟩, ⟨"239", ["239"]⟩, ⟨"242", ["242"]⟩, ⟨"245", ["245"]⟩, ⟨"248", ["248"]⟩, ⟨"251", ["251"]⟩, ⟨"254", ["254"]⟩, ⟨"257", ["257"]⟩, ⟨"260", ["260"]⟩, ⟨"263", ["263"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T81
