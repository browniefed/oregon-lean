import UsLaw.Kernel.Norm
import States.OR.Code.T166.S0

namespace States.OR.Rules.Code.T166.N1
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T166.«s166.649»
noncomputable abbrev x1 : Sec := States.OR.Code.T166.«s166.651»
noncomputable abbrev x2 : Sec := States.OR.Code.T166.«s166.660»
noncomputable abbrev x3 : Sec := States.OR.Code.T166.«s166.663»
noncomputable abbrev x4 : Sec := States.OR.Code.T166.«s166.715»
noncomputable abbrev x5 : Sec := States.OR.Code.T166.«s166.720»
noncomputable abbrev x6 : Sec := States.OR.Code.T166.«s166.725»
noncomputable abbrev x7 : Sec := States.OR.Code.T166.«s166.730»
noncomputable abbrev x8 : Sec := States.OR.Code.T166.«s166.735»

noncomputable def c_s166_649 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.effect, "throwing object off overpass second degree", "negligently throwing damaging object off overpass", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x0, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x0, "2", some 3⟩, [⟨.penalty, "violator", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "3", some 4⟩, [⟨.definition, "overpass", "structure carrying roadway or pathway over roadway", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s166_651 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "1", some 0⟩, [⟨.effect, "throwing object off overpass first degree", "recklessly throwing damaging object off overpass", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x1, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x1, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x1, "2", some 3⟩, [⟨.penalty, "violator", "Class C felony", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3]⟩

noncomputable def c_s166_660 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [], true⟩,
    ⟨⟨x2, "1/a", some 1⟩, [⟨.effect, "unlawful paramilitary activity", "demonstrating weapons or techniques for civil disorder", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "1/b", some 2⟩, [⟨.effect, "unlawful paramilitary activity", "assembling to train with weapons for disorder", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/a", some 4⟩, [⟨.exemption, "law enforcement officer", "acts in lawful performance of official duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2/b", some 5⟩, [⟨.exemption, "sports, training, self-defense, or recreational activities", "activity without conspiracy or intent for disorder", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 6⟩, [⟨.penalty, "violator", "Class C felony", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 7⟩, [], true⟩,
    ⟨⟨x2, "4/a", some 8⟩, [⟨.definition, "Civil disorder", "acts of physical violence by three+ persons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/b", some 9⟩, [⟨.definition, "Firearm", "meaning given in ORS 166.210", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/c", some 10⟩, [⟨.definition, "Explosive", "gas and heat releasing compound; excludes fireworks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4/d", some 11⟩, [⟨.definition, "Law enforcement officer", "police officer, military reserve, militia, armed forces", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11]⟩

noncomputable def c_s166_663 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "1", some 0⟩, [⟨.prohibition, "person", "cast vehicle artificial light possessing firearm/bow", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 1⟩, [], true⟩,
    ⟨⟨x3, "2/a", some 2⟩, [⟨.exemption, "motor vehicle operator", "headlights operated on road in usual manner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/b", some 3⟩, [⟨.exemption, "person", "weapon disassembled, stored, or in motor trunk", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/c", some 4⟩, [⟨.exemption, "person", "ammunition or arrows stored separate from weapon", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/d", some 5⟩, [⟨.exemption, "person", "artificial light cast on owned/occupied land", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/e", some 6⟩, [⟨.exemption, "person", "artificial light on agreed public land", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/f", some 7⟩, [⟨.exemption, "peace officer or government employee", "engaged in performance of official duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/g", some 8⟩, [⟨.exemption, "concealed handgun licensee", "casting artificial light from vehicle", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2/h", some 9⟩, [⟨.exemption, "honorably retired law enforcement officer", "casting artificial light; eligible for CHL", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 10⟩, [⟨.power, "peace officer", "issue citation for unlawful light casting", ["in officer presence or on probable cause"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 11⟩, [⟨.penalty, "violator", "Class B violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 12⟩, [⟨.definition, "peace officer", "meaning given in ORS 161.015", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s166_715 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "", none⟩, [], true⟩,
    ⟨⟨x4, "1", some 0⟩, [⟨.definition, "documentary material", "specified books, records, writings or tangible items", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.definition, "enterprise", "legal entities, unions, groups associated in fact", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "3", some 2⟩, [⟨.definition, "investigative agency", "Department of Justice or any district attorney", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "4", some 3⟩, [⟨.definition, "pattern of racketeering activity", "at least two interrelated racketeering incidents", [], ["prosecution resulted in acquittal", "juvenile finding of no jurisdiction"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "5", some 4⟩, [⟨.definition, "person", "individual or entity holding property interests", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6", some 5⟩, [], true⟩,
    ⟨⟨x4, "6/a", some 6⟩, [], true⟩,
    ⟨⟨x4, "6/a/A", some 7⟩, [⟨.definition, "racketeering activity", "crimes under ORS securities laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/B", some 8⟩, [⟨.definition, "racketeering activity", "crimes under ORS bribery and perjury laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/C", some 9⟩, [⟨.definition, "racketeering activity", "crimes obstructing governmental administration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/D", some 10⟩, [⟨.definition, "racketeering activity", "crimes under ORS abuse of office", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/E", some 11⟩, [⟨.definition, "racketeering activity", "crimes interfering with legislative operation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/F", some 12⟩, [⟨.definition, "racketeering activity", "crimes under ORS criminal homicide laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/G", some 13⟩, [⟨.definition, "racketeering activity", "crimes under assault and related laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/H", some 14⟩, [⟨.definition, "racketeering activity", "crimes under ORS kidnapping laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/I", some 15⟩, [⟨.definition, "racketeering activity", "crimes under ORS coercion law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/J", some 16⟩, [⟨.definition, "racketeering activity", "crimes regarding sexual conduct of children", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/K", some 17⟩, [⟨.definition, "racketeering activity", "crimes regarding theft, burglary and trespass", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/L", some 18⟩, [⟨.definition, "racketeering activity", "crimes under ORS arson laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/M", some 19⟩, [⟨.definition, "racketeering activity", "crimes under ORS criminal mischief laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/N", some 20⟩, [⟨.definition, "racketeering activity", "crimes under ORS robbery laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/O", some 21⟩, [⟨.definition, "racketeering activity", "crimes regarding unlawful recording or labeling", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/P", some 22⟩, [⟨.definition, "racketeering activity", "crimes under ORS forgery laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/Q", some 23⟩, [⟨.definition, "racketeering activity", "business and commercial crime offenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/R", some 24⟩, [⟨.definition, "racketeering activity", "crimes under ORS communication crime laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/S", some 25⟩, [⟨.definition, "racketeering activity", "crimes regarding firearms and weapons", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/T", some 26⟩, [⟨.definition, "racketeering activity", "specified prostitution, gambling, animal fighting crimes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/U", some 27⟩, [⟨.definition, "racketeering activity", "crimes relating to legislative witnesses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/V", some 28⟩, [⟨.definition, "racketeering activity", "crimes under ORS election offenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/W", some 29⟩, [⟨.definition, "racketeering activity", "crimes relating to income tax", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/X", some 30⟩, [⟨.definition, "racketeering activity", "crimes regarding cigarette and tobacco taxes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/Y", some 31⟩, [⟨.definition, "racketeering activity", "crimes regarding public or medical assistance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/Z", some 32⟩, [⟨.definition, "racketeering activity", "crimes relating to racing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/AA", some 33⟩, [⟨.definition, "racketeering activity", "crimes regarding unarmed combat sports", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/BB", some 34⟩, [⟨.definition, "racketeering activity", "crimes relating to alcoholic liquor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/CC", some 35⟩, [⟨.definition, "racketeering activity", "crimes relating to marijuana items", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/DD", some 36⟩, [⟨.definition, "racketeering activity", "crimes relating to controlled substances", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/EE", some 37⟩, [⟨.definition, "racketeering activity", "crimes relating to explosives", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/FF", some 38⟩, [⟨.definition, "racketeering activity", "crimes relating to motor vehicles", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/GG", some 39⟩, [⟨.definition, "racketeering activity", "crimes relating to labor contractors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/HH", some 40⟩, [⟨.definition, "racketeering activity", "crimes relating to banking law administration", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/II", some 41⟩, [⟨.definition, "racketeering activity", "crimes relating to branch banking", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/JJ", some 42⟩, [⟨.definition, "racketeering activity", "crimes relating to mutual savings banks", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/KK", some 43⟩, [⟨.definition, "racketeering activity", "crimes relating to credit unions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/LL", some 44⟩, [⟨.definition, "racketeering activity", "crimes relating to pawnbrokers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/MM", some 45⟩, [⟨.definition, "racketeering activity", "crimes relating to destructive devices", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/NN", some 46⟩, [⟨.definition, "racketeering activity", "crimes under ORS 165.074", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/OO", some 47⟩, [⟨.definition, "racketeering activity", "crimes regarding mortgage bankers and brokers", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/PP", some 48⟩, [⟨.definition, "racketeering activity", "crimes relating to wildlife", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/QQ", some 49⟩, [⟨.definition, "racketeering activity", "crimes relating to sexual offenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/RR", some 50⟩, [⟨.definition, "racketeering activity", "crimes relating to riot", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/SS", some 51⟩, [⟨.definition, "racketeering activity", "crimes relating to bias crimes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/TT", some 52⟩, [⟨.definition, "racketeering activity", "crimes relating to real estate escrow", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/UU", some 53⟩, [⟨.definition, "racketeering activity", "crimes relating to outfitters and guides", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/VV", some 54⟩, [⟨.definition, "racketeering activity", "making false claim for healthcare payment", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/WW", some 55⟩, [⟨.definition, "racketeering activity", "crimes under public investment fraud", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/WW/XX", some 56⟩, [⟨.definition, "racketeering activity", "crimes under ORS 164.170 or 164.172", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/YY", some 57⟩, [⟨.definition, "racketeering activity", "crimes relating to trademark counterfeiting", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/a/ZZ", some 58⟩, [⟨.definition, "racketeering activity", "crimes under specified animal and human trafficking statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "6/b", some 59⟩, [⟨.definition, "racketeering activity", "racketeering activity under specified federal laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "7", some 60⟩, [], true⟩,
    ⟨⟨x4, "7/a", some 61⟩, [], true⟩,
    ⟨⟨x4, "7/a/A", some 62⟩, [⟨.definition, "unlawful debt", "debt unenforceable under racing laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "7/a/B", some 63⟩, [⟨.definition, "unlawful debt", "debt unenforceable under gambling laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "7/a/C", some 64⟩, [⟨.definition, "unlawful debt", "debt unenforceable under usury laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "7/b", some 65⟩, [⟨.definition, "unlawful debt", "debt from unlawful gambling or usurious lending", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "8", some 66⟩, [⟨.effect, "statute reference", "extends to and includes subsequent statutory amendments", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 33, some 34, some 35, some 36, some 37, some 38, some 39, some 40, some 41, some 42, some 43, some 44, some 45, some 46, some 47, some 48, some 49, some 50, some 51, some 52, some 53, some 54, some 55, some 56, some 57, some 58, some 59, some 60, some 61, some 62, some 63, some 64, some 65, some 66]⟩

noncomputable def c_s166_720 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [⟨.prohibition, "person receiving racketeering proceeds", "use or invest proceeds in property or enterprise", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 1⟩, [⟨.prohibition, "any person", "acquire or maintain interest via racketeering or unlawful debt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 2⟩, [⟨.prohibition, "person associated with enterprise", "conduct enterprise through racketeering or unlawful debt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 3⟩, [⟨.prohibition, "any person", "conspire or endeavor to violate subsections 1-3", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/a", some 5⟩, [⟨.penalty, "convicted violator", "Class A felony", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/b", some 6⟩, [⟨.penalty, "convicted violator", "fine up to three times gross gain or loss", ["derived value or caused loss"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/c", some 7⟩, [⟨.duty, "court", "hold hearing to determine authorized fine", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/d", some 8⟩, [], true⟩,
    ⟨⟨x5, "5/d/A", some 9⟩, [⟨.definition, "pecuniary value", "money, instruments, commercial interest or economic advantage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5/d/B", some 10⟩, [⟨.definition, "pecuniary value", "other property or service exceeding $100", [], [], "", ">$100", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6", some 11⟩, [], true⟩,
    ⟨⟨x5, "6/a", some 12⟩, [⟨.procedure, "pleader", "allege acts of each incident in ordinary language", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6/b", some 13⟩, [⟨.procedure, "pleader", "allege relation of incident to designated date", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6/c", some 14⟩, [⟨.procedure, "pleader", "designate interrelated distinguishing characteristics of incidents", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6/d", some 15⟩, [⟨.procedure, "pleader", "allege incidents were not isolated", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s166_725 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "1", some 0⟩, [⟨.power, "circuit court", "enjoin racketeering violations by orders and judgments", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/a", some 1⟩, [⟨.power, "circuit court", "order defendant divestiture of interest", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/b", some 2⟩, [⟨.power, "circuit court", "impose reasonable restrictions on future activities", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/c", some 3⟩, [⟨.power, "circuit court", "order dissolution or reorganization of enterprise", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/d", some 4⟩, [⟨.power, "circuit court", "order suspension or revocation of license or permit", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "1/e", some 5⟩, [⟨.power, "circuit court", "order corporate charter forfeiture or certificate revocation", ["management authorized or engaged in violation"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 6⟩, [⟨.effect, "racketeering property", "subject to civil forfeiture to state", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "state", "dispose of forfeited property as commercially feasible", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "untransferable property", "expires", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/a/A", some 8⟩, [⟨.procedure, "state", "deposit net forfeited moneys into Common School Fund", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/a/B", some 9⟩, [⟨.definition, "clear proceeds", "forfeiture proceeds less maintenance, sale costs, reimbursement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2/b", some 10⟩, [⟨.procedure, "state", "deposit DOJ cost reimbursements in Criminal Justice Revolving Account", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 11⟩, [⟨.power, "police officer", "seize forfeitable property upon court process", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/a", some 12⟩, [⟨.power, "police officer", "seize without process incident to arrest search inspection", ["incident to arrest, search, inspection"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3/b", some 13⟩, [⟨.power, "police officer", "seize without process if subject to prior forfeiture judgment", ["prior judgment in state's favor"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 14⟩, [⟨.duty, "investigative agency or state", "promptly institute forfeiture proceeding", ["property seized under subsection 3"], [], "", "", "", [], ""⟩,
        ⟨.effect, "seized property", "not subject to replevin; deemed in officer custody", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/a", some 15⟩, [⟨.power, "police officer", "place seized property under seal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/b", some 16⟩, [⟨.power, "police officer", "remove seized property to court-designated place", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4/c", some 17⟩, [⟨.power, "police officer", "require another authorized agency take custody of property", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 18⟩, [⟨.power, "Attorney General, DA or agency", "institute civil proceedings under this section", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "circuit court", "give priority to hearing and determination", [], [], "", "", "", [], ""⟩,
        ⟨.power, "circuit court", "enter interim injunctions or require performance bonds", [], [], "", "", "", [], ""⟩,
        ⟨.right, "Attorney General, DA or agency", "recover reasonably incurred investigation and litigation costs", ["judgment in favor of state"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6/a", some 20⟩, [], true⟩,
    ⟨⟨x6, "6/a/A", some 21⟩, [⟨.right, "aggrieved person", "institute subsection 1 proceeding against convicted individual", ["criminal conviction obtained", "appeal expired"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6/a/B", some 22⟩, [⟨.right, "aggrieved person", "institute subsection 1 proceeding", ["entitled under subsection 7 a B"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6/b", some 23⟩, [⟨.effect, "injunctive relief", "governed by standard principles without irreparable damage showing", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "issue TRO or preliminary injunction on bond", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "7/a", some 25⟩, [], true⟩,
    ⟨⟨x6, "7/a/A", some 26⟩, [⟨.right, "injured person", "treble actual damages and punitive damages action", ["conviction obtained", "appeals expired"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "7/a/B", some 27⟩, [⟨.right, "injured person", "treble actual damages and punitive damages action", ["based on specified racketeering activity"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "7/b", some 28⟩, [⟨.right, "defendant or injured person", "demand trial by jury", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "7/c", some 29⟩, [⟨.right, "injured person", "superior claim to forfeited property over state", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "8", some 30⟩, [⟨.power, "investigative agency", "bring action for civil penalties", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "impose civil penalty up to $250,000", ["proof of violation"], [], "", "up to $250,000", "", [], ""⟩], true⟩,
    ⟨⟨x6, "9", some 31⟩, [⟨.effect, "criminal judgment for state", "estops defendant in subsequent civil proceedings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "10", some 32⟩, [⟨.power, "Attorney General", "intervene in civil action upon public importance certification", [], [], "", "", "", [], ""⟩,
        ⟨.right, "state", "same relief as if Attorney General instituted action", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "11/a", some 34⟩, [⟨.procedure, "plaintiff or prosecutor", "commence action within five years", [], [], "within 5 years of termination or accrual", "", "", [], ""⟩,
        ⟨.effect, "statute of limitations", "suspended during official proceeding and two years following", [], [], "during proceeding and 2 years after", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "11/b", some 35⟩, [⟨.effect, "cause of action under 6 a A or 7 a A", "accrues when criminal conviction is obtained", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "statute of limitations", "suspended during appeal from criminal conviction", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "12", some 36⟩, [⟨.effect, "civil remedies", "supplemental, not mutually exclusive with other remedies", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "13", some 37⟩, [⟨.prohibition, "person", "bring action if conduct constitutes sexual harassment claim", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "14", some 38⟩, [⟨.power, "court", "award reasonable attorney fees to prevailing party", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "14/a", some 39⟩, [⟨.power, "court", "award attorney fees to state if prevailing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "14/b", some 40⟩, [⟨.power, "court", "award attorney fees to defendant", ["state lacked objectively reasonable basis"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 20, some 21, some 22, some 23, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32, some 34, some 35, some 36, some 37, some 38, some 39, some 40]⟩

noncomputable def c_s166_730 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [⟨.power, "investigative agency", "administer oaths, subpoena witnesses and collect evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 1⟩, [⟨.right, "subpoenaed person or enterprise", "make out-of-state matter available for examination locally", [], [], "", "", "", [], ""⟩,
        ⟨.power, "investigative agency", "designate representatives to inspect out-of-state matter", [], [], "", "", "", [], ""⟩,
        ⟨.power, "investigative agency", "respond to similar inspection requests from other jurisdictions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 2⟩, [⟨.power, "investigative agency", "apply to circuit court for compliance order", ["failure to obey subpoena without excuse", "notice"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s166_735 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [⟨.other, "any person", "cite ORS 166.715 to 166.735 as ORICO Act", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 1⟩, [⟨.procedure, "court", "liberally construe provisions to effectuate remedial purposes", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def all : List Coverage := [c_s166_649, c_s166_651, c_s166_660, c_s166_663, c_s166_715, c_s166_720, c_s166_725, c_s166_730, c_s166_735]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s166_649, c_s166_651, c_s166_660, c_s166_663, c_s166_715, c_s166_720, c_s166_725, c_s166_730, c_s166_735].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T166.N1
