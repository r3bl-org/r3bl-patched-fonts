# R3BL Patched Fonts

Curated, SIL OFL 1.1 compliant coding Nerd Fonts patched and published by
[R3BL](https://r3bl.com).

All font binaries are distributed via
[GitHub Releases (`latest`)](https://github.com/r3bl-org/r3bl-patched-fonts/releases/latest)
— this git repository stays lightweight and binary-free.

## Included Fonts

| Font Family                       | Variants Included                                                                                                | Styles                                                                                                 | Why It Exists                                                                                                                                                                                                                                                                                                                                                |
| :-------------------------------- | :--------------------------------------------------------------------------------------------------------------- | :----------------------------------------------------------------------------------------------------- | :----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Fantasque Sans Nerd Font R3BL** | `Fantasque Sans Nerd Font R3BL`<br>`Fantasque Sans Nerd Font Mono R3BL`<br>`Fantasque Sans Nerd Font Propo R3BL` | 4 styles × 3 variants (12 TTFs): Regular, Bold, Italic, Bold Italic                                    | Surgically patches all 63 Unicode Geometric Shapes (`U+25A0..U+25FF`, e.g., `► ◄ ▲ ▼ ◆ ■ ●`) from Fira Code into Fantasque Sans Mono Nerd Font, normalizing UPM scale, centering horizontally, and locking advance width to Fantasque's exact monospaced cell width (`1060`) so editors and terminals never suffer fallback clipping or column misalignment. |
| **Julia Nerd Font R3BL**          | `Julia Nerd Font R3BL`<br>`Julia Nerd Font Mono R3BL`<br>`Julia Nerd Font Propo R3BL`                            | 14 styles × 3 variants (42 TTFs): Light, Regular, Medium, SemiBold, Bold, ExtraBold, Black (+ Italics) | Patches all 14 TrueType styles of JuliaMono with official `ryanoasis/nerd-fonts` glyphs using `--complete --careful` so JuliaMono's rich math, scientific, and Unicode glyph coverage is preserved alongside complete Nerd Font icon support (not shipped upstream by Nerd Fonts).                                                                           |

### Nerd Font Variants Explained

- **Standard (`... Nerd Font R3BL`)**: Default variant; icons may expand into an adjacent
  trailing space cell for better visual legibility in editors and prompts.
- **Mono (`... Nerd Font Mono R3BL`)**: Strictly single-cell icons for strict monospace
  grids.
- **Propo (`... Nerd Font Propo R3BL`)**: Variable-width proportional icons for UI chrome,
  status bars, and labels.

Both families include compact ≤31-character legacy Windows GDI `nameID 1` metadata
alongside full `nameID 16` Preferred Family names, so modern font stacks (`fontconfig` on
Linux, CoreText on macOS, DirectWrite on Windows) and legacy Windows GDI work cleanly
without name truncation or collisions.

---

## Installation

### Quick Install (Linux & macOS)

Install both font families with one command:

```bash
curl -fsSL https://raw.githubusercontent.com/r3bl-org/r3bl-patched-fonts/main/install.sh | bash
```

Or install a single family:

```bash
# Fantasque Sans Nerd Font R3BL only
curl -fsSL https://raw.githubusercontent.com/r3bl-org/r3bl-patched-fonts/main/install.sh | bash -s -- --fantasque

# Julia Nerd Font R3BL only
curl -fsSL https://raw.githubusercontent.com/r3bl-org/r3bl-patched-fonts/main/install.sh | bash -s -- --julia
```

If you cloned this repository locally:

```bash
./install.sh                # Install both
./install.sh --fantasque    # Fantasque only
./install.sh --julia        # Julia only
```

On Linux, fonts are installed into `~/.local/share/fonts/r3bl-patched-fonts/<FontName>/`
and `fc-cache -f` is refreshed automatically. On macOS, fonts are installed into
`~/Library/Fonts/r3bl-patched-fonts/<FontName>/`.

### Manual Download (Linux, macOS, Windows)

Download the latest zip archive(s) from the
[GitHub Releases (`latest`)](https://github.com/r3bl-org/r3bl-patched-fonts/releases/latest)
page:

- `FantasqueSansNerdFontR3BL.zip`
- `JuliaNerdFontR3BL.zip`

Then install for your OS:

- **Linux**: Unzip each archive into `~/.local/share/fonts/r3bl-patched-fonts/<FontName>/`
  and run `fc-cache -f`.
- **macOS**: Unzip and double-click the `.ttf` files to install via Font Book, or copy
  them into `~/Library/Fonts/r3bl-patched-fonts/<FontName>/`.
- **Windows**: Unzip, select all `.ttf` files, right-click, and choose **Install** (or
  **Install for all users**).

> **Note:** Restart already-open editors and terminals after installing so they pick up
> the new fonts from your OS font cache.

---

## Recommended VS Code / Antigravity IDE Settings

These fonts pair cleanly with the
[R3BL Theme & Extension Pack](https://github.com/r3bl-org/r3bl-vscode-extensions). Add one
of these configurations to your `settings.json`:

```jsonc
{
    // Editor: Julia Nerd Font R3BL (rich math/Unicode + full Nerd Font icons)
    "editor.fontFamily": "'Julia Nerd Font R3BL', monospace",
    "editor.fontSize": 13.5,
    "editor.lineHeight": 1.3,
    "editor.fontLigatures": true,

    // Integrated terminal: Fantasque Sans Nerd Font R3BL (aligned geometric shapes)
    "terminal.integrated.fontFamily": "'Fantasque Sans Nerd Font R3BL', monospace",
    "terminal.integrated.fontSize": 15,
    "terminal.integrated.lineHeight": 1.2,
    "terminal.integrated.fontLigatures.enabled": true,
}
```

Or use **Fantasque Sans Nerd Font R3BL** for both editor and terminal:

```jsonc
{
    "editor.fontFamily": "'Fantasque Sans Nerd Font R3BL', monospace",
    "editor.fontSize": 15,
    "editor.lineHeight": 1.2,
    "editor.fontLigatures": true,
    "terminal.integrated.fontFamily": "'Fantasque Sans Nerd Font R3BL', monospace",
}
```

---

## Web Font Bundles & Zero-Flicker CSS Tooling

In addition to the desktop `.ttf` archives, the
[`latest` GitHub Release](https://github.com/r3bl-org/r3bl-patched-fonts/releases/latest)
publishes pre-optimized `.woff2` web font bundles and our deterministic subset/CSS
builder:

| Release Asset                                                                                                      | Contents                                                                                                                                                                                                                             |
| :----------------------------------------------------------------------------------------------------------------- | :----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `FantasqueSansNerdFontR3BL-web.zip`                                                                                | 4 Standard weights (`Regular`, `Bold`, `Italic`, `BoldItalic`) — `full/*.woff2` + Full Dev/Terminal `subset/*.woff2` + `manifest.json` + OFL licenses                                                                                |
| `JuliaNerdFontR3BL-web.zip`                                                                                        | 6 Standard weights (`Regular`, `Medium`, `SemiBold`, `Bold`, `Italic`, `BoldItalic`) — `full/*.woff2` + `subset/*.woff2` + `manifest.json` + OFL licenses                                                                            |
| `DepartureMonoNerdFont-web.zip`                                                                                    | `DepartureMonoNerdFont-Regular.woff2` (`full/` + `subset/` + `manifest.json` + OFL licenses)                                                                                                                                         |
| `IosevkaTerm-web.zip`                                                                                              | 5 web weights (`Regular`, `Medium`, `Bold`, `Italic`, `BoldItalic`) — `full/*.woff2` + `subset/*.woff2` + `manifest.json` + OFL license                                                                                              |
| [`build-web-fonts.py`](https://github.com/r3bl-org/r3bl-patched-fonts/releases/latest/download/build-web-fonts.py) | Standalone deterministic subsetter, zero-flicker inline base64 CSS generator (with strictly disjoint external `unicode-range` fallback), and `<0.5s` missing-glyph verifier (`--pull`, `--build`, `--verify [--strict]`, `--report`) |

### Regenerating Site Web-Font CSS on Any Machine

Static sites (such as `r3bl.com` and `developerlife.com`) commit their generated CSS and
`.woff2` fallbacks statically, so normal content edits require no font build step. To
refresh fonts or verify glyph coverage on any machine with `python3`, `fontTools`, and
`woff2`:

```bash
curl -fsSL https://github.com/r3bl-org/r3bl-patched-fonts/releases/latest/download/build-web-fonts.py -o /tmp/build-web-fonts.py
python3 /tmp/build-web-fonts.py --verify --strict   # verify committed CSS & site glyphs
python3 /tmp/build-web-fonts.py --build             # rebuild CSS from committed .woff2 sources
python3 /tmp/build-web-fonts.py --pull              # pull latest *-web.zip from GitHub Releases & rebuild
```

---

## Upstream Credits & Licensing

All distributed font files are licensed under the **SIL Open Font License, Version 1.1
(SIL OFL 1.1)**, and every release zip bundles the applicable upstream copyright notices
and license files verbatim from [`licenses/`](./licenses/).

- **SIL OFL 1.1 Naming Compliance**:
    - `Julia Nerd Font R3BL` omits the `JuliaMono` Reserved Font Name declared by upstream
      JuliaMono, in full compliance with OFL Clause 3.
    - `Fantasque Sans Nerd Font R3BL` omits donor `FiraCode` from the family name in
      accordance with OFL Clause 4 (anti-endorsement), while crediting Fira Code below and
      bundling its license.

| Upstream Project                                                 | Author / Maintainer                 | License                                   | Bundled License File                                                         |
| :--------------------------------------------------------------- | :---------------------------------- | :---------------------------------------- | :--------------------------------------------------------------------------- |
| [Fantasque Sans Mono](https://github.com/belluzj/fantasque-sans) | Jany Belluz                         | SIL OFL 1.1 (no RFN)                      | [`licenses/OFL-FantasqueSansMono.txt`](./licenses/OFL-FantasqueSansMono.txt) |
| [Fira Code](https://github.com/tonsky/FiraCode)                  | Nikita Prokopov & Fira Code Authors | SIL OFL 1.1 (no RFN)                      | [`licenses/OFL-FiraCode.txt`](./licenses/OFL-FiraCode.txt)                   |
| [JuliaMono](https://github.com/cormullion/juliamono)             | Cormullion                          | SIL OFL 1.1 (RFN: `JuliaMono` — omitted)  | [`licenses/OFL-JuliaMono.txt`](./licenses/OFL-JuliaMono.txt)                 |
| [Departure Mono](https://github.com/rektdeckard/departure-mono)  | Helena Zhang                        | SIL OFL 1.1 (no RFN)                      | [`licenses/OFL-DepartureMono.txt`](./licenses/OFL-DepartureMono.txt)         |
| [Iosevka](https://github.com/be5invis/Iosevka)                   | Belleve Invis                       | SIL OFL 1.1 (no RFN)                      | [`licenses/OFL-Iosevka.txt`](./licenses/OFL-Iosevka.txt)                     |
| [Nerd Fonts](https://github.com/ryanoasis/nerd-fonts)            | Ryan L McIntyre & Contributors      | MIT / SIL OFL 1.1 + icon-set attributions | [`licenses/LICENSE-NerdFonts.txt`](./licenses/LICENSE-NerdFonts.txt)         |

### Nerd Fonts Icon-Set Attributions

Patched fonts include glyph sets aggregated by `ryanoasis/nerd-fonts`: Codicons (CC BY
4.0), Devicons (MIT), Font Awesome (CC BY 4.0), Font Awesome Extension (MIT), Font Logos
(Unlicensed), IEC Power Symbols (MIT), Material Design Icons (Apache 2.0), Octicons (MIT),
Pomicons (SIL OFL 1.1), Powerline & Powerline Extra Symbols (MIT / Free License), Seti-UI
(MIT), and Weather Icons (SIL OFL 1.1). See
[`licenses/LICENSE-NerdFonts.txt`](./licenses/LICENSE-NerdFonts.txt) for details.
