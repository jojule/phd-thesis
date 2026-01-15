#!/bin/bash

for FILE in Xv10 Xv12 Xv14 Xv16 Xv20 Xv24 Xv40 ; do
  echo "set output 'plot-$FILE.pdf'; set terminal pdf; set mytics 5 ; set grid mytics; set ytics 1; set grid ytics 0; plot [0:8] [-10:10] '$FILE' with steps lw 3 notitle; quit" | gnuplot
done

for FILE in x x-Xv10 x-Xv12 x-Xv14 x-Xv16 x-Xv20 x-Xv24 x-Xv40 ; do
  echo "set output 'plot-$FILE.pdf'; set terminal pdf; set mytics 5 ; set grid mytics; set ytics 1; set grid ytics 0; plot [0:8] [-10:10] '$FILE' with steps lw 3 notitle; quit" | gnuplot
done
