import UsLaw.Kernel.Norm
import States.OR.Const.TI.S0

namespace States.OR.Rules.Const.TI.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Const.TI.«s1»
noncomputable abbrev x1 : Sec := States.OR.Const.TI.«s10»
noncomputable abbrev x2 : Sec := States.OR.Const.TI.«s11»
noncomputable abbrev x3 : Sec := States.OR.Const.TI.«s12»
noncomputable abbrev x4 : Sec := States.OR.Const.TI.«s13»
noncomputable abbrev x5 : Sec := States.OR.Const.TI.«s14»
noncomputable abbrev x6 : Sec := States.OR.Const.TI.«s15»
noncomputable abbrev x7 : Sec := States.OR.Const.TI.«s16»
noncomputable abbrev x8 : Sec := States.OR.Const.TI.«s17»
noncomputable abbrev x9 : Sec := States.OR.Const.TI.«s18»
noncomputable abbrev x10 : Sec := States.OR.Const.TI.«s19»
noncomputable abbrev x11 : Sec := States.OR.Const.TI.«s2»
noncomputable abbrev x12 : Sec := States.OR.Const.TI.«s20»
noncomputable abbrev x13 : Sec := States.OR.Const.TI.«s21»
noncomputable abbrev x14 : Sec := States.OR.Const.TI.«s22»
noncomputable abbrev x15 : Sec := States.OR.Const.TI.«s23»
noncomputable abbrev x16 : Sec := States.OR.Const.TI.«s24»
noncomputable abbrev x17 : Sec := States.OR.Const.TI.«s25»
noncomputable abbrev x18 : Sec := States.OR.Const.TI.«s26»
noncomputable abbrev x19 : Sec := States.OR.Const.TI.«s27»
noncomputable abbrev x20 : Sec := States.OR.Const.TI.«s28»
noncomputable abbrev x21 : Sec := States.OR.Const.TI.«s29»
noncomputable abbrev x22 : Sec := States.OR.Const.TI.«s3»
noncomputable abbrev x23 : Sec := States.OR.Const.TI.«s30»
noncomputable abbrev x24 : Sec := States.OR.Const.TI.«s32»
noncomputable abbrev x25 : Sec := States.OR.Const.TI.«s33»
noncomputable abbrev x26 : Sec := States.OR.Const.TI.«s39»
noncomputable abbrev x27 : Sec := States.OR.Const.TI.«s4»
noncomputable abbrev x28 : Sec := States.OR.Const.TI.«s40»
noncomputable abbrev x29 : Sec := States.OR.Const.TI.«s41»
noncomputable abbrev x30 : Sec := States.OR.Const.TI.«s42»
noncomputable abbrev x31 : Sec := States.OR.Const.TI.«s43»
noncomputable abbrev x32 : Sec := States.OR.Const.TI.«s44»
noncomputable abbrev x33 : Sec := States.OR.Const.TI.«s45»
noncomputable abbrev x34 : Sec := States.OR.Const.TI.«s46»
noncomputable abbrev x35 : Sec := States.OR.Const.TI.«s5»
noncomputable abbrev x36 : Sec := States.OR.Const.TI.«s6»
noncomputable abbrev x37 : Sec := States.OR.Const.TI.«s7»
noncomputable abbrev x38 : Sec := States.OR.Const.TI.«s8»
noncomputable abbrev x39 : Sec := States.OR.Const.TI.«s9»

