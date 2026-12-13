import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T360
open UsLaw

noncomputable def «s360.005» : Sec := ⟨"/us/or/code/t360/s360.005", .renumbered, []⟩
noncomputable def «s360.015» : Sec := ⟨"/us/or/code/t360/s360.015", .renumbered, []⟩
noncomputable def «s360.025» : Sec := ⟨"/us/or/code/t360/s360.025", .renumbered, []⟩
noncomputable def «s360.035» : Sec := ⟨"/us/or/code/t360/s360.035", .renumbered, []⟩
noncomputable def «s360.045» : Sec := ⟨"/us/or/code/t360/s360.045", .renumbered, []⟩
noncomputable def «s360.055» : Sec := ⟨"/us/or/code/t360/s360.055", .renumbered, []⟩
noncomputable def «s360.065» : Sec := ⟨"/us/or/code/t360/s360.065", .renumbered, []⟩
noncomputable def «s360.075» : Sec := ⟨"/us/or/code/t360/s360.075", .renumbered, []⟩
noncomputable def «s360.085» : Sec := ⟨"/us/or/code/t360/s360.085", .repealed, []⟩
noncomputable def «s360.095» : Sec := ⟨"/us/or/code/t360/s360.095", .renumbered, []⟩
noncomputable def «s360.105» : Sec := ⟨"/us/or/code/t360/s360.105", .renumbered, []⟩
noncomputable def «s360.115» : Sec := ⟨"/us/or/code/t360/s360.115", .renumbered, []⟩
noncomputable def «s360.125» : Sec := ⟨"/us/or/code/t360/s360.125", .renumbered, []⟩
noncomputable def «s360.135» : Sec := ⟨"/us/or/code/t360/s360.135", .renumbered, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s360.005», «s360.015», «s360.025», «s360.035», «s360.045», «s360.055», «s360.065», «s360.075», «s360.085», «s360.095», «s360.105», «s360.115», «s360.125», «s360.135»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t360/s360.", "", "", secs,
  [⟨"005", ["005"]⟩, ⟨"015", ["015"]⟩, ⟨"025", ["025"]⟩, ⟨"035", ["035"]⟩, ⟨"045", ["045"]⟩, ⟨"055", ["055"]⟩, ⟨"065", ["065"]⟩, ⟨"075", ["075"]⟩, ⟨"085", ["085"]⟩, ⟨"095", ["095"]⟩, ⟨"105", ["105"]⟩, ⟨"115", ["115"]⟩, ⟨"125", ["125"]⟩, ⟨"135", ["135"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T360
