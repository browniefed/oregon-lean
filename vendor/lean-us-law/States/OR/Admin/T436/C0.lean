import States.OR.Admin.T436.S0
import States.OR.Admin.T436.S1
import States.OR.Code.T656.S0

/-! References whose subdivision is not placed in the structure: each is checked at its section
(the section exists and is in force), so these theorems claim less than those in the R modules. -/

namespace States.OR.Admin.T436.Coarse0
open UsLaw States.OR.Admin

noncomputable def c0 : List Ref := [
  ⟨⟨«s436-001-0023», "1/c", some 3⟩, ⟨«s436-001-0246», "", none⟩⟩,
  ⟨⟨«s436-001-0296», "1", some 0⟩, ⟨«s436-001-0170», "", none⟩⟩,
  ⟨⟨«s436-010-0270», "5/k/B", some 45⟩, ⟨«s436-015-0110», "", none⟩⟩,
  ⟨⟨«s436-015-0008», "6/a", some 19⟩, ⟨«s436-015-0080», "", none⟩⟩,
  ⟨⟨«s436-015-0008», "6/a/A", some 20⟩, ⟨«s436-015-0080», "", none⟩⟩,
  ⟨⟨«s436-015-0008», "6/b", some 23⟩, ⟨«s436-015-0080», "", none⟩⟩,
  ⟨⟨«s436-015-0008», "6/c", some 28⟩, ⟨«s436-015-0080», "", none⟩⟩,
  ⟨⟨«s436-015-0080», "1", some 0⟩, ⟨«s436-015-0008», "", none⟩⟩,
  ⟨⟨«s436-060-0075», "7/b", some 34⟩, ⟨«s436-075-0030», "", none⟩⟩,
  ⟨⟨«s436-060-0170», "", none⟩, ⟨States.OR.Code.T656.«s656.268», "", none⟩⟩,
  ⟨⟨«s436-080-0010», "2/d", some 5⟩, ⟨«s436-001-0030», "", none⟩⟩,
  ⟨⟨«s436-080-0060», "5/d", some 10⟩, ⟨«s436-001-0030», "", none⟩⟩,
  ⟨⟨«s436-120-0147», "", none⟩, ⟨States.OR.Code.T656.«s656.340», "", none⟩⟩,
  ⟨⟨«s436-180-0008», "1", some 0⟩, ⟨«s436-180-0160», "", none⟩⟩,
  ⟨⟨«s436-180-0110», "1", some 0⟩, ⟨«s436-180-0100», "", none⟩⟩,
  ⟨⟨«s436-180-0110», "1", some 0⟩, ⟨«s436-180-0110», "", none⟩⟩,
  ⟨⟨«s436-180-0120», "1", some 0⟩, ⟨«s436-180-0150», "", none⟩⟩,
  ⟨⟨«s436-180-0140», "1", some 0⟩, ⟨«s436-180-0140», "", none⟩⟩,
  ⟨⟨«s436-180-0155», "1", some 0⟩, ⟨«s436-180-0100», "", none⟩⟩]
theorem c0_ok : c0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T436.Coarse0
