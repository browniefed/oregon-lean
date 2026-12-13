import States.OR.Code.T171.S0
import States.OR.Code.T507.S0
import States.OR.Const.TI.S0

namespace States.OR.Code.T507.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s507.030», "2", some 1⟩, ⟨«s507.030», "1", some 0⟩⟩,
  ⟨⟨«s507.040», "", none⟩, ⟨States.OR.Const.TI.«s10», "", none⟩⟩,
  ⟨⟨«s507.050», "1", some 0⟩, ⟨«s507.040», "", none⟩⟩,
  ⟨⟨«s507.050», "4", some 3⟩, ⟨T171.«s171.072», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T507.Refs0
