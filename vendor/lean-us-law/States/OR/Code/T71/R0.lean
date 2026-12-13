import States.OR.Code.T71.S0
import States.OR.Code.T72.S0
import States.OR.Code.T74.S0
import States.OR.Code.T74A.S0
import States.OR.Code.T75.S0
import States.OR.Code.T77.S0
import States.OR.Code.T78.S0
import States.OR.Code.T79A.S0
import States.OR.Code.T80.S0

namespace States.OR.Code.T71.Refs0
open UsLaw States.OR.Code

noncomputable def r0 : List Ref := [
  ⟨⟨«s71.1010», "1", some 0⟩, ⟨T80.«s80.1010», "", none⟩⟩,
  ⟨⟨«s71.2010», "2/c", some 4⟩, ⟨«s71.3030», "", none⟩⟩,
  ⟨⟨«s71.2010», "2/v/C", some 34⟩, ⟨T77.«s77.1060», "7", some 25⟩⟩,
  ⟨⟨«s71.2010», "2/jj/B", some 53⟩, ⟨T72.«s72.4010», "", none⟩⟩,
  ⟨⟨«s71.2010», "2/jj/C", some 54⟩, ⟨T72.«s72.5050», "", none⟩⟩,
  ⟨⟨«s71.2010», "2/jj/D", some 55⟩, ⟨T72.«s72.4010», "", none⟩⟩,
  ⟨⟨«s71.2010», "2/jj/E", some 56⟩, ⟨«s71.2030», "", none⟩⟩,
  ⟨⟨«s71.2010», "2/kk/B", some 59⟩, ⟨«s71.2010», "2/kk/A", some 58⟩⟩,
  ⟨⟨«s71.2020», "1", some 0⟩, ⟨«s71.2020», "6", some 10⟩⟩,
  ⟨⟨«s71.2020», "5", some 7⟩, ⟨«s71.2020», "6", some 10⟩⟩,
  ⟨⟨«s71.2040», "", none⟩, ⟨T80.«s80.1010», "", none⟩⟩,
  ⟨⟨«s71.3010», "2", some 1⟩, ⟨«s71.3010», "1", some 0⟩⟩,
  ⟨⟨«s71.3010», "2", some 1⟩, ⟨«s71.3010», "3", some 2⟩⟩,
  ⟨⟨«s71.3010», "3/a", some 3⟩, ⟨T72.«s72.4020», "", none⟩⟩,
  ⟨⟨«s71.3010», "3/c", some 5⟩, ⟨T74.«s74.1020», "", none⟩⟩,
  ⟨⟨«s71.3010», "3/d", some 6⟩, ⟨T74A.«s74A.5070», "", none⟩⟩,
  ⟨⟨«s71.3010», "3/e", some 7⟩, ⟨T75.«s75.1160», "", none⟩⟩,
  ⟨⟨«s71.3010», "3/f", some 8⟩, ⟨T78.«s78.1100», "", none⟩⟩,
  ⟨⟨«s71.3010», "3/g", some 9⟩, ⟨T79A.«s79A.3010», "", none⟩⟩,
  ⟨⟨«s71.3010», "3/h", some 10⟩, ⟨T80.«s80.1070», "", none⟩⟩,
  ⟨⟨«s71.3020», "1", some 0⟩, ⟨«s71.3020», "2", some 1⟩⟩,
  ⟨⟨«s71.3030», "5", some 6⟩, ⟨«s71.3030», "6", some 10⟩⟩,
  ⟨⟨«s71.3030», "6", some 10⟩, ⟨T72.«s72.2090», "", none⟩⟩,
  ⟨⟨«s71.3080», "2", some 1⟩, ⟨«s71.3080», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end States.OR.Code.T71.Refs0
