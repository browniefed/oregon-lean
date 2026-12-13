import States.OR.Admin.T586.S0
import States.OR.Code.T183.S0
import States.OR.Code.T292.S0
import States.OR.Code.T342.S0

namespace States.OR.Admin.T586.Refs0
open UsLaw States.OR.Admin

noncomputable def r0 : List Ref := [
  ⟨⟨«s586-001-0000», "1", some 0⟩, ⟨States.OR.Code.T183.«s183.335», "5", some 31⟩⟩,
  ⟨⟨«s586-001-0000», "1/a", some 1⟩, ⟨States.OR.Code.T183.«s183.360», "", none⟩⟩,
  ⟨⟨«s586-001-0000», "1/b", some 2⟩, ⟨States.OR.Code.T183.«s183.335», "8", some 48⟩⟩,
  ⟨⟨«s586-001-0000», "1/c", some 3⟩, ⟨States.OR.Code.T183.«s183.335», "15", some 67⟩⟩,
  ⟨⟨«s586-001-0000», "", none⟩, ⟨States.OR.Code.T183.«s183.335», "", none⟩⟩,
  ⟨⟨«s586-001-0000», "", none⟩, ⟨States.OR.Code.T183.«s183.341», "4", some 6⟩⟩,
  ⟨⟨«s586-001-0005», "", none⟩, ⟨States.OR.Code.T183.«s183.341», "", none⟩⟩,
  ⟨⟨«s586-010-0010», "", none⟩, ⟨States.OR.Code.T342.«s342.930», "", none⟩⟩,
  ⟨⟨«s586-010-0015», "", none⟩, ⟨States.OR.Code.T342.«s342.805», "", none⟩⟩,
  ⟨⟨«s586-010-0015», "", none⟩, ⟨States.OR.Code.T342.«s342.934», "", none⟩⟩,
  ⟨⟨«s586-010-0020», "", none⟩, ⟨States.OR.Code.T342.«s342.805», "", none⟩⟩,
  ⟨⟨«s586-010-0020», "", none⟩, ⟨States.OR.Code.T342.«s342.934», "", none⟩⟩,
  ⟨⟨«s586-010-0025», "", none⟩, ⟨States.OR.Code.T342.«s342.805», "", none⟩⟩,
  ⟨⟨«s586-010-0030», "", none⟩, ⟨States.OR.Code.T342.«s342.805», "", none⟩⟩,
  ⟨⟨«s586-010-0030», "", none⟩, ⟨States.OR.Code.T342.«s342.934», "", none⟩⟩,
  ⟨⟨«s586-010-0045», "", none⟩, ⟨States.OR.Code.T342.«s342.805», "", none⟩⟩,
  ⟨⟨«s586-010-0045», "", none⟩, ⟨States.OR.Code.T342.«s342.934», "", none⟩⟩,
  ⟨⟨«s586-010-0060», "", none⟩, ⟨States.OR.Code.T292.«s292.495», "", none⟩⟩,
  ⟨⟨«s586-010-0060», "", none⟩, ⟨States.OR.Code.T342.«s342.930», "5", some 16⟩⟩,
  ⟨⟨«s586-010-0060», "", none⟩, ⟨States.OR.Code.T342.«s342.805», "", none⟩⟩,
  ⟨⟨«s586-010-0060», "", none⟩, ⟨States.OR.Code.T342.«s342.934», "", none⟩⟩,
  ⟨⟨«s586-010-0065», "", none⟩, ⟨States.OR.Code.T342.«s342.805», "", none⟩⟩,
  ⟨⟨«s586-010-0065», "", none⟩, ⟨States.OR.Code.T342.«s342.934», "", none⟩⟩,
  ⟨⟨«s586-030-0015», "1/e", some 5⟩, ⟨States.OR.Code.T183.«s183.413», "2", some 1⟩⟩,
  ⟨⟨«s586-030-0032», "3", some 10⟩, ⟨«s586-030-0032», "2", some 1⟩⟩,
  ⟨⟨«s586-030-0044», "1", some 0⟩, ⟨States.OR.Code.T183.«s183.413», "2", some 1⟩⟩,
  ⟨⟨«s586-030-0050», "4", some 3⟩, ⟨States.OR.Code.T342.«s342.905», "4", some 15⟩⟩,
  ⟨⟨«s586-030-0051», "1", some 0⟩, ⟨States.OR.Code.T342.«s342.905», "4", some 15⟩⟩,
  ⟨⟨«s586-030-0051», "", none⟩, ⟨States.OR.Code.T342.«s342.930», "", none⟩⟩,
  ⟨⟨«s586-030-0051», "", none⟩, ⟨States.OR.Code.T342.«s342.905», "", none⟩⟩,
  ⟨⟨«s586-030-0076», "", none⟩, ⟨States.OR.Code.T342.«s342.805», "", none⟩⟩,
  ⟨⟨«s586-030-0076», "", none⟩, ⟨States.OR.Code.T342.«s342.930», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T586.Refs0
