import States.OR.Code.T192.S0
import States.OR.Code.T198.S0
import States.OR.Code.T255.S0
import States.OR.Code.T287A.S0
import States.OR.Code.T295.S0
import States.OR.Code.T308.S0
import States.OR.Code.T555.S0

namespace States.OR.Code.T555.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s555.020», "", none⟩, ⟨«s555.010», "", none⟩⟩,
  ⟨⟨«s555.030», "1", some 0⟩, ⟨«s555.010», "", none⟩⟩,
  ⟨⟨«s555.030», "2", some 1⟩, ⟨«s555.010», "", none⟩⟩,
  ⟨⟨«s555.030», "5", some 4⟩, ⟨«s555.010», "", none⟩⟩,
  ⟨⟨«s555.040», "", none⟩, ⟨«s555.050», "", none⟩⟩,
  ⟨⟨«s555.050», "1", some 0⟩, ⟨«s555.010», "", none⟩⟩,
  ⟨⟨«s555.110», "", none⟩, ⟨«s555.010», "", none⟩⟩,
  ⟨⟨«s555.120», "", none⟩, ⟨«s555.010», "", none⟩⟩,
  ⟨⟨«s555.130», "", none⟩, ⟨«s555.010», "", none⟩⟩,
  ⟨⟨«s555.150», "", none⟩, ⟨«s555.010», "", none⟩⟩,
  ⟨⟨«s555.160», "", none⟩, ⟨«s555.010», "", none⟩⟩,
  ⟨⟨«s555.171», "", none⟩, ⟨«s555.170», "", none⟩⟩,
  ⟨⟨«s555.180», "", none⟩, ⟨«s555.010», "", none⟩⟩,
  ⟨⟨«s555.310», "", none⟩, ⟨«s555.310», "", none⟩⟩,
  ⟨⟨«s555.330», "", none⟩, ⟨«s555.310», "", none⟩⟩,
  ⟨⟨«s555.340», "1", some 0⟩, ⟨«s555.350», "", none⟩⟩,
  ⟨⟨«s555.340», "3", some 2⟩, ⟨«s555.310», "", none⟩⟩,
  ⟨⟨«s555.350», "", none⟩, ⟨«s555.340», "", none⟩⟩,
  ⟨⟨«s555.350», "", none⟩, ⟨«s555.320», "", none⟩⟩,
  ⟨⟨«s555.350», "", none⟩, ⟨«s555.380», "", none⟩⟩,
  ⟨⟨«s555.360», "", none⟩, ⟨«s555.310», "", none⟩⟩,
  ⟨⟨«s555.380», "2", some 1⟩, ⟨«s555.310», "", none⟩⟩,
  ⟨⟨«s555.410», "", none⟩, ⟨«s555.340», "", none⟩⟩,
  ⟨⟨«s555.410», "", none⟩, ⟨«s555.360», "", none⟩⟩,
  ⟨⟨«s555.410», "", none⟩, ⟨«s555.380», "", none⟩⟩,
  ⟨⟨«s555.500», "1", some 0⟩, ⟨«s555.500», "", none⟩⟩,
  ⟨⟨«s555.500», "1", some 0⟩, ⟨T198.«s198.705», "", none⟩⟩,
  ⟨⟨«s555.507», "5", some 11⟩, ⟨«s555.514», "", none⟩⟩,
  ⟨⟨«s555.507», "6", some 12⟩, ⟨T198.«s198.320», "", none⟩⟩,
  ⟨⟨«s555.514», "3", some 4⟩, ⟨«s555.514», "2", some 1⟩⟩,
  ⟨⟨«s555.521», "1", some 0⟩, ⟨T295.«s295.001», "", none⟩⟩,
  ⟨⟨«s555.521», "4/b", some 5⟩, ⟨T192.«s192.311», "", none⟩⟩,
  ⟨⟨«s555.528», "1", some 0⟩, ⟨T287A.«s287A.300», "", none⟩⟩,
  ⟨⟨«s555.528», "2/a", some 2⟩, ⟨T308.«s308.207», "", none⟩⟩,
  ⟨⟨«s555.528», "2/b", some 3⟩, ⟨T308.«s308.207», "", none⟩⟩,
  ⟨⟨«s555.535», "2", some 3⟩, ⟨T255.«s255.135», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T555.Refs0
