import States.OR.Const.TXI.S0
import States.OR.Const.TXI_L.S0

namespace States.OR.Const.TXI_L.Refs0
open UsLaw States.OR.Const

noncomputable def r0 : List Ref := [
  ⟨⟨«s1», "1", some 0⟩, ⟨TXI.«s7», "", none⟩⟩,
  ⟨⟨«s1», "2", some 1⟩, ⟨«s1», "1", some 0⟩⟩,
  ⟨⟨«s2», "", none⟩, ⟨«s1», "", none⟩⟩,
  ⟨⟨«s3», "", none⟩, ⟨«s1», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Const.TXI_L.Refs0
