import States.OR.Code.T250.S0
import States.OR.Code.T255.S0
import States.OR.Code.T332.S0
import States.OR.Code.T335.S0

namespace States.OR.Code.T335.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s335.090», "4", some 3⟩, ⟨«s335.095», "", none⟩⟩,
  ⟨⟨«s335.095», "", none⟩, ⟨«s335.090», "", none⟩⟩,
  ⟨⟨«s335.482», "", none⟩, ⟨«s335.495», "", none⟩⟩,
  ⟨⟨«s335.490», "1", some 0⟩, ⟨«s335.495», "", none⟩⟩,
  ⟨⟨«s335.490», "1", some 0⟩, ⟨«s335.490», "2", some 1⟩⟩,
  ⟨⟨«s335.495», "1", some 0⟩, ⟨T332.«s332.118», "", none⟩⟩,
  ⟨⟨«s335.495», "1", some 0⟩, ⟨T255.«s255.345», "", none⟩⟩,
  ⟨⟨«s335.495», "3", some 2⟩, ⟨«s335.505», "", none⟩⟩,
  ⟨⟨«s335.495», "3", some 2⟩, ⟨T250.«s250.035», "", none⟩⟩,
  ⟨⟨«s335.500», "1", some 0⟩, ⟨«s335.495», "", none⟩⟩,
  ⟨⟨«s335.505», "2", some 1⟩, ⟨T332.«s332.030», "4", some 9⟩⟩,
  ⟨⟨«s335.505», "5", some 4⟩, ⟨«s335.505», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T335.Refs0
