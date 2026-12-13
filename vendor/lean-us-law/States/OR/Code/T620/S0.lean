import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T620
open UsLaw

noncomputable def «s620.010» : Sec := ⟨"/us/or/code/t620/s620.010", .repealed, []⟩
noncomputable def «s620.020» : Sec := ⟨"/us/or/code/t620/s620.020", .repealed, []⟩
noncomputable def «s620.030» : Sec := ⟨"/us/or/code/t620/s620.030", .repealed, []⟩
noncomputable def «s620.040» : Sec := ⟨"/us/or/code/t620/s620.040", .repealed, []⟩
noncomputable def «s620.050» : Sec := ⟨"/us/or/code/t620/s620.050", .repealed, []⟩
noncomputable def «s620.060» : Sec := ⟨"/us/or/code/t620/s620.060", .repealed, []⟩
noncomputable def «s620.070» : Sec := ⟨"/us/or/code/t620/s620.070", .repealed, []⟩
noncomputable def «s620.080» : Sec := ⟨"/us/or/code/t620/s620.080", .repealed, []⟩
noncomputable def «s620.090» : Sec := ⟨"/us/or/code/t620/s620.090", .repealed, []⟩
noncomputable def «s620.100» : Sec := ⟨"/us/or/code/t620/s620.100", .repealed, []⟩
noncomputable def «s620.110» : Sec := ⟨"/us/or/code/t620/s620.110", .repealed, []⟩
noncomputable def «s620.120» : Sec := ⟨"/us/or/code/t620/s620.120", .repealed, []⟩
noncomputable def «s620.310» : Sec := ⟨"/us/or/code/t620/s620.310", .repealed, []⟩
noncomputable def «s620.320» : Sec := ⟨"/us/or/code/t620/s620.320", .repealed, []⟩
noncomputable def «s620.330» : Sec := ⟨"/us/or/code/t620/s620.330", .repealed, []⟩
noncomputable def «s620.990» : Sec := ⟨"/us/or/code/t620/s620.990", .repealed, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s620.010», «s620.020», «s620.030», «s620.040», «s620.050», «s620.060», «s620.070», «s620.080», «s620.090», «s620.100», «s620.110», «s620.120», «s620.310», «s620.320», «s620.330», «s620.990»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t620/s620.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩, ⟨"050", ["050"]⟩, ⟨"060", ["060"]⟩, ⟨"070", ["070"]⟩, ⟨"080", ["080"]⟩, ⟨"090", ["090"]⟩, ⟨"100", ["100"]⟩, ⟨"110", ["110"]⟩, ⟨"120", ["120"]⟩, ⟨"310", ["310"]⟩, ⟨"320", ["320"]⟩, ⟨"330", ["330"]⟩, ⟨"990", ["990"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T620
