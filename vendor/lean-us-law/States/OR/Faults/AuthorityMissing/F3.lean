import UsLaw.Kernel.Fault
import States.OR.Admin.T291.S0
import States.OR.Admin.T291.S1
import States.OR.Admin.T309.S0
import States.OR.Admin.T309.S1
import States.OR.Admin.T330.S0
import States.OR.Admin.T330.S1
import States.OR.Admin.T333.S1
import States.OR.Admin.T333.S2
import States.OR.Admin.T333.S5
import States.OR.Admin.T340.S0
import States.OR.Admin.T340.S1
import States.OR.Admin.T340.S2
import States.OR.Admin.T340.S5
import States.OR.Admin.T410.S2
import States.OR.Admin.T411.S0
import States.OR.Admin.T415.S0
import States.OR.Admin.T419.S0
import States.OR.Admin.T629.S0
import States.OR.Admin.T635.S0
import States.OR.Admin.T813.S0
import States.OR.Admin.T813.S1
import States.OR.Admin.T837.S0
import States.OR.Admin.T837.S1
import States.OR.Admin.T845.S1
import States.OR.Admin.T918.S1
import States.OR.Code.T423.Index
import States.OR.Code.T426.Index
import States.OR.Code.T428.Index
import States.OR.Code.T43.Index
import States.OR.Code.T430.Index
import States.OR.Code.T431.Index
import States.OR.Code.T432.Index
import States.OR.Code.T435.Index
import States.OR.Code.T441.Index
import States.OR.Code.T446.Index
import States.OR.Code.T453.Index
import States.OR.Code.T454.Index
import States.OR.Code.T456.Index
import States.OR.Code.T457.Index
import States.OR.Code.T462.Index
import States.OR.Code.T465.Index
import States.OR.Code.T468.Index
import States.OR.Code.T468B.Index
import States.OR.Code.T469.Index
import States.OR.Code.T470.Index
import States.OR.Code.T475.Index
import States.OR.Code.T477.Index
import States.OR.Code.T483.Index

namespace States.OR.Faults.AuthorityMissing.F3
open UsLaw

