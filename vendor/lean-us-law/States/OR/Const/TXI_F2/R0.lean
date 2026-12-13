import States.OR.Const.TXI.S0
import States.OR.Const.TXI_F2.S0

namespace States.OR.Const.TXI_F2.Refs0
open UsLaw States.OR.Const

noncomputable def r0 : List Ref := [
  ⟨⟨«s1», "", none⟩, ⟨TXI.«s7», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Const.TXI_F2.Refs0
