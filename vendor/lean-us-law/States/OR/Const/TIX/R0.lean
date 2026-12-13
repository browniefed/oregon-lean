import States.OR.Const.TIX.S0

namespace States.OR.Const.TIX.Refs0
open UsLaw States.OR.Const

noncomputable def r0 : List Ref := [
  ⟨⟨«s3a», "1", some 0⟩, ⟨«s3a», "2", some 3⟩⟩,
  ⟨⟨«s3a», "2", some 3⟩, ⟨«s3a», "1", some 0⟩⟩,
  ⟨⟨«s3a», "2/c", some 6⟩, ⟨«s3a», "1/b", some 2⟩⟩,
  ⟨⟨«s3a», "2/d", some 7⟩, ⟨«s3a», "1/b", some 2⟩⟩,
  ⟨⟨«s3a», "3", some 8⟩, ⟨«s3a», "1", some 0⟩⟩,
  ⟨⟨«s10», "1/2", some 1⟩, ⟨«s10», "1", some 0⟩⟩,
  ⟨⟨«s10», "1/3", some 2⟩, ⟨«s10», "1", some 0⟩⟩,
  ⟨⟨«s14», "4", some 3⟩, ⟨«s14», "3", some 2⟩⟩,
  ⟨⟨«s14», "6/a", some 10⟩, ⟨«s14», "1", some 0⟩⟩,
  ⟨⟨«s14», "6/b", some 11⟩, ⟨«s1a», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Const.TIX.Refs0
