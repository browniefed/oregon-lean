import States.OR.Code.T183.S0
import States.OR.Code.T186.S0

namespace States.OR.Code.T186.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s186.023», "1", some 0⟩, ⟨«s186.020», "", none⟩⟩,
  ⟨⟨«s186.025», "1/a", some 1⟩, ⟨«s186.023», "", none⟩⟩,
  ⟨⟨«s186.025», "1/b", some 2⟩, ⟨«s186.023», "", none⟩⟩,
  ⟨⟨«s186.025», "2", some 3⟩, ⟨T183.«s183.745», "", none⟩⟩,
  ⟨⟨«s186.025», "3/a", some 5⟩, ⟨«s186.023», "", none⟩⟩,
  ⟨⟨«s186.110», "2", some 1⟩, ⟨«s186.110», "1", some 0⟩⟩,
  ⟨⟨«s186.110», "2/a", some 2⟩, ⟨«s186.110», "3/a", some 5⟩⟩,
  ⟨⟨«s186.110», "2/a", some 2⟩, ⟨«s186.110», "3/b", some 6⟩⟩,
  ⟨⟨«s186.110», "2/a", some 2⟩, ⟨«s186.110», "3/c", some 7⟩⟩,
  ⟨⟨«s186.110», "2/b", some 3⟩, ⟨«s186.110», "3/d", some 8⟩⟩,
  ⟨⟨«s186.510», "", none⟩, ⟨«s186.520», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T186.Refs0
