import States.OR.Code.T174.S0
import States.OR.Code.T198.S0
import States.OR.Code.T246.S0
import States.OR.Code.T255.S0
import States.OR.Code.T308.S0
import States.OR.Code.T310.S0
import States.OR.Code.T372.S0

namespace States.OR.Code.T372.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s372.045», "1", some 0⟩, ⟨«s372.040», "", none⟩⟩,
  ⟨⟨«s372.045», "1", some 0⟩, ⟨T198.«s198.795», "", none⟩⟩,
  ⟨⟨«s372.140», "5", some 4⟩, ⟨T174.«s174.116», "", none⟩⟩,
  ⟨⟨«s372.175», "", none⟩, ⟨T308.«s308.225», "", none⟩⟩,
  ⟨⟨«s372.180», "3", some 2⟩, ⟨T310.«s310.150», "", none⟩⟩,
  ⟨⟨«s372.200», "1", some 0⟩, ⟨«s372.210», "", none⟩⟩,
  ⟨⟨«s372.200», "3", some 2⟩, ⟨T246.«s246.012», "", none⟩⟩,
  ⟨⟨«s372.200», "3", some 2⟩, ⟨«s372.200», "2", some 1⟩⟩,
  ⟨⟨«s372.210», "4", some 3⟩, ⟨«s372.200», "3", some 2⟩⟩,
  ⟨⟨«s372.210», "4", some 3⟩, ⟨«s372.360», "2", some 1⟩⟩,
  ⟨⟨«s372.280», "", none⟩, ⟨T255.«s255.135», "", none⟩⟩,
  ⟨⟨«s372.310», "", none⟩, ⟨«s372.040», "", none⟩⟩,
  ⟨⟨«s372.360», "1", some 0⟩, ⟨«s372.360», "2", some 1⟩⟩,
  ⟨⟨«s372.360», "2", some 1⟩, ⟨T246.«s246.012», "", none⟩⟩,
  ⟨⟨«s372.420», "1/b", some 2⟩, ⟨«s372.030», "", none⟩⟩,
  ⟨⟨«s372.470», "1", some 0⟩, ⟨«s372.460», "", none⟩⟩,
  ⟨⟨«s372.480», "2", some 1⟩, ⟨«s372.460», "", none⟩⟩,
  ⟨⟨«s372.480», "3", some 2⟩, ⟨«s372.480», "2", some 1⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T372.Refs0
