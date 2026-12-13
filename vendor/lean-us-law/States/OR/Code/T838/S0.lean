import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T838
open UsLaw

noncomputable def «s838.005» : Sec := ⟨"/us/or/code/t838/s838.005", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s838.010» : Sec := ⟨"/us/or/code/t838/s838.010", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩
noncomputable def «s838.015» : Sec := ⟨"/us/or/code/t838/s838.015", .inForce, []⟩
noncomputable def «s838.020» : Sec := ⟨"/us/or/code/t838/s838.020", .inForce, [("1", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/a/A", .inForce), ("2/a/B", .inForce), ("2/b", .inForce), ("2/b/A", .inForce), ("2/b/B", .inForce), ("3", .inForce)]⟩
noncomputable def «s838.025» : Sec := ⟨"/us/or/code/t838/s838.025", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("2", .inForce)]⟩
noncomputable def «s838.030» : Sec := ⟨"/us/or/code/t838/s838.030", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s838.035» : Sec := ⟨"/us/or/code/t838/s838.035", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s838.040» : Sec := ⟨"/us/or/code/t838/s838.040", .inForce, []⟩
noncomputable def «s838.045» : Sec := ⟨"/us/or/code/t838/s838.045", .inForce, []⟩
noncomputable def «s838.050» : Sec := ⟨"/us/or/code/t838/s838.050", .inForce, []⟩
noncomputable def «s838.055» : Sec := ⟨"/us/or/code/t838/s838.055", .inForce, []⟩
noncomputable def «s838.060» : Sec := ⟨"/us/or/code/t838/s838.060", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s838.065» : Sec := ⟨"/us/or/code/t838/s838.065", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s838.070» : Sec := ⟨"/us/or/code/t838/s838.070", .inForce, []⟩
noncomputable def «s838.075» : Sec := ⟨"/us/or/code/t838/s838.075", .inForce, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s838.005», «s838.010», «s838.015», «s838.020», «s838.025», «s838.030», «s838.035», «s838.040», «s838.045», «s838.050», «s838.055», «s838.060», «s838.065», «s838.070», «s838.075»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t838/s838.", "", "", secs,
  [⟨"005", ["005"]⟩, ⟨"010", ["010"]⟩, ⟨"015", ["015"]⟩, ⟨"020", ["020"]⟩, ⟨"025", ["025"]⟩, ⟨"030", ["030"]⟩, ⟨"035", ["035"]⟩, ⟨"040", ["040"]⟩, ⟨"045", ["045"]⟩, ⟨"050", ["050"]⟩, ⟨"055", ["055"]⟩, ⟨"060", ["060"]⟩, ⟨"065", ["065"]⟩, ⟨"070", ["070"]⟩, ⟨"075", ["075"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T838
