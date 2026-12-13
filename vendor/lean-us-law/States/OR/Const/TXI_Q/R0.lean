import States.OR.Const.TXI.S0
import States.OR.Const.TXI_Q.S0

namespace States.OR.Const.TXI_Q.Refs0
open UsLaw States.OR.Const

noncomputable def r0 : List Ref := [
  ⟨⟨«s1», "1", some 0⟩, ⟨TXI.«s7», "", none⟩⟩,
  ⟨⟨«s1», "2", some 4⟩, ⟨TXI.«s7», "", none⟩⟩,
  ⟨⟨«s1», "2/a", some 5⟩, ⟨«s1», "1", some 0⟩⟩,
  ⟨⟨«s1», "2/b", some 6⟩, ⟨«s1», "1", some 0⟩⟩,
  ⟨⟨«s2», "1", some 0⟩, ⟨«s1», "", none⟩⟩,
  ⟨⟨«s2», "2", some 1⟩, ⟨«s1», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Const.TXI_Q.Refs0
