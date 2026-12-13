import States.OR.Code.T198.S0
import States.OR.Code.T274.S0
import States.OR.Code.T295.S0
import States.OR.Code.T551.S0

namespace States.OR.Code.T551.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s551.060», "", none⟩, ⟨«s551.050», "", none⟩⟩,
  ⟨⟨«s551.070», "", none⟩, ⟨«s551.080», "", none⟩⟩,
  ⟨⟨«s551.110», "", none⟩, ⟨T295.«s295.001», "", none⟩⟩,
  ⟨⟨«s551.160», "", none⟩, ⟨T274.«s274.005», "", none⟩⟩,
  ⟨⟨«s551.180», "1", some 0⟩, ⟨T198.«s198.920», "", none⟩⟩,
  ⟨⟨«s551.180», "2", some 4⟩, ⟨T198.«s198.920», "1/c/A", some 4⟩⟩,
  ⟨⟨«s551.180», "2", some 4⟩, ⟨T198.«s198.935», "", none⟩⟩,
  ⟨⟨«s551.180», "2", some 4⟩, ⟨«s551.180», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T551.Refs0
