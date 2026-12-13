import UsLaw.Kernel.Norm
import States.OR.Const.TXI.S0

namespace States.OR.Rules.Const.TXI.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Const.TXI.«s1»
noncomputable abbrev x1 : Sec := States.OR.Const.TXI.«s10»
noncomputable abbrev x2 : Sec := States.OR.Const.TXI.«s11»
noncomputable abbrev x3 : Sec := States.OR.Const.TXI.«s11b»
noncomputable abbrev x4 : Sec := States.OR.Const.TXI.«s11c»
noncomputable abbrev x5 : Sec := States.OR.Const.TXI.«s11d»
noncomputable abbrev x6 : Sec := States.OR.Const.TXI.«s11e»
noncomputable abbrev x7 : Sec := States.OR.Const.TXI.«s11k»
noncomputable abbrev x8 : Sec := States.OR.Const.TXI.«s12»
noncomputable abbrev x9 : Sec := States.OR.Const.TXI.«s13»
noncomputable abbrev x10 : Sec := States.OR.Const.TXI.«s14»
noncomputable abbrev x11 : Sec := States.OR.Const.TXI.«s15»
noncomputable abbrev x12 : Sec := States.OR.Const.TXI.«s2»
noncomputable abbrev x13 : Sec := States.OR.Const.TXI.«s2a»
noncomputable abbrev x14 : Sec := States.OR.Const.TXI.«s3»
noncomputable abbrev x15 : Sec := States.OR.Const.TXI.«s4»
noncomputable abbrev x16 : Sec := States.OR.Const.TXI.«s5»
noncomputable abbrev x17 : Sec := States.OR.Const.TXI.«s6»
noncomputable abbrev x18 : Sec := States.OR.Const.TXI.«s7»
noncomputable abbrev x19 : Sec := States.OR.Const.TXI.«s8»
noncomputable abbrev x20 : Sec := States.OR.Const.TXI.«s9»

