# Rosario Bíblico Meditado

[Español](#español) | [English](#english)

---

## Español

Colección de devocionarios católicos maquetados en **LuaLaTeX**, listos para imprimir en formato A4 en castellano y en edición bilingüe castellano / latín eclesiástico.

### Documentos incluidos

| Documento | Archivo fuente | Comando `make` | Salida en `dist/` |
| --- | --- | --- | --- |
| **Santo Rosario, Semana Santificada y Ángelus** (bilingüe ES/LA, A4 para imprimir; incluye Forma Nueva y Tradicional, Letanías, antífonas marianas, Regina Cœli y bibliografía) | `00_rosario_bilingue.tex` | `make rosary` | `<fecha>_rosario_angelus.pdf` |
| **Santo Rosario, Semana Santificada y Ángelus — Edición Móvil** (formato vertical para pantalla/teléfono, columna única apilada ES/LA, índice clicable y enlaces de navegación) | `00_rosario_bilingue_movil.tex` | `make rosary_mobile` | `<fecha>_rosario_angelus_movil.pdf` |
| **Oraciones al Levantarse y al Acostarse** (dos columnas) | `01_levantarse_acostarse.tex` | `make wakeup` | `<fecha>_acostarse_levantarse.pdf` |
| **La Semana Santificada** (lecturas en castellano y oraciones en latín, incluido el Santo Vía Crucis) | `03_semana.tex` | `make week` | `<fecha>_semana_santificada.pdf` |
| **La Semana Santificada en castellano** | `03_semana_castellano.tex` | `make week_sp` | `<fecha>_semana_santificada_castellano.pdf` |

### Requisitos

Los documentos requieren **LuaLaTeX** (necesario para `gregoriotex` y `fontspec`), `biber` y `latexmk`, junto con los siguientes paquetes de TeX Live:

- `babel` (español y latín + patrones de partición silábica)
- `fontspec`, `microtype`, `geometry`, `fancyhdr`, `xcolor`, `multicol`, `setspace`, `enumitem`
- `gregoriotex`, `lettrine`, `paracol`, `biblatex`, `hyperref`, `cleveref`

#### Instalación rápida en Fedora

```bash
sudo dnf install -y \
  texlive-luatex biber latexmk \
  'tex(spanish.ldf)' 'tex(latin.ldf)' \
  texlive-hyphen-spanish texlive-hyphen-latin \
  'tex(lettrine.sty)' 'tex(paracol.sty)' \
  'tex(gregoriotex.sty)' 'tex(cleveref.sty)' \
  'tex(biblatex.sty)' 'tex(microtype.sty)'
```

### Compilación

```bash
make all           # Compila los 5 PDFs
make rosary        # Santo Rosario bilingüe (A4 para imprimir)
make rosary_mobile # Santo Rosario bilingüe (edición móvil/pantalla)
make wakeup        # Oraciones al levantarse y al acostarse
make week          # Semana Santificada (castellano / latín)
make week_sp       # Semana Santificada (castellano)
make clean         # Limpia build/ y dist/
```

Los archivos auxiliares se generan en `build/` y los PDFs finales fechados se copian en `dist/` (ambas carpetas están ignoradas por Git).

### Estructura del repositorio

```text
.
├── Makefile                    # Reglas de compilación (build/ y dist/)
├── 00_rosario_bilingue.tex       # Libro principal bilingüe (book, A4)
├── 00_rosario_bilingue_movil.tex # Edición bilingüe para móvil/pantalla (mobile)
├── 01_levantarse_acostarse.tex   # Hoja de oraciones de mañana y noche
├── 03_semana.tex                 # Semana Santificada (ES/LA)
├── 03_semana_castellano.tex      # Semana Santificada (ES)
├── styles/
│   ├── devocionario.sty          # Paquete compartido (modos [book], [mobile] y [sheet]) y macros litúrgicas
│   ├── metadata.tex            # Metadatos PDF (hyperref)
│   ├── hyphenation.tex         # Excepciones de partición silábica ES/LA
│   └── biblio.bib              # Fuentes bíblicas y litúrgicas (BibLaTeX)
├── assets/
│   └── images/                 # Ilustración de portada
├── sections/                   # Secciones modulares de 00_rosario_bilingue.tex
├── mysteries/                  # Misterios Gloriosos, Gozosos, Dolorosos y Luminosos
├── prayers/                    # Oraciones y versículos reutilizables (ES/LA)
└── week/                       # Fuente única de las devociones diarias de la Semana Santificada
```

### Fuentes

Los pasajes bíblicos proceden de la *Sagrada Biblia* de **Bover-Cantera** (BAC, 1947), y las oraciones y rúbricas de misales, breviarios y devocionarios tradicionales recogidos en [`styles/biblio.bib`](styles/biblio.bib).

---

## English

A collection of printable A4 Catholic devotional booklets typeset in **LuaLaTeX**, available in Spanish and bilingual Spanish / Ecclesiastical Latin editions.

### Included Documents

| Document | Entry Point | `make` Target | Output in `dist/` |
| --- | --- | --- | --- |
| **Holy Rosary, Sanctified Week & Angelus** (bilingual ES/LA, printable A4; includes both New and Traditional forms, Litanies, seasonal Marian antiphons, Regina Cœli, and bibliography) | `00_rosario_bilingue.tex` | `make rosary` | `<date>_rosario_angelus.pdf` |
| **Holy Rosary, Sanctified Week & Angelus — Mobile Edition** (smartphone portrait screen layout, single-column stacked ES/LA, clickable index & jump links) | `00_rosario_bilingue_movil.tex` | `make rosary_mobile` | `<date>_rosario_angelus_movil.pdf` |
| **Morning & Night Prayers** (two-column sheet) | `01_levantarse_acostarse.tex` | `make wakeup` | `<date>_acostarse_levantarse.pdf` |
| **Sanctified Week (*Semana Santificada*)** (Spanish readings & Latin prayers, including the Stations of the Cross) | `03_semana.tex` | `make week` | `<date>_semana_santificada.pdf` |
| **Sanctified Week (Spanish only)** | `03_semana_castellano.tex` | `make week_sp` | `<date>_semana_santificada_castellano.pdf` |

### Requirements

All documents require **LuaLaTeX** (needed for `gregoriotex` and `fontspec`), `biber`, and `latexmk`, along with the following TeX Live packages:

- `babel` (Spanish and Latin + hyphenation patterns)
- `fontspec`, `microtype`, `geometry`, `fancyhdr`, `xcolor`, `multicol`, `setspace`, `enumitem`
- `gregoriotex`, `lettrine`, `paracol`, `biblatex`, `hyperref`, `cleveref`

#### Quick Install on Fedora

```bash
sudo dnf install -y \
  texlive-luatex biber latexmk \
  'tex(spanish.ldf)' 'tex(latin.ldf)' \
  texlive-hyphen-spanish texlive-hyphen-latin \
  'tex(lettrine.sty)' 'tex(paracol.sty)' \
  'tex(gregoriotex.sty)' 'tex(cleveref.sty)' \
  'tex(biblatex.sty)' 'tex(microtype.sty)'
```

### Building

```bash
make all           # Build all 5 PDFs
make rosary        # Bilingual Holy Rosary + Sanctified Week + Angelus (print A4)
make rosary_mobile # Bilingual Holy Rosary + Sanctified Week + Angelus (mobile/screen)
make wakeup        # Morning and Night Prayers
make week          # Sanctified Week (Spanish / Latin)
make week_sp       # Sanctified Week (Spanish only)
make clean         # Remove build/ and dist/
```

Auxiliary files are written to `build/` and final dated PDFs are copied into `dist/` (both directories are gitignored).

### Repository Structure

```text
.
├── Makefile                    # Build targets (build/ and dist/)
├── 00_rosario_bilingue.tex       # Main bilingual book (A4 print)
├── 00_rosario_bilingue_movil.tex # Mobile/screen bilingual edition
├── 01_levantarse_acostarse.tex   # Morning & night prayers sheet
├── 03_semana.tex                 # Sanctified Week (ES/LA)
├── 03_semana_castellano.tex      # Sanctified Week (ES only)
├── styles/
│   ├── devocionario.sty          # Shared LuaLaTeX package ([book] / [mobile] / [sheet]) & liturgical macros
│   ├── metadata.tex            # PDF metadata (hyperref)
│   ├── hyphenation.tex         # Custom ES/LA hyphenation overrides
│   └── biblio.bib              # Biblical and liturgical sources (BibLaTeX)
├── assets/
│   └── images/                 # Title page artwork
├── sections/                   # Modular sections for 00_rosario_bilingue.tex
├── mysteries/                  # Glorious, Joyful, Sorrowful, and Luminous mysteries
├── prayers/                    # Reusable prayer and versicle fragments (ES/LA)
└── week/                       # Single source of truth for daily Sanctified Week devotions
```

### Sources

Scripture passages are taken from the **Bover-Cantera** *Sagrada Biblia* (BAC, 1947), and prayers and rubrics from traditional missals, breviaries, and devotionals listed in [`styles/biblio.bib`](styles/biblio.bib).