/-- /us/or/admin/t291/s291-066-0150: the statute cited as authority is not in the official text -/
noncomputable def f_1dc6f7927f58 : Fault := { id := "1dc6f7927f58", kind := .authorityMissing, site := ⟨States.OR.Admin.T291.«s291-066-0150», "", none⟩, words := "423.0420", evidence := .notAmong "0420" "/us/or/code/t423/s423." States.OR.Code.T423.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t309/s309-033-0282: the statute cited as authority is not in the official text -/
noncomputable def f_9bf487319ab6 : Fault := { id := "9bf487319ab6", kind := .authorityMissing, site := ⟨States.OR.Admin.T309.«s309-033-0282», "", none⟩, words := "426.267", evidence := .notAmong "267" "/us/or/code/t426/s426." States.OR.Code.T426.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t419/s419-210-0190: the statute cited as authority is not in the official text -/
noncomputable def f_95269dd79977 : Fault := { id := "95269dd79977", kind := .authorityMissing, site := ⟨States.OR.Admin.T419.«s419-210-0190», "", none⟩, words := "428.259", evidence := .notAmong "259" "/us/or/code/t428/s428." States.OR.Code.T428.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t309/s309-073-0000: the statute cited as authority is not in the official text -/
noncomputable def f_f3ce3033cf99 : Fault := { id := "f3ce3033cf99", kind := .authorityMissing, site := ⟨States.OR.Admin.T309.«s309-073-0000», "", none⟩, words := "428.624", evidence := .notAmong "624" "/us/or/code/t428/s428." States.OR.Code.T428.Idx.index 1 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t333/s333-027-0060: the statute cited as authority is not in the official text -/
noncomputable def f_2789386b65b0 : Fault := { id := "2789386b65b0", kind := .authorityMissing, site := ⟨States.OR.Admin.T333.«s333-027-0060», "", none⟩, words := "43.085", evidence := .notAmong "085" "/us/or/code/t43/s43." States.OR.Code.T43.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t415/s415-012-0057: the statute cited as authority is not in the official text -/
noncomputable def f_ace57dd3d122 : Fault := { id := "ace57dd3d122", kind := .authorityMissing, site := ⟨States.OR.Admin.T415.«s415-012-0057», "", none⟩, words := "430.0103", evidence := .notAmong "0103" "/us/or/code/t430/s430." States.OR.Code.T430.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t415/s415-050-0135: the statute cited as authority is not in the official text -/
noncomputable def f_123da9d06074 : Fault := { id := "123da9d06074", kind := .authorityMissing, site := ⟨States.OR.Admin.T415.«s415-050-0135», "", none⟩, words := "430.410", evidence := .notAmong "410" "/us/or/code/t430/s430." States.OR.Code.T430.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t309/s309-019-0205: the statute cited as authority is not in the official text -/
noncomputable def f_1dac6f8d2650 : Fault := { id := "1dac6f8d2650", kind := .authorityMissing, site := ⟨States.OR.Admin.T309.«s309-019-0205», "", none⟩, words := "430.524", evidence := .notAmong "524" "/us/or/code/t430/s430." States.OR.Code.T430.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t410/s410-173-0020: the statute cited as authority is not in the official text -/
noncomputable def f_93e3a67252a2 : Fault := { id := "93e3a67252a2", kind := .authorityMissing, site := ⟨States.OR.Admin.T410.«s410-173-0020», "", none⟩, words := "430.622", evidence := .notAmong "622" "/us/or/code/t430/s430." States.OR.Code.T430.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t309/s309-038-0220: the statute cited as authority is not in the official text -/
noncomputable def f_56d33bf05c22 : Fault := { id := "56d33bf05c22", kind := .authorityMissing, site := ⟨States.OR.Admin.T309.«s309-038-0220», "", none⟩, words := "430.957", evidence := .notAmong "957" "/us/or/code/t430/s430." States.OR.Code.T430.Idx.index 1 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t333/s333-119-0100: the statute cited as authority is not in the official text -/
noncomputable def f_1af029ee048a : Fault := { id := "1af029ee048a", kind := .authorityMissing, site := ⟨States.OR.Admin.T333.«s333-119-0100», "", none⟩, words := "431.655", evidence := .notAmong "655" "/us/or/code/t431/s431." States.OR.Code.T431.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t333/s333-011-0250: the statute cited as authority is not in the official text -/
noncomputable def f_d04d12eb94a2 : Fault := { id := "d04d12eb94a2", kind := .authorityMissing, site := ⟨States.OR.Admin.T333.«s333-011-0250», "", none⟩, words := "432.188", evidence := .notAmong "188" "/us/or/code/t432/s432." States.OR.Code.T432.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t291/s291-031-0005: the statute cited as authority is not in the official text -/
noncomputable def f_a506eec315d4 : Fault := { id := "a506eec315d4", kind := .authorityMissing, site := ⟨States.OR.Admin.T291.«s291-031-0005», "", none⟩, words := "432.478", evidence := .notAmong "478" "/us/or/code/t432/s432." States.OR.Code.T432.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t410/s410-200-0315: the statute cited as authority is not in the official text -/
noncomputable def f_0eb8f7811e29 : Fault := { id := "0eb8f7811e29", kind := .authorityMissing, site := ⟨States.OR.Admin.T410.«s410-200-0315», "", none⟩, words := "435.112", evidence := .notAmong "112" "/us/or/code/t435/s435." States.OR.Code.T435.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t410/s410-200-0315: the statute cited as authority is not in the official text -/
noncomputable def f_daa3e5bdfe24 : Fault := { id := "daa3e5bdfe24", kind := .authorityMissing, site := ⟨States.OR.Admin.T410.«s410-200-0315», "", none⟩, words := "435.115", evidence := .notAmong "115" "/us/or/code/t435/s435." States.OR.Code.T435.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t410/s410-200-0315: the statute cited as authority is not in the official text -/
noncomputable def f_4657c8172596 : Fault := { id := "4657c8172596", kind := .authorityMissing, site := ⟨States.OR.Admin.T410.«s410-200-0315», "", none⟩, words := "435.116", evidence := .notAmong "116" "/us/or/code/t435/s435." States.OR.Code.T435.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t410/s410-200-0315: the statute cited as authority is not in the official text -/
noncomputable def f_aac83de41e91 : Fault := { id := "aac83de41e91", kind := .authorityMissing, site := ⟨States.OR.Admin.T410.«s410-200-0315», "", none⟩, words := "435.118", evidence := .notAmong "118" "/us/or/code/t435/s435." States.OR.Code.T435.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t837/s837-085-0260: the statute cited as authority is not in the official text -/
noncomputable def f_8cf74bc76629 : Fault := { id := "8cf74bc76629", kind := .authorityMissing, site := ⟨States.OR.Admin.T837.«s837-085-0260», "", none⟩, words := "435.357", evidence := .notAmong "357" "/us/or/code/t435/s435." States.OR.Code.T435.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t837/s837-085-0270: the statute cited as authority is not in the official text -/
noncomputable def f_25eed618b59e : Fault := { id := "25eed618b59e", kind := .authorityMissing, site := ⟨States.OR.Admin.T837.«s837-085-0270», "", none⟩, words := "435.357", evidence := .notAmong "357" "/us/or/code/t435/s435." States.OR.Code.T435.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t837/s837-085-0280: the statute cited as authority is not in the official text -/
noncomputable def f_951166921d3e : Fault := { id := "951166921d3e", kind := .authorityMissing, site := ⟨States.OR.Admin.T837.«s837-085-0280», "", none⟩, words := "435.357", evidence := .notAmong "357" "/us/or/code/t435/s435." States.OR.Code.T435.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t837/s837-085-0290: the statute cited as authority is not in the official text -/
noncomputable def f_6d2a29cc1c87 : Fault := { id := "6d2a29cc1c87", kind := .authorityMissing, site := ⟨States.OR.Admin.T837.«s837-085-0290», "", none⟩, words := "435.357", evidence := .notAmong "357" "/us/or/code/t435/s435." States.OR.Code.T435.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t837/s837-085-0300: the statute cited as authority is not in the official text -/
noncomputable def f_38c119e18c1f : Fault := { id := "38c119e18c1f", kind := .authorityMissing, site := ⟨States.OR.Admin.T837.«s837-085-0300», "", none⟩, words := "435.357", evidence := .notAmong "357" "/us/or/code/t435/s435." States.OR.Code.T435.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t837/s837-085-0305: the statute cited as authority is not in the official text -/
noncomputable def f_3bda8e3bdceb : Fault := { id := "3bda8e3bdceb", kind := .authorityMissing, site := ⟨States.OR.Admin.T837.«s837-085-0305», "", none⟩, words := "435.357", evidence := .notAmong "357" "/us/or/code/t435/s435." States.OR.Code.T435.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t837/s837-085-0310: the statute cited as authority is not in the official text -/
noncomputable def f_0752d5135013 : Fault := { id := "0752d5135013", kind := .authorityMissing, site := ⟨States.OR.Admin.T837.«s837-085-0310», "", none⟩, words := "435.357", evidence := .notAmong "357" "/us/or/code/t435/s435." States.OR.Code.T435.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t837/s837-085-0320: the statute cited as authority is not in the official text -/
noncomputable def f_4c743d68dc9e : Fault := { id := "4c743d68dc9e", kind := .authorityMissing, site := ⟨States.OR.Admin.T837.«s837-085-0320», "", none⟩, words := "435.357", evidence := .notAmong "357" "/us/or/code/t435/s435." States.OR.Code.T435.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t837/s837-085-0330: the statute cited as authority is not in the official text -/
noncomputable def f_8f512595d3b0 : Fault := { id := "8f512595d3b0", kind := .authorityMissing, site := ⟨States.OR.Admin.T837.«s837-085-0330», "", none⟩, words := "435.357", evidence := .notAmong "357" "/us/or/code/t435/s435." States.OR.Code.T435.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t837/s837-085-0340: the statute cited as authority is not in the official text -/
noncomputable def f_94e1ea43282e : Fault := { id := "94e1ea43282e", kind := .authorityMissing, site := ⟨States.OR.Admin.T837.«s837-085-0340», "", none⟩, words := "435.357", evidence := .notAmong "357" "/us/or/code/t435/s435." States.OR.Code.T435.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t837/s837-085-0350: the statute cited as authority is not in the official text -/
noncomputable def f_c03e0adfefdb : Fault := { id := "c03e0adfefdb", kind := .authorityMissing, site := ⟨States.OR.Admin.T837.«s837-085-0350», "", none⟩, words := "435.357", evidence := .notAmong "357" "/us/or/code/t435/s435." States.OR.Code.T435.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t837/s837-085-0360: the statute cited as authority is not in the official text -/
noncomputable def f_ce84bb67ea83 : Fault := { id := "ce84bb67ea83", kind := .authorityMissing, site := ⟨States.OR.Admin.T837.«s837-085-0360», "", none⟩, words := "435.357", evidence := .notAmong "357" "/us/or/code/t435/s435." States.OR.Code.T435.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t837/s837-085-0370: the statute cited as authority is not in the official text -/
noncomputable def f_e22dcbf27402 : Fault := { id := "e22dcbf27402", kind := .authorityMissing, site := ⟨States.OR.Admin.T837.«s837-085-0370», "", none⟩, words := "435.357", evidence := .notAmong "357" "/us/or/code/t435/s435." States.OR.Code.T435.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t837/s837-085-0380: the statute cited as authority is not in the official text -/
noncomputable def f_487b92367434 : Fault := { id := "487b92367434", kind := .authorityMissing, site := ⟨States.OR.Admin.T837.«s837-085-0380», "", none⟩, words := "435.357", evidence := .notAmong "357" "/us/or/code/t435/s435." States.OR.Code.T435.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t837/s837-085-0390: the statute cited as authority is not in the official text -/
noncomputable def f_1d2e5880b3f6 : Fault := { id := "1d2e5880b3f6", kind := .authorityMissing, site := ⟨States.OR.Admin.T837.«s837-085-0390», "", none⟩, words := "435.357", evidence := .notAmong "357" "/us/or/code/t435/s435." States.OR.Code.T435.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t410/s410-200-0315: the statute cited as authority is not in the official text -/
noncomputable def f_99e5d40db73b : Fault := { id := "99e5d40db73b", kind := .authorityMissing, site := ⟨States.OR.Admin.T410.«s410-200-0315», "", none⟩, words := "435.403", evidence := .notAmong "403" "/us/or/code/t435/s435." States.OR.Code.T435.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t410/s410-200-0315: the statute cited as authority is not in the official text -/
noncomputable def f_545fb474367b : Fault := { id := "545fb474367b", kind := .authorityMissing, site := ⟨States.OR.Admin.T410.«s410-200-0315», "", none⟩, words := "435.940", evidence := .notAmong "940" "/us/or/code/t435/s435." States.OR.Code.T435.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t411/s411-035-0000: the statute cited as authority is not in the official text -/
noncomputable def f_f55d10d071f0 : Fault := { id := "f55d10d071f0", kind := .authorityMissing, site := ⟨States.OR.Admin.T411.«s411-035-0000», "", none⟩, words := "441.520", evidence := .notAmong "520" "/us/or/code/t441/s441." States.OR.Code.T441.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t411/s411-035-0010: the statute cited as authority is not in the official text -/
noncomputable def f_9bf271a6acfc : Fault := { id := "9bf271a6acfc", kind := .authorityMissing, site := ⟨States.OR.Admin.T411.«s411-035-0010», "", none⟩, words := "441.520", evidence := .notAmong "520" "/us/or/code/t441/s441." States.OR.Code.T441.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t411/s411-035-0015: the statute cited as authority is not in the official text -/
noncomputable def f_c56d514a030f : Fault := { id := "c56d514a030f", kind := .authorityMissing, site := ⟨States.OR.Admin.T411.«s411-035-0015», "", none⟩, words := "441.520", evidence := .notAmong "520" "/us/or/code/t441/s441." States.OR.Code.T441.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t411/s411-035-0020: the statute cited as authority is not in the official text -/
noncomputable def f_36ac094a91ab : Fault := { id := "36ac094a91ab", kind := .authorityMissing, site := ⟨States.OR.Admin.T411.«s411-035-0020», "", none⟩, words := "441.520", evidence := .notAmong "520" "/us/or/code/t441/s441." States.OR.Code.T441.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t411/s411-035-0025: the statute cited as authority is not in the official text -/
noncomputable def f_4be4607f5a0d : Fault := { id := "4be4607f5a0d", kind := .authorityMissing, site := ⟨States.OR.Admin.T411.«s411-035-0025», "", none⟩, words := "441.520", evidence := .notAmong "520" "/us/or/code/t441/s441." States.OR.Code.T441.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t411/s411-035-0030: the statute cited as authority is not in the official text -/
noncomputable def f_c30989eb7347 : Fault := { id := "c30989eb7347", kind := .authorityMissing, site := ⟨States.OR.Admin.T411.«s411-035-0030», "", none⟩, words := "441.520", evidence := .notAmong "520" "/us/or/code/t441/s441." States.OR.Code.T441.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t411/s411-035-0035: the statute cited as authority is not in the official text -/
noncomputable def f_788df4aed289 : Fault := { id := "788df4aed289", kind := .authorityMissing, site := ⟨States.OR.Admin.T411.«s411-035-0035», "", none⟩, words := "441.520", evidence := .notAmong "520" "/us/or/code/t441/s441." States.OR.Code.T441.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t411/s411-035-0040: the statute cited as authority is not in the official text -/
noncomputable def f_9ea9203b3e38 : Fault := { id := "9ea9203b3e38", kind := .authorityMissing, site := ⟨States.OR.Admin.T411.«s411-035-0040», "", none⟩, words := "441.520", evidence := .notAmong "520" "/us/or/code/t441/s441." States.OR.Code.T441.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t411/s411-035-0045: the statute cited as authority is not in the official text -/
noncomputable def f_74c7a05ed188 : Fault := { id := "74c7a05ed188", kind := .authorityMissing, site := ⟨States.OR.Admin.T411.«s411-035-0045», "", none⟩, words := "441.520", evidence := .notAmong "520" "/us/or/code/t441/s441." States.OR.Code.T441.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t411/s411-035-0050: the statute cited as authority is not in the official text -/
noncomputable def f_2916e1a4ca0a : Fault := { id := "2916e1a4ca0a", kind := .authorityMissing, site := ⟨States.OR.Admin.T411.«s411-035-0050», "", none⟩, words := "441.520", evidence := .notAmong "520" "/us/or/code/t441/s441." States.OR.Code.T441.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t411/s411-035-0055: the statute cited as authority is not in the official text -/
noncomputable def f_994eb0b894f2 : Fault := { id := "994eb0b894f2", kind := .authorityMissing, site := ⟨States.OR.Admin.T411.«s411-035-0055», "", none⟩, words := "441.520", evidence := .notAmong "520" "/us/or/code/t441/s441." States.OR.Code.T441.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t411/s411-035-0060: the statute cited as authority is not in the official text -/
noncomputable def f_ba9e0d07704a : Fault := { id := "ba9e0d07704a", kind := .authorityMissing, site := ⟨States.OR.Admin.T411.«s411-035-0060», "", none⟩, words := "441.520", evidence := .notAmong "520" "/us/or/code/t441/s441." States.OR.Code.T441.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t411/s411-035-0065: the statute cited as authority is not in the official text -/
noncomputable def f_1a674b84e4f8 : Fault := { id := "1a674b84e4f8", kind := .authorityMissing, site := ⟨States.OR.Admin.T411.«s411-035-0065», "", none⟩, words := "441.520", evidence := .notAmong "520" "/us/or/code/t441/s441." States.OR.Code.T441.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t411/s411-035-0070: the statute cited as authority is not in the official text -/
noncomputable def f_d43ccf805651 : Fault := { id := "d43ccf805651", kind := .authorityMissing, site := ⟨States.OR.Admin.T411.«s411-035-0070», "", none⟩, words := "441.520", evidence := .notAmong "520" "/us/or/code/t441/s441." States.OR.Code.T441.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t411/s411-035-0075: the statute cited as authority is not in the official text -/
noncomputable def f_cb95f53caa0e : Fault := { id := "cb95f53caa0e", kind := .authorityMissing, site := ⟨States.OR.Admin.T411.«s411-035-0075», "", none⟩, words := "441.520", evidence := .notAmong "520" "/us/or/code/t441/s441." States.OR.Code.T441.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t411/s411-035-0080: the statute cited as authority is not in the official text -/
noncomputable def f_cc80b3f1b4c4 : Fault := { id := "cc80b3f1b4c4", kind := .authorityMissing, site := ⟨States.OR.Admin.T411.«s411-035-0080», "", none⟩, words := "441.520", evidence := .notAmong "520" "/us/or/code/t441/s441." States.OR.Code.T441.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t411/s411-035-0085: the statute cited as authority is not in the official text -/
noncomputable def f_31b69b347912 : Fault := { id := "31b69b347912", kind := .authorityMissing, site := ⟨States.OR.Admin.T411.«s411-035-0085», "", none⟩, words := "441.520", evidence := .notAmong "520" "/us/or/code/t441/s441." States.OR.Code.T441.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t411/s411-035-0090: the statute cited as authority is not in the official text -/
noncomputable def f_da30409f9217 : Fault := { id := "da30409f9217", kind := .authorityMissing, site := ⟨States.OR.Admin.T411.«s411-035-0090», "", none⟩, words := "441.520", evidence := .notAmong "520" "/us/or/code/t441/s441." States.OR.Code.T441.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t411/s411-035-0095: the statute cited as authority is not in the official text -/
noncomputable def f_e40214483d4b : Fault := { id := "e40214483d4b", kind := .authorityMissing, site := ⟨States.OR.Admin.T411.«s411-035-0095», "", none⟩, words := "441.520", evidence := .notAmong "520" "/us/or/code/t441/s441." States.OR.Code.T441.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t333/s333-031-0003: the statute cited as authority is not in the official text -/
noncomputable def f_b867acdde0d9 : Fault := { id := "b867acdde0d9", kind := .authorityMissing, site := ⟨States.OR.Admin.T333.«s333-031-0003», "", none⟩, words := "446.0315", evidence := .notAmong "0315" "/us/or/code/t446/s446." States.OR.Code.T446.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t333/s333-029-0020: the statute cited as authority is not in the official text -/
noncomputable def f_4bb4e26bd45e : Fault := { id := "4bb4e26bd45e", kind := .authorityMissing, site := ⟨States.OR.Admin.T333.«s333-029-0020», "", none⟩, words := "446.3320", evidence := .notAmong "3320" "/us/or/code/t446/s446." States.OR.Code.T446.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t333/s333-031-0074: the statute cited as authority is not in the official text -/
noncomputable def f_0efe94bf9d67 : Fault := { id := "0efe94bf9d67", kind := .authorityMissing, site := ⟨States.OR.Admin.T333.«s333-031-0074», "", none⟩, words := "446.346", evidence := .notAmong "346" "/us/or/code/t446/s446." States.OR.Code.T446.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t918/s918-550-0020: the statute cited as authority is not in the official text -/
noncomputable def f_e4ad3a98f0b9 : Fault := { id := "e4ad3a98f0b9", kind := .authorityMissing, site := ⟨States.OR.Admin.T918.«s918-550-0020», "", none⟩, words := "446.574", evidence := .notAmong "574" "/us/or/code/t446/s446." States.OR.Code.T446.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t837/s837-130-0020: the statute cited as authority is not in the official text -/
noncomputable def f_a89d3f8bbe80 : Fault := { id := "a89d3f8bbe80", kind := .authorityMissing, site := ⟨States.OR.Admin.T837.«s837-130-0020», "", none⟩, words := "453.550", evidence := .notAmong "550" "/us/or/code/t453/s453." States.OR.Code.T453.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t340/s340-052-0005: the statute cited as authority is not in the official text -/
noncomputable def f_e15f4e4b1b6c : Fault := { id := "e15f4e4b1b6c", kind := .authorityMissing, site := ⟨States.OR.Admin.T340.«s340-052-0005», "", none⟩, words := "454.626", evidence := .notAmong "626" "/us/or/code/t454/s454." States.OR.Code.T454.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t340/s340-052-0010: the statute cited as authority is not in the official text -/
noncomputable def f_26ea5dfb0204 : Fault := { id := "26ea5dfb0204", kind := .authorityMissing, site := ⟨States.OR.Admin.T340.«s340-052-0010», "", none⟩, words := "454.626", evidence := .notAmong "626" "/us/or/code/t454/s454." States.OR.Code.T454.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t340/s340-052-0040: the statute cited as authority is not in the official text -/
noncomputable def f_a0f8f0112e8c : Fault := { id := "a0f8f0112e8c", kind := .authorityMissing, site := ⟨States.OR.Admin.T340.«s340-052-0040», "", none⟩, words := "454.626", evidence := .notAmong "626" "/us/or/code/t454/s454." States.OR.Code.T454.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t813/s813-115-0035: the statute cited as authority is not in the official text -/
noncomputable def f_fb1c08d10ee5 : Fault := { id := "fb1c08d10ee5", kind := .authorityMissing, site := ⟨States.OR.Admin.T813.«s813-115-0035», "", none⟩, words := "456.488", evidence := .notAmong "488" "/us/or/code/t456/s456." States.OR.Code.T456.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t813/s813-010-0042: the statute cited as authority is not in the official text -/
noncomputable def f_4fd97ef7e684 : Fault := { id := "4fd97ef7e684", kind := .authorityMissing, site := ⟨States.OR.Admin.T813.«s813-010-0042», "", none⟩, words := "456.646", evidence := .notAmong "646" "/us/or/code/t456/s456." States.OR.Code.T456.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t813/s813-010-0016: the statute cited as authority is not in the official text -/
noncomputable def f_12be9d712071 : Fault := { id := "12be9d712071", kind := .authorityMissing, site := ⟨States.OR.Admin.T813.«s813-010-0016», "", none⟩, words := "456.666", evidence := .notAmong "666" "/us/or/code/t456/s456." States.OR.Code.T456.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t813/s813-035-0016: the statute cited as authority is not in the official text -/
noncomputable def f_d184aa1acd7a : Fault := { id := "d184aa1acd7a", kind := .authorityMissing, site := ⟨States.OR.Admin.T813.«s813-035-0016», "", none⟩, words := "456.666", evidence := .notAmong "666" "/us/or/code/t456/s456." States.OR.Code.T456.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t340/s340-096-0210: the statute cited as authority is not in the official text -/
noncomputable def f_8f2b1371c64f : Fault := { id := "8f2b1371c64f", kind := .authorityMissing, site := ⟨States.OR.Admin.T340.«s340-096-0210», "", none⟩, words := "457.715", evidence := .notAmong "715" "/us/or/code/t457/s457." States.OR.Code.T457.Idx.index 1 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t340/s340-083-0010: the statute cited as authority is not in the official text -/
noncomputable def f_7c9b891a63d5 : Fault := { id := "7c9b891a63d5", kind := .authorityMissing, site := ⟨States.OR.Admin.T340.«s340-083-0010», "", none⟩, words := "45A.025", evidence := .reading "45A.025" "the statute cited as authority is not in the official text", note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t340/s340-083-0020: the statute cited as authority is not in the official text -/
noncomputable def f_70d4bffd871c : Fault := { id := "70d4bffd871c", kind := .authorityMissing, site := ⟨States.OR.Admin.T340.«s340-083-0020», "", none⟩, words := "45A.025", evidence := .reading "45A.025" "the statute cited as authority is not in the official text", note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t340/s340-083-0030: the statute cited as authority is not in the official text -/
noncomputable def f_7926b6727153 : Fault := { id := "7926b6727153", kind := .authorityMissing, site := ⟨States.OR.Admin.T340.«s340-083-0030», "", none⟩, words := "45A.025", evidence := .reading "45A.025" "the statute cited as authority is not in the official text", note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t340/s340-083-0040: the statute cited as authority is not in the official text -/
noncomputable def f_a4c89a84c9b7 : Fault := { id := "a4c89a84c9b7", kind := .authorityMissing, site := ⟨States.OR.Admin.T340.«s340-083-0040», "", none⟩, words := "45A.025", evidence := .reading "45A.025" "the statute cited as authority is not in the official text", note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t340/s340-083-0050: the statute cited as authority is not in the official text -/
noncomputable def f_1832a4bf9d20 : Fault := { id := "1832a4bf9d20", kind := .authorityMissing, site := ⟨States.OR.Admin.T340.«s340-083-0050», "", none⟩, words := "45A.025", evidence := .reading "45A.025" "the statute cited as authority is not in the official text", note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t340/s340-083-0070: the statute cited as authority is not in the official text -/
noncomputable def f_e06f5a5917d8 : Fault := { id := "e06f5a5917d8", kind := .authorityMissing, site := ⟨States.OR.Admin.T340.«s340-083-0070», "", none⟩, words := "45A.025", evidence := .reading "45A.025" "the statute cited as authority is not in the official text", note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t340/s340-083-0080: the statute cited as authority is not in the official text -/
noncomputable def f_4086dc86c59d : Fault := { id := "4086dc86c59d", kind := .authorityMissing, site := ⟨States.OR.Admin.T340.«s340-083-0080», "", none⟩, words := "45A.025", evidence := .reading "45A.025" "the statute cited as authority is not in the official text", note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t340/s340-083-0090: the statute cited as authority is not in the official text -/
noncomputable def f_b3b0bec7a20e : Fault := { id := "b3b0bec7a20e", kind := .authorityMissing, site := ⟨States.OR.Admin.T340.«s340-083-0090», "", none⟩, words := "45A.025", evidence := .reading "45A.025" "the statute cited as authority is not in the official text", note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t340/s340-083-0100: the statute cited as authority is not in the official text -/
noncomputable def f_4c2a887aa3e7 : Fault := { id := "4c2a887aa3e7", kind := .authorityMissing, site := ⟨States.OR.Admin.T340.«s340-083-0100», "", none⟩, words := "45A.025", evidence := .reading "45A.025" "the statute cited as authority is not in the official text", note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t309/s309-073-0110: the statute cited as authority is not in the official text -/
noncomputable def f_aee034d935dc : Fault := { id := "aee034d935dc", kind := .authorityMissing, site := ⟨States.OR.Admin.T309.«s309-073-0110», "", none⟩, words := "462.500", evidence := .notAmong "500" "/us/or/code/t462/s462." States.OR.Code.T462.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t340/s340-122-0075: the statute cited as authority is not in the official text -/
noncomputable def f_7c14c12ef48b : Fault := { id := "7c14c12ef48b", kind := .authorityMissing, site := ⟨States.OR.Admin.T340.«s340-122-0075», "", none⟩, words := "465.000(1)", evidence := .notAmong "000" "/us/or/code/t465/s465." States.OR.Code.T465.Idx.index 0 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t340/s340-122-0076: the statute cited as authority is not in the official text -/
noncomputable def f_1bbd79d34fdb : Fault := { id := "1bbd79d34fdb", kind := .authorityMissing, site := ⟨States.OR.Admin.T340.«s340-122-0076», "", none⟩, words := "465.000(1)", evidence := .notAmong "000" "/us/or/code/t465/s465." States.OR.Code.T465.Idx.index 0 0, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t340/s340-017-0010: the statute cited as authority is not in the official text -/
noncomputable def f_2160c968c1b2 : Fault := { id := "2160c968c1b2", kind := .authorityMissing, site := ⟨States.OR.Admin.T340.«s340-017-0010», "", none⟩, words := "468.0150", evidence := .notAmong "0150" "/us/or/code/t468/s468." States.OR.Code.T468.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t340/s340-247-0030: the statute cited as authority is not in the official text -/
noncomputable def f_ea221df86ecb : Fault := { id := "ea221df86ecb", kind := .authorityMissing, site := ⟨States.OR.Admin.T340.«s340-247-0030», "", none⟩, words := "468.025", evidence := .notAmong "025" "/us/or/code/t468/s468." States.OR.Code.T468.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t340/s340-094-0140: the statute cited as authority is not in the official text -/
noncomputable def f_b8b5977f1e7c : Fault := { id := "b8b5977f1e7c", kind := .authorityMissing, site := ⟨States.OR.Admin.T340.«s340-094-0140», "", none⟩, words := "468.273", evidence := .notAmong "273" "/us/or/code/t468/s468." States.OR.Code.T468.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t340/s340-040-0110: the statute cited as authority is not in the official text -/
noncomputable def f_efcebc776b14 : Fault := { id := "efcebc776b14", kind := .authorityMissing, site := ⟨States.OR.Admin.T340.«s340-040-0110», "", none⟩, words := "468B.168", evidence := .notAmong "168" "/us/or/code/t468B/s468B." States.OR.Code.T468B.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t635/s635-004-0615: the statute cited as authority is not in the official text -/
noncomputable def f_f6247dc811d5 : Fault := { id := "f6247dc811d5", kind := .authorityMissing, site := ⟨States.OR.Admin.T635.«s635-004-0615», "", none⟩, words := "469.162", evidence := .notAmong "162" "/us/or/code/t469/s469." States.OR.Code.T469.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t635/s635-004-0620: the statute cited as authority is not in the official text -/
noncomputable def f_92fdf3ea9d65 : Fault := { id := "92fdf3ea9d65", kind := .authorityMissing, site := ⟨States.OR.Admin.T635.«s635-004-0620», "", none⟩, words := "469.162", evidence := .notAmong "162" "/us/or/code/t469/s469." States.OR.Code.T469.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t330/s330-170-0070: the statute cited as authority is not in the official text -/
noncomputable def f_87eb36fcffa4 : Fault := { id := "87eb36fcffa4", kind := .authorityMissing, site := ⟨States.OR.Admin.T330.«s330-170-0070», "", none⟩, words := "469.791", evidence := .notAmong "791" "/us/or/code/t469/s469." States.OR.Code.T469.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t330/s330-112-0000: the statute cited as authority is not in the official text -/
noncomputable def f_32b66e6a396b : Fault := { id := "32b66e6a396b", kind := .authorityMissing, site := ⟨States.OR.Admin.T330.«s330-112-0000», "", none⟩, words := "47.0715", evidence := .reading "47.0715" "the statute cited as authority is not in the official text", note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t330/s330-112-0010: the statute cited as authority is not in the official text -/
noncomputable def f_7b3dc44f8867 : Fault := { id := "7b3dc44f8867", kind := .authorityMissing, site := ⟨States.OR.Admin.T330.«s330-112-0010», "", none⟩, words := "47.0715", evidence := .reading "47.0715" "the statute cited as authority is not in the official text", note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t330/s330-112-0020: the statute cited as authority is not in the official text -/
noncomputable def f_3d523ab8a3f8 : Fault := { id := "3d523ab8a3f8", kind := .authorityMissing, site := ⟨States.OR.Admin.T330.«s330-112-0020», "", none⟩, words := "47.0715", evidence := .reading "47.0715" "the statute cited as authority is not in the official text", note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t330/s330-112-0030: the statute cited as authority is not in the official text -/
noncomputable def f_d2cdb5f62230 : Fault := { id := "d2cdb5f62230", kind := .authorityMissing, site := ⟨States.OR.Admin.T330.«s330-112-0030», "", none⟩, words := "47.0715", evidence := .reading "47.0715" "the statute cited as authority is not in the official text", note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t330/s330-112-0040: the statute cited as authority is not in the official text -/
noncomputable def f_0bb7c51b5ba8 : Fault := { id := "0bb7c51b5ba8", kind := .authorityMissing, site := ⟨States.OR.Admin.T330.«s330-112-0040», "", none⟩, words := "47.0715", evidence := .reading "47.0715" "the statute cited as authority is not in the official text", note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t330/s330-112-0050: the statute cited as authority is not in the official text -/
noncomputable def f_b08a9eb7f7f2 : Fault := { id := "b08a9eb7f7f2", kind := .authorityMissing, site := ⟨States.OR.Admin.T330.«s330-112-0050», "", none⟩, words := "47.0715", evidence := .reading "47.0715" "the statute cited as authority is not in the official text", note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t330/s330-112-0060: the statute cited as authority is not in the official text -/
noncomputable def f_0fbe4269e0da : Fault := { id := "0fbe4269e0da", kind := .authorityMissing, site := ⟨States.OR.Admin.T330.«s330-112-0060», "", none⟩, words := "47.0715", evidence := .reading "47.0715" "the statute cited as authority is not in the official text", note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t330/s330-112-0070: the statute cited as authority is not in the official text -/
noncomputable def f_4831267c059e : Fault := { id := "4831267c059e", kind := .authorityMissing, site := ⟨States.OR.Admin.T330.«s330-112-0070», "", none⟩, words := "47.0715", evidence := .reading "47.0715" "the statute cited as authority is not in the official text", note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t330/s330-112-0080: the statute cited as authority is not in the official text -/
noncomputable def f_2f9bbfa84188 : Fault := { id := "2f9bbfa84188", kind := .authorityMissing, site := ⟨States.OR.Admin.T330.«s330-112-0080», "", none⟩, words := "47.0715", evidence := .reading "47.0715" "the statute cited as authority is not in the official text", note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t330/s330-112-0090: the statute cited as authority is not in the official text -/
noncomputable def f_64e1e46f71e3 : Fault := { id := "64e1e46f71e3", kind := .authorityMissing, site := ⟨States.OR.Admin.T330.«s330-112-0090», "", none⟩, words := "47.0715", evidence := .reading "47.0715" "the statute cited as authority is not in the official text", note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t330/s330-112-0100: the statute cited as authority is not in the official text -/
noncomputable def f_3a1f1db2673e : Fault := { id := "3a1f1db2673e", kind := .authorityMissing, site := ⟨States.OR.Admin.T330.«s330-112-0100», "", none⟩, words := "47.0715", evidence := .reading "47.0715" "the statute cited as authority is not in the official text", note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t918/s918-305-0020: the statute cited as authority is not in the official text -/
noncomputable def f_18c8e488f212 : Fault := { id := "18c8e488f212", kind := .authorityMissing, site := ⟨States.OR.Admin.T918.«s918-305-0020», "", none⟩, words := "470.730", evidence := .notAmong "730" "/us/or/code/t470/s470." States.OR.Code.T470.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t845/s845-025-5030: the statute cited as authority is not in the official text -/
noncomputable def f_7d2d8b0d23e4 : Fault := { id := "7d2d8b0d23e4", kind := .authorityMissing, site := ⟨States.OR.Admin.T845.«s845-025-5030», "", none⟩, words := "475.560", evidence := .notAmong "560" "/us/or/code/t475/s475." States.OR.Code.T475.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t629/s629-047-0190: the statute cited as authority is not in the official text -/
noncomputable def f_07519bb562fe : Fault := { id := "07519bb562fe", kind := .authorityMissing, site := ⟨States.OR.Admin.T629.«s629-047-0190», "", none⟩, words := "477.6750", evidence := .notAmong "6750" "/us/or/code/t477/s477." States.OR.Code.T477.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }
/-- /us/or/admin/t340/s340-016-0007: the statute cited as authority is not in the official text -/
noncomputable def f_89ab415341ee : Fault := { id := "89ab415341ee", kind := .authorityMissing, site := ⟨States.OR.Admin.T340.«s340-016-0007», "", none⟩, words := "483.335(5)", evidence := .notAmong "335" "/us/or/code/t483/s483." States.OR.Code.T483.Idx.index 0 1, note := "the statute cited as authority is not in the official text" }

/-- Every fault in this file sits on an existing provision, and its evidence checks. -/
theorem ok0 : [f_1dc6f7927f58, f_9bf487319ab6, f_95269dd79977, f_f3ce3033cf99, f_2789386b65b0, f_ace57dd3d122, f_123da9d06074, f_1dac6f8d2650, f_93e3a67252a2, f_56d33bf05c22].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_1af029ee048a, f_d04d12eb94a2, f_a506eec315d4, f_0eb8f7811e29, f_daa3e5bdfe24, f_4657c8172596, f_aac83de41e91, f_8cf74bc76629, f_25eed618b59e, f_951166921d3e].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_6d2a29cc1c87, f_38c119e18c1f, f_3bda8e3bdceb, f_0752d5135013, f_4c743d68dc9e, f_8f512595d3b0, f_94e1ea43282e, f_c03e0adfefdb, f_ce84bb67ea83, f_e22dcbf27402].all Fault.ok = true := by decide +kernel
theorem ok3 : [f_487b92367434, f_1d2e5880b3f6, f_99e5d40db73b, f_545fb474367b, f_f55d10d071f0, f_9bf271a6acfc, f_c56d514a030f, f_36ac094a91ab, f_4be4607f5a0d, f_c30989eb7347].all Fault.ok = true := by decide +kernel
theorem ok4 : [f_788df4aed289, f_9ea9203b3e38, f_74c7a05ed188, f_2916e1a4ca0a, f_994eb0b894f2, f_ba9e0d07704a, f_1a674b84e4f8, f_d43ccf805651, f_cb95f53caa0e, f_cc80b3f1b4c4].all Fault.ok = true := by decide +kernel
theorem ok5 : [f_31b69b347912, f_da30409f9217, f_e40214483d4b, f_b867acdde0d9, f_4bb4e26bd45e, f_0efe94bf9d67, f_e4ad3a98f0b9, f_a89d3f8bbe80, f_e15f4e4b1b6c, f_26ea5dfb0204].all Fault.ok = true := by decide +kernel
theorem ok6 : [f_a0f8f0112e8c, f_fb1c08d10ee5, f_4fd97ef7e684, f_12be9d712071, f_d184aa1acd7a, f_8f2b1371c64f, f_7c9b891a63d5, f_70d4bffd871c, f_7926b6727153, f_a4c89a84c9b7].all Fault.ok = true := by decide +kernel
theorem ok7 : [f_1832a4bf9d20, f_e06f5a5917d8, f_4086dc86c59d, f_b3b0bec7a20e, f_4c2a887aa3e7, f_aee034d935dc, f_7c14c12ef48b, f_1bbd79d34fdb, f_2160c968c1b2, f_ea221df86ecb].all Fault.ok = true := by decide +kernel
theorem ok8 : [f_b8b5977f1e7c, f_efcebc776b14, f_f6247dc811d5, f_92fdf3ea9d65, f_87eb36fcffa4, f_32b66e6a396b, f_7b3dc44f8867, f_3d523ab8a3f8, f_d2cdb5f62230, f_0bb7c51b5ba8].all Fault.ok = true := by decide +kernel
theorem ok9 : [f_b08a9eb7f7f2, f_0fbe4269e0da, f_4831267c059e, f_2f9bbfa84188, f_64e1e46f71e3, f_3a1f1db2673e, f_18c8e488f212, f_7d2d8b0d23e4, f_07519bb562fe, f_89ab415341ee].all Fault.ok = true := by decide +kernel
noncomputable def all : List Fault := [f_1dc6f7927f58, f_9bf487319ab6, f_95269dd79977, f_f3ce3033cf99, f_2789386b65b0, f_ace57dd3d122, f_123da9d06074, f_1dac6f8d2650, f_93e3a67252a2, f_56d33bf05c22, f_1af029ee048a, f_d04d12eb94a2, f_a506eec315d4, f_0eb8f7811e29, f_daa3e5bdfe24, f_4657c8172596, f_aac83de41e91, f_8cf74bc76629, f_25eed618b59e, f_951166921d3e, f_6d2a29cc1c87, f_38c119e18c1f, f_3bda8e3bdceb, f_0752d5135013, f_4c743d68dc9e, f_8f512595d3b0, f_94e1ea43282e, f_c03e0adfefdb, f_ce84bb67ea83, f_e22dcbf27402, f_487b92367434, f_1d2e5880b3f6, f_99e5d40db73b, f_545fb474367b, f_f55d10d071f0, f_9bf271a6acfc, f_c56d514a030f, f_36ac094a91ab, f_4be4607f5a0d, f_c30989eb7347, f_788df4aed289, f_9ea9203b3e38, f_74c7a05ed188, f_2916e1a4ca0a, f_994eb0b894f2, f_ba9e0d07704a, f_1a674b84e4f8, f_d43ccf805651, f_cb95f53caa0e, f_cc80b3f1b4c4, f_31b69b347912, f_da30409f9217, f_e40214483d4b, f_b867acdde0d9, f_4bb4e26bd45e, f_0efe94bf9d67, f_e4ad3a98f0b9, f_a89d3f8bbe80, f_e15f4e4b1b6c, f_26ea5dfb0204, f_a0f8f0112e8c, f_fb1c08d10ee5, f_4fd97ef7e684, f_12be9d712071, f_d184aa1acd7a, f_8f2b1371c64f, f_7c9b891a63d5, f_70d4bffd871c, f_7926b6727153, f_a4c89a84c9b7, f_1832a4bf9d20, f_e06f5a5917d8, f_4086dc86c59d, f_b3b0bec7a20e, f_4c2a887aa3e7, f_aee034d935dc, f_7c14c12ef48b, f_1bbd79d34fdb, f_2160c968c1b2, f_ea221df86ecb, f_b8b5977f1e7c, f_efcebc776b14, f_f6247dc811d5, f_92fdf3ea9d65, f_87eb36fcffa4, f_32b66e6a396b, f_7b3dc44f8867, f_3d523ab8a3f8, f_d2cdb5f62230, f_0bb7c51b5ba8, f_b08a9eb7f7f2, f_0fbe4269e0da, f_4831267c059e, f_2f9bbfa84188, f_64e1e46f71e3, f_3a1f1db2673e, f_18c8e488f212, f_7d2d8b0d23e4, f_07519bb562fe, f_89ab415341ee]
/-- These faults are proved from the official structure, not merely recorded. -/
theorem proved : [f_1dc6f7927f58, f_9bf487319ab6, f_95269dd79977, f_f3ce3033cf99, f_2789386b65b0, f_ace57dd3d122, f_123da9d06074, f_1dac6f8d2650, f_93e3a67252a2, f_56d33bf05c22, f_1af029ee048a, f_d04d12eb94a2, f_a506eec315d4, f_0eb8f7811e29, f_daa3e5bdfe24, f_4657c8172596, f_aac83de41e91, f_8cf74bc76629, f_25eed618b59e, f_951166921d3e, f_6d2a29cc1c87, f_38c119e18c1f, f_3bda8e3bdceb, f_0752d5135013, f_4c743d68dc9e, f_8f512595d3b0, f_94e1ea43282e, f_c03e0adfefdb, f_ce84bb67ea83, f_e22dcbf27402, f_487b92367434, f_1d2e5880b3f6, f_99e5d40db73b, f_545fb474367b, f_f55d10d071f0, f_9bf271a6acfc, f_c56d514a030f, f_36ac094a91ab, f_4be4607f5a0d, f_c30989eb7347, f_788df4aed289, f_9ea9203b3e38, f_74c7a05ed188, f_2916e1a4ca0a, f_994eb0b894f2, f_ba9e0d07704a, f_1a674b84e4f8, f_d43ccf805651, f_cb95f53caa0e, f_cc80b3f1b4c4, f_31b69b347912, f_da30409f9217, f_e40214483d4b, f_b867acdde0d9, f_4bb4e26bd45e, f_0efe94bf9d67, f_e4ad3a98f0b9, f_a89d3f8bbe80, f_e15f4e4b1b6c, f_26ea5dfb0204, f_a0f8f0112e8c, f_fb1c08d10ee5, f_4fd97ef7e684, f_12be9d712071, f_d184aa1acd7a, f_8f2b1371c64f, f_aee034d935dc, f_7c14c12ef48b, f_1bbd79d34fdb, f_2160c968c1b2, f_ea221df86ecb, f_b8b5977f1e7c, f_efcebc776b14, f_f6247dc811d5, f_92fdf3ea9d65, f_87eb36fcffa4, f_18c8e488f212, f_7d2d8b0d23e4, f_07519bb562fe, f_89ab415341ee].all (fun f => f.evidence.proves) = true := by decide +kernel

end States.OR.Faults.AuthorityMissing.F3
