import States.OR.Code.T292.S0
import States.OR.Code.T431.S0
import States.OR.Code.T431A.S0
import States.OR.Code.T676.S0
import States.OR.Code.T700.S0

namespace States.OR.Code.T700.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s700.010», "7", some 6⟩, ⟨«s700.030», "", none⟩⟩,
  ⟨⟨«s700.010», "7", some 6⟩, ⟨«s700.053», "", none⟩⟩,
  ⟨⟨«s700.010», "8", some 7⟩, ⟨«s700.035», "", none⟩⟩,
  ⟨⟨«s700.010», "8", some 7⟩, ⟨«s700.062», "", none⟩⟩,
  ⟨⟨«s700.025», "", none⟩, ⟨«s700.020», "2", some 1⟩⟩,
  ⟨⟨«s700.025», "3", some 2⟩, ⟨T431.«s431.001», "", none⟩⟩,
  ⟨⟨«s700.025», "3", some 2⟩, ⟨T431.«s431.705», "", none⟩⟩,
  ⟨⟨«s700.025», "3", some 2⟩, ⟨T431.«s431.990», "", none⟩⟩,
  ⟨⟨«s700.025», "3", some 2⟩, ⟨T431A.«s431A.005», "", none⟩⟩,
  ⟨⟨«s700.025», "8", some 7⟩, ⟨«s700.020», "", none⟩⟩,
  ⟨⟨«s700.030», "1", some 0⟩, ⟨T676.«s676.576», "", none⟩⟩,
  ⟨⟨«s700.030», "2", some 6⟩, ⟨«s700.030», "1/b", some 2⟩⟩,
  ⟨⟨«s700.035», "1", some 0⟩, ⟨T676.«s676.576», "", none⟩⟩,
  ⟨⟨«s700.035», "4", some 5⟩, ⟨«s700.035», "1", some 0⟩⟩,
  ⟨⟨«s700.053», "1", some 0⟩, ⟨T676.«s676.576», "", none⟩⟩,
  ⟨⟨«s700.053», "2", some 6⟩, ⟨«s700.053», "1", some 0⟩⟩,
  ⟨⟨«s700.056», "1", some 0⟩, ⟨«s700.053», "", none⟩⟩,
  ⟨⟨«s700.062», "1", some 0⟩, ⟨T676.«s676.576», "", none⟩⟩,
  ⟨⟨«s700.062», "2", some 3⟩, ⟨«s700.062», "1", some 0⟩⟩,
  ⟨⟨«s700.111», "", none⟩, ⟨T676.«s676.612», "", none⟩⟩,
  ⟨⟨«s700.220», "3", some 5⟩, ⟨T292.«s292.495», "", none⟩⟩,
  ⟨⟨«s700.995», "", none⟩, ⟨«s700.020», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T700.Refs0
