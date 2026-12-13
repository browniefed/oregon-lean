import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T193
open UsLaw

noncomputable def «s193.010» : Sec := ⟨"/us/or/code/t193/s193.010", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/a", .inForce), ("3/b", .inForce), ("3/c", .inForce), ("3/d", .inForce), ("3/e", .inForce), ("3/e/A", .inForce), ("3/e/B", .inForce), ("3/f", .inForce), ("3/f/A", .inForce), ("3/f/B", .inForce)]⟩
noncomputable def «s193.020» : Sec := ⟨"/us/or/code/t193/s193.020", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/a", .inForce), ("3/b", .inForce), ("4", .inForce)]⟩
noncomputable def «s193.030» : Sec := ⟨"/us/or/code/t193/s193.030", .inForce, []⟩
noncomputable def «s193.040» : Sec := ⟨"/us/or/code/t193/s193.040", .inForce, []⟩
noncomputable def «s193.050» : Sec := ⟨"/us/or/code/t193/s193.050", .inForce, []⟩
noncomputable def «s193.060» : Sec := ⟨"/us/or/code/t193/s193.060", .inForce, []⟩
noncomputable def «s193.070» : Sec := ⟨"/us/or/code/t193/s193.070", .inForce, []⟩
noncomputable def «s193.080» : Sec := ⟨"/us/or/code/t193/s193.080", .inForce, []⟩
noncomputable def «s193.090» : Sec := ⟨"/us/or/code/t193/s193.090", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s193.095» : Sec := ⟨"/us/or/code/t193/s193.095", .repealed, []⟩
noncomputable def «s193.100» : Sec := ⟨"/us/or/code/t193/s193.100", .inForce, []⟩
noncomputable def «s193.110» : Sec := ⟨"/us/or/code/t193/s193.110", .repealed, []⟩
noncomputable def «s193.310» : Sec := ⟨"/us/or/code/t193/s193.310", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s193.320» : Sec := ⟨"/us/or/code/t193/s193.320", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s193.330» : Sec := ⟨"/us/or/code/t193/s193.330", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s193.340» : Sec := ⟨"/us/or/code/t193/s193.340", .inForce, []⟩
noncomputable def «s193.350» : Sec := ⟨"/us/or/code/t193/s193.350", .inForce, []⟩
noncomputable def «s193.360» : Sec := ⟨"/us/or/code/t193/s193.360", .inForce, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s193.010», «s193.020», «s193.030», «s193.040», «s193.050», «s193.060», «s193.070», «s193.080», «s193.090», «s193.095», «s193.100», «s193.110», «s193.310», «s193.320», «s193.330», «s193.340», «s193.350», «s193.360»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t193/s193.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩, ⟨"050", ["050"]⟩, ⟨"060", ["060"]⟩, ⟨"070", ["070"]⟩, ⟨"080", ["080"]⟩, ⟨"090", ["090"]⟩, ⟨"095", ["095"]⟩, ⟨"100", ["100"]⟩, ⟨"110", ["110"]⟩, ⟨"310", ["310"]⟩, ⟨"320", ["320"]⟩, ⟨"330", ["330"]⟩, ⟨"340", ["340"]⟩, ⟨"350", ["350"]⟩, ⟨"360", ["360"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T193
