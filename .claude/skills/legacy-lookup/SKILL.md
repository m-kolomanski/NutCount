---
name: legacy-lookup
description: How to find and reuse logic from previous NutCount versions. Use before implementing or specifying any feature.
---
# Previous versions

Read with `git show <ref>:<path>`. Never check these branches out over your work. In a fresh clone, use `origin/<branch>`.

| Branch | What it is | Use it for |
|---|---|---|
| `main` | v0.8, jQuery, complete | Business logic |
| `v2` | React and Electron, unfinished | Stack, styling, locales, components |
| `v1` | Unfinished rewrite | Editing and soft delete in the catalogue |

| Feature | Where |
|---|---|
| Today, calculator, remaining | `main:js/today-page.js`, `v2:src/pages/ConsumedPage.jsx` |
| Dishes, portions, containers | `main:js/compose-dish-page.js` |
| Item search, keyboard navigation | `main:js/utils.js` |
| Copy an entry to today | `main:js/history-page.js` |
| Database | `main:js/dbmgr.js`, `v1:src/components/Dbmgr.js`, `v2:src/logic/DatabaseManager.js` |
| Colours, theme | `v2:src/styles/partials/_variables.scss`, `v2:src/contexts/ThemeContext.jsx` |
| Squirrel logo and icon | `v2:src/assets/logo.png`, `v2:src/assets/icon.ico` |

## Rules to keep
- Per 100g: `kcal = amount * value / 100`. Per piece: `kcal = amount * value`.
- "Other" entries: the amount is the calories.
- Remaining = burned - eaten - planned deficit.
- Dish net weight = total weight - container weight. Dish kcal per 100g = total kcal / net weight * 100.
- Entries store their calories when added, so later product changes do not alter history.
- Calculator result is rounded with `Math.round`, as in v0.8.

## Do not copy
- SQL built by joining strings (`main`)
- `new Date().toISOString()` for the current day (`v2`): it is UTC
- A database inside the application folder (all versions)
- IPC that calls any database method by name (`v2:main.js`)
- Items identified by name instead of ID (`main`)
- Categories and dish import/export (`main`): dropped from scope
