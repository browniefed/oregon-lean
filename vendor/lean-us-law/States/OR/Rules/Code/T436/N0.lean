import UsLaw.Kernel.Norm
import States.OR.Code.T436.S0

namespace States.OR.Rules.Code.T436.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T436.«s436.200»
noncomputable abbrev x1 : Sec := States.OR.Code.T436.«s436.205»
noncomputable abbrev x2 : Sec := States.OR.Code.T436.«s436.215»
noncomputable abbrev x3 : Sec := States.OR.Code.T436.«s436.225»
noncomputable abbrev x4 : Sec := States.OR.Code.T436.«s436.235»
noncomputable abbrev x5 : Sec := States.OR.Code.T436.«s436.245»
noncomputable abbrev x6 : Sec := States.OR.Code.T436.«s436.255»
noncomputable abbrev x7 : Sec := States.OR.Code.T436.«s436.265»
noncomputable abbrev x8 : Sec := States.OR.Code.T436.«s436.275»
noncomputable abbrev x9 : Sec := States.OR.Code.T436.«s436.285»
noncomputable abbrev x10 : Sec := States.OR.Code.T436.«s436.295»
noncomputable abbrev x11 : Sec := States.OR.Code.T436.«s436.305»
noncomputable abbrev x12 : Sec := States.OR.Code.T436.«s436.315»
noncomputable abbrev x13 : Sec := States.OR.Code.T436.«s436.325»
noncomputable abbrev x14 : Sec := States.OR.Code.T436.«s436.335»

