import UsLaw.Kernel.Fault
import States.OR.Admin.T160.S0
import States.OR.Admin.T257.S0
import States.OR.Admin.T330.S1
import States.OR.Admin.T411.S0
import States.OR.Admin.T418.S0
import States.OR.Admin.T441.S1
import States.OR.Admin.T695.S0
import States.OR.Admin.T734.S0
import States.OR.Admin.T734.S1
import States.OR.Admin.T735.S0
import States.OR.Admin.T735.S1
import States.OR.Admin.T738.S0
import States.OR.Admin.T836.S0
import States.OR.Admin.T836.S1
import States.OR.Admin.T836.S2
import States.OR.Admin.T836.S3
import States.OR.Admin.T856.S0
import States.OR.Admin.T860.S0
import States.OR.Admin.T860.S1
import States.OR.Admin.T860.S2
import States.OR.Code.T731.S0
import States.OR.Code.T732.Index
import States.OR.Code.T735.S0
import States.OR.Code.T737.S0
import States.OR.Code.T742.S0
import States.OR.Code.T743.S0
import States.OR.Code.T743.S1
import States.OR.Code.T743B.Index
import States.OR.Code.T743B.S0
import States.OR.Code.T744.Index
import States.OR.Code.T744.S0
import States.OR.Code.T746.S0
import States.OR.Code.T756.Index
import States.OR.Code.T757.Index
import States.OR.Code.T757.S0
import States.OR.Code.T759.S0
import States.OR.Code.T776.S0
import States.OR.Code.T79.Index
import States.OR.Code.T801.S0
import States.OR.Code.T803.S0
import States.OR.Code.T813.S0
import States.OR.Code.T815.S0
import States.OR.Code.T837.S0
import States.OR.Code.T86A.S0
import States.OR.Const.TIV.Index
import States.OR.Const.TXV.Index
import States.OR.Const.TXV.S0

namespace States.OR.Faults.DanglingRef.F9
open UsLaw

