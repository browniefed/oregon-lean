import States.OR.Admin.T171.S0
import States.OR.Code.T183.S0

namespace States.OR.Admin.T171.Refs0
open UsLaw States.OR.Admin

noncomputable def r0 : List Ref := [
  ⟨⟨«s171-001-0005», "", none⟩, ⟨States.OR.Code.T183.«s183.341», "2", some 1⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T171.Refs0
