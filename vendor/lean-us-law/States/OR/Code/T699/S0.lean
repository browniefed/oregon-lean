import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T699
open UsLaw

noncomputable def «s699.005» : Sec := ⟨"/us/or/code/t699/s699.005", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("4/a", .inForce), ("4/b", .inForce)]⟩
noncomputable def «s699.008» : Sec := ⟨"/us/or/code/t699/s699.008", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s699.010» : Sec := ⟨"/us/or/code/t699/s699.010", .inForce, []⟩
noncomputable def «s699.020» : Sec := ⟨"/us/or/code/t699/s699.020", .inForce, []⟩
noncomputable def «s699.030» : Sec := ⟨"/us/or/code/t699/s699.030", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s699.040» : Sec := ⟨"/us/or/code/t699/s699.040", .inForce, []⟩
noncomputable def «s699.050» : Sec := ⟨"/us/or/code/t699/s699.050", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s699.055» : Sec := ⟨"/us/or/code/t699/s699.055", .inForce, []⟩
noncomputable def «s699.060» : Sec := ⟨"/us/or/code/t699/s699.060", .inForce, []⟩
noncomputable def «s699.070» : Sec := ⟨"/us/or/code/t699/s699.070", .repealed, []⟩
noncomputable def «s699.990» : Sec := ⟨"/us/or/code/t699/s699.990", .repealed, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s699.005», «s699.008», «s699.010», «s699.020», «s699.030», «s699.040», «s699.050», «s699.055», «s699.060», «s699.070», «s699.990»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t699/s699.", "", "", secs,
  [⟨"005", ["005"]⟩, ⟨"008", ["008"]⟩, ⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩, ⟨"050", ["050"]⟩, ⟨"055", ["055"]⟩, ⟨"060", ["060"]⟩, ⟨"070", ["070"]⟩, ⟨"990", ["990"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T699
