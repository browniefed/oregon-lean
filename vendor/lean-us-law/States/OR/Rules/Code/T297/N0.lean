import UsLaw.Kernel.Norm
import States.OR.Code.T297.S0

namespace States.OR.Rules.Code.T297.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T297.«s297.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T297.«s297.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T297.«s297.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T297.«s297.040»
noncomputable abbrev x4 : Sec := States.OR.Code.T297.«s297.050»
noncomputable abbrev x5 : Sec := States.OR.Code.T297.«s297.060»
noncomputable abbrev x6 : Sec := States.OR.Code.T297.«s297.065»
noncomputable abbrev x7 : Sec := States.OR.Code.T297.«s297.070»
noncomputable abbrev x8 : Sec := States.OR.Code.T297.«s297.076»
noncomputable abbrev x9 : Sec := States.OR.Code.T297.«s297.100»
noncomputable abbrev x10 : Sec := States.OR.Code.T297.«s297.103»
noncomputable abbrev x11 : Sec := States.OR.Code.T297.«s297.110»
noncomputable abbrev x12 : Sec := States.OR.Code.T297.«s297.120»
noncomputable abbrev x13 : Sec := States.OR.Code.T297.«s297.210»
noncomputable abbrev x14 : Sec := States.OR.Code.T297.«s297.230»
noncomputable abbrev x15 : Sec := States.OR.Code.T297.«s297.250»
noncomputable abbrev x16 : Sec := States.OR.Code.T297.«s297.300»
noncomputable abbrev x17 : Sec := States.OR.Code.T297.«s297.405»
noncomputable abbrev x18 : Sec := States.OR.Code.T297.«s297.415»
noncomputable abbrev x19 : Sec := States.OR.Code.T297.«s297.425»
noncomputable abbrev x20 : Sec := States.OR.Code.T297.«s297.435»
noncomputable abbrev x21 : Sec := States.OR.Code.T297.«s297.445»
noncomputable abbrev x22 : Sec := States.OR.Code.T297.«s297.465»
noncomputable abbrev x23 : Sec := States.OR.Code.T297.«s297.466»
noncomputable abbrev x24 : Sec := States.OR.Code.T297.«s297.471»
noncomputable abbrev x25 : Sec := States.OR.Code.T297.«s297.475»
noncomputable abbrev x26 : Sec := States.OR.Code.T297.«s297.485»
noncomputable abbrev x27 : Sec := States.OR.Code.T297.«s297.495»
noncomputable abbrev x28 : Sec := States.OR.Code.T297.«s297.503»
noncomputable abbrev x29 : Sec := States.OR.Code.T297.«s297.505»
noncomputable abbrev x30 : Sec := States.OR.Code.T297.«s297.515»
noncomputable abbrev x31 : Sec := States.OR.Code.T297.«s297.525»
noncomputable abbrev x32 : Sec := States.OR.Code.T297.«s297.527»
noncomputable abbrev x33 : Sec := States.OR.Code.T297.«s297.530»
noncomputable abbrev x34 : Sec := States.OR.Code.T297.«s297.535»
noncomputable abbrev x35 : Sec := States.OR.Code.T297.«s297.545»
noncomputable abbrev x36 : Sec := States.OR.Code.T297.«s297.555»
noncomputable abbrev x37 : Sec := States.OR.Code.T297.«s297.670»
noncomputable abbrev x38 : Sec := States.OR.Code.T297.«s297.680»
noncomputable abbrev x39 : Sec := States.OR.Code.T297.«s297.710»
noncomputable abbrev x40 : Sec := States.OR.Code.T297.«s297.720»
noncomputable abbrev x41 : Sec := States.OR.Code.T297.«s297.730»
noncomputable abbrev x42 : Sec := States.OR.Code.T297.«s297.740»
noncomputable abbrev x43 : Sec := States.OR.Code.T297.«s297.760»
noncomputable abbrev x44 : Sec := States.OR.Code.T297.«s297.765»
noncomputable abbrev x45 : Sec := States.OR.Code.T297.«s297.990»

