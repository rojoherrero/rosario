# Structural Review & Refactoring Suggestions

## Baseline Audit
- **Total `.tex` files:** 208
- **Reachable from the 4 document entry points:** 164
- **Orphaned / unreferenced `.tex` files:** 44 (~21%)
- **Entry points:**
  - `00_rosario_bilingue.tex` (1,150 lines)
  - `01_levantarse_acostarse.tex` (274 lines)
  - `03_semana.tex` (579 lines)
  - `03_semana_castellano.tex` (259 lines)

---

## 1. Clean up & deduplicate `oraciones/`

### Current state
- Prayers are duplicated across 4–8 separate files purely to change presentation (drop cap vs. single red initial vs. V/R vs. incipit). For example, `oraciones/padrenuestro/` has 8 files containing copies of the same text (replicating typos like `perdónamos nuestras deuda`).
- Duplicate directory: `oraciones/maria_madre/` is unused; documents use `oraciones/versiculos/maria_madre/`.
- Active filename typos referenced via `\input`:
  - `oraciones/contricion/dios_mio/castellano_sencilloa.tex`
  - `oraciones/senal_cruz/presigmarse_castellano.tex`
  - `oraciones/versiculos/apresurate_snor/`
  - `oraciones/gloria/latin_ininio.tex` (orphaned)
- **44 orphaned `.tex` files:**
  - `hyphenation.tex`
  - `oraciones/acordaos/{castellano,latin}.tex`
  - `oraciones/angel_guarda/{castellano,latin_dia_noche}.tex`
  - `oraciones/angelus/castellano.tex`
  - `oraciones/avemaria/{castellano,latin}.tex`
  - `oraciones/bajo_tu_amparo/{castellano,latin}.tex`
  - `oraciones/contricion/confiteor/castellano.tex`
  - `oraciones/contricion/dios_mio/{castellano,latin}.tex`
  - `oraciones/credo/{apostoles_castellano_nota,apostoles_latin_nota,niceno_castellano,niceno_latin}.tex`
  - `oraciones/gloria/{castellano,castellano_inicio,castellano_separado,latin,latin_ininio,latin_separado}.tex`
  - `oraciones/maria_madre/{castellano,castellano_seguido,latin,latin_seguido}.tex`
  - `oraciones/padrenuestro/{castellano,castellano_inicio,latin,latin_inicio}.tex`
  - `oraciones/regina_coelis/{latin_01_sencillo,titulo}.tex`
  - `oraciones/salve/{castellano,latin}.tex`
  - `oraciones/versiculos/abre_senor_mis_labios/{castellano,latin}.tex`
  - `oraciones/versiculos/apresurate_snor/{castellano,latin}.tex`
  - `oraciones/versiculos/avemaria_purisima/{castellano,latin}.tex`
  - `oraciones/versiculos/escucha_senor/latin_seguido.tex`
  - `oraciones/versiculos/salve/{castellano,latin}.tex`

### Suggested improvements
- Delete orphaned files (after confirming none are intentionally archived for future docs) and remove the duplicate `oraciones/maria_madre/` folder.
- Fix filename typos and update all `\input` references.
- Separate prayer **content** from **presentation**: store each prayer text once per language and render drop cap / inline / V/R styles via LaTeX macros instead of duplicating `.tex` files.

---

## 2. Unify *Semana Santificada* into a single source of truth

### Current state
- Daily devotions are duplicated in three places:
  1. `semana/domingo.tex` .. `semana/sabado.tex` (used only by `00_rosario_bilingue.tex`)
  2. `03_semana.tex` (inlined copy)
  3. `03_semana_castellano.tex` (inlined Spanish-only copy, with copy-paste artifacts like `\begin{otherlanguage}{latin}` wrapping Spanish prayers)
- Divergences and transcription/OCR errors have accumulated across copies (e.g., Friday differs between Vía Crucis and Is/Mc readings; `semana/sabado.tex` has OCR artifacts in the hymn).

### Suggested improvements
- Make `semana/` the single source of truth shared by `00_rosario_bilingue.tex`, `03_semana.tex`, and `03_semana_castellano.tex`.
- Introduce a language toggle macro (e.g., `\ifprayerlatin`) so each day's closing prayers switch cleanly between Latin and Spanish.
- Extract the 14-station Vía Crucis (`semana/viernes.tex`, ~200 lines) into a reusable module using an `\estacion{<ordinal>}{<título>}{<meditación>}` macro to eliminate repetitive station boilerplate.

---

## 3. Simplify `misterios/` with a layout-aware macro

### Current state
- `misterios/01-gloriosos/` has **20 files** (`01..05`, `11..15`, `11b..15b`, `11..15-texto`) solely because Wednesday uses full-width headers (`\hfill`) while Saturday uses centered headers inside a narrow two-column `paracol` layout.
- Files mix raw `\lettrine[lines=2]{\textcolor{red}{...}}`, hardcoded `\vspace{0.25em}`, and manual `\begin{center}` blocks.

### Suggested improvements
- Define a `\misterio{<número y título>}{<cita bíblica>}{<texto>}` macro that adapts header layout automatically based on single-column vs. two-column mode.
- Reduce `misterios/01-gloriosos/` from 20 files to 10 (`01..05` + `11..15`), matching `02-gozosos/` and `03-dolorosos/`.

---

## 4. Break up the 1,150-line `00_rosario_bilingue.tex`

### Current state
- One monolithic file holds title page, opening prayers, all 7 days of the Rosary, closing prayers, Litanies, seasonal antiphons, Angelus, Regina Coeli, and bibliography.
- Repeats ~8 lines of `paracol` + `otherlanguage{latin}` boilerplate ~60 times.

