import States.OR.Code.T467.S0
import States.OR.Code.T526.S0

namespace States.OR.Code.T467.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s467.020», "", none⟩, ⟨«s467.131», "", none⟩⟩,
  ⟨⟨«s467.020», "", none⟩, ⟨«s467.133», "", none⟩⟩,
  ⟨⟨«s467.020», "", none⟩, ⟨«s467.030», "", none⟩⟩,
  ⟨⟨«s467.030», "4", some 6⟩, ⟨«s467.131», "", none⟩⟩,
  ⟨⟨«s467.030», "4", some 6⟩, ⟨«s467.133», "", none⟩⟩,
  ⟨⟨«s467.035», "1", some 0⟩, ⟨«s467.060», "", none⟩⟩,
  ⟨⟨«s467.035», "2", some 1⟩, ⟨«s467.035», "1", some 0⟩⟩,
  ⟨⟨«s467.060», "2", some 5⟩, ⟨«s467.060», "1", some 0⟩⟩,
  ⟨⟨«s467.060», "4/d", some 11⟩, ⟨«s467.060», "1/a", some 1⟩⟩,
  ⟨⟨«s467.100», "3", some 4⟩, ⟨«s467.100», "2", some 1⟩⟩,
  ⟨⟨«s467.120», "1", some 0⟩, ⟨«s467.120», "3", some 4⟩⟩,
  ⟨⟨«s467.120», "2/b", some 3⟩, ⟨T526.«s526.324», "1", some 0⟩⟩,
  ⟨⟨«s467.120», "3", some 4⟩, ⟨«s467.120», "1", some 0⟩⟩,
  ⟨⟨«s467.120», "3", some 4⟩, ⟨«s467.120», "2", some 1⟩⟩,
  ⟨⟨«s467.120», "3/a/A", some 8⟩, ⟨«s467.030», "", none⟩⟩,
  ⟨⟨«s467.120», "3/b", some 10⟩, ⟨«s467.030», "", none⟩⟩,
  ⟨⟨«s467.136», "", none⟩, ⟨«s467.131», "", none⟩⟩,
  ⟨⟨«s467.136», "", none⟩, ⟨«s467.133», "", none⟩⟩,
  ⟨⟨«s467.138», "", none⟩, ⟨«s467.131», "", none⟩⟩,
  ⟨⟨«s467.138», "", none⟩, ⟨«s467.133», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T467.Refs0
