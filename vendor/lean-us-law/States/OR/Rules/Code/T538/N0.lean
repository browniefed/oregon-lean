import UsLaw.Kernel.Norm
import States.OR.Code.T538.S0

namespace States.OR.Rules.Code.T538.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T538.«s538.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T538.«s538.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T538.«s538.110»
noncomputable abbrev x3 : Sec := States.OR.Code.T538.«s538.120»
noncomputable abbrev x4 : Sec := States.OR.Code.T538.«s538.125»
noncomputable abbrev x5 : Sec := States.OR.Code.T538.«s538.130»
noncomputable abbrev x6 : Sec := States.OR.Code.T538.«s538.140»
noncomputable abbrev x7 : Sec := States.OR.Code.T538.«s538.150»
noncomputable abbrev x8 : Sec := States.OR.Code.T538.«s538.160»
noncomputable abbrev x9 : Sec := States.OR.Code.T538.«s538.170»
noncomputable abbrev x10 : Sec := States.OR.Code.T538.«s538.180»
noncomputable abbrev x11 : Sec := States.OR.Code.T538.«s538.190»
noncomputable abbrev x12 : Sec := States.OR.Code.T538.«s538.200»
noncomputable abbrev x13 : Sec := States.OR.Code.T538.«s538.210»
noncomputable abbrev x14 : Sec := States.OR.Code.T538.«s538.220»
noncomputable abbrev x15 : Sec := States.OR.Code.T538.«s538.230»
noncomputable abbrev x16 : Sec := States.OR.Code.T538.«s538.251»
noncomputable abbrev x17 : Sec := States.OR.Code.T538.«s538.260»
noncomputable abbrev x18 : Sec := States.OR.Code.T538.«s538.270»
noncomputable abbrev x19 : Sec := States.OR.Code.T538.«s538.280»
noncomputable abbrev x20 : Sec := States.OR.Code.T538.«s538.290»
noncomputable abbrev x21 : Sec := States.OR.Code.T538.«s538.300»
noncomputable abbrev x22 : Sec := States.OR.Code.T538.«s538.410»
noncomputable abbrev x23 : Sec := States.OR.Code.T538.«s538.420»
noncomputable abbrev x24 : Sec := States.OR.Code.T538.«s538.430»
noncomputable abbrev x25 : Sec := States.OR.Code.T538.«s538.440»
noncomputable abbrev x26 : Sec := States.OR.Code.T538.«s538.450»

