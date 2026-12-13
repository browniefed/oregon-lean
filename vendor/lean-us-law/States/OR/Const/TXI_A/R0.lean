import States.OR.Const.TXI.S0
import States.OR.Const.TXI_A.S0

namespace States.OR.Const.TXI_A.Refs0
open UsLaw States.OR.Const

noncomputable def r0 : List Ref := [
  ⟨⟨«s1», "1", some 0⟩, ⟨TXI.«s7», "", none⟩⟩,
  ⟨⟨«s1», "2", some 6⟩, ⟨«s2», "", none⟩⟩,
  ⟨⟨«s3», "2/a", some 6⟩, ⟨«s3», "1", some 0⟩⟩,
  ⟨⟨«s3», "2/b", some 7⟩, ⟨«s3», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Const.TXI_A.Refs0
