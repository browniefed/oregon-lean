import States.OR.Code.T183.S0
import States.OR.Code.T225.S0
import States.OR.Code.T261.S0
import States.OR.Code.T262.S0
import States.OR.Code.T297.S0
import States.OR.Code.T308.S0
import States.OR.Code.T706.S0

namespace States.OR.Code.T262.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s262.005», "", none⟩, ⟨«s262.015», "", none⟩⟩,
  ⟨⟨«s262.005», "2", some 1⟩, ⟨«s262.005», "", none⟩⟩,
  ⟨⟨«s262.015», "2", some 1⟩, ⟨«s262.015», "1", some 0⟩⟩,
  ⟨⟨«s262.015», "3", some 2⟩, ⟨T225.«s225.450», "", none⟩⟩,
  ⟨⟨«s262.015», "3", some 2⟩, ⟨T261.«s261.235», "", none⟩⟩,
  ⟨⟨«s262.025», "3", some 10⟩, ⟨T183.«s183.360», "", none⟩⟩,
  ⟨⟨«s262.025», "5", some 15⟩, ⟨«s262.025», "3/c", some 13⟩⟩,
  ⟨⟨«s262.025», "7", some 20⟩, ⟨«s262.025», "5", some 15⟩⟩,
  ⟨⟨«s262.025», "7", some 20⟩, ⟨«s262.025», "6", some 19⟩⟩,
  ⟨⟨«s262.025», "8", some 21⟩, ⟨«s262.005», "", none⟩⟩,
  ⟨⟨«s262.025», "9", some 22⟩, ⟨T183.«s183.480», "", none⟩⟩,
  ⟨⟨«s262.045», "1", some 0⟩, ⟨«s262.025», "", none⟩⟩,
  ⟨⟨«s262.055», "1", some 0⟩, ⟨«s262.055», "4", some 3⟩⟩,
  ⟨⟨«s262.065», "1", some 0⟩, ⟨«s262.085», "", none⟩⟩,
  ⟨⟨«s262.065», "1", some 0⟩, ⟨«s262.065», "2", some 1⟩⟩,
  ⟨⟨«s262.065», "3", some 2⟩, ⟨T706.«s706.008», "", none⟩⟩,
  ⟨⟨«s262.065», "5/c", some 7⟩, ⟨T297.«s297.405», "", none⟩⟩,
  ⟨⟨«s262.075», "5", some 4⟩, ⟨«s262.085», "", none⟩⟩,
  ⟨⟨«s262.085», "1", some 0⟩, ⟨«s262.085», "2", some 1⟩⟩,
  ⟨⟨«s262.085», "4", some 3⟩, ⟨«s262.085», "3", some 2⟩⟩,
  ⟨⟨«s262.085», "6", some 5⟩, ⟨«s262.085», "1", some 0⟩⟩,
  ⟨⟨«s262.095», "3", some 2⟩, ⟨«s262.105», "", none⟩⟩,
  ⟨⟨«s262.115», "", none⟩, ⟨«s262.005», "", none⟩⟩,
  ⟨⟨«s262.115», "", none⟩, ⟨T308.«s308.505», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T262.Refs0