noncomputable def c_s538_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.effect, "diverted Ditch Creek waters", "subject to Willow Creek appropriation rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.effect, "Morrow County right to divert", "dates from filing of application", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Morrow County court", "use waters per certificate during public interest", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "Morrow County diversion license", "expires if unused for five years", [], [], "", "5 years", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s538_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.power, "Morrow County court", "acquire and care for diversion property", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s538_110 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "", none⟩, [⟨.prohibition, "any person", "divert designated Tumalo Creek waters", [], ["municipal, domestic, stock", "vested", "south fork"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s538_120 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.prohibition, "any person", "appropriate, condemn or divert specified waters", [], ["state park use", "ORS 538.130"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s538_125 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.effect, "appropriations under 1965 c.480 s.2", "vest when completed per ORS 537.250", [], [], "", "", "", [], ""⟩,
        ⟨.right, "holder of pre-1967 vested right", "apply to commission for increased rights", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s538_130 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.exemption, "park lands condemnation", "not prevented by ORS 538.120", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "vested and riparian rights", "not affected by ORS 538.120", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s538_140 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.prohibition, "any person", "divert, interrupt or appropriate Diamond Lake", [], ["domestic use", "game fish maintenance"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s538_150 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.prohibition, "any person", "appropriate, condemn, divert Hackett Creek waters", [], ["fish protection by wildlife commission"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s538_160 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.exemption, "vested water rights", "not affected by ORS 538.150", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "park lands condemnation", "not prevented by ORS 538.150", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s538_170 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [], true⟩,
    ⟨⟨x9, "1/a", some 1⟩, [⟨.effect, "Johnson Creek and tributaries", "withdrawn from appropriation or condemnation", [], ["Crystal Springs Creek excess flows", "subsection (2)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "1/b", some 2⟩, [⟨.prohibition, "any person", "divert or interrupt Johnson Creek waters", [], ["fish protection", "<=25 THP hydroelectric"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 3⟩, [⟨.effect, "Johnson Creek tributaries", "open to appropriation and storage", [], [], "December 1 to June 1", "", "", [], ""⟩,
        ⟨.right, "appropriator", "use stored water at any time", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s538_180 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.exemption, "1935 Act recognized rights", "not affected by ORS 538.170", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "park lands condemnation", "not prevented by ORS 538.170", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s538_190 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.prohibition, "any person", "divert, interrupt or appropriate Lake of Woods", [], ["domestic use on contiguous land"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s538_200 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.prohibition, "any person", "divert or interrupt specified streams or waters", [], ["ORS 538.210", "31"], "", "", "", [], ""⟩,
        ⟨.effect, "specified streams and waters", "withdrawn from appropriation or condemnation", [], ["ORS 538.210", "31"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "1", some 0⟩, [], true⟩,
    ⟨⟨x12, "2", some 1⟩, [], true⟩,
    ⟨⟨x12, "3", some 2⟩, [], true⟩,
    ⟨⟨x12, "4", some 3⟩, [], true⟩,
    ⟨⟨x12, "5", some 4⟩, [], true⟩,
    ⟨⟨x12, "6", some 5⟩, [], true⟩,
    ⟨⟨x12, "7", some 6⟩, [], true⟩,
    ⟨⟨x12, "8", some 7⟩, [], true⟩,
    ⟨⟨x12, "9", some 8⟩, [], true⟩,
    ⟨⟨x12, "10", some 9⟩, [], true⟩,
    ⟨⟨x12, "11", some 10⟩, [], true⟩,
    ⟨⟨x12, "12", some 11⟩, [], true⟩,
    ⟨⟨x12, "13", some 12⟩, [], true⟩,
    ⟨⟨x12, "14", some 13⟩, [], true⟩,
    ⟨⟨x12, "15", some 14⟩, [], true⟩,
    ⟨⟨x12, "16", some 15⟩, [], true⟩,
    ⟨⟨x12, "17", some 16⟩, [], true⟩,
    ⟨⟨x12, "18", some 17⟩, [], true⟩,
    ⟨⟨x12, "19", some 18⟩, [], true⟩,
    ⟨⟨x12, "20", some 19⟩, [], true⟩,
    ⟨⟨x12, "21", some 20⟩, [], true⟩,
    ⟨⟨x12, "22", some 21⟩, [], true⟩,
    ⟨⟨x12, "23", some 22⟩, [], true⟩,
    ⟨⟨x12, "24", some 23⟩, [], true⟩,
    ⟨⟨x12, "25", some 24⟩, [], true⟩,
    ⟨⟨x12, "26", some 25⟩, [], true⟩,
    ⟨⟨x12, "27", some 26⟩, [], true⟩,
    ⟨⟨x12, "28", some 27⟩, [], true⟩,
    ⟨⟨x12, "29", some 28⟩, [], true⟩,
    ⟨⟨x12, "30", some 29⟩, [], true⟩,
    ⟨⟨x12, "31", some 30⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30]⟩

noncomputable def c_s538_210 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.permission, "condemnor", "condemn lands for public park purposes", [], [], "", "", "streams under ORS 538.200", [], ""⟩,
        ⟨.exemption, "vested or riparian rights", "not affected by ORS 538.200", [], [], "", "", "streams under ORS 538.200", [], ""⟩,
        ⟨.permission, "condemnor", "condemn lands for salmon fish culture", [], [], "", "", "streams under ORS 538.200", [], ""⟩,
        ⟨.power, "State Fish and Wildlife Commission", "appropriate waters for fish culture work", [], [], "", "", "streams under ORS 538.200", [], ""⟩,
        ⟨.permission, "appropriator", "appropriate waters for irrigation purposes", [], ["Herman Creek", "above the falls"], "", "", "between railroad tracks and river", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s538_220 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.effect, "waters of Mill and Barr Creeks", "withdrawn from appropriation or condemnation", [], ["domestic purposes", "fish protection"], "", "", "", [], ""⟩,
        ⟨.prohibition, "any person", "divert or interrupt Mill and Barr waters", [], ["domestic purposes", "fish protection"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x14, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x14, "2", some 3⟩, [⟨.permission, "hydroelectric developer", "appropriate Mill Creek waters up to 1MW", ["2/a", "2/b", "2/c"], [], "", "up to 1 megawatt", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2/a", some 4⟩, [], true⟩,
    ⟨⟨x14, "2/b", some 5⟩, [], true⟩,
    ⟨⟨x14, "2/c", some 6⟩, [], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6]⟩

noncomputable def c_s538_230 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "", none⟩, [⟨.exemption, "vested water rights", "not affected by ORS 538.220", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "condemnor", "condemn lands for public park purposes", [], [], "", "", "Mill and Barr Creeks", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s538_251 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.effect, "specified Columbia River tributaries", "withdrawn from appropriation", [], ["fish protection", "1", "2", "4/a-4/e"], "", "", "", [], ""⟩,
        ⟨.prohibition, "any person", "divert or interrupt specified tributaries", [], ["fish protection", "1", "2", "4/a-4/e"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "1", some 0⟩, [⟨.exemption, "hydroelectric generator", "appropriate Fall Creek waters in Columbia County", ["DFW fish conservation recommendations followed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.exemption, "hydroelectric generator", "appropriate South Fork Klaskanine unnamed tributary", ["under 100 hp", "existing fish project"], [], "", "< 100 horsepower", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [], true⟩,
    ⟨⟨x16, "4", some 3⟩, [], true⟩,
    ⟨⟨x16, "4/a", some 4⟩, [], true⟩,
    ⟨⟨x16, "4/b", some 5⟩, [], true⟩,
    ⟨⟨x16, "4/c", some 6⟩, [], true⟩,
    ⟨⟨x16, "4/d", some 7⟩, [⟨.permission, "appropriator", "appropriate and store Sandy River tributaries", [], [], "December 1 to June 1", "", "", [], ""⟩,
        ⟨.permission, "storer", "use stored water at any time", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "4/e", some 8⟩, [], true⟩,
    ⟨⟨x16, "5", some 9⟩, [], true⟩,
    ⟨⟨x16, "6", some 10⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s538_260 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.exemption, "existing water rights", "not affected by ORS 538.251", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "appropriator", "appropriate water for specified permitted purposes", [], [], "", "", "ORS 538.251 waters", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s538_270 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.effect, "Rogue River main channel waters", "withdrawn from appropriation", [], ["existing rights", "specified permitted uses"], "", "", "Jackson County to Pacific Ocean", [], ""⟩,
        ⟨.permission, "appropriator", "appropriate waters for specified permitted purposes", [], [], "", "", "Rogue River main channel", [], ""⟩,
        ⟨.permission, "appropriator", "appropriate and divert tributary waters", [], [], "", "", "Rogue River tributaries", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s538_280 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.effect, "McNulty Creek waters", "withdrawn from appropriation", [], ["storage in qualifying reservoirs"], "", "", "Columbia County", [], ""⟩,
        ⟨.permission, "appropriator", "store McNulty Creek waters in reservoirs", [], [], "November 1 to March 31", "", "outside prohibited lower channel", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s538_290 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.exemption, "existing McNulty Creek water rights", "not affected by ORS 538.280", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s538_300 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.effect, "unappropriated Milton Creek waters", "withdrawn from appropriation", [], ["domestic use", "storage Nov 1-Apr 30"], "", "", "", [], ""⟩,
        ⟨.exemption, "existing water rights", "not impaired by this section", [], [], "", "", "Milton Creek", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s538_410 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.effect, "pre-1909 municipal water supply rights", "confirmed and unimpaired by Water Rights Act", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Water Resources Commission", "reject or condition applications impairing municipal supply", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "municipal corporations", "furnish statement of municipal water supply", [], [], "on request of Commission", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s538_420 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.right, "City of Portland", "exclusive right to Bull Run/Little Sandy", [], ["vested rights on Feb 24 1909"], "", "", "", [], ""⟩,
        ⟨.exemption, "pre-1909 vested rights", "not impaired by Water Rights Act", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.exemption, "Bull Run Creek or River", "ORS 541.010 to 541.080 do not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s538_430 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.right, "City of Medford", "exclusive right to Big Butte Creek waters", [], ["water rights on May 29 1925"], "", "", "", [], ""⟩,
        ⟨.permission, "City of Medford and representatives", "appropriate Big Butte Creek waters", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "any person", "appropriate waters except for Medford's benefit", [], [], "", "", "", [], ""⟩,
        ⟨.permission, "City of Medford", "divert and convey waters from watershed", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "Big Butte Creek waters", "withdrawn from future appropriation", [], ["benefit of Medford", "district diversion"], "", "", "", [], ""⟩,
        ⟨.power, "Eagle Point Irrigation District", "establish additional diversion point below 1953 point", [], [], "", "up to 100 cfs", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.right, "Eagle Point Irrigation District", "appropriate up to 100 cfs", ["at least 10 cfs passes diversion"], [], "", "up to 100 cfs; >= 10 cfs", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/a", some 2⟩, [⟨.power, "Eagle Point Irrigation District", "contract and act for electric generation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2/b", some 3⟩, [⟨.power, "Eagle Point Irrigation District", "arrange for use sale or distribution of electricity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 4⟩, [⟨.exemption, "Eagle Point Irrigation District", "not deemed public utility under ORS 757.005", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "4", some 5⟩, [⟨.exemption, "hydroelectric developer", "appropriate Clark Creek waters up to 2MW", ["constructed and operated per DFW recommendations"], [], "", "up to 2 megawatts", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s538_440 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.permission, "City of Bend", "take up to 11 cfs Tumalo Creek", ["acquired 11 cfs Deschutes River right"], [], "", "up to 11 cfs", "", [], ""⟩,
        ⟨.power, "City of Bend", "change place of use and diversion point", ["exchange waters appurtenant to different point"], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s538_450 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.right, "City of Pendleton and water commission", "exclusive right to north fork Umatilla", [], ["rights existing on March 8 1941"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.permission, "City of Pendleton and representatives", "appropriate north fork Umatilla waters", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [⟨.prohibition, "any person", "appropriate north fork Umatilla waters", [], ["provided in this section"], "", "", "", [], ""⟩,
        ⟨.permission, "City of Pendleton", "divert and convey waters from watershed", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "north fork Umatilla waters", "withdrawn from future appropriation", [], ["benefit of City of Pendleton"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4", some 3⟩, [⟨.power, "City of Pendleton", "exercise diversion at main stem Umatilla", [], [], "", "", "not below westerly city limit", [], ""⟩], true⟩,
    ⟨⟨x26, "5", some 4⟩, [⟨.duty, "City of Pendleton", "submit notice of intent to department", [], [], "prior to exercising right", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "5/a", some 5⟩, [], true⟩,
    ⟨⟨x26, "5/b", some 6⟩, [], true⟩,
    ⟨⟨x26, "5/c", some 7⟩, [], true⟩,
    ⟨⟨x26, "5/d", some 8⟩, [], true⟩,
    ⟨⟨x26, "5/e", some 9⟩, [], true⟩,
    ⟨⟨x26, "5/f", some 10⟩, [], true⟩,
    ⟨⟨x26, "5/g", some 11⟩, [], true⟩,
    ⟨⟨x26, "5/h", some 12⟩, [], true⟩,
    ⟨⟨x26, "6", some 13⟩, [⟨.duty, "City of Pendleton", "hold public meeting in water basin", [], [], "prior to submitting notice of intent", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "7", some 14⟩, [⟨.duty, "Water Resources Department", "publish notice of submission of notice", [], [], "within 14 days after receiving notice", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "8", some 15⟩, [⟨.duty, "City of Pendleton", "exercise right consistent with tribal agreement", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "City of Pendleton", "reduce streamflows below 2002 in-stream rights", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def all : List Coverage := [c_s538_010, c_s538_020, c_s538_110, c_s538_120, c_s538_125, c_s538_130, c_s538_140, c_s538_150, c_s538_160, c_s538_170, c_s538_180, c_s538_190, c_s538_200, c_s538_210, c_s538_220, c_s538_230, c_s538_251, c_s538_260, c_s538_270, c_s538_280, c_s538_290, c_s538_300, c_s538_410, c_s538_420, c_s538_430, c_s538_440, c_s538_450]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s538_010, c_s538_020, c_s538_110, c_s538_120, c_s538_125, c_s538_130, c_s538_140, c_s538_150, c_s538_160, c_s538_170, c_s538_180, c_s538_190, c_s538_200, c_s538_210, c_s538_220, c_s538_230, c_s538_251, c_s538_260, c_s538_270, c_s538_280, c_s538_290, c_s538_300, c_s538_410, c_s538_420, c_s538_430, c_s538_440, c_s538_450].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T538.N0
