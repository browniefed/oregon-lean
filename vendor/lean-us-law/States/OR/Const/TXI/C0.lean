import States.OR.Const.TXI.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Const.TXI.Coarse0
open UsLaw States.OR.Const

noncomputable def c0 : List Ref := [
  ⟨⟨«s11», "3/a/C/ii", some 28⟩, ⟨«s11», "", none⟩⟩,
  ⟨⟨«s11», "3/a/E", some 31⟩, ⟨«s11», "", none⟩⟩,
  ⟨⟨«s11», "5/d", some 65⟩, ⟨«s11», "", none⟩⟩,
  ⟨⟨«s11», "8", some 80⟩, ⟨«s11», "", none⟩⟩,
  ⟨⟨«s11k», "2", some 0⟩, ⟨«s11k», "", none⟩⟩,
  ⟨⟨«s11k», "3", some 1⟩, ⟨«s11k», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Const.TXI.Coarse0
