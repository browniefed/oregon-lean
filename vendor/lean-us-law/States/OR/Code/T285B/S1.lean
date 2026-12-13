import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T285B
open UsLaw

noncomputable def «s285B.836» : Sec := ⟨"/us/or/code/t285B/s285B.836", .renumbered, []⟩
noncomputable def «s285B.839» : Sec := ⟨"/us/or/code/t285B/s285B.839", .renumbered, []⟩
noncomputable def «s285B.842» : Sec := ⟨"/us/or/code/t285B/s285B.842", .renumbered, []⟩
noncomputable def «s285B.845» : Sec := ⟨"/us/or/code/t285B/s285B.845", .renumbered, []⟩
noncomputable def «s285B.848» : Sec := ⟨"/us/or/code/t285B/s285B.848", .renumbered, []⟩

namespace S1
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s285B.836», «s285B.839», «s285B.842», «s285B.845», «s285B.848»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t285B/s285B.", "/us/or/code/t285B/s285B.833", "", secs,
  [⟨"836", ["836"]⟩, ⟨"839", ["839"]⟩, ⟨"842", ["842"]⟩, ⟨"845", ["845"]⟩, ⟨"848", ["848"]⟩], by decide +kernel⟩
end S1

end States.OR.Code.T285B
