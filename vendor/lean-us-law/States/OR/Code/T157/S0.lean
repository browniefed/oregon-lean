import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T157
open UsLaw

noncomputable def «s157.005» : Sec := ⟨"/us/or/code/t157/s157.005", .repealed, []⟩
noncomputable def «s157.010» : Sec := ⟨"/us/or/code/t157/s157.010", .repealed, []⟩
noncomputable def «s157.020» : Sec := ⟨"/us/or/code/t157/s157.020", .repealed, []⟩
noncomputable def «s157.030» : Sec := ⟨"/us/or/code/t157/s157.030", .repealed, []⟩
noncomputable def «s157.040» : Sec := ⟨"/us/or/code/t157/s157.040", .repealed, []⟩
noncomputable def «s157.050» : Sec := ⟨"/us/or/code/t157/s157.050", .repealed, []⟩
noncomputable def «s157.060» : Sec := ⟨"/us/or/code/t157/s157.060", .repealed, []⟩
noncomputable def «s157.065» : Sec := ⟨"/us/or/code/t157/s157.065", .repealed, []⟩
noncomputable def «s157.070» : Sec := ⟨"/us/or/code/t157/s157.070", .repealed, []⟩
noncomputable def «s157.080» : Sec := ⟨"/us/or/code/t157/s157.080", .repealed, []⟩
noncomputable def «s157.081» : Sec := ⟨"/us/or/code/t157/s157.081", .renumbered, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s157.005», «s157.010», «s157.020», «s157.030», «s157.040», «s157.050», «s157.060», «s157.065», «s157.070», «s157.080», «s157.081»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t157/s157.", "", "", secs,
  [⟨"005", ["005"]⟩, ⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩, ⟨"050", ["050"]⟩, ⟨"060", ["060"]⟩, ⟨"065", ["065"]⟩, ⟨"070", ["070"]⟩, ⟨"080", ["080"]⟩, ⟨"081", ["081"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T157
