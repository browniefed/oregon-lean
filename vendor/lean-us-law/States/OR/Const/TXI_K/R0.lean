import States.OR.Const.TXI_K.S0

namespace States.OR.Const.TXI_K.Refs0
open UsLaw States.OR.Const

noncomputable def r0 : List Ref := [
  ⟨⟨«s4», "", none⟩, ⟨«s3», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Const.TXI_K.Refs0
