import States.OR.Code.T678.S0
import States.OR.Code.T706.S0
import States.OR.Code.T82.S0

namespace States.OR.Code.T82.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s82.010», "2/f", some 10⟩, ⟨T678.«s678.010», "", none⟩⟩,
  ⟨⟨«s82.010», "3", some 11⟩, ⟨«s82.025», "", none⟩⟩,
  ⟨⟨«s82.010», "3/b", some 13⟩, ⟨«s82.010», "3/a", some 12⟩⟩,
  ⟨⟨«s82.010», "4", some 14⟩, ⟨«s82.010», "3", some 11⟩⟩,
  ⟨⟨«s82.020», "1", some 0⟩, ⟨«s82.010», "", none⟩⟩,
  ⟨⟨«s82.020», "2", some 1⟩, ⟨«s82.010», "", none⟩⟩,
  ⟨⟨«s82.020», "3", some 2⟩, ⟨«s82.020», "1", some 0⟩⟩,
  ⟨⟨«s82.025», "", none⟩, ⟨«s82.010», "3", some 11⟩⟩,
  ⟨⟨«s82.025», "1", some 0⟩, ⟨T706.«s706.008», "", none⟩⟩,
  ⟨⟨«s82.150», "", none⟩, ⟨«s82.160», "", none⟩⟩,
  ⟨⟨«s82.150», "", none⟩, ⟨«s82.170», "", none⟩⟩,
  ⟨⟨«s82.160», "2", some 1⟩, ⟨«s82.160», "1", some 0⟩⟩,
  ⟨⟨«s82.170», "2", some 1⟩, ⟨«s82.170», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T82.Refs0
