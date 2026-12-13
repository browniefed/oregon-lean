import UsLaw.Kernel.Norm
import States.OR.Code.T295.S0

namespace States.OR.Rules.Code.T295.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T295.«s295.001»
noncomputable abbrev x1 : Sec := States.OR.Code.T295.«s295.002»
noncomputable abbrev x2 : Sec := States.OR.Code.T295.«s295.004»
noncomputable abbrev x3 : Sec := States.OR.Code.T295.«s295.006»
noncomputable abbrev x4 : Sec := States.OR.Code.T295.«s295.007»
noncomputable abbrev x5 : Sec := States.OR.Code.T295.«s295.008»
noncomputable abbrev x6 : Sec := States.OR.Code.T295.«s295.012»
noncomputable abbrev x7 : Sec := States.OR.Code.T295.«s295.013»
noncomputable abbrev x8 : Sec := States.OR.Code.T295.«s295.015»
noncomputable abbrev x9 : Sec := States.OR.Code.T295.«s295.018»
noncomputable abbrev x10 : Sec := States.OR.Code.T295.«s295.022»
noncomputable abbrev x11 : Sec := States.OR.Code.T295.«s295.031»
noncomputable abbrev x12 : Sec := States.OR.Code.T295.«s295.034»
noncomputable abbrev x13 : Sec := States.OR.Code.T295.«s295.037»
noncomputable abbrev x14 : Sec := States.OR.Code.T295.«s295.038»
noncomputable abbrev x15 : Sec := States.OR.Code.T295.«s295.039»
noncomputable abbrev x16 : Sec := States.OR.Code.T295.«s295.041»
noncomputable abbrev x17 : Sec := States.OR.Code.T295.«s295.046»
noncomputable abbrev x18 : Sec := States.OR.Code.T295.«s295.048»
noncomputable abbrev x19 : Sec := States.OR.Code.T295.«s295.053»
noncomputable abbrev x20 : Sec := States.OR.Code.T295.«s295.056»
noncomputable abbrev x21 : Sec := States.OR.Code.T295.«s295.061»
noncomputable abbrev x22 : Sec := States.OR.Code.T295.«s295.071»
noncomputable abbrev x23 : Sec := States.OR.Code.T295.«s295.073»
noncomputable abbrev x24 : Sec := States.OR.Code.T295.«s295.081»
noncomputable abbrev x25 : Sec := States.OR.Code.T295.«s295.084»
noncomputable abbrev x26 : Sec := States.OR.Code.T295.«s295.091»
noncomputable abbrev x27 : Sec := States.OR.Code.T295.«s295.093»
noncomputable abbrev x28 : Sec := States.OR.Code.T295.«s295.097»
noncomputable abbrev x29 : Sec := States.OR.Code.T295.«s295.098»
noncomputable abbrev x30 : Sec := States.OR.Code.T295.«s295.101»
noncomputable abbrev x31 : Sec := States.OR.Code.T295.«s295.103»
noncomputable abbrev x32 : Sec := States.OR.Code.T295.«s295.106»
noncomputable abbrev x33 : Sec := States.OR.Code.T295.«s295.108»
noncomputable abbrev x34 : Sec := States.OR.Code.T295.«s295.195»
noncomputable abbrev x35 : Sec := States.OR.Code.T295.«s295.205»

