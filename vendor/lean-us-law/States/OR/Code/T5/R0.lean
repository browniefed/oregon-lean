import States.OR.Code.T111.S0
import States.OR.Code.T205.S0
import States.OR.Code.T24.S0
import States.OR.Code.T3.S0
import States.OR.Code.T5.S0

namespace States.OR.Code.T5.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s5.020», "", none⟩, ⟨T3.«s3.260», "", none⟩⟩,
  ⟨⟨«s5.020», "", none⟩, ⟨T3.«s3.265», "", none⟩⟩,
  ⟨⟨«s5.080», "", none⟩, ⟨T111.«s111.115», "", none⟩⟩,
  ⟨⟨«s5.125», "3", some 2⟩, ⟨T24.«s24.115», "", none⟩⟩,
  ⟨⟨«s5.125», "3", some 2⟩, ⟨T24.«s24.125», "", none⟩⟩,
  ⟨⟨«s5.125», "6", some 5⟩, ⟨T205.«s205.320», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T5.Refs0
