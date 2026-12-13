import States.OR.Code.T198.S0
import States.OR.Code.T255.S0
import States.OR.Code.T265.S0
import States.OR.Code.T308.S0
import States.OR.Code.T97.S0

namespace States.OR.Code.T265.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s265.010», "2", some 1⟩, ⟨T308.«s308.225», "", none⟩⟩,
  ⟨⟨«s265.050», "3", some 2⟩, ⟨«s265.100», "", none⟩⟩,
  ⟨⟨«s265.050», "4", some 3⟩, ⟨T198.«s198.320», "", none⟩⟩,
  ⟨⟨«s265.075», "3", some 2⟩, ⟨«s265.100», "", none⟩⟩,
  ⟨⟨«s265.135», "2", some 3⟩, ⟨T255.«s255.135», "", none⟩⟩,
  ⟨⟨«s265.140», "9", some 8⟩, ⟨T308.«s308.207», "", none⟩⟩,
  ⟨⟨«s265.150», "1", some 0⟩, ⟨«s265.150», "2", some 1⟩⟩,
  ⟨⟨«s265.200», "1/a", some 1⟩, ⟨T97.«s97.010», "", none⟩⟩,
  ⟨⟨«s265.200», "2", some 3⟩, ⟨T198.«s198.750», "", none⟩⟩,
  ⟨⟨«s265.200», "2", some 3⟩, ⟨T198.«s198.755», "", none⟩⟩,
  ⟨⟨«s265.200», "2", some 3⟩, ⟨T198.«s198.760», "", none⟩⟩,
  ⟨⟨«s265.200», "2", some 3⟩, ⟨T198.«s198.765», "", none⟩⟩,
  ⟨⟨«s265.200», "2", some 3⟩, ⟨T198.«s198.775», "", none⟩⟩,
  ⟨⟨«s265.200», "2", some 3⟩, ⟨T198.«s198.850», "", none⟩⟩,
  ⟨⟨«s265.200», "2", some 3⟩, ⟨T198.«s198.855», "", none⟩⟩,
  ⟨⟨«s265.200», "2", some 3⟩, ⟨T198.«s198.857», "", none⟩⟩,
  ⟨⟨«s265.200», "4/d", some 12⟩, ⟨T308.«s308.225», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T265.Refs0
