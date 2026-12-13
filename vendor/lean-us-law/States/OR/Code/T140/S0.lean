import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T140
open UsLaw

noncomputable def «s140.020» : Sec := ⟨"/us/or/code/t140/s140.020", .repealed, []⟩
noncomputable def «s140.030» : Sec := ⟨"/us/or/code/t140/s140.030", .repealed, []⟩
noncomputable def «s140.040» : Sec := ⟨"/us/or/code/t140/s140.040", .repealed, []⟩
noncomputable def «s140.070» : Sec := ⟨"/us/or/code/t140/s140.070", .repealed, []⟩
noncomputable def «s140.620» : Sec := ⟨"/us/or/code/t140/s140.620", .repealed, []⟩
noncomputable def «s140.630» : Sec := ⟨"/us/or/code/t140/s140.630", .repealed, []⟩
noncomputable def «s140.710» : Sec := ⟨"/us/or/code/t140/s140.710", .repealed, []⟩
noncomputable def «s140.720» : Sec := ⟨"/us/or/code/t140/s140.720", .repealed, []⟩
noncomputable def «s140.730» : Sec := ⟨"/us/or/code/t140/s140.730", .repealed, []⟩
noncomputable def «s140.740» : Sec := ⟨"/us/or/code/t140/s140.740", .repealed, []⟩
noncomputable def «s140.750» : Sec := ⟨"/us/or/code/t140/s140.750", .repealed, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s140.020», «s140.030», «s140.040», «s140.070», «s140.620», «s140.630», «s140.710», «s140.720», «s140.730», «s140.740», «s140.750»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t140/s140.", "", "", secs,
  [⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩, ⟨"040", ["040"]⟩, ⟨"070", ["070"]⟩, ⟨"620", ["620"]⟩, ⟨"630", ["630"]⟩, ⟨"710", ["710"]⟩, ⟨"720", ["720"]⟩, ⟨"730", ["730"]⟩, ⟨"740", ["740"]⟩, ⟨"750", ["750"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T140
