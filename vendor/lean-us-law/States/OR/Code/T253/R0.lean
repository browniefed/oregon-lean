import States.OR.Code.T253.S0
import States.OR.Code.T254.S0
import States.OR.Const.TII.S0

namespace States.OR.Code.T253.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s253.005», "1", some 0⟩, ⟨T254.«s254.470», "2/a", some 2⟩⟩,
  ⟨⟨«s253.005», "4", some 3⟩, ⟨States.OR.Const.TII.«s2», "", none⟩⟩,
  ⟨⟨«s253.065», "2", some 3⟩, ⟨«s253.065», "3", some 7⟩⟩,
  ⟨⟨«s253.065», "3", some 7⟩, ⟨«s253.065», "2", some 3⟩⟩,
  ⟨⟨«s253.065», "3/c", some 10⟩, ⟨«s253.065», "3/a", some 8⟩⟩,
  ⟨⟨«s253.065», "5", some 12⟩, ⟨«s253.065», "4", some 11⟩⟩,
  ⟨⟨«s253.070», "6", some 9⟩, ⟨T254.«s254.470», "", none⟩⟩,
  ⟨⟨«s253.500», "", none⟩, ⟨«s253.500», "", none⟩⟩,
  ⟨⟨«s253.510», "", none⟩, ⟨«s253.500», "", none⟩⟩,
  ⟨⟨«s253.515», "", none⟩, ⟨«s253.500», "", none⟩⟩,
  ⟨⟨«s253.540», "1", some 0⟩, ⟨«s253.540», "2", some 1⟩⟩,
  ⟨⟨«s253.540», "2/g", some 8⟩, ⟨T254.«s254.365», "", none⟩⟩,
  ⟨⟨«s253.545», "1", some 0⟩, ⟨«s253.540», "", none⟩⟩,
  ⟨⟨«s253.545», "1", some 0⟩, ⟨«s253.065», "", none⟩⟩,
  ⟨⟨«s253.545», "2", some 1⟩, ⟨«s253.540», "", none⟩⟩,
  ⟨⟨«s253.545», "3", some 2⟩, ⟨«s253.545», "1", some 0⟩⟩,
  ⟨⟨«s253.550», "", none⟩, ⟨«s253.500», "", none⟩⟩,
  ⟨⟨«s253.565», "2/i", some 12⟩, ⟨T254.«s254.365», "", none⟩⟩,
  ⟨⟨«s253.575», "1", some 0⟩, ⟨«s253.565», "", none⟩⟩,
  ⟨⟨«s253.575», "2", some 3⟩, ⟨«s253.565», "", none⟩⟩,
  ⟨⟨«s253.575», "3", some 4⟩, ⟨«s253.540», "", none⟩⟩,
  ⟨⟨«s253.575», "5", some 6⟩, ⟨«s253.575», "3", some 4⟩⟩,
  ⟨⟨«s253.585», "3", some 2⟩, ⟨«s253.070», "", none⟩⟩,
  ⟨⟨«s253.585», "5", some 8⟩, ⟨T254.«s254.470», "", none⟩⟩,
  ⟨⟨«s253.640», "", none⟩, ⟨«s253.500», "", none⟩⟩,
  ⟨⟨«s253.690», "1", some 0⟩, ⟨«s253.510», "", none⟩⟩,
  ⟨⟨«s253.690», "1", some 0⟩, ⟨T254.«s254.470», "10", some 35⟩⟩,
  ⟨⟨«s253.690», "1/b", some 2⟩, ⟨«s253.690», "2", some 4⟩⟩,
  ⟨⟨«s253.690», "1/c", some 3⟩, ⟨«s253.690», "4", some 12⟩⟩,
  ⟨⟨«s253.690», "4", some 12⟩, ⟨T254.«s254.476», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T253.Refs0
