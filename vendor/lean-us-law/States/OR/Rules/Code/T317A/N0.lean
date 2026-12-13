import UsLaw.Kernel.Norm
import States.OR.Code.T317A.S0

namespace States.OR.Rules.Code.T317A.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T317A.«s317A.100»
noncomputable abbrev x1 : Sec := States.OR.Code.T317A.«s317A.102»
noncomputable abbrev x2 : Sec := States.OR.Code.T317A.«s317A.103»
noncomputable abbrev x3 : Sec := States.OR.Code.T317A.«s317A.106»
noncomputable abbrev x4 : Sec := States.OR.Code.T317A.«s317A.109»
noncomputable abbrev x5 : Sec := States.OR.Code.T317A.«s317A.113»
noncomputable abbrev x6 : Sec := States.OR.Code.T317A.«s317A.116»
noncomputable abbrev x7 : Sec := States.OR.Code.T317A.«s317A.119»
noncomputable abbrev x8 : Sec := States.OR.Code.T317A.«s317A.122»
noncomputable abbrev x9 : Sec := States.OR.Code.T317A.«s317A.123»
noncomputable abbrev x10 : Sec := States.OR.Code.T317A.«s317A.125»
noncomputable abbrev x11 : Sec := States.OR.Code.T317A.«s317A.128»
noncomputable abbrev x12 : Sec := States.OR.Code.T317A.«s317A.131»
noncomputable abbrev x13 : Sec := States.OR.Code.T317A.«s317A.134»
noncomputable abbrev x14 : Sec := States.OR.Code.T317A.«s317A.137»
noncomputable abbrev x15 : Sec := States.OR.Code.T317A.«s317A.140»
noncomputable abbrev x16 : Sec := States.OR.Code.T317A.«s317A.143»
noncomputable abbrev x17 : Sec := States.OR.Code.T317A.«s317A.146»
noncomputable abbrev x18 : Sec := States.OR.Code.T317A.«s317A.149»
noncomputable abbrev x19 : Sec := States.OR.Code.T317A.«s317A.152»
noncomputable abbrev x20 : Sec := States.OR.Code.T317A.«s317A.155»
noncomputable abbrev x21 : Sec := States.OR.Code.T317A.«s317A.158»
noncomputable abbrev x22 : Sec := States.OR.Code.T317A.«s317A.161»

