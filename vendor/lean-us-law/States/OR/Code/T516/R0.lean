import States.OR.Code.T171.S0
import States.OR.Code.T174.S0
import States.OR.Code.T291.S0
import States.OR.Code.T292.S0
import States.OR.Code.T293.S0
import States.OR.Code.T468B.S0
import States.OR.Code.T516.S0
import States.OR.Code.T517.S0

namespace States.OR.Code.T516.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s516.010», "1", some 0⟩, ⟨«s516.080», "", none⟩⟩,
  ⟨⟨«s516.010», "2", some 1⟩, ⟨«s516.020», "", none⟩⟩,
  ⟨⟨«s516.035», "6", some 7⟩, ⟨T174.«s174.109», "", none⟩⟩,
  ⟨⟨«s516.061», "2/a", some 2⟩, ⟨«s516.070», "5", some 4⟩⟩,
  ⟨⟨«s516.061», "2/a", some 2⟩, ⟨«s516.061», "1", some 0⟩⟩,
  ⟨⟨«s516.061», "2/d", some 5⟩, ⟨«s516.061», "1", some 0⟩⟩,
  ⟨⟨«s516.061», "3", some 6⟩, ⟨«s516.070», "5", some 4⟩⟩,
  ⟨⟨«s516.070», "2", some 1⟩, ⟨T517.«s517.840», "6", some 5⟩⟩,
  ⟨⟨«s516.070», "2", some 1⟩, ⟨«s516.070», "1", some 0⟩⟩,
  ⟨⟨«s516.070», "3", some 2⟩, ⟨T293.«s293.701», "", none⟩⟩,
  ⟨⟨«s516.070», "4", some 3⟩, ⟨T517.«s517.800», "", none⟩⟩,
  ⟨⟨«s516.070», "4", some 3⟩, ⟨T517.«s517.702», "", none⟩⟩,
  ⟨⟨«s516.070», "4", some 3⟩, ⟨«s516.070», "1", some 0⟩⟩,
  ⟨⟨«s516.070», "5", some 4⟩, ⟨«s516.061», "", none⟩⟩,
  ⟨⟨«s516.070», "5", some 4⟩, ⟨«s516.070», "1", some 0⟩⟩,
  ⟨⟨«s516.080», "2/b", some 3⟩, ⟨T171.«s171.562», "", none⟩⟩,
  ⟨⟨«s516.080», "2/b", some 3⟩, ⟨T171.«s171.565», "", none⟩⟩,
  ⟨⟨«s516.080», "4", some 5⟩, ⟨T292.«s292.495», "", none⟩⟩,
  ⟨⟨«s516.090», "1/f", some 6⟩, ⟨«s516.035», "6", some 7⟩⟩,
  ⟨⟨«s516.090», "1/f", some 6⟩, ⟨«s516.030», "", none⟩⟩,
  ⟨⟨«s516.100», "1", some 0⟩, ⟨«s516.030», "", none⟩⟩,
  ⟨⟨«s516.100», "2/b", some 3⟩, ⟨«s516.100», "2/a", some 2⟩⟩,
  ⟨⟨«s516.130», "1", some 0⟩, ⟨T291.«s291.011», "", none⟩⟩,
  ⟨⟨«s516.133», "2/d", some 5⟩, ⟨«s516.100», "", none⟩⟩,
  ⟨⟨«s516.133», "3/b", some 8⟩, ⟨«s516.133», "1", some 0⟩⟩,
  ⟨⟨«s516.133», "3/b", some 8⟩, ⟨«s516.133», "2", some 1⟩⟩,
  ⟨⟨«s516.135», "1", some 0⟩, ⟨T468B.«s468B.155», "", none⟩⟩,
  ⟨⟨«s516.135», "2", some 1⟩, ⟨T468B.«s468B.167», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T516.Refs0
