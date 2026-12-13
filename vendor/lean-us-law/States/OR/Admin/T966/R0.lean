import States.OR.Admin.T966.S0
import States.OR.Code.T197.S0
import States.OR.Code.T285A.S0

namespace States.OR.Admin.T966.Refs0
open UsLaw States.OR.Admin

noncomputable def r0 : List Ref := [
  ⟨⟨«s966-100-0100», "", none⟩, ⟨States.OR.Code.T197.«s197.723», "", none⟩⟩,
  ⟨⟨«s966-100-0200», "1", some 0⟩, ⟨States.OR.Code.T285A.«s285A.185», "1", some 0⟩⟩,
  ⟨⟨«s966-100-0200», "3", some 2⟩, ⟨States.OR.Code.T197.«s197.722», "2", some 1⟩⟩,
  ⟨⟨«s966-100-0200», "", none⟩, ⟨States.OR.Code.T197.«s197.723», "", none⟩⟩,
  ⟨⟨«s966-100-0300», "", none⟩, ⟨States.OR.Code.T197.«s197.723», "", none⟩⟩,
  ⟨⟨«s966-100-0400», "", none⟩, ⟨States.OR.Code.T197.«s197.723», "", none⟩⟩,
  ⟨⟨«s966-100-0500», "", none⟩, ⟨States.OR.Code.T197.«s197.723», "", none⟩⟩,
  ⟨⟨«s966-100-0600», "", none⟩, ⟨States.OR.Code.T197.«s197.723», "", none⟩⟩,
  ⟨⟨«s966-100-0700», "", none⟩, ⟨States.OR.Code.T197.«s197.723», "", none⟩⟩,
  ⟨⟨«s966-100-0800», "", none⟩, ⟨States.OR.Code.T197.«s197.723», "", none⟩⟩,
  ⟨⟨«s966-100-0900», "", none⟩, ⟨States.OR.Code.T197.«s197.723», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T966.Refs0
