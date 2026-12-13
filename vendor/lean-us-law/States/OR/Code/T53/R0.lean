import States.OR.Code.T131.S0
import States.OR.Code.T133.S0
import States.OR.Code.T135.S0
import States.OR.Code.T137.S0
import States.OR.Code.T167.S0
import States.OR.Code.T18.S0
import States.OR.Code.T293.S0
import States.OR.Code.T51.S0
import States.OR.Code.T52.S0
import States.OR.Code.T53.S0
import States.OR.Code.T54.S0

namespace States.OR.Code.T53.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s53.160», "", none⟩, ⟨T133.«s133.007», "", none⟩⟩,
  ⟨⟨«s53.160», "", none⟩, ⟨T133.«s133.015», "", none⟩⟩,
  ⟨⟨«s53.170», "", none⟩, ⟨T133.«s133.110», "", none⟩⟩,
  ⟨⟨«s53.175», "", none⟩, ⟨T133.«s133.140», "", none⟩⟩,
  ⟨⟨«s53.185», "2", some 1⟩, ⟨«s53.150», "", none⟩⟩,
  ⟨⟨«s53.185», "2", some 1⟩, ⟨T135.«s135.335», "", none⟩⟩,
  ⟨⟨«s53.185», "2", some 1⟩, ⟨T51.«s51.053», "2", some 1⟩⟩,
  ⟨⟨«s53.195», "", none⟩, ⟨T131.«s131.305», "", none⟩⟩,
  ⟨⟨«s53.210», "", none⟩, ⟨T54.«s54.060», "", none⟩⟩,
  ⟨⟨«s53.240», "", none⟩, ⟨T18.«s18.048», "3", some 7⟩⟩,
  ⟨⟨«s53.240», "", none⟩, ⟨T18.«s18.048», "1", some 0⟩⟩,
  ⟨⟨«s53.245», "", none⟩, ⟨T52.«s52.600», "", none⟩⟩,
  ⟨⟨«s53.265», "", none⟩, ⟨«s53.260», "", none⟩⟩,
  ⟨⟨«s53.280», "1", some 0⟩, ⟨T137.«s137.118», "1", some 0⟩⟩,
  ⟨⟨«s53.280», "3", some 4⟩, ⟨T293.«s293.250», "5/d", some 18⟩⟩,
  ⟨⟨«s53.295», "", none⟩, ⟨T135.«s135.230», "", none⟩⟩,
  ⟨⟨«s53.300», "", none⟩, ⟨T135.«s135.230», "", none⟩⟩,
  ⟨⟨«s53.335», "2", some 1⟩, ⟨«s53.335», "1", some 0⟩⟩,
  ⟨⟨«s53.350», "", none⟩, ⟨T167.«s167.315», "", none⟩⟩,
  ⟨⟨«s53.350», "", none⟩, ⟨T167.«s167.340», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T53.Refs0
