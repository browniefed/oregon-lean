import UsLaw.Kernel.Basic
import UsLaw.Kernel.Index

namespace States.OR.Code.T563
open UsLaw

noncomputable def «s563.010» : Sec := ⟨"/us/or/code/t563/s563.010", .repealed, []⟩
noncomputable def «s563.020» : Sec := ⟨"/us/or/code/t563/s563.020", .repealed, []⟩
noncomputable def «s563.030» : Sec := ⟨"/us/or/code/t563/s563.030", .repealed, []⟩

namespace S0
/-- The sections of this file, in the order of the unit's index. -/
noncomputable def secs : List Sec := [«s563.010», «s563.020», «s563.030»]
/-- This file's part of the unit's index: checked against `secs` when the file is built. -/
noncomputable def index : IndexPart := ⟨false, "/us/or/code/t563/s563.", "", "", secs,
  [⟨"010", ["010"]⟩, ⟨"020", ["020"]⟩, ⟨"030", ["030"]⟩], by decide +kernel⟩
end S0

end States.OR.Code.T563
