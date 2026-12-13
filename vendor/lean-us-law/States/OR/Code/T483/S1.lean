import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T483
open UsLaw

noncomputable def «s483.992» : Sec := ⟨"/us/or/code/t483/s483.992", .repealed, []⟩
noncomputable def «s483.993» : Sec := ⟨"/us/or/code/t483/s483.993", .repealed, []⟩
noncomputable def «s483.994» : Sec := ⟨"/us/or/code/t483/s483.994", .repealed, []⟩
noncomputable def «s483.995» : Sec := ⟨"/us/or/code/t483/s483.995", .repealed, []⟩
noncomputable def «s483.996» : Sec := ⟨"/us/or/code/t483/s483.996", .repealed, []⟩
noncomputable def «s483.997» : Sec := ⟨"/us/or/code/t483/s483.997", .repealed, []⟩
noncomputable def «s483.998» : Sec := ⟨"/us/or/code/t483/s483.998", .repealed, []⟩
noncomputable def «s483.999» : Sec := ⟨"/us/or/code/t483/s483.999", .repealed, []⟩

namespace S1
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s483.992», «s483.993», «s483.994», «s483.995», «s483.996», «s483.997», «s483.998», «s483.999»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t483/s483.", "/us/or/code/t483/s483.991", "", secs,
  [⟨"992", ["992"]⟩, ⟨"993", ["993"]⟩, ⟨"994", ["994"]⟩, ⟨"995", ["995"]⟩, ⟨"996", ["996"]⟩, ⟨"997", ["997"]⟩, ⟨"998", ["998"]⟩, ⟨"999", ["999"]⟩], by decide +kernel⟩
end S1

end States.OR.Code.T483
