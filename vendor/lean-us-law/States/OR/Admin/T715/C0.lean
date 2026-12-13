import States.OR.Admin.T715.S0
import States.OR.Code.T350.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T715.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s715-030-0030», "1", some 0⟩, ⟨States.OR.Code.T350.«s350.343», "", none⟩⟩,
  ⟨⟨«s715-045-0006», "12/f", some 70⟩, ⟨«s715-045-0009», "", none⟩⟩,
  ⟨⟨«s715-045-0018», "10/b", some 71⟩, ⟨«s715-045-0018», "", none⟩⟩,
  ⟨⟨«s715-045-0029», "9/f", some 16⟩, ⟨«s715-045-0029», "", none⟩⟩,
  ⟨⟨«s715-045-0032», "1/b", some 2⟩, ⟨«s715-045-0029», "", none⟩⟩,
  ⟨⟨«s715-045-0060», "2/e", some 8⟩, ⟨«s715-045-0060», "", none⟩⟩,
  ⟨⟨«s715-045-0200», "2/e", some 6⟩, ⟨«s715-045-0200», "", none⟩⟩,
  ⟨⟨«s715-045-0200», "2/f", some 7⟩, ⟨«s715-045-0200», "", none⟩⟩,
  ⟨⟨«s715-045-0220», "2/c", some 8⟩, ⟨«s715-045-0220», "", none⟩⟩,
  ⟨⟨«s715-102-0005», "2", some 7⟩, ⟨«s715-102-0005», "", none⟩⟩,
  ⟨⟨«s715-102-0005», "3", some 8⟩, ⟨«s715-102-0005», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T715.Coarse0