### Suggested improvements
- Split into logical modules under `secciones/`:
  - `secciones/portada.tex`
  - `secciones/rosario_inicio.tex`
  - `secciones/rosario_dias.tex`
  - `secciones/rosario_final.tex`
  - `secciones/angelus_regina.tex`
- Use clean bilingual row macros (e.g., `\filabilingue`, `\filabilinguesincro`, `\filabilinguenota`) to replace repetitive `paracol` blocks.

---

## 5. Consolidate preambles & macros into `styles/devocionario.sty`

### Current state
- All 4 entry points duplicate preamble setup with inconsistencies:
  - `00_rosario_bilingue.tex` loads legacy `inputenc` + `fontenc` alongside `fontspec` (redundant/discouraged in LuaLaTeX) and unused `blindtext`.
  - The other 3 entry points omit `fontspec` and load unused `yfonts`.
  - `hyphenation.tex` is never `\input` anywhere.
  - `commands.tex` defines 22 macros, 12 of which are unused, and lacks `%` line-endings inside `\newcommand` definitions (introducing stray spaces).

### Suggested improvements
- Create a shared `styles/devocionario.sty` package encapsulating:
  - Proper LuaLaTeX setup (`fontspec`, `babel`, `microtype`, `gregoriotex`, `lettrine`, `xcolor`, `geometry`).
  - Active `hyphenation.tex` loading.
  - Cleaned-up, percent-safe liturgical and bilingual macros.
- Move `metadata.tex`, `hyphenation.tex`, and `biblio.bib` under `styles/` (or `config/`).

---

## 6. Fix `Makefile` & isolate build artifacts

### Current state
- `output_week_sp = ${current_date}_${week_sp}` has a typo (`${week_sp}` instead of `${week_sp_doc}`).
- `.PHONY = delete_a4 delete_wakeup move_aux` uses `=` instead of `:` and omits active targets.
- `move_aux` requires `aux/` to exist and fails on unmatched globs for non-bibliography documents.
- Relies solely on `latexmk` with no fallback to `lualatex` + `biber`.

### Suggested improvements
- Fix targets, variables, and `.PHONY:`.
- Compile directly into a gitignored `build/` directory (`-output-directory=build`) and output final PDFs into `dist/` (or root) without fragile `mv` globs.
- Support `lualatex` + `biber` directly (or auto-detect `latexmk` if installed).

---

## Proposed Target Directory Layout

```text
.
├── Makefile                  # Clean build into build/ & dist/ (supports lualatex / latexmk)
├── AGENTS.md
├── readme.md
├── 00_rosario_bilingue.tex   # Entry points (or moved into docs/)
├── 01_levantarse_acostarse.tex
├── 03_semana.tex
├── 03_semana_castellano.tex
├── styles/
│   ├── devocionario.sty      # Shared preamble, typography & liturgical macros
│   ├── metadata.tex
│   ├── hyphenation.tex
│   └── biblio.bib
├── assets/
│   └── images/
│       └── foto-04.jpg
├── secciones/ → sections/    # High-level sections of 00_rosario_bilingue
│   ├── portada.tex
│   ├── rosario_inicio.tex
│   ├── rosario_dias.tex
│   ├── rosario_final.tex
│   └── angelus_regina.tex
├── misterios/ → mysteries/   # 01-gloriosos..04-luminosos (01..05 & 11..15 only)
├── semana/ → week/           # Single source of truth for daily devotions
├── oraciones/ → prayers/     # Deduplicated prayers (content separated from style)
├── dev/                      # Development notes & plans
└── build/                    # Gitignored intermediate build artifacts
```

---

## Refactoring Progress (Completed)

- [x] **1. Fix `Makefile` & establish baseline build** — Rewrote `Makefile` with `build/` & `dist/`, fixed `OUTPUT_WEEK_SP` and `.PHONY:`, removed unused `blindtext`/`yfonts`, verified all 4 PDFs compile cleanly.
- [x] **2. Create `styles/devocionario.sty`** — Unified preambles across all 4 entry points (`[book]` and `[sheet]` options), moved `metadata.tex`, `hyphenation.tex`, and `biblio.bib` into `styles/` and `foto-04.jpg` into `assets/images/`, dropped legacy `inputenc`/`fontenc`/`datetime`, activated `microtype` and `styles/hyphenation.tex`, and removed `commands.tex`.
- [x] **3. Clean up `oraciones/`** — Removed 43 orphaned files + duplicate `oraciones/maria_madre/`, fixed filename typos (`castellano_sencillo.tex`, `persignarse_castellano.tex`, `apresurate_senor/`), and deduplicated drop-cap vs. compact prayers using `\oracioninicial` / `\oracionsencilla` and modular composition for `angelus/latin.tex` and `regina_coelis/latin_sencillo.tex`.
- [x] **4. Simplify `misterios/` & unify `semana/`** — Converted all 35 mystery files to `\misterio` (eliminating 10 `11b`/`-texto` wrapper files), introduced `\estacioninicial`/`\estacion` for Vía Crucis, and made `semana/*.tex` the single source of truth shared by `00_rosario_bilingue.tex`, `03_semana.tex`, and `03_semana_castellano.tex` via `\ifsemanaenlatin`.
- [x] **5. Modularize `00_rosario_bilingue.tex`** — Split the 1,150-line monolith into 5 modules under `secciones/` (`portada.tex`, `rosario_inicio.tex`, `rosario_dias.tex`, `rosario_final.tex`, `angelus_regina.tex`) using `\filabilingue*` and `\espaciobilingue` macros, reducing `00_rosario_bilingue.tex` to 19 lines.
- [x] **6. Proofread & polish content** — Fixed 35+ Spanish/Latin transcription and OCR typos across prayers, mysteries, *Semana Santificada*, morning/night prayers, and `styles/biblio.bib`, and updated `AGENTS.md`.
