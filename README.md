# Rainmeter Game Launcher

A MediCat-style slide-out launcher for Rainmeter. Click a small circular
button and a themed panel glides up with category tabs (Games / Folders
/ Apps / All) and a grid of icons that launch whatever you point them
at — Steam games, Epic games, regular programs, folders, Windows Store
apps, even special shell locations like the Recycle Bin.

Built because desktop icons are ugly and the Windows Start Menu is
slow. Fully themable (colors, fonts, spacing, icon size) through a
single config file, with an auto-reflowing grid so items always pack
together with no gaps regardless of which category tab is active.

![screenshot placeholder - add your own once it's running](docs/screenshot.png)

## Features

- Slide-up animated panel with easing (not just a window snapping open)
- Four filter tabs: All / Games / Folders / Apps
- Auto-reflowing grid — items pack from the top-left with no gaps,
  no matter which tab is selected or how many items are in it
- One config file (`Variables.inc`) controls every color, font, and
  spacing value
- One config file (`Items.inc`) controls what you can launch — plain
  4-line entries, no scripting required to add or remove something
- Supports Steam URIs, Epic Games URIs, plain `.exe` paths, folders,
  Windows Store (UWP) apps, and special shell locations

## Installation

1. Download/clone this repo into your Rainmeter `Skins` folder, so you
   end up with `Documents\Rainmeter\Skins\GameLauncher\`
2. In Rainmeter, refresh all skins (tray icon → **Refresh all**)
3. In **Manage → Skins**, expand `GameLauncher` — you'll see **Panel**
   and **Toggle** as two separate entries. Load both.
4. Drag the circular toggle button wherever you want it on your desktop
5. Click it. Click it again to close it.

Optional: pin it to your taskbar instead of leaving it floating on the
desktop — see [Taskbar shortcut](#taskbar-shortcut-instead-of-a-floating-button) below.

## Adding your own games/folders/apps

Open `@Resources\Items.inc`. Every item is 4 lines:

```ini
Item1Icon=#@#Icons\your_icon.png
Item1Label=Your Game
Item1Action=[steam://rungameid/YOURGAMEID]
Item1Category=Games
```

**Action examples:**

| What | Action line |
|---|---|
| Steam game | `[steam://rungameid/255710]` (ID is in the game's store URL) |
| Regular program | `["C:\Path\To\Program.exe"]` |
| Folder | `["C:\Path\To\Folder"]` or `["%USERPROFILE%\Downloads"]` |
| Epic Games title | `[com.epicgames.launcher://apps/{namespace}:{catalog}:{artifact}?action=launch]` |
| Windows Store / UWP app | `["C:\Windows\explorer.exe" shell:AppsFolder\PackageName!App]` |
| Recycle Bin | `["C:\Windows\explorer.exe" shell:RecycleBinFolder]` |

`Category` must be exactly `Games`, `Folders`, or `Apps`. There are 16
slots (`Item1`–`Item16`); unused ones are left blank and simply don't
render. Bump `ItemCount` in `Animate.lua` if you need more than 16.

After editing, refresh Rainmeter (or click the toggle twice) to see
the change — no full reload needed for content/theme edits, only for
structural changes.

## Theming

Everything visual lives in `@Resources\Variables.inc`:

- `ColorAccent` — the single highest-impact value. Drives the active
  tab, hover borders, and toggle outline. Change this one line and
  the whole thing shifts character.
- `ColorBG`, `ColorHeaderBG`, `ColorItemBG` — background layers
- `FontFace` / `FontFaceHeader` — any font installed on your system,
  or drop `.ttf`/`.otf` files into `@Resources\Fonts\` to bundle a
  font with the skin instead of installing it system-wide
- `IconSize`, `ItemSpacingX/Y`, `GridCols` — grid density
- `AnimationEase` — lower = slower/smoother glide, higher = snappier

## Taskbar shortcut instead of a floating button

If you'd rather not have a button floating on your desktop, you can
trigger the toggle from a normal pinned taskbar shortcut instead:

1. Unload the `Toggle` skin (Manage → Skins → GameLauncher → Toggle)
2. Create a shortcut with this as the target:
   ```
   "C:\Program Files\Rainmeter\Rainmeter.exe" [!CommandMeasure "MeasureAnimate" "Toggle()" "GameLauncher\Panel"]
   ```
3. Give it a custom icon (`@Resources\Icons\toggle_icon.ico` is included)
4. Pin it to your taskbar

## How it works

- **Toggle.ini** is a small circle that sends one message to Panel.ini
  asking it to animate open/closed — it has no logic of its own.
- **Animate.lua** owns two things: the slide/fade easing animation,
  and the reflowing grid logic. When you click a tab, `SelectTab()`
  recolors the tab buttons and calls `ApplyFilter()`, which walks
  every item, checks its category, and recalculates a fresh X/Y grid
  position for only the matching ones — that's what makes items pack
  together with no gaps instead of sitting in a fixed slot regardless
  of which tab is active.
- **Panel.ini** defines 16 fixed item "slots" (background + icon +
  label per slot), each pulling its content from `Items.inc` by
  variable name. The positions baked into the meters are just
  fallback values — the Lua script repositions everything live.

## Gotchas I ran into building this (worth knowing if you fork this)

A few Rainmeter behaviors here are not obvious from the docs and cost
real debugging time, noted here so nobody else has to rediscover them:

- **Multiple `.ini` files sitting directly in the same skin folder are
  treated as "variants" of one skin** (like switchable clock faces),
  and Rainmeter only allows one variant loaded at a time. This is why
  `Toggle.ini` and `Panel.ini` live in their own subfolders
  (`Toggle\` and `Panel\`) with a shared `@Resources\` at the root,
  rather than sitting side by side in the same folder — that's the
  same pattern used by multi-skin suites like illustro.
- **Only one `@Include=` line per `[Variables]` section is honored.**
  If you list two `@Include` lines in the same section, only the
  first is actually processed — the second is silently dropped, no
  error. If you need to include multiple files, chain them: have your
  first included file `@Include` the second one from within itself.
- **`SKIN:Bang()` from Lua wants multiple arguments passed separately**,
  not manually concatenated into one string. `SKIN:Bang('!Move', x, y)`
  is correct; `SKIN:Bang('!Move '..x..','..y)` can silently fail with
  an "incorrect number of arguments" error depending on the bang.
- **A meter/measure section name that's identical to a `[Variables]`
  variable name breaks substitution** for that variable. If you have
  a variable called `Item1Icon` and also name a meter section
  `[Item1Icon]`, referencing `#Item1Icon#` elsewhere may fail to
  resolve. Keep meter names visually distinct from data variable names
  (this repo prefixes meters with `Meter`, e.g. `[MeterItem1Icon]`).
- **Chaining two bangs in one action needs brackets around each one**,
  not a pipe. `[!SetOption Foo Bar "baz"][!Redraw]` is correct — a
  trailing `| !Redraw` outside the quotes is not valid syntax for
  combining bangs (pipes are only for separating sub-properties
  *inside* a `Shape=` string).

## License

MIT — see [LICENSE](LICENSE).
