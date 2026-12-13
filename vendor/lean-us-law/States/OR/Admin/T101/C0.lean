import States.OR.Admin.T101.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T101.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s101-010-0005», "", none⟩, ⟨«s101-010-0005», "", none⟩⟩,
  ⟨⟨«s101-015-0005», "1/a", some 1⟩, ⟨«s101-010-0005», "", none⟩⟩,
  ⟨⟨«s101-020-0002», "3/a", some 3⟩, ⟨«s101-010-0005», "", none⟩⟩,
  ⟨⟨«s101-020-0032», "1", some 0⟩, ⟨«s101-020-0032», "", none⟩⟩,
  ⟨⟨«s101-020-0065», "1", some 0⟩, ⟨«s101-020-0037», "", none⟩⟩,
  ⟨⟨«s101-030-0015», "4", some 9⟩, ⟨«s101-020-0065», "", none⟩⟩,
  ⟨⟨«s101-070-0005», "2/b/B/iv", some 17⟩, ⟨«s101-070-0005», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T101.Coarse0
