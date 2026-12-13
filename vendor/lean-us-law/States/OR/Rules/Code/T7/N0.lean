import UsLaw.Kernel.Norm
import States.OR.Code.T7.S0

namespace States.OR.Rules.Code.T7.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T7.«s7.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T7.«s7.015»
noncomputable abbrev x2 : Sec := States.OR.Code.T7.«s7.020»
noncomputable abbrev x3 : Sec := States.OR.Code.T7.«s7.070»
noncomputable abbrev x4 : Sec := States.OR.Code.T7.«s7.090»
noncomputable abbrev x5 : Sec := States.OR.Code.T7.«s7.095»
noncomputable abbrev x6 : Sec := States.OR.Code.T7.«s7.110»
noncomputable abbrev x7 : Sec := States.OR.Code.T7.«s7.120»
noncomputable abbrev x8 : Sec := States.OR.Code.T7.«s7.124»
noncomputable abbrev x9 : Sec := States.OR.Code.T7.«s7.130»
noncomputable abbrev x10 : Sec := States.OR.Code.T7.«s7.132»
noncomputable abbrev x11 : Sec := States.OR.Code.T7.«s7.140»
noncomputable abbrev x12 : Sec := States.OR.Code.T7.«s7.150»
noncomputable abbrev x13 : Sec := States.OR.Code.T7.«s7.160»
noncomputable abbrev x14 : Sec := States.OR.Code.T7.«s7.170»
noncomputable abbrev x15 : Sec := States.OR.Code.T7.«s7.230»
noncomputable abbrev x16 : Sec := States.OR.Code.T7.«s7.240»
noncomputable abbrev x17 : Sec := States.OR.Code.T7.«s7.250»

noncomputable def c_s7_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "records of the circuit courts", "a register and jury register", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "record of appellate courts", "a register", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "clerk or court administrator", "office of clerk or administrator of court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.power, "State Court Administrator", "prescribe minimum record retention schedules", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Court Administrator", "ensure schedules conform with State Archivist standards", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s7_015 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.power, "court", "consolidate records required under ORS 7.010", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s7_020 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.duty, "clerk or court administrator", "enter commenced, transferred or appealed actions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "clerk or court administrator", "note date of any document filing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.duty, "clerk or court administrator", "note date of making court orders", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.duty, "clerk or court administrator", "note other required information", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2]⟩

noncomputable def c_s7_070 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.definition, "jury register", "record of jurors, attendance, discharge, fees", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s7_090 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.definition, "files of the court", "all documents filed in court or proceeding", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s7_095 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.power, "Chief Justice", "authorize records by electronic data processing", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court records", "contain information otherwise required by law", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "electronic records", "exempt from disclosure until court review", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.power, "State Court Administrator", "prescribe standards for electronic court records", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s7_110 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.duty, "clerk or court administrator", "maintain court records and files as custodian", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "any person", "remove records and files from office", [], ["court order or general court rule"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.power, "court", "transfer custody of records to another court", [], [], "after 25 years from judgment", "25 years", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s7_120 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.power, "presiding judge", "authorize destruction of court records", [], [], "after minimum retention period expires", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.power, "presiding judge", "order disposition of exhibits in case", [], [], "after case becomes final", "", "", [], ""⟩,
        ⟨.prohibition, "presiding judge", "dispose of water rights determination exhibits", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s7_124 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.power, "State Court Administrator", "establish document destruction procedures after copying", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "court administrator", "attach statement and date to copy", ["using document destruction procedures"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x8, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x8, "3", some 4⟩, [⟨.duty, "court administrator", "seal and store film copy safely", ["using film for copies"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 5⟩, [⟨.duty, "court administrator", "ensure electronic images updated and accessible", ["using electronic images for copies"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 6⟩, [⟨.effect, "retained copy", "is official court record", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court administrator", "retain copy for scheduled period", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s7_130 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.duty, "clerk or court administrator", "furnish certified copy of records on request", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "unauthorized person", "make copies or use records for copying", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "clerk or court administrator", "search records and give certificate upon request", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s7_132 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.power, "State Court Administrator", "authorize access to nonpublic electronic case information", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "authorized person", "preserve confidentiality of accessed records", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Court Administrator", "prescribe standards and procedures for case access", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s7_140 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.right, "interested party", "petition for substitution of lost record", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "authorize defect supplied by certified copy", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "certified copy", "has same effect as original record", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s7_150 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.right, "interested party", "apply for order restoring lost record", ["certified copy cannot be obtained"], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "enter application and give notice of hearing", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "order recitation of substance of lost record", ["satisfied application statements are true"], [], "", "", "", [], ""⟩,
        ⟨.effect, "restoration order", "has same effect as original record", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "court", "direct form of notice by publication", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s7_160 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.power, "probate judge", "restore destroyed probate records and proceedings", [], [], "", "", "", [], ""⟩,
        ⟨.power, "probate judge", "issue citations, compel witnesses, compel documents", [], [], "", "", "", [], ""⟩,
        ⟨.power, "probate judge", "make orders establishing destroyed record or substance", [], [], "", "", "", [], ""⟩,
        ⟨.power, "probate judge", "make rules and regulations governing restoration proceedings", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s7_170 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.right, "interested party", "move to file certified appellate copy", ["original lower court record lost"], [], "", "", "", [], ""⟩,
        ⟨.effect, "filed appellate copy", "has same effect as original record", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s7_230 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.duty, "circuit courts", "keep probate and juvenile records separate", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s7_240 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.duty, "clerk or court administrator", "enter probate proceedings in register", [], [], "", "", "state courts", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [], true⟩,
    ⟨⟨x16, "2/a", some 2⟩, [⟨.duty, "clerk or court administrator", "enter probate memorandum in register", [], [], "", "", "nonstate courts", [], ""⟩], true⟩,
    ⟨⟨x16, "2/b", some 3⟩, [⟨.duty, "clerk or court administrator", "keep chronological alphabetical probate index", [], [], "", "", "nonstate courts", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s7_250 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "State Court Administrator and courts", "encourage paper filings on both sides", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "courts of this state", "decline paper filing printed both sides", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.duty, "filer", "print paper filings on recycled paper", ["recycled paper readily available reasonably priced"], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Court Administrator and courts", "encourage high post-consumer waste recycled paper", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "court of this state", "decline paper filing noncompliant with subsection", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s7_010, c_s7_015, c_s7_020, c_s7_070, c_s7_090, c_s7_095, c_s7_110, c_s7_120, c_s7_124, c_s7_130, c_s7_132, c_s7_140, c_s7_150, c_s7_160, c_s7_170, c_s7_230, c_s7_240, c_s7_250]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s7_010, c_s7_015, c_s7_020, c_s7_070, c_s7_090, c_s7_095, c_s7_110, c_s7_120, c_s7_124, c_s7_130, c_s7_132, c_s7_140, c_s7_150, c_s7_160, c_s7_170, c_s7_230, c_s7_240, c_s7_250].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T7.N0
