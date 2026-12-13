import States.OR.Const.TXI.S0
import States.OR.Const.TXI_H.S0

namespace States.OR.Const.TXI_H.Refs0
open UsLaw States.OR.Const

noncomputable def r0 : List Ref := [
  ⟨⟨«s1», "2", some 1⟩, ⟨«s1», "1", some 0⟩⟩,
  ⟨⟨«s3», "", none⟩, ⟨TXI.«s10», "", none⟩⟩,
  ⟨⟨«s3», "", none⟩, ⟨«s1», "", none⟩⟩,
  ⟨⟨«s4», "", none⟩, ⟨«s2», "", none⟩⟩,
  ⟨⟨«s5», "", none⟩, ⟨«s1», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Const.TXI_H.Refs0