noncomputable def c_s317A_100 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "", none⟩, [], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x0, "1/a/A", some 2⟩, [⟨.definition, "commercial activity", "total amount realized from regular business transactions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/a/B", some 3⟩, [], true⟩,
    ⟨⟨x0, "1/a/B/i", some 4⟩, [⟨.definition, "commercial activity", "FR Y-9 income items", ["financial institution holding company"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/a/B/ii", some 5⟩, [⟨.definition, "commercial activity", "call report income items", ["financial institution bank organization"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/a/B/iii", some 6⟩, [⟨.definition, "commercial activity", "GAAP reported income items", ["nonbank financial organization"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/a/C/i", some 8⟩, [⟨.definition, "commercial activity", "gross direct insurance premiums on annual statement", ["received by insurer"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/a/C/ii", some 9⟩, [⟨.definition, "commercial activity", "gross surplus lines premiums under ORS 735.465", ["received by insurer"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 10⟩, [], true⟩,
    ⟨⟨x0, "1/b/A", some 11⟩, [⟨.definition, "commercial activity", "excludes interest income", [], ["credit sales", "financial institution interest"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/A/i", some 12⟩, [], false⟩,
    ⟨⟨x0, "1/b/A/ii", some 13⟩, [], false⟩,
    ⟨⟨x0, "1/b/B", some 14⟩, [⟨.definition, "commercial activity", "excludes receipts from IRC 1221/1231 asset sales", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/C", some 15⟩, [⟨.definition, "commercial activity", "excludes insurer reinsured premiums and reciprocal transactions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/D", some 16⟩, [⟨.definition, "commercial activity", "excludes hedging transaction receipts primarily protecting positions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/E", some 17⟩, [⟨.definition, "commercial activity", "excludes principal repayments, maturities, or redemptions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/F", some 18⟩, [⟨.definition, "commercial activity", "excludes repurchase agreement principal or loan receipts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/G", some 19⟩, [⟨.definition, "commercial activity", "excludes contributions to IRC 501(a) or Subchapter D arrangements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/H", some 20⟩, [⟨.definition, "commercial activity", "excludes employee compensation, benefits, and expense reimbursements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/I", some 21⟩, [⟨.definition, "commercial activity", "excludes proceeds from issuance or sale of own stock", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/J", some 22⟩, [⟨.definition, "commercial activity", "excludes insurance policy proceeds", [], ["proceeds for loss of commercial activity"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/K", some 23⟩, [⟨.definition, "commercial activity", "excludes gifts, dues, course payments, and charitable fundraising", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/L", some 24⟩, [⟨.definition, "commercial activity", "excludes litigation damages exceeding non-litigation commercial activity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/M", some 25⟩, [⟨.definition, "commercial activity", "excludes property/money received by agent exceeding remuneration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/N", some 26⟩, [⟨.definition, "commercial activity", "excludes tax refunds, recoveries, and unitary/parity reimbursements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/O", some 27⟩, [⟨.definition, "commercial activity", "excludes pension reversions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/P", some 28⟩, [⟨.definition, "commercial activity", "excludes contributions to capital", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/Q", some 29⟩, [⟨.definition, "commercial activity", "excludes receipts from motor vehicle fuel sales", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/R", some 30⟩, [⟨.definition, "commercial activity", "excludes federal and state cigarette/tobacco excise taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/S", some 31⟩, [⟨.definition, "commercial activity", "excludes alcoholic beverage excise taxes and OLCC payments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/T", some 32⟩, [⟨.definition, "commercial activity", "excludes marijuana excise and local retail taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/U", some 33⟩, [⟨.definition, "commercial activity", "excludes local taxes collected on meals and beverages", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/V", some 34⟩, [⟨.definition, "commercial activity", "excludes tips collected and passed to employees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/W", some 35⟩, [⟨.definition, "commercial activity", "excludes vehicle dealer-to-dealer transfer receipts", ["meets customer preference or franchise exchange"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/X", some 36⟩, [⟨.definition, "commercial activity", "excludes third-party vehicle registration fees/taxes passed on", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/Y", some 37⟩, [⟨.definition, "commercial activity", "excludes affiliated financial institution service receipts", ["at least 50% commonly owned"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/Z", some 38⟩, [⟨.definition, "commercial activity", "excludes racing tax and purse money commissions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/AA", some 39⟩, [⟨.definition, "commercial activity", "excludes Medicaid/Medicare receipts of care facilities/agencies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/BB", some 40⟩, [⟨.definition, "commercial activity", "excludes dividends received", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/CC", some 41⟩, [⟨.definition, "commercial activity", "excludes distributive income from pass-through entity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/DD", some 42⟩, [⟨.definition, "commercial activity", "excludes certified out-of-state wholesaler sales receipts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/EE", some 43⟩, [⟨.definition, "commercial activity", "excludes receipts from grocery sales", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/FF", some 44⟩, [⟨.definition, "commercial activity", "excludes intercompany transactions within unitary group", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/GG", some 45⟩, [⟨.definition, "commercial activity", "excludes approved utility energy conservation/assistance collections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/HH", some 46⟩, [⟨.definition, "commercial activity", "excludes utility on-bill financing loan collections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/II", some 47⟩, [⟨.definition, "commercial activity", "excludes ORS 757.736 surcharges collected", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/JJ", some 48⟩, [⟨.definition, "commercial activity", "excludes BPA Regional Power Act Exchange moneys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/KK", some 49⟩, [⟨.definition, "commercial activity", "excludes regulatory fees and utility taxes collected/recovered", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/LL", some 50⟩, [⟨.definition, "commercial activity", "excludes Residential Service Protection Fund charges", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/MM", some 51⟩, [⟨.definition, "commercial activity", "excludes universal service fund surcharges under ORS 759.425", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/NN", some 52⟩, [⟨.definition, "commercial activity", "excludes public purpose funding moneys under ORS 759.430", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/OO", some 53⟩, [⟨.definition, "commercial activity", "excludes federal universal service fund moneys", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/PP", some 54⟩, [⟨.definition, "commercial activity", "excludes ORS 403.200 emergency communications taxes collected", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/QQ", some 55⟩, [⟨.definition, "commercial activity", "excludes state and local transient lodging taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/RR", some 56⟩, [⟨.definition, "commercial activity", "excludes ORS 320.415 retail bicycle taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/SS", some 57⟩, [⟨.definition, "commercial activity", "excludes ORS 307.872 heavy equipment rental taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/TT", some 58⟩, [⟨.definition, "commercial activity", "excludes farmer sales to IRC 1381 agricultural cooperatives", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/UU", some 59⟩, [⟨.definition, "commercial activity", "excludes non-employee sales commissions mandated by contract", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/VV", some 60⟩, [⟨.definition, "commercial activity", "excludes non-cooperative dairy farmer fluid milk sales", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/WW/i", some 62⟩, [⟨.definition, "commercial activity", "excludes dealer costs for precious metal items", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b/WW/ii", some 63⟩, [⟨.definition, "item of precious metal", "refined metal valued on content not form", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 64⟩, [], true⟩,
    ⟨⟨x0, "2/a", some 65⟩, [⟨.definition, "cost inputs", "cost of goods sold under IRC", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2/b", some 66⟩, [⟨.definition, "cost inputs", "operating expenses excluding labor", ["farming operation not reporting COGS"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 67⟩, [⟨.definition, "doing business", "engaging in activity resulting in commercial activity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 68⟩, [], true⟩,
    ⟨⟨x0, "4/a", some 69⟩, [⟨.definition, "excluded person", "IRC 501(c) and 501(j) organizations", [], ["exemption denied under specified IRC sections"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/b", some 70⟩, [⟨.definition, "excluded person", "IRC 501(d) organizations", [], ["exemption denied under IRC 502/503"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/c", some 71⟩, [⟨.definition, "excluded person", "IRC 501(e) organizations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/d", some 72⟩, [⟨.definition, "excluded person", "IRC 501(f) organizations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/e", some 73⟩, [⟨.definition, "excluded person", "IRC 501(n) charitable risk pools", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/f", some 74⟩, [⟨.definition, "excluded person", "IRC 521 organizations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/g", some 75⟩, [⟨.definition, "excluded person", "IRC 529 qualified state tuition programs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/h", some 76⟩, [⟨.definition, "excluded person", "foreign/alien insurers for marine profits or retaliatory tax", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/i", some 77⟩, [⟨.definition, "excluded person", "governmental entities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/j", some 78⟩, [⟨.definition, "excluded person", "person with commercial activity not exceeding $750,000", [], ["unitary group member exceeding $750,000"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/k", some 79⟩, [⟨.definition, "excluded person", "assessed hospitals, care facilities, and specified entities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4/L", some 80⟩, [⟨.definition, "excluded person", "manufactured dwelling park nonprofit cooperatives", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "5", some 81⟩, [⟨.definition, "financial institution", "financial institution under ORS 314.610 excluding credit unions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/a", some 83⟩, [⟨.definition, "FR Y-9", "holding company financial statements under 12 USC 1844", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "6/b", some 84⟩, [⟨.definition, "FR Y-9", "consolidated statements if both consolidated and parent required", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7", some 85⟩, [], true⟩,
    ⟨⟨x0, "7/a", some 86⟩, [⟨.definition, "governmental entity", "US and its unincorporated agencies/instrumentalities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7/b", some 87⟩, [⟨.definition, "governmental entity", "wholly owned US corporate entities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7/c", some 88⟩, [⟨.definition, "governmental entity", "State of Oregon and unincorporated agencies/instrumentalities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7/d", some 89⟩, [⟨.definition, "governmental entity", "county, city, district, or political subdivision", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7/e", some 90⟩, [⟨.definition, "governmental entity", "special government body under ORS 174.117", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "7/f", some 91⟩, [⟨.definition, "governmental entity", "federally recognized Indian tribe", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "8", some 92⟩, [⟨.definition, "groceries", "food under 7 USC 2012(k) excluding marijuana/cannabinoids", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "9/a", some 94⟩, [⟨.definition, "hedging transaction", "IRC 1221 hedging or FASB 133 hedge", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "9/b", some 95⟩, [⟨.definition, "hedging transaction", "excludes transaction with actual real/tangible property transfer", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "10", some 96⟩, [⟨.definition, "Insurer", "meaning given in ORS 317.010", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "11", some 97⟩, [⟨.definition, "Internal Revenue Code", "laws of US or IRC on 12/31/2023", [], ["Legislative Assembly provides otherwise"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "12", some 98⟩, [⟨.definition, "Labor costs", "total compensation excluding any over $500,000", [], [], "", "max $500,000 per employee", "", [], ""⟩], true⟩,
    ⟨⟨x0, "13/a", some 100⟩, [], true⟩,
    ⟨⟨x0, "13/a/A", some 101⟩, [⟨.definition, "Motor vehicle fuel", "motor vehicle fuel under ORS 319.010", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "13/a/B", some 102⟩, [⟨.definition, "Motor vehicle fuel", "fuel taxable under ORS 319.530", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "13/b", some 103⟩, [], true⟩,
    ⟨⟨x0, "13/b/A", some 104⟩, [⟨.exemption, "electricity", "not motor vehicle fuel or propulsion product", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "13/b/B", some 105⟩, [⟨.exemption, "batteries or vehicle components", "not motor vehicle fuel or propulsion product", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "14", some 106⟩, [⟨.definition, "Person", "individuals, combinations, entities, disregarded entities, trusts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15", some 107⟩, [⟨.definition, "Retailer", "person selling tangible personal property to purchaser", [], ["subdivisions 15/a through 15/c"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15/a", some 108⟩, [⟨.exemption, "property for resale", "excluded from purpose under retailer definition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15/b", some 109⟩, [⟨.exemption, "property incorporated in business", "excluded from purpose under retailer definition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "15/c", some 110⟩, [⟨.exemption, "property consumed in producing new article", "excluded from purpose under retailer definition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "16", some 111⟩, [⟨.definition, "Taxable commercial activity", "commercial activity sourced under ORS 317A.128 less ORS 317A.119", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "17/a", some 113⟩, [⟨.definition, "Taxpayer", "person or unitary group required to act", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "17/b", some 114⟩, [⟨.exemption, "excluded persons", "not taxpayer", [], ["tax-exempt entity unrelated business income"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "18", some 115⟩, [⟨.definition, "Tax year", "taxpayer's IRC 441 annual accounting period", [], ["ORS 317A.103"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "19/a", some 117⟩, [⟨.definition, "Unitary business", "business enterprise sharing or exchanging value", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "19/a/A", some 118⟩, [⟨.effect, "centralized management or common executive force", "demonstrates sharing or exchange of value", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "19/a/B", some 119⟩, [⟨.effect, "centralized administrative services or functions", "demonstrates sharing or exchange of value", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "19/a/C", some 120⟩, [⟨.effect, "functional integration flows", "demonstrates sharing or exchange of value", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "19/b", some 121⟩, [], true⟩,
    ⟨⟨x0, "19/b/A", some 122⟩, [⟨.permission, "unitary business", "include enterprise in same general business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "19/b/B", some 123⟩, [⟨.permission, "unitary business", "include vertically integrated process steps", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "20", some 124⟩, [⟨.definition, "Unitary group", "over 50% commonly owned unitary business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "21", some 125⟩, [⟨.definition, "Wholesaler", "person primarily merchant distributing to retailers/wholesalers", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 1, some 2, some 3, some 4, some 5, some 6, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56, some 57, some 58, some 59, some 60, some 62, some 63, some 64, some 65, some 66, some 67, some 68, some 69, some 70, some 71, some 72, some 73, some 74, some 75, some 76, some 77, some 78, some 79, some 80, some 81, some 83, some 84, some 85, some 86, some 87, some 88, some 89, some 90, some 91, some 92, some 94, some 95, some 96, some 97, some 98, some 100, some 101, some 102, some 103, some 104, some 105, some 106, some 107, some 108, some 109, some 110, some 111, some 113, some 114, some 115, some 117, some 118, some 119, some 120, some 121, some 122, some 123, some 124, some 125]⟩

noncomputable def c_s317A_102 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [], true⟩,
    ⟨⟨x1, "1/a/A", some 2⟩, [⟨.definition, "Agricultural commodity", "agricultural products produced in state including bees", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/a/B", some 3⟩, [⟨.exemption, "timber or timber products", "excluded from agricultural commodity definition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/b", some 4⟩, [⟨.definition, "Broker", "negotiator of purchase/sale not handling commodity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/c", some 5⟩, [⟨.definition, "Farming operation", "entity under NAICS codes 111, 112, 115", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/d", some 6⟩, [⟨.definition, "Processor", "food processor, custom processing operator, preparation business", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 7⟩, [], true⟩,
    ⟨⟨x1, "2/a", some 8⟩, [⟨.permission, "taxpayer in farming operation", "demonstrate percentage via certificate from recipient", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2/b", some 9⟩, [⟨.permission, "taxpayer in farming operation", "demonstrate percentage via industry average percentage", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s317A_103 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.duty, "taxpayer", "use federal accounting method for commercial activity", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "taxpayer", "change commercial activity accounting when federal changes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [], true⟩,
    ⟨⟨x2, "2/a", some 2⟩, [⟨.effect, "unitary group tax year", "IRC 441 period used by all", ["all members use same period"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/b", some 3⟩, [⟨.effect, "unitary group tax year", "IRC 441 consolidated group annual period", ["different periods", "federal consolidated return filed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/c", some 4⟩, [⟨.effect, "unitary group tax year", "designated reporting entity's accounting period", [], ["Department of Revenue rules require/permit otherwise"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 5⟩, [⟨.duty, "taxpayer", "notify department of tax year change", ["taxpayer changes federal tax year"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s317A_106 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.duty, "unitary group", "register, file, pay taxes as single taxpayer", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "unitary group", "exclude receipts from transactions among members", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [⟨.duty, "unitary group", "designate single member as reporting entity", [], [], "", "", "", [], ""⟩,
        ⟨.power, "unitary group", "change reporting entity", ["loss of nexus, membership, or rule"], [], "", "", "", [], ""⟩,
        ⟨.duty, "unitary group", "designate another reporting entity upon change", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 2⟩, [⟨.power, "Department of Revenue", "collect identifying information about all group members", [], [], "", "", "", [], ""⟩,
        ⟨.power, "Department of Revenue", "require disclosure of Oregon and US activity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 3⟩, [⟨.power, "unitary group taxpayers", "elect to exclude certain foreign members", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Revenue", "adopt rules for foreign member exclusion elections", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/a", some 4⟩, [⟨.procedure, "Department of Revenue", "adopt rules on election timing and manner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/b", some 5⟩, [⟨.procedure, "Department of Revenue", "adopt rules on duration of election", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/c", some 6⟩, [⟨.procedure, "Department of Revenue", "adopt rules on discretion to disallow election", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/d", some 7⟩, [⟨.procedure, "Department of Revenue", "adopt rules on election withdrawal before filing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/e", some 8⟩, [⟨.procedure, "Department of Revenue", "adopt rules on transferred property treatment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/f", some 9⟩, [⟨.procedure, "Department of Revenue", "adopt rules on filing, fees, and registration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4/g", some 10⟩, [⟨.procedure, "Department of Revenue", "adopt rules on necessary election policies", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s317A_109 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [], true⟩,
    ⟨⟨x4, "1/a", some 1⟩, [⟨.duty, "person", "include transferred property value in commercial activity", [], ["subsection 2", "t:transferred within one year of receipt"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "1/b", some 2⟩, [⟨.duty, "unitary group taxpayer", "include transferred property value in commercial activity", [], ["subsection 2", "t:transferred within one year of receipt"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 3⟩, [⟨.exemption, "transferred property", "excluded from taxable commercial activity", ["no intent to avoid tax", "t:within one year of receipt"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 4⟩, [⟨.power, "Department of Revenue", "adopt rules to administer section", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s317A_113 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.effect, "unitary group members", "jointly and severally liable for amounts owed", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Department of Revenue", "assess reporting person; collect from any member", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s317A_116 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.effect, "corporate activity tax", "imposed on person with taxable commercial activity", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "taxpayer", "remit tax quarterly to department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.effect, "IRC 448 returns and allowances", "offset commercial activity in year made", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [], true⟩,
    ⟨⟨x6, "3/a", some 3⟩, [⟨.effect, "person", "has substantial nexus", ["owns or uses capital in state"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/b", some 4⟩, [⟨.effect, "person", "has substantial nexus", ["holds certificate of existence or authorization"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/c", some 5⟩, [⟨.effect, "person", "has substantial nexus", ["has bright-line presence in state"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/d", some 6⟩, [⟨.effect, "person", "has substantial nexus", ["has US constitutional nexus"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 7⟩, [], true⟩,
    ⟨⟨x6, "4/a", some 8⟩, [⟨.effect, "person", "has bright-line presence", ["owns property in state valued $50,000+"], [], "", "min $50,000", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/b", some 9⟩, [⟨.effect, "person", "has bright-line presence", ["payroll in state of at least $50,000"], [], "", "min $50,000", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/b/A", some 10⟩, [⟨.definition, "payroll in state", "amount subject to withholding under ORS 316.167", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/b/B", some 11⟩, [⟨.definition, "payroll in state", "compensation paid for work in state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/b/C", some 12⟩, [⟨.definition, "payroll in state", "amount paid for services performed in state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/c", some 13⟩, [⟨.effect, "person", "has bright-line presence", ["Oregon commercial activity of at least $750,000"], [], "", "min $750,000", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/d", some 14⟩, [⟨.effect, "person", "has bright-line presence", ["25% of property, payroll, or activity"], [], "", "25 percent", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/e", some 15⟩, [⟨.effect, "person", "has bright-line presence", ["resident or domiciled in state"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 16⟩, [⟨.permission, "vehicle dealer", "collect estimated tax portion from purchaser", [], ["subsection 1"], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s317A_119 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.duty, "taxpayer", "subtract 35 percent of greater input/labor", [], [], "", "35 percent", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [⟨.effect, "subtraction amount", "amount of cost inputs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [⟨.effect, "subtraction amount", "taxpayer's labor costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 3⟩, [], true⟩,
    ⟨⟨x7, "2/a", some 4⟩, [⟨.exemption, "intermember transactions", "excluded from subtraction calculation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/b", some 5⟩, [⟨.exemption, "non-commercial activity costs", "excluded from subtraction calculation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2/c", some 6⟩, [⟨.exemption, "dealer costs for precious metal", "excluded from subtraction calculation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 7⟩, [], true⟩,
    ⟨⟨x7, "3/a", some 10⟩, [⟨.procedure, "multistate taxpayer", "apportion subtraction under ORS 314.650 and 314.665", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/b", some 11⟩, [⟨.procedure, "multistate taxpayer", "apportion subtraction under required alternative method", ["subject to ORS chapter 314 alternative"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3/c", some 12⟩, [⟨.procedure, "multistate taxpayer", "apportion subtraction as provided by department rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 13⟩, [⟨.duty, "unitary group with multiple methods", "apportion subtraction as provided by rule", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "5", some 14⟩, [⟨.prohibition, "taxpayer", "subtraction exceed 95 percent commercial activity", [], [], "", "max 95 percent", "", [], ""⟩], true⟩,
    ⟨⟨x7, "6", some 15⟩, [⟨.duty, "unitary group", "include all members for subtraction and apportionment", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s317A_122 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.right, "general contractor", "exclude subcontracting payments for residential labor costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1", some 0⟩, [⟨.procedure, "subcontracting exclusion", "allowed only for Oregon single-family residential construction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.prohibition, "general contractor", "apply exclusion to materials, land, or permits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 2⟩, [⟨.prohibition, "subcontractors", "apply exclusion to payments between subcontractors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "4", some 3⟩, [⟨.effect, "subcontracting exclusion", "15 percent of labor payments", [], [], "", "15 percent", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s317A_123 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], true⟩,
    ⟨⟨x9, "1/a", some 1⟩, [⟨.definition, "Eligible pharmacy", "pharmacy with nine or fewer Oregon locations", [], ["primarily veterinary pharmacy"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [⟨.definition, "Pharmacy", "meaning given in ORS 689.005", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 3⟩, [⟨.exemption, "prescription drug sales receipts", "excluded from commercial activity and tax", [], [], "", "", "eligible pharmacy", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s317A_125 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.effect, "corporate activity tax", "equals $250 plus 0.57% over $1M", [], [], "", "$250 plus 0.57%", "", [], ""⟩], true⟩,
    ⟨⟨x10, "2", some 1⟩, [⟨.exemption, "person", "tax not owed", ["taxable commercial activity $1 million or less"], [], "", "max $1,000,000", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s317A_128 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "1", some 0⟩, [], true⟩,
    ⟨⟨x11, "1/a", some 1⟩, [⟨.procedure, "taxpayer", "source real property to state where located", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/b", some 2⟩, [⟨.procedure, "taxpayer", "source tangible personalty rental/lease where located", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/c", some 3⟩, [⟨.procedure, "taxpayer", "source tangible personalty sale where delivered", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/d", some 4⟩, [⟨.procedure, "taxpayer", "source service sale where delivered", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/e", some 5⟩, [⟨.procedure, "taxpayer", "source intangible property where used or permitted", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "1/f", some 6⟩, [⟨.procedure, "taxpayer", "source financial/insurer activity from business in state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "2", some 7⟩, [⟨.power, "taxpayer", "request alternative sourcing method", [], [], "within statute of limitations", "", "", [], ""⟩,
        ⟨.power, "Department of Revenue", "require or permit alternative sourcing method", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x11, "3", some 8⟩, [⟨.power, "Department of Revenue", "adopt rules on sourcing and alternative methods", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s317A_131 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1/a", some 1⟩, [⟨.duty, "person or unitary group", "register with department", ["commercial activity exceeds $750,000"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/b", some 2⟩, [⟨.duty, "person or unitary group", "register once in first qualifying year", [], ["paragraph (c)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1/c", some 3⟩, [⟨.power, "Department of Revenue", "require subsequent registration upon merger or reorganization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 4⟩, [⟨.power, "Department of Revenue", "adopt rules on registration info, time, manner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 5⟩, [⟨.power, "Department of Revenue", "impose registration penalty", [], [], "at least 30 days after exceeding; a:max $100/mo, $1,000/yr", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s317A_134 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.duty, "person doing business in state", "keep required records, receipts, invoices, pertinent papers", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s317A_137 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.duty, "person doing business in state", "file annual return with department", ["commercial activity over $1 million", "t:15th day of 4th month"], [], "", "", "", [], ""⟩,
        ⟨.procedure, "person doing business in state", "extend due date to next business day", ["due date on weekend or holiday"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.duty, "taxpayer", "pay tax and quarterly estimated payments", [], [], "last day of specified months", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.power, "Department of Revenue", "extend time for filing return by rule", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "taxpayer", "pay interest on unpaid tax during extension", [], [], "", "ORS 305.220 rate", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s317A_140 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.procedure, "taxpayer", "pay tax under regular accounting system", [], ["Department of Revenue rules"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.effect, "lease, contract, sale under IRC 4216(c)", "IRC 4217(e)(2) rules apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.right, "person", "credit or refund for IRC 166 debts", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s317A_143 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.duty, "Department of Revenue", "adopt rules requiring uniformity and carrying out chapter", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s317A_146 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.definition, "successor", "person acquiring major part of business assets", [], [], "", "", "ORS 317A.100 to 317A.158", [], ""⟩,
        ⟨.effect, "surety or guarantor of defaulting contractor", "considered successor to contractor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.duty, "person quitting or disposing of business", "pay corporate activity tax", [], [], "15th day fourth month post-tax-year", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "3", some 2⟩, [⟨.effect, "successor", "liable for full tax amount", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "successor", "withhold tax amount from purchase price", [], [], "until payment receipt presented", "", "", [], ""⟩,
        ⟨.permission, "successor", "pay tax and credit toward purchase price", ["receipt not presented within 45 days"], [], "", "", "", [], ""⟩,
        ⟨.effect, "excess tax paid by successor", "debt due from seller or transferor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "4", some 3⟩, [⟨.exemption, "successor", "not liable for tax due", ["written notice given", "no deficiency within 18m"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s317A_149 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [], true⟩,
    ⟨⟨x18, "1", some 0⟩, [⟨.effect, "provisions of ORS chapters 305 and 314", "apply to determinations under 317A.100-317A.158", [], ["ORS 317A.100 to 317A.158", "context requires"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.definition, "undefined term in ORS 317A.100", "meaning under chapter 305, 314, 316, 317", [], ["context requires otherwise"], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s317A_152 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.duty, "person paying or collecting tax", "pay taxes, interest, penalties to department", [], ["otherwise provided by law"], "", "", "", [], ""⟩,
        ⟨.duty, "Department of Revenue", "turn over receipts to State Treasurer", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s317A_155 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.duty, "Department of Revenue", "deposit receipts in State Treasury suspense account", [], ["otherwise provided by law"], "", "", "", [], ""⟩,
        ⟨.permission, "Department of Revenue", "pay administrative expenses from tax moneys", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "Department of Revenue", "pay refunds out of suspense account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.duty, "Department of Revenue", "transfer net revenue to Student Success Fund", [], [], "after payment of refunds", "", "", [], ""⟩,
        ⟨.permission, "Department of Revenue", "retain working balance up to $500,000", [], [], "", "$500,000", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.appropriation, "Department of Revenue", "appropriated amounts to pay administrative expenses", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s317A_158 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "1", some 0⟩, [⟨.power, "Legislative Assembly", "sole authority to impose commercial activity tax", [], ["expressly authorized by this section"], "", "", "", [], ""⟩,
        ⟨.prohibition, "political subdivision or municipal corporation", "impose commercial activity or grocery tax", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [], true⟩,
    ⟨⟨x21, "2/a", some 2⟩, [⟨.exemption, "tax operative on April 1, 2019", "subsection (1) does not apply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2/b", some 3⟩, [⟨.exemption, "privilege taxes, franchise or ROW fees", "subsection (1) does not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s317A_161 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.duty, "taxpayer", "pay at least 90 percent quarterly balance", [], [], "", "90 percent", "", [], ""⟩,
        ⟨.power, "Department of Revenue", "impose five percent underpayment penalty", ["less than 90 percent paid"], ["paid required prior-year installment amount"], "", "5 percent", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s317A_100, c_s317A_102, c_s317A_103, c_s317A_106, c_s317A_109, c_s317A_113, c_s317A_116, c_s317A_119, c_s317A_122, c_s317A_123, c_s317A_125, c_s317A_128, c_s317A_131, c_s317A_134, c_s317A_137, c_s317A_140, c_s317A_143, c_s317A_146, c_s317A_149, c_s317A_152, c_s317A_155, c_s317A_158, c_s317A_161]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s317A_100, c_s317A_102, c_s317A_103, c_s317A_106, c_s317A_109, c_s317A_113, c_s317A_116, c_s317A_119, c_s317A_122, c_s317A_123, c_s317A_125, c_s317A_128, c_s317A_131, c_s317A_134, c_s317A_137, c_s317A_140, c_s317A_143, c_s317A_146, c_s317A_149, c_s317A_152, c_s317A_155, c_s317A_158, c_s317A_161].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T317A.N0
