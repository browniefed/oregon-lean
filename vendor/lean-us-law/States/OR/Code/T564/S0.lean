import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T564
open UsLaw

noncomputable def «s564.010» : Sec := ⟨"/us/or/code/t564/s564.010", .inForce, []⟩
noncomputable def «s564.020» : Sec := ⟨"/us/or/code/t564/s564.020", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/a", .inForce), ("3/b", .inForce), ("3/c", .inForce), ("3/d", .inForce), ("3/e", .inForce), ("3/f", .inForce), ("3/g", .inForce), ("3/h", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)]⟩
noncomputable def «s564.030» : Sec := ⟨"/us/or/code/t564/s564.030", .inForce, []⟩
noncomputable def «s564.040» : Sec := ⟨"/us/or/code/t564/s564.040", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s564.100» : Sec := ⟨"/us/or/code/t564/s564.100", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/a", .inForce), ("3/b", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("7/a", .inForce), ("7/b", .inForce)]⟩
noncomputable def «s564.105» : Sec := ⟨"/us/or/code/t564/s564.105", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)]⟩
noncomputable def «s564.110» : Sec := ⟨"/us/or/code/t564/s564.110", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/a", .inForce), ("3/b", .inForce), ("3/c", .inForce), ("4", .inForce), ("5", .inForce), ("5/a", .inForce), ("5/b", .inForce), ("5/c", .inForce), ("5/d", .inForce), ("5/e", .inForce), ("6", .inForce), ("6/a", .inForce), ("6/b", .inForce), ("6/c", .inForce), ("7", .inForce), ("7/a", .inForce), ("7/b", .inForce), ("7/c", .inForce)]⟩
noncomputable def «s564.115» : Sec := ⟨"/us/or/code/t564/s564.115", .inForce, [("1", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("3", .inForce), ("4", .inForce), ("4/a", .inForce), ("4/b", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)]⟩
noncomputable def «s564.120» : Sec := ⟨"/us/or/code/t564/s564.120", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s564.125» : Sec := ⟨"/us/or/code/t564/s564.125", .inForce, []⟩
noncomputable def «s564.130» : Sec := ⟨"/us/or/code/t564/s564.130", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s564.135» : Sec := ⟨"/us/or/code/t564/s564.135", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
noncomputable def «s564.910» : Sec := ⟨"/us/or/code/t564/s564.910", .repealed, []⟩
noncomputable def «s564.990» : Sec := ⟨"/us/or/code/t564/s564.990", .repealed, []⟩
noncomputable def «s564.991» : Sec := ⟨"/us/or/code/t564/s564.991", .inForce, []⟩
noncomputable def «s564.994» : Sec := ⟨"/us/or/code/t564/s564.994", .inForce, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s564.010», «s564.020», «s564.030», «s564.040», «s564.100», «s564.105», «s564.110», «s564.115», «s564.120», «s564.125», «s564.130», «s564.135», «s564.910», «s564.990», «s564.991», «s564.994»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t564/s564.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩, ⟨"100", ["100"]⟩, ⟨"105", ["105"]⟩, ⟨"110", ["110"]⟩, ⟨"115", ["115"]⟩, ⟨"120", ["120"]⟩, ⟨"125", ["125"]⟩, ⟨"130", ["130"]⟩, ⟨"135", ["135"]⟩, ⟨"910", ["910"]⟩, ⟨"990", ["990"]⟩, ⟨"991", ["991"]⟩, ⟨"994", ["994"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T564
