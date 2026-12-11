# Data licence

The files in `data/` are **not** covered by the MIT licence in `LICENSE`.

`data/snapshot.json` is a trimmed copy of the CHI 2026 programme (titles, authors,
abstracts, links and session times for scheduled posters), plus each poster's day,
colour zone and number taken from the organisers' "CHI 2026 In-person Poster
Locations" list.

- The programme data is licensed by ACM CHI under
  [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/):
  attribution, non-commercial, share-alike. This trimmed copy is a derivative and
  stays under the same licence.
- The poster location list came from the CHI organisers. Check its terms with them
  before relying on this repository for anything beyond the competition prototype.

Poster Path is designed to load the CHI 2027 programme instead; replace
`data/snapshot.json` (or set `FEED` in `index.html`) when it is published.
