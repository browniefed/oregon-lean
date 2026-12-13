import UsLaw.Kernel.Norm
import States.OR.Code.T187.S0

namespace States.OR.Rules.Code.T187.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T187.«s187.010»
noncomputable abbrev x1 : Sec := States.OR.Code.T187.«s187.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T187.«s187.110»
noncomputable abbrev x3 : Sec := States.OR.Code.T187.«s187.200»
noncomputable abbrev x4 : Sec := States.OR.Code.T187.«s187.203»
noncomputable abbrev x5 : Sec := States.OR.Code.T187.«s187.206»
noncomputable abbrev x6 : Sec := States.OR.Code.T187.«s187.210»
noncomputable abbrev x7 : Sec := States.OR.Code.T187.«s187.212»
noncomputable abbrev x8 : Sec := States.OR.Code.T187.«s187.215»
noncomputable abbrev x9 : Sec := States.OR.Code.T187.«s187.218»
noncomputable abbrev x10 : Sec := States.OR.Code.T187.«s187.220»
noncomputable abbrev x11 : Sec := States.OR.Code.T187.«s187.222»
noncomputable abbrev x12 : Sec := States.OR.Code.T187.«s187.225»
noncomputable abbrev x13 : Sec := States.OR.Code.T187.«s187.228»
noncomputable abbrev x14 : Sec := States.OR.Code.T187.«s187.230»
noncomputable abbrev x15 : Sec := States.OR.Code.T187.«s187.233»
noncomputable abbrev x16 : Sec := States.OR.Code.T187.«s187.236»
noncomputable abbrev x17 : Sec := States.OR.Code.T187.«s187.239»
noncomputable abbrev x18 : Sec := States.OR.Code.T187.«s187.240»
noncomputable abbrev x19 : Sec := States.OR.Code.T187.«s187.242»
noncomputable abbrev x20 : Sec := States.OR.Code.T187.«s187.244»
noncomputable abbrev x21 : Sec := States.OR.Code.T187.«s187.245»
noncomputable abbrev x22 : Sec := States.OR.Code.T187.«s187.247»
noncomputable abbrev x23 : Sec := States.OR.Code.T187.«s187.248»
noncomputable abbrev x24 : Sec := States.OR.Code.T187.«s187.251»
noncomputable abbrev x25 : Sec := States.OR.Code.T187.«s187.254»
noncomputable abbrev x26 : Sec := States.OR.Code.T187.«s187.257»
noncomputable abbrev x27 : Sec := States.OR.Code.T187.«s187.260»
noncomputable abbrev x28 : Sec := States.OR.Code.T187.«s187.263»
noncomputable abbrev x29 : Sec := States.OR.Code.T187.«s187.266»
noncomputable abbrev x30 : Sec := States.OR.Code.T187.«s187.267»
noncomputable abbrev x31 : Sec := States.OR.Code.T187.«s187.269»
noncomputable abbrev x32 : Sec := States.OR.Code.T187.«s187.272»
noncomputable abbrev x33 : Sec := States.OR.Code.T187.«s187.275»
noncomputable abbrev x34 : Sec := States.OR.Code.T187.«s187.278»
noncomputable abbrev x35 : Sec := States.OR.Code.T187.«s187.281»
noncomputable abbrev x36 : Sec := States.OR.Code.T187.«s187.284»
noncomputable abbrev x37 : Sec := States.OR.Code.T187.«s187.287»
noncomputable abbrev x38 : Sec := States.OR.Code.T187.«s187.290»
noncomputable abbrev x39 : Sec := States.OR.Code.T187.«s187.293»
noncomputable abbrev x40 : Sec := States.OR.Code.T187.«s187.296»
noncomputable abbrev x41 : Sec := States.OR.Code.T187.«s187.299»
noncomputable abbrev x42 : Sec := States.OR.Code.T187.«s187.302»
noncomputable abbrev x43 : Sec := States.OR.Code.T187.«s187.305»
noncomputable abbrev x44 : Sec := States.OR.Code.T187.«s187.308»
noncomputable abbrev x45 : Sec := States.OR.Code.T187.«s187.311»
noncomputable abbrev x46 : Sec := States.OR.Code.T187.«s187.314»
noncomputable abbrev x47 : Sec := States.OR.Code.T187.«s187.317»
noncomputable abbrev x48 : Sec := States.OR.Code.T187.«s187.320»
noncomputable abbrev x49 : Sec := States.OR.Code.T187.«s187.323»

