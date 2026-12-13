import States.OR.Code.T28.S0

namespace States.OR.Code.T28.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s28.050», "", none⟩, ⟨«s28.010», "", none⟩⟩,
  ⟨⟨«s28.050», "", none⟩, ⟨«s28.020», "", none⟩⟩,
  ⟨⟨«s28.050», "", none⟩, ⟨«s28.030», "", none⟩⟩,
  ⟨⟨«s28.140», "", none⟩, ⟨«s28.010», "", none⟩⟩,
  ⟨⟨«s28.140», "", none⟩, ⟨«s28.020», "", none⟩⟩,
  ⟨⟨«s28.205», "", none⟩, ⟨«s28.200», "", none⟩⟩,
  ⟨⟨«s28.245», "", none⟩, ⟨«s28.200», "", none⟩⟩,
  ⟨⟨«s28.250», "", none⟩, ⟨«s28.200», "", none⟩⟩,
  ⟨⟨«s28.255», "", none⟩, ⟨«s28.200», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T28.Refs0
