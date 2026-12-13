import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T773
open UsLaw

noncomputable def «s773.010» : Sec := ⟨"/us/or/code/t773/s773.010", .repealed, []⟩
noncomputable def «s773.020» : Sec := ⟨"/us/or/code/t773/s773.020", .repealed, []⟩
noncomputable def «s773.030» : Sec := ⟨"/us/or/code/t773/s773.030", .repealed, []⟩
noncomputable def «s773.040» : Sec := ⟨"/us/or/code/t773/s773.040", .repealed, []⟩
noncomputable def «s773.050» : Sec := ⟨"/us/or/code/t773/s773.050", .repealed, []⟩
noncomputable def «s773.060» : Sec := ⟨"/us/or/code/t773/s773.060", .repealed, []⟩
noncomputable def «s773.070» : Sec := ⟨"/us/or/code/t773/s773.070", .repealed, []⟩
noncomputable def «s773.080» : Sec := ⟨"/us/or/code/t773/s773.080", .repealed, []⟩
noncomputable def «s773.090» : Sec := ⟨"/us/or/code/t773/s773.090", .repealed, []⟩
noncomputable def «s773.100» : Sec := ⟨"/us/or/code/t773/s773.100", .repealed, []⟩
noncomputable def «s773.110» : Sec := ⟨"/us/or/code/t773/s773.110", .repealed, []⟩
noncomputable def «s773.120» : Sec := ⟨"/us/or/code/t773/s773.120", .repealed, []⟩
noncomputable def «s773.990» : Sec := ⟨"/us/or/code/t773/s773.990", .repealed, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s773.010», «s773.020», «s773.030», «s773.040», «s773.050», «s773.060», «s773.070», «s773.080», «s773.090», «s773.100», «s773.110», «s773.120», «s773.990»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t773/s773.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩, ⟨"050", ["050"]⟩, ⟨"060", ["060"]⟩, ⟨"070", ["070"]⟩, ⟨"080", ["080"]⟩, ⟨"090", ["090"]⟩, ⟨"100", ["100"]⟩, ⟨"110", ["110"]⟩, ⟨"120", ["120"]⟩, ⟨"990", ["990"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T773
