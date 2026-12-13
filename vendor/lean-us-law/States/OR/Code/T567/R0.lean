import States.OR.Code.T567.S0

namespace States.OR.Code.T567.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s567.010», "", none⟩, ⟨«s567.005», "", none⟩⟩,
  ⟨⟨«s567.015», "", none⟩, ⟨«s567.005», "", none⟩⟩,
  ⟨⟨«s567.015», "", none⟩, ⟨«s567.010», "", none⟩⟩,
  ⟨⟨«s567.020», "", none⟩, ⟨«s567.005», "", none⟩⟩,
  ⟨⟨«s567.205», "1", some 0⟩, ⟨«s567.205», "", none⟩⟩,
  ⟨⟨«s567.235», "", none⟩, ⟨«s567.230», "", none⟩⟩,
  ⟨⟨«s567.240», "", none⟩, ⟨«s567.230», "", none⟩⟩,
  ⟨⟨«s567.240», "", none⟩, ⟨«s567.235», "", none⟩⟩,
  ⟨⟨«s567.575», "", none⟩, ⟨«s567.580», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T567.Refs0
