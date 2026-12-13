import States.OR.Const.TXI_I1.S0

namespace States.OR.Const.TXI_I1.Refs0
open UsLaw States.OR.Const

noncomputable def r0 : List Ref := [
  ⟨⟨«s2», "", none⟩, ⟨«s1», "", none⟩⟩,
  ⟨⟨«s3», "", none⟩, ⟨«s1», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Const.TXI_I1.Refs0
