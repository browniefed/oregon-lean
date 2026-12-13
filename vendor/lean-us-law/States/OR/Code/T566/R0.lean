import States.OR.Code.T566.S0

namespace States.OR.Code.T566.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s566.310», "", none⟩, ⟨«s566.310», "", none⟩⟩,
  ⟨⟨«s566.340», "", none⟩, ⟨«s566.330», "", none⟩⟩,
  ⟨⟨«s566.350», "1/a", some 1⟩, ⟨«s566.310», "", none⟩⟩,
  ⟨⟨«s566.350», "1/b", some 2⟩, ⟨«s566.310», "", none⟩⟩,
  ⟨⟨«s566.350», "1/c/B", some 5⟩, ⟨«s566.310», "", none⟩⟩,
  ⟨⟨«s566.350», "2", some 6⟩, ⟨«s566.330», "", none⟩⟩,
  ⟨⟨«s566.360», "", none⟩, ⟨«s566.310», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T566.Refs0
