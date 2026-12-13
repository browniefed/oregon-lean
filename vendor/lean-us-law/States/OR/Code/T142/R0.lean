import States.OR.Code.T142.S0
import States.OR.Code.T98.S0

namespace States.OR.Code.T142.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s142.010», "", none⟩, ⟨«s142.020», "", none⟩⟩,
  ⟨⟨«s142.030», "", none⟩, ⟨«s142.020», "", none⟩⟩,
  ⟨⟨«s142.040», "", none⟩, ⟨T98.«s98.245», "", none⟩⟩,
  ⟨⟨«s142.050», "", none⟩, ⟨«s142.040», "", none⟩⟩,
  ⟨⟨«s142.060», "", none⟩, ⟨«s142.040», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T142.Refs0
