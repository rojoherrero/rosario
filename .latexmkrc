# Use LuaLaTeX by default (required for gregoriotex and fontspec)
$pdf_mode = 4;
$lualatex = 'lualatex -interaction=nonstopmode -halt-on-error %O %S';

# Keep all auxiliary and intermediate files inside build/
$out_dir = 'build';

# Allow finding styles/devocionario.sty from any latexmk invocation (e.g., VS Code)
ensure_path('TEXINPUTS', './styles//');
