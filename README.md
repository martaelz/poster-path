# Poster Path

Build a walking route through the CHI posters, keep it private or make it public, and follow other people's tours.
A prototype for the CHI 2027 Digital Experience Competition.

**Live app:** https://martaelz.github.io/poster-path/

## What it does

- **Build a tour in three steps:** name it, choose posters, then set a pace and save. Topics are generated from the poster titles, and search results are listed in hall order.
- **Private or public:** a private tour is saved only in your browser. A public tour appears in Browse for everyone.
- **Follow a tour:** following adds someone's public tour to your own list and adds one to a public follower count. There are no names or accounts, so nobody can tell who follows what. Compare the tours you've walked with people you meet at the conference.
- **Routes that make sense in the hall:** posters are placed on a map of the four colour zones, routes are optimised to cut backtracking, and can be flipped.
- **One day per tour:** posters are on show on one day, so a tour with a poster from another day can't be saved until it is fixed.
- **Fairer coverage:** each poster shows how many tours include it. Suggestions favour posters that few tours cover. There are no ready-made tours.
- **Walk mode:** step through posters with location, abstract, links, notes and photos (kept on your device), mark stops visited, finish early and see what you missed. A remote switch hides the hall details and puts links first.
- **Accessibility:** readable typeface, larger text, light and dark mode, keyboard use, no drag and drop. It passes automated accessibility checks and has not yet been tested with screen-reader users.

## Run it

It is a single static page with no build step.

    python3 -m http.server
    # then open http://localhost:8000

Opening `index.html` straight from disk will not work, because it loads `data/snapshot.json`.

## Shared directory (Supabase)

Publishing and Browse use a small Supabase database.

- **Setup:** run `supabase-setup.sql` once in the Supabase SQL editor, switch on anonymous sign-ins, and set the project URL and publishable key at the top of the script in `index.html` (`SUPABASE`). The publishable key is designed to be public. Never commit a secret key.
- **Identity:** each browser gets a random anonymous ID. There are no names, emails, passwords or accounts.
- **What is public:** a published tour's title, description and posters, and a follower count. A follow is stored as a tour and a random ID, visible only to that browser.
- **Limits:** 20 published tours per browser ID. The database rejects tours containing name or email fields.
- **Moderation:** published tours can be removed in the Supabase dashboard (Table Editor, `tours`).
- **Keep-alive:** `.github/workflows/keepalive.yml` reads one row each day, because free Supabase projects pause after a quiet week.
- If the database is unavailable, publishing and Browse switch off, and tours can still be shared with a tour code.

## Known limits

- The map is a schematic based on a photo of the hall, not a floor plan.
- Poster locations are only available if the organisers provide them.
- No notifications. Public follower counts update when the page checks the database, every 25 seconds.

## Licences

Code: MIT, see `LICENSE`. Data: CC BY-NC-SA 4.0, see `DATA-LICENCE.md`. Fonts (Rubik and Atkinson Hyperlegible) are under the SIL Open Font License 1.1 and are hosted in `fonts/`. Privacy: see `PRIVACY.md`.
