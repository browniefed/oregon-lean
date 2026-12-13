import States.OR.Code.T183.S0
import States.OR.Code.T561.S0
import States.OR.Code.T616.S0
import States.OR.Code.T632.S0
import States.OR.Code.T635.S0

namespace States.OR.Code.T635.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s635.015», "2", some 1⟩, ⟨«s635.027», "", none⟩⟩,
  ⟨⟨«s635.027», "2", some 4⟩, ⟨«s635.027», "1", some 0⟩⟩,
  ⟨⟨«s635.045», "", none⟩, ⟨«s635.015», "", none⟩⟩,
  ⟨⟨«s635.045», "", none⟩, ⟨«s635.045», "", none⟩⟩,
  ⟨⟨«s635.045», "2", some 1⟩, ⟨T616.«s616.700», "1", some 0⟩⟩,
  ⟨⟨«s635.045», "4", some 3⟩, ⟨T632.«s632.275», "", none⟩⟩,
  ⟨⟨«s635.045», "4", some 3⟩, ⟨T632.«s632.450», "", none⟩⟩,
  ⟨⟨«s635.045», "4", some 3⟩, ⟨T632.«s632.900», "", none⟩⟩,
  ⟨⟨«s635.055», "", none⟩, ⟨«s635.045», "", none⟩⟩,
  ⟨⟨«s635.995», "1", some 0⟩, ⟨T561.«s561.190», "", none⟩⟩,
  ⟨⟨«s635.995», "1", some 0⟩, ⟨«s635.991», "", none⟩⟩,
  ⟨⟨«s635.995», "3", some 2⟩, ⟨T183.«s183.745», "", none⟩⟩,
  ⟨⟨«s635.995», "3", some 2⟩, ⟨«s635.995», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T635.Refs0
