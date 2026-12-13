import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T272
open UsLaw

noncomputable def «s272.010» : Sec := ⟨"/us/or/code/t272/s272.010", .inForce, []⟩
noncomputable def «s272.015» : Sec := ⟨"/us/or/code/t272/s272.015", .inForce, []⟩
noncomputable def «s272.020» : Sec := ⟨"/us/or/code/t272/s272.020", .inForce, []⟩
noncomputable def «s272.030» : Sec := ⟨"/us/or/code/t272/s272.030", .inForce, []⟩
noncomputable def «s272.033» : Sec := ⟨"/us/or/code/t272/s272.033", .inForce, []⟩
noncomputable def «s272.036» : Sec := ⟨"/us/or/code/t272/s272.036", .inForce, []⟩
noncomputable def «s272.040» : Sec := ⟨"/us/or/code/t272/s272.040", .inForce, [("1", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("2/c", .inForce)]⟩
noncomputable def «s272.050» : Sec := ⟨"/us/or/code/t272/s272.050", .inForce, []⟩
noncomputable def «s272.060» : Sec := ⟨"/us/or/code/t272/s272.060", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s272.070» : Sec := ⟨"/us/or/code/t272/s272.070", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s272.075» : Sec := ⟨"/us/or/code/t272/s272.075", .inForce, []⟩
noncomputable def «s272.080» : Sec := ⟨"/us/or/code/t272/s272.080", .renumbered, []⟩
noncomputable def «s272.085» : Sec := ⟨"/us/or/code/t272/s272.085", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s272.090» : Sec := ⟨"/us/or/code/t272/s272.090", .renumbered, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s272.010», «s272.015», «s272.020», «s272.030», «s272.033», «s272.036», «s272.040», «s272.050», «s272.060», «s272.070», «s272.075», «s272.080», «s272.085», «s272.090»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t272/s272.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"015", ["015"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"033", ["033"]⟩, ⟨"036", ["036"]⟩, ⟨"040", ["040"]⟩, ⟨"050", ["050"]⟩, ⟨"060", ["060"]⟩, ⟨"070", ["070"]⟩, ⟨"075", ["075"]⟩, ⟨"080", ["080"]⟩, ⟨"085", ["085"]⟩, ⟨"090", ["090"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T272
