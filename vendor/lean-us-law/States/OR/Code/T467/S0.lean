import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T467
open UsLaw

noncomputable def «s467.010» : Sec := ⟨"/us/or/code/t467/s467.010", .inForce, []⟩
noncomputable def «s467.020» : Sec := ⟨"/us/or/code/t467/s467.020", .inForce, []⟩
noncomputable def «s467.030» : Sec := ⟨"/us/or/code/t467/s467.030", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
noncomputable def «s467.035» : Sec := ⟨"/us/or/code/t467/s467.035", .inForce, [("1", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("2/c", .inForce)]⟩
noncomputable def «s467.040» : Sec := ⟨"/us/or/code/t467/s467.040", .inForce, []⟩
noncomputable def «s467.050» : Sec := ⟨"/us/or/code/t467/s467.050", .inForce, []⟩
noncomputable def «s467.060» : Sec := ⟨"/us/or/code/t467/s467.060", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("1/d", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("4/a", .inForce), ("4/b", .inForce), ("4/c", .inForce), ("4/d", .inForce), ("5", .inForce)]⟩
noncomputable def «s467.100» : Sec := ⟨"/us/or/code/t467/s467.100", .inForce, [("1", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("3", .inForce), ("4", .inForce)]⟩
noncomputable def «s467.120» : Sec := ⟨"/us/or/code/t467/s467.120", .inForce, [("1", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/a", .inForce), ("3/a/A", .inForce), ("3/a/B", .inForce), ("3/b", .inForce)]⟩
noncomputable def «s467.130» : Sec := ⟨"/us/or/code/t467/s467.130", .repealed, []⟩
noncomputable def «s467.131» : Sec := ⟨"/us/or/code/t467/s467.131", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s467.132» : Sec := ⟨"/us/or/code/t467/s467.132", .repealed, []⟩
noncomputable def «s467.133» : Sec := ⟨"/us/or/code/t467/s467.133", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s467.135» : Sec := ⟨"/us/or/code/t467/s467.135", .repealed, []⟩
noncomputable def «s467.136» : Sec := ⟨"/us/or/code/t467/s467.136", .inForce, []⟩
noncomputable def «s467.137» : Sec := ⟨"/us/or/code/t467/s467.137", .repealed, []⟩
noncomputable def «s467.138» : Sec := ⟨"/us/or/code/t467/s467.138", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s467.990» : Sec := ⟨"/us/or/code/t467/s467.990", .inForce, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s467.010», «s467.020», «s467.030», «s467.035», «s467.040», «s467.050», «s467.060», «s467.100», «s467.120», «s467.130», «s467.131», «s467.132», «s467.133», «s467.135», «s467.136», «s467.137», «s467.138», «s467.990»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t467/s467.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"035", ["035"]⟩, ⟨"040", ["040"]⟩, ⟨"050", ["050"]⟩, ⟨"060", ["060"]⟩, ⟨"100", ["100"]⟩, ⟨"120", ["120"]⟩, ⟨"130", ["130"]⟩, ⟨"131", ["131"]⟩, ⟨"132", ["132"]⟩, ⟨"133", ["133"]⟩, ⟨"135", ["135"]⟩, ⟨"136", ["136"]⟩, ⟨"137", ["137"]⟩, ⟨"138", ["138"]⟩, ⟨"990", ["990"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T467
