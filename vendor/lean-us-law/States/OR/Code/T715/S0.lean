import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T715
open UsLaw

noncomputable def «s715.010» : Sec := ⟨"/us/or/code/t715/s715.010", .repealed, []⟩
noncomputable def «s715.012» : Sec := ⟨"/us/or/code/t715/s715.012", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s715.015» : Sec := ⟨"/us/or/code/t715/s715.015", .repealed, []⟩
noncomputable def «s715.017» : Sec := ⟨"/us/or/code/t715/s715.017", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s715.019» : Sec := ⟨"/us/or/code/t715/s715.019", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩
noncomputable def «s715.020» : Sec := ⟨"/us/or/code/t715/s715.020", .repealed, []⟩
noncomputable def «s715.025» : Sec := ⟨"/us/or/code/t715/s715.025", .repealed, []⟩
noncomputable def «s715.030» : Sec := ⟨"/us/or/code/t715/s715.030", .repealed, []⟩
noncomputable def «s715.035» : Sec := ⟨"/us/or/code/t715/s715.035", .repealed, []⟩
noncomputable def «s715.040» : Sec := ⟨"/us/or/code/t715/s715.040", .repealed, []⟩
noncomputable def «s715.045» : Sec := ⟨"/us/or/code/t715/s715.045", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s715.050» : Sec := ⟨"/us/or/code/t715/s715.050", .repealed, []⟩
noncomputable def «s715.055» : Sec := ⟨"/us/or/code/t715/s715.055", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s715.065» : Sec := ⟨"/us/or/code/t715/s715.065", .repealed, []⟩
noncomputable def «s715.070» : Sec := ⟨"/us/or/code/t715/s715.070", .repealed, []⟩
noncomputable def «s715.075» : Sec := ⟨"/us/or/code/t715/s715.075", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)]⟩
noncomputable def «s715.090» : Sec := ⟨"/us/or/code/t715/s715.090", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s715.100» : Sec := ⟨"/us/or/code/t715/s715.100", .repealed, []⟩
noncomputable def «s715.910» : Sec := ⟨"/us/or/code/t715/s715.910", .repealed, []⟩
noncomputable def «s715.990» : Sec := ⟨"/us/or/code/t715/s715.990", .repealed, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s715.010», «s715.012», «s715.015», «s715.017», «s715.019», «s715.020», «s715.025», «s715.030», «s715.035», «s715.040», «s715.045», «s715.050», «s715.055», «s715.065», «s715.070», «s715.075», «s715.090», «s715.100», «s715.910», «s715.990»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t715/s715.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"012", ["012"]⟩, ⟨"015", ["015"]⟩, ⟨"017", ["017"]⟩, ⟨"019", ["019"]⟩, ⟨"020", ["020"]⟩, ⟨"025", ["025"]⟩, ⟨"030", ["030"]⟩, ⟨"035", ["035"]⟩, ⟨"040", ["040"]⟩, ⟨"045", ["045"]⟩, ⟨"050", ["050"]⟩, ⟨"055", ["055"]⟩, ⟨"065", ["065"]⟩, ⟨"070", ["070"]⟩, ⟨"075", ["075"]⟩, ⟨"090", ["090"]⟩, ⟨"100", ["100"]⟩, ⟨"910", ["910"]⟩, ⟨"990", ["990"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T715
