import States.OR.Code.T286A.S0
import States.OR.Code.T289.S0
import States.OR.Code.T293.S0
import States.OR.Code.T314.S0
import States.OR.Code.T329.S0

namespace States.OR.Code.T289.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s289.005», "1/b", some 2⟩, ⟨T286A.«s286A.001», "", none⟩⟩,
  ⟨⟨«s289.005», "1/i", some 16⟩, ⟨T329.«s329.175», "", none⟩⟩,
  ⟨⟨«s289.005», "1/j", some 17⟩, ⟨T314.«s314.011», "", none⟩⟩,
  ⟨⟨«s289.005», "2", some 32⟩, ⟨«s289.005», "1", some 0⟩⟩,
  ⟨⟨«s289.005», "2/c", some 35⟩, ⟨«s289.005», "2/a", some 33⟩⟩,
  ⟨⟨«s289.005», "2/c", some 35⟩, ⟨«s289.005», "2/b", some 34⟩⟩,
  ⟨⟨«s289.005», "3", some 38⟩, ⟨«s289.005», "1", some 0⟩⟩,
  ⟨⟨«s289.110», "1/b", some 2⟩, ⟨«s289.110», "2", some 8⟩⟩,
  ⟨⟨«s289.110», "2", some 8⟩, ⟨«s289.110», "1/b", some 2⟩⟩,
  ⟨⟨«s289.110», "3", some 13⟩, ⟨«s289.110», "1/b", some 2⟩⟩,
  ⟨⟨«s289.120», "", none⟩, ⟨«s289.115», "2", some 1⟩⟩,
  ⟨⟨«s289.125», "4", some 6⟩, ⟨«s289.125», "5", some 7⟩⟩,
  ⟨⟨«s289.125», "4", some 6⟩, ⟨«s289.125», "5/a", some 8⟩⟩,
  ⟨⟨«s289.125», "5", some 7⟩, ⟨«s289.125», "4", some 6⟩⟩,
  ⟨⟨«s289.125», "6", some 10⟩, ⟨«s289.130», "", none⟩⟩,
  ⟨⟨«s289.125», "6", some 10⟩, ⟨«s289.125», "5", some 7⟩⟩,
  ⟨⟨«s289.130», "", none⟩, ⟨T293.«s293.701», "", none⟩⟩,
  ⟨⟨«s289.200», "1/b", some 2⟩, ⟨T286A.«s286A.130», "", none⟩⟩,
  ⟨⟨«s289.200», "2", some 3⟩, ⟨«s289.110», "", none⟩⟩,
  ⟨⟨«s289.225», "2", some 3⟩, ⟨«s289.230», "", none⟩⟩,
  ⟨⟨«s289.250», "1", some 0⟩, ⟨«s289.005», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T289.Refs0
