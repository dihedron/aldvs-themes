# aldvs-themes

Themes for [aldvs](https://github.com/dihedron/aldvs).

```
source/<theme>/v<version>/   the theme, expanded on disk (theme.yaml, pdf.yaml, html.css, fonts/)
themes/<theme>-<version>.zip the packs, made by build.sh
themes.json                  the index: name, version, url, sha256 of each pack
sample/                      a document to try a theme on
```

## Use

```sh
aldvs document compile -f pdf --theme-dir https://raw.githubusercontent.com/dihedron/aldvs-themes/main \
  --theme oreilly@1.0.0 sample/sample.adoc
```

## Themes

| Theme | Description |
| --- | --- |
| `oreilly` | Technical-book interior: 7 x 9.1875 in, justified Crimson Pro text, Fira Sans Condensed headings, Ubuntu Mono listings, grey admonitions, folio and section title in the foot. Inspired by the look of O'Reilly books; no artwork or trademark of O'Reilly Media is included. |
| `sidera` | The manuals of sidera, its plugins and its modules: the Aldine theme of the aldvs manual on A4 pages, justified Cardo, black ink and sidera's navy (#141B3C) for marks, links and admonitions, the sidera logo in navy in the running head, the title in the running foot, chapters on a right hand page. |

Fonts: Crimson Pro and Fira Sans Condensed (SIL OFL 1.1), Ubuntu Mono (Ubuntu Font Licence 1.0) for `oreilly`; Cardo (SIL OFL 1.1) for `sidera`. The licence texts are in each `fonts/` directory.

Known gaps against the printed look are listed as aldvs backlog item B-54.

## Release a version

Add `source/<theme>/vX.Y.Z/`, run `./build.sh`, commit the zips and `themes.json`.

## Versions

| Version | Needs aldvs | Change |
| --- | --- | --- |
| 1.1.2 | the release after 0.18.1 | figure captions centred under the picture |
| 1.1.1 | the release after 0.18.0 | centred table headers (`header-align`), covers fill the page (`cover-fit`) |
| 1.1.0 | 0.18.0 | admonition icons, chapter numbering, mirrored margins |
| 1.0.0 | 0.16 | first version |

`sidera`:

| Version | Needs aldvs | Change |
| --- | --- | --- |
| 1.1.3 | 0.21.0 | the star of the logo is turned by 14 degrees |
| 1.1.2 | 0.21.0 | the S of the logo is as thin again as in 1.1.0 |
| 1.1.1 | 0.21.0 | the S of the logo is thicker, and its halves are alike |
| 1.1.0 | 0.21.0 | the logo of 2026-12-27, a star with an S cut out of it; its drawing for small sizes in the running head |
| 1.0.1 | 0.21.0 | the new sidera logo: an S-shaped course ending on a star |
| 1.0.0 | 0.21.0 | first version |