noncomputable def c_s187_010 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [⟨.effect, "each Sunday", "legal holiday", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [⟨.effect, "New Year's Day", "legal holiday", [], [], "January 1", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/c", some 3⟩, [⟨.effect, "Martin Luther King, Jr.'s Birthday", "legal holiday", [], [], "third Monday in January", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/d", some 4⟩, [⟨.effect, "Presidents Day", "legal holiday", [], [], "third Monday in February", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/e", some 5⟩, [⟨.effect, "Memorial Day", "legal holiday", [], [], "last Monday in May", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/f", some 6⟩, [⟨.effect, "Juneteenth", "legal holiday", [], [], "June 19", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/g", some 7⟩, [⟨.effect, "Independence Day", "legal holiday", [], [], "July 4", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/h", some 8⟩, [⟨.effect, "Labor Day", "legal holiday", [], [], "first Monday in September", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/i", some 9⟩, [⟨.effect, "Veterans Day", "legal holiday", [], [], "November 11", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/j", some 10⟩, [⟨.effect, "Thanksgiving Day", "legal holiday", [], [], "fourth Thursday in November", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/k", some 11⟩, [⟨.effect, "Christmas Day", "legal holiday", [], [], "December 25", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 12⟩, [⟨.effect, "succeeding Monday", "legal holiday", ["holiday falls on Sunday"], [], "", "", "", [], ""⟩,
        ⟨.effect, "preceding Friday", "legal holiday", ["holiday falls on Saturday"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 13⟩, [⟨.permission, "any person", "perform required act on next business day", ["act due on legal holiday"], [], "", "", "", [], ""⟩,
        ⟨.effect, "delay to next business day", "causes no liability or loss of rights", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "4", some 14⟩, [⟨.purpose, "Legislative Assembly", "not limit or affect collective bargaining", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14]⟩

noncomputable def c_s187_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [], true⟩,
    ⟨⟨x1, "1", some 0⟩, [⟨.effect, "day appointed by Governor", "legal holiday", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "2", some 1⟩, [⟨.effect, "Presidential observance day", "legal holiday", ["Governor also appoints as holiday"], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s187_110 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.effect, "standard of time", "US standard of time under 15 USC 261", [], ["advanced one hour from March to November"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.prohibition, "state department and political subdivisions", "employ or enact other time standard", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s187_200 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [⟨.effect, "first full week in June", "known as Garden Week", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s187_203 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [⟨.effect, "May of each year", "designated as Cystic Fibrosis Awareness Month", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s187_206 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "", none⟩, [⟨.effect, "March 28 of each year", "designated as Minoru Yasui Day", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s187_210 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1/a", some 1⟩, [⟨.effect, "May of each year", "known as Asian American Heritage Month", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [⟨.definition, "Asian American", "meaning given in ORS 185.620", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 3⟩, [⟨.duty, "Governor", "issue proclamation celebrating Asian Americans", [], [], "annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/a", some 5⟩, [⟨.purpose, "State Board of Education", "encouraged to adopt curriculum on Asian Americans", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/b", some 6⟩, [⟨.permission, "school districts", "designate time for Asian American instruction", [], [], "Asian American Heritage Month", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 5, some 6]⟩

noncomputable def c_s187_212 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "", none⟩, [⟨.effect, "third Saturday in March", "designated as Cherry Blossom Day in Salem", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s187_215 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "", none⟩, [⟨.effect, "January 13 of each year", "known as Korean American Day", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Governor", "issue annual proclamation for Korean American Day", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s187_218 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "", none⟩, [⟨.effect, "first Saturday in June", "designated as Oregon Outdoor Recreation Day", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s187_220 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "1", some 0⟩, [⟨.duty, "public body", "display POW/MIA flag on specified days", [], [], "", "", "principal building", [], ""⟩], true⟩,
    ⟨⟨x10, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x10, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x10, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x10, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x10, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x10, "1/f", some 6⟩, [], true⟩,
    ⟨⟨x10, "2", some 7⟩, [⟨.duty, "Oregon Department of Administrative Services", "provide POW/MIA flag to public body", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x10, "3", some 8⟩, [⟨.definition, "public body", "the state, a county and a city", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s187_222 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.effect, "third Friday in September", "designated as Oregon POW/MIA Recognition Day", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s187_225 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "", none⟩, [⟨.effect, "January 29 of every year", "designated as Thomas Paine Day", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s187_228 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.effect, "May of each year", "designated as Williams Syndrome Awareness Month", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s187_230 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "", none⟩, [⟨.effect, "February 9 of each year", "known as Ewing Young Day", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s187_233 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.effect, "May of each year", "designated as Maternal Mental Health Awareness Month", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [], true⟩,
    ⟨⟨x15, "2/a", some 2⟩, [⟨.purpose, "designation", "encourage Early Childhood Council on perinatal health", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2/b", some 3⟩, [⟨.purpose, "designation", "encourage perinatal care network collaboration", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s187_236 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "", none⟩, [⟨.effect, "March 30 of every year", "designated as Welcome Home Vietnam Veterans Day", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s187_239 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "", none⟩, [⟨.effect, "May of each year", "known as Lupus Awareness Month", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s187_240 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "", none⟩, [⟨.effect, "fourth Saturday of November", "designated as Holodomor Remembrance Day", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s187_242 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "", none⟩, [⟨.effect, "June 25 of every year", "designated as Korean War Veterans Honor Day", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s187_244 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "", none⟩, [⟨.right, "Oregonians", "pause for 21 seconds at noon", [], [], "21st day of each month", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s187_245 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [⟨.effect, "February 24 of each year", "designated as Edward Dickinson Baker Day", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s187_247 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "", none⟩, [⟨.effect, "August 7 of each year", "designated as Oregon Purple Heart Recognition Day", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s187_248 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "", none⟩, [⟨.effect, "September 27 of each year", "declared as First Responder Appreciation Day", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s187_251 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "", none⟩, [⟨.effect, "August 9 of each year", "designated as Boring and Dull Day", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s187_254 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "", none⟩, [⟨.effect, "November of each year", "known as Chronic Obstructive Pulmonary Disease Awareness Month", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s187_257 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "", none⟩, [⟨.effect, "March of each year", "designated as Multiple System Atrophy Awareness Month", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s187_260 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "", none⟩, [⟨.effect, "second Sunday in August", "designated as Spirit of ‘45 Day", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s187_263 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "", none⟩, [⟨.effect, "March 22 of each year", "known as Tom McCall Day", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s187_266 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.effect, "April 14 of each year", "designated as Honorary Artists of Oregon Day", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s187_267 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.effect, "August 4 of each year", "designated as Bracero Program Day", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s187_269 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.effect, "third week in April", "designated as Independent Media Week", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s187_272 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.effect, "March 10 of each year", "known as “Mighty Oregon” Day", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s187_275 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [⟨.purpose, "all Oregonians", "observe Oregon Oyster Week", [], [], "fourth week in April", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s187_278 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [⟨.purpose, "state of Oregon", "commemorate Oregon Statehood Day", [], [], "February 14 annually", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s187_281 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [⟨.purpose, "state of Oregon", "observe Organ, Eye and Tissue Donor Week", [], [], "second week of April", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s187_284 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "1", some 0⟩, [], true⟩,
    ⟨⟨x36, "1/a", some 1⟩, [⟨.purpose, "state of Oregon", "observe Post-Traumatic Stress Injury Day", [], [], "June 27 annually", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "1/b", some 2⟩, [⟨.purpose, "state of Oregon", "observe Post-Traumatic Stress Injury Month", [], [], "month of June", "", "", [], ""⟩], true⟩,
    ⟨⟨x36, "2", some 3⟩, [⟨.purpose, "OHA, ODVA, OMD", "educate victims and public on PTSI", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s187_287 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "", none⟩, [⟨.purpose, "state of Oregon", "observe ALS Awareness Month", [], [], "May of each year", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s187_290 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "", none⟩, [⟨.purpose, "state of Oregon", "observe PANDAS/PANS Awareness Day", [], [], "October 9 of each year", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s187_293 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "", none⟩, [⟨.purpose, "state of Oregon", "observe Crater Lake National Park Day", [], [], "May 22 of each year", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s187_296 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "", none⟩, [⟨.purpose, "state of Oregon", "observe Indigenous Peoples' Day", [], [], "second Monday in October", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s187_299 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "", none⟩, [⟨.purpose, "state of Oregon", "observe Arab-American Heritage Month", [], [], "April of each year", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s187_302 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "", none⟩, [⟨.purpose, "state of Oregon", "observe Hypertrophic Cardiomyopathy Awareness Day", [], [], "fourth Wednesday in February", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s187_305 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "", none⟩, [⟨.purpose, "state of Oregon", "observe Oregon Farmer and Rancher Day", [], [], "third Tuesday of March", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s187_308 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "", none⟩, [⟨.purpose, "state of Oregon", "observe Oregon Adoption Day", [], [], "August 25 of each year", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s187_311 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "", none⟩, [⟨.purpose, "state of Oregon", "observe Oregon Youth Suicide Awareness Day", [], [], "October 9 of each year", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s187_314 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "", none⟩, [⟨.purpose, "state of Oregon", "observe Ruby Bridges Walk to School Day", [], [], "November 14 of each year", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s187_317 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "", none⟩, [⟨.purpose, "state of Oregon", "observe Oregon Native Plant Appreciation Month", [], [], "month of April", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s187_320 : Coverage :=
  ⟨x48, [
    ⟨⟨x48, "", none⟩, [⟨.purpose, "state of Oregon", "observe Oregon Truffle Month", [], [], "February of each year", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s187_323 : Coverage :=
  ⟨x49, [
    ⟨⟨x49, "", none⟩, [⟨.purpose, "state of Oregon", "observe Nowruz Day", [], [], "March 21 of each year", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def all : List Coverage := [c_s187_010, c_s187_020, c_s187_110, c_s187_200, c_s187_203, c_s187_206, c_s187_210, c_s187_212, c_s187_215, c_s187_218, c_s187_220, c_s187_222, c_s187_225, c_s187_228, c_s187_230, c_s187_233, c_s187_236, c_s187_239, c_s187_240, c_s187_242, c_s187_244, c_s187_245, c_s187_247, c_s187_248, c_s187_251, c_s187_254, c_s187_257, c_s187_260, c_s187_263, c_s187_266, c_s187_267, c_s187_269, c_s187_272, c_s187_275, c_s187_278, c_s187_281, c_s187_284, c_s187_287, c_s187_290, c_s187_293, c_s187_296, c_s187_299, c_s187_302, c_s187_305, c_s187_308, c_s187_311, c_s187_314, c_s187_317, c_s187_320, c_s187_323]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s187_010, c_s187_020, c_s187_110, c_s187_200, c_s187_203, c_s187_206, c_s187_210, c_s187_212, c_s187_215, c_s187_218, c_s187_220, c_s187_222, c_s187_225, c_s187_228, c_s187_230, c_s187_233, c_s187_236, c_s187_239, c_s187_240, c_s187_242, c_s187_244, c_s187_245, c_s187_247, c_s187_248, c_s187_251, c_s187_254, c_s187_257, c_s187_260, c_s187_263, c_s187_266, c_s187_267, c_s187_269, c_s187_272, c_s187_275, c_s187_278, c_s187_281, c_s187_284, c_s187_287, c_s187_290, c_s187_293, c_s187_296, c_s187_299, c_s187_302, c_s187_305, c_s187_308, c_s187_311, c_s187_314, c_s187_317, c_s187_320, c_s187_323].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T187.N0
