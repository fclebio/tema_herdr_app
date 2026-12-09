# Box Black Franci

A Herdr color theme: bright green (`#9fef00`) text and cursor on a pure black terminal, with the saturated 16-color palette of the Box kitty theme. Herdr's panels take the same green as their accent, so selections, buttons and the focused pane match the terminal.

![Box Black Franci](preview.png)

## What you see

- **Terminals:** background `#000000`, text `#9fef00`, block cursor `#9fef00`, selection highlight `#a4b1cd`.
- **ANSI colors**, normal then bright:
  - black `#000000` / `#767676`
  - red `#cc0403` / `#f2201f`
  - green `#19cb00` / `#23fd00`
  - yellow `#cecb00` / `#fffd00`
  - blue `#0d73cc` / `#1a8fff`
  - magenta `#cb1ed1` / `#fd28ff`
  - cyan `#0dcdcd` / `#14ffff`
  - white `#dddddd` / `#ffffff`
- **Panels:** Herdr derives the sidebar, borders, popovers and hover colors from the terminal background and foreground, so the window is near-black throughout. The accent and solid buttons are `#9fef00` with `#141d2b` text on them.

## How it behaves

It is a theme only: no layout, mods, keys or programs. It applies to whichever layout shows it. A layout that sets its own `colors` keeps those overrides on top of it.

## Built from

- `themes/box-black-franci.json`, in Herdr's theme format: `background`, `foreground`, `selection`, `cursor`, the 16-entry `ansi` list, and `colors` setting `accent`, `accent_foreground`, `solid` and `solid_foreground`. Every value is `#rrggbb`.
- The theme's name is its file name: `box-black-franci`.
- `preview.png` is rendered from `scripts/preview.svg` by `scripts/build-preview.sh` (macOS Quick Look, then `sips` crops it to 1280×800).

## Install

1. Copy `themes/box-black-franci.json` to `~/.config/herdr-app/themes/`. Never overwrite: if that name is taken, give the new file another name and use that name below.
2. Apply it to the layout on screen: `herdr-app do app.theme --name box-black-franci`. Or pick it in Settings → Look.
3. Check: `herdr-app status` lists no errors, and no `themes/*.error` file appears.

## Watch out

- Herdr's theme files take only `#rrggbb`. Translucent colors (`#rrggbbaa`) belong on layout nodes, not here.
- There is no selection text color, only a selection background. Selected text keeps its own color, so bright green on `#a4b1cd` is lower in contrast than kitty's dark-on-grey selection.
- `app.theme` changes only the layout on screen. Other layouts keep their own theme until it's picked there too.
- Layouts with their own `colors` (most shared layouts) override panel colors by name, so the accent there may stay theirs.

## Done when

1. `~/.config/herdr-app/themes/box-black-franci.json` exists and `herdr-app status` reports no errors.
2. After `app.theme`, the terminal background is black, new text is `#9fef00` and `printf '\e[31mred \e[92mgreen \e[94mblue\e[0m\n'` prints `#cc0403`, `#23fd00` and `#1a8fff`.
3. Settings → Look lists `box-black-franci`.
