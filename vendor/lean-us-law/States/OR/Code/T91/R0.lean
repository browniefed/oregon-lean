import States.OR.Code.T100.S0
import States.OR.Code.T105.S0
import States.OR.Code.T457.S0
import States.OR.Code.T479.S0
import States.OR.Code.T90.S0
import States.OR.Code.T91.S0

namespace States.OR.Code.T91.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s91.010», "", none⟩, ⟨T105.«s105.115», "", none⟩⟩,
  ⟨⟨«s91.010», "", none⟩, ⟨T105.«s105.120», "", none⟩⟩,
  ⟨⟨«s91.100», "", none⟩, ⟨«s91.050», "", none⟩⟩,
  ⟨⟨«s91.110», "", none⟩, ⟨«s91.050», "", none⟩⟩,
  ⟨⟨«s91.110», "", none⟩, ⟨T105.«s105.120», "", none⟩⟩,
  ⟨⟨«s91.120», "", none⟩, ⟨T90.«s90.110», "7", some 6⟩⟩,
  ⟨⟨«s91.120», "", none⟩, ⟨T105.«s105.100», "", none⟩⟩,
  ⟨⟨«s91.122», "1", some 0⟩, ⟨T90.«s90.100», "", none⟩⟩,
  ⟨⟨«s91.122», "2", some 1⟩, ⟨T105.«s105.100», "", none⟩⟩,
  ⟨⟨«s91.130», "", none⟩, ⟨T90.«s90.110», "2", some 1⟩⟩,
  ⟨⟨«s91.130», "", none⟩, ⟨T105.«s105.100», "", none⟩⟩,
  ⟨⟨«s91.140», "", none⟩, ⟨T90.«s90.100», "", none⟩⟩,
  ⟨⟨«s91.140», "", none⟩, ⟨T105.«s105.100», "", none⟩⟩,
  ⟨⟨«s91.225», "2", some 1⟩, ⟨«s91.225», "3", some 2⟩⟩,
  ⟨⟨«s91.225», "3", some 2⟩, ⟨T457.«s457.035», "", none⟩⟩,
  ⟨⟨«s91.225», "4", some 3⟩, ⟨T100.«s100.305», "", none⟩⟩,
  ⟨⟨«s91.225», "4", some 3⟩, ⟨T90.«s90.493», "", none⟩⟩,
  ⟨⟨«s91.225», "6", some 5⟩, ⟨T90.«s90.100», "", none⟩⟩,
  ⟨⟨«s91.240», "2", some 1⟩, ⟨«s91.240», "1", some 0⟩⟩,
  ⟨⟨«s91.240», "3", some 2⟩, ⟨«s91.240», "1", some 0⟩⟩,
  ⟨⟨«s91.245», "", none⟩, ⟨«s91.240», "1", some 0⟩⟩,
  ⟨⟨«s91.255», "8", some 7⟩, ⟨«s91.255», "5", some 4⟩⟩,
  ⟨⟨«s91.255», "8", some 7⟩, ⟨«s91.255», "6", some 5⟩⟩,
  ⟨⟨«s91.255», "9", some 8⟩, ⟨«s91.255», "7", some 6⟩⟩,
  ⟨⟨«s91.265», "5/b", some 9⟩, ⟨T479.«s479.530», "", none⟩⟩,
  ⟨⟨«s91.265», "5/f/B", some 17⟩, ⟨«s91.265», "5/f/A/i", some 15⟩⟩,
  ⟨⟨«s91.265», "6", some 18⟩, ⟨T479.«s479.540», "", none⟩⟩,
  ⟨⟨«s91.265», "6", some 18⟩, ⟨T479.«s479.530», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T91.Refs0
