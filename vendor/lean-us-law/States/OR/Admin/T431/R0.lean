import States.OR.Admin.T431.S0
import States.OR.Code.T414.S0
import States.OR.Code.T731.S0

namespace States.OR.Admin.T431.Refs0
open UsLaw States.OR.Admin

noncomputable def r0 : List Ref := [
  ⟨⟨«s431-121-2000», "6", some 10⟩, ⟨States.OR.Code.T414.«s414.312», "4/e", some 22⟩⟩,
  ⟨⟨«s431-121-2000», "10/a", some 15⟩, ⟨States.OR.Code.T414.«s414.312», "4", some 17⟩⟩,
  ⟨⟨«s431-121-2000», "10/b", some 16⟩, ⟨States.OR.Code.T414.«s414.312», "4/e", some 22⟩⟩,
  ⟨⟨«s431-121-2000», "", none⟩, ⟨States.OR.Code.T414.«s414.320», "", none⟩⟩,
  ⟨⟨«s431-121-2000», "", none⟩, ⟨States.OR.Code.T414.«s414.312», "", none⟩⟩,
  ⟨⟨«s431-121-2005», "3", some 9⟩, ⟨States.OR.Code.T414.«s414.312», "4", some 17⟩⟩,
  ⟨⟨«s431-121-2005», "3", some 9⟩, ⟨States.OR.Code.T731.«s731.036», "6", some 5⟩⟩,
  ⟨⟨«s431-121-2005», "", none⟩, ⟨States.OR.Code.T414.«s414.320», "", none⟩⟩,
  ⟨⟨«s431-121-2005», "", none⟩, ⟨States.OR.Code.T414.«s414.312», "", none⟩⟩,
  ⟨⟨«s431-121-2010», "", none⟩, ⟨States.OR.Code.T414.«s414.320», "", none⟩⟩,
  ⟨⟨«s431-121-2010», "", none⟩, ⟨States.OR.Code.T414.«s414.312», "", none⟩⟩,
  ⟨⟨«s431-121-2020», "", none⟩, ⟨States.OR.Code.T414.«s414.320», "", none⟩⟩,
  ⟨⟨«s431-121-2020», "", none⟩, ⟨States.OR.Code.T414.«s414.312», "", none⟩⟩,
  ⟨⟨«s431-121-2030», "", none⟩, ⟨States.OR.Code.T414.«s414.320», "", none⟩⟩,
  ⟨⟨«s431-121-2030», "", none⟩, ⟨States.OR.Code.T414.«s414.312», "", none⟩⟩,
  ⟨⟨«s431-121-2050», "", none⟩, ⟨States.OR.Code.T414.«s414.320», "", none⟩⟩,
  ⟨⟨«s431-121-2050», "", none⟩, ⟨States.OR.Code.T414.«s414.312», "", none⟩⟩,
  ⟨⟨«s431-121-2065», "", none⟩, ⟨States.OR.Code.T414.«s414.312», "", none⟩⟩,
  ⟨⟨«s431-121-2065», "", none⟩, ⟨States.OR.Code.T414.«s414.314», "", none⟩⟩,
  ⟨⟨«s431-121-2065», "", none⟩, ⟨States.OR.Code.T414.«s414.318», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Admin.T431.Refs0
