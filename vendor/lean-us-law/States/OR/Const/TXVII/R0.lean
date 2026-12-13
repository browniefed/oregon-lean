import States.OR.Const.TIV.S0
import States.OR.Const.TXVII.S0

namespace States.OR.Const.TXVII.Refs0
open UsLaw States.OR.Const

noncomputable def r0 : List Ref := [
  ⟨⟨«s2», "1", some 0⟩, ⟨«s1», "", none⟩⟩,
  ⟨⟨«s2», "1", some 0⟩, ⟨TIV.«s1», "", none⟩⟩,
  ⟨⟨«s2», "2", some 1⟩, ⟨«s1», "", none⟩⟩,
  ⟨⟨«s2», "2", some 1⟩, ⟨«s2», "3", some 2⟩⟩,
  ⟨⟨«s2», "3", some 2⟩, ⟨«s2», "2", some 1⟩⟩,
  ⟨⟨«s2», "3/a", some 3⟩, ⟨«s2», "1", some 0⟩⟩,
  ⟨⟨«s2», "3/b", some 4⟩, ⟨«s1», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Const.TXVII.Refs0
