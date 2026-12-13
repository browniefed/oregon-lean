import UsLaw.Kernel.Norm
import States.OR.Code.T609.S0

namespace States.OR.Rules.Code.T609.N0
open UsLaw

noncomputable abbrev x0 : Sec := States.OR.Code.T609.«s609.015»
noncomputable abbrev x1 : Sec := States.OR.Code.T609.«s609.020»
noncomputable abbrev x2 : Sec := States.OR.Code.T609.«s609.030»
noncomputable abbrev x3 : Sec := States.OR.Code.T609.«s609.035»
noncomputable abbrev x4 : Sec := States.OR.Code.T609.«s609.060»
noncomputable abbrev x5 : Sec := States.OR.Code.T609.«s609.090»
noncomputable abbrev x6 : Sec := States.OR.Code.T609.«s609.093»
noncomputable abbrev x7 : Sec := States.OR.Code.T609.«s609.095»
noncomputable abbrev x8 : Sec := States.OR.Code.T609.«s609.098»
noncomputable abbrev x9 : Sec := States.OR.Code.T609.«s609.100»
noncomputable abbrev x10 : Sec := States.OR.Code.T609.«s609.105»
noncomputable abbrev x11 : Sec := States.OR.Code.T609.«s609.110»
noncomputable abbrev x12 : Sec := States.OR.Code.T609.«s609.115»
noncomputable abbrev x13 : Sec := States.OR.Code.T609.«s609.125»
noncomputable abbrev x14 : Sec := States.OR.Code.T609.«s609.135»
noncomputable abbrev x15 : Sec := States.OR.Code.T609.«s609.140»
noncomputable abbrev x16 : Sec := States.OR.Code.T609.«s609.150»
noncomputable abbrev x17 : Sec := States.OR.Code.T609.«s609.153»
noncomputable abbrev x18 : Sec := States.OR.Code.T609.«s609.155»
noncomputable abbrev x19 : Sec := States.OR.Code.T609.«s609.156»
noncomputable abbrev x20 : Sec := States.OR.Code.T609.«s609.158»
noncomputable abbrev x21 : Sec := States.OR.Code.T609.«s609.161»
noncomputable abbrev x22 : Sec := States.OR.Code.T609.«s609.162»
noncomputable abbrev x23 : Sec := States.OR.Code.T609.«s609.163»
noncomputable abbrev x24 : Sec := States.OR.Code.T609.«s609.165»
noncomputable abbrev x25 : Sec := States.OR.Code.T609.«s609.166»
noncomputable abbrev x26 : Sec := States.OR.Code.T609.«s609.167»
noncomputable abbrev x27 : Sec := States.OR.Code.T609.«s609.168»
noncomputable abbrev x28 : Sec := States.OR.Code.T609.«s609.169»
noncomputable abbrev x29 : Sec := States.OR.Code.T609.«s609.170»
noncomputable abbrev x30 : Sec := States.OR.Code.T609.«s609.180»
noncomputable abbrev x31 : Sec := States.OR.Code.T609.«s609.190»
noncomputable abbrev x32 : Sec := States.OR.Code.T609.«s609.205»
noncomputable abbrev x33 : Sec := States.OR.Code.T609.«s609.305»
noncomputable abbrev x34 : Sec := States.OR.Code.T609.«s609.309»
noncomputable abbrev x35 : Sec := States.OR.Code.T609.«s609.312»
noncomputable abbrev x36 : Sec := States.OR.Code.T609.«s609.325»
noncomputable abbrev x37 : Sec := States.OR.Code.T609.«s609.329»
noncomputable abbrev x38 : Sec := States.OR.Code.T609.«s609.335»
noncomputable abbrev x39 : Sec := States.OR.Code.T609.«s609.341»
noncomputable abbrev x40 : Sec := States.OR.Code.T609.«s609.345»
noncomputable abbrev x41 : Sec := States.OR.Code.T609.«s609.351»
noncomputable abbrev x42 : Sec := States.OR.Code.T609.«s609.355»
noncomputable abbrev x43 : Sec := States.OR.Code.T609.«s609.405»
noncomputable abbrev x44 : Sec := States.OR.Code.T609.«s609.410»
noncomputable abbrev x45 : Sec := States.OR.Code.T609.«s609.411»
noncomputable abbrev x46 : Sec := States.OR.Code.T609.«s609.415»
noncomputable abbrev x47 : Sec := States.OR.Code.T609.«s609.420»
noncomputable abbrev x48 : Sec := States.OR.Code.T609.«s609.425»
noncomputable abbrev x49 : Sec := States.OR.Code.T609.«s609.500»
noncomputable abbrev x50 : Sec := States.OR.Code.T609.«s609.505»
noncomputable abbrev x51 : Sec := States.OR.Code.T609.«s609.510»
noncomputable abbrev x52 : Sec := States.OR.Code.T609.«s609.515»
noncomputable abbrev x53 : Sec := States.OR.Code.T609.«s609.520»
noncomputable abbrev x54 : Sec := States.OR.Code.T609.«s609.650»
noncomputable abbrev x55 : Sec := States.OR.Code.T609.«s609.652»
noncomputable abbrev x56 : Sec := States.OR.Code.T609.«s609.654»
noncomputable abbrev x57 : Sec := States.OR.Code.T609.«s609.656»
noncomputable abbrev x58 : Sec := States.OR.Code.T609.«s609.805»
noncomputable abbrev x59 : Sec := States.OR.Code.T609.«s609.815»
noncomputable abbrev x60 : Sec := States.OR.Code.T609.«s609.990»
noncomputable abbrev x61 : Sec := States.OR.Code.T609.«s609.992»
noncomputable abbrev x62 : Sec := States.OR.Code.T609.«s609.994»

