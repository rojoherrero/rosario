# AGENTS.md

## Project Overview
LuaLaTeX repository producing printable A4 Catholic devotional PDFs in Spanish and bilingual Spanish/Ecclesiastical Latin (Holy Rosary, *Semana Santificada*, Morning/Night prayers, Litanies, Angelus/Regina Cœli).

## Entry Points & Build Commands
All documents require **LuaLaTeX** (mandatory for `gregoriotex` symbols like `\Vbar`, `\Rbar`, `\grecross`, and `fontspec`).

| Document | Entry Point | Make Target | Needs Biber |
|---|---|---|---|
| Bilingual Rosary + Week + Angelus (A4 Print) | `00_rosario_bilingue.tex` | `make rosary` | Yes (`styles/biblio.bib`) |
| Bilingual Rosary + Week + Angelus (Mobile/Screen) | `00_rosario_bilingue_movil.tex` | `make rosary_mobile` | Yes (`styles/biblio.bib`) |
| Morning & Night Prayers | `01_levantarse_acostarse.tex` | `make wakeup` | No |
| *Semana Santificada* (ES/LA) | `03_semana.tex` | `make week` | No |
| *Semana Santificada* (ES only) | `03_semana_castellano.tex` | `make week_sp` | No |

- Build all targets: `make all` (uses `latexmk -lualatex` with `TEXINPUTS=.:./styles//:` into `build/` and copies final dated PDFs into `dist/`).
- Clean build outputs: `make clean`.
- If `latexmk` is unavailable, compile directly with `TEXINPUTS=.:./styles//: lualatex -interaction=nonstopmode -output-directory=build <file.tex>` (and run `biber` on `build/<jobname>` for `00_rosario_bilingue.tex`).
- Never commit generated artifacts (`build/`, `dist/`, `*.pdf`, `*.aux`, `*.log`, `*.bbl`, `*.bcf`, `*.fls`, `*.fdb_latexmk`, `*.run.xml`).

## Repository Structure
- `styles/`:
  - `devocionario.sty`: Shared LuaLaTeX package (`[book]`, `[mobile]`, or `[sheet]` option) loading `fontspec`, `babel`, `microtype`, `gregoriotex`, `lettrine`, `xcolor`, `geometry`, hyphenation, and all liturgical/layout macros.
  - `metadata.tex`: `hyperref` PDF metadata for `00_rosario_bilingue.tex`.
  - `biblio.bib`: BibLaTeX sources (Bover-Cantera Bible, traditional missals/breviaries, Compendium).
  - `hyphenation.tex`: Custom Spanish/Latin hyphenation overrides (loaded automatically by `devocionario.sty`).
- `assets/images/`: Title page artwork (`foto-04.jpg`).
- `sections/`: High-level sections shared by `00_rosario_bilingue.tex` and `00_rosario_bilingue_movil.tex` (`portada.tex`, `indice_movil.tex`, `rosario_inicio.tex`, `rosario_dias.tex`, `rosario_final.tex`, `angelus_regina.tex`).
- `prayers/<prayer>/`: Deduplicated modular prayer fragments shared across documents.
  - Use `\oracion{<path>}` (drop cap) or `\oracionsencilla{<path>}` (inline red initial) for files using `\oracioninicial{L}{etters}`.
  - Specialized variants remain only where liturgical structure differs (`*_vr.tex` for V/R splits, `*_inicio.tex` for incipits, `*_00.tex`..`*_03.tex` for multi-part prayers).
- `mysteries/<01-gloriosos|02-gozosos|03-dolorosos|04-luminosos>/`:
  - `01..05-*.tex`: First set of biblical passages for the week (Sun, Mon, Tue, Thu New Form).
  - `11..15-*.tex`: Alternate biblical passages for repeated days (Wed, Thu Traditional, Fri, Sat).
  - Every mystery file uses `\misterio{<title>}{<citation>}{<body>}` so layout adapts automatically between full-width and narrow two-column `paracol` days (`\misteriocolumnatrue` / `\misteriocolumnafalse`).
- `week/<dia>.tex`: Single source of truth for *Semana Santificada* shared by `00_rosario_bilingue.tex`, `03_semana.tex`, and `03_semana_castellano.tex`. Controlled via `\semanaenlatintrue` / `\semanaenlatinfalse`.
- `dev/`: Markdown documents for agent plans, investigations, reviews, findings, and refactoring notes.

## LaTeX & Formatting Conventions
- **Bilingual layout (`styles/devocionario.sty`)**:
  - Use `\begin{bloquebilingue}` ... `\end{bloquebilingue}` with `\filabilingue{es}{la}`, `\filabilinguesincro{es}{la}`, `\filabilinguenota{header}{es}{la}`, `\filabilinguecontenidonota{header}{es}{la}`, and `\espaciobilingue{len}` instead of hand-writing `paracol`/`leftcolumn`/`rightcolumn` + `otherlanguage{latin}` boilerplate. Always reset `\espaciobilingue{0em}` before closing or changing sections. In `[book]` mode this renders side-by-side `paracol{2}`; in `[mobile]` mode it renders single-column stacked ES/LA blocks.
  - Use `\begin{semanacolumnas}` ... `\end{semanacolumnas}` for *Semana Santificada* blocks (2 columns in `[book]`, 1 column in `[mobile]`).
- **Liturgical & devotional macros (`styles/devocionario.sty`)**:
  - `\primeraletragranderoja{L}{etters}`, `\primeraletragrande{L}{etters}`, `\oracioninicial{L}{etters}`: 2-line drop caps (with `\space\ignorespaces` so trailing spaces are safe either way).
  - `\versiculo{...}`, `\respuesta{...}`, `\versiculorespuesta{V}{R}`, `\versiculorespuestaseguido{V}{R}`: Red `℣.` / `℟.` (`gregoriotex` `\Vbar` / `\Rbar`) — automatically append a trailing period.
  - `\redcross`: Red liturgical cross (`\grecross`).
  - `\estacioninicial{...}{...}{...}` and `\estacion{...}{...}{...}`: Vía Crucis stations (`week/viernes.tex`).
  - `\citabiblio{key}`: Safe `\cite{key}` active in `[book]` mode and silent in `[sheet]` mode.
  - `\iralfinal`: Cross-reference (`\cpageref{final-prayer}`) to closing prayers (book mode).
- **Typography & orthography**:
  - Preserve traditional liturgical Spanish phrasing (e.g., *vos/vuestro* forms), **pre-2010 RAE tildes** (`sólo`, `éste`/`ésta`/`ése`/`aquélla`, traditional Bover-Cantera `fué`/`dió`/`vió`), and Ecclesiastical Latin acute stress accents (`Glória`, `s{\ae}culórum`).
  - Use `{\ae}` / `{\oe}` for Latin ligatures and `{!`}` / `{?`}` where existing files use LaTeX inverted punctuation ligatures.
  - Preserve biblical citations from the Bover-Cantera translation and existing `\cite{...}` keys from `styles/biblio.bib`.

## Verification
After any `.tex` or `.sty` edit, run `make all` and verify:
- All 5 PDFs build into `dist/` with exit code `0`.
- No undefined citations, missing `\input` files, or broken references in `build/*.log`.
