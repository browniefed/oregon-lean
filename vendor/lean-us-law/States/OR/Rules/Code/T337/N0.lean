import UsLaw.Kernel.Norm
import States.OR.Code.T337.S0

namespace States.OR.Rules.Code.T337.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T337.«s337.030»
noncomputable abbrev x1 : Sec := States.OR.Code.T337.«s337.035»
noncomputable abbrev x2 : Sec := States.OR.Code.T337.«s337.050»
noncomputable abbrev x3 : Sec := States.OR.Code.T337.«s337.060»
noncomputable abbrev x4 : Sec := States.OR.Code.T337.«s337.075»
noncomputable abbrev x5 : Sec := States.OR.Code.T337.«s337.080»
noncomputable abbrev x6 : Sec := States.OR.Code.T337.«s337.090»
noncomputable abbrev x7 : Sec := States.OR.Code.T337.«s337.110»
noncomputable abbrev x8 : Sec := States.OR.Code.T337.«s337.120»
noncomputable abbrev x9 : Sec := States.OR.Code.T337.«s337.141»
noncomputable abbrev x10 : Sec := States.OR.Code.T337.«s337.150»
noncomputable abbrev x11 : Sec := States.OR.Code.T337.«s337.260»
noncomputable abbrev x12 : Sec := States.OR.Code.T337.«s337.277»
noncomputable abbrev x13 : Sec := States.OR.Code.T337.«s337.280»
noncomputable abbrev x14 : Sec := States.OR.Code.T337.«s337.300»
noncomputable abbrev x15 : Sec := States.OR.Code.T337.«s337.500»
noncomputable abbrev x16 : Sec := States.OR.Code.T337.«s337.503»
noncomputable abbrev x17 : Sec := States.OR.Code.T337.«s337.506»
noncomputable abbrev x18 : Sec := States.OR.Code.T337.«s337.511»
noncomputable abbrev x19 : Sec := States.OR.Code.T337.«s337.514»
noncomputable abbrev x20 : Sec := States.OR.Code.T337.«s337.517»
noncomputable abbrev x21 : Sec := States.OR.Code.T337.«s337.521»
noncomputable abbrev x22 : Sec := States.OR.Code.T337.«s337.524»