noncomputable def c_s1 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [⟨.prohibition, "Legislative Assembly", "establish or incorporate banking or monied institution", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "bank company or institution", "exist with privilege of circulating money", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s10 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.prohibition, "county", "create debt or liabilities exceeding $5,000", [], ["bonded indebtedness authorized by statute"], "", "$5,000", "", [], ""⟩,
        ⟨.permission, "counties", "incur bonded indebtedness authorized by statute", [], [], "", "within limits fixed by statute", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s11 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1/a", some 1⟩, [⟨.effect, "unit of property", "maximum assessed value <= 1995 RMV - 10%", [], [], "tax year beginning July 1, 1997", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.effect, "unit of property", "maximum assessed value increase <= 3% annually", [], [], "tax years after July 1, 1997", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x2, "1/c/A", some 6⟩, [⟨.effect, "property", "valued at ratio of average MAV to RMV", ["new property or new improvements"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c/B", some 7⟩, [⟨.effect, "property", "valued at ratio of average MAV to RMV", ["partitioned or subdivided"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c/C", some 8⟩, [⟨.effect, "property", "valued at ratio of average MAV to RMV", ["rezoned and used consistently with rezoning"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c/D", some 9⟩, [⟨.effect, "property", "valued at ratio of average MAV to RMV", ["first taken into account as omitted property"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c/E", some 10⟩, [⟨.effect, "property", "valued at ratio of average MAV to RMV", ["disqualified from exemption or special assessment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/c/F", some 11⟩, [⟨.effect, "property", "valued at ratio of average MAV to RMV", ["lot line adjustment made"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/d", some 14⟩, [⟨.procedure, "property", "valued under 1/c only first tax year", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "property", "limits in 1/b apply thereafter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/e", some 15⟩, [⟨.duty, "Legislative Assembly", "enact laws establishing property classes and areas", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/f", some 16⟩, [⟨.effect, "property's assessed value", "shall not exceed real market value", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/g", some 17⟩, [⟨.prohibition, "taxing authority", "reappraise 1995 RMV for maximum assessed value", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 18⟩, [⟨.effect, "property under partial exemption", "maximum assessed value determined applying percentage limits", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "property newly eligible", "determined using ratio consistent with paragraph 1/c", [], [], "", "", "", [], ""⟩,
        ⟨.power, "taxing authority", "impose authorized additional taxes after disqualification", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "aggregate additional taxes", "shall not exceed amount without special assessment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/a/A", some 24⟩, [⟨.duty, "Legislative Assembly", "enact laws reducing 1997 property taxes 17%", [], [], "tax year beginning July 1, 1997", "17 percent reduction", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/a/B", some 25⟩, [⟨.definition, "taxes to be reduced", "taxes under specified provisions minus stated exceptions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/a/C", some 26⟩, [], true⟩,
    ⟨⟨x2, "3/a/C/i", some 27⟩, [⟨.purpose, "state", "distribute reductions reflecting lesser of 1995/1994 taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/a/C/ii", some 28⟩, [⟨.purpose, "state", "distribute reductions reflecting growth in new value", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/a/C/iii", some 29⟩, [⟨.purpose, "state", "distribute reductions reflecting voter-authorized ad valorem taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/a/D", some 30⟩, [⟨.purpose, "state and local taxing districts", "prioritize public safety and public education", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/a/E", some 31⟩, [⟨.effect, "reduction amount", "reduced by taxes from additions exceeding 4%", ["eligible value additions exceed 4%"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/b", some 32⟩, [⟨.duty, "local taxing district", "impose reduced taxes on assessed value", [], [], "tax year beginning July 1, 1997", "", "", [], ""⟩,
        ⟨.effect, "tax rate imposed", "becomes district's permanent tax rate limit", [], ["subsection 5"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/c/A", some 34⟩, [⟨.duty, "new local taxing district", "establish limit on ad valorem tax rate", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "rate limit", "approved by majority vote becomes permanent limit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/c/B", some 35⟩, [⟨.procedure, "election under 3/c", "subject to subsection 8 voter participation requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/d", some 36⟩, [⟨.effect, "consolidated or merged district", "rate limit produces same cumulative revenue", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/e/A", some 38⟩, [⟨.effect, "divided local taxing district", "rate limit equals pre-division rate limit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/e/B", some 39⟩, [⟨.effect, "divided local taxing district", "rate limit cannot exceed same revenue rate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/f", some 40⟩, [⟨.permission, "state", "carry and round tax rates as provided", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/g", some 41⟩, [⟨.effect, "urban renewal levies", "imposed under subsections 15 and 16", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "local taxing district", "impose urban renewal levies under subsection 3", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3/h", some 42⟩, [⟨.effect, "subsection 3 taxes", "subject to section 11b limitations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/a/A", some 45⟩, [⟨.power, "non-school local taxing district", "impose local option tax exceeding limitations", ["approved by majority of voters"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/a/B", some 46⟩, [⟨.power, "Legislative Assembly", "enact laws permitting school district local option", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/b", some 47⟩, [⟨.effect, "local option levy", "imposed for maximum five years", [], [], "", "5 years", "", [], ""⟩,
        ⟨.effect, "capital project levy", "imposed for useful life or 10 years", [], [], "", "10 years", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/c", some 48⟩, [⟨.procedure, "election under subsection 4", "subject to subsection 8 voter participation requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5/a", some 50⟩, [], true⟩,
    ⟨⟨x2, "5/a/A", some 53⟩, [⟨.exemption, "local taxing district levy", "reduction and limitation under 3/a and 3/b", ["repays pre-12/5/1996 bonds pledged to taxes"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5/a/B", some 54⟩, [⟨.exemption, "local taxing district levy", "reduction and limitation under 3/a and 3/b", ["repays pre-12/5/1996 formal borrowing pledged"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5/a/C", some 55⟩, [⟨.exemption, "local taxing district levy", "reduction and limitation under 3/a and 3/b", ["repays refunding bond for qualifying obligations"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5/a/D", some 56⟩, [⟨.exemption, "local taxing district levy", "reduction and limitation under 3/a and 3/b", ["repays qualifying pension and disability obligations"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5/b/A", some 58⟩, [⟨.duty, "local taxing district", "impose levy on assessed value repaying debt", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "local taxing district", "repay debt earlier or on different schedule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5/b/B", some 59⟩, [⟨.effect, "subsection 5 levy", "subject to section 11b limitations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5/c/A", some 61⟩, [⟨.definition, "local government obligations committing taxes", "contractual obligations committed by charter on 12/5/1996", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5/c/B", some 62⟩, [⟨.power, "local taxing district", "adjust rates to raise real market revenue", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5/c/C", some 63⟩, [⟨.effect, "adjusted taxes", "counted for section 11b limitations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5/c/D", some 64⟩, [⟨.duty, "local taxing district", "submit charter amendment increasing levy to voters", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "charter amendment election", "subject to subsection 8 voter participation requirements", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "charter amendment", "cause taxes to exceed section 11b limitations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5/d", some 65⟩, [⟨.effect, "local taxing district rate", "increased following debt repayment to pre-exception rate", ["levy was tax base or continuing"], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "local taxing district rate", "adjust tax rates of other districts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5/e", some 68⟩, [⟨.power, "local taxing district", "elect out of subsection 5 provisions", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "electing district levy", "included in subsection 3 reduction and determination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/a", some 70⟩, [⟨.exemption, "qualifying hospital district tax", "reduction described in 3/a", [], ["city, county, or school district"], "", "", "", [], ""⟩,
        ⟨.effect, "qualifying hospital tax imposed", "permanent rate limit under 3/b", [], [], "tax year beginning July 1, 1997", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "6/b", some 73⟩, [⟨.effect, "subsection 6 taxes", "subject to section 11b limitations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "7", some 74⟩, [], true⟩,
    ⟨⟨x2, "7/a", some 75⟩, [⟨.effect, "voter-approved pre-12/5/1996 levy", "validated and exempt from 3/a reduction", [], ["subsection 5 or section 11b debt"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "7/b", some 78⟩, [⟨.effect, "qualifying replacement levy", "validated and confirmed", ["held after 12/4/1996", "not exceeding replaced"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "7/c", some 79⟩, [⟨.effect, "qualifying interim voter-approved levy", "validated and treated as local option tax", [], ["subsection 5 or section 11b debt"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "8", some 80⟩, [], true⟩,
    ⟨⟨x2, "8/a", some 81⟩, [⟨.effect, "described election", "authorizes matter", ["at least 50 percent cast ballot"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "8/b", some 82⟩, [⟨.effect, "described election", "authorizes matter", ["general election in even-numbered year"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "9", some 83⟩, [⟨.duty, "Legislative Assembly", "replace lost school revenue from General Fund", [], [], "", "at least 1997-1998 total", "", [], ""⟩], true⟩,
    ⟨⟨x2, "10/a", some 85⟩, [], true⟩,
    ⟨⟨x2, "10/a/A", some 86⟩, [⟨.definition, "Improvements", "new construction, reconstruction, additions, remodeling, renovation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "10/a/B", some 87⟩, [⟨.definition, "Ad valorem property tax", "excludes taxes for subsection (11)(d) debt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "10/b", some 88⟩, [⟨.procedure, "taxing authority", "calculate addition to value net of retirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "11", some 89⟩, [], true⟩,
    ⟨⟨x2, "11/a/A", some 91⟩, [⟨.definition, "real market value", "cash reasonably expected in arm's length sale", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "11/a/B", some 92⟩, [⟨.duty, "Legislative Assembly", "enact laws adjusting value for casualty loss", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "11/b", some 93⟩, [⟨.procedure, "taxing districts", "determine rate limits by geographic area", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "11/c/A", some 95⟩, [⟨.effect, "all property taxes", "subject to paragraph (b) limits", [], ["paragraph (d) taxes"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "11/c/B", some 96⟩, [], true⟩,
    ⟨⟨x2, "11/c/B/i", some 97⟩, [⟨.duty, "local taxing districts", "proportionally reduce local option property taxes", ["property taxes exceed category limits"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "11/c/B/ii", some 98⟩, [⟨.duty, "local taxing districts", "proportionally reduce all other property taxes", ["limits exceeded after local option eliminated"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "11/c/C", some 99⟩, [⟨.procedure, "local taxing districts", "calculate reduction percentages separately for each category", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "11/d", some 100⟩, [], true⟩,
    ⟨⟨x2, "11/d/A", some 101⟩, [⟨.exemption, "constitutionally authorized debt", "taxes not subject to limitations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "11/d/B", some 102⟩, [⟨.exemption, "debt issued on or before 1990-11-06", "taxes not subject to limitations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "11/d/C", some 103⟩, [], true⟩,
    ⟨⟨x2, "11/d/C/i", some 104⟩, [⟨.exemption, "debt for capital construction or improvements", "taxes not subject to limitations", ["meets paragraph (ii) voter requirements"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "11/d/C/ii/I", some 106⟩, [⟨.effect, "debt issued post-1990 approved pre-1996", "satisfies voter approval requirement", ["approved by majority of voters voting"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "11/d/C/ii/II", some 107⟩, [⟨.effect, "debt approved by voters post-1996", "satisfies voter approval requirement", ["majority vote complying with subsection (8)"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "12", some 108⟩, [⟨.definition, "bonded indebtedness", "includes refunding bonds for subsection (11) debt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "13", some 109⟩, [], true⟩,
    ⟨⟨x2, "13/a", some 110⟩, [⟨.definition, "capital construction and capital improvements", "includes public safety vehicles lasting 5+ years", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "13/b", some 111⟩, [], true⟩,
    ⟨⟨x2, "13/b/A", some 112⟩, [⟨.definition, "capital construction and capital improvements", "excludes reasonably anticipated maintenance and repairs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "13/b/B", some 113⟩, [⟨.definition, "capital construction and capital improvements", "excludes non-intrinsic supplies and equipment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "14", some 114⟩, [⟨.duty, "taxing authority", "impose bond debt taxes on assessed value", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "15", some 115⟩, [⟨.duty, "taxing authority", "use increment taxes exclusively for redevelopment debt", ["divided to fund urban renewal project"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "16", some 116⟩, [⟨.duty, "Legislative Assembly", "enact laws allowing taxes for existing urban renewal", [], [], "until existing indebtedness paid", "", "", [], ""⟩,
        ⟨.effect, "increment property taxes", "subject to subsection (11)(b) dollar limits", [], ["excepted under section 11b"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "17/a", some 118⟩, [], true⟩,
    ⟨⟨x2, "17/a/A", some 119⟩, [⟨.duty, "local taxing district", "recalculate permanent rate limit for 1998-1999", ["new tax base approved 1996-11-05"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "17/a/B", some 120⟩, [⟨.duty, "local taxing district", "recalculate limit reflecting continuing levies", ["new tax base approved 1996-11-05"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "17/b", some 121⟩, [⟨.effect, "recalculated rate limit", "constitutes permanent rate limit", [], [], "beginning on or after 1999-07-01", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "18", some 122⟩, [⟨.exemption, "this section", "exempt from Art I s32 and Art IX s1", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "19/a", some 124⟩, [⟨.duty, "Legislative Assembly", "limit by statute replacement local charges", [], ["new charge approved by voters"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "19/b", some 125⟩, [], true⟩,
    ⟨⟨x2, "19/b/A", some 126⟩, [⟨.exemption, "independent government product or service", "exempt from subsection (19)", ["legally obtainable from non-government source"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "19/b/B", some 127⟩, [⟨.exemption, "independent government product or service", "exempt from subsection (19)", ["reasonably obtainable from non-government source"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "19/c", some 128⟩, [], true⟩,
    ⟨⟨x2, "19/c/A", some 129⟩, [⟨.definition, "new or additional charges", "excludes rent or lease payments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "19/c/B", some 130⟩, [⟨.definition, "new or additional charges", "excludes investment earnings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "19/c/C", some 131⟩, [⟨.definition, "new or additional charges", "excludes fines, penalties, unitary assessments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "19/c/D", some 132⟩, [⟨.definition, "new or additional charges", "excludes intergovernmental charges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "19/c/E", some 133⟩, [⟨.definition, "new or additional charges", "excludes proprietary contract payments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "19/d", some 134⟩, [⟨.exemption, "district under 10% property-tax funded", "exempt from subsection (19)", [], [], "fiscal year ending 1996-06-30", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "19/e", some 135⟩, [⟨.exemption, "election under this subsection", "exempt from subsection (8) participation requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "20", some 136⟩, [⟨.effect, "remaining provisions of section", "continue in effect if provision invalidated", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 6, some 7, some 8, some 9, some 10, some 11, some 14, some 15, some 16, some 17, some 18, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 34, some 35, some 36, some 38, some 39, some 40, some 41, some 42, some 45, some 46, some 47, some 48, some 50, some 53, some 54, some 55, some 56, some 58, some 59, some 61, some 62, some 63, some 64, some 65, some 68, some 70, some 73, some 74, some 75, some 78, some 79, some 80, some 81, some 82, some 83, some 85, some 86, some 87, some 88, some 89, some 91, some 92, some 93, some 95, some 96, some 97, some 98, some 99, some 100, some 101, some 102, some 103, some 104, some 106, some 107, some 108, some 109, some 110, some 111, some 112, some 113, some 114, some 115, some 116, some 118, some 119, some 120, some 121, some 122, some 124, some 125, some 126, some 127, some 128, some 129, some 130, some 131, some 132, some 133, some 134, some 135, some 136]⟩

noncomputable def c_s11b : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "taxing authority", "separate property taxes into two categories", [], [], "during and after fiscal year 1991-92", "", "", [], ""⟩,
        ⟨.effect, "taxes in each category", "limited to scheduled maximum rates", [], [], "", "$5 school, $10 other", "", [], ""⟩,
        ⟨.effect, "tax revenues", "deemed dedicated to school system", ["used exclusively for educational services"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [], true⟩,
    ⟨⟨x3, "2/a", some 2⟩, [⟨.definition, "Real market value", "minimum arm's length cash price reasonably expected", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 3⟩, [⟨.definition, "tax", "governmental property charge", [], ["incurred charges and local improvement assessments"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/c", some 4⟩, [⟨.definition, "Incurred charges", "controllable or avoidable government charges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/c/i", some 5⟩, [⟨.definition, "Incurred charges", "charges based on quantity within owner control", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/c/ii", some 6⟩, [⟨.definition, "Incurred charges", "charges for goods provided on specific request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/c/iii", some 7⟩, [⟨.definition, "Incurred charges", "charges enforcing routine health or safety obligations", [], [], "", "not exceeding actual costs", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/d", some 8⟩, [⟨.definition, "local improvement", "capital project providing special benefit assessed specifically", [], [], "", "spread over at least 10 years; not exceeding actual costs", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/d/i", some 9⟩, [], true⟩,
    ⟨⟨x3, "2/d/ii", some 10⟩, [], true⟩,
    ⟨⟨x3, "2/d/iii", some 11⟩, [], true⟩,
    ⟨⟨x3, "3", some 12⟩, [], true⟩,
    ⟨⟨x3, "3/a", some 13⟩, [⟨.exemption, "taxes for constitutional bonded debt", "exempt from subsection (1) limitations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3/b", some 14⟩, [⟨.exemption, "taxes for capital general obligation bonds", "exempt from subsection (1) limitations", ["issued pre-1990-11-06 or elector-approved"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 15⟩, [⟨.duty, "taxing units", "reduce category taxes evenly by required percentage", ["taxes exceed category limitation"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "taxing units", "calculate reduction percentages separately for each category", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "limitation imposed by section", "does not affect taxing unit's tax base", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 16⟩, [⟨.duty, "Legislative Assembly", "replace lost school revenue from general fund", [], [], "fiscal years 1991-92 through 1995-96", "", "", [], ""⟩,
        ⟨.power, "Legislative Assembly", "cap replacement revenue plus taxes at 106%", [], [], "fiscal years 1991-92 through 1995-96", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s11c : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.effect, "limits in section 11b", "apply in addition to constitutional limits", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s11d : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.effect, "sections 11b to 11e", "do not require or prohibit statutory amendments", [], ["required or prohibited by section 11b"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s11e : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.effect, "remaining portions of sections 11b-11e", "remain in effect if portion held invalid", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s11k : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.exemption, "measure voted in May or November", "exempt from section 11(8) voting requirements", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "bonded debt incurred post-2011 for capital", "exempt from sections 11 and 11b", [], [], "incurred on or after 2011-01-01", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 0⟩, [⟨.definition, "bonded indebtedness", "includes refunding debt for subsection (1) debt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 1⟩, [⟨.effect, "section 11(8) as limited", "applies to measures authorizing subsection (1) debt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 2⟩, [⟨.prohibition, "local taxing districts", "exceed weighted average life of capital costs", ["debt incurred on or after 2011-01-01"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5/a", some 4⟩, [⟨.definition, "capital costs", "costs of assets useful over one year", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5/b", some 5⟩, [⟨.definition, "capital costs", "excludes routine maintenance or supplies", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 4, some 5]⟩

noncomputable def c_s12 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.establishment, "People's Utility Districts", "created to supply water, water power, electricity", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "boards of directors", "manage districts with five resident members", [], [], "", "5 members", "", [], ""⟩], true⟩,
    ⟨⟨x8, "a", some 0⟩, [⟨.power, "Peoples' Utility Districts", "call and hold elections within districts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "b", some 1⟩, [⟨.power, "Peoples' Utility Districts", "levy taxes upon taxable property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "c", some 2⟩, [⟨.power, "Peoples' Utility Districts", "issue, sell and assume evidences of indebtedness", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "d", some 3⟩, [⟨.power, "Peoples' Utility Districts", "enter into contracts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "e", some 4⟩, [⟨.power, "Peoples' Utility Districts", "exercise power of eminent domain", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "f", some 5⟩, [⟨.power, "Peoples' Utility Districts", "acquire and hold necessary property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "g", some 6⟩, [⟨.power, "Peoples' Utility Districts", "acquire and provide water and electric energy", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "Peoples' Utility Districts", "sell and dispose of water and energy", [], [], "", "", "", [], ""⟩,
        ⟨.power, "legislative assembly and people", "provide necessary implementing legislation", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s13 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.duty, "public entity assuming transportation system", "make fair arrangements protecting affected employee interests", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "public entity assuming transportation system", "preserve employee rights and benefits under agreements", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s14 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "Legislative Assembly", "provide method for electors to adopt charter", ["majority vote of electors voting"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.duty, "district charter", "prescribe organization and provide for officers", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "district officers", "exercise constitutional and statutory powers and duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 2⟩, [⟨.permission, "district charter", "provide for exercise of powers by ordinance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "4", some 3⟩, [⟨.effect, "metropolitan service district", "has jurisdiction over metropolitan concern matters", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "5", some 4⟩, [⟨.right, "legal electors of district", "exercise initiative and referendum powers on charter", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "legal electors of district", "exercise powers under Article VI section 10", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s15 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [⟨.duty, "State of Oregon", "fund mandated local government program costs", [], ["subsection 7"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 1⟩, [], true⟩,
    ⟨⟨x11, "2/a", some 2⟩, [⟨.definition, "Enterprise activity", "local program selling in nongovernment competition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/b", some 3⟩, [⟨.definition, "Local government", "city, county, municipal corporation or utility", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/c", some 4⟩, [⟨.definition, "Program", "mandated program providing specified services", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2/d", some 5⟩, [⟨.definition, "Usual and reasonable costs", "program costs using accepted delivery methods", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 6⟩, [⟨.exemption, "local government", "compliance with post-1997 unfunded mandates", [], [], "after January 1, 1997", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/a", some 7⟩, [⟨.effect, "local government", "may refuse mandate compliance", ["funding under 95 percent prior year"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3/b", some 8⟩, [⟨.effect, "local government", "may refuse mandate compliance", ["costs exceed 0.01 percent budget"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "4", some 9⟩, [⟨.permission, "local government", "submit reimbursement issue to nonbinding arbitration", [], [], "", "", "", [], ""⟩,
        ⟨.establishment, "arbitration panel", "three-member reimbursement arbitration panel", [], [], "", "", "", [], ""⟩,
        ⟨.power, "arbitration panel", "determine reimbursement requirement and amount", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "panel decision", "not binding and unenforceable by court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "5", some 10⟩, [⟨.duty, "local government", "prove insufficient appropriation by preponderance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "6", some 11⟩, [⟨.prohibition, "Legislative Assembly", "reduce aggregate state tax revenue distributions", [], ["three-fifths membership approval", "t:preceding January 1, 1997"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "7", some 12⟩, [], true⟩,
    ⟨⟨x11, "7/a", some 13⟩, [⟨.exemption, "law approved by three-fifths", "section funding requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "7/b", some 14⟩, [⟨.exemption, "crime and sentencing laws", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "7/c", some 15⟩, [⟨.exemption, "pre-1997 existing programs", "=", [], ["withdrawing funds unless made optional", "t:prior to January 1, 1997"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "7/d", some 16⟩, [⟨.exemption, "federally mandated programs", "=", ["costs no greater than minimum"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "7/e", some 17⟩, [⟨.exemption, "judicial branch requirements", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "7/f", some 18⟩, [⟨.exemption, "initiative and referendum legislation", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "7/g", some 19⟩, [⟨.exemption, "citizen information programs", "= |", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "8", some 20⟩, [⟨.exemption, "nongovernment entity", "compliance with enterprise activity law", ["competes with exempt local government"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "9", some 21⟩, [⟨.prohibition, "private person", "claim against state for unfunded mandate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "10", some 22⟩, [⟨.exemption, "local government", "arbitration under subsection 4", ["program provided voluntarily four years"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "11", some 23⟩, [⟨.power, "Legislative Assembly", "direct fee or charge recovery", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23]⟩

noncomputable def c_s2 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.permission, "corporations", "be formed under general laws", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Legislative Assembly", "create corporations by special laws", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "Legislative Assembly", "enact, amend or repeal municipal charter", [], [], "", "", "", [], ""⟩,
        ⟨.power, "legal voters of municipality", "enact and amend municipal charter", [], [], "", "", "subject to Constitution and criminal laws", [], ""⟩,
        ⟨.power, "municipality", "license, regulate, suppress or prohibit liquor", [], [], "", "", "subject to state local option law", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s2a : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "1", some 0⟩, [⟨.power, "Legislative Assembly or people", "enact general law for municipal merger", ["majority of affected electors authorize"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x13, "2", some 1⟩, [⟨.power, "Legislative Assembly", "provide for county-city consolidation by law", [], [], "", "", "county with city over 300,000", [], ""⟩,
        ⟨.power, "consolidated county and city", "be incorporated under general laws", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "constitutional provisions for cities, counties", "apply to consolidated government", [], ["inconsistent or prohibited to cities"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s3 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.effect, "stockholders of corporations", "liable for unpaid subscribed stock amount", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "banking stockholders", "individually liable up to par value", [], ["security provided through FDIC or equivalent"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s4 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.prohibition, "corporation", "take property without prior compensation", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s5 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.duty, "Legislative Assembly", "restrict powers in municipal incorporation Acts", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s6 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.prohibition, "State", "subscribe to or hold company stock", [], ["subsection (3)", "donated or bequeathed"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/a", some 1⟩, [⟨.permission, "State", "invest higher education donations in stock", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/b", some 2⟩, [⟨.permission, "State", "invest proceeds from higher education stock", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "1/c", some 3⟩, [⟨.permission, "State", "invest dividends from higher education stock", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 4⟩, [], true⟩,
    ⟨⟨x17, "2/a", some 5⟩, [⟨.permission, "State", "hold and dispose of technology-exchange stock", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2/b", some 6⟩, [⟨.permission, "State", "hold and dispose of pre-2002 asset stock", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 7⟩, [⟨.exemption, "public universities", "subsections (1) and (2) do not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s7 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.prohibition, "Legislative Assembly", "lend state credit or exceed debt limit", [], ["war, invasion, insurrection, permanent roads"], "", "$50,000", "", [], ""⟩,
        ⟨.prohibition, "Legislative Assembly", "create road debt exceeding statutory limit", [], [], "", "1 percent of true cash value", "", [], ""⟩,
        ⟨.effect, "violative contract of indebtedness", "void and of no effect", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "state lease of real property", "section does not apply", ["public purpose"], [], "not exceeding 20 years", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s8 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.prohibition, "State", "assume debts of any corporation", [], ["invasion, insurrection, or war defense"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s9 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.prohibition, "municipal corporation", "become stockholder or loan credit", [], ["as provided in subsections (2), (3)"], "", "", "", [], ""⟩,
        ⟨.power, "Legislative Assembly", "empower ports to bonus water transportation", [], [], "", "", "ports", [], ""⟩,
        ⟨.procedure, "municipality", "incur water transportation debt on voter approval", [], [], "", "at most 1 percent assessed valuation", "", [], ""⟩,
        ⟨.exemption, "municipal corporation", "bonded indebtedness for affordable housing capital costs", ["all conditions (a) to (d) met"], [], "", "", "", [], ""⟩], true⟩],
    [some 0]⟩

noncomputable def all : List Coverage := [c_s1, c_s10, c_s11, c_s11b, c_s11c, c_s11d, c_s11e, c_s11k, c_s12, c_s13, c_s14, c_s15, c_s2, c_s2a, c_s3, c_s4, c_s5, c_s6, c_s7, c_s8, c_s9]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s1, c_s10, c_s11, c_s11b, c_s11c, c_s11d, c_s11e, c_s11k, c_s12, c_s13, c_s14, c_s15, c_s2, c_s2a, c_s3, c_s4, c_s5, c_s6, c_s7, c_s8, c_s9].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Const.TXI.N0
