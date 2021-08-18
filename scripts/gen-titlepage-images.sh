#!/bin/sh

SRCDIR=../uni-titlepage
DSTDIR=images
if [ ! -d ${SRCDIR} ]; then
    echo "Error: Cannot find source files." >&2
    exit 1
fi

if [ ! -d ${DSTDIR} ]; then
    echo "Error: Cannot find image destination." >&2
    exit 1
fi

convert_file () {
    local style file page
    style=$1
    shift
    file=titlepage-${style}
    if [ ! -r ${SRCDIR}/${file}.pdf ]; then
	echo "Error: Cannot find source \"${file}\".pdf." >&2
	exit 1
    fi
    while [ $# -ne 0 ]; do
	page=$1
	shift
	convert -flatten -density 72x72 ${SRCDIR}/${file}.pdf[$((page-1))] ${DSTDIR}/${file}-${page}.png
    done
}

convert_file DHBW 1
convert_file KOMAScript 3
convert_file Markus-1 3
convert_file Markus-2 3
convert_file Spacer 3
convert_file TU-DD 1
convert_file TU-HH 1
convert_file KIT 1
convert_file JT-Aufsaetze 1
convert_file JT-Geschichte 1
convert_file JT-Typography 1
convert_file WWUM 3
convert_file UKoLa 1
