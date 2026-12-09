# Box Black Franci

A color theme for [Herdr](https://herdr.dev): hacker-green text and cursor on pure black, with the bright, saturated 16-color palette of the **Box** kitty theme (inspired by Hack The Box). The green also becomes Herdr's accent, so selected rows, buttons and focus rings match the terminal.

![Box Black Franci](preview.png)

## Install

Ask your coding agent in Herdr:

```text
Read ~/.config/herdr-app/AGENTS.md, then add the theme from https://github.com/fclebio/tema_herdr_app using RECIPE.md.
```

Or by hand:

```sh
cp themes/box-black-franci.json ~/.config/herdr-app/themes/
herdr-app do app.theme --name box-black-franci
```

The second line applies it to the layout on screen. You can also pick **box-black-franci** in **Settings → Look** in any layout. Each layout keeps its own theme, so switching layouts switches back to that layout's colors until you pick this theme there too.

To remove it, pick another theme and delete `~/.config/herdr-app/themes/box-black-franci.json`.

## Colors

| Role | Color |
| --- | --- |
| Background | `#000000` |
| Foreground, cursor, accent | `#9fef00` |
| Selection | `#a4b1cd` |
| Accent text (on green) | `#141d2b` |

| ANSI | Normal | Bright |
| --- | --- | --- |
| Black | `#000000` | `#767676` |
| Red | `#cc0403` | `#f2201f` |
| Green | `#19cb00` | `#23fd00` |
| Yellow | `#cecb00` | `#fffd00` |
| Blue | `#0d73cc` | `#1a8fff` |
| Magenta | `#cb1ed1` | `#fd28ff` |
| Cyan | `#0dcdcd` | `#14ffff` |
| White | `#dddddd` | `#ffffff` |

Herdr derives the rest of its panel colors (sidebar, borders, popovers) from these.

## Files

- `themes/box-black-franci.json`: the theme.
- `preview.png`: a sample terminal in the theme's colors, drawn from `scripts/preview.svg`. Rebuild it on macOS with `scripts/build-preview.sh`.
- `RECIPE.md`: the brief an agent follows to install or rebuild it.

## Credits and license

Based on **Box** by D3vil0p3r, a kitty theme released under the GPLv3. Changes: a black background in place of `#141d2b`, the format converted to a Herdr theme, and the green used as the panel accent.

This theme is released under the GNU General Public License v3.0. See [LICENSE](LICENSE).
