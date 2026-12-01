MAIN = main
LATEXMK = latexmk

.PHONY: all pdf clean distclean zip

all: pdf

pdf:
	$(LATEXMK) $(MAIN).tex

clean:
	$(LATEXMK) -c $(MAIN).tex
	rm -f $(MAIN).bbl $(MAIN)-BSTcontrol.bib $(MAIN).xdv $(MAIN).synctex.gz missfont.log mfput.log

distclean: clean
	rm -f $(MAIN).pdf UCAS_Latex_Template.zip

zip: clean
	zip -r UCAS_Latex_Template.zip main.tex UCASReport.sty reference.bib .latexmkrc figures/ucas_logo.pdf figures/ucas_logo.png README.md LICENSE
