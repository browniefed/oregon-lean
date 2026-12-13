import States.OR.Admin.T860.S0
import States.OR.Admin.T860.S1
import States.OR.Admin.T860.S2
import States.OR.Code.T757.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T860.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s860-021-0408», "8", some 69⟩, ⟨«s860-021-0408», "", none⟩⟩,
  ⟨⟨«s860-021-0410», "3", some 8⟩, ⟨«s860-021-0410», "", none⟩⟩,
  ⟨⟨«s860-021-0410», "6", some 16⟩, ⟨«s860-021-0410», "", none⟩⟩,
  ⟨⟨«s860-021-0415», "6", some 7⟩, ⟨«s860-021-0415», "", none⟩⟩,
  ⟨⟨«s860-027-0032», "2", some 4⟩, ⟨«s860-027-0030», "", none⟩⟩,
  ⟨⟨«s860-033-0021», "1/a", some 1⟩, ⟨«s860-033-0021», "", none⟩⟩,
  ⟨⟨«s860-034-0140», "3/b", some 8⟩, ⟨«s860-034-0140», "", none⟩⟩,
  ⟨⟨«s860-037-0035», "3/b", some 8⟩, ⟨«s860-037-0035», "", none⟩⟩,
  ⟨⟨«s860-037-0110», "6", some 7⟩, ⟨«s860-037-0110», "", none⟩⟩,
  ⟨⟨«s860-038-0080», "4", some 40⟩, ⟨States.OR.Code.T757.«s757.603», "", none⟩⟩,
  ⟨⟨«s860-038-0080», "6/c", some 48⟩, ⟨«s860-038-0080», "", none⟩⟩,
  ⟨⟨«s860-089-0400», "4", some 7⟩, ⟨«s860-089-0250», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T860.Coarse0
