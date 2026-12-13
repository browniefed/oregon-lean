import States.OR.Code.T181A.S0
import States.OR.Code.T270.S0
import States.OR.Code.T273.S0
import States.OR.Code.T276.S0
import States.OR.Code.T279A.S0
import States.OR.Code.T283.S0
import States.OR.Code.T305.S0
import States.OR.Code.T396.S0
import States.OR.Code.T399.S0

namespace States.OR.Code.T396.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s396.128», "1", some 0⟩, ⟨«s396.125», "", none⟩⟩,
  ⟨⟨«s396.128», "2", some 1⟩, ⟨«s396.125», "", none⟩⟩,
  ⟨⟨«s396.140», "2", some 1⟩, ⟨«s396.135», "", none⟩⟩,
  ⟨⟨«s396.160», "2", some 1⟩, ⟨T399.«s399.035», "", none⟩⟩,
  ⟨⟨«s396.160», "14", some 13⟩, ⟨«s396.125», "1", some 0⟩⟩,
  ⟨⟨«s396.310», "", none⟩, ⟨«s396.305», "", none⟩⟩,
  ⟨⟨«s396.310», "", none⟩, ⟨«s396.505», "", none⟩⟩,
  ⟨⟨«s396.315», "1", some 0⟩, ⟨«s396.150», "", none⟩⟩,
  ⟨⟨«s396.332», "", none⟩, ⟨T181A.«s181A.195», "", none⟩⟩,
  ⟨⟨«s396.332», "2", some 5⟩, ⟨«s396.105», "", none⟩⟩,
  ⟨⟨«s396.338», "", none⟩, ⟨«s396.337», "", none⟩⟩,
  ⟨⟨«s396.345», "", none⟩, ⟨T279A.«s279A.280», "", none⟩⟩,
  ⟨⟨«s396.345», "", none⟩, ⟨T279A.«s279A.285», "", none⟩⟩,
  ⟨⟨«s396.345», "", none⟩, ⟨T283.«s283.110», "", none⟩⟩,
  ⟨⟨«s396.355», "3", some 4⟩, ⟨«s396.355», "2", some 1⟩⟩,
  ⟨⟨«s396.360», "2", some 1⟩, ⟨«s396.360», "1", some 0⟩⟩,
  ⟨⟨«s396.362», "2", some 1⟩, ⟨«s396.362», "1", some 0⟩⟩,
  ⟨⟨«s396.364», "", none⟩, ⟨T305.«s305.690», "", none⟩⟩,
  ⟨⟨«s396.364», "", none⟩, ⟨«s396.362», "", none⟩⟩,
  ⟨⟨«s396.505», "", none⟩, ⟨«s396.505», "", none⟩⟩,
  ⟨⟨«s396.515», "1", some 0⟩, ⟨«s396.515», "4", some 3⟩⟩,
  ⟨⟨«s396.515», "3", some 2⟩, ⟨«s396.505», "", none⟩⟩,
  ⟨⟨«s396.520», "", none⟩, ⟨«s396.515», "", none⟩⟩,
  ⟨⟨«s396.520», "", none⟩, ⟨T270.«s270.020», "", none⟩⟩,
  ⟨⟨«s396.520», "", none⟩, ⟨T273.«s273.225», "", none⟩⟩,
  ⟨⟨«s396.535», "1", some 0⟩, ⟨T276.«s276.428», "", none⟩⟩,
  ⟨⟨«s396.535», "1", some 0⟩, ⟨T276.«s276.429», "", none⟩⟩,
  ⟨⟨«s396.540», "5", some 4⟩, ⟨T399.«s399.460», "", none⟩⟩,
  ⟨⟨«s396.545», "5", some 4⟩, ⟨«s396.505», "", none⟩⟩,
  ⟨⟨«s396.560», "", none⟩, ⟨«s396.555», "", none⟩⟩,
  ⟨⟨«s396.560», "", none⟩, ⟨«s396.565», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T396.Refs0
