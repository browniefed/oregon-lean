# Columns

- `id`
- `state`
- `family`
- `kind`
- `basis`
- `citation`
- `provision_id`
- `official_url`
- `words`
- `target_citation`
- `target_id`
- `explanation`
- `in_force`
- `lean_decl`
- `lean_file`
- `screen_note`
- `featured`
- `class`
- `subtype`
- `effect`
- `scope`
- `other_words`
- `act`
- `act_year`
- `confidence`
- `last_act`
- `last_act_year`
- `source`

`basis`: `proved` (a Lean theorem checks it from the official structure), `mechanical` (found by a fixed check and judged
on a reading of the words, not proved), `reading` (found in a reading and confirmed by a second reading; never proved).
`confidence` of `act`: `exact` (the section's history lists one act), `probable` (the act that repealed or moved the
cited provision), `origin` (the act that first enacted the section; `last_act` is the last that touched it).
