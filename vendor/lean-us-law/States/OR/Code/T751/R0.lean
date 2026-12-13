import States.OR.Code.T171.S0
import States.OR.Code.T192.S0
import States.OR.Code.T292.S0
import States.OR.Code.T751.S0

namespace States.OR.Code.T751.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s751.001», "1/a", some 1⟩, ⟨«s751.002», "2", some 5⟩⟩,
  ⟨⟨«s751.001», "1/b", some 2⟩, ⟨«s751.002», "3/a", some 17⟩⟩,
  ⟨⟨«s751.001», "4", some 10⟩, ⟨T171.«s171.562», "", none⟩⟩,
  ⟨⟨«s751.001», "4", some 10⟩, ⟨T171.«s171.565», "", none⟩⟩,
  ⟨⟨«s751.001», "5", some 11⟩, ⟨T292.«s292.495», "", none⟩⟩,
  ⟨⟨«s751.001», "10/b", some 18⟩, ⟨T292.«s292.495», "", none⟩⟩,
  ⟨⟨«s751.001», "11/c", some 22⟩, ⟨«s751.002», "3", some 16⟩⟩,
  ⟨⟨«s751.002», "2", some 5⟩, ⟨«s751.001», "", none⟩⟩,
  ⟨⟨«s751.002», "3", some 16⟩, ⟨«s751.002», "4", some 42⟩⟩,
  ⟨⟨«s751.002», "3/d", some 28⟩, ⟨«s751.002», "1", some 0⟩⟩,
  ⟨⟨«s751.002», "4", some 42⟩, ⟨T192.«s192.245», "", none⟩⟩,
  ⟨⟨«s751.101», "2", some 1⟩, ⟨T192.«s192.245», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T751.Refs0
