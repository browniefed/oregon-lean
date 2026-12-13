import UsLaw.Kernel.Fault
import States.OR.Code.T10.S0
import States.OR.Code.T18.S0
import States.OR.Code.T310.S0
import States.OR.Code.T342.S0
import States.OR.Code.T455.S0
import States.OR.Code.T561.S0
import States.OR.Code.T59.S0
import States.OR.Code.T621.S0
import States.OR.Code.T658.S0
import States.OR.Code.T86A.S0
import States.OR.Const.TXI.S0

namespace States.OR.Faults.Punctuation.F0
open UsLaw

/-- /us/or/code/t10/s10.090/1: Subsection 1 ends with a stray trailing backtick in "jury of inquest.`". -/
noncomputable def f_Rf9e755664d01 : Fault := { id := "Rf9e755664d01", kind := .punctuation, site := ⟨States.OR.Code.T10.«s10.090», "1", some 0⟩, words := "jury of inquest.`", evidence := .reading "jury of inquest.`" "Subsection 1 ends with a stray trailing backtick in \"jury of inquest.`\".", note := "Subsection 1 ends with a stray trailing backtick in \"jury of inquest.`\"." }
/-- /us/or/code/t18/s18.850/_1/3: Missing space in "ONLYTO CLAIM AN INTEREST" where "ONLY TO" is clearly intended. -/
noncomputable def f_R214ace429788 : Fault := { id := "R214ace429788", kind := .punctuation, site := ⟨States.OR.Code.T18.«s18.850», "_1/3", some 4⟩, words := "ONLYTO CLAIM AN", evidence := .reading "ONLYTO CLAIM AN" "Missing space in \"ONLYTO CLAIM AN INTEREST\" where \"ONLY TO\" is clearly intended.", note := "Missing space in \"ONLYTO CLAIM AN INTEREST\" where \"ONLY TO\" is clearly intended." }
/-- /us/or/code/t310/s310.055/2: The opening parenthesis in "(or such lesser amount as is certified to the assessor under ORS 310.206 (4)(b):" is never closed before the colon. -/
noncomputable def f_Rad52a14dd9e2 : Fault := { id := "Rad52a14dd9e2", kind := .punctuation, site := ⟨States.OR.Code.T310.«s310.055», "2", some 1⟩, words := "certified to the assessor under ORS 310.206 (4)(b):", evidence := .reading "certified to the assessor under ORS 310.206 (4)(b):" "The opening parenthesis in \"(or such lesser amount as is certified to the assessor under ORS 310.206 (4)(b):\" is never closed before the colon.", note := "The opening parenthesis in \"(or such lesser amount as is certified to the assessor under ORS 310.206 (4)(b):\" is never closed before the colon." }
/-- /us/or/code/t342/s342.187/_6/D/6/v/vii: Item "viii. Disclosure" is run inline into subdivision vii after "personal privacy." instead of being set off as a separate subdivision. -/
noncomputable def f_Rbd11f2ddacc2 : Fault := { id := "Rbd11f2ddacc2", kind := .punctuation, site := ⟨States.OR.Code.T342.«s342.187», "_6/D/6/v/vii", some 107⟩, words := "unwarranted invasion of personal privacy. viii. Disclosure", evidence := .reading "unwarranted invasion of personal privacy. viii. Disclosure" "Item \"viii. Disclosure\" is run inline into subdivision vii after \"personal privacy.\" instead of being set off as a separate subdivision.", note := "Item \"viii. Disclosure\" is run inline into subdivision vii after \"personal privacy.\" instead of being set off as a separate subdivision." }
/-- /us/or/code/t455/s455.010/10/b: An erroneous comma splits the noun phrase in "Any portion, of a building or structure". -/
noncomputable def f_R78cf5b4672ca : Fault := { id := "R78cf5b4672ca", kind := .punctuation, site := ⟨States.OR.Code.T455.«s455.010», "10/b", some 24⟩, words := "Any portion, of a building", evidence := .reading "Any portion, of a building" "An erroneous comma splits the noun phrase in \"Any portion, of a building or structure\".", note := "An erroneous comma splits the noun phrase in \"Any portion, of a building or structure\"." }
/-- /us/or/code/t561/s561.200/3: The phrase "with the officer agent or employee" omits the comma after "officer" used earlier in "such officer, agent or employee". -/
noncomputable def f_R8f6e18606294 : Fault := { id := "R8f6e18606294", kind := .punctuation, site := ⟨States.OR.Code.T561.«s561.200», "3", some 2⟩, words := "with the officer agent or employee", evidence := .reading "with the officer agent or employee" "The phrase \"with the officer agent or employee\" omits the comma after \"officer\" used earlier in \"such officer, agent or employee\".", note := "The phrase \"with the officer agent or employee\" omits the comma after \"officer\" used earlier in \"such officer, agent or employee\"." }
/-- /us/or/code/t59/s59.580/2/c: Errant period after "or" in "Peter Q. Brown or. John S. Brown" breaks the illustration. -/
noncomputable def f_Re804300695cc : Fault := { id := "Re804300695cc", kind := .punctuation, site := ⟨States.OR.Code.T59.«s59.580», "2/c", some 4⟩, words := "Peter Q. Brown or. John", evidence := .reading "Peter Q. Brown or. John" "Errant period after \"or\" in \"Peter Q. Brown or. John S. Brown\" breaks the illustration.", note := "Errant period after \"or\" in \"Peter Q. Brown or. John S. Brown\" breaks the illustration." }
/-- /us/or/code/t621/s621.169/4: The possessive ending in "additional users of the dairy products plant’s under standards" is ungrammatical; it should read "plant" without the apostrophe-s. -/
noncomputable def f_R41b17903615c : Fault := { id := "R41b17903615c", kind := .punctuation, site := ⟨States.OR.Code.T621.«s621.169», "4", some 3⟩, words := "additional users of the dairy products plant’s", evidence := .reading "additional users of the dairy products plant’s" "The possessive ending in \"additional users of the dairy products plant’s under standards\" is ungrammatical; it should read \"plant\" without the apostrophe-s.", note := "The possessive ending in \"additional users of the dairy products plant’s under standards\" is ungrammatical; it should read \"plant\" without the apostrophe-s." }
/-- /us/or/code/t658/s658.205/3: An erroneous comma separates the auxiliary verb from the main verb in "may, waive the provisions". -/
noncomputable def f_Rd07aca720605 : Fault := { id := "Rd07aca720605", kind := .punctuation, site := ⟨States.OR.Code.T658.«s658.205», "3", some 2⟩, words := "may, waive the provisions", evidence := .reading "may, waive the provisions" "An erroneous comma separates the auxiliary verb from the main verb in \"may, waive the provisions\".", note := "An erroneous comma separates the auxiliary verb from the main verb in \"may, waive the provisions\"." }
/-- /us/or/code/t86A/s86A.336/1/b: Paragraph 1/b prints a closing double quotation mark instead of a possessive apostrophe in "Business Services” permission". -/
noncomputable def f_R2a9201af798e : Fault := { id := "R2a9201af798e", kind := .punctuation, site := ⟨States.OR.Code.T86A.«s86A.336», "1/b", some 2⟩, words := "Business Services” permission", evidence := .reading "Business Services” permission" "Paragraph 1/b prints a closing double quotation mark instead of a possessive apostrophe in \"Business Services” permission\".", note := "Paragraph 1/b prints a closing double quotation mark instead of a possessive apostrophe in \"Business Services” permission\"." }
/-- /us/or/const/tXI/s6/1: An extraneous period appears between "the" and "state" in "the. state shall not subscribe". -/
noncomputable def f_Rbc9cb8365b1f : Fault := { id := "Rbc9cb8365b1f", kind := .punctuation, site := ⟨States.OR.Const.TXI.«s6», "1", some 0⟩, words := "the. state shall not", evidence := .reading "the. state shall not" "An extraneous period appears between \"the\" and \"state\" in \"the. state shall not subscribe\".", note := "An extraneous period appears between \"the\" and \"state\" in \"the. state shall not subscribe\"." }

/-- Every fault in this file sits on an existing provision, and its evidence checks. -/
theorem ok0 : [f_Rf9e755664d01, f_R214ace429788, f_Rad52a14dd9e2, f_Rbd11f2ddacc2, f_R78cf5b4672ca, f_R8f6e18606294, f_Re804300695cc, f_R41b17903615c, f_Rd07aca720605, f_R2a9201af798e].all Fault.ok = true := by decide +kernel
theorem ok1 : [f_Rbc9cb8365b1f].all Fault.ok = true := by decide +kernel
noncomputable def all : List Fault := [f_Rf9e755664d01, f_R214ace429788, f_Rad52a14dd9e2, f_Rbd11f2ddacc2, f_R78cf5b4672ca, f_R8f6e18606294, f_Re804300695cc, f_R41b17903615c, f_Rd07aca720605, f_R2a9201af798e, f_Rbc9cb8365b1f]

end States.OR.Faults.Punctuation.F0
