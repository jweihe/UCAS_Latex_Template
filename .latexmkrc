# Use XeLaTeX by default for Chinese typesetting
$pdf_mode = 5;
$xelatex = 'xelatex -file-line-error -halt-on-error -interaction=nonstopmode -synctex=1 %O %S';
$bibtex_use = 2;
$clean_ext = 'bbl nav out snm synctex.gz xdv run.xml bcf hd';
@default_files = ('main.tex');
