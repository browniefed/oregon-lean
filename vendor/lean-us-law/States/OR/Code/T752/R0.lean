import States.OR.Code.T171.S0
import States.OR.Code.T752.S0

namespace States.OR.Code.T752.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s752.005», "1", some 0⟩, ⟨«s752.005», "", none⟩⟩,
  ⟨⟨«s752.005», "2", some 5⟩, ⟨«s752.005», "1", some 0⟩⟩,
  ⟨⟨«s752.005», "3", some 6⟩, ⟨«s752.005», "1", some 0⟩⟩,
  ⟨⟨«s752.025», "1", some 0⟩, ⟨«s752.015», "", none⟩⟩,
  ⟨⟨«s752.025», "2", some 1⟩, ⟨T171.«s171.562», "", none⟩⟩,
  ⟨⟨«s752.025», "2", some 1⟩, ⟨T171.«s171.565», "", none⟩⟩,
  ⟨⟨«s752.025», "2", some 1⟩, ⟨«s752.025», "1", some 0⟩⟩,
  ⟨⟨«s752.035», "", none⟩, ⟨«s752.025», "", none⟩⟩,
  ⟨⟨«s752.045», "1", some 0⟩, ⟨«s752.025», "", none⟩⟩,
  ⟨⟨«s752.045», "3", some 2⟩, ⟨«s752.005», "", none⟩⟩,
  ⟨⟨«s752.045», "3", some 2⟩, ⟨«s752.045», "1", some 0⟩⟩,
  ⟨⟨«s752.055», "", none⟩, ⟨«s752.005», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T752.Refs0