noncomputable def c_s337_030 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.duty, "Superintendent of Public Instruction", "provide annual review notice to publishers", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "Superintendent of Public Instruction", "publish notice on department website", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.procedure, "Superintendent of Public Instruction", "notice must contain meeting time and place", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.procedure, "Superintendent of Public Instruction", "notice must contain general proposal form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.procedure, "Superintendent of Public Instruction", "notice must contain general contract form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.procedure, "Superintendent of Public Instruction", "notice must contain subject areas", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.procedure, "Superintendent of Public Instruction", "notice must contain statutory provisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 5⟩, [⟨.procedure, "Superintendent of Public Instruction", "notice may contain useful additional information", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s337_035 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.power, "State Board of Education", "adopt guidelines for reviewing instructional materials", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s337_050 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "State Board of Education", "review and adopt instructional materials list", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.duty, "State Board of Education", "include multiple textbook selections per subject", ["textbooks required", "whenever possible"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.duty, "State Board of Education", "include multiple instructional material selections", ["materials required", "whenever possible"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 3⟩, [⟨.duty, "State Board of Education", "consider students' interests and economical purchasing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 4⟩, [⟨.prohibition, "State Board of Education", "adopt textbook failing to meet guidelines", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 5⟩, [⟨.power, "State Board of Education", "approve publisher substitution of recent edition", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s337_060 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "publisher", "submit written proposal to department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "publisher", "include documentation and analysis of compliance", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s337_075 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.power, "State Board of Education", "adopt or reject proposed materials", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Board of Education", "reject materials with unreasonable terms or unsuitable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.prohibition, "State Board of Education", "reject materials based on protected characteristics", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.power, "State Board of Education", "receive and adopt new proposals", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "State Board of Education", "consider proposal without two free copies", [], [], "at least 60 days before", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s337_080 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.duty, "State Board of Education", "immediately report adopted materials to public", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "chairperson of board", "sign report of adoptions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s337_090 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "State Board of Education", "contract in writing with publisher", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "publisher", "maintain at least one designated depository", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.duty, "State Board of Education", "take performance bond or letter of credit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.power, "State Board of Education", "rescind contract or enforce bond", ["publisher fails performance or overcharges"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s337_110 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.power, "chairperson of board", "call special session for substitute materials", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Board of Education", "adopt substitute materials at special session", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s337_120 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1/a", some 1⟩, [⟨.duty, "district school board", "adopt list of instructional materials", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.duty, "district school board", "consider accessibility for print disabilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/c", some 3⟩, [⟨.duty, "district school board", "adopt list in compliance with law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 4⟩, [⟨.duty, "district school board", "cause adopted materials to be used", [], ["authorized postponement", "t:beginning of next school year"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 5⟩, [⟨.duty, "district school board", "establish process determining print disability accessibility", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s337_141 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.duty, "State Board of Education", "adopt guidelines for selecting unlisted materials", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1", some 0⟩, [⟨.prohibition, "district school board", "reject materials based on protected characteristics", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.prohibition, "district school board", "remove materials requested by nonboard member", [], ["conditions under paragraphs (a) to (c)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/a", some 2⟩, [⟨.procedure, "parent, guardian or employee", "submit formal written removal request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/b", some 3⟩, [⟨.duty, "school district committee", "consider request and provide public explanation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2/c", some 4⟩, [⟨.prohibition, "district school board", "remove material before public explanation provided", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s337_150 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "district school board", "provide free textbooks to enrolled pupils", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.duty, "public charter school", "provide free textbooks to enrolled pupils", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s337_260 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "district school board and board", "adopt history materials stressing national independence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [⟨.duty, "district school board and board", "adequately address roles of Native Americans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [⟨.duty, "district school board and board", "adequately address roles of diverse ancestries", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/c", some 3⟩, [⟨.duty, "district school board and board", "adequately address roles of persons with disabilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/d", some 4⟩, [⟨.duty, "district school board and board", "adequately address roles of immigrants and refugees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/e", some 5⟩, [⟨.duty, "district school board and board", "adequately address roles of LGBTQ individuals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 6⟩, [⟨.prohibition, "adopting authority", "prohibit materials based on protected identities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 7⟩, [⟨.prohibition, "public school", "remove materials at non-adopter's request", [], ["conditions under paragraphs (a) to (c)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/a", some 8⟩, [⟨.procedure, "parent, guardian or employee", "submit formal written removal request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/b", some 9⟩, [⟨.duty, "school district committee", "consider request and provide public explanation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/c", some 10⟩, [⟨.prohibition, "school district", "remove material before public explanation provided", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s337_277 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [], true⟩,
    ⟨⟨x12, "1/a", some 1⟩, [⟨.definition, "classroom library", "collection of materials in classroom areas", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/a/A", some 2⟩, [], false⟩,
    ⟨⟨x12, "1/a/B", some 3⟩, [], false⟩,
    ⟨⟨x12, "1/b/A", some 5⟩, [⟨.definition, "library materials", "educational or literary fiction or nonfiction materials", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b/B", some 6⟩, [⟨.definition, "library materials", "excludes adopted textbooks and instructional materials", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/c", some 7⟩, [⟨.definition, "school library", "collection of library materials at public school", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/c/A", some 8⟩, [], false⟩,
    ⟨⟨x12, "1/c/B", some 9⟩, [], false⟩,
    ⟨⟨x12, "1/c/C", some 10⟩, [], false⟩,
    ⟨⟨x12, "2", some 11⟩, [⟨.prohibition, "library personnel and board", "prohibit or refuse materials based on discrimination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 12⟩, [⟨.prohibition, "school library or classroom", "remove materials at nonresponsible person's request", [], ["conditions under paragraphs (a) to (c)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/a", some 13⟩, [⟨.procedure, "parent, guardian or employee", "submit formal written removal request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/b", some 14⟩, [⟨.duty, "committee", "consider request and provide public explanation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3/c", some 15⟩, [⟨.prohibition, "school or district", "remove material before public explanation provided", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s337_280 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.duty, "Department of Education", "provide technical assistance and guidance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [], true⟩,
    ⟨⟨x13, "2/a", some 2⟩, [⟨.permission, "Department of Education", "provide assistance to school library staff", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b", some 3⟩, [⟨.permission, "Department of Education", "provide assistance to classroom library teachers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/c", some 4⟩, [⟨.permission, "Department of Education", "provide assistance to school districts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/d", some 5⟩, [⟨.permission, "Department of Education", "provide assistance to district school boards", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s337_300 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.right, "K-12 student, parent or guardian", "refuse animal dissection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.duty, "school district", "permit demonstration of competency via alternatives", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/a", some 2⟩, [⟨.permission, "school district", "permit videotapes, DVDs and CD-ROMs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/b", some 3⟩, [⟨.permission, "school district", "permit models", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/c", some 4⟩, [⟨.permission, "school district", "permit films", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/d", some 5⟩, [⟨.permission, "school district", "permit books", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/e", some 6⟩, [⟨.permission, "school district", "permit computer programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/f", some 7⟩, [⟨.permission, "school district", "permit clay modeling", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/g", some 8⟩, [⟨.permission, "school district", "permit transparencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 9⟩, [⟨.prohibition, "K-12 public school teacher", "discriminate or lower grade for nonparticipation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 10⟩, [⟨.duty, "school district", "notify students and parents of dissection provisions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s337_500 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [], true⟩,
    ⟨⟨x15, "1", some 0⟩, [⟨.definition, "adopter", "entity responsible for choosing course materials", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [], true⟩,
    ⟨⟨x15, "2/a", some 2⟩, [⟨.definition, "higher education institution", "community college", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/b", some 3⟩, [⟨.definition, "higher education institution", "public university listed in ORS 352.002", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/c", some 4⟩, [⟨.definition, "higher education institution", "Oregon Health and Science University", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/d", some 5⟩, [⟨.definition, "higher education institution", "private higher education institution in Oregon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/e", some 6⟩, [⟨.definition, "higher education institution", "primary bookstore for qualifying higher education institution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 7⟩, [⟨.definition, "special edition", "bound non-traditional book used for instruction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4/a", some 9⟩, [⟨.definition, "textbook bundle", "textbook packaged with supplemental materials together", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4/b", some 10⟩, [⟨.definition, "textbook bundle", "excludes unusable, inseparable, custom or special editions", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 9, some 10]⟩

noncomputable def c_s337_503 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [], true⟩,
    ⟨⟨x16, "1/a", some 1⟩, [⟨.duty, "college textbook publisher", "provide complete list of textbook versions", [], [], "", "", "to prospective adopters", [], ""⟩], true⟩,
    ⟨⟨x16, "1/b", some 2⟩, [⟨.duty, "college textbook publisher", "provide publication year of prior editions", [], [], "", "", "to prospective adopters", [], ""⟩], true⟩,
    ⟨⟨x16, "1/c", some 3⟩, [⟨.duty, "college textbook publisher", "provide textbook purchase price", [], [], "", "", "to prospective adopters", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 4⟩, [⟨.procedure, "college textbook publisher", "provide info in person, phone, electronically", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "college textbook publisher", "make info accessible to public", [], [], "", "", "website, phone, mail, or email", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s337_506 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "textbook bundle publisher", "offer separate component ordering option", [], [], "", "", "to prospective adopters and institutions", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.duty, "textbook bundle publisher", "disclose component availability and separate price", [], [], "", "", "to prospective adopters", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s337_511 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [], true⟩,
    ⟨⟨x18, "1", some 0⟩, [⟨.definition, "Alternative format", "instructional medium other than standard print", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.definition, "Electronic format", "medium or format containing digital text", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 2⟩, [], true⟩,
    ⟨⟨x18, "3/a", some 3⟩, [⟨.definition, "Instructional material", "textbook published on or after 2004-01-01", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/b", some 4⟩, [⟨.definition, "Instructional material", "textbook required for course success", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/c", some 5⟩, [⟨.definition, "Instructional material", "textbook required in syllabus or assignments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/d", some 6⟩, [⟨.definition, "Instructional material", "textbook convertible with assistive technologies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 7⟩, [], true⟩,
    ⟨⟨x18, "4/a", some 8⟩, [⟨.definition, "Post-secondary education institution", "public university under ORS 352.002", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/b", some 9⟩, [⟨.definition, "Post-secondary education institution", "community college under ORS chapter 341", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/c", some 10⟩, [⟨.definition, "Post-secondary education institution", "Oregon Health and Science University", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/d", some 11⟩, [⟨.definition, "Post-secondary education institution", "Oregon-based accredited higher education institution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5", some 12⟩, [⟨.definition, "Print disability", "disability preventing effective utilization of print", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "6", some 13⟩, [⟨.definition, "Printed instructional material", "instructional material in printed form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "7", some 14⟩, [⟨.definition, "Publisher", "person publishing post-secondary instructional material", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "8", some 15⟩, [⟨.definition, "Structural integrity", "inclusion of all printed instructional information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "9", some 16⟩, [⟨.definition, "Working day", "day other than weekend or holiday", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s337_514 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.purpose, "Legislative Assembly", "ensure equal instructional access for disabled", [], [], "", "", "post-secondary education institutions", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s337_517 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1/a", some 1⟩, [⟨.permission, "post-secondary education institution", "submit written request for electronic material", [], [], "", "", "to publisher", [], ""⟩], true⟩,
    ⟨⟨x20, "1/a/A", some 2⟩, [], true⟩,
    ⟨⟨x20, "1/a/A/i", some 3⟩, [⟨.procedure, "post-secondary education institution", "certify material purchased by student", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/a/A/ii", some 4⟩, [⟨.procedure, "post-secondary education institution", "certify material purchased by institution", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/a/B", some 5⟩, [⟨.procedure, "post-secondary education institution", "certify student has print disability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/a/C", some 6⟩, [⟨.procedure, "post-secondary education institution", "certify material for registered course", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/b", some 7⟩, [], true⟩,
    ⟨⟨x20, "1/b/A", some 8⟩, [⟨.permission, "publisher", "require signed agreement for personal use", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "1/b/B", some 9⟩, [⟨.permission, "publisher", "require signed agreement not to distribute", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 10⟩, [], true⟩,
    ⟨⟨x20, "2/a", some 11⟩, [⟨.procedure, "disability services representative", "prepare and sign electronic material request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/b", some 12⟩, [⟨.procedure, "Commission for the Blind", "prepare and sign electronic material request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/c", some 13⟩, [⟨.procedure, "Department of Human Services", "prepare and sign electronic material request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/a", some 15⟩, [⟨.duty, "publisher", "provide printed instructional material electronically", ["request meets requirements"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/b", some 18⟩, [⟨.prohibition, "publisher", "charge institution for instructional material", [], ["paragraph (c) of this subsection"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/c", some 19⟩, [⟨.permission, "publisher", "charge shipping and handling costs", [], [], "", "", "ordinary commercial media rates", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 20⟩, [], true⟩,
    ⟨⟨x20, "4/a", some 21⟩, [⟨.duty, "publisher", "make reasonable effort to maintain integrity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4/b", some 22⟩, [⟨.duty, "publisher", "make reasonable effort for software compatibility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4/c", some 23⟩, [⟨.duty, "publisher", "make reasonable effort to include corrections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5", some 24⟩, [⟨.duty, "publisher", "provide material in mutually agreed format", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5/a", some 25⟩, [⟨.duty, "publisher", "provide material in electronic format", ["good faith agreement efforts fail"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5/b", some 26⟩, [⟨.duty, "publisher", "preserve as much structural integrity possible", ["good faith agreement efforts fail"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "6/a", some 28⟩, [⟨.duty, "publisher", "transmit electronic material within 15 days", [], [], "within 15 working days", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "6/b", some 31⟩, [⟨.permission, "publisher", "submit statement certifying date and burden", ["undue burden", "within 15 working days"], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 15, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 28, some 31]⟩

noncomputable def c_s337_521 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [], true⟩,
    ⟨⟨x21, "1/a", some 1⟩, [⟨.power, "Higher Education Coordinating Commission", "develop unified statewide guidelines", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/b", some 2⟩, [⟨.power, "Higher Education Coordinating Commission", "administer ORS 337.511 to 337.524", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "1/c", some 3⟩, [⟨.duty, "Higher Education Coordinating Commission", "review guidelines annually and revise", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 4⟩, [], true⟩,
    ⟨⟨x21, "2/a", some 5⟩, [⟨.other, "statewide guidelines", "may address distribution procedures and standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/b", some 6⟩, [⟨.other, "statewide guidelines", "may address available electronic formats", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/c", some 7⟩, [⟨.other, "statewide guidelines", "may address exception procedures for publishers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/d", some 8⟩, [⟨.other, "statewide guidelines", "may address other necessary matters", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 9⟩, [⟨.duty, "Higher Education Coordinating Commission", "review AAP initiative recommendations and determine", [], [], "published on or after 2007-07-01", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s337_524 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.effect, "ORS 337.511 to 337.524", "does not authorize copyright infringement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.exemption, "publisher", "provide electronic format of instructional material", ["accessible version published or offered"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [⟨.exemption, "publisher", "provide electronic format of instructional material", ["no prior digital version produced"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 3⟩, [⟨.prohibition, "post-secondary education institution", "duplicate or obtain format for others", [], ["written request provided for each student"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def all : List Coverage := [c_s337_030, c_s337_035, c_s337_050, c_s337_060, c_s337_075, c_s337_080, c_s337_090, c_s337_110, c_s337_120, c_s337_141, c_s337_150, c_s337_260, c_s337_277, c_s337_280, c_s337_300, c_s337_500, c_s337_503, c_s337_506, c_s337_511, c_s337_514, c_s337_517, c_s337_521, c_s337_524]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s337_030, c_s337_035, c_s337_050, c_s337_060, c_s337_075, c_s337_080, c_s337_090, c_s337_110, c_s337_120, c_s337_141, c_s337_150, c_s337_260, c_s337_277, c_s337_280, c_s337_300, c_s337_500, c_s337_503, c_s337_506, c_s337_511, c_s337_514, c_s337_517, c_s337_521, c_s337_524].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T337.N0
