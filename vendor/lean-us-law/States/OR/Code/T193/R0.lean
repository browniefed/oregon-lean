import States.OR.Code.T193.S0
import States.OR.Code.T251.S0
import States.OR.Code.T293.S0

namespace States.OR.Code.T193.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s193.010», "", none⟩, ⟨«s193.020», "", none⟩⟩,
  ⟨⟨«s193.010», "3/e/A", some 8⟩, ⟨«s193.010», "3/e/B", some 9⟩⟩,
  ⟨⟨«s193.010», "3/e/B", some 9⟩, ⟨«s193.010», "3/e/A", some 8⟩⟩,
  ⟨⟨«s193.010», "3/f/A", some 11⟩, ⟨«s193.010», "3/f/B", some 12⟩⟩,
  ⟨⟨«s193.010», "3/f/B", some 12⟩, ⟨«s193.010», "3/f/A", some 11⟩⟩,
  ⟨⟨«s193.020», "1", some 0⟩, ⟨«s193.010», "", none⟩⟩,
  ⟨⟨«s193.020», "2", some 1⟩, ⟨«s193.020», "1", some 0⟩⟩,
  ⟨⟨«s193.020», "4", some 5⟩, ⟨«s193.020», "3", some 2⟩⟩,
  ⟨⟨«s193.100», "", none⟩, ⟨T293.«s293.295», "", none⟩⟩,
  ⟨⟨«s193.310», "", none⟩, ⟨«s193.310», "", none⟩⟩,
  ⟨⟨«s193.330», "1", some 0⟩, ⟨«s193.310», "", none⟩⟩,
  ⟨⟨«s193.330», "1", some 0⟩, ⟨T251.«s251.295», "", none⟩⟩,
  ⟨⟨«s193.330», "2", some 1⟩, ⟨«s193.310», "", none⟩⟩,
  ⟨⟨«s193.330», "2", some 1⟩, ⟨T251.«s251.295», "", none⟩⟩,
  ⟨⟨«s193.340», "", none⟩, ⟨«s193.310», "", none⟩⟩,
  ⟨⟨«s193.340», "", none⟩, ⟨T251.«s251.295», "", none⟩⟩,
  ⟨⟨«s193.350», "", none⟩, ⟨«s193.310», "", none⟩⟩,
  ⟨⟨«s193.350», "", none⟩, ⟨T251.«s251.295», "", none⟩⟩,
  ⟨⟨«s193.360», "", none⟩, ⟨T293.«s293.295», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T193.Refs0