noncomputable def c_s297_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.establishment, "Division of Audits", "established under Secretary of State control", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Secretary of State", "assign or appoint director and staff", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s297_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.duty, "Division of Audits", "carry out specified statutory audit provisions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.appropriation, "Division of Audits", "received and appropriated moneys available", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s297_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.power, "Secretary of State", "assign authorized audits to division", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.power, "Secretary of State", "adopt rules, standards and criteria for audits", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s297_040 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.procedure, "Secretary of State", "pay costs from funds appropriated by law", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Secretary of State", "charge and bill audit costs", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s297_050 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "Division of Audits", "supply audit report copies", [], [], "", "", "Audit Committee and Fiscal Officer", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.duty, "Division of Audits", "cause periodic peer review completed", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Division of Audits", "supply copy of peer review report", [], [], "", "", "Joint Legislative Audit Committee", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s297_060 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.prohibition, "Secretary of State and staff", "use or disclose confidential tax information", [], ["Auditor of Public Accounts functions"], "", "", "", [], ""⟩,
        ⟨.penalty, "violator", "punishable as provided by ORS 314.991(2)", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s297_065 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.purpose, "State of Oregon", "services delivered with effectiveness at lowest cost", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.power, "Joint Legislative Audit Committee", "provide oversight of performance audits", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s297_070 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "Division of Audits", "base performance audits on recognized standards", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.power, "Secretary of State", "subpoena witnesses and require document production", [], [], "", "", "", [], ""⟩,
        ⟨.power, "circuit court judge", "compel subpoena obedience by contempt proceedings", ["person fails to comply"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.power, "Secretary of State", "contract with qualified private sector auditors", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "prescribe or approve audit contract forms", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Secretary of State", "employ or contract upon advantageous terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 3⟩, [⟨.effect, "contracted audit", "considered conducted by Division of Audits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 4⟩, [⟨.power, "Secretary of State", "enter agreements for audit expenses payment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6", some 5⟩, [], true⟩,
    ⟨⟨x7, "6/a", some 6⟩, [⟨.duty, "Secretary of State", "provide information on additional resource needs", ["report includes leading practices"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6/b", some 7⟩, [⟨.duty, "Secretary of State", "identify comparable entities implementing leading practices", ["report includes leading practices"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "7", some 8⟩, [], true⟩,
    ⟨⟨x7, "7/a", some 9⟩, [⟨.duty, "Secretary of State", "indicate whether issues under entity consideration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "7/b", some 10⟩, [⟨.duty, "Secretary of State", "indicate whether recommendations being implemented", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "8", some 11⟩, [⟨.duty, "Division of Audits", "publish all performance audit reports", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Division of Audits", "notify Legislative Assembly and Fiscal Officer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "9", some 12⟩, [⟨.duty, "audited entity", "submit written reports on audit findings", [], [], "timely manner", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "10", some 13⟩, [⟨.power, "Division or Fiscal Officer", "conduct audit follow-up review", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Division or Fiscal Officer", "notify each other prior to review", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "11", some 14⟩, [], true⟩,
    ⟨⟨x7, "11/a", some 15⟩, [⟨.definition, "audit follow-up review", "meaning given in ORS 171.585", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "11/b", some 16⟩, [⟨.definition, "performance audit", "audit with specified assessment objectives", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "11/b/A", some 17⟩, [], true⟩,
    ⟨⟨x7, "11/b/B", some 18⟩, [], true⟩,
    ⟨⟨x7, "11/b/C", some 19⟩, [], true⟩,
    ⟨⟨x7, "11/b/D", some 20⟩, [], true⟩,
    ⟨⟨x7, "11/b/E", some 21⟩, [], true⟩,
    ⟨⟨x7, "11/b/F", some 22⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s297_076 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.duty, "Secretary of State", "prepare annual performance audit plan", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "seek to prioritize committee recommended audits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.duty, "Division of Audits", "provide draft plan to committee", [], [], "by February 1", "", "", [], ""⟩,
        ⟨.duty, "Division of Audits", "provide amended audit plan to committee", [], [], "within 90 days after session", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.duty, "Division of Audits", "publish audit plan", [], [], "at least 30 days prior", "", "", [], ""⟩,
        ⟨.duty, "Division of Audits", "notify committee of substantive changes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 3⟩, [⟨.duty, "Joint Legislative Audit Committee", "provide audit subject and relevant information", ["recommending audit not in plan"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 4⟩, [⟨.duty, "Secretary of State", "notify committee before initiating unlisted audit", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "Legislative Assembly", "may provide funding for unlisted audit", ["cannot complete with available resources"], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "amend audit plan", ["Legislative Assembly denies funding"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s297_100 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "Governor", "identify audit-related funding or savings in budget", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.duty, "Governor", "prepare biennial report on action plans", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s297_103 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.duty, "Secretary of State", "specify estimated audit expenditures in budget request", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s297_110 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [], true⟩,
    ⟨⟨x11, "1", some 0⟩, [⟨.definition, "public official", "person serving state agency in any capacity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.definition, "state agency", "any state department, division, bureau, agency, body", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s297_120 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "state agency", "report loss in writing to division", [], [], "within 30 days after discovery", "$100 or more", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.duty, "Division of Audits", "determine whether to investigate loss", [], [], "within 30 days after report", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.duty, "Division of Audits", "prepare official accountability report for Governor", ["division investigates loss"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s297_210 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1/a", some 1⟩, [⟨.duty, "Secretary of State", "review or audit state agencies and institutions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b", some 2⟩, [⟨.power, "Secretary of State", "conduct performance audits of school districts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b/A", some 3⟩, [⟨.duty, "Secretary of State", "identify audit initiation standards by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b/B", some 4⟩, [], true⟩,
    ⟨⟨x13, "1/b/B/i", some 5⟩, [⟨.duty, "Secretary of State", "give district notice of intent to audit", [], [], "prior to initiating audit", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b/B/ii", some 6⟩, [⟨.duty, "Secretary of State", "provide district opportunity to provide information", [], [], "prior to initiating audit", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b/C", some 7⟩, [], true⟩,
    ⟨⟨x13, "1/b/C/i", some 8⟩, [⟨.permission, "Secretary of State", "decline to proceed with audit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b/C/ii", some 9⟩, [⟨.power, "Secretary of State", "cause audit to be conducted", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/b/D", some 10⟩, [⟨.power, "Secretary of State", "charge district portion of audit costs", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "charged amounts", "in lieu of ORS 297.230 charges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/c", some 11⟩, [⟨.power, "Secretary of State", "audit state-to-county fund transfers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/d", some 12⟩, [⟨.power, "Secretary of State", "subpoena witnesses, require records, secure investigation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/e", some 13⟩, [⟨.duty, "Secretary of State", "report in writing to Governor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "1/f", some 14⟩, [⟨.duty, "Secretary of State", "provide report to school district board", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 15⟩, [⟨.power, "Secretary of State", "audit state agency upon head retirement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/a", some 16⟩, [⟨.exemption, "Secretary of State", "financial controls audit within six months", [], [], "", "6 months", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b", some 17⟩, [⟨.exemption, "Secretary of State", "no noncompliance report within 12 months", [], [], "", "12 months", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 18⟩, [⟨.duty, "Secretary of State", "employ auditors on advantageous terms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "4", some 19⟩, [⟨.duty, "circuit court judge", "compel obedience to subpoena by contempt", ["failure to comply with subpoena"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "5", some 20⟩, [⟨.duty, "Secretary of State", "notify law enforcement of potential criminal activity", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20]⟩

noncomputable def c_s297_230 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "Division of Audits", "estimate expenses and charge state bodies", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "state bodies", "pay charges to Division of Audits Account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.duty, "payments", "be consistent with ORS 171.580, 171.585", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Division of Audits", "report excess estimated expenses to committee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.appropriation, "moneys received", "credited to Division of Audits Account", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s297_250 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.duty, "executive department agency", "file completed assessment or audit with Division", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.effect, "section", "does not affect Secretary's audit authority", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s297_300 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.effect, "certain nongovernmental entity records", "subject to audit by Secretary", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s297_405 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [], true⟩,
    ⟨⟨x17, "1", some 0⟩, [⟨.definition, "Accountants", "accountants on Board of Accountancy roster", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.definition, "Accounts", "records used in conducting municipal affairs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 2⟩, [⟨.definition, "Board", "Oregon Board of Accountancy", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 3⟩, [⟨.definition, "Fiscal affairs", "activities giving rise to financial transactions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5", some 4⟩, [], true⟩,
    ⟨⟨x17, "5/a", some 5⟩, [⟨.definition, "Municipal corporation", "city", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/b", some 6⟩, [⟨.definition, "Municipal corporation", "county", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/c", some 7⟩, [⟨.definition, "Municipal corporation", "special district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/d", some 8⟩, [⟨.definition, "Municipal corporation", "school district or education service district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/e", some 9⟩, [⟨.definition, "Municipal corporation", "corporation conferred local government powers", [], ["hospital facility authority"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "5/f", some 10⟩, [⟨.definition, "Municipal corporation", "public corporation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "6", some 11⟩, [⟨.definition, "Public corporation", "controlled corporation serving public purpose with funds", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s297_415 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.power, "Secretary of State", "require periodic financial reports from municipal corporations", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s297_425 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.duty, "municipal corporation", "audit and review accounts annually", [], ["ORS 297.435"], "at least once each fiscal year", "", "", [], ""⟩,
        ⟨.duty, "governing body or officer", "provide Secretary copy of contract or ordinance", ["upon request of secretary"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.procedure, "governing body and accountant", "agree on audit compensation", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "municipal corporation", "pay accountant compensation like other claims", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.duty, "municipal corporation", "bear expenses of Secretary of State audits", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "municipal corporation", "pay Secretary of State like other claims", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "4", some 3⟩, [⟨.procedure, "audits and reviews", "conform to AICPA standards and Secretary rules", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s297_435 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.exemption, "municipal corporation", "audit requirement under ORS 297.425", [], ["county or school district", "ORS 297.445"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/a", some 2⟩, [⟨.effect, "first exemption condition", "total expenditures did not exceed $250,000", [], [], "", "$250,000", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/b", some 3⟩, [⟨.duty, "municipal corporation", "submit financial statements to Secretary", [], [], "within 90 days after year end", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2/c", some 4⟩, [⟨.duty, "municipal corporation", "submit fidelity bond certificate with statements", [], [], "", "equal to total moneys received", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/a", some 6⟩, [⟨.effect, "second exemption condition", "total expenditures between $250,000 and $1,000,000", [], [], "", "$250,000 to $1,000,000", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/b", some 7⟩, [⟨.duty, "municipal corporation", "submit statements subjected to established procedures", [], [], "within 180 days after year end", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3/c", some 8⟩, [⟨.duty, "municipal corporation", "submit fidelity bond certificate with statements", [], [], "", "at least 10% or $25,000", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 9⟩, [⟨.duty, "municipal corporation", "submit financial statements in prescribed form", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "financial statements", "considered audit reports for filing fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5/a", some 11⟩, [⟨.power, "Secretary of State", "establish procedures on financial statements by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5/a/A", some 12⟩, [], true⟩,
    ⟨⟨x20, "5/a/B", some 13⟩, [], true⟩,
    ⟨⟨x20, "5/b", some 14⟩, [⟨.duty, "Secretary of State", "consult specified bodies when making rules", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 6, some 7, some 8, some 9, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s297_445 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.effect, "ORS 297.435 exemption", "inapplicable if petition for audit filed", [], [], "within six months of fiscal year", "", "", [], ""⟩,
        ⟨.procedure, "petition", "signed by 10 or 30 residents", [], [], "", "10 or 30 residents", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.duty, "Secretary of State", "give notice of petition to municipal corporation", [], [], "within 10 days of receipt", "", "", [], ""⟩,
        ⟨.duty, "municipal corporation", "immediately comply with ORS 297.425", [], [], "upon receipt of notice", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "cause audit and review if no contract", [], [], "within 30 days of notice dispatch", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.duty, "municipal corporation", "bear Secretary's audit and review costs", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s297_465 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.power, "Secretary of State", "prescribe minimum standards for municipal audits", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "expression of opinion", "signed by accountant conducting audit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.duty, "accountant", "furnish written audit report to corporation", [], [], "within six months after fiscal year", "", "", [], ""⟩,
        ⟨.duty, "accountant", "furnish copy of report to governing body", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/a", some 3⟩, [⟨.duty, "municipal corporation", "file copy of report with Secretary", [], [], "within six months after fiscal year", "", "", [], ""⟩,
        ⟨.power, "Secretary of State", "grant extension up to one year", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/b", some 4⟩, [⟨.effect, "audit report", "subject to review by Secretary", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Secretary of State", "require submission of documentation and programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3/c", some 5⟩, [⟨.duty, "Secretary of State", "request compliance if nonconforming", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Secretary of State", "report request to Oregon Board of Accountancy", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Board of Accountancy", "investigate accountant or remove from roster", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "4", some 6⟩, [⟨.duty, "municipal corporation", "include officer names and addresses in filings", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "special district", "include registered agent and office address", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s297_466 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.duty, "accountant or Secretary", "determine GAAP compliance, controls, legal compliance", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "accountant or Secretary", "disclose determination in opinion or audit report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.duty, "governing body", "determine measures and adopt action plan", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "plan of action", "include estimated time to complete actions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 2⟩, [⟨.duty, "municipal corporation", "file plan copy with Secretary of State", [], [], "within 30 days after filing report", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "4", some 3⟩, [⟨.definition, "generally accepted accounting principles", "principles sanctioned by recognized authoritative bodies", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s297_471 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.duty, "Secretary of State", "prepare and maintain annual summary report", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x24, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x24, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x24, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x24, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x24, "1/f", some 6⟩, [], true⟩,
    ⟨⟨x24, "2", some 7⟩, [⟨.duty, "Secretary of State", "submit reports to legislative committee", [], [], "by March 1 of odd-numbered years", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "make summary reports available for public inspection", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s297_475 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.right, "municipal corporation", "cancel audit request by ordinance or resolution", [], [], "at least 90 days before year end", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s297_485 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.duty, "municipal corporation", "pay filing fee to Secretary of State", [], [], "at time report is filed", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.effect, "filing fee", "graduated scale based on total expenditures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [⟨.effect, "census-qualifying school district reports", "considered one report for filing fee", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county administrative office", "pay filing fee deducted from districts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s297_495 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.duty, "municipal corporation", "pay agreed additional compensation for extraordinary work", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s297_503 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.power, "Secretary of State", "specify expenditure categories and types by rule", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s297_505 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.power, "Secretary of State", "adopt, amend and repeal rules", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s297_515 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.effect, "county audits", "include justice courts and law enforcement", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s297_525 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.effect, "annual county audit", "include cost audit of road work", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s297_527 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.effect, "city and elected utility board", "separate municipal corporations under chapter", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s297_530 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [⟨.power, "Secretary of State", "subpoena witnesses, require accounts, ensure complete audit", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "accountant", "request Secretary of State subpoena accounts or witnesses", ["denied access to municipal corporation accounts"], [], "", "", "", [], ""⟩,
        ⟨.duty, "accountant", "furnish information Secretary of State determines necessary", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 3⟩, [⟨.duty, "circuit court judge", "compel obedience by contempt proceedings", ["person fails to comply with subpoena"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 4⟩, [⟨.duty, "municipal corporation", "pay all necessary costs incurred under subsections", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 3, some 4]⟩

noncomputable def c_s297_535 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.duty, "Secretary of State", "immediately turn over specified moneys to Treasurer", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "deposit moneys in Division of Audits Account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [⟨.appropriation, "Division of Audits Account", "continuously appropriated for Division of Audits expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 2⟩, [⟨.appropriation, "Division of Audits Account", "continuously appropriated for specified audit law expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "4", some 3⟩, [⟨.permission, "Secretary of State", "use account moneys for travel cash advances", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "deposit travel cash advance reimbursements in account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "5", some 4⟩, [⟨.duty, "Secretary of State", "keep record of moneys deposited in account", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s297_545 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [⟨.duty, "Secretary of State", "immediately turn over filing fees to Treasurer", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "deposit filing fees in Division of Audits Account", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s297_555 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.definition, "Municipal Audit Law", "ORS 297.405 to 297.555 and 297.990", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s297_670 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [⟨.duty, "Oregon Board of Accountancy", "prepare and maintain roster of authorized accountants", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s297_680 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "", none⟩, [], true⟩,
    ⟨⟨x38, "1", some 0⟩, [⟨.duty, "Oregon Board of Accountancy", "adopt rules on admission procedures and qualifications", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [⟨.duty, "Oregon Board of Accountancy", "adopt rules on qualification review for continuance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "3", some 2⟩, [⟨.duty, "Oregon Board of Accountancy", "adopt rules on admission application fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "4", some 3⟩, [⟨.duty, "Oregon Board of Accountancy", "adopt rules on roster availability procedures", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s297_710 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [⟨.power, "Oregon Board of Accountancy", "remove person from roster for cause; reinstate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [⟨.duty, "Oregon Board of Accountancy", "remove person ceasing to possess required qualifications", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Board of Accountancy", "reinstate person without examination if qualifications met", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s297_720 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "", none⟩, [⟨.duty, "auditor or accountant on roster", "pay biennial continuance fee to board", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon Board of Accountancy", "determine biennial fee amount by rule", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s297_730 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "", none⟩, [⟨.duty, "Oregon Board of Accountancy", "turn over collected fees to State Treasurer", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "deposit fees in General Fund for board", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s297_740 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "", none⟩, [⟨.power, "Oregon Board of Accountancy", "adopt rules to exercise powers and duties", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s297_760 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "1", some 0⟩, [⟨.permission, "local body or service district", "establish waste hotline for public and employees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2", some 1⟩, [], true⟩,
    ⟨⟨x43, "2/a", some 2⟩, [⟨.duty, "local body or service district", "accept reports of waste by any method", ["hotline established under subsection (1)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2/b", some 3⟩, [⟨.duty, "local body or service district", "prepare and post notices displaying hotline number", ["hotline established under subsection (1)"], [], "", "", "local offices", [], ""⟩], true⟩,
    ⟨⟨x43, "3", some 4⟩, [⟨.definition, "local government body", "meaning given in ORS 174.116", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "local service district", "meaning given in ORS 174.116", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s297_765 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "1", some 0⟩, [⟨.duty, "local body or service district", "establish written procedures for logging reports", ["hotline established under ORS 297.760"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "2", some 1⟩, [⟨.effect, "identity of reporting person", "confidential", [], ["subsection (5) or (6)", "person waives confidentiality"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "3", some 2⟩, [⟨.duty, "local body or service district", "conduct initial investigation of each report", [], [], "", "", "", [], ""⟩,
        ⟨.power, "local body or service district", "audit agency if waste or abuse appears", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "4", some 3⟩, [⟨.effect, "investigation of report", "confidential until completed", [], ["waste found and reported under subsections"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "5", some 4⟩, [], true⟩,
    ⟨⟨x44, "5/a", some 5⟩, [⟨.duty, "local body or service district", "notify Oregon Government Ethics Commission", ["ORS chapter 244 violation suspected"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "5/b", some 6⟩, [⟨.duty, "local body or service district", "notify appropriate law enforcement agency", ["fraud or criminal activity suspected"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "6", some 7⟩, [], true⟩,
    ⟨⟨x44, "6/a", some 8⟩, [⟨.duty, "local body or service district", "determine in writing whether waste occurred", [], [], "upon completion of investigation", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "6/b", some 9⟩, [⟨.duty, "local body or service district", "provide determination to reporting person", ["waste found", "reporting person requests"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "6/c", some 10⟩, [⟨.duty, "local body or service district", "notify governing body and deliver findings", ["personnel involved in waste or abuse"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "7", some 11⟩, [⟨.effect, "written determination under section", "public record", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "records relating to investigation", "disclosable public records", [], ["statutory exemption", "reporting person identity"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s297_990 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "", none⟩, [⟨.penalty, "violating county court or officer", "forfeit salaries and fees to county or municipality", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "county or municipal officer", "draw warrant or pay forfeited salaries or fees", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s297_010, c_s297_020, c_s297_030, c_s297_040, c_s297_050, c_s297_060, c_s297_065, c_s297_070, c_s297_076, c_s297_100, c_s297_103, c_s297_110, c_s297_120, c_s297_210, c_s297_230, c_s297_250, c_s297_300, c_s297_405, c_s297_415, c_s297_425, c_s297_435, c_s297_445, c_s297_465, c_s297_466, c_s297_471, c_s297_475, c_s297_485, c_s297_495, c_s297_503, c_s297_505, c_s297_515, c_s297_525, c_s297_527, c_s297_530, c_s297_535, c_s297_545, c_s297_555, c_s297_670, c_s297_680, c_s297_710, c_s297_720, c_s297_730, c_s297_740, c_s297_760, c_s297_765, c_s297_990]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s297_010, c_s297_020, c_s297_030, c_s297_040, c_s297_050, c_s297_060, c_s297_065, c_s297_070, c_s297_076, c_s297_100, c_s297_103, c_s297_110, c_s297_120, c_s297_210, c_s297_230, c_s297_250, c_s297_300, c_s297_405, c_s297_415, c_s297_425, c_s297_435, c_s297_445, c_s297_465, c_s297_466, c_s297_471, c_s297_475, c_s297_485, c_s297_495, c_s297_503, c_s297_505, c_s297_515, c_s297_525, c_s297_527, c_s297_530, c_s297_535, c_s297_545, c_s297_555, c_s297_670, c_s297_680, c_s297_710, c_s297_720, c_s297_730, c_s297_740, c_s297_760, c_s297_765, c_s297_990].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T297.N0
