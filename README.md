# GLUE — Generic Lightweight Universal Engine

GLUE is a short, genre-agnostic tabletop RPG built around a single `3d6` roll, six stats (3–18), broad skills, and unified powers. It's meant to be easy to pick up, fast to run, and flexible enough for fantasy, modern/cyberpunk, or space opera without hauling around a brick of rules.

It started life as a 10-page constraint experiment and settled comfortably at 16 pages (including the cover, a one-page bestiary, starter scenarios, and a basic character sheet + quick-reference page).

## What's Inside

* **Core Mechanic:** `3d6 + Stat Bonus + Skill Level >= TN` with degrees of success, Advantage/Disadvantage (`4d6` drop lowest/highest), and zero modifier-stacking math.
* **Characters:** Six stats that double as damage/exertion pools, three starting Traits, and 11 broad Skills with mix-and-match stat pairings.
* **Action & Powers:** Simple attack/soak/spillover combat and a single `WILL`-fueled system for magic, psionics, and cyberware.
* **Gear & Bestiary:** Tier-based economy (no coin counting) and one-line stat blocks for Classic Fantasy, Modern Supernatural/Cyberpunk, and Space Opera.
* **GM Tools:** Pacing tips, milestone advancement, four starter scenarios, and a printable character sheet/quick-reference page.

## Repository Files

* `glue.md` — Source text for the rules.
* `style.css` — Print stylesheet for the PDF build.
* `Makefile` — Build script for generating ODT, HTML, and PDF outputs.
* `reference.odt` *(optional)* — Custom template used if present when building the ODT.

## Building

You'll need `pandoc` and `weasyprint` installed (and LibreOffice only if you want to tinker with the ODT template).

```bash
# Build ODT, HTML, and PDF
make

# Or build individual targets
make html
make pdf
make odt

# Remove generated files
make clean
```

The PDF target builds from `glue.html` via WeasyPrint (`weasyprint glue.html glue.pdf -s style.css --encoding utf-8`).

## AI Disclaimer

This project utilised AI during its development.

## License

Released into the public domain under **CC0 1.0 Universal**. Copy, modify, hack, print, and share it however you like.