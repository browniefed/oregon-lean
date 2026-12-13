import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T324
open UsLaw

noncomputable def «s324.050» : Sec := ⟨"/us/or/code/t324/s324.050", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce)]⟩
noncomputable def «s324.070» : Sec := ⟨"/us/or/code/t324/s324.070", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s324.080» : Sec := ⟨"/us/or/code/t324/s324.080", .inForce, []⟩
noncomputable def «s324.090» : Sec := ⟨"/us/or/code/t324/s324.090", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s324.110» : Sec := ⟨"/us/or/code/t324/s324.110", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
noncomputable def «s324.120» : Sec := ⟨"/us/or/code/t324/s324.120", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("1/d", .inForce), ("1/e", .inForce), ("1/f", .inForce), ("2", .inForce)]⟩
noncomputable def «s324.130» : Sec := ⟨"/us/or/code/t324/s324.130", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("1/d", .inForce), ("2", .inForce)]⟩
noncomputable def «s324.140» : Sec := ⟨"/us/or/code/t324/s324.140", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s324.170» : Sec := ⟨"/us/or/code/t324/s324.170", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s324.180» : Sec := ⟨"/us/or/code/t324/s324.180", .inForce, []⟩
noncomputable def «s324.190» : Sec := ⟨"/us/or/code/t324/s324.190", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
noncomputable def «s324.200» : Sec := ⟨"/us/or/code/t324/s324.200", .inForce, [("1", .inForce), ("2", .inForce), ("2/a", .inForce), ("2/b", .inForce), ("2/c", .inForce), ("2/d", .inForce)]⟩
noncomputable def «s324.210» : Sec := ⟨"/us/or/code/t324/s324.210", .inForce, []⟩
noncomputable def «s324.240» : Sec := ⟨"/us/or/code/t324/s324.240", .inForce, []⟩
noncomputable def «s324.310» : Sec := ⟨"/us/or/code/t324/s324.310", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
noncomputable def «s324.320» : Sec := ⟨"/us/or/code/t324/s324.320", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩
noncomputable def «s324.340» : Sec := ⟨"/us/or/code/t324/s324.340", .inForce, [("1", .inForce), ("2", .inForce)]⟩
noncomputable def «s324.410» : Sec := ⟨"/us/or/code/t324/s324.410", .inForce, [("1", .inForce), ("1/a", .inForce), ("1/b", .inForce), ("1/c", .inForce), ("2", .inForce)]⟩
noncomputable def «s324.510» : Sec := ⟨"/us/or/code/t324/s324.510", .inForce, []⟩
noncomputable def «s324.520» : Sec := ⟨"/us/or/code/t324/s324.520", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)]⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s324.050», «s324.070», «s324.080», «s324.090», «s324.110», «s324.120», «s324.130», «s324.140», «s324.170», «s324.180», «s324.190», «s324.200», «s324.210», «s324.240», «s324.310», «s324.320», «s324.340», «s324.410», «s324.510», «s324.520»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t324/s324.", "", "", secs,
  [⟨"050", ["050"]⟩, ⟨"070", ["070"]⟩, ⟨"080", ["080"]⟩, ⟨"090", ["090"]⟩, ⟨"110", ["110"]⟩, ⟨"120", ["120"]⟩, ⟨"130", ["130"]⟩, ⟨"140", ["140"]⟩, ⟨"170", ["170"]⟩, ⟨"180", ["180"]⟩, ⟨"190", ["190"]⟩, ⟨"200", ["200"]⟩, ⟨"210", ["210"]⟩, ⟨"240", ["240"]⟩, ⟨"310", ["310"]⟩, ⟨"320", ["320"]⟩, ⟨"340", ["340"]⟩, ⟨"410", ["410"]⟩, ⟨"510", ["510"]⟩, ⟨"520", ["520"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T324
