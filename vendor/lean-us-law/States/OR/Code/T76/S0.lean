import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T76
open UsLaw

noncomputable def «s76.1010» : Sec := ⟨"/us/or/code/t76/s76.1010", .repealed, []⟩
noncomputable def «s76.1020» : Sec := ⟨"/us/or/code/t76/s76.1020", .repealed, []⟩
noncomputable def «s76.1030» : Sec := ⟨"/us/or/code/t76/s76.1030", .repealed, []⟩
noncomputable def «s76.1040» : Sec := ⟨"/us/or/code/t76/s76.1040", .repealed, []⟩
noncomputable def «s76.1050» : Sec := ⟨"/us/or/code/t76/s76.1050", .repealed, []⟩
noncomputable def «s76.1070» : Sec := ⟨"/us/or/code/t76/s76.1070", .repealed, []⟩
noncomputable def «s76.1080» : Sec := ⟨"/us/or/code/t76/s76.1080", .repealed, []⟩
noncomputable def «s76.1090» : Sec := ⟨"/us/or/code/t76/s76.1090", .repealed, []⟩
noncomputable def «s76.1100» : Sec := ⟨"/us/or/code/t76/s76.1100", .repealed, []⟩
noncomputable def «s76.1110» : Sec := ⟨"/us/or/code/t76/s76.1110", .repealed, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s76.1010», «s76.1020», «s76.1030», «s76.1040», «s76.1050», «s76.1070», «s76.1080», «s76.1090», «s76.1100», «s76.1110»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t76/s76.", "", "", secs,
  [⟨"1010", ["1010"]⟩, ⟨"1020", ["1020"]⟩, ⟨"1030", ["1030"]⟩, ⟨"1040", ["1040"]⟩, ⟨"1050", ["1050"]⟩, ⟨"1070", ["1070"]⟩, ⟨"1080", ["1080"]⟩, ⟨"1090", ["1090"]⟩, ⟨"1100", ["1100"]⟩, ⟨"1110", ["1110"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T76
