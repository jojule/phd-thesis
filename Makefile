##
##  PhD-Thesis
##  Coding of Wavelet-Transformed Images
##
##  Joonas Lehtinen
##  Turku Centre for Computer Science, 2005
##

TEXSRC=abstract.tex acknowledgements.tex book.tex chapter.tex codecs.tex conclusions.tex \
       introduction.tex papers.tex pubsummary.tex wavelet.tex

default: book.pdf

book.pdf: $(TEXSRC) references.bib paper-pages
	pdflatex book
	bibtex book
	pdflatex book
	pdflatex book

paper-pages:
	cd papers && bash generate-pages.sh

clean:
	rm -f book.log book.aux book.pdf book.toc book.blg book.bbl
	rm -f acknowledgements.aux
	rm -f thumb*
	rm -f *~
	rm -f papers/*-page*.pdf