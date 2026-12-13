import States.OR.Code.T1.S0
import States.OR.Code.T33.S0
import States.OR.Code.T396.S0
import States.OR.Code.T398.S0
import States.OR.Code.T399.S0
import States.OR.Code.T44.S0

namespace States.OR.Code.T398.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s398.002», "", none⟩, ⟨T396.«s396.120», "", none⟩⟩,
  ⟨⟨«s398.002», "", none⟩, ⟨T396.«s396.145», "", none⟩⟩,
  ⟨⟨«s398.002», "", none⟩, ⟨T399.«s399.205», "", none⟩⟩,
  ⟨⟨«s398.002», "", none⟩, ⟨T399.«s399.515», "", none⟩⟩,
  ⟨⟨«s398.004», "1", some 0⟩, ⟨T396.«s396.128», "", none⟩⟩,
  ⟨⟨«s398.004», "3/c", some 9⟩, ⟨«s398.004», "3/f", some 14⟩⟩,
  ⟨⟨«s398.004», "3/d", some 12⟩, ⟨«s398.004», "3/c", some 9⟩⟩,
  ⟨⟨«s398.006», "1", some 0⟩, ⟨«s398.216», "", none⟩⟩,
  ⟨⟨«s398.012», "3/c", some 10⟩, ⟨«s398.012», "3/a", some 8⟩⟩,
  ⟨⟨«s398.012», "7", some 16⟩, ⟨T1.«s1.210», "", none⟩⟩,
  ⟨⟨«s398.058», "1/a", some 1⟩, ⟨«s398.058», "1/b", some 2⟩⟩,
  ⟨⟨«s398.058», "4", some 5⟩, ⟨«s398.058», "3", some 4⟩⟩,
  ⟨⟨«s398.060», "2", some 1⟩, ⟨«s398.060», "1", some 0⟩⟩,
  ⟨⟨«s398.224», "1/b", some 2⟩, ⟨T44.«s44.415», "2", some 1⟩⟩,
  ⟨⟨«s398.224», "2", some 4⟩, ⟨«s398.224», "1", some 0⟩⟩,
  ⟨⟨«s398.226», "2", some 1⟩, ⟨T33.«s33.015», "", none⟩⟩,
  ⟨⟨«s398.416», "", none⟩, ⟨«s398.118», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T398.Refs0
