import States.OR.Code.T263.S0

namespace States.OR.Code.T263.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s263.250», "", none⟩, ⟨«s263.240», "", none⟩⟩,
  ⟨⟨«s263.260», "1", some 0⟩, ⟨«s263.240», "2", some 1⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T263.Refs0
