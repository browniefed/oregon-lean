import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T375
open UsLaw

noncomputable def «s375.010» : Sec := ⟨"/us/or/code/t375/s375.010", .repealed, []⟩
noncomputable def «s375.020» : Sec := ⟨"/us/or/code/t375/s375.020", .repealed, []⟩
noncomputable def «s375.030» : Sec := ⟨"/us/or/code/t375/s375.030", .repealed, []⟩
noncomputable def «s375.040» : Sec := ⟨"/us/or/code/t375/s375.040", .repealed, []⟩
noncomputable def «s375.050» : Sec := ⟨"/us/or/code/t375/s375.050", .repealed, []⟩
noncomputable def «s375.060» : Sec := ⟨"/us/or/code/t375/s375.060", .repealed, []⟩
noncomputable def «s375.070» : Sec := ⟨"/us/or/code/t375/s375.070", .repealed, []⟩
noncomputable def «s375.080» : Sec := ⟨"/us/or/code/t375/s375.080", .repealed, []⟩
noncomputable def «s375.090» : Sec := ⟨"/us/or/code/t375/s375.090", .repealed, []⟩
noncomputable def «s375.990» : Sec := ⟨"/us/or/code/t375/s375.990", .repealed, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s375.010», «s375.020», «s375.030», «s375.040», «s375.050», «s375.060», «s375.070», «s375.080», «s375.090», «s375.990»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t375/s375.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩, ⟨"050", ["050"]⟩, ⟨"060", ["060"]⟩, ⟨"070", ["070"]⟩, ⟨"080", ["080"]⟩, ⟨"090", ["090"]⟩, ⟨"990", ["990"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T375
