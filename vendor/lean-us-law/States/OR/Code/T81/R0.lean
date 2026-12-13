import States.OR.Code.T81.S0
import States.OR.Code.T84.S0

namespace States.OR.Code.T81.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s81.230», "", none⟩, ⟨«s81.230», "", none⟩⟩,
  ⟨⟨«s81.233», "1", some 0⟩, ⟨«s81.230», "", none⟩⟩,
  ⟨⟨«s81.233», "2", some 1⟩, ⟨«s81.233», "1", some 0⟩⟩,
  ⟨⟨«s81.236», "1", some 0⟩, ⟨«s81.230», "", none⟩⟩,
  ⟨⟨«s81.236», "3", some 2⟩, ⟨T84.«s84.004», "", none⟩⟩,
  ⟨⟨«s81.239», "2", some 1⟩, ⟨«s81.230», "", none⟩⟩,
  ⟨⟨«s81.239», "3/b", some 4⟩, ⟨«s81.230», "", none⟩⟩,
  ⟨⟨«s81.242», "", none⟩, ⟨«s81.245», "", none⟩⟩,
  ⟨⟨«s81.245», "2", some 1⟩, ⟨«s81.251», "", none⟩⟩,
  ⟨⟨«s81.245», "2", some 1⟩, ⟨«s81.254», "", none⟩⟩,
  ⟨⟨«s81.248», "1", some 0⟩, ⟨«s81.230», "", none⟩⟩,
  ⟨⟨«s81.248», "1/c", some 3⟩, ⟨«s81.248», "1/b", some 2⟩⟩,
  ⟨⟨«s81.254», "1", some 0⟩, ⟨«s81.251», "", none⟩⟩,
  ⟨⟨«s81.257», "", none⟩, ⟨«s81.230», "", none⟩⟩,
  ⟨⟨«s81.260», "", none⟩, ⟨«s81.230», "", none⟩⟩,
  ⟨⟨«s81.263», "", none⟩, ⟨«s81.251», "", none⟩⟩,
  ⟨⟨«s81.263», "", none⟩, ⟨«s81.230», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T81.Refs0
