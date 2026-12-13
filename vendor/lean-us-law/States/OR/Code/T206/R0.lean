import States.OR.Code.T181A.S0
import States.OR.Code.T190.S0
import States.OR.Code.T206.S0
import States.OR.Code.T241.S0

namespace States.OR.Code.T206.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s206.015», "1/c", some 3⟩, ⟨T181A.«s181A.355», "", none⟩⟩,
  ⟨⟨«s206.015», "2", some 4⟩, ⟨«s206.015», "1", some 0⟩⟩,
  ⟨⟨«s206.015», "4", some 6⟩, ⟨«s206.015», "1", some 0⟩⟩,
  ⟨⟨«s206.050», "2", some 1⟩, ⟨«s206.050», "1", some 0⟩⟩,
  ⟨⟨«s206.090», "", none⟩, ⟨«s206.080», "", none⟩⟩,
  ⟨⟨«s206.100», "", none⟩, ⟨«s206.090», "", none⟩⟩,
  ⟨⟨«s206.210», "", none⟩, ⟨T241.«s241.016», "", none⟩⟩,
  ⟨⟨«s206.315», "2", some 1⟩, ⟨«s206.315», "3", some 2⟩⟩,
  ⟨⟨«s206.315», "2", some 1⟩, ⟨«s206.315», "1", some 0⟩⟩,
  ⟨⟨«s206.315», "3", some 2⟩, ⟨«s206.315», "2", some 1⟩⟩,
  ⟨⟨«s206.345», "1", some 0⟩, ⟨T190.«s190.010», "", none⟩⟩,
  ⟨⟨«s206.991», "", none⟩, ⟨«s206.355», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T206.Refs0
