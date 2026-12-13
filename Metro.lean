import Portland.Corpus
import Metro.Sections
import Portland.Corpus.Beaverton
import Portland.Corpus.HappyValley
import Portland.Corpus.Hillsboro
import Portland.Corpus.Milwaukie
import Portland.Corpus.LakeOswego
import Portland.Corpus.Tigard
import Portland.Corpus.Fairview
import Portland.Corpus.Cornelius
import Portland.Corpus.ForestGrove
import Portland.Corpus.Gladstone
import Portland.Corpus.WestLinn
import Portland.Corpus.OregonCity
import Portland.Corpus.Sherwood
import Portland.Corpus.Troutdale
import Portland.Corpus.Tualatin
import Portland.Corpus.Wilsonville
import Portland.Corpus.Clackamas
import Portland.Corpus.Gresham
import Portland.Corpus.GreshamSections

namespace Metro
open Portland.Corpus

def localities : Array Collection := #[
  portland,
  ⟨.city "beaverton", #[beaverton]⟩,
  ⟨.city "happy-valley", #[happyValley]⟩,
  ⟨.city "hillsboro", #[hillsboro]⟩,
  ⟨.city "milwaukie", #[milwaukie]⟩,
  ⟨.city "lake-oswego", #[lakeOswego]⟩,
  ⟨.city "tigard", #[tigard]⟩,
  ⟨.city "fairview", #[fairview]⟩,
  ⟨.city "cornelius", #[cornelius]⟩,
  ⟨.city "forest-grove", #[forestGrove]⟩,
  ⟨.city "gladstone", #[gladstone]⟩,
  ⟨.city "west-linn", #[westLinn]⟩,
  ⟨.city "oregon-city", #[oregonCity]⟩,
  ⟨.city "sherwood", #[sherwood]⟩,
  ⟨.city "troutdale", #[troutdale]⟩,
  ⟨.city "tualatin", #[tualatin]⟩,
  ⟨.city "wilsonville", #[wilsonville]⟩,
  ⟨.county "clackamas", #[clackamas]⟩,
  ⟨.city "gresham", #[gresham, greshamSections]⟩
]

def lookup (place : Jurisdiction) (key : String) (edition : Oregon.RuleEdition := .january2026) :=
  lookupIn (localities.push (Oregon.collection edition)) place key

end Metro
