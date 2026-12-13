import States.OR.Code.T622.S0
import States.OR.Code.T780.S0

namespace States.OR.Code.T780.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s780.010», "", none⟩, ⟨«s780.010», "", none⟩⟩,
  ⟨⟨«s780.010», "", none⟩, ⟨«s780.020», "", none⟩⟩,
  ⟨⟨«s780.020», "", none⟩, ⟨«s780.010», "", none⟩⟩,
  ⟨⟨«s780.030», "", none⟩, ⟨«s780.010», "", none⟩⟩,
  ⟨⟨«s780.060», "", none⟩, ⟨T622.«s622.210», "", none⟩⟩,
  ⟨⟨«s780.060», "", none⟩, ⟨T622.«s622.320», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T780.Refs0
