# Kit

The shared style kit for Tempo, Pitch, Verse and Later: design tokens, bundled Inter and Space Grotesk fonts,
light and dark themes (`prefers-color-scheme` and `data-theme`), accent choices (`data-accent`, teal by default),
and the common components (`.btn`, `.seg`, `.chip`, `.panel`, inputs).

- `kit.css`: the full kit (Tempo, Pitch, Verse)
- `kit.core.css`: tokens, fonts and base rules only, for apps with their own components (Later)
- `fonts/`: the bundled web fonts (Literata is only copied into apps that already have it: Verse and Later)

## Using it in an app

```
../kit/scripts/sync_kit.sh ../tempo/www/kit          # full kit
../kit/scripts/sync_kit.sh ../read-it-later/public/kit core
```

Each app keeps its own copy, so it works offline and builds without this repository. To change the look: edit the
kit here, then run the script for each app and commit the result there. Bump the app's service worker cache version.

Known trap: the kit's `h2` rule, heading font and `p{margin:0}` apply to every app that links it, so an app with its
own heading styles must override them.
