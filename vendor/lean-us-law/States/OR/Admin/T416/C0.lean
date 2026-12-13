import States.OR.Admin.T416.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T416.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s416-060-0015», "", none⟩, ⟨«s416-060-0010», "", none⟩⟩,
  ⟨⟨«s416-130-0010», "9/b", some 10⟩, ⟨«s416-130-0010», "", none⟩⟩,
  ⟨⟨«s416-180-0050», "1", some 0⟩, ⟨«s416-180-0050», "", none⟩⟩,
  ⟨⟨«s416-345-0030», "1", some 0⟩, ⟨«s416-345-0040», "", none⟩⟩,
  ⟨⟨«s416-415-0040», "1", some 0⟩, ⟨«s416-415-0040», "", none⟩⟩,
  ⟨⟨«s416-415-0080», "1", some 0⟩, ⟨«s416-415-0080», "", none⟩⟩,
  ⟨⟨«s416-435-0050», "1", some 0⟩, ⟨«s416-435-0050», "", none⟩⟩,
  ⟨⟨«s416-470-0050», "1", some 0⟩, ⟨«s416-470-0020», "", none⟩⟩,
  ⟨⟨«s416-490-0031», "1", some 0⟩, ⟨«s416-490-0025», "", none⟩⟩,
  ⟨⟨«s416-490-0032», "1", some 0⟩, ⟨«s416-490-0021», "", none⟩⟩,
  ⟨⟨«s416-800-0010», "1", some 0⟩, ⟨«s416-530-0110», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T416.Coarse0
