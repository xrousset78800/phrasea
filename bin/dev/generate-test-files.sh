#!/bin/bash

# Generates a diverse set of test files for Phrasea DAM testing
# Files are created in tmp/test-files/ at the project root
# Run with: dc run --rm dev bin/dev/generate-test-files.sh

set -e

OUTPUT_DIR="tmp/test-files"
mkdir -p "$OUTPUT_DIR" && cd "$OUTPUT_DIR"

echo "==> Images (ImageMagick)..."
convert -size 1920x1080 gradient:blue-red sample.jpg
convert -size 800x600 xc:transparent -fill '#3498db' -draw 'circle 400,300 400,100' sample.png
convert -size 1024x768 plasma:fractal sample.tif
convert -size 320x240 -delay 20 -loop 0 xc:red xc:blue xc:green sample.gif
convert -size 640x480 xc:white -fill black -pointsize 40 -annotate +50+240 'Test BMP' sample.bmp
convert -size 800x600 gradient:purple-yellow sample.webp
echo '<svg xmlns="http://www.w3.org/2000/svg" width="400" height="300"><rect width="100%" height="100%" fill="#e74c3c"/><text x="50%" y="50%" text-anchor="middle" fill="white" font-size="40">SVG Test</text></svg>' > sample.svg
convert -size 595x842 xc:white -fill black -pointsize 24 -annotate +50+100 'Test PDF' sample.pdf

echo "==> Audio (FFmpeg)..."
ffmpeg -f lavfi -i sine=frequency=440:duration=5 sample.wav  -y -loglevel quiet
ffmpeg -f lavfi -i sine=frequency=440:duration=5 sample.mp3  -y -loglevel quiet
ffmpeg -f lavfi -i sine=frequency=440:duration=5 sample.aac  -y -loglevel quiet
ffmpeg -f lavfi -i sine=frequency=440:duration=5 sample.aiff -y -loglevel quiet
ffmpeg -f lavfi -i sine=frequency=440:duration=5 sample.m4a  -y -loglevel quiet

echo "==> Vidéos (FFmpeg)..."
ffmpeg -f lavfi -i testsrc=duration=5:size=1280x720:rate=25 -f lavfi -i sine=frequency=440:duration=5 sample.mp4 -y -loglevel quiet
ffmpeg -f lavfi -i testsrc=duration=5:size=1280x720:rate=25 sample.avi -y -loglevel quiet
ffmpeg -f lavfi -i testsrc=duration=5:size=1280x720:rate=25 sample.mkv -y -loglevel quiet
ffmpeg -f lavfi -i testsrc=duration=5:size=1280x720:rate=25 sample.mov -y -loglevel quiet
ffmpeg -f lavfi -i testsrc=duration=5:size=640x480:rate=25  sample.mpg -y -loglevel quiet
ffmpeg -f lavfi -i testsrc=duration=5:size=1280x720:rate=25 sample.m4v -y -loglevel quiet

echo "==> Documents (LibreOffice)..."
echo 'Test document content for Phrasea DAM' > /tmp/test.txt
libreoffice --headless --convert-to docx /tmp/test.txt --outdir . > /dev/null 2>&1
libreoffice --headless --convert-to doc  /tmp/test.txt --outdir . > /dev/null 2>&1
libreoffice --headless --convert-to odt  /tmp/test.txt --outdir . > /dev/null 2>&1
printf 'Col1,Col2,Col3\nVal1,Val2,Val3\nVal4,Val5,Val6' > /tmp/test.csv
libreoffice --headless --convert-to xlsx /tmp/test.csv --outdir . > /dev/null 2>&1
libreoffice --headless --convert-to xls  /tmp/test.csv --outdir . > /dev/null 2>&1
libreoffice --headless --convert-to ods  /tmp/test.csv --outdir . > /dev/null 2>&1

echo ""
echo "==> Fichiers générés dans $OUTPUT_DIR :"
ls -lh
