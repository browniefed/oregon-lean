import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T318
open UsLaw

noncomputable def «s318.010» : Sec := ⟨"/us/or/code/t318/s318.010", .inForce, []⟩
noncomputable def «s318.020» : Sec := ⟨"/us/or/code/t318/s318.020", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce)]⟩
noncomputable def «s318.030» : Sec := ⟨"/us/or/code/t318/s318.030", .repealed, []⟩
noncomputable def «s318.031» : Sec := ⟨"/us/or/code/t318/s318.031", .inForce, []⟩
noncomputable def «s318.040» : Sec := ⟨"/us/or/code/t318/s318.040", .inForce, []⟩
noncomputable def «s318.044» : Sec := ⟨"/us/or/code/t318/s318.044", .repealed, []⟩
noncomputable def «s318.046» : Sec := ⟨"/us/or/code/t318/s318.046", .repealed, []⟩
noncomputable def «s318.048» : Sec := ⟨"/us/or/code/t318/s318.048", .repealed, []⟩
noncomputable def «s318.050» : Sec := ⟨"/us/or/code/t318/s318.050", .repealed, []⟩
noncomputable def «s318.060» : Sec := ⟨"/us/or/code/t318/s318.060", .inForce, []⟩
noncomputable def «s318.070» : Sec := ⟨"/us/or/code/t318/s318.070", .inForce, []⟩
noncomputable def «s318.074» : Sec := ⟨"/us/or/code/t318/s318.074", .inForce, [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce)]⟩
noncomputable def «s318.080» : Sec := ⟨"/us/or/code/t318/s318.080", .repealed, []⟩
noncomputable def «s318.085» : Sec := ⟨"/us/or/code/t318/s318.085", .repealed, []⟩
noncomputable def «s318.090» : Sec := ⟨"/us/or/code/t318/s318.090", .repealed, []⟩
noncomputable def «s318.100» : Sec := ⟨"/us/or/code/t318/s318.100", .repealed, []⟩
noncomputable def «s318.102» : Sec := ⟨"/us/or/code/t318/s318.102", .repealed, []⟩
noncomputable def «s318.104» : Sec := ⟨"/us/or/code/t318/s318.104", .repealed, []⟩
noncomputable def «s318.106» : Sec := ⟨"/us/or/code/t318/s318.106", .inForce, []⟩
noncomputable def «s318.110» : Sec := ⟨"/us/or/code/t318/s318.110", .repealed, []⟩
noncomputable def «s318.130» : Sec := ⟨"/us/or/code/t318/s318.130", .inForce, []⟩
noncomputable def «s318.160» : Sec := ⟨"/us/or/code/t318/s318.160", .repealed, []⟩
noncomputable def «s318.170» : Sec := ⟨"/us/or/code/t318/s318.170", .repealed, []⟩
noncomputable def «s318.175» : Sec := ⟨"/us/or/code/t318/s318.175", .repealed, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s318.010», «s318.020», «s318.030», «s318.031», «s318.040», «s318.044», «s318.046», «s318.048», «s318.050», «s318.060», «s318.070», «s318.074», «s318.080», «s318.085», «s318.090», «s318.100», «s318.102», «s318.104», «s318.106», «s318.110», «s318.130», «s318.160», «s318.170», «s318.175»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t318/s318.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"031", ["031"]⟩, ⟨"040", ["040"]⟩, ⟨"044", ["044"]⟩, ⟨"046", ["046"]⟩, ⟨"048", ["048"]⟩, ⟨"050", ["050"]⟩, ⟨"060", ["060"]⟩, ⟨"070", ["070"]⟩, ⟨"074", ["074"]⟩, ⟨"080", ["080"]⟩, ⟨"085", ["085"]⟩, ⟨"090", ["090"]⟩, ⟨"100", ["100"]⟩, ⟨"102", ["102"]⟩, ⟨"104", ["104"]⟩, ⟨"106", ["106"]⟩, ⟨"110", ["110"]⟩, ⟨"130", ["130"]⟩, ⟨"160", ["160"]⟩, ⟨"170", ["170"]⟩, ⟨"175", ["175"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T318
