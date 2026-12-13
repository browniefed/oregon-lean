import LocusOR.CityBakerCity
import LocusOR.CityBrookings
import LocusOR.CityBurns
import LocusOR.CityCoosBay
import LocusOR.CityCorvallis
import LocusOR.CityEugene
import LocusOR.CityGaribaldi
import LocusOR.CityHeppner
import LocusOR.CityHermiston
import LocusOR.CityHillsboro
import LocusOR.CityHoodRiver
import LocusOR.CityJohnDay
import LocusOR.CityJoseph
import LocusOR.CityKlamathFalls
import LocusOR.CityLaGrande
import LocusOR.CityLaPine
import LocusOR.CityLebanon
import LocusOR.CityLincolnCity
import LocusOR.CityMadras
import LocusOR.CityMedford
import LocusOR.CityNewberg
import LocusOR.CityOntario
import LocusOR.CityPortland
import LocusOR.CityRoseburg
import LocusOR.CitySalem
import LocusOR.CityStHelens
import LocusOR.CityTheDalles
import LocusOR.CityWarrenton
import LocusOR.CityWestLinn
import LocusOR.CountyCrook
import LocusOR.CountyJosephine
import LocusOR.CountyLake
namespace LocusOR
def places : Array Collection := #[
  ⟨.city "baker-city", #[cityBakerCity]⟩,
  ⟨.city "brookings", #[cityBrookings]⟩,
  ⟨.city "burns", #[cityBurns]⟩,
  ⟨.city "coos-bay", #[cityCoosBay]⟩,
  ⟨.city "corvallis", #[cityCorvallis]⟩,
  ⟨.city "eugene", #[cityEugene]⟩,
  ⟨.city "garibaldi", #[cityGaribaldi]⟩,
  ⟨.city "heppner", #[cityHeppner]⟩,
  ⟨.city "hermiston", #[cityHermiston]⟩,
  ⟨.city "hillsboro", #[cityHillsboro]⟩,
  ⟨.city "hood-river", #[cityHoodRiver]⟩,
  ⟨.city "john-day", #[cityJohnDay]⟩,
  ⟨.city "joseph", #[cityJoseph]⟩,
  ⟨.city "klamath-falls", #[cityKlamathFalls]⟩,
  ⟨.city "la-grande", #[cityLaGrande]⟩,
  ⟨.city "la-pine", #[cityLaPine]⟩,
  ⟨.city "lebanon", #[cityLebanon]⟩,
  ⟨.city "lincoln-city", #[cityLincolnCity]⟩,
  ⟨.city "madras", #[cityMadras]⟩,
  ⟨.city "medford", #[cityMedford]⟩,
  ⟨.city "newberg", #[cityNewberg]⟩,
  ⟨.city "ontario", #[cityOntario]⟩,
  ⟨.city "portland", #[cityPortland]⟩,
  ⟨.city "roseburg", #[cityRoseburg]⟩,
  ⟨.city "salem", #[citySalem]⟩,
  ⟨.city "st-helens", #[cityStHelens]⟩,
  ⟨.city "the-dalles", #[cityTheDalles]⟩,
  ⟨.city "warrenton", #[cityWarrenton]⟩,
  ⟨.city "west-linn", #[cityWestLinn]⟩,
  ⟨.county "crook", #[countyCrook]⟩,
  ⟨.county "josephine", #[countyJosephine]⟩,
  ⟨.county "lake", #[countyLake]⟩
]
def lookup := lookupIn places
end LocusOR
