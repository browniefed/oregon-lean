import States.OR.Const.TIX.S0
import States.OR.Const.TVIII.S0
import States.OR.Const.TXI.S0

namespace States.OR.Const.TVIII.Refs0
open UsLaw States.OR.Const

noncomputable def r0 : List Ref := [
  ⟨⟨«s2», "1/g", some 7⟩, ⟨TIX.«s3», "", none⟩⟩,
  ⟨⟨«s2», "2", some 8⟩, ⟨«s5», "2", some 1⟩⟩,
  ⟨⟨«s2», "2", some 8⟩, ⟨TXI.«s6», "", none⟩⟩,
  ⟨⟨«s2», "2", some 8⟩, ⟨«s2», "1", some 0⟩⟩,
  ⟨⟨«s5», "1", some 0⟩, ⟨«s2», "", none⟩⟩,
  ⟨⟨«s7», "1", some 0⟩, ⟨«s5», "2", some 1⟩⟩,
  ⟨⟨«s7», "1", some 0⟩, ⟨«s2», "", none⟩⟩,
  ⟨⟨«s7», "2", some 1⟩, ⟨«s2», "", none⟩⟩,
  ⟨⟨«s8», "2", some 1⟩, ⟨TXI.«s11», "4/a/B", some 46⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Const.TVIII.Refs0
