import States.OR.Code.T506.S0
import States.OR.Code.T511.S0
import States.OR.Code.T622.S0

namespace States.OR.Code.T511.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s511.006», "", none⟩, ⟨T506.«s506.001», "", none⟩⟩,
  ⟨⟨«s511.060», "", none⟩, ⟨«s511.070», "", none⟩⟩,
  ⟨⟨«s511.640», "", none⟩, ⟨T622.«s622.210», "", none⟩⟩,
  ⟨⟨«s511.640», "", none⟩, ⟨T622.«s622.320», "", none⟩⟩,
  ⟨⟨«s511.806», "2", some 1⟩, ⟨«s511.806», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T511.Refs0
