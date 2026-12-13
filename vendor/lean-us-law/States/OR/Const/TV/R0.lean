import States.OR.Const.TV.S0

namespace States.OR.Const.TV.Refs0
open UsLaw States.OR.Const

noncomputable def r0 : List Ref := [
  ⟨⟨«s2», "", none⟩, ⟨«s8a», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Const.TV.Refs0
