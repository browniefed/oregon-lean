import States.OR.Admin.T690.S0
import States.OR.Admin.T690.S1
import States.OR.Admin.T690.S2
import States.OR.Admin.T690.S3
import States.OR.Code.T537.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T690.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s690-002-0225», "5/f", some 10⟩, ⟨«s690-002-0225», "", none⟩⟩,
  ⟨⟨«s690-005-0050», "6", some 8⟩, ⟨«s690-005-0050», "", none⟩⟩,
  ⟨⟨«s690-093-0090», "2", some 5⟩, ⟨«s690-093-0090», "", none⟩⟩,
  ⟨⟨«s690-200-0050», "50", some 49⟩, ⟨«s690-200-0050», "", none⟩⟩,
  ⟨⟨«s690-230-0040», "2", some 1⟩, ⟨«s690-230-0110», "", none⟩⟩,
  ⟨⟨«s690-240-0010», "40", some 39⟩, ⟨«s690-240-0010», "", none⟩⟩,
  ⟨⟨«s690-385-3150», "3", some 6⟩, ⟨«s690-385-3150», "", none⟩⟩,
  ⟨⟨«s690-507-0635», "", none⟩, ⟨States.OR.Code.T537.«s537.545», "", none⟩⟩,
  ⟨⟨«s690-507-0775», "1", some 0⟩, ⟨States.OR.Code.T537.«s537.545», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T690.Coarse0
