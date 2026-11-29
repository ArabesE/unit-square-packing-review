# Keep local build timestamps reproducible and the published PDF intact.
export SOURCE_DATE_EPOCH := 1795866036
export FORCE_SOURCE_DATE := 1
.PHONY: all
all: manuscript-local.pdf

manuscript-local.pdf: manuscript.tex Makefile
	pdflatex -jobname=manuscript-local -halt-on-error -file-line-error -interaction=nonstopmode manuscript.tex
	pdflatex -jobname=manuscript-local -halt-on-error -file-line-error -interaction=nonstopmode manuscript.tex
	pdflatex -jobname=manuscript-local -halt-on-error -file-line-error -interaction=nonstopmode manuscript.tex
