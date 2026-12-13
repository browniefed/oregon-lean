import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T109
open UsLaw

noncomputable def «s109.860» : Sec := ⟨"/us/or/code/t109/s109.860", .repealed, []⟩
noncomputable def «s109.870» : Sec := ⟨"/us/or/code/t109/s109.870", .repealed, []⟩
noncomputable def «s109.880» : Sec := ⟨"/us/or/code/t109/s109.880", .repealed, []⟩
noncomputable def «s109.890» : Sec := ⟨"/us/or/code/t109/s109.890", .repealed, []⟩
noncomputable def «s109.900» : Sec := ⟨"/us/or/code/t109/s109.900", .repealed, []⟩
noncomputable def «s109.910» : Sec := ⟨"/us/or/code/t109/s109.910", .repealed, []⟩
noncomputable def «s109.920» : Sec := ⟨"/us/or/code/t109/s109.920", .repealed, []⟩
noncomputable def «s109.930» : Sec := ⟨"/us/or/code/t109/s109.930", .repealed, []⟩
noncomputable def «s109.990» : Sec := ⟨"/us/or/code/t109/s109.990", .inForce, [("1", .inForce), ("2", .inForce)]⟩

namespace S1
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s109.860», «s109.870», «s109.880», «s109.890», «s109.900», «s109.910», «s109.920», «s109.930», «s109.990»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t109/s109.", "/us/or/code/t109/s109.850", "", secs,
  [⟨"860", ["860"]⟩, ⟨"870", ["870"]⟩, ⟨"880", ["880"]⟩, ⟨"890", ["890"]⟩, ⟨"900", ["900"]⟩, ⟨"910", ["910"]⟩, ⟨"920", ["920"]⟩, ⟨"930", ["930"]⟩, ⟨"990", ["990"]⟩], by decide +kernel⟩
end S1

end States.OR.Code.T109
