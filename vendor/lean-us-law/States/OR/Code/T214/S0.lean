import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T214
open UsLaw

noncomputable def «s214.010» : Sec := ⟨"/us/or/code/t214/s214.010", .renumbered, []⟩
noncomputable def «s214.020» : Sec := ⟨"/us/or/code/t214/s214.020", .renumbered, []⟩
noncomputable def «s214.030» : Sec := ⟨"/us/or/code/t214/s214.030", .renumbered, []⟩
noncomputable def «s214.040» : Sec := ⟨"/us/or/code/t214/s214.040", .renumbered, []⟩
noncomputable def «s214.510» : Sec := ⟨"/us/or/code/t214/s214.510", .repealed, []⟩
noncomputable def «s214.520» : Sec := ⟨"/us/or/code/t214/s214.520", .repealed, []⟩
noncomputable def «s214.530» : Sec := ⟨"/us/or/code/t214/s214.530", .repealed, []⟩
noncomputable def «s214.610» : Sec := ⟨"/us/or/code/t214/s214.610", .repealed, []⟩
noncomputable def «s214.910» : Sec := ⟨"/us/or/code/t214/s214.910", .repealed, []⟩
noncomputable def «s214.920» : Sec := ⟨"/us/or/code/t214/s214.920", .repealed, []⟩
noncomputable def «s214.930» : Sec := ⟨"/us/or/code/t214/s214.930", .repealed, []⟩
noncomputable def «s214.940» : Sec := ⟨"/us/or/code/t214/s214.940", .repealed, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s214.010», «s214.020», «s214.030», «s214.040», «s214.510», «s214.520», «s214.530», «s214.610», «s214.910», «s214.920», «s214.930», «s214.940»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t214/s214.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩, ⟨"510", ["510"]⟩, ⟨"520", ["520"]⟩, ⟨"530", ["530"]⟩, ⟨"610", ["610"]⟩, ⟨"910", ["910"]⟩, ⟨"920", ["920"]⟩, ⟨"930", ["930"]⟩, ⟨"940", ["940"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T214
