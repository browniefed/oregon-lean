import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T64
open UsLaw

noncomputable def «s64.010» : Sec := ⟨"/us/or/code/t64/s64.010", .repealed, []⟩
noncomputable def «s64.020» : Sec := ⟨"/us/or/code/t64/s64.020", .repealed, []⟩
noncomputable def «s64.030» : Sec := ⟨"/us/or/code/t64/s64.030", .repealed, []⟩
noncomputable def «s64.040» : Sec := ⟨"/us/or/code/t64/s64.040", .repealed, []⟩
noncomputable def «s64.050» : Sec := ⟨"/us/or/code/t64/s64.050", .repealed, []⟩
noncomputable def «s64.060» : Sec := ⟨"/us/or/code/t64/s64.060", .renumbered, []⟩
noncomputable def «s64.070» : Sec := ⟨"/us/or/code/t64/s64.070", .repealed, []⟩
noncomputable def «s64.080» : Sec := ⟨"/us/or/code/t64/s64.080", .repealed, []⟩
noncomputable def «s64.090» : Sec := ⟨"/us/or/code/t64/s64.090", .repealed, []⟩
noncomputable def «s64.100» : Sec := ⟨"/us/or/code/t64/s64.100", .repealed, []⟩
noncomputable def «s64.210» : Sec := ⟨"/us/or/code/t64/s64.210", .repealed, []⟩
noncomputable def «s64.220» : Sec := ⟨"/us/or/code/t64/s64.220", .repealed, []⟩
noncomputable def «s64.230» : Sec := ⟨"/us/or/code/t64/s64.230", .repealed, []⟩
noncomputable def «s64.240» : Sec := ⟨"/us/or/code/t64/s64.240", .repealed, []⟩
noncomputable def «s64.250» : Sec := ⟨"/us/or/code/t64/s64.250", .repealed, []⟩
noncomputable def «s64.260» : Sec := ⟨"/us/or/code/t64/s64.260", .repealed, []⟩
noncomputable def «s64.270» : Sec := ⟨"/us/or/code/t64/s64.270", .repealed, []⟩
noncomputable def «s64.280» : Sec := ⟨"/us/or/code/t64/s64.280", .repealed, []⟩
noncomputable def «s64.290» : Sec := ⟨"/us/or/code/t64/s64.290", .repealed, []⟩
noncomputable def «s64.300» : Sec := ⟨"/us/or/code/t64/s64.300", .repealed, []⟩
noncomputable def «s64.310» : Sec := ⟨"/us/or/code/t64/s64.310", .repealed, []⟩
noncomputable def «s64.320» : Sec := ⟨"/us/or/code/t64/s64.320", .repealed, []⟩
noncomputable def «s64.330» : Sec := ⟨"/us/or/code/t64/s64.330", .repealed, []⟩
noncomputable def «s64.340» : Sec := ⟨"/us/or/code/t64/s64.340", .repealed, []⟩
noncomputable def «s64.410» : Sec := ⟨"/us/or/code/t64/s64.410", .repealed, []⟩
noncomputable def «s64.420» : Sec := ⟨"/us/or/code/t64/s64.420", .repealed, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s64.010», «s64.020», «s64.030», «s64.040», «s64.050», «s64.060», «s64.070», «s64.080», «s64.090», «s64.100», «s64.210», «s64.220», «s64.230», «s64.240», «s64.250», «s64.260», «s64.270», «s64.280», «s64.290», «s64.300», «s64.310», «s64.320», «s64.330», «s64.340», «s64.410», «s64.420»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t64/s64.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩, ⟨"050", ["050"]⟩, ⟨"060", ["060"]⟩, ⟨"070", ["070"]⟩, ⟨"080", ["080"]⟩, ⟨"090", ["090"]⟩, ⟨"100", ["100"]⟩, ⟨"210", ["210"]⟩, ⟨"220", ["220"]⟩, ⟨"230", ["230"]⟩, ⟨"240", ["240"]⟩, ⟨"250", ["250"]⟩, ⟨"260", ["260"]⟩, ⟨"270", ["270"]⟩, ⟨"280", ["280"]⟩, ⟨"290", ["290"]⟩, ⟨"300", ["300"]⟩, ⟨"310", ["310"]⟩, ⟨"320", ["320"]⟩, ⟨"330", ["330"]⟩, ⟨"340", ["340"]⟩, ⟨"410", ["410"]⟩, ⟨"420", ["420"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T64