/-- /us/or/admin/t836/s836-080-0050: the provision cited is not in the official text -/
noncomputable def f_75ac20553cd3 : Fault := { id := "75ac20553cd3", kind := .danglingRef, site := ⟨States.OR.Admin.T836.«s836-080-0050», "", none⟩, words := "ORS 731.244(2)", evidence := .missing States.OR.Code.T731.«s731.244» "2", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-027-0125/2: the provision cited is not in the official text -/
noncomputable def f_e2c492a1d9c0 : Fault := { id := "e2c492a1d9c0", kind := .danglingRef, site := ⟨States.OR.Admin.T836.«s836-027-0125», "2", some 1⟩, words := "732.587", evidence := .notAmong "587" "/us/or/code/t732/s732." States.OR.Code.T732.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-027-0125/2: the provision cited is not in the official text -/
noncomputable def f_05fbb33099dc : Fault := { id := "05fbb33099dc", kind := .danglingRef, site := ⟨States.OR.Admin.T836.«s836-027-0125», "2", some 1⟩, words := "ORS 732.587", evidence := .notAmong "587" "/us/or/code/t732/s732." States.OR.Code.T732.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-027-0125/1: the provision cited is not in the official text -/
noncomputable def f_e221c5d11147 : Fault := { id := "e221c5d11147", kind := .danglingRef, site := ⟨States.OR.Admin.T836.«s836-027-0125», "1", some 0⟩, words := "ORS 732.589", evidence := .notAmong "589" "/us/or/code/t732/s732." States.OR.Code.T732.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-027-0125/2: the provision cited is not in the official text -/
noncomputable def f_7ca803a5d150 : Fault := { id := "7ca803a5d150", kind := .danglingRef, site := ⟨States.OR.Admin.T836.«s836-027-0125», "2", some 1⟩, words := "732.589", evidence := .notAmong "589" "/us/or/code/t732/s732." States.OR.Code.T732.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-028-0045: the provision cited is not in the official text -/
noncomputable def f_b1cbcefb007c : Fault := { id := "b1cbcefb007c", kind := .danglingRef, site := ⟨States.OR.Admin.T836.«s836-028-0045», "", none⟩, words := "735.315(c)", evidence := .missing States.OR.Code.T735.«s735.315» "c", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-042-0020: the provision cited is not in the official text -/
noncomputable def f_c07ae4797577 : Fault := { id := "c07ae4797577", kind := .danglingRef, site := ⟨States.OR.Admin.T836.«s836-042-0020», "", none⟩, words := "737.325(4)", evidence := .missing States.OR.Code.T737.«s737.325» "4", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-058-0010: the provision cited is not in the official text -/
noncomputable def f_8207b40897b2 : Fault := { id := "8207b40897b2", kind := .danglingRef, site := ⟨States.OR.Admin.T836.«s836-058-0010», "", none⟩, words := "742.450(6)(b)", evidence := .missing States.OR.Code.T742.«s742.450» "6/b", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-052-0516: the provision cited is not in the official text -/
noncomputable def f_83a8fd35b546 : Fault := { id := "83a8fd35b546", kind := .danglingRef, site := ⟨States.OR.Admin.T836.«s836-052-0516», "", none⟩, words := "743.010(3)", evidence := .missing States.OR.Code.T743.«s743.010» "3", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-052-0526: the provision cited is not in the official text -/
noncomputable def f_c66206e56a35 : Fault := { id := "c66206e56a35", kind := .danglingRef, site := ⟨States.OR.Admin.T836.«s836-052-0526», "", none⟩, words := "743.010(3)", evidence := .missing States.OR.Code.T743.«s743.010» "3", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-052-0546: the provision cited is not in the official text -/
noncomputable def f_0f984ee49d85 : Fault := { id := "0f984ee49d85", kind := .danglingRef, site := ⟨States.OR.Admin.T836.«s836-052-0546», "", none⟩, words := "743.010(3)", evidence := .missing States.OR.Code.T743.«s743.010» "3", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-052-0556: the provision cited is not in the official text -/
noncomputable def f_5c7b21f826ed : Fault := { id := "5c7b21f826ed", kind := .danglingRef, site := ⟨States.OR.Admin.T836.«s836-052-0556», "", none⟩, words := "743.010(3)", evidence := .missing States.OR.Code.T743.«s743.010» "3", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-052-0566: the provision cited is not in the official text -/
noncomputable def f_f2536395d160 : Fault := { id := "f2536395d160", kind := .danglingRef, site := ⟨States.OR.Admin.T836.«s836-052-0566», "", none⟩, words := "743.010(3)", evidence := .missing States.OR.Code.T743.«s743.010» "3", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-052-0616: the provision cited is not in the official text -/
noncomputable def f_4961426addf5 : Fault := { id := "4961426addf5", kind := .danglingRef, site := ⟨States.OR.Admin.T836.«s836-052-0616», "", none⟩, words := "743.010(3)", evidence := .missing States.OR.Code.T743.«s743.010» "3", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-052-0637: the provision cited is not in the official text -/
noncomputable def f_658901b219c1 : Fault := { id := "658901b219c1", kind := .danglingRef, site := ⟨States.OR.Admin.T836.«s836-052-0637», "", none⟩, words := "743.010(3)", evidence := .missing States.OR.Code.T743.«s743.010» "3", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-052-0726: the provision cited is not in the official text -/
noncomputable def f_c0f955742257 : Fault := { id := "c0f955742257", kind := .danglingRef, site := ⟨States.OR.Admin.T836.«s836-052-0726», "", none⟩, words := "743.010(3)", evidence := .missing States.OR.Code.T743.«s743.010» "3", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-052-0746: the provision cited is not in the official text -/
noncomputable def f_452e13375212 : Fault := { id := "452e13375212", kind := .danglingRef, site := ⟨States.OR.Admin.T836.«s836-052-0746», "", none⟩, words := "743.010(3)", evidence := .missing States.OR.Code.T743.«s743.010» "3", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-052-0766: the provision cited is not in the official text -/
noncomputable def f_4346a11bad37 : Fault := { id := "4346a11bad37", kind := .danglingRef, site := ⟨States.OR.Admin.T836.«s836-052-0766», "", none⟩, words := "743.010(3)", evidence := .missing States.OR.Code.T743.«s743.010» "3", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-052-0508/2/d: the provision cited is not in the official text -/
noncomputable def f_019a3020d3e5 : Fault := { id := "019a3020d3e5", kind := .danglingRef, site := ⟨States.OR.Admin.T836.«s836-052-0508», "2/d", some 12⟩, words := "ORS 743.652(3)(a)", evidence := .missing States.OR.Code.T743.«s743.652» "3/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-052-0526/7/a: the provision cited is not in the official text -/
noncomputable def f_60e73de3adf3 : Fault := { id := "60e73de3adf3", kind := .danglingRef, site := ⟨States.OR.Admin.T836.«s836-052-0526», "7/a", some 51⟩, words := "ORS 743.652 (3)(a)", evidence := .missing States.OR.Code.T743.«s743.652» "3/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-052-0556/1/b: the provision cited is not in the official text -/
noncomputable def f_b44f7eef4b8a : Fault := { id := "b44f7eef4b8a", kind := .danglingRef, site := ⟨States.OR.Admin.T836.«s836-052-0556», "1/b", some 2⟩, words := "ORS 743.652 (3)(a)", evidence := .missing States.OR.Code.T743.«s743.652» "3/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-052-0626/1: the provision cited is not in the official text -/
noncomputable def f_13c3a825c250 : Fault := { id := "13c3a825c250", kind := .danglingRef, site := ⟨States.OR.Admin.T836.«s836-052-0626», "1", some 0⟩, words := "ORS 743.652(3)(a)", evidence := .missing States.OR.Code.T743.«s743.652» "3/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-052-0676/1/b: the provision cited is not in the official text -/
noncomputable def f_46bc9db17353 : Fault := { id := "46bc9db17353", kind := .danglingRef, site := ⟨States.OR.Admin.T836.«s836-052-0676», "1/b", some 2⟩, words := "ORS 743.652(3)(a)", evidence := .missing States.OR.Code.T743.«s743.652» "3/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-052-0676/12: the provision cited is not in the official text -/
noncomputable def f_70fc32f645fa : Fault := { id := "70fc32f645fa", kind := .danglingRef, site := ⟨States.OR.Admin.T836.«s836-052-0676», "12", some 79⟩, words := "ORS 743.652(3)(a)", evidence := .missing States.OR.Code.T743.«s743.652» "3/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-052-0746/9/b: the provision cited is not in the official text -/
noncomputable def f_dd7608538906 : Fault := { id := "dd7608538906", kind := .danglingRef, site := ⟨States.OR.Admin.T836.«s836-052-0746», "9/b", some 35⟩, words := "ORS 743.652(3)(a)", evidence := .missing States.OR.Code.T743.«s743.652» "3/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-052-0746/9/c: the provision cited is not in the official text -/
noncomputable def f_cd3d0d1eef6e : Fault := { id := "cd3d0d1eef6e", kind := .danglingRef, site := ⟨States.OR.Admin.T836.«s836-052-0746», "9/c", some 36⟩, words := "ORS 743.652(3)(a)", evidence := .missing States.OR.Code.T743.«s743.652» "3/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-052-0756/8/b: the provision cited is not in the official text -/
noncomputable def f_46375c46962e : Fault := { id := "46375c46962e", kind := .danglingRef, site := ⟨States.OR.Admin.T836.«s836-052-0756», "8/b", some 30⟩, words := "ORS 743.652(3)(a)", evidence := .missing States.OR.Code.T743.«s743.652» "3/a", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-052-0706/3: the provision cited is not in the official text -/
noncomputable def f_32aa53a930f6 : Fault := { id := "32aa53a930f6", kind := .danglingRef, site := ⟨States.OR.Admin.T836.«s836-052-0706», "3", some 16⟩, words := "ORS 743.652(3)(b)", evidence := .missing States.OR.Code.T743.«s743.652» "3/b", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-052-0616/2: the provision cited is not in the official text -/
noncomputable def f_68bee32830c0 : Fault := { id := "68bee32830c0", kind := .danglingRef, site := ⟨States.OR.Admin.T836.«s836-052-0616», "2", some 4⟩, words := "ORS 743.652 (3)(d)", evidence := .missing States.OR.Code.T743.«s743.652» "3/d", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-053-1305/1/b: the provision cited is not in the official text -/
noncomputable def f_403823bd0978 : Fault := { id := "403823bd0978", kind := .danglingRef, site := ⟨States.OR.Admin.T836.«s836-053-1305», "1/b", some 2⟩, words := "ORS 743B.001(16)(a)(b)", evidence := .missing States.OR.Code.T743B.«s743B.001» "16/a/b", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-053-0410/1: the provision cited is not in the official text -/
noncomputable def f_8bbcee6c5f78 : Fault := { id := "8bbcee6c5f78", kind := .danglingRef, site := ⟨States.OR.Admin.T836.«s836-053-0410», "1", some 0⟩, words := "ORS 743B.022", evidence := .notAmong "022" "/us/or/code/t743B/s743B." States.OR.Code.T743B.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-071-0450/1/e: the provision cited is not in the official text -/
noncomputable def f_ad3d3100dd15 : Fault := { id := "ad3d3100dd15", kind := .danglingRef, site := ⟨States.OR.Admin.T836.«s836-071-0450», "1/e", some 7⟩, words := "ORS 744.104(2)(c)", evidence := .missing States.OR.Code.T744.«s744.104» "2/c", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-071-0450/2: the provision cited is not in the official text -/
noncomputable def f_60509451d2b8 : Fault := { id := "60509451d2b8", kind := .danglingRef, site := ⟨States.OR.Admin.T836.«s836-071-0450», "2", some 10⟩, words := "ORS 744.104(2)(d)", evidence := .missing States.OR.Code.T744.«s744.104» "2/d", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-071-0450/4: the provision cited is not in the official text -/
noncomputable def f_8f00bcf3d9db : Fault := { id := "8f00bcf3d9db", kind := .danglingRef, site := ⟨States.OR.Admin.T836.«s836-071-0450», "4", some 14⟩, words := "ORS 744.104(2)(g)", evidence := .missing States.OR.Code.T744.«s744.104» "2/g", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-071-0450/1/b/A: the provision cited is not in the official text -/
noncomputable def f_7667d2b8848e : Fault := { id := "7667d2b8848e", kind := .danglingRef, site := ⟨States.OR.Admin.T836.«s836-071-0450», "1/b/A", some 3⟩, words := "ORS 744.104(d)", evidence := .missing States.OR.Code.T744.«s744.104» "d", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-071-0450/1/b/B: the provision cited is not in the official text -/
noncomputable def f_400137f9d27b : Fault := { id := "400137f9d27b", kind := .danglingRef, site := ⟨States.OR.Admin.T836.«s836-071-0450», "1/b/B", some 4⟩, words := "ORS 744.104(d)", evidence := .missing States.OR.Code.T744.«s744.104» "d", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-071-0323/1: the provision cited is not in the official text -/
noncomputable def f_0e7138c6f0ed : Fault := { id := "0e7138c6f0ed", kind := .danglingRef, site := ⟨States.OR.Admin.T836.«s836-071-0323», "1", some 0⟩, words := "ORS 744.113(1)(e)", evidence := .notAmong "113" "/us/or/code/t744/s744." States.OR.Code.T744.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-075-0060: the provision cited is not in the official text -/
noncomputable def f_54d73abc3658 : Fault := { id := "54d73abc3658", kind := .danglingRef, site := ⟨States.OR.Admin.T836.«s836-075-0060», "", none⟩, words := "744.704(1)(l)", evidence := .missing States.OR.Code.T744.«s744.704» "1/l", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-080-0220: the provision cited is not in the official text -/
noncomputable def f_2655a09f08f9 : Fault := { id := "2655a09f08f9", kind := .danglingRef, site := ⟨States.OR.Admin.T836.«s836-080-0220», "", none⟩, words := "746.230(f)", evidence := .missing States.OR.Code.T746.«s746.230» "f", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-080-0220: the provision cited is not in the official text -/
noncomputable def f_2e1905538763 : Fault := { id := "2e1905538763", kind := .danglingRef, site := ⟨States.OR.Admin.T836.«s836-080-0220», "", none⟩, words := "746.230(j)", evidence := .missing States.OR.Code.T746.«s746.230» "j", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t836/s836-080-0220: the provision cited is not in the official text -/
noncomputable def f_c5035998f7bb : Fault := { id := "c5035998f7bb", kind := .danglingRef, site := ⟨States.OR.Admin.T836.«s836-080-0220», "", none⟩, words := "746.230(m)", evidence := .missing States.OR.Code.T746.«s746.230» "m", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t860/s860-091-0010/1: the provision cited is not in the official text -/
noncomputable def f_18435bdf076e : Fault := { id := "18435bdf076e", kind := .danglingRef, site := ⟨States.OR.Admin.T860.«s860-091-0010», "1", some 0⟩, words := "ORS 756.005", evidence := .notAmong "005" "/us/or/code/t756/s756." States.OR.Code.T756.Idx.index 0 0, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t860/s860-036-2020/1: the provision cited is not in the official text -/
noncomputable def f_eb0069b75299 : Fault := { id := "eb0069b75299", kind := .danglingRef, site := ⟨States.OR.Admin.T860.«s860-036-2020», "1", some 0⟩, words := "ORS 757.201(1)", evidence := .notAmong "201" "/us/or/code/t757/s757." States.OR.Code.T757.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t330/s330-180-0070: the provision cited is not in the official text -/
noncomputable def f_43ad977f0608 : Fault := { id := "43ad977f0608", kind := .danglingRef, site := ⟨States.OR.Admin.T330.«s330-180-0070», "", none⟩, words := "ORS 757.528(7)", evidence := .missing States.OR.Code.T757.«s757.528» "7", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t860/s860-085-0030/1: the provision cited is not in the official text -/
noncomputable def f_fc9df1f93208 : Fault := { id := "fc9df1f93208", kind := .danglingRef, site := ⟨States.OR.Admin.T860.«s860-085-0030», "1", some 0⟩, words := "ORS 757.536(b)(3)", evidence := .missing States.OR.Code.T757.«s757.536» "b/3", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t860/s860-021-0008/7: the provision cited is not in the official text -/
noncomputable def f_99fc38d882e9 : Fault := { id := "99fc38d882e9", kind := .danglingRef, site := ⟨States.OR.Admin.T860.«s860-021-0008», "7", some 9⟩, words := "ORS 759.005(1)(c)", evidence := .missing States.OR.Code.T759.«s759.005» "1/c", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t860/s860-023-0001/6: the provision cited is not in the official text -/
noncomputable def f_0dd82cdc9a55 : Fault := { id := "0dd82cdc9a55", kind := .danglingRef, site := ⟨States.OR.Admin.T860.«s860-023-0001», "6", some 5⟩, words := "ORS 759.005(1)(c)", evidence := .missing States.OR.Code.T759.«s759.005» "1/c", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t860/s860-032-0010/4: the provision cited is not in the official text -/
noncomputable def f_b29dbe74aba0 : Fault := { id := "b29dbe74aba0", kind := .danglingRef, site := ⟨States.OR.Admin.T860.«s860-032-0010», "4", some 5⟩, words := "ORS 759.005(2)(c)", evidence := .missing States.OR.Code.T759.«s759.005» "2/c", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t860/s860-027-0052/1/g: the provision cited is not in the official text -/
noncomputable def f_34310461f1a0 : Fault := { id := "34310461f1a0", kind := .danglingRef, site := ⟨States.OR.Admin.T860.«s860-027-0052», "1/g", some 7⟩, words := "ORS 759.005(2)(g)", evidence := .missing States.OR.Code.T759.«s759.005» "2/g", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t860/s860-034-0394/1/g: the provision cited is not in the official text -/
noncomputable def f_e460b5e5a655 : Fault := { id := "e460b5e5a655", kind := .danglingRef, site := ⟨States.OR.Admin.T860.«s860-034-0394», "1/g", some 7⟩, words := "ORS 759.005(2)(g)", evidence := .missing States.OR.Code.T759.«s759.005» "2/g", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t860/s860-023-0001/8: the provision cited is not in the official text -/
noncomputable def f_936bad4158b4 : Fault := { id := "936bad4158b4", kind := .danglingRef, site := ⟨States.OR.Admin.T860.«s860-023-0001», "8", some 7⟩, words := "ORS 759.005(h)", evidence := .missing States.OR.Code.T759.«s759.005» "h", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t856/s856-025-0030: the provision cited is not in the official text -/
noncomputable def f_9b9e6937272c : Fault := { id := "9b9e6937272c", kind := .danglingRef, site := ⟨States.OR.Admin.T856.«s856-025-0030», "", none⟩, words := "776.405(1)(C)", evidence := .missing States.OR.Code.T776.«s776.405» "1/C", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t160/s160-040-0202/5: the provision cited is not in the official text -/
noncomputable def f_6ebf4443972b : Fault := { id := "6ebf4443972b", kind := .danglingRef, site := ⟨States.OR.Admin.T160.«s160-040-0202», "5", some 37⟩, words := "ORS 79.516", evidence := .notAmong "516" "/us/or/code/t79/s79." States.OR.Code.T79.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t735/s735-022-0100/1: the provision cited is not in the official text -/
noncomputable def f_a9d9877f5341 : Fault := { id := "a9d9877f5341", kind := .danglingRef, site := ⟨States.OR.Admin.T735.«s735-022-0100», "1", some 0⟩, words := "ORS 801.375(1)(b)", evidence := .missing States.OR.Code.T801.«s801.375» "1/b", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t735/s735-154-0060: the provision cited is not in the official text -/
noncomputable def f_f224aeac82e4 : Fault := { id := "f224aeac82e4", kind := .danglingRef, site := ⟨States.OR.Admin.T735.«s735-154-0060», "", none⟩, words := "ORS 801.375(1)(b)", evidence := .missing States.OR.Code.T801.«s801.375» "1/b", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t734/s734-075-0008/14: the provision cited is not in the official text -/
noncomputable def f_e56ef73057b4 : Fault := { id := "e56ef73057b4", kind := .danglingRef, site := ⟨States.OR.Admin.T734.«s734-075-0008», "14", some 13⟩, words := "ORS 803.036 (1b)", evidence := .missing States.OR.Code.T803.«s803.036» "1b", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t735/s735-070-0085/3/c: the provision cited is not in the official text -/
noncomputable def f_d5ba9572d9dd : Fault := { id := "d5ba9572d9dd", kind := .danglingRef, site := ⟨States.OR.Admin.T735.«s735-070-0085», "3/c", some 5⟩, words := "ORS 813.010 (DUII)", evidence := .missing States.OR.Code.T813.«s813.010» "DUII", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t257/s257-030-0170: the provision cited is not in the official text -/
noncomputable def f_92937c6616d2 : Fault := { id := "92937c6616d2", kind := .danglingRef, site := ⟨States.OR.Admin.T257.«s257-030-0170», "", none⟩, words := "ORS 813.160(b)(C)", evidence := .missing States.OR.Code.T813.«s813.160» "b/C", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t257/s257-030-0250: the provision cited is not in the official text -/
noncomputable def f_2a0fca166bb5 : Fault := { id := "2a0fca166bb5", kind := .danglingRef, site := ⟨States.OR.Admin.T257.«s257-030-0250», "", none⟩, words := "ORS 813.160(b)(C)", evidence := .missing States.OR.Code.T813.«s813.160» "b/C", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t734/s734-017-0005/1/a/B: the provision cited is not in the official text -/
noncomputable def f_1610fd961430 : Fault := { id := "1610fd961430", kind := .danglingRef, site := ⟨States.OR.Admin.T734.«s734-017-0005», "1/a/B", some 3⟩, words := "ORS 815.145(4)", evidence := .missing States.OR.Code.T815.«s815.145» "4", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t738/s738-060-0030/1/a: the provision cited is not in the official text -/
noncomputable def f_7d2efce1a23f : Fault := { id := "7d2efce1a23f", kind := .danglingRef, site := ⟨States.OR.Admin.T738.«s738-060-0030», "1/a", some 1⟩, words := "ORS 837.990(3)", evidence := .missing States.OR.Code.T837.«s837.990» "3", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t441/s441-855-0114/1/d: the provision cited is not in the official text -/
noncomputable def f_0c18d5d57dd0 : Fault := { id := "0c18d5d57dd0", kind := .danglingRef, site := ⟨States.OR.Admin.T441.«s441-855-0114», "1/d", some 7⟩, words := "ORS 86A.212(b)", evidence := .missing States.OR.Code.T86A.«s86A.212» "b", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t695/s695-003-0040/2: the provision cited is not in the official text -/
noncomputable def f_d7e9700bc122 : Fault := { id := "d7e9700bc122", kind := .danglingRef, site := ⟨States.OR.Admin.T695.«s695-003-0040», "2", some 1⟩, words := "Article IV, Section 4b, of the Oregon Constitution", evidence := .notAmong "4b" "/us/or/const/tIV/s" States.OR.Const.TIV.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t411/s411-031-0020/45: the provision cited is not in the official text -/
noncomputable def f_c08e67297c57 : Fault := { id := "c08e67297c57", kind := .danglingRef, site := ⟨States.OR.Admin.T411.«s411-031-0020», "45", some 78⟩, words := "Article XV, Section 11, of the Oregon Constitution", evidence := .notAmong "11" "/us/or/const/tXV/s" States.OR.Const.TXV.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t418/s418-010-0010/1: the provision cited is not in the official text -/
noncomputable def f_fae116eff658 : Fault := { id := "fae116eff658", kind := .danglingRef, site := ⟨States.OR.Admin.T418.«s418-010-0010», "1", some 0⟩, words := "Article XV, Section 11 of the Oregon State Constitution", evidence := .notAmong "11" "/us/or/const/tXV/s" States.OR.Const.TXV.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t418/s418-020-0010/9: the provision cited is not in the official text -/
noncomputable def f_3cdbb614000c : Fault := { id := "3cdbb614000c", kind := .danglingRef, site := ⟨States.OR.Admin.T418.«s418-020-0010», "9", some 12⟩, words := "Article XV, Section 11, of the Oregon Constitution", evidence := .notAmong "11" "/us/or/const/tXV/s" States.OR.Const.TXV.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t418/s418-040-0010/6: the provision cited is not in the official text -/
noncomputable def f_90f60d256808 : Fault := { id := "90f60d256808", kind := .danglingRef, site := ⟨States.OR.Admin.T418.«s418-040-0010», "6", some 5⟩, words := "Article XV, Section 11, of the Oregon Constitution", evidence := .notAmong "11" "/us/or/const/tXV/s" States.OR.Const.TXV.Idx.index 0 1, note := "the provision cited is not in the official text" }
/-- /us/or/admin/t695/s695-045-0205: the provision cited is not in the official text -/
noncomputable def f_99c90b2302fd : Fault := { id := "99c90b2302fd", kind := .danglingRef, site := ⟨States.OR.Admin.T695.«s695-045-0205», "", none⟩, words := "section 4(b) Article XV of the Oregon Constitution", evidence := .missing States.OR.Const.TXV.«s4» "b", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t695/s695-045-0020: the provision cited is not in the official text -/
noncomputable def f_9f64aba74469 : Fault := { id := "9f64aba74469", kind := .danglingRef, site := ⟨States.OR.Admin.T695.«s695-045-0020», "", none⟩, words := "Section 4(b)(2) of Article XV of the Oregon Constitution", evidence := .missing States.OR.Const.TXV.«s4» "b/2", note := "the provision cited is not in the official text" }
/-- /us/or/admin/t695/s695-015-0050: the provision cited is not in the official text -/
noncomputable def f_f13147b270b4 : Fault := { id := "f13147b270b4", kind := .danglingRef, site := ⟨States.OR.Admin.T695.«s695-015-0050», "", none⟩, words := "Section 4(b)(2)(d) of Article XV of the Oregon Constitution", evidence := .missing States.OR.Const.TXV.«s4» "b/2/d", note := "the provision cited is not in the official text" }

/-- Every fault in this file sits on an existing provision, and its evidence checks. -/
theorem ok0 : [f_75ac20553cd3, f_e2c492a1d9c0, f_05fbb33099dc, f_e221c5d11147, f_7ca803a5d150, f_b1cbcefb007c, f_c07ae4797577, f_8207b40897b2, f_83a8fd35b546, f_c66206e56a35].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_0f984ee49d85, f_5c7b21f826ed, f_f2536395d160, f_4961426addf5, f_658901b219c1, f_c0f955742257, f_452e13375212, f_4346a11bad37, f_019a3020d3e5, f_60e73de3adf3].all Fault.ok = true := by decide +kernel
theorem ok2 : [f_b44f7eef4b8a, f_13c3a825c250, f_46bc9db17353, f_70fc32f645fa, f_dd7608538906, f_cd3d0d1eef6e, f_46375c46962e, f_32aa53a930f6, f_68bee32830c0, f_403823bd0978].all Fault.ok = true := by decide +kernel
theorem ok3 : [f_8bbcee6c5f78, f_ad3d3100dd15, f_60509451d2b8, f_8f00bcf3d9db, f_7667d2b8848e, f_400137f9d27b, f_0e7138c6f0ed, f_54d73abc3658, f_2655a09f08f9, f_2e1905538763].all Fault.ok = true := by decide +kernel
theorem ok4 : [f_c5035998f7bb, f_18435bdf076e, f_eb0069b75299, f_43ad977f0608, f_fc9df1f93208, f_99fc38d882e9, f_0dd82cdc9a55, f_b29dbe74aba0, f_34310461f1a0, f_e460b5e5a655].all Fault.ok = true := by decide +kernel
theorem ok5 : [f_936bad4158b4, f_9b9e6937272c, f_6ebf4443972b, f_a9d9877f5341, f_f224aeac82e4, f_e56ef73057b4, f_d5ba9572d9dd, f_92937c6616d2, f_2a0fca166bb5, f_1610fd961430].all Fault.ok = true := by decide +kernel
theorem ok6 : [f_7d2efce1a23f, f_0c18d5d57dd0, f_d7e9700bc122, f_c08e67297c57, f_fae116eff658, f_3cdbb614000c, f_90f60d256808, f_99c90b2302fd, f_9f64aba74469, f_f13147b270b4].all Fault.ok = true := by decide +kernel
noncomputable def all : List Fault := [f_75ac20553cd3, f_e2c492a1d9c0, f_05fbb33099dc, f_e221c5d11147, f_7ca803a5d150, f_b1cbcefb007c, f_c07ae4797577, f_8207b40897b2, f_83a8fd35b546, f_c66206e56a35, f_0f984ee49d85, f_5c7b21f826ed, f_f2536395d160, f_4961426addf5, f_658901b219c1, f_c0f955742257, f_452e13375212, f_4346a11bad37, f_019a3020d3e5, f_60e73de3adf3, f_b44f7eef4b8a, f_13c3a825c250, f_46bc9db17353, f_70fc32f645fa, f_dd7608538906, f_cd3d0d1eef6e, f_46375c46962e, f_32aa53a930f6, f_68bee32830c0, f_403823bd0978, f_8bbcee6c5f78, f_ad3d3100dd15, f_60509451d2b8, f_8f00bcf3d9db, f_7667d2b8848e, f_400137f9d27b, f_0e7138c6f0ed, f_54d73abc3658, f_2655a09f08f9, f_2e1905538763, f_c5035998f7bb, f_18435bdf076e, f_eb0069b75299, f_43ad977f0608, f_fc9df1f93208, f_99fc38d882e9, f_0dd82cdc9a55, f_b29dbe74aba0, f_34310461f1a0, f_e460b5e5a655, f_936bad4158b4, f_9b9e6937272c, f_6ebf4443972b, f_a9d9877f5341, f_f224aeac82e4, f_e56ef73057b4, f_d5ba9572d9dd, f_92937c6616d2, f_2a0fca166bb5, f_1610fd961430, f_7d2efce1a23f, f_0c18d5d57dd0, f_d7e9700bc122, f_c08e67297c57, f_fae116eff658, f_3cdbb614000c, f_90f60d256808, f_99c90b2302fd, f_9f64aba74469, f_f13147b270b4]
/-- These faults are proved from the official structure, not merely recorded. -/
theorem proved : [f_75ac20553cd3, f_e2c492a1d9c0, f_05fbb33099dc, f_e221c5d11147, f_7ca803a5d150, f_b1cbcefb007c, f_c07ae4797577, f_8207b40897b2, f_83a8fd35b546, f_c66206e56a35, f_0f984ee49d85, f_5c7b21f826ed, f_f2536395d160, f_4961426addf5, f_658901b219c1, f_c0f955742257, f_452e13375212, f_4346a11bad37, f_019a3020d3e5, f_60e73de3adf3, f_b44f7eef4b8a, f_13c3a825c250, f_46bc9db17353, f_70fc32f645fa, f_dd7608538906, f_cd3d0d1eef6e, f_46375c46962e, f_32aa53a930f6, f_68bee32830c0, f_403823bd0978, f_8bbcee6c5f78, f_ad3d3100dd15, f_60509451d2b8, f_8f00bcf3d9db, f_7667d2b8848e, f_400137f9d27b, f_0e7138c6f0ed, f_54d73abc3658, f_2655a09f08f9, f_2e1905538763, f_c5035998f7bb, f_18435bdf076e, f_eb0069b75299, f_43ad977f0608, f_fc9df1f93208, f_99fc38d882e9, f_0dd82cdc9a55, f_b29dbe74aba0, f_34310461f1a0, f_e460b5e5a655, f_936bad4158b4, f_9b9e6937272c, f_6ebf4443972b, f_a9d9877f5341, f_f224aeac82e4, f_e56ef73057b4, f_d5ba9572d9dd, f_92937c6616d2, f_2a0fca166bb5, f_1610fd961430, f_7d2efce1a23f, f_0c18d5d57dd0, f_d7e9700bc122, f_c08e67297c57, f_fae116eff658, f_3cdbb614000c, f_90f60d256808, f_99c90b2302fd, f_9f64aba74469, f_f13147b270b4].all (fun f => f.evidence.proves) = true := by decide +kernel

end States.OR.Faults.DanglingRef.F9
