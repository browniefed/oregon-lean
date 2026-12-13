import States.OR.Admin.T976.S0
import States.OR.Code.T183.S0
import States.OR.Code.T284.S0
import States.OR.Code.T805.S0

namespace States.OR.Admin.T976.Refs0
open UsLaw States.OR.Admin

noncomputable def r0 : List Ref := [
  ⟨⟨«s976-001-0010», "1", some 0⟩, ⟨States.OR.Code.T183.«s183.360», "", none⟩⟩,
  ⟨⟨«s976-001-0010», "2", some 1⟩, ⟨States.OR.Code.T183.«s183.335», "8", some 48⟩⟩,
  ⟨⟨«s976-001-0010», "4", some 3⟩, ⟨States.OR.Code.T183.«s183.335», "15", some 67⟩⟩,
  ⟨⟨«s976-001-0010», "", none⟩, ⟨States.OR.Code.T284.«s284.111», "6", some 11⟩⟩,
  ⟨⟨«s976-001-0010», "", none⟩, ⟨States.OR.Code.T183.«s183.341», "", none⟩⟩,
  ⟨⟨«s976-001-0020», "", none⟩, ⟨States.OR.Code.T284.«s284.111», "6", some 11⟩⟩,
  ⟨⟨«s976-001-0020», "", none⟩, ⟨States.OR.Code.T183.«s183.341», "", none⟩⟩,
  ⟨⟨«s976-002-0010», "1", some 0⟩, ⟨States.OR.Code.T805.«s805.274», "1/a", some 1⟩⟩,
  ⟨⟨«s976-002-0010», "", none⟩, ⟨States.OR.Code.T284.«s284.111», "6", some 11⟩⟩,
  ⟨⟨«s976-002-0010», "", none⟩, ⟨States.OR.Code.T805.«s805.274», "3", some 4⟩⟩,
  ⟨⟨«s976-002-0010», "", none⟩, ⟨States.OR.Code.T805.«s805.274», "", none⟩⟩,
  ⟨⟨«s976-002-0020», "1", some 0⟩, ⟨States.OR.Code.T805.«s805.274», "1/b", some 2⟩⟩,
  ⟨⟨«s976-002-0020», "2", some 1⟩, ⟨States.OR.Code.T805.«s805.274», "1/b", some 2⟩⟩,
  ⟨⟨«s976-002-0020», "", none⟩, ⟨States.OR.Code.T284.«s284.111», "6", some 11⟩⟩,
  ⟨⟨«s976-002-0020», "", none⟩, ⟨States.OR.Code.T805.«s805.274», "3", some 4⟩⟩,
  ⟨⟨«s976-002-0020», "", none⟩, ⟨States.OR.Code.T805.«s805.274», "", none⟩⟩,
  ⟨⟨«s976-002-0030», "1", some 0⟩, ⟨«s976-002-0020», "", none⟩⟩,
  ⟨⟨«s976-002-0030», "1", some 0⟩, ⟨States.OR.Code.T805.«s805.274», "1/b", some 2⟩⟩,
  ⟨⟨«s976-002-0030», "", none⟩, ⟨States.OR.Code.T284.«s284.111», "6", some 11⟩⟩,
  ⟨⟨«s976-002-0030», "", none⟩, ⟨States.OR.Code.T805.«s805.274», "3", some 4⟩⟩,
  ⟨⟨«s976-002-0030», "", none⟩, ⟨States.OR.Code.T805.«s805.274», "", none⟩⟩,
  ⟨⟨«s976-002-0040», "", none⟩, ⟨States.OR.Code.T284.«s284.111», "6", some 11⟩⟩,
  ⟨⟨«s976-002-0040», "", none⟩, ⟨States.OR.Code.T805.«s805.274», "3", some 4⟩⟩,
  ⟨⟨«s976-002-0040», "", none⟩, ⟨States.OR.Code.T805.«s805.274», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T976.Refs0
