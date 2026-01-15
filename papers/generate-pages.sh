#!/bin/bash

SOURCE=dlwic
PAGES=16
PAGE=1
while test $PAGE -le $PAGES ; do
  gs -dBATCH -dFirstPage=$PAGE -dLastPage=$PAGE -dNOPAUSE -sDEVICE=pdfwrite -sOutputFile=$SOURCE-page$PAGE.pdf $SOURCE.pdf
  PAGE=$[$PAGE + 1]
done

SOURCE=pdc
PAGES=9
PAGE=1
while test $PAGE -le $PAGES ; do
  gs -dBATCH -dFirstPage=$PAGE -dLastPage=$PAGE -dNOPAUSE -sDEVICE=pdfwrite -sOutputFile=$SOURCE-page$PAGE.pdf $SOURCE.pdf
  PAGE=$[$PAGE + 1]
done

SOURCE=gcwc
PAGES=5
PAGE=1
while test $PAGE -le $PAGES ; do
  gs -dBATCH -dFirstPage=$PAGE -dLastPage=$PAGE -dNOPAUSE -sDEVICE=pdfwrite -sOutputFile=$SOURCE-page$PAGE.pdf $SOURCE.pdf
  PAGE=$[$PAGE + 1]
done

SOURCE=vqspiht
PAGES=14
PAGE=1
while test $PAGE -le $PAGES ; do
  gs -dBATCH -dFirstPage=$PAGE -dLastPage=$PAGE -dNOPAUSE -sDEVICE=pdfwrite -sOutputFile=$SOURCE-page$PAGE.pdf $SOURCE.pdf
  PAGE=$[$PAGE + 1]
done

SOURCE=parsaga
PAGES=20
PAGE=1
while test $PAGE -le $PAGES ; do
  gs -dBATCH -dFirstPage=$PAGE -dLastPage=$PAGE -dNOPAUSE -sDEVICE=pdfwrite -sOutputFile=$SOURCE-page$PAGE.pdf $SOURCE.pdf
  PAGE=$[$PAGE + 1]
done
