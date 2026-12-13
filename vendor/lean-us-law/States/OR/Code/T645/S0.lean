import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T645
open UsLaw

noncomputable def «s645.005» : Sec := ⟨"/us/or/code/t645/s645.005", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/a", .inForce), ("3/b", .inForce), ("4", .inForce), ("5", .inForce), ("5/a", .inForce), ("5/b", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce), ("11", .inForce)]⟩
noncomputable def «s645.010» : Sec := ⟨"/us/or/code/t645/s645.010", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s645.015» : Sec := ⟨"/us/or/code/t645/s645.015", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("1/d", .inForce), ("1/e", .inForce), ("1/f", .inForce), ("2", .inForce)]⟩
noncomputable def «s645.020» : Sec := ⟨"/us/or/code/t645/s645.020", .inForce, [("1", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/a/A", .inForce), ("2/a/B", .inForce), ("2/a/C", .inForce), ("2/a/D", .inForce), ("2/b", .inForce), ("3", .inForce)]⟩
noncomputable def «s645.025» : Sec := ⟨"/us/or/code/t645/s645.025", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce)]⟩
noncomputable def «s645.030» : Sec := ⟨"/us/or/code/t645/s645.030", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/a/A", .inForce), ("2/a/B", .inForce), ("2/b", .inForce)]⟩
noncomputable def «s645.035» : Sec := ⟨"/us/or/code/t645/s645.035", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("2", .inForce)]⟩
noncomputable def «s645.040» : Sec := ⟨"/us/or/code/t645/s645.040", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("1/d", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s645.200» : Sec := ⟨"/us/or/code/t645/s645.200", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
noncomputable def «s645.205» : Sec := ⟨"/us/or/code/t645/s645.205", .inForce, [("1", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("3", .inForce)]⟩
noncomputable def «s645.210» : Sec := ⟨"/us/or/code/t645/s645.210", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s645.215» : Sec := ⟨"/us/or/code/t645/s645.215", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s645.220» : Sec := ⟨"/us/or/code/t645/s645.220", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s645.225» : Sec := ⟨"/us/or/code/t645/s645.225", .inForce, [("1", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("3", .inForce)]⟩
noncomputable def «s645.230» : Sec := ⟨"/us/or/code/t645/s645.230", .inForce, []⟩
noncomputable def «s645.300» : Sec := ⟨"/us/or/code/t645/s645.300", .inForce, []⟩
noncomputable def «s645.305» : Sec := ⟨"/us/or/code/t645/s645.305", .inForce, []⟩
noncomputable def «s645.310» : Sec := ⟨"/us/or/code/t645/s645.310", .inForce, []⟩
noncomputable def «s645.315» : Sec := ⟨"/us/or/code/t645/s645.315", .inForce, []⟩
noncomputable def «s645.320» : Sec := ⟨"/us/or/code/t645/s645.320", .inForce, []⟩
noncomputable def «s645.950» : Sec := ⟨"/us/or/code/t645/s645.950", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s645.990» : Sec := ⟨"/us/or/code/t645/s645.990", .inForce, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s645.005», «s645.010», «s645.015», «s645.020», «s645.025», «s645.030», «s645.035», «s645.040», «s645.200», «s645.205», «s645.210», «s645.215», «s645.220», «s645.225», «s645.230», «s645.300», «s645.305», «s645.310», «s645.315», «s645.320», «s645.950», «s645.990»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t645/s645.", "", "", secs,
  [⟨"005", ["005"]⟩, ⟨"010", ["010"]⟩, ⟨"015", ["015"]⟩, ⟨"020", ["020"]⟩, ⟨"025", ["025"]⟩, ⟨"030", ["030"]⟩, ⟨"035", ["035"]⟩, ⟨"040", ["040"]⟩, ⟨"200", ["200"]⟩, ⟨"205", ["205"]⟩, ⟨"210", ["210"]⟩, ⟨"215", ["215"]⟩, ⟨"220", ["220"]⟩, ⟨"225", ["225"]⟩, ⟨"230", ["230"]⟩, ⟨"300", ["300"]⟩, ⟨"305", ["305"]⟩, ⟨"310", ["310"]⟩, ⟨"315", ["315"]⟩, ⟨"320", ["320"]⟩, ⟨"950", ["950"]⟩, ⟨"990", ["990"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T645
