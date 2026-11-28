# Use the verified source commit's timestamp for reproducible PDF metadata.
export SOURCE_DATE_EPOCH := 1795866036
export FORCE_SOURCE_DATE := 1
.PHONY: all
all: manuscript.pdf

manuscript.pdf: manuscript.tex references.bib Makefile
	pdflatex -halt-on-error -file-line-error -interaction=nonstopmode manuscript.tex
	bibtex manuscript
	pdflatex -halt-on-error -file-line-error -interaction=nonstopmode manuscript.tex
	pdflatex -halt-on-error -file-line-error -interaction=nonstopmode manuscript.tex
