import States.OR.Admin.T413.S0
import States.OR.Admin.T413.S1
import States.OR.Admin.T413.S2

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T413.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s413-010-0065», "7/a", some 19⟩, ⟨«s413-010-0065», "", none⟩⟩,
  ⟨⟨«s413-020-0080», "5/f", some 12⟩, ⟨«s413-020-0080», "", none⟩⟩,
  ⟨⟨«s413-020-0230», "8/a", some 31⟩, ⟨«s413-090-0010», "", none⟩⟩,
  ⟨⟨«s413-020-0230», "8/b", some 32⟩, ⟨«s413-090-0010», "", none⟩⟩,
  ⟨⟨«s413-070-0918», "4", some 11⟩, ⟨«s413-070-0918», "", none⟩⟩,
  ⟨⟨«s413-070-0939», "3/f/B/iii", some 31⟩, ⟨«s413-070-0939», "", none⟩⟩,
  ⟨⟨«s413-130-0070», "4/c", some 31⟩, ⟨«s413-130-0070», "", none⟩⟩,
  ⟨⟨«s413-200-0394», "4", some 10⟩, ⟨«s413-200-0292», "", none⟩⟩,
  ⟨⟨«s413-203-0035», "9/g", some 46⟩, ⟨«s413-203-0035», "", none⟩⟩,
  ⟨⟨«s413-203-0080», "2/f", some 7⟩, ⟨«s413-203-0080», "", none⟩⟩,
  ⟨⟨«s413-205-0020», "7/b", some 26⟩, ⟨«s413-205-0020», "", none⟩⟩,
  ⟨⟨«s413-205-0022», "5/a", some 27⟩, ⟨«s413-205-0022», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T413.Coarse0
