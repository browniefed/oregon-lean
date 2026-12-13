import States.OR.Const.TI.S0

namespace States.OR.Const.TI.Refs0
open UsLaw States.OR.Const

noncomputable def r0 : List Ref := [
  ⟨⟨«s42», "2", some 8⟩, ⟨«s42», "3", some 9⟩⟩,
  ⟨⟨«s42», "2", some 8⟩, ⟨«s42», "4", some 15⟩⟩,
  ⟨⟨«s43», "2", some 3⟩, ⟨«s43», "4/b", some 9⟩⟩,
  ⟨⟨«s43», "2", some 3⟩, ⟨«s43», "5", some 10⟩⟩,
  ⟨⟨«s43», "5/a", some 11⟩, ⟨«s43», "3/a", some 5⟩⟩,
  ⟨⟨«s46», "2", some 1⟩, ⟨«s20», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Const.TI.Refs0
