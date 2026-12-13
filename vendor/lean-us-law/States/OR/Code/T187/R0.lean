import States.OR.Code.T185.S0
import States.OR.Code.T187.S0

namespace States.OR.Code.T187.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s187.010», "2", some 12⟩, ⟨«s187.010», "1", some 0⟩⟩,
  ⟨⟨«s187.010», "4", some 14⟩, ⟨«s187.010», "1", some 0⟩⟩,
  ⟨⟨«s187.020», "", none⟩, ⟨«s187.010», "", none⟩⟩,
  ⟨⟨«s187.210», "1/b", some 2⟩, ⟨T185.«s185.620», "", none⟩⟩,
  ⟨⟨«s187.220», "2", some 7⟩, ⟨«s187.220», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T187.Refs0