noncomputable def c_s295_001 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1", some 0⟩, [⟨.definition, "adequately capitalized", "qualified depository classified as adequately capitalized", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.definition, "bank", "insured institution or trust company", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 2⟩, [⟨.definition, "business day", "day not legal holiday or closed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 3⟩, [⟨.definition, "closed depository", "qualified depository subject to a loss", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 4⟩, [⟨.definition, "collateral", "approved securities or letter of credit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6", some 5⟩, [⟨.definition, "collateral agreement", "agreement between depository and State Treasurer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 6⟩, [⟨.definition, "credit union", "credit union with NCUA insured deposits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8", some 7⟩, [⟨.definition, "custodian", "financial institution meeting ORS 295.007 requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "9", some 8⟩, [⟨.definition, "custodian’s receipt", "document issued by custodian describing securities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "10", some 9⟩, [⟨.definition, "depository", "bank or credit union in Oregon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "11", some 10⟩, [⟨.definition, "financial institution outside this state", "institution under ORS 706.008 not depository", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "12", some 11⟩, [⟨.definition, "insured institution", "insured institution defined in ORS 706.008", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "13", some 12⟩, [], true⟩,
    ⟨⟨x0, "13/a", some 13⟩, [⟨.definition, "loss", "order restraining payments of deposit liabilities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "13/b", some 14⟩, [⟨.definition, "loss", "order appointing receiver for qualified depository", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "14", some 15⟩, [], true⟩,
    ⟨⟨x0, "14/a", some 16⟩, [⟨.definition, "maximum liability", "10 percent of uninsured deposits balance", [], [], "", "10 percent", "", [], ""⟩], true⟩,
    ⟨⟨x0, "14/b", some 17⟩, [⟨.definition, "maximum liability", "10 percent of average uninsured deposits", [], [], "", "10 percent", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15", some 18⟩, [], true⟩,
    ⟨⟨x0, "15/a", some 19⟩, [], true⟩,
    ⟨⟨x0, "15/a/A", some 20⟩, [⟨.definition, "minimum collateral requirement", "10 percent of uninsured public funds", [], [], "", "10 percent", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15/a/B", some 21⟩, [⟨.definition, "minimum collateral requirement", "10 percent of average uninsured funds", [], [], "", "10 percent", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15/a/C", some 22⟩, [⟨.definition, "minimum collateral requirement", "10 percent of otherwise prescribed amount", [], [], "", "10 percent", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15/b", some 23⟩, [], true⟩,
    ⟨⟨x0, "15/b/A", some 24⟩, [⟨.definition, "minimum collateral requirement", "required percentage times uninsured public funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15/b/B", some 25⟩, [⟨.definition, "minimum collateral requirement", "required percentage times average uninsured funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15/b/C", some 26⟩, [⟨.definition, "minimum collateral requirement", "required percentage times otherwise prescribed amount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15/c", some 27⟩, [], true⟩,
    ⟨⟨x0, "15/c/A", some 28⟩, [⟨.definition, "minimum collateral requirement", "110 percent of uninsured public funds", [], [], "", "110 percent", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15/c/B", some 29⟩, [⟨.definition, "minimum collateral requirement", "110 percent of average uninsured funds", [], [], "", "110 percent", "", [], ""⟩], true⟩,
    ⟨⟨x0, "16", some 30⟩, [], true⟩,
    ⟨⟨x0, "16/a", some 31⟩, [⟨.definition, "net worth", "total capital on condition report", [], [], "", "", "bank without leverage ratio election", [], ""⟩], true⟩,
    ⟨⟨x0, "16/b", some 32⟩, [⟨.definition, "net worth", "tier 1 capital on report", [], [], "", "", "bank with leverage ratio election", [], ""⟩], true⟩,
    ⟨⟨x0, "16/c", some 33⟩, [⟨.definition, "net worth", "total net worth on condition report", [], [], "", "", "credit union", [], ""⟩], true⟩,
    ⟨⟨x0, "17", some 34⟩, [⟨.definition, "pledge agreement", "written agreement pledging depository securities", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "qualified depository", "maintain pledge agreement as written record", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "18", some 35⟩, [⟨.definition, "public body", "has meaning given in ORS 174.109", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "19", some 36⟩, [⟨.definition, "public funds", "funds in public official custody or control", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "20", some 37⟩, [⟨.definition, "public official", "officer or employee of public body", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "21", some 38⟩, [⟨.definition, "qualified depository", "depository meeting requirements of ORS 295.008", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "22", some 39⟩, [⟨.definition, "report of condition and income", "quarterly report submitted to federal authority", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "23", some 40⟩, [], true⟩,
    ⟨⟨x0, "23/a", some 41⟩, [⟨.definition, "security", "obligations of United States or agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "23/b", some 42⟩, [⟨.definition, "security", "obligations of International Bank for Reconstruction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "23/c", some 43⟩, [], true⟩,
    ⟨⟨x0, "23/c/A", some 44⟩, [⟨.definition, "security", "bonds of state rated in top grades", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "23/c/B", some 45⟩, [⟨.definition, "security", "state bonds previously rated ruled eligible", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "23/d", some 46⟩, [⟨.definition, "security", "ad valorem bonds of public body", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "23/e", some 47⟩, [⟨.definition, "security", "authorized Oregon public body bonds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "23/f", some 48⟩, [⟨.definition, "security", "qualifying loans to Oregon public bodies", ["with State Treasurer permission"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "23/g", some 49⟩, [⟨.definition, "security", "qualifying hospital authority bond anticipation notes", ["with State Treasurer permission"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "23/h", some 50⟩, [⟨.definition, "security", "federal home loan bank obligations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "23/i", some 51⟩, [⟨.definition, "security", "corporate debt rated in top grades", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "23/j", some 52⟩, [⟨.definition, "security", "top-rated CMOs and REMICs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "24", some 53⟩, [⟨.definition, "state agency", "state government body under ORS 174.111", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "25", some 54⟩, [⟨.definition, "treasurer report", "signed written report with required data", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "25/a", some 55⟩, [], false⟩,
    ⟨⟨x0, "25/b", some 56⟩, [], false⟩,
    ⟨⟨x0, "25/c", some 57⟩, [], false⟩,
    ⟨⟨x0, "25/d", some 58⟩, [], false⟩,
    ⟨⟨x0, "25/e", some 59⟩, [], false⟩,
    ⟨⟨x0, "26", some 60⟩, [⟨.definition, "treasurer report due date", "at least 10 business days post-report", [], [], "not less than 10 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "27", some 61⟩, [⟨.definition, "trust company", "trust company defined in ORS 706.008", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "28", some 62⟩, [⟨.definition, "undercapitalized", "qualified depository classified as undercapitalized federally", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "29/a", some 64⟩, [⟨.definition, "uninsured public funds", "public funds exceeding insured guaranteed amounts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "29/b", some 65⟩, [⟨.definition, "uninsured public funds", "excludes deposits placed under ORS 295.004", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "30", some 66⟩, [⟨.definition, "value", "current market value of securities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "31", some 67⟩, [⟨.definition, "well capitalized", "qualified depository classified as well capitalized", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56, some 57, some 58, some 59, some 60, some 61, some 62, some 64, some 65, some 66, some 67]⟩

noncomputable def c_s295_002 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.duty, "public official", "deposit public funds in qualified depositories", [], ["cash fund", "insured deposits"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [⟨.permission, "public official", "retain undeposited reasonable cash working fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [⟨.permission, "public official", "deposit in unqualified depository if insured", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 3⟩, [⟨.effect, "public official", "compliance relieves official of personal liability", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s295_004 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.permission, "public official", "deposit excess funds in unqualified depository", ["depository participates in CD program"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x2, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x2, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x2, "2", some 5⟩, [⟨.permission, "public official", "deposit excess funds in unqualified depository", ["depository participates in deposit program"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a", some 6⟩, [], true⟩,
    ⟨⟨x2, "2/a/A", some 7⟩, [], true⟩,
    ⟨⟨x2, "2/a/B", some 8⟩, [], true⟩,
    ⟨⟨x2, "2/b", some 9⟩, [], true⟩,
    ⟨⟨x2, "2/c", some 10⟩, [], true⟩,
    ⟨⟨x2, "3", some 11⟩, [⟨.duty, "depository", "collateralize uninsured funds held pending placement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/a", some 15⟩, [⟨.exemption, "participating depositories", "specified statutes do not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/b", some 18⟩, [⟨.permission, "financial institution outside state", "issue qualifying deposit certificate or account", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 15, some 18]⟩

noncomputable def c_s295_006 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "public official", "file depository names and required info", [], [], "", "", "State Treasurer", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "public official", "report depository change within 3 business days", [], [], "within 3 business days", "", "State Treasurer", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s295_007 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.permission, "financial institution or FHLB", "serve as custodian if approved", [], [], "", "", "State Treasurer", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.permission, "financial institution or FHLB", "= if entering pledge agreement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/c", some 3⟩, [⟨.permission, "financial institution or FHLB", "= if certifying reports under ORS 714.075", [], ["subsection (3) of this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 4⟩, [⟨.power, "State Treasurer", "adopt rules on custodian approval requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 5⟩, [⟨.permission, "Federal Home Loan Bank", "serve as custodian without subsection (1)(c) certification", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s295_008 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [⟨.right, "depository", "qualified if certifying reports to DCBS Director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [⟨.right, "depository", "qualified if entering required collateral agreements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x5, "1/c/A", some 4⟩, [⟨.right, "depository", "qualified if filing initial estimated public funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/c/B", some 5⟩, [⟨.right, "depository", "qualified if filing initial estimated net worth", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/c/C", some 6⟩, [⟨.right, "depository", "qualified if filing initial collateral description", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/c/D", some 7⟩, [⟨.right, "depository", "qualified if filing other requested information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 8⟩, [⟨.duty, "qualified depository", "provide evidence non-security collateral is available", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 9⟩, [⟨.duty, "successor depository", "execute new collateral agreement or prove assumption", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "noncomplying successor depository", "hold uninsured deposits of public funds", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s295_012 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.power, "State Treasurer", "set credit union maximum liability at 20%", ["fewer than 10 credit unions qualified"], [], "", "20 percent of greater", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1", some 0⟩, [⟨.effect, "credit union uninsured deposits", "basis of maximum liability calculation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.effect, "two-report average uninsured deposits", "basis of maximum liability calculation", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s295_013 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "custodian", "issue receipt to Treasurer and copy to depository", [], [], "upon receiving pledge or release", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [], true⟩,
    ⟨⟨x7, "2/a", some 2⟩, [⟨.duty, "custodian", "maintain and adjust accurate inventory of securities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b", some 3⟩, [⟨.duty, "custodian", "appraise securities added, released, and monthly inventory", [], [], "last day of month and as directed", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/c", some 4⟩, [⟨.duty, "custodian", "provide reports on pledged securities to Treasurer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 5⟩, [], true⟩,
    ⟨⟨x7, "3/a", some 6⟩, [⟨.power, "State Treasurer", "specify additional reported securities information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/b", some 7⟩, [⟨.power, "State Treasurer", "specify frequency of required custodian reports", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/c", some 8⟩, [⟨.power, "State Treasurer", "specify distribution requirements for reports", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s295_015 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [⟨.duty, "qualified depository", "maintain required collateral at own expense", [], ["ORS 295.018"], "", "", "", [], ""⟩,
        ⟨.duty, "qualified depository", "deposit securities with custodian and identify records", [], ["ORS 295.018"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.effect, "pledged loans", "discounted to 75 percent or lower", [], [], "", "75 percent or lower", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/c", some 3⟩, [⟨.effect, "pledged bond anticipation notes", "discounted to 75 percent or lower", [], [], "", "75 percent or lower", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 4⟩, [⟨.permission, "qualified depository", "substitute or release securities maintaining minimum collateral", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "execute releases and surrender custodian receipts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 5⟩, [], true⟩,
    ⟨⟨x8, "3/a", some 6⟩, [⟨.duty, "qualified depository", "notify custodian and Treasurer of collateral increase", [], [], "within 3 business days", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3/b", some 7⟩, [⟨.duty, "qualified depository", "provide additional collateral under approved plan", [], [], "within 5 business days", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 8⟩, [], true⟩,
    ⟨⟨x8, "4/a", some 9⟩, [⟨.permission, "qualified depository", "notify custodian and Treasurer of collateral decrease", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4/b", some 10⟩, [⟨.permission, "qualified depository", "reduce collateral value with Treasurer's written approval", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "5", some 11⟩, [⟨.duty, "State Treasurer", "act on release requests within 3 business days", [], [], "within 3 business days", "", "", [], ""⟩], true⟩],
    [none, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s295_018 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x9, "1/a/A", some 2⟩, [⟨.power, "State Treasurer", "require collateral of 110% of uninsured funds", [], [], "", "110 percent", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/a/B", some 3⟩, [⟨.power, "State Treasurer", "require collateral of 110% of 2-report average", [], [], "", "110 percent", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b", some 4⟩, [⟨.power, "State Treasurer", "permit phased increase or lower collateral amount", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 5⟩, [⟨.duty, "State Treasurer", "order collateral increase if DCBS Director advises", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "national bank or federal institution", "agree to provide timely info to Director", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 6⟩, [⟨.duty, "State Treasurer", "notify Director and custodians of collateral order", [], [], "within 1 business day", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 7⟩, [⟨.exemption, "DCBS Director and Treasurer", "not liable for collateral determinations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5", some 8⟩, [], true⟩,
    ⟨⟨x9, "5/a", some 9⟩, [⟨.duty, "notified qualified depository", "submit collateral increase plan within 3 business days", [], [], "within 3 business days", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5/b", some 10⟩, [⟨.duty, "notified qualified depository", "increase collateral to required level", [], [], "within 5 business days", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "6/a", some 12⟩, [⟨.duty, "State Treasurer", "notify depositing officials of depository noncompliance", [], [], "immediately", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "6/b", some 13⟩, [⟨.duty, "State Treasurer", "notify public officials of depository compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "7", some 14⟩, [⟨.prohibition, "noncomplying qualified depository", "accept additional uninsured public funds deposits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "8", some 15⟩, [⟨.exemption, "depository collateral records", "exempt from public disclosure", [], ["public interest requires disclosure"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "9", some 16⟩, [⟨.power, "State Treasurer", "require depository to file ORS 295.061(3) reports", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s295_022 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.exemption, "depository", "not required to collateralize Deferred Compensation Fund", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s295_031 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "State Treasurer", "notify officials of depository collateral failure", [], [], "within 3 business days", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [⟨.duty, "State Treasurer", "notify officials of adequate collateral receipt", [], [], "within 5 business days", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s295_034 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.duty, "public official", "withdraw uninsured public funds within 15 days", [], [], "within 15 business days", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.prohibition, "public official", "deposit funds resulting in uninsured deposits", [], ["receiving compliance notice"], "beginning 15 business days after notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 4⟩, [⟨.prohibition, "qualified depository", "impose early withdrawal penalty or interest forfeiture", [], ["required by law or regulation"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 4]⟩

noncomputable def c_s295_037 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.effect, "provision of collateral", "constitutes consent to disposition under this section", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.duty, "qualified depository", "pay funds subject to loss to officials", [], [], "as soon as possible", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/a", some 2⟩, [⟨.duty, "State Treasurer", "exercise collateral rights and collect payment", [], [], "immediately upon loss", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/b", some 3⟩, [⟨.duty, "DCBS Director or receiver", "certify deposit and insurance amounts", [], [], "within 20 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2/c", some 4⟩, [⟨.duty, "public official", "furnish verified statement of uninsured deposits", [], [], "within 10 days of certification", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "3", some 5⟩, [⟨.duty, "State Treasurer", "ascertain and fix net public funds deposited", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s295_038 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [], true⟩,
    ⟨⟨x14, "1/a", some 1⟩, [⟨.duty, "State Treasurer", "assess uninsured funds first against closed depository", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/b", some 2⟩, [⟨.duty, "State Treasurer", "assess remaining uninsured funds against qualified depositories", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "State Treasurer", "assess depository beyond depository's maximum liability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 3⟩, [], true⟩,
    ⟨⟨x14, "2/a", some 4⟩, [⟨.procedure, "State Treasurer", "average uninsured deposits on last two reports", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/b", some 5⟩, [⟨.procedure, "State Treasurer", "average aggregate uninsured deposits in pool", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/c", some 6⟩, [⟨.procedure, "State Treasurer", "divide result (a) by result (b)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 9⟩, [⟨.definition, "qualified depository", "qualified depositories of same type as closed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4", some 12⟩, [⟨.duty, "State Treasurer", "assess public official's uninsured deposits only against closed", ["public official failed notice or compliance"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "4/a", some 13⟩, [], true⟩,
    ⟨⟨x14, "4/b", some 14⟩, [], true⟩,
    ⟨⟨x14, "5", some 15⟩, [⟨.duty, "closed depository", "pay assessment immediately from collateral proceeds", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "other qualified depositories", "pay assessment on fifth business day", [], [], "5th business day after demand", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "liquidate depository's segregated collateral", ["qualified depository fails to pay assessment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "6", some 16⟩, [⟨.duty, "State Treasurer", "distribute assessment proceeds among public officials proportionately", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "7", some 17⟩, [⟨.right, "public officials", "make claims as general creditors against closed", ["assessment proceeds inadequate to meet claims"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "public officials", "make claims against other qualified depositories", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "8/a", some 19⟩, [⟨.duty, "State Treasurer", "pay excess collateral proceeds to closed depository", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "8/b", some 20⟩, [⟨.duty, "State Treasurer", "pay excess collateral proceeds to other depositories", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "8/c", some 21⟩, [⟨.duty, "State Treasurer", "pay excess collateral proceeds to individual depository", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "9", some 22⟩, [⟨.exemption, "ORS 711.410 asset transfer ban", "does not apply to section transactions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 9, some 12, some 13, some 14, some 15, some 16, some 17, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s295_039 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.power, "State Treasurer", "accept moneys for ORS 295.038 administrative expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.duty, "State Treasurer", "deposit moneys into Miscellaneous Receipts Account", [], [], "", "", "", [], ""⟩,
        ⟨.appropriation, "moneys received under section", "continuously appropriated to State Treasurer", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "expend moneys per terms and conditions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s295_041 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.effect, "State Treasurer", "subrogated to public official's rights", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "pay sums from distribution to public official", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "pay remaining balance pro rata to depositories", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "closed depository", "share in distribution of remaining balance", [], [], "", "", "", [], ""⟩,
        ⟨.power, "State Treasurer", "charge enforcement expenses under ORS 295.106", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "submit claim for expenses to closed depository", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "charges paid to State Treasurer", "treated as closed depository liquidation expense", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s295_046 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.prohibition, "qualified depository", "accept deposit causing official's deposits exceed net worth", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "qualified depository", "retain excess deposits if depositing sufficient collateral", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "qualified depository", "permit withdrawal prior to maturity with interest", ["additional collateral not provided"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.exemption, "public funds deposits under 295.004", "exempt from subsection (1) limitations", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s295_048 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.prohibition, "qualified depository", "permit uninsured deposits to exceed applicable limit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/a", some 1⟩, [⟨.effect, "undercapitalized depository limit", "100 percent of net worth", [], [], "", "100%", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/b", some 2⟩, [⟨.effect, "adequately capitalized depository limit", "150 percent of net worth", [], [], "", "150%", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/c", some 3⟩, [⟨.effect, "well capitalized depository limit", "200 percent of net worth", [], [], "", "200%", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/d", some 4⟩, [⟨.effect, "qualified depository bank limit", "30 percent total aggregate uninsured bank deposits", [], [], "", "30%", "", [], ""⟩], true⟩,
    ⟨⟨x18, "1/e", some 5⟩, [⟨.effect, "qualified credit union limit", "30 percent total aggregate uninsured union deposits", [], [], "", "30%", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 6⟩, [⟨.duty, "State Treasurer", "notify depository of total aggregate uninsured deposits", [], [], "by last day of month", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3", some 7⟩, [⟨.duty, "qualified depository", "cease accepting uninsured deposits within three days", [], [], "within 3 business days", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4", some 8⟩, [], true⟩,
    ⟨⟨x18, "4/a", some 9⟩, [⟨.permission, "qualified depository", "accept uninsured deposits exceeding limits up to 90 days", ["Treasurer approves", "eligible collateral provided"], [], "", "up to 90 days", "", [], ""⟩,
        ⟨.duty, "qualified depository", "cease accepting deposits if noncompliant after 90 days", [], [], "within 3 business days", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/b", some 10⟩, [⟨.exemption, "deposits under ORS 295.004", "exempt from subsection (1) limits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "4/c", some 11⟩, [⟨.permission, "well or adequately capitalized depository", "exceed bank or credit union limit", ["eligible collateral provided"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "5", some 12⟩, [⟨.power, "State Treasurer", "notify public officials to withdraw excess deposits", [], [], "within 15 business days", "", "", [], ""⟩,
        ⟨.duty, "notified public official", "begin to withdraw funds as specified", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "qualified depository", "impose early withdrawal penalty or interest forfeiture", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s295_053 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.duty, "custodian", "hold pledged securities as collateral for 30 days", [], [], "30 days after ceasing deposits", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.duty, "qualified depository", "provide substitute securities if pledged securities terminate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "3", some 2⟩, [⟨.duty, "custodian", "return pledged securities to depository", ["no uninsured deposits held during period"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s295_056 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.exemption, "public official", "not liable for qualified depository default loss", ["without fault or neglect on official's part"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s295_061 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.duty, "qualified depository", "file treasurer report with State Treasurer", [], [], "on or before due date", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.duty, "qualified depository", "notify State Treasurer within three business days", [], [], "within 3 business days", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/a", some 2⟩, [⟨.effect, "reduction event", "net worth reduced by over 10 percent", [], [], "", ">10%", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/b", some 3⟩, [⟨.effect, "capitalization downgrade", "depository ceases to be well or adequately capitalized", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 4⟩, [⟨.duty, "adequately capitalized or undercapitalized depository", "report actual uninsured deposits weekly", [], [], "at least once each week", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4/a", some 6⟩, [⟨.duty, "State Treasurer", "send notice of failure to public officials", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4/b", some 7⟩, [⟨.power, "State Treasurer", "notify public officials of depository compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "5", some 8⟩, [⟨.duty, "qualified depository", "cease accepting uninsured deposits within three days", [], [], "within 3 business days", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 6, some 7, some 8]⟩

noncomputable def c_s295_071 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [⟨.power, "State Treasurer", "request financial institution investigation by regulatory agency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 1⟩, [⟨.duty, "financial institution examined", "pay investigation and report expenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "3", some 2⟩, [⟨.power, "State Treasurer", "rely upon specified regulatory agency information", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s295_073 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.duty, "Director of Consumer and Business Services", "advise State Treasurer of net worth reduction", ["action reduces net worth over 10 percent"], [], "", ">10%", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s295_081 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.permission, "depository", "offer in writing to accept time deposits", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "written offer", "continues until modified or withdrawn by notice", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "depository", "accept time deposits tendered by State Treasurer", ["offer continues in effect"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.duty, "State Treasurer", "deposit time funds at highest available rate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [⟨.duty, "State Treasurer", "establish time deposits prudently to maximize productivity", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s295_084 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.power, "State Treasurer", "designate depositories for agency collection of instruments", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s295_091 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.exemption, "public official", "need not deposit in particular locality", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "public official", "give preference to depository within corporate limits", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "public official", "apportion public funds equitably among local depositories", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.duty, "depositories", "pay agreed interest on time-restricted deposits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [⟨.effect, "interest received on deposits", "accrues to deposited fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4", some 3⟩, [⟨.exemption, "State Treasurer", "section does not apply to State Treasurer", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s295_093 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.permission, "public official", "deposit official moneys with public body treasurer", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s295_097 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.permission, "state agency", "agree with third party facilitating fund transfers", ["written approval of State Treasurer"], [], "", "", "", [], ""⟩,
        ⟨.permission, "state agency", "use alternative methods to secure funds", ["100% collateralized", "approved by Treasurer"], [], "", "100%", "", [], ""⟩,
        ⟨.power, "State Treasurer", "establish rules and standards to implement section", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s295_098 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "1", some 0⟩, [⟨.permission, "public official", "use alternative methods to secure funds", ["alternative method requirements met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/a", some 1⟩, [⟨.duty, "governing body or public official", "approve alternative methods by official action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/b", some 2⟩, [⟨.duty, "public official", "design methods so funds are fully secured", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/b/A", some 3⟩, [⟨.duty, "public official", "calculate minimum collateral for initial calendar quarter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/b/B", some 4⟩, [⟨.duty, "public official", "recalculate minimum collateral within first month of quarter", [], [], "first month of quarter", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "1/b/B/i", some 5⟩, [], true⟩,
    ⟨⟨x29, "1/b/B/ii", some 6⟩, [], true⟩,
    ⟨⟨x29, "2", some 7⟩, [⟨.power, "governing body", "adopt model policy prepared by State Treasurer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "3", some 8⟩, [⟨.exemption, "state agency", "section does not apply to state agency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x29, "4", some 9⟩, [⟨.definition, "collateral", "approved cash, letter of credit or security", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s295_101 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "1", some 0⟩, [], true⟩,
    ⟨⟨x30, "1/a", some 1⟩, [⟨.exemption, "certain bond or swap funds", "ORS 295.001 to 295.108", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/b", some 2⟩, [⟨.exemption, "authorized investment funds outside ORS 295", "ORS 295.001 to 295.108", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/c", some 3⟩, [⟨.exemption, "negotiable certificates of deposit purchased", "ORS 295.001 to 295.108", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/d", some 4⟩, [⟨.exemption, "funds held as required by law", "ORS 295.001 to 295.108", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "public official", "require funds protected consistent with chapter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/e", some 5⟩, [⟨.exemption, "fully collateralized separate account funds", "ORS 295.001 to 295.108", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "1/f", some 6⟩, [⟨.exemption, "trustee or escrow held funds", "ORS 295.001 to 295.108", ["agreement provides compliant collateral methods"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x30, "2", some 7⟩, [⟨.effect, "custodial officer deposited funds", "subject to ORS 295.001 to 295.108", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s295_103 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "1", some 0⟩, [], true⟩,
    ⟨⟨x31, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x31, "1/a/A", some 2⟩, [⟨.other, "motor fuel taxes", "ORS 295.103 applies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/a/B", some 3⟩, [⟨.other, "motor fuel taxes", "ORS 295.103 applies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/b", some 4⟩, [], true⟩,
    ⟨⟨x31, "1/b/A", some 5⟩, [⟨.other, "proportional motor carrier fees", "ORS 295.103 applies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/b/B", some 6⟩, [⟨.other, "proportional motor carrier fees", "ORS 295.103 applies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "1/b/C", some 7⟩, [⟨.other, "proportional motor carrier fees", "ORS 295.103 applies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x31, "2", some 8⟩, [⟨.definition, "public funds", "excludes described clearinghouse-held moneys", [], [], "pending disbursement or payment", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s295_106 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.power, "State Treasurer", "charge depositories for reasonable expenses", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "deposit received moneys in account", [], [], "", "", "Miscellaneous Receipts Account", [], ""⟩,
        ⟨.appropriation, "State Treasurer", "moneys continuously appropriated for reasonable expenses", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "depository", "pay charged fees and amounts", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "State Treasurer", "withdraw from pledge agreement", ["depository fails to pay"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s295_108 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "1", some 0⟩, [⟨.power, "State Treasurer", "adopt rules implementing ORS 295.001-295.108", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/a", some 1⟩, [⟨.power, "State Treasurer", "adopt rules on collateral forms and valuation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/b", some 2⟩, [⟨.power, "State Treasurer", "adopt requirements for out-of-state entities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/c", some 3⟩, [⟨.power, "State Treasurer", "adopt rules on qualified depository fees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "1/d", some 4⟩, [⟨.power, "State Treasurer", "adopt reporting rules for depositories", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 5⟩, [⟨.duty, "State Treasurer", "design treasurer report to minimize burden", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s295_195 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "1", some 0⟩, [⟨.power, "State Treasurer", "deposit funds in foreign institution", [], [], "", "", "foreign country", [], ""⟩], true⟩,
    ⟨⟨x34, "2", some 1⟩, [⟨.exemption, "foreign financial institution", "maintain collateral under ORS 295.015", ["funds deposited under subsection (1)"], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Treasurer", "exercise reasonable measures to protect funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x34, "3", some 2⟩, [⟨.duty, "State Treasurer", "report biennially to Legislative Assembly", [], [], "biennially", "", "", [], ""⟩,
        ⟨.procedure, "Legislative Assembly presiding officers", "refer report to appropriate standing committees", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s295_205 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "1", some 0⟩, [], true⟩,
    ⟨⟨x35, "1/a", some 1⟩, [⟨.power, "State Treasurer", "establish out-of-state demand deposit accounts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/b", some 2⟩, [⟨.permission, "state agency or body", "deposit loan servicing moneys outside Oregon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/b/A", some 3⟩, [⟨.permission, "state agency or body", "accept payments of principal and interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/b/B", some 4⟩, [⟨.permission, "state agency or body", "accept and hold escrow funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/b/C", some 5⟩, [⟨.permission, "state agency or body", "accept and hold reserve funds", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/b/D", some 6⟩, [⟨.permission, "state agency or body", "collect and hold servicing moneys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "1/c", some 7⟩, [⟨.permission, "trustee or escrow agent", "deposit public funds outside Oregon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "2", some 8⟩, [⟨.duty, "State Treasurer", "establish accounts per administrative rules", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "3", some 9⟩, [⟨.duty, "state agency or body", "require reasonable measures against loss", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x35, "4", some 10⟩, [⟨.definition, "financial institution outside state", "meaning given in ORS 295.001", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "public body", "meaning given in ORS 295.001", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def all : List Coverage := [c_s295_001, c_s295_002, c_s295_004, c_s295_006, c_s295_007, c_s295_008, c_s295_012, c_s295_013, c_s295_015, c_s295_018, c_s295_022, c_s295_031, c_s295_034, c_s295_037, c_s295_038, c_s295_039, c_s295_041, c_s295_046, c_s295_048, c_s295_053, c_s295_056, c_s295_061, c_s295_071, c_s295_073, c_s295_081, c_s295_084, c_s295_091, c_s295_093, c_s295_097, c_s295_098, c_s295_101, c_s295_103, c_s295_106, c_s295_108, c_s295_195, c_s295_205]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s295_001, c_s295_002, c_s295_004, c_s295_006, c_s295_007, c_s295_008, c_s295_012, c_s295_013, c_s295_015, c_s295_018, c_s295_022, c_s295_031, c_s295_034, c_s295_037, c_s295_038, c_s295_039, c_s295_041, c_s295_046, c_s295_048, c_s295_053, c_s295_056, c_s295_061, c_s295_071, c_s295_073, c_s295_081, c_s295_084, c_s295_091, c_s295_093, c_s295_097, c_s295_098, c_s295_101, c_s295_103, c_s295_106, c_s295_108, c_s295_195, c_s295_205].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T295.N0
