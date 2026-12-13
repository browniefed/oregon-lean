import States.OR.Admin.T918.S0
import States.OR.Admin.T918.S1
import States.OR.Admin.T918.S2

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T918.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s918-020-0490», "1", some 0⟩, ⟨«s918-020-0420», "", none⟩⟩,
  ⟨⟨«s918-271-0020», "1", some 0⟩, ⟨«s918-271-0020», "", none⟩⟩,
  ⟨⟨«s918-305-0430», "1", some 0⟩, ⟨«s918-305-0430», "", none⟩⟩,
  ⟨⟨«s918-400-0395», "1/b", some 15⟩, ⟨«s918-400-0395», "", none⟩⟩,
  ⟨⟨«s918-480-0005», "6", some 13⟩, ⟨«s918-480-0005», "", none⟩⟩,
  ⟨⟨«s918-695-0410», "5", some 4⟩, ⟨«s918-098-1025», "", none⟩⟩,
  ⟨⟨«s918-780-0090», "1", some 0⟩, ⟨«s918-780-0090», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T918.Coarse0
