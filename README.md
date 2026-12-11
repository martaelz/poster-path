# Poster Path

Build a walking route through the CHI posters, then walk it on your own or with a guide.
A prototype for the CHI 2027 Digital Experience Competition.

**Live app:** _add your GitHub Pages URL here_

## What it does

- **Build a tour in three steps:** name it, choose posters, then choose how it runs.
- **Curator or guide:** a curator shares a route that people walk on their own at any time. A guide walks it with people at a set time, with a group size, contact and access notes.
- **Routes that make sense in the hall:** posters are placed on a map of the four colour zones. Routes are optimised to cut backtracking, and can be flipped.
- **One day per tour:** posters are on show on one day, so a tour is checked and blocked if any poster is on another day.
- **Fairer coverage:** each poster shows how many tours include it. Suggestions favour posters that few tours include, so every poster gets some attention. There are no ready-made tours to copy.
- **Walk mode:** step through posters with location, abstract, links, notes and photos (kept on your device), mark stops visited, finish early and see what you missed.
- **Remote walking:** a switch hides locations and the map and puts links to each poster first.
- **Reminders:** guided walks link to Google Calendar and Outlook, with a "Coming up" banner while the app is open.
- **Accessibility:** readable typeface, larger text, dark mode, keyboard use, no drag and drop, access notes for guides. It has not yet been tested with a screen reader.

## Run it

It is a single static page with no build step.

    python3 -m http.server
    # then open http://localhost:8000

Opening `index.html` straight from disk will not work, because it loads `data/snapshot.json`.

To use a live programme feed, set `FEED` near the top of the script in `index.html`.

## Known limits

- **The shared directory needs a backend.** The Browse tab, "tell the guide" and the crowding check use a shared database that is not part of this static version, so Browse is empty here. Tours can still be shared with a tour code. The directory code is isolated in the `Dir` object so a real backend (for example Supabase or Firebase) can replace it.
- No email or push notifications. Reminders use calendar links.
- The map is a schematic based on a photo of the hall, not a floor plan.
- Poster locations are only available if the organisers provide them.

## Icon

`icon.svg` is the source, with `icon-512.png` and `icon-1024.png` exported from it.

## Licences

Code: MIT, see `LICENSE`. Data: CC BY-NC-SA 4.0, see `DATA-LICENCE.md`.
