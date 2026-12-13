import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T189
open UsLaw

noncomputable def «s189.010» : Sec := ⟨"/us/or/code/t189/s189.010", .repealed, []⟩
noncomputable def «s189.020» : Sec := ⟨"/us/or/code/t189/s189.020", .repealed, []⟩
noncomputable def «s189.030» : Sec := ⟨"/us/or/code/t189/s189.030", .repealed, []⟩
noncomputable def «s189.040» : Sec := ⟨"/us/or/code/t189/s189.040", .repealed, []⟩
noncomputable def «s189.050» : Sec := ⟨"/us/or/code/t189/s189.050", .repealed, []⟩
noncomputable def «s189.060» : Sec := ⟨"/us/or/code/t189/s189.060", .repealed, []⟩
noncomputable def «s189.070» : Sec := ⟨"/us/or/code/t189/s189.070", .repealed, []⟩
noncomputable def «s189.080» : Sec := ⟨"/us/or/code/t189/s189.080", .repealed, []⟩
noncomputable def «s189.090» : Sec := ⟨"/us/or/code/t189/s189.090", .repealed, []⟩
noncomputable def «s189.100» : Sec := ⟨"/us/or/code/t189/s189.100", .renumbered, []⟩
noncomputable def «s189.110» : Sec := ⟨"/us/or/code/t189/s189.110", .renumbered, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s189.010», «s189.020», «s189.030», «s189.040», «s189.050», «s189.060», «s189.070», «s189.080», «s189.090», «s189.100», «s189.110»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t189/s189.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩, ⟨"050", ["050"]⟩, ⟨"060", ["060"]⟩, ⟨"070", ["070"]⟩, ⟨"080", ["080"]⟩, ⟨"090", ["090"]⟩, ⟨"100", ["100"]⟩, ⟨"110", ["110"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T189