noncomputable def c_s436_200 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.permission, "person", "be sterilized upon request and medical advice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.exemption, "health care provider or hospital", "not liable for lack of spousal consent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.permission, "health agencies", "conduct free male sterilization clinics per 435.205", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/a", some 4⟩, [⟨.power, "nurse practitioner", "provide medical advice about sterilization procedure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/b", some 5⟩, [⟨.permission, "nurse practitioner", "sign sterilization consent form", [], [], "signed at least 30 days prior", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/c", some 6⟩, [⟨.prohibition, "nurse practitioner", "sign sterilization consent form", [], [], "signed fewer than 30 days prior", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/d", some 7⟩, [⟨.prohibition, "nurse practitioner", "perform sterilization procedure", [], ["nurse practitioner may perform vasectomy"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s436_205 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], true⟩,
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.definition, "Best interest", "individual is physically capable of procreating", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.definition, "Best interest", "individual likely to engage in sexual activity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/c", some 3⟩, [⟨.definition, "Best interest", "less drastic alternative contraceptive methods unworkable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/d", some 4⟩, [⟨.definition, "Best interest", "method conforms to standard practice, least intrusive", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/e", some 5⟩, [⟨.definition, "Best interest", "disability permanently prevents caring for child", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 6⟩, [], true⟩,
    ⟨⟨x1, "2/a", some 7⟩, [⟨.definition, "Informed consent", "sterilization consent based on understanding per 436.225", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 8⟩, [⟨.definition, "Informed consent", "sterilization consent given by competent individual", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/c", some 9⟩, [⟨.definition, "Informed consent", "sterilization consent wholly voluntary and free from coercion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "3", some 10⟩, [⟨.definition, "Respondent", "individual for whom sterilization is sought", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "4", some 11⟩, [⟨.definition, "Sterilization", "procedure rendering individual permanently incapable of procreating", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s436_215 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.purpose, "Legislative Assembly", "safeguards to prevent indiscriminate sterilization", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s436_225 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "physician, associate, or nurse practitioner", "offer to answer questions and provide advice", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.duty, "physician, associate, or nurse practitioner", "advise consent may be withdrawn anytime", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.duty, "physician, associate, or nurse practitioner", "describe alternative family planning methods", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/c", some 3⟩, [⟨.duty, "physician, associate, or nurse practitioner", "advise sterilization procedure is considered irreversible", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/d", some 4⟩, [⟨.duty, "physician, associate, or nurse practitioner", "explain specific sterilization procedure to be performed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/e", some 5⟩, [⟨.duty, "physician, associate, or nurse practitioner", "describe discomforts, risks, and anesthetic effects", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/f", some 6⟩, [⟨.duty, "physician, associate, or nurse practitioner", "describe expected benefits of sterilization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 7⟩, [⟨.prohibition, "parent, legal guardian, or conservator", "give substitute consent for sterilization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 8⟩, [⟨.prohibition, "physician, associate, or nurse practitioner", "perform sterilization without court determination", ["reason to believe individual unable consent"], [], "", "", "", [], ""⟩,
        ⟨.power, "circuit court", "permit sterilization", ["person lacks capacity", "at least 18", "best interest"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 9⟩, [], true⟩,
    ⟨⟨x3, "4/a", some 10⟩, [⟨.prohibition, "health care provider", "obtain informed consent during labor or childbirth", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/b", some 11⟩, [⟨.prohibition, "health care provider", "obtain informed consent while obtaining abortion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/c", some 12⟩, [⟨.prohibition, "health care provider", "obtain consent while influenced by substances", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s436_235 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.permission, "person seeking sterilization or practitioner or interested person", "file petition for consent determination", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "petitioner", "file petition in respondent's county circuit court", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s436_245 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.procedure, "petitioner", "execute consent determination petition under oath", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1", some 0⟩, [⟨.procedure, "petitioner", "set forth respondent's name, age, residence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.procedure, "petitioner", "set forth relatives, guardian, or conservator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.procedure, "petitioner", "set forth facts describing alleged consent inability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.procedure, "petitioner", "set forth likelihood of future informed decision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 4⟩, [⟨.procedure, "petitioner", "set forth reasons sterilization is sought", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6", some 5⟩, [⟨.procedure, "petitioner", "set forth details of initiating/assisting person", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s436_255 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "court", "assign time and place for hearing", [], [], "within 30 days of petition", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.power, "court", "hold hearing outside courtroom to facilitate presence", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "serve petition and notice on respondent, relatives", [], [], "at least 14 days before hearing", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/a", some 2⟩, [⟨.duty, "court", "give notice to spouse", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b", some 3⟩, [⟨.duty, "court", "give notice to sibling", ["no living parents"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/c", some 4⟩, [⟨.duty, "court", "give notice to ORS 192.517 (1) system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/d", some 5⟩, [⟨.duty, "court", "give notice to other interested persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 6⟩, [⟨.procedure, "court", "serve nonresident parent or guardian by mail", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "court", "file affidavit if parent/guardian residence unknown", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s436_265 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "court", "appoint suitable counsel at state expense", ["respondent requests counsel", "financially eligible"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.duty, "court", "appoint suitable counsel", ["respondent unrepresented", "unable to request"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.effect, "appointed counsel compensation", "paid as provided in ORS 135.055", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "court", "determine and pay compensation and expenses", ["respondent lacks sufficient means"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s436_275 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "court", "receive evidence on ability to consent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [⟨.procedure, "court", "receive testimony regarding ORS 436.225 (1) info", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.procedure, "court", "receive reports from three-professional interdisciplinary team", [], [], "", "at least 3 professionals", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b/A", some 3⟩, [⟨.procedure, "interdisciplinary team", "report specific information regarding consent ability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b/B", some 4⟩, [⟨.procedure, "interdisciplinary team", "indicate specific consent aspects respondent lacks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b/C", some 5⟩, [⟨.procedure, "interdisciplinary team", "explain reason for professional opinion", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 6⟩, [], false⟩,
    ⟨⟨x8, "2/a", some 7⟩, [⟨.definition, "testimony", "sworn in-person testimony by respondent", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/b", some 8⟩, [⟨.definition, "testimony", "sworn affidavit if presence waived", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 9⟩, [⟨.right, "respondent or counsel", "present evidence and cross-examine witnesses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 10⟩, [⟨.power, "court", "subpoena witnesses or necessary persons", [], [], "", "", "", [], ""⟩,
        ⟨.right, "petitioner or respondent", "compel witness attendance under criminal procedure", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "subpoena issuer", "use form describing probate sterilization proceeding", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s436_285 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.duty, "respondent", "be present at consent hearing", [], ["waived personally or by attorney"], "", "", "", [], ""⟩,
        ⟨.power, "court", "approve waiver only if disruptive or contraindicated", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "inquire regarding respondent's medication at hearing", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s436_295 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [⟨.duty, "court", "issue order permitting sterilization", ["determines respondent can give informed consent"], [], "", "", "", [], ""⟩,
        ⟨.duty, "practitioner and hospital", "obtain written informed consent before sterilization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [⟨.duty, "court", "issue order forbidding sterilization", ["respondent refuses consent"], ["rehearing after different choice"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 3⟩, [⟨.duty, "court", "retain jurisdiction and continue best-interests hearing", ["respondent lacks consent ability"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s436_305 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "court", "hear medical, psychological and social evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.right, "respondent or counsel", "present evidence and cross-examine witnesses", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "subpoena witnesses or necessary persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 2⟩, [⟨.power, "court", "give consent to sterilization", ["clear and convincing best-interest finding"], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "furnish findings to support conclusion", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s436_315 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.duty, "court", "appoint suitable counsel on appeal", ["respondent financially eligible"], [], "", "", "", [], ""⟩,
        ⟨.effect, "appointed counsel compensation", "determined and paid under ORS 138.500", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s436_325 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.other, "surgical procedures", "medically indicated procedures not limited", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "any person", "perform hysterectomy solely for sterilization/hygiene", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s436_335 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "court", "report case disposition to Court Administrator", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Court Administrator", "forward reported information to protection system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.duty, "ORS 192.517 (1) system", "review cases biennially and report to Assembly", [], [], "biennially", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s436_200, c_s436_205, c_s436_215, c_s436_225, c_s436_235, c_s436_245, c_s436_255, c_s436_265, c_s436_275, c_s436_285, c_s436_295, c_s436_305, c_s436_315, c_s436_325, c_s436_335]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s436_200, c_s436_205, c_s436_215, c_s436_225, c_s436_235, c_s436_245, c_s436_255, c_s436_265, c_s436_275, c_s436_285, c_s436_295, c_s436_305, c_s436_315, c_s436_325, c_s436_335].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T436.N0