noncomputable def c_s609_015 : Coverage :=
  ⟨x0, [
    ⟨⟨x0, "1", some 0⟩, [⟨.effect, "ORS 609.030 and 609.035 to 609.110", "apply in every county", [], ["county charter or ordinance"], "", "", "", [], ""⟩,
        ⟨.power, "cities and counties", "adopt dog control ordinances and regulations", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x0, "2", some 1⟩, [⟨.exemption, "city with dog control program", "county dog program does not apply", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s609_020 : Coverage :=
  ⟨x1, [
    ⟨⟨x1, "", none⟩, [⟨.effect, "dogs", "declared to be personal property", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s609_030 : Coverage :=
  ⟨x2, [
    ⟨⟨x2, "1", some 0⟩, [⟨.power, "county governing body", "declare county dog control district", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "2", some 1⟩, [⟨.power, "county governing body", "appoint board of supervisors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "3", some 2⟩, [⟨.power, "dog control district board", "issue licenses and enforce dog control laws", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "dog control district board", "perform duties assigned by county governing body", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "4", some 3⟩, [⟨.power, "county governing body", "elect to act as board of supervisors", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x2, "5", some 4⟩, [⟨.power, "county governing body", "appoint dog control officer and administer program", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s609_035 : Coverage :=
  ⟨x3, [
    ⟨⟨x3, "", none⟩, [], true⟩,
    ⟨⟨x3, "1", some 0⟩, [], true⟩,
    ⟨⟨x3, "1/a", some 1⟩, [⟨.definition, "boarding kennel", "facility providing care for fee under 30-days", [], [], "", "average less than 30 days", "", [], ""⟩], true⟩,
    ⟨⟨x3, "1/b", some 2⟩, [⟨.definition, "boarding kennel", "does not mean facility under specified statutes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "2", some 3⟩, [⟨.definition, "dog control board", "group fulfilling dog control board duties", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "3", some 4⟩, [⟨.definition, "dog control officer", "person enforcing district dog control laws", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "4", some 5⟩, [⟨.definition, "domestic animal", "owned animal other than livestock or equines", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5", some 6⟩, [⟨.definition, "keeper", "person owning, possessing or controlling dog", [], ["kennel, shelter, impound facility, veterinary facility"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "5/a", some 7⟩, [], false⟩,
    ⟨⟨x3, "5/b", some 8⟩, [], false⟩,
    ⟨⟨x3, "5/c", some 9⟩, [], false⟩,
    ⟨⟨x3, "5/d", some 10⟩, [], false⟩,
    ⟨⟨x3, "6", some 11⟩, [⟨.definition, "livestock", "specified animals and commercial fur-bearing animals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "7", some 12⟩, [⟨.definition, "menaces", "dog behavior causing reasonable fear for safety", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "8", some 13⟩, [], true⟩,
    ⟨⟨x3, "8/a", some 14⟩, [⟨.definition, "potentially dangerous dog", "dog menaces person without provocation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "8/b", some 15⟩, [⟨.definition, "potentially dangerous dog", "dog inflicts less than serious physical injury", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "8/c", some 16⟩, [⟨.definition, "potentially dangerous dog", "dog injures or kills livestock or animal", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "9", some 17⟩, [⟨.definition, "running at large", "dog off keeper's premises and uncontrolled", [], ["hunting", "controlling livestock", "inside vehicle"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x3, "9/a", some 18⟩, [], false⟩,
    ⟨⟨x3, "9/b", some 19⟩, [], false⟩,
    ⟨⟨x3, "9/c", some 20⟩, [], false⟩,
    ⟨⟨x3, "10", some 21⟩, [⟨.definition, "serious physical injury", "meaning given in ORS 161.015", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21]⟩

noncomputable def c_s609_060 : Coverage :=
  ⟨x4, [
    ⟨⟨x4, "1", some 0⟩, [⟨.duty, "county", "give notice by newspaper publication", ["county prohibits dogs running at large"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x4, "2", some 1⟩, [⟨.duty, "dog keeper", "prevent dog from running at large", [], [], "after 60 days from notice; where prohibited", "", "", [], ""⟩,
        ⟨.penalty, "dog keeper", "Class B violation", ["dog runs at large where prohibited"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s609_090 : Coverage :=
  ⟨x5, [
    ⟨⟨x5, "1", some 0⟩, [], true⟩,
    ⟨⟨x5, "1/a", some 1⟩, [⟨.power, "officer", "cite keeper or impound dog", ["dog running at large"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/b", some 2⟩, [⟨.power, "officer", "cite keeper or impound dog", ["dog is public nuisance"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "1/c", some 3⟩, [⟨.power, "officer", "cite keeper or impound dog", ["officer has probable cause dog dangerous"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "2", some 4⟩, [⟨.duty, "county governing body", "provide adequate and sanitary pound", [], [], "", "", "from general or license funds", [], ""⟩,
        ⟨.power, "county governing body", "contract for care of dogs", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "county", "impound dog for required period", [], ["claimed by its keeper"], "at least 3 or 5 days", "", "", [], ""⟩,
        ⟨.duty, "county", "make reasonable effort to notify keeper", [], [], "before removing dog from impoundment", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "3", some 5⟩, [⟨.duty, "keeper", "pay impoundment sum and keep expenses", [], ["board or county provides otherwise", "keeper appears to redeem"], "", "at least $10 or $20", "", [], ""⟩,
        ⟨.duty, "keeper", "purchase license and pay penalty", ["dog unlicensed"], [], "", "", "", [], ""⟩,
        ⟨.right, "keeper", "request license be issued in owner's name", ["keeper is not owner"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "4", some 6⟩, [⟨.power, "board or county governing body", "require keeper agree to reasonable restrictions", [], [], "", "", "condition for redeeming dog", [], ""⟩,
        ⟨.duty, "keeper", "pay cost of complying with restrictions", [], [], "", "", "", [], ""⟩,
        ⟨.definition, "reasonable restrictions", "conditions on keeping dog including sterilization", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "5", some 7⟩, [⟨.effect, "keeper", "maintains public nuisance", ["fails to comply or prove compliance"], [], "on or before 10th day", "", "", [], ""⟩,
        ⟨.duty, "board or county governing body", "send notice of unacceptable proof", ["proof submitted unacceptable"], [], "within 5 days after receipt", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "6", some 8⟩, [⟨.permission, "county", "kill dog in humane manner", ["no keeper redeems within time"], [], "", "", "", [], ""⟩,
        ⟨.power, "board or county governing body", "release dog to responsible person", ["assurance and payment received"], [], "", "", "", [], ""⟩,
        ⟨.effect, "responsible person", "becomes keeper of dog", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "7", some 9⟩, [⟨.power, "board or county governing body", "order dog killed in humane manner", ["keeper not charged", "findings made"], [], "", "", "", [], ""⟩,
        ⟨.duty, "board or county governing body", "consider statutory factors and issue written findings", [], [], "before ordering dog killed", "", "", [], ""⟩,
        ⟨.procedure, "keeper", "file petition for writ of review", [], [], "within 10 days after notice sent", "", "", [], ""⟩,
        ⟨.prohibition, "county", "carry out killing order", [], [], "while order subject to review/appeal", "", "", [], ""⟩,
        ⟨.power, "board or county governing body", "impose reasonable restrictions on keeping dog", ["dog is not killed"], [], "", "", "", [], ""⟩,
        ⟨.duty, "keeper", "pay cost of complying with restrictions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "8", some 10⟩, [⟨.power, "court", "determine disposition of dog", ["keeper charged and convicted"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "9", some 11⟩, [⟨.duty, "county", "hold biting dog for rabies determination", [], [], "at least 10 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "10", some 12⟩, [⟨.duty, "county", "keep dog impounded pending charges", ["keeper charged under ORS 609.098"], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "order keeper post deposit for keep", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "order deposit forfeited", ["keeper convicted under ORS 609.098"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x5, "11", some 13⟩, [⟨.power, "board or county governing body", "impose lesser fees or penalties", [], [], "", "", "for certain senior citizens", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13]⟩

noncomputable def c_s609_093 : Coverage :=
  ⟨x6, [
    ⟨⟨x6, "", none⟩, [⟨.duty, "board, county governing body or court", "consider listed factors", [], [], "", "", "determining whether dog killed", [], ""⟩], true⟩,
    ⟨⟨x6, "1", some 0⟩, [⟨.other, "board, county governing body or court", "consider circumstances and severity of bite", ["dog has bitten person"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "2", some 1⟩, [⟨.other, "board, county governing body or court", "consider keeper history of nuisance dogs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "3", some 2⟩, [⟨.other, "board, county governing body or court", "consider impact of keeper actions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "4", some 3⟩, [⟨.other, "board, county governing body or court", "consider ability and inclination of keeper", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "5", some 4⟩, [⟨.other, "board, county governing body or court", "consider whether dog can be relocated", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "6", some 5⟩, [⟨.other, "board, county governing body or court", "consider effect of transfer of keeping", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "7", some 6⟩, [⟨.other, "board, county governing body or court", "consider behavior before or since incident", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x6, "8", some 7⟩, [⟨.other, "board, county governing body or court", "consider any other relevant factors", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s609_095 : Coverage :=
  ⟨x7, [
    ⟨⟨x7, "1", some 0⟩, [], true⟩,
    ⟨⟨x7, "1/a", some 1⟩, [⟨.definition, "public nuisance", "dog chasing persons or vehicles off premises", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/b", some 2⟩, [⟨.definition, "public nuisance", "dog damaging or destroying property of others", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/c", some 3⟩, [⟨.definition, "public nuisance", "dog scattering garbage off keeper's premises", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/d", some 4⟩, [⟨.definition, "public nuisance", "dog trespassing on private property of others", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/e", some 5⟩, [⟨.definition, "public nuisance", "dog disturbing any person by noises", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/f", some 6⟩, [⟨.definition, "public nuisance", "female dog in heat running at large", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "1/g", some 7⟩, [⟨.definition, "public nuisance", "potentially dangerous dog not dangerous dog", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "2", some 8⟩, [⟨.effect, "keeper", "maintains public nuisance", ["dog commits subsection (1) act"], [], "", "", "", [], ""⟩,
        ⟨.penalty, "keeper", "violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "3", some 9⟩, [⟨.effect, "keeper", "maintains public nuisance", ["fails to comply or prove compliance"], [], "within 10 days of order", "", "", [], ""⟩,
        ⟨.duty, "court", "send notice of unacceptable proof", ["proof submitted unacceptable"], [], "within 5 days after receipt", "", "", [], ""⟩], true⟩,
    ⟨⟨x7, "4", some 10⟩, [⟨.right, "any person", "complain orally or in writing", [], [], "", "", "", [], ""⟩,
        ⟨.power, "county or city", "investigate complaint and determine violation", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s609_098 : Coverage :=
  ⟨x8, [
    ⟨⟨x8, "1", some 0⟩, [], true⟩,
    ⟨⟨x8, "1/a", some 1⟩, [⟨.definition, "dangerous dog", "dog inflicting serious injury or killing", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/b", some 2⟩, [⟨.definition, "dangerous dog", "potentially dangerous dog repeating nuisance act", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "1/c", some 3⟩, [⟨.definition, "dangerous dog", "dog used as weapon in crime", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "2", some 4⟩, [⟨.effect, "keeper", "commits crime of maintaining dangerous dog", ["negligently fails to prevent act"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x8, "3", some 5⟩, [⟨.penalty, "violator", "punishable as described in ORS 609.990", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s609_100 : Coverage :=
  ⟨x9, [
    ⟨⟨x9, "1", some 0⟩, [⟨.duty, "keeper of dog", "procure license for dog", [], [], "by March 1 or within 30 days", "", "", [], ""⟩,
        ⟨.power, "county governing body", "provide other dates for annual payment", [], [], "", "", "", [], ""⟩,
        ⟨.power, "county governing body", "determine license fee", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "license fee", "not less than $25, or $3 spayed/neutered", [], [], "", "min $25, or $3", "", [], ""⟩,
        ⟨.power, "county governing body", "prescribe penalty for failure to procure", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "2", some 1⟩, [⟨.duty, "county", "supply suitable identification tag without charge", [], [], "at time of issuing license", "", "", [], ""⟩,
        ⟨.duty, "licensee", "fasten tag to collar and keep on dog", [], ["in immediate possession of licensee"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "3", some 2⟩, [⟨.exemption, "inventory dogs not running at large", "license fees in subsection (1)", [], [], "", "", "", [], ""⟩,
        ⟨.power, "county governing body", "establish separate license for former inventory", [], [], "", "fee not exceeding $5", "", [], ""⟩], true⟩,
    ⟨⟨x9, "4", some 3⟩, [⟨.exemption, "dog kept as guide by blind person", "license fee", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county", "issue license upon affidavit by blind person", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "5", some 4⟩, [⟨.duty, "county", "keep record of dog licenses", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "6", some 5⟩, [], true⟩,
    ⟨⟨x9, "6/a", some 6⟩, [⟨.effect, "dog license", "valid in lieu of other county license", ["keeper changes residence"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x9, "6/b", some 7⟩, [⟨.effect, "dog license", "valid in lieu of other county license", ["keeper transfers keeping to other resident"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7]⟩

noncomputable def c_s609_105 : Coverage :=
  ⟨x10, [
    ⟨⟨x10, "", none⟩, [⟨.prohibition, "county or city", "charge license fee for assistance animal", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s609_110 : Coverage :=
  ⟨x11, [
    ⟨⟨x11, "", none⟩, [⟨.duty, "county officer", "turn funds over to county treasurer", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county treasurer", "keep funds in Dog License Fund", [], [], "", "", "", [], ""⟩,
        ⟨.power, "county governing body", "transfer excess funds to general fund", [], [], "at end of fiscal year", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s609_115 : Coverage :=
  ⟨x12, [
    ⟨⟨x12, "1", some 0⟩, [⟨.definition, "keeper and potentially dangerous dog", "terms defined in ORS 609.035", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "2", some 1⟩, [⟨.effect, "keeper of dog", "strictly liable for economic damages", [], ["subsection (3) of this section"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x12, "3", some 2⟩, [⟨.exemption, "keeper of dog", "strict liability inapplicable", ["victim provoked dog, assaulted keeper, or trespassed"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s609_125 : Coverage :=
  ⟨x13, [
    ⟨⟨x13, "", none⟩, [⟨.definition, "livestock", "specified animals and commercial fur-bearing animals", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s609_135 : Coverage :=
  ⟨x14, [
    ⟨⟨x14, "1", some 0⟩, [⟨.effect, "ORS 609.156, 609.162 and 609.168", "apply in county with dog program", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "2", some 1⟩, [⟨.effect, "ORS 609.135 to 609.190", "apply in county with dog program", [], ["subsections (1) and (3)", "charter/ordinance"], "", "", "", [], ""⟩,
        ⟨.effect, "county or city powers", "not limited by ORS 609.135 to 609.190", [], ["subsections (1) and (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x14, "3", some 2⟩, [⟨.power, "county", "adopt charter or ordinance contrary to ORS 609.163", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "county", "send notice of determination under ORS 609.158(4)", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s609_140 : Coverage :=
  ⟨x15, [
    ⟨⟨x15, "1", some 0⟩, [⟨.right, "owner of damaged livestock", "cause of action against dog owner", [], [], "", "double value and double damage", "", [], ""⟩], true⟩,
    ⟨⟨x15, "2", some 1⟩, [⟨.effect, "owners of participating dogs", "jointly and severally liable", [], [], "", "", "", [], ""⟩,
        ⟨.right, "jointly or severally liable owner", "contribution from other owners", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "contribution right", "exists only for owner paying excess share", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "3", some 2⟩, [⟨.procedure, "plaintiff", "try action at law in competent court", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4", some 3⟩, [], true⟩,
    ⟨⟨x15, "4/a", some 4⟩, [⟨.definition, "owner", "head of family where dog cared for", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x15, "4/b", some 5⟩, [⟨.definition, "head of family", "person managing collective residing body's affairs", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s609_150 : Coverage :=
  ⟨x16, [
    ⟨⟨x16, "1", some 0⟩, [⟨.effect, "dog harming livestock off master's premises", "is public nuisance", [], ["subsection (3)", "acting under master's direction"], "", "", "", [], ""⟩,
        ⟨.power, "any person", "kill dog immediately", [], ["subsection (3)", "acting under master's direction"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "2", some 1⟩, [⟨.effect, "dog chasing or feeding on livestock carcass", "prima facie engaged in harming livestock", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x16, "3", some 2⟩, [⟨.prohibition, "any person", "kill dog for harming chickens in city/highway", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s609_153 : Coverage :=
  ⟨x17, [
    ⟨⟨x17, "1", some 0⟩, [⟨.duty, "State Department of Agriculture", "coordinate development of dog owner education program", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Department of Agriculture", "include brochure discussing penalties and measures", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x17, "2", some 1⟩, [⟨.appropriation, "State Department of Agriculture", "obligation limited to appropriated or donated moneys", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s609_155 : Coverage :=
  ⟨x18, [
    ⟨⟨x18, "1", some 0⟩, [⟨.duty, "officer", "impound dog harming or chasing livestock", [], [], "", "", "county with dog control program", [], ""⟩], true⟩,
    ⟨⟨x18, "2", some 1⟩, [⟨.duty, "county", "provide for testing by licensed veterinarian", ["reason to believe tests provide evidence"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/a", some 3⟩, [⟨.duty, "county", "determine whether dog harmed livestock", [], [], "after tests and hearing opportunity", "", "", [], ""⟩,
        ⟨.duty, "county", "take action under ORS 609.162/163", ["county determines dog engaged"], [], "", "", "", [], ""⟩,
        ⟨.power, "county", "require dog owner pay impoundment costs", ["county determines dog engaged"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county", "release dog to owner", ["county determines dog not engaged"], [], "", "", "", [], ""⟩,
        ⟨.duty, "complainant", "pay keeping and testing costs", ["dog not engaged", "impounded on evidence"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x18, "3/b", some 4⟩, [⟨.prohibition, "county", "release dog before determination is made", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4]⟩

noncomputable def c_s609_156 : Coverage :=
  ⟨x19, [
    ⟨⟨x19, "1", some 0⟩, [⟨.duty, "county", "provide opportunity for hearing and send notice", [], [], "prior to determination", "", "", [], ""⟩], true⟩,
    ⟨⟨x19, "2", some 1⟩, [⟨.duty, "dog owner", "deliver hearing request to county", [], [], "not later than 14th day", "", "", [], ""⟩,
        ⟨.effect, "dog owner", "presumed to admit matter alleged", ["no timely request made"], [], "", "", "", [], ""⟩,
        ⟨.power, "county", "take action under ORS 609.162 and 609.163", ["no timely request made"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county", "send notice of determination", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s609_158 : Coverage :=
  ⟨x20, [
    ⟨⟨x20, "1", some 0⟩, [⟨.power, "governing body, board or hearings officer", "conduct hearing and determine matter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "2", some 1⟩, [⟨.right, "county", "be represented by county employee", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "nonattorney employee", "present legal argument, evidence, advice or cross-examine", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "3", some 2⟩, [⟨.duty, "person presiding", "ensure record shows full and fair inquiry", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "county", "base determination on substantial whole record evidence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "4", some 3⟩, [⟨.duty, "county", "notify dog owner or attorney of determination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x20, "5", some 4⟩, [⟨.right, "owner", "request county governing body reexamine determination", ["hearing not conducted by majority"], [], "", "", "", [], ""⟩,
        ⟨.effect, "request for reexamination", "deemed denied if not granted in 14 days", [], [], "within 14 days", "", "", [], ""⟩,
        ⟨.prohibition, "county governing body", "reexamine determination", ["petition for judicial review filed"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s609_161 : Coverage :=
  ⟨x21, [
    ⟨⟨x21, "", none⟩, [], true⟩,
    ⟨⟨x21, "1", some 0⟩, [⟨.effect, "presumption dog harmed livestock", "arises if chasing livestock near damage", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "2", some 1⟩, [⟨.effect, "presumption dog harmed livestock", "arises if feeding on warm livestock carcass", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "3", some 2⟩, [⟨.effect, "presumption dog harmed livestock", "arises if feces indicate ingested livestock parts", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x21, "4", some 3⟩, [⟨.effect, "presumption dog harmed livestock", "arises if livestock parts on dog's teeth", [], ["dog regularly used for herding sheep"], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s609_162 : Coverage :=
  ⟨x22, [
    ⟨⟨x22, "1", some 0⟩, [], true⟩,
    ⟨⟨x22, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x22, "1/a/A", some 2⟩, [⟨.duty, "county", "take reasonable measures to prevent recurrence", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/a/B", some 3⟩, [⟨.power, "county", "impose civil penalty", [], [], "", "up to $500", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/b", some 4⟩, [⟨.duty, "county", "impose civil penalty", [], [], "", "$250 to $1,000", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/b/A", some 5⟩, [⟨.power, "county", "require dog owner surrender dog", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/b/B", some 6⟩, [⟨.power, "county", "require owner remove dog to safe location", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/b/C", some 7⟩, [⟨.power, "county", "require dog be put to death humanely", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county", "make specific findings on record", [], [], "before requiring death", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/c", some 8⟩, [⟨.duty, "county", "impose civil penalty", [], [], "", "$500 to $1,000", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/c/A", some 9⟩, [⟨.duty, "county", "require dog owner remove dog", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/c/B", some 10⟩, [⟨.duty, "county", "require dog be put to death humanely", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x22, "1/d", some 11⟩, [⟨.duty, "county", "impose civil penalty; require humane death", [], [], "", "$500 to $1,000", "", [], ""⟩], true⟩,
    ⟨⟨x22, "2", some 12⟩, [⟨.duty, "county", "consider all known determinations involving dog/owner", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s609_163 : Coverage :=
  ⟨x23, [
    ⟨⟨x23, "1", some 0⟩, [⟨.duty, "county", "assess additional civil penalty", [], [], "", "$250 to $1,000", "", [], ""⟩], true⟩,
    ⟨⟨x23, "2", some 1⟩, [⟨.duty, "county", "assess additional civil penalty", [], [], "", "$1,000 to $5,000", "", [], ""⟩,
        ⟨.effect, "penalty under this subsection", "in lieu of penalty under subsection (1)", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x23, "3", some 2⟩, [⟨.power, "county", "assess civil penalty", ["dog not licensed as required"], [], "", "up to $1,000", "", [], ""⟩,
        ⟨.effect, "civil penalty under this subsection", "prevents fine under ORS 609.990", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s609_165 : Coverage :=
  ⟨x24, [
    ⟨⟨x24, "1", some 0⟩, [⟨.right, "aggrieved party", "judicial review in circuit court", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "filing petition for review", "automatically stays county determination", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "2", some 1⟩, [⟨.procedure, "petitioner", "file petition for review", [], [], "within 21 days of notice", "", "", [], ""⟩,
        ⟨.effect, "filing reexamination request", "does not toll review time", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "reexamination by county", "extends filing time through 21st day", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x24, "3", some 2⟩, [⟨.duty, "court", "make special findings and legal conclusions", ["court reverses county decision"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s609_166 : Coverage :=
  ⟨x25, [
    ⟨⟨x25, "1", some 0⟩, [⟨.duty, "county", "supply Department of Agriculture with identifying information", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "State Department of Agriculture", "supply counties with reporting forms", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "2", some 1⟩, [⟨.duty, "State Department of Agriculture", "maintain penalized owner record; make available", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x25, "3", some 2⟩, [⟨.permission, "county and department", "charge reasonable fees to dog owner", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s609_167 : Coverage :=
  ⟨x26, [
    ⟨⟨x26, "1", some 0⟩, [⟨.duty, "county", "deposit collected moneys in county treasury", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "2", some 1⟩, [⟨.effect, "civil penalty", "penalizes dog owner at incident time", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "county", "transfer penalty to subsequent owner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "3", some 2⟩, [⟨.power, "county", "record penalty with county clerk", [], ["reexamination or review pending"], "after 21 days unpaid", "", "", [], ""⟩,
        ⟨.duty, "county clerk", "record name in Lien Record", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "4", some 3⟩, [⟨.effect, "recording order in Lien Record", "has effect in ORS 205.125/126", [], [], "", "", "", [], ""⟩,
        ⟨.power, "county", "enforce order per ORS 205.125/126", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x26, "5", some 4⟩, [⟨.effect, "civil penalty imposition", "does not prevent damages action", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "county determination", "prima facie evidence under ORS 609.140", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s609_168 : Coverage :=
  ⟨x27, [
    ⟨⟨x27, "1", some 0⟩, [⟨.duty, "county", "implant identifying microchip into surviving dog", [], [], "prior to adoption or relocation", "", "", [], ""⟩,
        ⟨.power, "State Department of Agriculture", "prescribe standards for microchip implantation", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county", "forward microchip information to department", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "2", some 1⟩, [⟨.duty, "State Department of Agriculture", "maintain microchip record; make available", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x27, "3", some 2⟩, [⟨.permission, "county and department", "charge reasonable fees to dog owner", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s609_169 : Coverage :=
  ⟨x28, [
    ⟨⟨x28, "1", some 0⟩, [⟨.prohibition, "person", "own, harbor, or keep dangerous dog", [], ["subsections (2) and (3)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "2", some 1⟩, [⟨.exemption, "person", "own, harbor, keep adopted/relocated dog", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x28, "3", some 2⟩, [⟨.exemption, "person", "keep dog killing or wounding chickens", [], ["owner fails to pay demanded damages"], "within three days of demand", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s609_170 : Coverage :=
  ⟨x29, [
    ⟨⟨x29, "", none⟩, [⟨.permission, "livestock owner", "present verified claim to board/governing body", [], [], "within 10 days", "", "", [], ""⟩,
        ⟨.duty, "livestock owner", "support claim by disinterested person affidavit", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s609_180 : Coverage :=
  ⟨x30, [
    ⟨⟨x30, "", none⟩, [⟨.duty, "board or governing body", "hear claims at first regular session", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board or governing body", "record value and order warrant drawn", ["livestock damaged by dog"], [], "", "", "", [], ""⟩,
        ⟨.duty, "county treasurer", "pay damages warrant out of Fund", [], [], "", "", "", [], ""⟩,
        ⟨.right, "livestock owner", "refuse payment and withdraw claim", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "board or governing body", "disallow unjust claim and enter record", [], [], "", "", "", [], ""⟩,
        ⟨.prohibition, "board or governing body", "allow claim caused by claimant's dog", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s609_190 : Coverage :=
  ⟨x31, [
    ⟨⟨x31, "", none⟩, [⟨.effect, "county", "subrogated to rights of livestock owner", ["claim paid from Fund"], [], "", "", "", [], ""⟩,
        ⟨.duty, "district attorney", "proceed promptly to collect damages", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "district attorney", "pay collected money to county treasurer", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "county treasurer", "credit collected money to Fund", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s609_205 : Coverage :=
  ⟨x32, [
    ⟨⟨x32, "", none⟩, [⟨.power, "city or county", "prohibit keeping wildlife or exotic animals", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s609_305 : Coverage :=
  ⟨x33, [
    ⟨⟨x33, "", none⟩, [], true⟩,
    ⟨⟨x33, "1", some 0⟩, [⟨.definition, "exotic animal", "nonindigenous Felidae member except domestic cat", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "2", some 1⟩, [⟨.definition, "exotic animal", "nonhuman primate", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "3", some 2⟩, [⟨.definition, "exotic animal", "nonindigenous Canidae member except domestic dog", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "4", some 3⟩, [⟨.definition, "exotic animal", "any bear except black bear", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x33, "5", some 4⟩, [⟨.definition, "exotic animal", "any member of order Crocodylia", [], [], "", "", "", [], ""⟩], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s609_309 : Coverage :=
  ⟨x34, [
    ⟨⟨x34, "", none⟩, [⟨.purpose, "state", "protect public and ensure animal safety", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s609_312 : Coverage :=
  ⟨x35, [
    ⟨⟨x35, "", none⟩, [⟨.duty, "seller of exotic animal", "provide buyer approved informational material", [], [], "prior to accepting purchase offer", "", "", [], ""⟩,
        ⟨.prohibition, "person", "sell exotic animal to in-state entity", [], ["entity described in ORS 609.345"], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s609_325 : Coverage :=
  ⟨x36, [
    ⟨⟨x36, "", none⟩, [⟨.duty, "exotic animal keeper", "keep animal under reasonable prudent conditions", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s609_329 : Coverage :=
  ⟨x37, [
    ⟨⟨x37, "1", some 0⟩, [], true⟩,
    ⟨⟨x37, "1/a", some 1⟩, [⟨.effect, "keeper of exotic animal", "strictly liable for escape remedy costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/b", some 2⟩, [⟨.effect, "keeper of exotic animal", "strictly liable for loss caused by escape", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "1/c", some 3⟩, [⟨.effect, "keeper of exotic animal", "strictly liable for injury caused in custody", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x37, "2", some 4⟩, [⟨.effect, "keeper's liability", "total damages multiplied by fault percentage", ["injury/escape caused by willful unlawful act"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s609_335 : Coverage :=
  ⟨x38, [
    ⟨⟨x38, "1", some 0⟩, [⟨.duty, "State Department of Agriculture", "adopt reasonable rules for exotic animal permits", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x38, "2", some 1⟩, [⟨.power, "State Department of Agriculture", "revoke permit or issue violation warning", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s609_341 : Coverage :=
  ⟨x39, [
    ⟨⟨x39, "1", some 0⟩, [⟨.prohibition, "person", "keep exotic animal without valid permit", [], [], "", "", "in Oregon", [], ""⟩], true⟩,
    ⟨⟨x39, "2", some 1⟩, [⟨.prohibition, "person", "breed exotic animal kept in state", [], ["subsection (4)"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "3", some 2⟩, [⟨.prohibition, "person", "keep exotic animal 30 days post-permit", [], [], "more than 30 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "4/a", some 4⟩, [⟨.permission, "person", "breed small exotic feline", ["exempt or bred with domestic cat"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x39, "4/a/A", some 5⟩, [], true⟩,
    ⟨⟨x39, "4/a/B", some 6⟩, [], true⟩,
    ⟨⟨x39, "4/a/B/i", some 7⟩, [], true⟩,
    ⟨⟨x39, "4/a/B/ii", some 8⟩, [], true⟩,
    ⟨⟨x39, "4/b", some 9⟩, [⟨.definition, "small exotic feline", "Felidae member weighing 50 pounds or less", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 4, some 5, some 6, some 7, some 8, some 9]⟩

noncomputable def c_s609_345 : Coverage :=
  ⟨x40, [
    ⟨⟨x40, "1", some 0⟩, [], true⟩,
    ⟨⟨x40, "1/a", some 1⟩, [⟨.exemption, "wildlife rehabilitation center", "exempt from permit requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/b", some 2⟩, [⟨.exemption, "USDA-licensed facility or research facility", "exempt from permit requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/c", some 3⟩, [⟨.exemption, "exotic animal protection organization", "exempt from permit requirements", [], [], "not to exceed 30 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/d", some 4⟩, [⟨.exemption, "law enforcement agency", "exempt from permit requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/e", some 5⟩, [⟨.exemption, "licensed veterinary hospital or clinic", "exempt from permit requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/f", some 6⟩, [⟨.exemption, "qualifying educational facility housing Crocodylia", "exempt from permit requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/g", some 7⟩, [⟨.exemption, "emergency caretaker of exotic animal", "exempt from permit requirements", [], [], "not more than 48 hours", "", "", [], ""⟩,
        ⟨.duty, "emergency caretaker", "attempt contact with agency or center", [], [], "during 48-hour period", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/h", some 8⟩, [⟨.exemption, "disabled person possessing service monkey", "exempt from permit requirements", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x40, "1/h/A", some 9⟩, [], true⟩,
    ⟨⟨x40, "1/h/B", some 10⟩, [], true⟩,
    ⟨⟨x40, "1/h/C", some 11⟩, [], true⟩,
    ⟨⟨x40, "2", some 12⟩, [⟨.definition, "service monkey", "nonhuman primate of genus Cebus", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12]⟩

noncomputable def c_s609_351 : Coverage :=
  ⟨x41, [
    ⟨⟨x41, "1", some 0⟩, [⟨.power, "State Department of Agriculture", "issue permit to keep exotic animal", [], [], "within 90 days after 1/1/2010", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "2", some 1⟩, [⟨.power, "State Department of Agriculture", "issue permit to possess exotic animal", [], [], "within one year of 1/1/2010", "", "", [], ""⟩], true⟩,
    ⟨⟨x41, "3", some 2⟩, [⟨.power, "State Department of Agriculture", "charge fee to issue or renew permit", [], [], "", "up to $100", "", [], ""⟩,
        ⟨.effect, "permit or renewal", "valid for two years", [], [], "", "2 years", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s609_355 : Coverage :=
  ⟨x42, [
    ⟨⟨x42, "", none⟩, [⟨.power, "State Department of Agriculture", "issue permit upon federal license lapse", ["all conditions in (1)-(4) met"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x42, "1", some 0⟩, [], true⟩,
    ⟨⟨x42, "2", some 1⟩, [], true⟩,
    ⟨⟨x42, "3", some 2⟩, [], true⟩,
    ⟨⟨x42, "4", some 3⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3]⟩

noncomputable def c_s609_405 : Coverage :=
  ⟨x43, [
    ⟨⟨x43, "1", some 0⟩, [⟨.prohibition, "city, county, facility, or humane society", "destroy dog or cat without approved substance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x43, "2", some 1⟩, [⟨.permission, "city, county, facility, or humane society", "use reasonable appropriate alternative method", ["animal poses imminent threat"], [], "", "", "", [], ""⟩,
        ⟨.power, "Oregon State Veterinary Medical Examining Board", "review alternative destruction method", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s609_410 : Coverage :=
  ⟨x44, [
    ⟨⟨x44, "1/a", some 1⟩, [⟨.duty, "research facility", "offer dog or cat for adoption", [], ["euthanasia required for health/safety/research"], "before euthanizing", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "1/b", some 2⟩, [⟨.duty, "research facility", "use veterinarian to determine adoptability", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "1/c", some 3⟩, [⟨.power, "research facility", "determine if other animals are adoptable", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x44, "1/d/A", some 5⟩, [⟨.power, "research facility", "establish and maintain private adoption process", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "1/d/B", some 6⟩, [⟨.power, "research facility", "offer dog or cat to animal shelter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "1/d/C", some 7⟩, [⟨.power, "research facility", "enter written agreement with animal shelter", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "2", some 8⟩, [⟨.exemption, "research facility", "immune from civil liability for transfer", ["acted in good faith"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "3/a", some 10⟩, [⟨.duty, "non-public research facility", "submit annual report to Secretary", [], [], "not later than December 31", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "3/a/A", some 11⟩, [], true⟩,
    ⟨⟨x44, "3/a/B", some 12⟩, [], true⟩,
    ⟨⟨x44, "3/a/C", some 13⟩, [], true⟩,
    ⟨⟨x44, "3/a/D", some 14⟩, [], true⟩,
    ⟨⟨x44, "3/a/E", some 15⟩, [], true⟩,
    ⟨⟨x44, "3/b", some 16⟩, [⟨.effect, "reports received by Secretary", "confidential and exempt from public disclosure", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "Secretary of State", "make aggregate data available upon request", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "4", some 17⟩, [], true⟩,
    ⟨⟨x44, "4/a", some 18⟩, [⟨.definition, "animal shelter", "organization providing shelter or placing animals", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "4/a/A", some 19⟩, [], true⟩,
    ⟨⟨x44, "4/a/B", some 20⟩, [], true⟩,
    ⟨⟨x44, "4/a/B/i", some 21⟩, [], true⟩,
    ⟨⟨x44, "4/a/B/ii", some 22⟩, [], true⟩,
    ⟨⟨x44, "4/b", some 23⟩, [⟨.definition, "laboratory research", "research, tests, or experiments conducted", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x44, "4/c", some 24⟩, [⟨.definition, "research facility", "higher education institution or laboratory research facility", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24]⟩

noncomputable def c_s609_411 : Coverage :=
  ⟨x45, [
    ⟨⟨x45, "", none⟩, [⟨.effect, "federal requirements", "supersede inconsistent provisions of ORS 609.410", [], [], "", "", "", [], ""⟩], true⟩],
    [none]⟩

noncomputable def c_s609_415 : Coverage :=
  ⟨x46, [
    ⟨⟨x46, "1", some 0⟩, [], true⟩,
    ⟨⟨x46, "1/a", some 1⟩, [⟨.definition, "Animal", "nonhuman mammal, bird, reptile, amphibian or fish", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "1/b", some 2⟩, [⟨.definition, "Animal rescue entity", "entity keeping custody of 10+ animals and soliciting donations", [], ["veterinary facility"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "1/c", some 3⟩, [⟨.definition, "Enforcing agency", "State Veterinarian", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2", some 4⟩, [], true⟩,
    ⟨⟨x46, "2/a", some 5⟩, [], true⟩,
    ⟨⟨x46, "2/a/A", some 6⟩, [⟨.duty, "animal rescue entity", "record animal's birth date or approximate age", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2/a/B", some 7⟩, [⟨.duty, "animal rescue entity", "record acquisition date and animal source", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2/a/C", some 8⟩, [⟨.duty, "animal rescue entity", "record number of offspring produced while possessed", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2/a/D", some 9⟩, [⟨.duty, "animal rescue entity", "record animal disposition details and recipient information", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2/a/E", some 10⟩, [⟨.duty, "animal rescue entity", "record intake source, date, age, sex, breed, weight", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2/a/F", some 11⟩, [⟨.duty, "animal rescue entity", "maintain photograph taken within 24 intake hours", [], [], "within 24 hours of intake", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "2/b", some 12⟩, [⟨.duty, "animal rescue entity", "permit record inspection and furnish required reports", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "3", some 13⟩, [], true⟩,
    ⟨⟨x46, "3/a", some 14⟩, [⟨.duty, "animal rescue entity", "obtain license issued by enforcing agency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "3/b", some 15⟩, [⟨.duty, "animal rescue entity", "pay reasonable license or renewal fee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "4", some 16⟩, [⟨.prohibition, "enforcing agency", "issue or renew license without entity compliance", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "5", some 17⟩, [⟨.permission, "animal rescue entity", "transfer license with written consent of agency", ["transferee qualifies and lacks unpaid debt"], [], "", "", "", [], ""⟩,
        ⟨.duty, "transferee", "submit signed release for background investigation", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "enforcing agency", "conduct background investigation of transferee", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "6", some 18⟩, [⟨.duty, "license applicant", "demonstrate animal rescue entity complies with law", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "7", some 19⟩, [⟨.effect, "animal rescue entity", "subject to inspection under ORS 609.420", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "8/a", some 21⟩, [⟨.penalty, "violator of section", "civil penalties, impoundment, license revocation, $500 fine", [], [], "", "up to $500", "", [], ""⟩], true⟩,
    ⟨⟨x46, "8/b", some 22⟩, [], true⟩,
    ⟨⟨x46, "8/b/A", some 23⟩, [⟨.duty, "enforcing agency", "adopt rules ensuring violation notice before penalty", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "8/b/B", some 24⟩, [⟨.duty, "enforcing agency", "adopt rules allowing hearing before penalty imposition", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "8/b/C", some 25⟩, [⟨.duty, "enforcing agency", "adopt rules allowing judicial review of penalty", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x46, "9", some 26⟩, [⟨.appropriation, "enforcing agency", "moneys raised dedicated to operations under sections", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 21, some 22, some 23, some 24, some 25, some 26]⟩

noncomputable def c_s609_420 : Coverage :=
  ⟨x47, [
    ⟨⟨x47, "1", some 0⟩, [⟨.power, "authorized representative", "visit and conduct on-site investigation of premises", ["reason to believe entity operates unlicensed"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "2", some 1⟩, [⟨.power, "authorized representative", "conduct on-site investigation of licensed premises", [], [], "at any reasonable time", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "3", some 2⟩, [⟨.duty, "authorized representative", "conduct on-site investigation upon credible serious complaint", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "agency investigation", "limited to determining failure to comply", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "4", some 3⟩, [⟨.duty, "state agency", "notify enforcing agency of complaints and actions", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "5", some 4⟩, [⟨.duty, "licensed animal rescue entity", "permit record inspection and furnish reports", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x47, "6", some 5⟩, [⟨.duty, "enforcing agency", "seize animal cruelty evidence and report violation", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "animal cruelty evidence", "presumed admissible in subsequent criminal proceeding", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5]⟩

noncomputable def c_s609_425 : Coverage :=
  ⟨x48, [
    ⟨⟨x48, "1", some 0⟩, [], true⟩,
    ⟨⟨x48, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x48, "1/a/A", some 2⟩, [⟨.definition, "Animal holding agency", "licensed rescue entity open five days weekly", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "1/a/B", some 3⟩, [⟨.definition, "Animal holding agency", "licensed rescue entity contracted by local agency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "1/b", some 4⟩, [⟨.definition, "Cat", "Felis catus or hybrid of species", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "1/c", some 5⟩, [⟨.definition, "Nonprofit organization", "organization described in IRC 501(c)(3) tax-exempt", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "2", some 6⟩, [⟨.exemption, "animal holding agency or agent", "immune from civil liability for section conduct", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "3", some 7⟩, [], true⟩,
    ⟨⟨x48, "3/a", some 8⟩, [⟨.duty, "animal holding agency", "record identity and contact of transferring person", [], [], "upon taking possession", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "3/b", some 9⟩, [⟨.duty, "animal holding agency", "verify if transferring person believes cat unowned", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "4", some 10⟩, [], true⟩,
    ⟨⟨x48, "4/a/A", some 12⟩, [⟨.duty, "animal holding agency", "keep cat in facility meeting department rules", ["transferor believes cat unowned"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "4/a/B", some 13⟩, [⟨.permission, "animal holding agency", "keep cat in foster program", ["cat is pregnant, nursing or neonatal"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "4/b", some 14⟩, [⟨.duty, "animal holding agency", "post website description, photo, found date, location", [], [], "within 24 hours of possession", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "4/c", some 15⟩, [⟨.duty, "animal holding agency", "report to municipal animal control agency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "4/d", some 16⟩, [⟨.duty, "animal holding agency", "take reasonable steps to notify cat owner", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "5/a", some 18⟩, [], true⟩,
    ⟨⟨x48, "5/a/A", some 19⟩, [⟨.duty, "animal holding agency", "keep unlicensed cat at least three days", [], [], "at least 3 business days", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "5/a/B", some 20⟩, [⟨.duty, "animal holding agency", "keep licensed cat at least five days", [], [], "at least 5 business days", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "5/b", some 21⟩, [⟨.definition, "business day", "day animal holding agency open to public", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "6", some 22⟩, [⟨.duty, "animal holding agency", "provide notice containing details to identified owner", [], [], "as soon as is practicable", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "6/a", some 23⟩, [], true⟩,
    ⟨⟨x48, "6/b", some 24⟩, [], true⟩,
    ⟨⟨x48, "6/c", some 25⟩, [], true⟩,
    ⟨⟨x48, "7", some 26⟩, [⟨.effect, "animal holding agency", "becomes owner of cat after holding period", ["owner fails to redeem", "notice provided"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "8", some 27⟩, [⟨.power, "animal holding agency", "dispose of cat through any lawful means", [], [], "upon taking ownership", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "9/a", some 29⟩, [⟨.duty, "animal holding agency", "provide necessary medical care during holding period", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "9/b", some 30⟩, [⟨.duty, "animal holding agency", "provide species-appropriate preventative health care", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x48, "10", some 31⟩, [⟨.duty, "animal holding agency", "keep required records for at least year", [], [], "at least 1 year", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 12, some 13, some 14, some 15, some 16, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 29, some 30, some 31]⟩

noncomputable def c_s609_500 : Coverage :=
  ⟨x49, [
    ⟨⟨x49, "", none⟩, [], true⟩,
    ⟨⟨x49, "1", some 0⟩, [⟨.definition, "Animal control officer", "person operating under government authority for animal care", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x49, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x49, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x49, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x49, "2", some 5⟩, [⟨.definition, "Animal dealer", "person acquiring dog or cat to resell", [], ["subsections 2/a to 2/h"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "2/a", some 6⟩, [], true⟩,
    ⟨⟨x49, "2/b", some 7⟩, [], true⟩,
    ⟨⟨x49, "2/c", some 8⟩, [], true⟩,
    ⟨⟨x49, "2/d", some 9⟩, [], true⟩,
    ⟨⟨x49, "2/e", some 10⟩, [], true⟩,
    ⟨⟨x49, "2/f", some 11⟩, [], true⟩,
    ⟨⟨x49, "2/g", some 12⟩, [], true⟩,
    ⟨⟨x49, "2/h", some 13⟩, [], true⟩,
    ⟨⟨x49, "3", some 14⟩, [⟨.definition, "Animal shelter", "person operating facility for animal care or protection", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "3/a", some 15⟩, [], true⟩,
    ⟨⟨x49, "3/b", some 16⟩, [], true⟩,
    ⟨⟨x49, "3/c", some 17⟩, [], true⟩,
    ⟨⟨x49, "4", some 18⟩, [⟨.definition, "Companion animal", "dog or cat possessed for specified purposes", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "5", some 19⟩, [⟨.definition, "Person", "human being or legal entity", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "6", some 20⟩, [⟨.definition, "Research facility", "person investigating living organisms or manufacturing disease products", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x49, "6/a", some 21⟩, [], true⟩,
    ⟨⟨x49, "6/b", some 22⟩, [], true⟩],
    [none, some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22]⟩

noncomputable def c_s609_505 : Coverage :=
  ⟨x50, [
    ⟨⟨x50, "1", some 0⟩, [], true⟩,
    ⟨⟨x50, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x50, "1/b", some 2⟩, [⟨.prohibition, "animal dealer", "obtain companion animal not raised on premises", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "2", some 3⟩, [⟨.penalty, "violator", "Class A misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x50, "3", some 4⟩, [⟨.right, "animal dealer", "affirmative defense if delivering animal within 24h", [], [], "within 24 hours of acquisition", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s609_510 : Coverage :=
  ⟨x51, [
    ⟨⟨x51, "1", some 0⟩, [⟨.duty, "animal dealer", "establish and maintain records on dogs and cats", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x51, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x51, "1/c", some 3⟩, [], true⟩,
    ⟨⟨x51, "1/d", some 4⟩, [], true⟩,
    ⟨⟨x51, "1/e", some 5⟩, [], true⟩,
    ⟨⟨x51, "1/f", some 6⟩, [], true⟩,
    ⟨⟨x51, "2", some 7⟩, [⟨.duty, "animal dealer", "forward records and $1 fee to department", [], [], "within 24 hours of acquisition; a:$1 per animal", "", "", [], ""⟩], true⟩,
    ⟨⟨x51, "3", some 8⟩, [⟨.duty, "State Department of Agriculture", "maintain reports and provide public inspection and inquiries", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s609_515 : Coverage :=
  ⟨x52, [
    ⟨⟨x52, "", none⟩, [⟨.duty, "animal dealer", "maintain possession for at least 10 days", [], ["returned to owner", "delivered to shelter"], "at least 10 days", "", "", [], ""⟩], true⟩,
    ⟨⟨x52, "1", some 0⟩, [], true⟩,
    ⟨⟨x52, "2", some 1⟩, [], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s609_520 : Coverage :=
  ⟨x53, [
    ⟨⟨x53, "1/a", some 1⟩, [⟨.duty, "animal dealer", "permit inspection of records and location", [], [], "normal business hours", "", "", [], ""⟩,
        ⟨.power, "animal dealer", "require documentation person owns companion animal", [], [], "", "", "", [], ""⟩,
        ⟨.right, "person", "accompanied by animal control officer during inspection", [], [], "", "", "", [], ""⟩,
        ⟨.right, "person", "demand inspection only for own companion animal", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "person", "allowed at most three weekly inspections", [], [], "up to 6 weeks; a:up to 3 inspections per week", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "1/b", some 2⟩, [⟨.right, "person", "prove ownership by providing specified records", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "1/b/A", some 3⟩, [], true⟩,
    ⟨⟨x53, "1/b/B", some 4⟩, [], true⟩,
    ⟨⟨x53, "1/b/C", some 5⟩, [], true⟩,
    ⟨⟨x53, "1/b/D", some 6⟩, [], true⟩,
    ⟨⟨x53, "1/b/E", some 7⟩, [], true⟩,
    ⟨⟨x53, "1/b/F", some 8⟩, [], true⟩,
    ⟨⟨x53, "2/a", some 10⟩, [], true⟩,
    ⟨⟨x53, "2/a/A", some 11⟩, [⟨.duty, "animal dealer", "turn dog or cat over to owner", ["proof of ownership and expense payment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "2/a/B", some 12⟩, [⟨.duty, "animal dealer", "turn dog or cat over to shelter", ["dispute over identification or expenses"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "2/b", some 13⟩, [⟨.power, "circuit court", "designate third party as impartial adjudicator", ["unresolved dispute", "upon petition"], [], "", "", "", [], ""⟩,
        ⟨.duty, "person or dealer", "release dog or cat according to decision", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "person", "pay dealer direct expenses if decision favorable", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "losing party", "pay shelter expenses incurred during dispute", [], [], "", "", "", [], ""⟩,
        ⟨.exemption, "petition to circuit court", "no filing or other fees apply", [], [], "", "", "", [], ""⟩,
        ⟨.procedure, "circuit court", "process matter informally and expeditiously", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "2/c", some 14⟩, [⟨.penalty, "animal dealer", "Class A misdemeanor for failure to turn over", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x53, "3", some 15⟩, [⟨.power, "law enforcement officers", "conduct routine inspections during business hours", [], [], "", "", "", [], ""⟩], true⟩],
    [some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 10, some 11, some 12, some 13, some 14, some 15]⟩

noncomputable def c_s609_650 : Coverage :=
  ⟨x54, [
    ⟨⟨x54, "", none⟩, [⟨.purpose, "Legislative Assembly", "findings on animal cruelty and domestic violence link", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x54, "1", some 0⟩, [], true⟩,
    ⟨⟨x54, "2", some 1⟩, [], true⟩],
    [none, some 0, some 1]⟩

noncomputable def c_s609_652 : Coverage :=
  ⟨x55, [
    ⟨⟨x55, "", none⟩, [], true⟩,
    ⟨⟨x55, "1/a", some 1⟩, [⟨.definition, "Aggravated animal abuse", "animal abuse described in ORS 167.322", [], ["good animal husbandry or ORS 167.335"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "1/b", some 2⟩, [], true⟩,
    ⟨⟨x55, "1/b/A", some 3⟩, [], true⟩,
    ⟨⟨x55, "1/b/B", some 4⟩, [], true⟩,
    ⟨⟨x55, "2", some 5⟩, [⟨.definition, "Law enforcement agency", "specified police department, sheriff, state police, or agency", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "2/a", some 6⟩, [], true⟩,
    ⟨⟨x55, "2/b", some 7⟩, [], true⟩,
    ⟨⟨x55, "2/c", some 8⟩, [], true⟩,
    ⟨⟨x55, "2/d", some 9⟩, [], true⟩,
    ⟨⟨x55, "2/e", some 10⟩, [], true⟩,
    ⟨⟨x55, "2/f", some 11⟩, [], true⟩,
    ⟨⟨x55, "3", some 12⟩, [⟨.definition, "Public or private official", "specified professional, employee, official, or legislator", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x55, "3/a", some 13⟩, [], true⟩,
    ⟨⟨x55, "3/b", some 14⟩, [], true⟩,
    ⟨⟨x55, "3/c", some 15⟩, [], true⟩,
    ⟨⟨x55, "3/d", some 16⟩, [], true⟩,
    ⟨⟨x55, "3/e", some 17⟩, [], true⟩,
    ⟨⟨x55, "3/f", some 18⟩, [], true⟩,
    ⟨⟨x55, "3/g", some 19⟩, [], true⟩,
    ⟨⟨x55, "3/h", some 20⟩, [], true⟩,
    ⟨⟨x55, "3/i", some 21⟩, [], true⟩,
    ⟨⟨x55, "3/j", some 22⟩, [], true⟩,
    ⟨⟨x55, "3/k", some 23⟩, [], true⟩,
    ⟨⟨x55, "3/L", some 24⟩, [], true⟩,
    ⟨⟨x55, "3/m", some 25⟩, [], true⟩,
    ⟨⟨x55, "3/n", some 26⟩, [], true⟩,
    ⟨⟨x55, "3/o", some 27⟩, [], true⟩,
    ⟨⟨x55, "3/p", some 28⟩, [], true⟩,
    ⟨⟨x55, "3/q", some 29⟩, [], true⟩,
    ⟨⟨x55, "3/r", some 30⟩, [], true⟩,
    ⟨⟨x55, "3/s", some 31⟩, [], true⟩,
    ⟨⟨x55, "3/t", some 32⟩, [], true⟩],
    [none, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16, some 17, some 18, some 19, some 20, some 21, some 22, some 23, some 24, some 25, some 26, some 27, some 28, some 29, some 30, some 31, some 32]⟩

noncomputable def c_s609_654 : Coverage :=
  ⟨x56, [
    ⟨⟨x56, "1", some 0⟩, [⟨.permission, "public or private official", "report suspected aggravated animal abuse immediately", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "2", some 1⟩, [⟨.procedure, "public or private official", "report orally or in writing to law enforcement", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x56, "2/a", some 2⟩, [], true⟩,
    ⟨⟨x56, "2/b", some 3⟩, [], true⟩,
    ⟨⟨x56, "2/c", some 4⟩, [], true⟩,
    ⟨⟨x56, "2/d", some 5⟩, [], true⟩,
    ⟨⟨x56, "2/e", some 6⟩, [], true⟩,
    ⟨⟨x56, "2/f", some 7⟩, [], true⟩,
    ⟨⟨x56, "3", some 8⟩, [⟨.exemption, "public or private official", "immune from civil or criminal proceeding", ["acts in good faith with reasonable grounds"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8]⟩

noncomputable def c_s609_656 : Coverage :=
  ⟨x57, [
    ⟨⟨x57, "1", some 0⟩, [], true⟩,
    ⟨⟨x57, "1/a", some 1⟩, [], true⟩,
    ⟨⟨x57, "1/a/A", some 2⟩, [⟨.definition, "abuse or neglect", "animal abuse in the second degree", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "1/a/B", some 3⟩, [⟨.definition, "abuse or neglect", "animal abuse in the first degree", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "1/a/C", some 4⟩, [⟨.definition, "abuse or neglect", "aggravated animal abuse in first degree", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "1/a/D", some 5⟩, [⟨.definition, "abuse or neglect", "animal neglect in the second degree", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "1/a/E", some 6⟩, [⟨.definition, "abuse or neglect", "animal neglect in the first degree", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "1/b", some 7⟩, [⟨.definition, "regulated social worker", "person authorized to perform regulated social work", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "2", some 8⟩, [⟨.permission, "regulated social worker DHS employee", "report suspected animal abuse or neglect", ["has reasonable cause"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "3", some 9⟩, [⟨.permission, "regulated social worker", "make report orally or in writing", [], [], "", "", "to law enforcement agency", [], ""⟩], true⟩,
    ⟨⟨x57, "3/a", some 10⟩, [⟨.procedure, "regulated social worker", "include name and description of each animal", ["known"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "3/b", some 11⟩, [⟨.procedure, "regulated social worker", "include address and phone of owner", ["known"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "3/c", some 12⟩, [⟨.procedure, "regulated social worker", "include nature and extent of abuse", ["known"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "3/d", some 13⟩, [⟨.procedure, "regulated social worker", "include evidence of previous abuse", ["known"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "3/e", some 14⟩, [⟨.procedure, "regulated social worker", "include explanation given for abuse", ["known"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "3/f", some 15⟩, [⟨.procedure, "regulated social worker", "include other helpful information", ["known"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x57, "4", some 16⟩, [⟨.exemption, "regulated social worker", "not liable in civil or criminal proceeding", ["good faith report", "reasonable grounds"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10, some 11, some 12, some 13, some 14, some 15, some 16]⟩

noncomputable def c_s609_805 : Coverage :=
  ⟨x58, [
    ⟨⟨x58, "1", some 0⟩, [], true⟩,
    ⟨⟨x58, "1/a", some 1⟩, [⟨.prohibition, "person", "obtain false registration or transfer certificate", ["false representation with intent to defraud"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "1/b", some 2⟩, [⟨.prohibition, "person", "give false pedigree of animal", ["knowingly and with intent to defraud"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "1/c", some 3⟩, [⟨.prohibition, "person", "spoliate destroy or encumber registration certificates", ["during mortgage lien or charge"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x58, "2", some 4⟩, [⟨.penalty, "violator", "Class B misdemeanor", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2, some 3, some 4]⟩

noncomputable def c_s609_815 : Coverage :=
  ⟨x59, [
    ⟨⟨x59, "1", some 0⟩, [⟨.definition, "dog", "member or hybrid of Canis lupus familiaris", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x59, "2", some 1⟩, [⟨.duty, "person possessing 75+ dogs", "have individuals on site to care", [], [], "at least eight hours daily", "at least 75 dogs", "", [], ""⟩,
        ⟨.duty, "person possessing 75+ dogs", "maintain ratio of individuals to dogs", [], [], "", "max 75 dogs to 1", "", [], ""⟩], true⟩],
    [some 0, some 1]⟩

noncomputable def c_s609_990 : Coverage :=
  ⟨x60, [
    ⟨⟨x60, "1", some 0⟩, [⟨.penalty, "violator of specified statutes", "Class B violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x60, "2", some 1⟩, [⟨.penalty, "violator maintaining public nuisance", "Class B violation", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x60, "3/a", some 3⟩, [⟨.penalty, "violator of ORS 609.098", "Class A misdemeanor", [], ["dog kills a person"], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x60, "3/b", some 4⟩, [⟨.penalty, "violator of ORS 609.098", "Class C felony", ["dog kills a person"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x60, "3/c", some 5⟩, [⟨.duty, "court", "order dangerous dog killed humanely", ["keeper violates ORS 609.098"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x60, "4", some 6⟩, [⟨.penalty, "violator of ORS 609.405", "Class C misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x60, "5", some 7⟩, [⟨.power, "court", "order restitution for injury death damage", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "order violator pay dog impoundment cost", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x60, "6", some 8⟩, [⟨.power, "court", "impose reasonable restrictions on keeping dog", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "keeper", "pay cost of complying with restrictions", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "order potentially dangerous dog killed humanely", [], [], "", "", "", [], ""⟩,
        ⟨.duty, "court", "consider ORS 609.093 factors; issue findings", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x60, "7", some 9⟩, [⟨.prohibition, "state or local authority", "kill dog during appeal process", ["advance impoundment payment made"], [], "", "", "", [], ""⟩,
        ⟨.permission, "state or local authority", "kill dog during appeal period", ["keeper fails advance impoundment payment"], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x60, "8", some 10⟩, [⟨.power, "court", "issue search warrant for dog's location", ["probable cause dog at property"], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 3, some 4, some 5, some 6, some 7, some 8, some 9, some 10]⟩

noncomputable def c_s609_992 : Coverage :=
  ⟨x61, [
    ⟨⟨x61, "1", some 0⟩, [⟨.penalty, "violator of ORS 609.341", "Class B misdemeanor", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x61, "2", some 1⟩, [⟨.power, "court", "require forfeiture of rights in exotic animal", [], [], "", "", "", [], ""⟩,
        ⟨.power, "court", "require defendant repay reasonable care costs", [], [], "", "", "", [], ""⟩], true⟩,
    ⟨⟨x61, "3", some 2⟩, [⟨.power, "court", "order forfeited rights given to appropriate entity", [], [], "", "", "", [], ""⟩,
        ⟨.right, "entity receiving forfeited rights", "resell or dispose of exotic animal", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "transfer of rights under subsection", "constitutes transfer of ownership", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def c_s609_994 : Coverage :=
  ⟨x62, [
    ⟨⟨x62, "1", some 0⟩, [⟨.penalty, "violator", "specific fine violation", [], [], "", "max fine $50000", "", [], ""⟩], true⟩,
    ⟨⟨x62, "2", some 1⟩, [⟨.right, "person", "cause of action for compensatory damages", [], [], "", "", "", [], ""⟩,
        ⟨.effect, "companion animal", "minimum pecuniary value is $250", [], [], "", "$250", "", [], ""⟩], true⟩,
    ⟨⟨x62, "3", some 2⟩, [⟨.power, "circuit court", "enjoin violation, issue warrants, take actions", [], [], "", "", "", [], ""⟩], true⟩],
    [some 0, some 1, some 2]⟩

noncomputable def all : List Coverage := [c_s609_015, c_s609_020, c_s609_030, c_s609_035, c_s609_060, c_s609_090, c_s609_093, c_s609_095, c_s609_098, c_s609_100, c_s609_105, c_s609_110, c_s609_115, c_s609_125, c_s609_135, c_s609_140, c_s609_150, c_s609_153, c_s609_155, c_s609_156, c_s609_158, c_s609_161, c_s609_162, c_s609_163, c_s609_165, c_s609_166, c_s609_167, c_s609_168, c_s609_169, c_s609_170, c_s609_180, c_s609_190, c_s609_205, c_s609_305, c_s609_309, c_s609_312, c_s609_325, c_s609_329, c_s609_335, c_s609_341, c_s609_345, c_s609_351, c_s609_355, c_s609_405, c_s609_410, c_s609_411, c_s609_415, c_s609_420, c_s609_425, c_s609_500, c_s609_505, c_s609_510, c_s609_515, c_s609_520, c_s609_650, c_s609_652, c_s609_654, c_s609_656, c_s609_805, c_s609_815, c_s609_990, c_s609_992, c_s609_994]
/-- Every rule sits on a subdivision that exists, every place it cites exists, and every subdivision with words is accounted for. -/
theorem ok0 : [c_s609_015, c_s609_020, c_s609_030, c_s609_035, c_s609_060, c_s609_090, c_s609_093, c_s609_095, c_s609_098, c_s609_100, c_s609_105, c_s609_110, c_s609_115, c_s609_125, c_s609_135, c_s609_140, c_s609_150, c_s609_153, c_s609_155, c_s609_156, c_s609_158, c_s609_161, c_s609_162, c_s609_163, c_s609_165, c_s609_166, c_s609_167, c_s609_168, c_s609_169, c_s609_170, c_s609_180, c_s609_190, c_s609_205, c_s609_305, c_s609_309, c_s609_312, c_s609_325, c_s609_329, c_s609_335, c_s609_341, c_s609_345, c_s609_351, c_s609_355, c_s609_405, c_s609_410, c_s609_411, c_s609_415, c_s609_420, c_s609_425, c_s609_500].all (fun c => c.ok && c.complete) = true := by decide +kernel
theorem ok1 : [c_s609_505, c_s609_510, c_s609_515, c_s609_520, c_s609_650, c_s609_652, c_s609_654, c_s609_656, c_s609_805, c_s609_815, c_s609_990, c_s609_992, c_s609_994].all (fun c => c.ok && c.complete) = true := by decide +kernel

end States.OR.Rules.Code.T609.N0
