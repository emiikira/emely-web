#!/bin/sh
# Rebuilds both CV PDFs from the HTML sources in this folder (needs google-chrome and the Poppins fonts).
# After that: pdftoppm -r 110 -f 1 -l 1 -png public/cv/<file>.pdf /tmp/cvp/<es|en> && python3 scripts/cv-thumbnail.py
# Keep section titles with little letter-spacing: wide tracking makes ATS parsers read "P E R F I L".
cd "$(dirname "$0")" || exit 1
chrome="${CHROME:-google-chrome}"
$chrome --headless --no-sandbox --disable-gpu --no-pdf-header-footer --print-to-pdf=../../public/cv/CV_Emely_Aponte_Tovar.pdf "file://$PWD/cv-es.html"
$chrome --headless --no-sandbox --disable-gpu --no-pdf-header-footer --print-to-pdf=../../public/cv/CV_Emely_Aponte_EN.pdf "file://$PWD/cv-en.html"
