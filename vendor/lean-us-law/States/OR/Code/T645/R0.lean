import States.OR.Code.T183.S0
import States.OR.Code.T44.S0
import States.OR.Code.T59.S0
import States.OR.Code.T645.S0
import States.OR.Code.T706.S0

namespace States.OR.Code.T645.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s645.005», "7", some 10⟩, ⟨T706.«s706.008», "", none⟩⟩,
  ⟨⟨«s645.010», "", none⟩, ⟨«s645.015», "", none⟩⟩,
  ⟨⟨«s645.010», "", none⟩, ⟨«s645.020», "", none⟩⟩,
  ⟨⟨«s645.010», "2", some 1⟩, ⟨«s645.010», "1", some 0⟩⟩,
  ⟨⟨«s645.015», "1", some 0⟩, ⟨«s645.010», "", none⟩⟩,
  ⟨⟨«s645.015», "1/b", some 2⟩, ⟨«s645.015», "1/a", some 1⟩⟩,
  ⟨⟨«s645.015», "1/e", some 5⟩, ⟨T59.«s59.005», "", none⟩⟩,
  ⟨⟨«s645.020», "", none⟩, ⟨«s645.010», "", none⟩⟩,
  ⟨⟨«s645.020», "3", some 8⟩, ⟨«s645.015», "", none⟩⟩,
  ⟨⟨«s645.025», "1", some 0⟩, ⟨«s645.010», "", none⟩⟩,
  ⟨⟨«s645.025», "1", some 0⟩, ⟨«s645.035», "", none⟩⟩,
  ⟨⟨«s645.025», "1", some 0⟩, ⟨«s645.040», "", none⟩⟩,
  ⟨⟨«s645.025», "2", some 3⟩, ⟨«s645.010», "", none⟩⟩,
  ⟨⟨«s645.025», "2", some 3⟩, ⟨«s645.035», "", none⟩⟩,
  ⟨⟨«s645.025», "2", some 3⟩, ⟨«s645.040», "", none⟩⟩,
  ⟨⟨«s645.030», "1", some 0⟩, ⟨«s645.025», "", none⟩⟩,
  ⟨⟨«s645.030», "2/a", some 4⟩, ⟨«s645.025», "", none⟩⟩,
  ⟨⟨«s645.200», "4", some 3⟩, ⟨«s645.215», "", none⟩⟩,
  ⟨⟨«s645.210», "1", some 0⟩, ⟨T44.«s44.415», "2", some 1⟩⟩,
  ⟨⟨«s645.215», "1", some 0⟩, ⟨T183.«s183.745», "", none⟩⟩,
  ⟨⟨«s645.225», "2", some 1⟩, ⟨«s645.225», "1", some 0⟩⟩,
  ⟨⟨«s645.225», "3", some 4⟩, ⟨«s645.225», "2", some 1⟩⟩,
  ⟨⟨«s645.950», "3", some 2⟩, ⟨T183.«s183.745», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T645.Refs0
