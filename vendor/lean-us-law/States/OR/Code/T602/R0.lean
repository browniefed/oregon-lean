import States.OR.Code.T153.S0
import States.OR.Code.T602.S0

namespace States.OR.Code.T602.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s602.035», "2", some 1⟩, ⟨«s602.035», "1", some 0⟩⟩,
  ⟨⟨«s602.035», "3/a", some 6⟩, ⟨«s602.035», "1", some 0⟩⟩,
  ⟨⟨«s602.045», "1", some 0⟩, ⟨«s602.035», "", none⟩⟩,
  ⟨⟨«s602.045», "2", some 1⟩, ⟨«s602.090», "3", some 2⟩⟩,
  ⟨⟨«s602.090», "3", some 2⟩, ⟨«s602.090», "4", some 3⟩⟩,
  ⟨⟨«s602.090», "4", some 3⟩, ⟨«s602.090», "3", some 2⟩⟩,
  ⟨⟨«s602.090», "5", some 4⟩, ⟨«s602.090», "3", some 2⟩⟩,
  ⟨⟨«s602.180», "1", some 0⟩, ⟨«s602.180», "2", some 1⟩⟩,
  ⟨⟨«s602.180», "2", some 1⟩, ⟨«s602.090», "", none⟩⟩,
  ⟨⟨«s602.990», "", none⟩, ⟨T153.«s153.022», "", none⟩⟩,
  ⟨⟨«s602.990», "", none⟩, ⟨«s602.090», "", none⟩⟩,
  ⟨⟨«s602.990», "", none⟩, ⟨«s602.190», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T602.Refs0
