import States.OR.Admin.T609.S0
import States.OR.Code.T570.S0

namespace States.OR.Admin.T609.Refs0
open UsLaw States.OR.Admin

noncomputable def r0 : List Ref := [
  ⟨⟨«s609-010-0100», "5", some 4⟩, ⟨States.OR.Code.T570.«s570.755», "", none⟩⟩,
  ⟨⟨«s609-010-0100», "", none⟩, ⟨States.OR.Code.T570.«s570.800», "", none⟩⟩,
  ⟨⟨«s609-010-0100», "", none⟩, ⟨States.OR.Code.T570.«s570.810», "", none⟩⟩,
  ⟨⟨«s609-010-0110», "", none⟩, ⟨States.OR.Code.T570.«s570.800», "", none⟩⟩,
  ⟨⟨«s609-010-0110», "", none⟩, ⟨States.OR.Code.T570.«s570.810», "", none⟩⟩,
  ⟨⟨«s609-010-0120», "", none⟩, ⟨States.OR.Code.T570.«s570.800», "", none⟩⟩,
  ⟨⟨«s609-010-0120», "", none⟩, ⟨States.OR.Code.T570.«s570.810», "", none⟩⟩,
  ⟨⟨«s609-010-0130», "", none⟩, ⟨States.OR.Code.T570.«s570.800», "", none⟩⟩,
  ⟨⟨«s609-010-0130», "", none⟩, ⟨States.OR.Code.T570.«s570.810», "", none⟩⟩,
  ⟨⟨«s609-010-0140», "", none⟩, ⟨States.OR.Code.T570.«s570.800», "", none⟩⟩,
  ⟨⟨«s609-010-0140», "", none⟩, ⟨States.OR.Code.T570.«s570.810», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T609.Refs0
