import States.OR.Code.T707.S0
import States.OR.Code.T715.S0
import States.OR.Code.T744.S0
import States.OR.Code.T746.S0

namespace States.OR.Code.T715.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s715.012», "3", some 2⟩, ⟨«s715.012», "1", some 0⟩⟩,
  ⟨⟨«s715.017», "2", some 1⟩, ⟨T707.«s707.025», "", none⟩⟩,
  ⟨⟨«s715.075», "", none⟩, ⟨T744.«s744.053», "", none⟩⟩,
  ⟨⟨«s715.075», "", none⟩, ⟨T744.«s744.062», "", none⟩⟩,
  ⟨⟨«s715.075», "3", some 2⟩, ⟨T744.«s744.053», "", none⟩⟩,
  ⟨⟨«s715.075», "5", some 4⟩, ⟨T746.«s746.213», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T715.Refs0
