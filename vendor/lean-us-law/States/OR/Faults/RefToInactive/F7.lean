import UsLaw.Kernel.Fault
import States.OR.Admin.T123.S1
import States.OR.Admin.T125.S0
import States.OR.Admin.T141.S0
import States.OR.Admin.T165.S0
import States.OR.Admin.T629.S0
import States.OR.Admin.T690.S0
import States.OR.Admin.T736.S1
import States.OR.Code.T260.S0
import States.OR.Code.T273.S0
import States.OR.Code.T274.S0
import States.OR.Code.T276.S0
import States.OR.Code.T278.S0
import States.OR.Code.T279.S0
import States.OR.Code.T561.S0

namespace States.OR.Faults.RefToInactive.F7
open UsLaw

/-- /us/or/admin/t165/s165-001-0015/11: the provision cited is not in the official text -/
noncomputable def f_7448ce284584 : Fault := { id := "7448ce284584", kind := .refToInactive, site := ⟨States.OR.Admin.T165.«s165-001-0015», "11", some 10⟩, words := "260.285(6)", evidence := .inactive States.OR.Code.T260.«s260.285» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t629/s629-029-0010: the provision cited is repealed or renumbered -/
noncomputable def f_c0482e868470 : Fault := { id := "c0482e868470", kind := .refToInactive, site := ⟨States.OR.Admin.T629.«s629-029-0010», "", none⟩, words := "273.521", evidence := .inactive States.OR.Code.T273.«s273.521» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t141/s141-050-0525/2: the provision cited is repealed or renumbered -/
noncomputable def f_1272a2a372e4 : Fault := { id := "1272a2a372e4", kind := .refToInactive, site := ⟨States.OR.Admin.T141.«s141-050-0525», "2", some 1⟩, words := "ORS 273.561 to 273.591", evidence := .inactive States.OR.Code.T273.«s273.561» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t141/s141-050-0500/4: the provision cited is repealed or renumbered -/
noncomputable def f_11fc9faebaf6 : Fault := { id := "11fc9faebaf6", kind := .refToInactive, site := ⟨States.OR.Admin.T141.«s141-050-0500», "4", some 3⟩, words := "ORS 273.571", evidence := .inactive States.OR.Code.T273.«s273.571» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t690/s690-051-0240/1/b: the provision cited is repealed or renumbered -/
noncomputable def f_d0f9ff1fa6c0 : Fault := { id := "d0f9ff1fa6c0", kind := .refToInactive, site := ⟨States.OR.Admin.T690.«s690-051-0240», "1/b", some 2⟩, words := "ORS 273.705", evidence := .inactive States.OR.Code.T273.«s273.705» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t690/s690-051-0240/1/b: the provision cited is repealed or renumbered -/
noncomputable def f_5ac49a649656 : Fault := { id := "5ac49a649656", kind := .refToInactive, site := ⟨States.OR.Admin.T690.«s690-051-0240», "1/b", some 2⟩, words := "273.711", evidence := .inactive States.OR.Code.T273.«s273.711» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t141/s141-081-0050/1: the provision cited is repealed or renumbered -/
noncomputable def f_1c8ec9287c91 : Fault := { id := "1c8ec9287c91", kind := .refToInactive, site := ⟨States.OR.Admin.T141.«s141-081-0050», "1", some 0⟩, words := "ORS 274.029", evidence := .inactive States.OR.Code.T274.«s274.029» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t141/s141-081-0050/2: the provision cited is repealed or renumbered -/
noncomputable def f_bc868476bd46 : Fault := { id := "bc868476bd46", kind := .refToInactive, site := ⟨States.OR.Admin.T141.«s141-081-0050», "2", some 1⟩, words := "ORS 274.029", evidence := .inactive States.OR.Code.T274.«s274.029» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t141/s141-081-0050/3: the provision cited is repealed or renumbered -/
noncomputable def f_d851229e4a26 : Fault := { id := "d851229e4a26", kind := .refToInactive, site := ⟨States.OR.Admin.T141.«s141-081-0050», "3", some 2⟩, words := "ORS 274.029", evidence := .inactive States.OR.Code.T274.«s274.029» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t141/s141-081-0050: the provision cited is not in the official text -/
noncomputable def f_e7943c31a1a9 : Fault := { id := "e7943c31a1a9", kind := .refToInactive, site := ⟨States.OR.Admin.T141.«s141-081-0050», "", none⟩, words := "274.034 (1973)", evidence := .inactive States.OR.Code.T274.«s274.034» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t123/s123-475-0005/3: the provision cited is repealed or renumbered -/
noncomputable def f_d303cda2b81a : Fault := { id := "d303cda2b81a", kind := .refToInactive, site := ⟨States.OR.Admin.T123.«s123-475-0005», "3", some 2⟩, words := "ORS 276.028", evidence := .inactive States.OR.Code.T276.«s276.028» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/admin/t125/s125-080-0005/1: the provision cited is not in the official text -/
noncomputable def f_44bee8ffa380 : Fault := { id := "44bee8ffa380", kind := .refToInactive, site := ⟨States.OR.Admin.T125.«s125-080-0005», "1", some 0⟩, words := "ORS 276.431(2)", evidence := .inactive States.OR.Code.T276.«s276.431» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-150-0000/1: the provision cited is repealed or renumbered -/
noncomputable def f_7ba686f38bb7 : Fault := { id := "7ba686f38bb7", kind := .refToInactive, site := ⟨States.OR.Admin.T125.«s125-150-0000», "1", some 0⟩, words := "ORS 278.100", evidence := .inactive States.OR.Code.T278.«s278.100» "", note := "the provision cited is repealed or renumbered" }
/-- /us/or/code/t561/s561.400/4: Live duty referencing ORS 278.110, repealed in 1985. -/
noncomputable def f_e6a007ddeb88 : Fault := { id := "e6a007ddeb88", kind := .refToInactive, site := ⟨States.OR.Code.T561.«s561.400», "4", some 13⟩, words := "ORS 278.110", evidence := .inactive States.OR.Code.T278.«s278.110» "", note := "Live duty referencing ORS 278.110, repealed in 1985." }
/-- /us/or/admin/t123/s123-200-1000/3: the provision cited is not in the official text -/
noncomputable def f_c59a8abfb70f : Fault := { id := "c59a8abfb70f", kind := .refToInactive, site := ⟨States.OR.Admin.T123.«s123-200-1000», "3", some 2⟩, words := "ORS 279.011(5)", evidence := .inactive States.OR.Code.T279.«s279.011» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t125/s125-055-0030: the provision cited is not in the official text -/
noncomputable def f_d356b9fa0e15 : Fault := { id := "d356b9fa0e15", kind := .refToInactive, site := ⟨States.OR.Admin.T125.«s125-055-0030», "", none⟩, words := "279.015(1)(b)", evidence := .inactive States.OR.Code.T279.«s279.015» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-146-0022: the provision cited is not in the official text -/
noncomputable def f_907065386c49 : Fault := { id := "907065386c49", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-146-0022», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-146-0110: the provision cited is not in the official text -/
noncomputable def f_335c8565ed0a : Fault := { id := "335c8565ed0a", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-146-0110», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-146-0120: the provision cited is not in the official text -/
noncomputable def f_7d0f516178bc : Fault := { id := "7d0f516178bc", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-146-0120», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-146-0130: the provision cited is not in the official text -/
noncomputable def f_7185183c5e42 : Fault := { id := "7185183c5e42", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-146-0130», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-147-0000: the provision cited is not in the official text -/
noncomputable def f_261b44d928fe : Fault := { id := "261b44d928fe", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-147-0000», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-147-0255: the provision cited is not in the official text -/
noncomputable def f_00441370cb16 : Fault := { id := "00441370cb16", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-147-0255», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-147-0260: the provision cited is not in the official text -/
noncomputable def f_0eff5c503edd : Fault := { id := "0eff5c503edd", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-147-0260», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-147-0265: the provision cited is not in the official text -/
noncomputable def f_44024453001e : Fault := { id := "44024453001e", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-147-0265», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-147-0270: the provision cited is not in the official text -/
noncomputable def f_455e7b942da5 : Fault := { id := "455e7b942da5", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-147-0270», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-147-0275: the provision cited is not in the official text -/
noncomputable def f_5b0a1b2a108c : Fault := { id := "5b0a1b2a108c", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-147-0275», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-147-0300: the provision cited is not in the official text -/
noncomputable def f_5e84dc6e6c25 : Fault := { id := "5e84dc6e6c25", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-147-0300», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-147-0310: the provision cited is not in the official text -/
noncomputable def f_c21c23c12251 : Fault := { id := "c21c23c12251", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-147-0310», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-147-0330: the provision cited is not in the official text -/
noncomputable def f_71cf6aa69b07 : Fault := { id := "71cf6aa69b07", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-147-0330», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-147-0400: the provision cited is not in the official text -/
noncomputable def f_3f3f3ca53a45 : Fault := { id := "3f3f3ca53a45", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-147-0400», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-147-0420: the provision cited is not in the official text -/
noncomputable def f_5a60c684c5bd : Fault := { id := "5a60c684c5bd", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-147-0420», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-147-0430: the provision cited is not in the official text -/
noncomputable def f_f4c3e0669422 : Fault := { id := "f4c3e0669422", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-147-0430», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-147-0440: the provision cited is not in the official text -/
noncomputable def f_197ba2b3d6eb : Fault := { id := "197ba2b3d6eb", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-147-0440», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-147-0450: the provision cited is not in the official text -/
noncomputable def f_7f1998659d90 : Fault := { id := "7f1998659d90", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-147-0450», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-147-0460: the provision cited is not in the official text -/
noncomputable def f_1526e93aadee : Fault := { id := "1526e93aadee", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-147-0460», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-147-0470: the provision cited is not in the official text -/
noncomputable def f_0007d5c3e8da : Fault := { id := "0007d5c3e8da", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-147-0470», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-147-0485: the provision cited is not in the official text -/
noncomputable def f_6bb27e9f79cb : Fault := { id := "6bb27e9f79cb", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-147-0485», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-147-0500: the provision cited is not in the official text -/
noncomputable def f_a5209fcbdfff : Fault := { id := "a5209fcbdfff", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-147-0500», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-147-0560: the provision cited is not in the official text -/
noncomputable def f_3dcdaa4e5074 : Fault := { id := "3dcdaa4e5074", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-147-0560», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-147-0575: the provision cited is not in the official text -/
noncomputable def f_118b330a84d6 : Fault := { id := "118b330a84d6", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-147-0575», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-147-0600: the provision cited is not in the official text -/
noncomputable def f_18d4465be984 : Fault := { id := "18d4465be984", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-147-0600», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-147-0610: the provision cited is not in the official text -/
noncomputable def f_00f502d81573 : Fault := { id := "00f502d81573", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-147-0610», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-147-0620: the provision cited is not in the official text -/
noncomputable def f_660a89e1f14a : Fault := { id := "660a89e1f14a", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-147-0620», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-147-0640: the provision cited is not in the official text -/
noncomputable def f_01a29cdaf491 : Fault := { id := "01a29cdaf491", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-147-0640», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-147-0660: the provision cited is not in the official text -/
noncomputable def f_6290b55ed308 : Fault := { id := "6290b55ed308", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-147-0660», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-147-0700: the provision cited is not in the official text -/
noncomputable def f_540a3e939d78 : Fault := { id := "540a3e939d78", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-147-0700», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-147-0800: the provision cited is not in the official text -/
noncomputable def f_d94d25afe676 : Fault := { id := "d94d25afe676", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-147-0800», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-147-0810: the provision cited is not in the official text -/
noncomputable def f_0fd6c7cabd05 : Fault := { id := "0fd6c7cabd05", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-147-0810», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-147-0850: the provision cited is not in the official text -/
noncomputable def f_3dd4ff1a5039 : Fault := { id := "3dd4ff1a5039", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-147-0850», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-148-0100: the provision cited is not in the official text -/
noncomputable def f_743a659eef11 : Fault := { id := "743a659eef11", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-148-0100», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-148-0110: the provision cited is not in the official text -/
noncomputable def f_4deb129bf554 : Fault := { id := "4deb129bf554", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-148-0110», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-148-0120: the provision cited is not in the official text -/
noncomputable def f_5fbd5b0f9b68 : Fault := { id := "5fbd5b0f9b68", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-148-0120», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-148-0130: the provision cited is not in the official text -/
noncomputable def f_831efe5c9c10 : Fault := { id := "831efe5c9c10", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-148-0130», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-148-0200: the provision cited is not in the official text -/
noncomputable def f_6c99e241d263 : Fault := { id := "6c99e241d263", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-148-0200», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-148-0210: the provision cited is not in the official text -/
noncomputable def f_ce3c4ad80de8 : Fault := { id := "ce3c4ad80de8", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-148-0210», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-148-0220: the provision cited is not in the official text -/
noncomputable def f_2bd351f2dab6 : Fault := { id := "2bd351f2dab6", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-148-0220», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-148-0230: the provision cited is not in the official text -/
noncomputable def f_c090e0ad7f70 : Fault := { id := "c090e0ad7f70", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-148-0230», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-148-0240: the provision cited is not in the official text -/
noncomputable def f_cda4d16075ee : Fault := { id := "cda4d16075ee", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-148-0240», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-148-0250: the provision cited is not in the official text -/
noncomputable def f_f68b4689c9ef : Fault := { id := "f68b4689c9ef", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-148-0250», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-148-0270: the provision cited is not in the official text -/
noncomputable def f_e4ab7414a038 : Fault := { id := "e4ab7414a038", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-148-0270», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-148-0300: the provision cited is not in the official text -/
noncomputable def f_006f64bc668e : Fault := { id := "006f64bc668e", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-148-0300», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-149-0100: the provision cited is not in the official text -/
noncomputable def f_fc3d14121ad2 : Fault := { id := "fc3d14121ad2", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-149-0100», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-149-0120: the provision cited is not in the official text -/
noncomputable def f_b48f29a685e8 : Fault := { id := "b48f29a685e8", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-149-0120», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-149-0130: the provision cited is not in the official text -/
noncomputable def f_72b17402e722 : Fault := { id := "72b17402e722", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-149-0130», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-149-0160: the provision cited is not in the official text -/
noncomputable def f_f2e875cc36e6 : Fault := { id := "f2e875cc36e6", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-149-0160», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-149-0200: the provision cited is not in the official text -/
noncomputable def f_149ab215bc72 : Fault := { id := "149ab215bc72", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-149-0200», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-149-0210: the provision cited is not in the official text -/
noncomputable def f_b1aeb81e377e : Fault := { id := "b1aeb81e377e", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-149-0210», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-149-0220: the provision cited is not in the official text -/
noncomputable def f_1c25014446cb : Fault := { id := "1c25014446cb", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-149-0220», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-149-0230: the provision cited is not in the official text -/
noncomputable def f_87e2e536cb37 : Fault := { id := "87e2e536cb37", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-149-0230», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-149-0240: the provision cited is not in the official text -/
noncomputable def f_c78946848fae : Fault := { id := "c78946848fae", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-149-0240», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-149-0245: the provision cited is not in the official text -/
noncomputable def f_b6a023f8587e : Fault := { id := "b6a023f8587e", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-149-0245», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-149-0250: the provision cited is not in the official text -/
noncomputable def f_fa0e16b7964f : Fault := { id := "fa0e16b7964f", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-149-0250», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-149-0260: the provision cited is not in the official text -/
noncomputable def f_55e2c71caefc : Fault := { id := "55e2c71caefc", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-149-0260», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-149-0270: the provision cited is not in the official text -/
noncomputable def f_16adc71c72a1 : Fault := { id := "16adc71c72a1", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-149-0270», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-149-0280: the provision cited is not in the official text -/
noncomputable def f_988a9584af80 : Fault := { id := "988a9584af80", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-149-0280», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-149-0290: the provision cited is not in the official text -/
noncomputable def f_d1d2b5a28bf0 : Fault := { id := "d1d2b5a28bf0", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-149-0290», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-149-0310: the provision cited is not in the official text -/
noncomputable def f_a07f6f59dc14 : Fault := { id := "a07f6f59dc14", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-149-0310», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-149-0340: the provision cited is not in the official text -/
noncomputable def f_86777e6aae83 : Fault := { id := "86777e6aae83", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-149-0340», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-149-0350: the provision cited is not in the official text -/
noncomputable def f_6cb6377f27fc : Fault := { id := "6cb6377f27fc", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-149-0350», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-149-0360: the provision cited is not in the official text -/
noncomputable def f_7f650123f03d : Fault := { id := "7f650123f03d", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-149-0360», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-149-0370: the provision cited is not in the official text -/
noncomputable def f_4b2e77a2fdcd : Fault := { id := "4b2e77a2fdcd", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-149-0370», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-149-0380: the provision cited is not in the official text -/
noncomputable def f_bee2fbd357ff : Fault := { id := "bee2fbd357ff", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-149-0380», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-149-0385: the provision cited is not in the official text -/
noncomputable def f_602f5a037cc2 : Fault := { id := "602f5a037cc2", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-149-0385», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-149-0390: the provision cited is not in the official text -/
noncomputable def f_a2fcda2533ef : Fault := { id := "a2fcda2533ef", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-149-0390», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-149-0395: the provision cited is not in the official text -/
noncomputable def f_5130b1e97527 : Fault := { id := "5130b1e97527", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-149-0395», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-149-0400: the provision cited is not in the official text -/
noncomputable def f_9529a369ab96 : Fault := { id := "9529a369ab96", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-149-0400», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-149-0410: the provision cited is not in the official text -/
noncomputable def f_3c07698efac3 : Fault := { id := "3c07698efac3", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-149-0410», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-149-0430: the provision cited is not in the official text -/
noncomputable def f_33199c1ab676 : Fault := { id := "33199c1ab676", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-149-0430», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-149-0440: the provision cited is not in the official text -/
noncomputable def f_bffbf9b8ae11 : Fault := { id := "bffbf9b8ae11", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-149-0440», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-149-0450: the provision cited is not in the official text -/
noncomputable def f_b7732dae6011 : Fault := { id := "b7732dae6011", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-149-0450», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-149-0460: the provision cited is not in the official text -/
noncomputable def f_498c01359049 : Fault := { id := "498c01359049", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-149-0460», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-149-0600: the provision cited is not in the official text -/
noncomputable def f_2e9fefcb8278 : Fault := { id := "2e9fefcb8278", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-149-0600», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-149-0620: the provision cited is not in the official text -/
noncomputable def f_311b6587831e : Fault := { id := "311b6587831e", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-149-0620», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-149-0630: the provision cited is not in the official text -/
noncomputable def f_f9adb1d76ae8 : Fault := { id := "f9adb1d76ae8", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-149-0630», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-149-0640: the provision cited is not in the official text -/
noncomputable def f_ad4522f6185c : Fault := { id := "ad4522f6185c", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-149-0640», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-149-0645: the provision cited is not in the official text -/
noncomputable def f_a227e0fd0358 : Fault := { id := "a227e0fd0358", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-149-0645», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-149-0650: the provision cited is not in the official text -/
noncomputable def f_bc933dd64cda : Fault := { id := "bc933dd64cda", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-149-0650», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-149-0660: the provision cited is not in the official text -/
noncomputable def f_1ced2ffe2324 : Fault := { id := "1ced2ffe2324", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-149-0660», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-149-0670: the provision cited is not in the official text -/
noncomputable def f_9daa1d92a7e0 : Fault := { id := "9daa1d92a7e0", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-149-0670», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t736/s736-149-0690: the provision cited is not in the official text -/
noncomputable def f_18d8ce12df8e : Fault := { id := "18d8ce12df8e", kind := .refToInactive, site := ⟨States.OR.Admin.T736.«s736-149-0690», "", none⟩, words := "279.025(3)(k)", evidence := .inactive States.OR.Code.T279.«s279.025» "", note := "the provision cited is not in the official text" }

/-- Every fault in this file sits on an existing provision, and its evidence checks. -/
theorem ok0 : [f_7448ce284584, f_c0482e868470, f_1272a2a372e4, f_11fc9faebaf6, f_d0f9ff1fa6c0, f_5ac49a649656, f_1c8ec9287c91, f_bc868476bd46, f_d851229e4a26, f_e7943c31a1a9].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_d303cda2b81a, f_44bee8ffa380, f_7ba686f38bb7, f_e6a007ddeb88, f_c59a8abfb70f, f_d356b9fa0e15, f_907065386c49, f_335c8565ed0a, f_7d0f516178bc, f_7185183c5e42].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_261b44d928fe, f_00441370cb16, f_0eff5c503edd, f_44024453001e, f_455e7b942da5, f_5b0a1b2a108c, f_5e84dc6e6c25, f_c21c23c12251, f_71cf6aa69b07, f_3f3f3ca53a45].all Fault.ok = true := by decide +kernel
theorem ok3 : [f_5a60c684c5bd, f_f4c3e0669422, f_197ba2b3d6eb, f_7f1998659d90, f_1526e93aadee, f_0007d5c3e8da, f_6bb27e9f79cb, f_a5209fcbdfff, f_3dcdaa4e5074, f_118b330a84d6].all Fault.ok = true := by decide +kernel
theorem ok4 : [f_18d4465be984, f_00f502d81573, f_660a89e1f14a, f_01a29cdaf491, f_6290b55ed308, f_540a3e939d78, f_d94d25afe676, f_0fd6c7cabd05, f_3dd4ff1a5039, f_743a659eef11].all Fault.ok = true := by decide +kernel
theorem ok5 : [f_4deb129bf554, f_5fbd5b0f9b68, f_831efe5c9c10, f_6c99e241d263, f_ce3c4ad80de8, f_2bd351f2dab6, f_c090e0ad7f70, f_cda4d16075ee, f_f68b4689c9ef, f_e4ab7414a038].all Fault.ok = true := by decide +kernel
theorem ok6 : [f_006f64bc668e, f_fc3d14121ad2, f_b48f29a685e8, f_72b17402e722, f_f2e875cc36e6, f_149ab215bc72, f_b1aeb81e377e, f_1c25014446cb, f_87e2e536cb37, f_c78946848fae].all Fault.ok = true := by decide +kernel
theorem ok7 : [f_b6a023f8587e, f_fa0e16b7964f, f_55e2c71caefc, f_16adc71c72a1, f_988a9584af80, f_d1d2b5a28bf0, f_a07f6f59dc14, f_86777e6aae83, f_6cb6377f27fc, f_7f650123f03d].all Fault.ok = true := by decide +kernel
theorem ok8 : [f_4b2e77a2fdcd, f_bee2fbd357ff, f_602f5a037cc2, f_a2fcda2533ef, f_5130b1e97527, f_9529a369ab96, f_3c07698efac3, f_33199c1ab676, f_bffbf9b8ae11, f_b7732dae6011].all Fault.ok = true := by decide +kernel
theorem ok9 : [f_498c01359049, f_2e9fefcb8278, f_311b6587831e, f_f9adb1d76ae8, f_ad4522f6185c, f_a227e0fd0358, f_bc933dd64cda, f_1ced2ffe2324, f_9daa1d92a7e0, f_18d8ce12df8e].all Fault.ok = true := by decide +kernel
noncomputable def all : List Fault := [f_7448ce284584, f_c0482e868470, f_1272a2a372e4, f_11fc9faebaf6, f_d0f9ff1fa6c0, f_5ac49a649656, f_1c8ec9287c91, f_bc868476bd46, f_d851229e4a26, f_e7943c31a1a9, f_d303cda2b81a, f_44bee8ffa380, f_7ba686f38bb7, f_e6a007ddeb88, f_c59a8abfb70f, f_d356b9fa0e15, f_907065386c49, f_335c8565ed0a, f_7d0f516178bc, f_7185183c5e42, f_261b44d928fe, f_00441370cb16, f_0eff5c503edd, f_44024453001e, f_455e7b942da5, f_5b0a1b2a108c, f_5e84dc6e6c25, f_c21c23c12251, f_71cf6aa69b07, f_3f3f3ca53a45, f_5a60c684c5bd, f_f4c3e0669422, f_197ba2b3d6eb, f_7f1998659d90, f_1526e93aadee, f_0007d5c3e8da, f_6bb27e9f79cb, f_a5209fcbdfff, f_3dcdaa4e5074, f_118b330a84d6, f_18d4465be984, f_00f502d81573, f_660a89e1f14a, f_01a29cdaf491, f_6290b55ed308, f_540a3e939d78, f_d94d25afe676, f_0fd6c7cabd05, f_3dd4ff1a5039, f_743a659eef11, f_4deb129bf554, f_5fbd5b0f9b68, f_831efe5c9c10, f_6c99e241d263, f_ce3c4ad80de8, f_2bd351f2dab6, f_c090e0ad7f70, f_cda4d16075ee, f_f68b4689c9ef, f_e4ab7414a038, f_006f64bc668e, f_fc3d14121ad2, f_b48f29a685e8, f_72b17402e722, f_f2e875cc36e6, f_149ab215bc72, f_b1aeb81e377e, f_1c25014446cb, f_87e2e536cb37, f_c78946848fae, f_b6a023f8587e, f_fa0e16b7964f, f_55e2c71caefc, f_16adc71c72a1, f_988a9584af80, f_d1d2b5a28bf0, f_a07f6f59dc14, f_86777e6aae83, f_6cb6377f27fc, f_7f650123f03d, f_4b2e77a2fdcd, f_bee2fbd357ff, f_602f5a037cc2, f_a2fcda2533ef, f_5130b1e97527, f_9529a369ab96, f_3c07698efac3, f_33199c1ab676, f_bffbf9b8ae11, f_b7732dae6011, f_498c01359049, f_2e9fefcb8278, f_311b6587831e, f_f9adb1d76ae8, f_ad4522f6185c, f_a227e0fd0358, f_bc933dd64cda, f_1ced2ffe2324, f_9daa1d92a7e0, f_18d8ce12df8e]
/-- These faults are proved from the official structure, not merely recorded. -/
theorem proved : [f_7448ce284584, f_c0482e868470, f_1272a2a372e4, f_11fc9faebaf6, f_d0f9ff1fa6c0, f_5ac49a649656, f_1c8ec9287c91, f_bc868476bd46, f_d851229e4a26, f_e7943c31a1a9, f_d303cda2b81a, f_44bee8ffa380, f_7ba686f38bb7, f_e6a007ddeb88, f_c59a8abfb70f, f_d356b9fa0e15, f_907065386c49, f_335c8565ed0a, f_7d0f516178bc, f_7185183c5e42, f_261b44d928fe, f_00441370cb16, f_0eff5c503edd, f_44024453001e, f_455e7b942da5, f_5b0a1b2a108c, f_5e84dc6e6c25, f_c21c23c12251, f_71cf6aa69b07, f_3f3f3ca53a45, f_5a60c684c5bd, f_f4c3e0669422, f_197ba2b3d6eb, f_7f1998659d90, f_1526e93aadee, f_0007d5c3e8da, f_6bb27e9f79cb, f_a5209fcbdfff, f_3dcdaa4e5074, f_118b330a84d6, f_18d4465be984, f_00f502d81573, f_660a89e1f14a, f_01a29cdaf491, f_6290b55ed308, f_540a3e939d78, f_d94d25afe676, f_0fd6c7cabd05, f_3dd4ff1a5039, f_743a659eef11, f_4deb129bf554, f_5fbd5b0f9b68, f_831efe5c9c10, f_6c99e241d263, f_ce3c4ad80de8, f_2bd351f2dab6, f_c090e0ad7f70, f_cda4d16075ee, f_f68b4689c9ef, f_e4ab7414a038, f_006f64bc668e, f_fc3d14121ad2, f_b48f29a685e8, f_72b17402e722, f_f2e875cc36e6, f_149ab215bc72, f_b1aeb81e377e, f_1c25014446cb, f_87e2e536cb37, f_c78946848fae, f_b6a023f8587e, f_fa0e16b7964f, f_55e2c71caefc, f_16adc71c72a1, f_988a9584af80, f_d1d2b5a28bf0, f_a07f6f59dc14, f_86777e6aae83, f_6cb6377f27fc, f_7f650123f03d, f_4b2e77a2fdcd, f_bee2fbd357ff, f_602f5a037cc2, f_a2fcda2533ef, f_5130b1e97527, f_9529a369ab96, f_3c07698efac3, f_33199c1ab676, f_bffbf9b8ae11, f_b7732dae6011, f_498c01359049, f_2e9fefcb8278, f_311b6587831e, f_f9adb1d76ae8, f_ad4522f6185c, f_a227e0fd0358, f_bc933dd64cda, f_1ced2ffe2324, f_9daa1d92a7e0, f_18d8ce12df8e].all (fun f => f.evidence.proves) = true := by decide +kernel

end States.OR.Faults.RefToInactive.F7
