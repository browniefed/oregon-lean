import States.OR.Admin.T952.S0
import States.OR.Code.T183.S0
import States.OR.Code.T756.S0
import States.OR.Code.T757.S0
import States.OR.Code.T757.S1

namespace States.OR.Admin.T952.Refs0
open UsLaw States.OR.Admin

noncomputable def r0 : List Ref := [
  ⟨⟨«s952-001-0001», "", none⟩, ⟨States.OR.Code.T757.«s757.552», "", none⟩⟩,
  ⟨⟨«s952-001-0001», "", none⟩, ⟨States.OR.Code.T183.«s183.341», "", none⟩⟩,
  ⟨⟨«s952-001-0003», "1/b", some 2⟩, ⟨States.OR.Code.T183.«s183.335», "8", some 48⟩⟩,
  ⟨⟨«s952-001-0003», "1/c", some 3⟩, ⟨States.OR.Code.T183.«s183.335», "15", some 67⟩⟩,
  ⟨⟨«s952-001-0003», "", none⟩, ⟨States.OR.Code.T183.«s183.341», "", none⟩⟩,
  ⟨⟨«s952-001-0003», "", none⟩, ⟨States.OR.Code.T757.«s757.552», "", none⟩⟩,
  ⟨⟨«s952-001-0003», "", none⟩, ⟨States.OR.Code.T183.«s183.335», "", none⟩⟩,
  ⟨⟨«s952-001-0005», "", none⟩, ⟨States.OR.Code.T757.«s757.547», "1/c", some 19⟩⟩,
  ⟨⟨«s952-001-0005», "", none⟩, ⟨States.OR.Code.T757.«s757.552», "2/c", some 4⟩⟩,
  ⟨⟨«s952-001-0010», "2", some 1⟩, ⟨States.OR.Code.T757.«s757.542», "", none⟩⟩,
  ⟨⟨«s952-001-0010», "10", some 9⟩, ⟨«s952-001-0050», "1", some 0⟩⟩,
  ⟨⟨«s952-001-0010», "15", some 14⟩, ⟨States.OR.Code.T756.«s756.010», "", none⟩⟩,
  ⟨⟨«s952-001-0010», "16", some 15⟩, ⟨States.OR.Code.T757.«s757.542», "3", some 2⟩⟩,
  ⟨⟨«s952-001-0010», "19", some 18⟩, ⟨States.OR.Code.T757.«s757.542», "3", some 2⟩⟩,
  ⟨⟨«s952-001-0010», "23", some 25⟩, ⟨«s952-001-0050», "1", some 0⟩⟩,
  ⟨⟨«s952-001-0010», "", none⟩, ⟨States.OR.Code.T757.«s757.542», "", none⟩⟩,
  ⟨⟨«s952-001-0020», "", none⟩, ⟨«s952-001-0001», "", none⟩⟩,
  ⟨⟨«s952-001-0020», "", none⟩, ⟨States.OR.Code.T757.«s757.552», "", none⟩⟩,
  ⟨⟨«s952-001-0030», "", none⟩, ⟨«s952-001-0020», "", none⟩⟩,
  ⟨⟨«s952-001-0030», "", none⟩, ⟨States.OR.Code.T757.«s757.552», "", none⟩⟩,
  ⟨⟨«s952-001-0040», "", none⟩, ⟨States.OR.Code.T757.«s757.552», "", none⟩⟩,
  ⟨⟨«s952-001-0050», "", none⟩, ⟨States.OR.Code.T757.«s757.552», "", none⟩⟩,
  ⟨⟨«s952-001-0060», "", none⟩, ⟨States.OR.Code.T757.«s757.552», "", none⟩⟩,
  ⟨⟨«s952-001-0070», "12/b", some 24⟩, ⟨«s952-001-0070», "12/a", some 23⟩⟩,
  ⟨⟨«s952-001-0070», "", none⟩, ⟨States.OR.Code.T757.«s757.552», "", none⟩⟩,
  ⟨⟨«s952-001-0080», "1/c", some 3⟩, ⟨«s952-001-0080», "1/c/a", some 4⟩⟩,
  ⟨⟨«s952-001-0080», "1/c", some 3⟩, ⟨«s952-001-0080», "1/b", some 2⟩⟩,
  ⟨⟨«s952-001-0080», "", none⟩, ⟨States.OR.Code.T757.«s757.552», "", none⟩⟩,
  ⟨⟨«s952-001-0090», "2", some 1⟩, ⟨«s952-001-0070», "2", some 4⟩⟩,
  ⟨⟨«s952-001-0090», "9", some 11⟩, ⟨«s952-001-0050», "", none⟩⟩,
  ⟨⟨«s952-001-0090», "", none⟩, ⟨States.OR.Code.T757.«s757.552», "", none⟩⟩,
  ⟨⟨«s952-001-0100», "", none⟩, ⟨States.OR.Code.T757.«s757.542», "", none⟩⟩,
  ⟨⟨«s952-001-0100», "", none⟩, ⟨States.OR.Code.T757.«s757.562», "", none⟩⟩,
  ⟨⟨«s952-001-0100», "", none⟩, ⟨States.OR.Code.T757.«s757.993», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T952.Refs0
