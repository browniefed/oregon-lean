import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T88
open UsLaw

noncomputable def «s88.010» : Sec := ⟨"/us/or/code/t88/s88.010", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("3", .inForce), ("3/a", .inForce), ("3/a/A", .inForce), ("3/a/B", .inForce), ("3/a/C", .inForce), ("3/a/D", .inForce), ("3/b", .inForce), ("3/b/A", .inForce), ("3/b/A/i", .inForce), ("3/b/A/ii", .inForce), ("3/b/B", .inForce), ("3/b/C", .inForce), ("4", .inForce)]⟩
noncomputable def «s88.020» : Sec := ⟨"/us/or/code/t88/s88.020", .inForce, []⟩
noncomputable def «s88.030» : Sec := ⟨"/us/or/code/t88/s88.030", .inForce, []⟩
noncomputable def «s88.040» : Sec := ⟨"/us/or/code/t88/s88.040", .inForce, []⟩
noncomputable def «s88.050» : Sec := ⟨"/us/or/code/t88/s88.050", .inForce, []⟩
noncomputable def «s88.060» : Sec := ⟨"/us/or/code/t88/s88.060", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s88.070» : Sec := ⟨"/us/or/code/t88/s88.070", .renumbered, []⟩
noncomputable def «s88.075» : Sec := ⟨"/us/or/code/t88/s88.075", .repealed, []⟩
noncomputable def «s88.080» : Sec := ⟨"/us/or/code/t88/s88.080", .renumbered, []⟩
noncomputable def «s88.090» : Sec := ⟨"/us/or/code/t88/s88.090", .inForce, []⟩
noncomputable def «s88.100» : Sec := ⟨"/us/or/code/t88/s88.100", .inForce, []⟩
noncomputable def «s88.103» : Sec := ⟨"/us/or/code/t88/s88.103", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("2", .inForce)]⟩
noncomputable def «s88.106» : Sec := ⟨"/us/or/code/t88/s88.106", .inForce, []⟩
noncomputable def «s88.110» : Sec := ⟨"/us/or/code/t88/s88.110", .inForce, []⟩
noncomputable def «s88.120» : Sec := ⟨"/us/or/code/t88/s88.120", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("2", .inForce)]⟩
noncomputable def «s88.710» : Sec := ⟨"/us/or/code/t88/s88.710", .inForce, []⟩
noncomputable def «s88.720» : Sec := ⟨"/us/or/code/t88/s88.720", .inForce, []⟩
noncomputable def «s88.730» : Sec := ⟨"/us/or/code/t88/s88.730", .repealed, []⟩
noncomputable def «s88.740» : Sec := ⟨"/us/or/code/t88/s88.740", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/a", .inForce), ("3/b", .inForce)]⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s88.010», «s88.020», «s88.030», «s88.040», «s88.050», «s88.060», «s88.070», «s88.075», «s88.080», «s88.090», «s88.100», «s88.103», «s88.106», «s88.110», «s88.120», «s88.710», «s88.720», «s88.730», «s88.740»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t88/s88.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩, ⟨"050", ["050"]⟩, ⟨"060", ["060"]⟩, ⟨"070", ["070"]⟩, ⟨"075", ["075"]⟩, ⟨"080", ["080"]⟩, ⟨"090", ["090"]⟩, ⟨"100", ["100"]⟩, ⟨"103", ["103"]⟩, ⟨"106", ["106"]⟩, ⟨"110", ["110"]⟩, ⟨"120", ["120"]⟩, ⟨"710", ["710"]⟩, ⟨"720", ["720"]⟩, ⟨"730", ["730"]⟩, ⟨"740", ["740"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T88
