import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T126
open UsLaw

noncomputable def «s126.882» : Sec := ⟨"/us/or/code/t126/s126.882", .inForce, []⟩
noncomputable def «s126.886» : Sec := ⟨"/us/or/code/t126/s126.886", .inForce, []⟩
noncomputable def «s126.905» : Sec := ⟨"/us/or/code/t126/s126.905", .renumbered, []⟩
noncomputable def «s126.915» : Sec := ⟨"/us/or/code/t126/s126.915", .renumbered, []⟩
noncomputable def «s126.925» : Sec := ⟨"/us/or/code/t126/s126.925", .renumbered, []⟩
noncomputable def «s126.935» : Sec := ⟨"/us/or/code/t126/s126.935", .renumbered, []⟩
noncomputable def «s126.945» : Sec := ⟨"/us/or/code/t126/s126.945", .renumbered, []⟩
noncomputable def «s126.955» : Sec := ⟨"/us/or/code/t126/s126.955", .renumbered, []⟩
noncomputable def «s126.965» : Sec := ⟨"/us/or/code/t126/s126.965", .renumbered, []⟩

namespace S1
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s126.882», «s126.886», «s126.905», «s126.915», «s126.925», «s126.935», «s126.945», «s126.955», «s126.965»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t126/s126.", "/us/or/code/t126/s126.880", "", secs,
  [⟨"882", ["882"]⟩, ⟨"886", ["886"]⟩, ⟨"905", ["905"]⟩, ⟨"915", ["915"]⟩, ⟨"925", ["925"]⟩, ⟨"935", ["935"]⟩, ⟨"945", ["945"]⟩, ⟨"955", ["955"]⟩, ⟨"965", ["965"]⟩], by decide +kernel⟩
end S1

end States.OR.Code.T126
