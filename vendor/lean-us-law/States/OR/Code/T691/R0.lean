import States.OR.Code.T292.S0
import States.OR.Code.T676.S0
import States.OR.Code.T691.S0

namespace States.OR.Code.T691.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s691.405», "", none⟩, ⟨«s691.405», "", none⟩⟩,
  ⟨⟨«s691.405», "2", some 5⟩, ⟨«s691.435», "", none⟩⟩,
  ⟨⟨«s691.415», "", none⟩, ⟨«s691.435», "", none⟩⟩,
  ⟨⟨«s691.435», "2", some 1⟩, ⟨T676.«s676.576», "", none⟩⟩,
  ⟨⟨«s691.435», "3/a", some 3⟩, ⟨«s691.405», "", none⟩⟩,
  ⟨⟨«s691.445», "2", some 1⟩, ⟨T676.«s676.576», "", none⟩⟩,
  ⟨⟨«s691.445», "3/b", some 4⟩, ⟨«s691.405», "", none⟩⟩,
  ⟨⟨«s691.465», "", none⟩, ⟨«s691.405», "", none⟩⟩,
  ⟨⟨«s691.465», "2", some 1⟩, ⟨T676.«s676.576», "", none⟩⟩,
  ⟨⟨«s691.475», "1", some 0⟩, ⟨«s691.405», "", none⟩⟩,
  ⟨⟨«s691.477», "", none⟩, ⟨T676.«s676.612», "", none⟩⟩,
  ⟨⟨«s691.477», "", none⟩, ⟨«s691.405», "", none⟩⟩,
  ⟨⟨«s691.485», "3", some 5⟩, ⟨T292.«s292.495», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T691.Refs0
