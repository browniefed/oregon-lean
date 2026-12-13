import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T168
open UsLaw

noncomputable def «s168.010» : Sec := ⟨"/us/or/code/t168/s168.010", .repealed, []⟩
noncomputable def «s168.011» : Sec := ⟨"/us/or/code/t168/s168.011", .repealed, []⟩
noncomputable def «s168.015» : Sec := ⟨"/us/or/code/t168/s168.015", .repealed, []⟩
noncomputable def «s168.020» : Sec := ⟨"/us/or/code/t168/s168.020", .repealed, []⟩
noncomputable def «s168.021» : Sec := ⟨"/us/or/code/t168/s168.021", .repealed, []⟩
noncomputable def «s168.025» : Sec := ⟨"/us/or/code/t168/s168.025", .repealed, []⟩
noncomputable def «s168.030» : Sec := ⟨"/us/or/code/t168/s168.030", .repealed, []⟩
noncomputable def «s168.031» : Sec := ⟨"/us/or/code/t168/s168.031", .repealed, []⟩
noncomputable def «s168.040» : Sec := ⟨"/us/or/code/t168/s168.040", .repealed, []⟩
noncomputable def «s168.050» : Sec := ⟨"/us/or/code/t168/s168.050", .repealed, []⟩
noncomputable def «s168.055» : Sec := ⟨"/us/or/code/t168/s168.055", .repealed, []⟩
noncomputable def «s168.060» : Sec := ⟨"/us/or/code/t168/s168.060", .renumbered, []⟩
noncomputable def «s168.065» : Sec := ⟨"/us/or/code/t168/s168.065", .repealed, []⟩
noncomputable def «s168.070» : Sec := ⟨"/us/or/code/t168/s168.070", .repealed, []⟩
noncomputable def «s168.075» : Sec := ⟨"/us/or/code/t168/s168.075", .repealed, []⟩
noncomputable def «s168.080» : Sec := ⟨"/us/or/code/t168/s168.080", .repealed, []⟩
noncomputable def «s168.085» : Sec := ⟨"/us/or/code/t168/s168.085", .repealed, []⟩
noncomputable def «s168.090» : Sec := ⟨"/us/or/code/t168/s168.090", .repealed, []⟩
noncomputable def «s168.210» : Sec := ⟨"/us/or/code/t168/s168.210", .repealed, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s168.010», «s168.011», «s168.015», «s168.020», «s168.021», «s168.025», «s168.030», «s168.031», «s168.040», «s168.050», «s168.055», «s168.060», «s168.065», «s168.070», «s168.075», «s168.080», «s168.085», «s168.090», «s168.210»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t168/s168.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"011", ["011"]⟩, ⟨"015", ["015"]⟩, ⟨"020", ["020"]⟩, ⟨"021", ["021"]⟩, ⟨"025", ["025"]⟩, ⟨"030", ["030"]⟩, ⟨"031", ["031"]⟩, ⟨"040", ["040"]⟩, ⟨"050", ["050"]⟩, ⟨"055", ["055"]⟩, ⟨"060", ["060"]⟩, ⟨"065", ["065"]⟩, ⟨"070", ["070"]⟩, ⟨"075", ["075"]⟩, ⟨"080", ["080"]⟩, ⟨"085", ["085"]⟩, ⟨"090", ["090"]⟩, ⟨"210", ["210"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T168
