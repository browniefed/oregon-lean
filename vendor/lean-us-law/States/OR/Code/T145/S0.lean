import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T145
open UsLaw

noncomputable def «s145.010» : Sec := ⟨"/us/or/code/t145/s145.010", .repealed, []⟩
noncomputable def «s145.020» : Sec := ⟨"/us/or/code/t145/s145.020", .renumbered, []⟩
noncomputable def «s145.030» : Sec := ⟨"/us/or/code/t145/s145.030", .repealed, []⟩
noncomputable def «s145.060» : Sec := ⟨"/us/or/code/t145/s145.060", .renumbered, []⟩
noncomputable def «s145.110» : Sec := ⟨"/us/or/code/t145/s145.110", .repealed, []⟩
noncomputable def «s145.260» : Sec := ⟨"/us/or/code/t145/s145.260", .repealed, []⟩
noncomputable def «s145.270» : Sec := ⟨"/us/or/code/t145/s145.270", .repealed, []⟩
noncomputable def «s145.610» : Sec := ⟨"/us/or/code/t145/s145.610", .renumbered, []⟩
noncomputable def «s145.620» : Sec := ⟨"/us/or/code/t145/s145.620", .renumbered, []⟩
noncomputable def «s145.630» : Sec := ⟨"/us/or/code/t145/s145.630", .renumbered, []⟩
noncomputable def «s145.640» : Sec := ⟨"/us/or/code/t145/s145.640", .renumbered, []⟩
noncomputable def «s145.990» : Sec := ⟨"/us/or/code/t145/s145.990", .renumbered, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s145.010», «s145.020», «s145.030», «s145.060», «s145.110», «s145.260», «s145.270», «s145.610», «s145.620», «s145.630», «s145.640», «s145.990»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t145/s145.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"060", ["060"]⟩, ⟨"110", ["110"]⟩, ⟨"260", ["260"]⟩, ⟨"270", ["270"]⟩, ⟨"610", ["610"]⟩, ⟨"620", ["620"]⟩, ⟨"630", ["630"]⟩, ⟨"640", ["640"]⟩, ⟨"990", ["990"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T145