noncomputable def c_s1 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.right, "all men", "equal in right when forming compact", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "all power", "inherent in the people", [], [], "", "", "", [], ""⟩,
        ⟨.right, "people", "alter, reform, or abolish government", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s10 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.prohibition, "court", "be secret", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "administer justice openly, completely, without delay", [], [], "", "", "", [], ""⟩,
        ⟨.right, "every man", "remedy by due course of law", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s11 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.right, "accused", "public trial by impartial local jury", [], [], "", "", "", [], ""⟩,
        ⟨.right, "accused", "be heard by self and counsel", [], [], "", "", "", [], ""⟩,
        ⟨.right, "accused", "demand nature, cause, copy of accusation", [], [], "", "", "", [], ""⟩,
        ⟨.right, "accused", "meet witnesses and have compulsory process", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "accused", "waive jury trial with judge's consent", [], ["capital cases"], "", "", "", [], ""⟩,
        ⟨.effect, "circuit court jury", "ten members may render verdict", [], ["first degree murder guilty verdict"], "", "", "", [], ""⟩,
        ⟨.effect, "prior criminal laws", "continue for crimes committed before amendment", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s12 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.prohibition, "state", "put person in jeopardy twice", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "state", "compel accused to testify against himself", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s13 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.prohibition, "custodial authority", "treat arrested or confined person unnecessarily rigorously", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s14 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.right, "accused", "bailable by sufficient sureties", [], ["murder and treason"], "", "", "", [], ""⟩,
        ⟨.prohibition, "court", "grant bail for murder or treason", ["proof evident or presumption strong"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s15 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.purpose, "laws for punishment", "founded on protection, responsibility, accountability, reformation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s16 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.prohibition, "court", "require excessive bail or fines", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "court", "inflict cruel and unusual punishments", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "proportion penalties to the offense", [], [], "", "", "", [], ""⟩,
        ⟨.right, "jury", "determine law and facts under court direction", [], [], "", "", "", [], ""⟩,
        ⟨.right, "accused", "new trial as in civil cases", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s17 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.right, "parties to civil cases", "trial by jury shall remain inviolate", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s18 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.prohibition, "state", "take property or services without just compensation", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "state", "take without compensation first assessed, tendered", [], ["case of the state"], "", "", "", [], ""⟩,
        ⟨.effect, "transportation ways for resources", "declared a public use", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s19 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.prohibition, "court", "order imprisonment for debt", [], ["fraud or absconding debtors"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s2 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.right, "all men", "worship Almighty God according to conscience", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s20 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.prohibition, "state", "grant unequal privileges or immunities to citizens", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s21 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.prohibition, "state", "pass ex-post facto laws or impair contracts", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "state", "make laws take effect on unauthorized authority", [], ["provided in this Constitution"], "", "", "", [], ""⟩,
        ⟨.permission, "state", "condition specified local laws on elector vote", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s22 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.prohibition, "state", "suspend operation of laws", [], ["authority of Legislative Assembly"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s23 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.prohibition, "state", "suspend writ of habeas corpus", [], ["rebellion or invasion requiring it"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s24 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.definition, "Treason", "levying war or adhering to enemies", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "court", "convict treason without two witnesses or confession", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s25 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.prohibition, "court", "work corruption of blood or forfeiture", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s26 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.prohibition, "state", "restrain peaceful assembly, instructing representatives, petitioning", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s27 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.right, "people", "bear arms for defense", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Military", "kept in subordination to civil power", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s28 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.prohibition, "military", "quarter soldiers without consent in peace", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "military", "quarter soldiers in war except by law", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s29 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.prohibition, "state", "grant titles of nobility or hereditary distinctions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s3 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.prohibition, "state", "control religious opinions or interfere with conscience", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s30 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.prohibition, "state", "prohibit emigration from the State", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s32 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.prohibition, "state", "impose tax without consent of people or assembly", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "taxing authority", "maintain uniform taxation on same class", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s33 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.effect, "enumeration of rights", "shall not impair others retained by people", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s39 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.power, "State", "license alcohol sales by individual glass", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Legislative Assembly", "provide safeguards and carry out amendment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "1", some 0⟩, [⟨.right, "voters of county or city", "local option election on liquor power", [], [], "", "", "incorporated city of 500+", [], ""⟩,
        ⟨.duty, "Legislative Assembly", "prescribe procedure for local option election", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "elections officials", "vote on petition at regular biennial election", ["petition filed by 15% voters"], [], "not less than 60 days before", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.duty, "state", "apply liquor legislation uniformly and treat equally", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "provisions of section", "liberally construed", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s4 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.prohibition, "state", "require religious test for public office", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s40 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.penalty, "person guilty of aggravated murder", "death or life imprisonment as provided", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s41 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [], true⟩,
    ⟨⟨x29, "2", some 1⟩, [⟨.duty, "inmates of state corrections institutions", "actively engage full-time in work or training", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "corrections director", "establish, oversee cost-effective work and training programs", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "corrections director", "include boot camp prison programs", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "corrections director", "provide education as part of training", ["inmate engaged half-time in hands-on work"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 2⟩, [⟨.duty, "inmate", "begin full-time work or training immediately", [], [], "upon admission to corrections institution", "", "", [], ""⟩,
        ⟨.power, "corrections director", "determine specific hours per day of work", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "inmate", "claim legally enforceable right to job or compensation", [], [], "", "", "", [], ""⟩,
        ⟨.power, "corrections director", "reduce or exempt work participation for disabled inmates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 3⟩, [⟨.duty, "corrections officials", "maintain sufficient work and training programs", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "corrections officials", "provide treatment for addicted inmates", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "5", some 4⟩, [⟨.purpose, "people", "taxpayer institutions benefit from inmate work", [], [], "", "", "", [], ""⟩,
        ⟨.purpose, "people", "prison work programs achieve savings or profit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "6", some 5⟩, [⟨.effect, "provisions of section", "mandatory for state, permissive for local", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "state or local government", "prevent local body from implementing section", [], [], "", "", "", [], ""⟩,
        ⟨.power, "county or city governing body", "determine compensation and adopt powers or exemptions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "7", some 6⟩, [⟨.duty, "corrections director", "seek proposals to use inmate work", [], [], "", "", "", [], ""⟩,
        ⟨.power, "corrections director", "install plants and acquire machinery", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "corrections director", "use every effort to contract with enterprises", [], [], "", "", "", [], ""⟩,
        ⟨.power, "corrections director", "delegate powers and duties under this section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "8", some 9⟩, [⟨.power, "corrections director", "determine and establish inmate compensation", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "inmate compensation", "minimum or prevailing wage laws", [], ["required by federal law"], "", "", "", [], ""⟩,
        ⟨.exemption, "inmate compensation", "unemployment compensation taxes under federal law", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "inmate injury or disease", "covered by inmate injury fund", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "corrections director", "use inmate compensation only for specified purposes", [], ["required by federal or state law"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "9", some 15⟩, [⟨.duty, "corrections director", "keep prison program income separate from general fund", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "prison industry work programs", "statutory competitive bid and purchase requirements", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "prison work expenditures", "legislative appropriations process", ["relying on non-tax, non-fee income"], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Legislative Assembly", "appropriate state taxes and fees for expenditures", [], [], "", "", "", [], ""⟩,
        ⟨.power, "corrections director", "regulate and approve state prison work programs", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "corrections director", "make state records available for audit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "10", some 16⟩, [⟨.right, "public agency or private enterprise", "obtain prison work products without restriction", [], [], "", "", "", [], ""⟩,
        ⟨.power, "corrections director", "set terms for prison products and services", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "corrections director", "avoid displacing preexisting private enterprise", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "corrections director", "avoid displacing programs employing disabled persons", [], [], "", "", "", [], ""⟩,
        ⟨.power, "corrections director", "decide in sole discretion to modify programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "11", some 17⟩, [⟨.duty, "corrections director", "use inmate work for institutional operations", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "every state agency", "cooperate with corrections director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "12", some 18⟩, [⟨.definition, "full-time", "equivalent of 40 hours per week", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "corrections director", "person in charge of state corrections system", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "13", some 19⟩, [⟨.effect, "section", "self-implementing and supersedes inconsistent statutes", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "section", "part held invalid does not affect remainder", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 9, some 15, some 16, some 17, some 18, some 19]⟩

noncomputable def c_s42 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [], true⟩,
    ⟨⟨x30, "1/a", some 1⟩, [⟨.right, "crime victim", "present and informed of critical open-court stages", [], [], "", "", "", [], ""⟩,
        ⟨.right, "crime victim", "heard at release hearing and sentencing or disposition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/b", some 2⟩, [⟨.right, "crime victim", "obtain conviction, sentence, history and release info", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/c", some 3⟩, [⟨.right, "crime victim", "refuse interview, deposition or discovery request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/d", some 4⟩, [⟨.right, "crime victim", "receive prompt restitution from convicted criminal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/e", some 5⟩, [⟨.right, "crime victim", "obtain open-court proceeding transcript if prepared", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/f", some 6⟩, [⟨.right, "crime victim", "consulted on plea negotiations for violent felony", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/g", some 7⟩, [⟨.right, "crime victim", "informed of rights as soon as practicable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 8⟩, [⟨.effect, "this section", "applies to pending or commenced proceedings", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "this section", "does not reduce federal constitutional rights", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "this section", "supersedes conflicting Oregon constitutional sections", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "person", "use section for damages or invalidating proceedings", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "person", "invalidate court ruling or suspend proceeding", [], ["subsections (3) and (4)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "3/a", some 10⟩, [⟨.right, "victim", "remedy by due course of law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "6", some 11⟩, [⟨.other, "victim", "remedy by due course of law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "6/b", some 12⟩, [⟨.permission, "victim", "assert claim in pending case or mandamus", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "criminal defendant", "includes alleged youth offender in delinquency proceedings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "6/c", some 13⟩, [⟨.power, "Legislative Assembly", "provide for effectuation of subsection provisions", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "victim", "person suffering direct harm from crime; guardian", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "6/d", some 14⟩, [⟨.prohibition, "victim claim", "suspend proceeding violating defendant constitutional right", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "violent felony", "felony with actual/threatened serious injury or sex", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "4", some 15⟩, [⟨.power, "prosecuting attorney", "assert and enforce victim rights", ["upon victim request"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "5", some 16⟩, [⟨.duty, "court", "suspend rights under section", ["cause affidavit in minor or organized crime case"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "6/a", some 18⟩, [⟨.definition, "convicted criminal", "includes youth offender in delinquency proceedings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "7", some 22⟩, [⟨.effect, "people of Oregon", "considered victims if no person determined victim", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "criminal defendant", "considered victim", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 18, some 22]⟩

noncomputable def c_s43 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [], true⟩,
    ⟨⟨x31, "1/a", some 1⟩, [⟨.right, "crime victim", "reasonably protected from criminal defendant or offender", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/b", some 2⟩, [⟨.right, "crime victim", "pretrial release decisions based on protection principle", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "certain serious crimes", "not bailable", ["proof evident or presumption strong"], [], "", "", "", [], ""⟩,
        ⟨.effect, "other violent felonies", "not bailable", ["probable cause and danger shown clearly"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 3⟩, [⟨.effect, "this section", "applies to pending or commenced proceedings", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "this section", "does not abridge federal constitutional rights", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "person", "use section for damages or invalidating proceedings", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "person", "invalidate ruling or suspend proceedings", [], ["subsections (4)(b) and (5)"], "", "", "", [], ""⟩,
        ⟨.effect, "this section", "supersedes conflicting Oregon constitutional sections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3", some 4⟩, [], true⟩,
    ⟨⟨x31, "3/a", some 5⟩, [⟨.definition, "victim", "person suffering direct harm from crime; guardian", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "3/b", some 6⟩, [⟨.definition, "violent felony", "felony with actual/threatened serious injury or sex", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "4/a", some 8⟩, [⟨.power, "prosecuting attorney", "assert rights of public under section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "4/b", some 9⟩, [⟨.power, "prosecuting attorney", "assert and enforce victim rights", ["upon victim request"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "5/a", some 11⟩, [⟨.right, "victim", "remedy by due course of law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "5/b", some 12⟩, [⟨.permission, "victim", "assert claim in pending case or mandamus", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "5/c", some 13⟩, [⟨.power, "Legislative Assembly", "provide for effectuation of subsection provisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "5/d", some 14⟩, [⟨.prohibition, "victim claim", "suspend proceeding violating defendant constitutional right", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "6", some 15⟩, [⟨.effect, "people of Oregon", "considered victims if no person determined victim", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "criminal defendant", "considered victim", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 8, some 9, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s44 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "1/a", some 1⟩, [⟨.prohibition, "person", "set aside court-imposed term of imprisonment", [], ["sentencing court or constitutional relief"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/a/A", some 2⟩, [⟨.power, "Governor", "grant reprieves, commutations and pardons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/a/B", some 3⟩, [⟨.power, "court", "grant appellate or post-conviction relief", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "1/b", some 4⟩, [⟨.prohibition, "Legislative Assembly", "limit consecutive sentencing authority for different victims", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "2", some 5⟩, [⟨.effect, "this section", "applies to offenses committed after effective date", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "this section", "does not reduce federal constitutional rights", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "this section", "supersedes conflicting Oregon constitutional sections", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "person", "use section for damages, invalidation, or suspension", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x32, "3", some 6⟩, [⟨.definition, "victim", "person suffering direct harm from crime; guardian", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "people of Oregon", "considered victims if no person determined victim", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "criminal defendant", "considered victim", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s45 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [], true⟩,
    ⟨⟨x33, "1/a", some 1⟩, [⟨.duty, "grand and trial jury", "exclude persons convicted of recent felony", [], [], "within 15 years", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/b", some 2⟩, [⟨.duty, "grand and trial jury", "exclude persons convicted of violent/dishonest misdemeanor", [], [], "within 5 years", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 3⟩, [⟨.effect, "this section", "applies to pending or commenced criminal proceedings", [], ["jury impaneled and sworn on effective date"], "", "", "", [], ""⟩,
        ⟨.effect, "this section", "does not reduce federal constitutional rights", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "this section", "supersedes conflicting Oregon constitutional sections", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "person", "use section for damages or terminating proceeding", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s46 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [], false⟩,
    ⟨⟨x34, "2", some 1⟩, [⟨.power, "Legislative Assembly", "enforce section provisions by appropriate legislation", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "this section", "shall not diminish other constitutional rights", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s5 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [⟨.prohibition, "state", "draw Treasury money for religious institution", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Legislative Assembly", "appropriate money for religious services", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s6 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.prohibition, "court", "render witness or juror incompetent for religion", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "court", "question witness touching religious belief", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s7 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [⟨.procedure, "administering official", "administer oath binding on person's conscience", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s8 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "", none⟩, [⟨.prohibition, "state", "pass law restraining free expression", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "every person", "responsible for abuse of free speech", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s9 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "", none⟩, [⟨.prohibition, "state", "violate right against unreasonable searches, seizures", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "state", "issue warrant without probable cause under oath", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s1, c_s10, c_s11, c_s12, c_s13, c_s14, c_s15, c_s16, c_s17, c_s18, c_s19, c_s2, c_s20, c_s21, c_s22, c_s23, c_s24, c_s25, c_s26, c_s27, c_s28, c_s29, c_s3, c_s30, c_s32, c_s33, c_s39, c_s4, c_s40, c_s41, c_s42, c_s43, c_s44, c_s45, c_s46, c_s5, c_s6, c_s7, c_s8, c_s9]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s1, c_s10, c_s11, c_s12, c_s13, c_s14, c_s15, c_s16, c_s17, c_s18, c_s19, c_s2, c_s20, c_s21, c_s22, c_s23, c_s24, c_s25, c_s26, c_s27, c_s28, c_s29, c_s3, c_s30, c_s32, c_s33, c_s39, c_s4, c_s40, c_s41, c_s42, c_s43, c_s44, c_s45, c_s46, c_s5, c_s6, c_s7, c_s8, c_s9].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Const.TI.N0
