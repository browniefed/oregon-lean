import States.OR.Admin.T813.S0
import States.OR.Admin.T813.S1
import States.OR.Admin.T813.S2
import States.OR.Code.T458.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T813.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s813-030-0068», "1", some 0⟩, ⟨«s813-030-0010», "", none⟩⟩,
  ⟨⟨«s813-110-0013», "1/b/C", some 5⟩, ⟨«s813-110-0013», "", none⟩⟩,
  ⟨⟨«s813-110-0013», "1/b/D", some 6⟩, ⟨«s813-110-0013», "", none⟩⟩,
  ⟨⟨«s813-110-0013», "1/b/E", some 7⟩, ⟨«s813-110-0013», "", none⟩⟩,
  ⟨⟨«s813-300-0120», "1", some 0⟩, ⟨States.OR.Code.T458.«s458.685», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T813.Coarse0
