import States.OR.Admin.T573.S0
import States.OR.Code.T183.S0
import States.OR.Code.T811.S0

namespace States.OR.Admin.T573.Refs0
open UsLaw States.OR.Admin

noncomputable def r0 : List Ref := [
  ⟨⟨«s573-050-0005», "", none⟩, ⟨States.OR.Code.T183.«s183.310», "", none⟩⟩,
  ⟨⟨«s573-050-0025», "16", some 23⟩, ⟨States.OR.Code.T811.«s811.602», "", none⟩⟩,
  ⟨⟨«s573-050-0025», "16", some 23⟩, ⟨States.OR.Code.T811.«s811.605», "", none⟩⟩,
  ⟨⟨«s573-050-0025», "16", some 23⟩, ⟨States.OR.Code.T811.«s811.606», "", none⟩⟩,
  ⟨⟨«s573-050-0025», "16", some 23⟩, ⟨States.OR.Code.T811.«s811.607», "", none⟩⟩,
  ⟨⟨«s573-050-0025», "16", some 23⟩, ⟨States.OR.Code.T811.«s811.615», "", none⟩⟩,
  ⟨⟨«s573-050-0025», "16", some 23⟩, ⟨«s573-050-0020», "", none⟩⟩,
  ⟨⟨«s573-050-0025», "16/a", some 24⟩, ⟨States.OR.Code.T811.«s811.606», "", none⟩⟩,
  ⟨⟨«s573-050-0025», "27/f/C", some 49⟩, ⟨«s573-050-0025», "8", some 7⟩⟩,
  ⟨⟨«s573-050-0045», "1", some 0⟩, ⟨«s573-050-0030», "", none⟩⟩,
  ⟨⟨«s573-050-0045», "3", some 2⟩, ⟨«s573-050-0040», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T573.Refs0
