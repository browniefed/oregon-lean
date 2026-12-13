import States.OR.Code.T471.S0
import States.OR.Code.T474.S0

namespace States.OR.Code.T474.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s474.005», "", none⟩, ⟨«s474.005», "", none⟩⟩,
  ⟨⟨«s474.005», "4", some 3⟩, ⟨T471.«s471.244», "", none⟩⟩,
  ⟨⟨«s474.011», "5", some 10⟩, ⟨«s474.011», "3", some 6⟩⟩,
  ⟨⟨«s474.055», "1", some 0⟩, ⟨«s474.005», "", none⟩⟩,
  ⟨⟨«s474.055», "2", some 1⟩, ⟨«s474.005», "", none⟩⟩,
  ⟨⟨«s474.085», "1", some 0⟩, ⟨«s474.005», "", none⟩⟩,
  ⟨⟨«s474.085», "2", some 3⟩, ⟨«s474.085», "3", some 4⟩⟩,
  ⟨⟨«s474.085», "3", some 4⟩, ⟨«s474.085», "2", some 3⟩⟩,
  ⟨⟨«s474.085», "4", some 5⟩, ⟨«s474.005», "", none⟩⟩,
  ⟨⟨«s474.095», "5", some 4⟩, ⟨«s474.005», "", none⟩⟩,
  ⟨⟨«s474.105», "", none⟩, ⟨T471.«s471.030», "", none⟩⟩,
  ⟨⟨«s474.105», "", none⟩, ⟨«s474.115», "", none⟩⟩,
  ⟨⟨«s474.115», "1", some 0⟩, ⟨«s474.115», "2", some 1⟩⟩,
  ⟨⟨«s474.115», "3", some 4⟩, ⟨«s474.105», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T474.Refs0
