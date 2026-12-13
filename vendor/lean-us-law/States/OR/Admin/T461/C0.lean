import States.OR.Admin.T410.S0
import States.OR.Admin.T461.S0
import States.OR.Admin.T461.S1
import States.OR.Code.T416.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T461.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s461-125-0370», "4", some 13⟩, ⟨«s461-125-0370», "", none⟩⟩,
  ⟨⟨«s461-135-0493», "5/a/B", some 37⟩, ⟨«s461-135-0493», "", none⟩⟩,
  ⟨⟨«s461-135-0701», "4/a", some 4⟩, ⟨T410.«s410-120-1210», "", none⟩⟩,
  ⟨⟨«s461-135-1200», "7/d", some 25⟩, ⟨«s461-135-1200», "", none⟩⟩,
  ⟨⟨«s461-145-0380», "1/e", some 13⟩, ⟨«s461-145-0380», "", none⟩⟩,
  ⟨⟨«s461-155-0210», "1", some 0⟩, ⟨«s461-125-0370», "", none⟩⟩,
  ⟨⟨«s461-160-0420», "5/e", some 39⟩, ⟨«s461-160-0420», "", none⟩⟩,
  ⟨⟨«s461-160-0420», "5/f", some 40⟩, ⟨«s461-160-0420», "", none⟩⟩,
  ⟨⟨«s461-195-0315», "2", some 1⟩, ⟨States.OR.Code.T416.«s416.550», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T461.Coarse0
