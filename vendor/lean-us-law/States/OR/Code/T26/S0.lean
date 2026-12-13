import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T26
open UsLaw

noncomputable def «s26.010» : Sec := ⟨"/us/or/code/t26/s26.010", .repealed, []⟩
noncomputable def «s26.020» : Sec := ⟨"/us/or/code/t26/s26.020", .repealed, []⟩
noncomputable def «s26.030» : Sec := ⟨"/us/or/code/t26/s26.030", .repealed, []⟩
noncomputable def «s26.040» : Sec := ⟨"/us/or/code/t26/s26.040", .repealed, []⟩
noncomputable def «s26.110» : Sec := ⟨"/us/or/code/t26/s26.110", .repealed, []⟩
noncomputable def «s26.120» : Sec := ⟨"/us/or/code/t26/s26.120", .repealed, []⟩
noncomputable def «s26.130» : Sec := ⟨"/us/or/code/t26/s26.130", .repealed, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s26.010», «s26.020», «s26.030», «s26.040», «s26.110», «s26.120», «s26.130»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t26/s26.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩, ⟨"110", ["110"]⟩, ⟨"120", ["120"]⟩, ⟨"130", ["130"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T26
