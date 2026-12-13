import States.OR.Code.T171.S0
import States.OR.Code.T172.S0
import States.OR.Code.T292.S0

namespace States.OR.Code.T172.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s172.010», "4", some 5⟩, ⟨T292.«s292.495», "", none⟩⟩,
  ⟨⟨«s172.110», "3", some 13⟩, ⟨«s172.110», "1", some 0⟩⟩,
  ⟨⟨«s172.110», "5", some 15⟩, ⟨«s172.110», "1/c", some 3⟩⟩,
  ⟨⟨«s172.110», "9", some 19⟩, ⟨«s172.110», "8", some 18⟩⟩,
  ⟨⟨«s172.110», "10", some 20⟩, ⟨T292.«s292.495», "", none⟩⟩,
  ⟨⟨«s172.110», "10", some 20⟩, ⟨T171.«s171.072», "", none⟩⟩,
  ⟨⟨«s172.130», "", none⟩, ⟨«s172.100», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T172.Refs0
