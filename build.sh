#!/bin/bash
# Build a self-contained, deploy-ready static site in dist/
# Originals are never touched: sips runs on copies inside dist/img.
set -e
HERE="$(cd "$(dirname "$0")" && pwd)"
SRC="$HERE/../../Ski Club Era 1936-1956/Photos 1936-1956"
DIST="$HERE/dist"

rm -rf "$DIST"; mkdir -p "$DIST/img"

# original filename -> web filename
copy(){ cp "$SRC/$1" "$DIST/img/$2"; sips -Z 1600 "$DIST/img/$2" >/dev/null; }

copy "Bovey from Kings Hill.jpg"      "bovey-from-kings-hill-1940.jpg"
copy "Clyde Knudler back to cam.jpg"  "clyde-knudler.jpg"
copy "Skier laying Down-funny.jpg"    "cut-run-with-tow-line.jpg"
copy "Mayor on Skiis.jpg"             "mayor-on-skis.jpg"
copy "Ed Schenck.jpg"                 "ed-schenck.jpg"
copy "Old Group Standing.jpg"         "group-of-seven.jpg"
copy "Setup Ski Shot.jpg"             "four-skiers-in-the-burn.jpg"
copy "Tobaggan.jpg"                   "rescue-toboggan.jpg"
copy "Bob Selzer.jpg"                 "bob-selzer.jpg"
copy "Robert Kenna.jpg"               "robert-kenna.jpg"

for f in index.html ski-train.html the-tow.html dedication.html the-club.html racing-and-patrol.html; do
  sed \
    -e 's#\.\./\.\./Ski%20Club%20Era%201936-1956/Photos%201936-1956/Bovey%20from%20Kings%20Hill\.jpg#img/bovey-from-kings-hill-1940.jpg#g' \
    -e 's#\.\./\.\./Ski%20Club%20Era%201936-1956/Photos%201936-1956/Clyde%20Knudler%20back%20to%20cam\.jpg#img/clyde-knudler.jpg#g' \
    -e 's#\.\./\.\./Ski%20Club%20Era%201936-1956/Photos%201936-1956/Skier%20laying%20Down-funny\.jpg#img/cut-run-with-tow-line.jpg#g' \
    -e 's#\.\./\.\./Ski%20Club%20Era%201936-1956/Photos%201936-1956/Mayor%20on%20Skiis\.jpg#img/mayor-on-skis.jpg#g' \
    -e 's#\.\./\.\./Ski%20Club%20Era%201936-1956/Photos%201936-1956/Ed%20Schenck\.jpg#img/ed-schenck.jpg#g' \
    -e 's#\.\./\.\./Ski%20Club%20Era%201936-1956/Photos%201936-1956/Old%20Group%20Standing\.jpg#img/group-of-seven.jpg#g' \
    -e 's#\.\./\.\./Ski%20Club%20Era%201936-1956/Photos%201936-1956/Setup%20Ski%20Shot\.jpg#img/four-skiers-in-the-burn.jpg#g' \
    -e 's#\.\./\.\./Ski%20Club%20Era%201936-1956/Photos%201936-1956/Tobaggan\.jpg#img/rescue-toboggan.jpg#g' \
    -e 's#\.\./\.\./Ski%20Club%20Era%201936-1956/Photos%201936-1956/Bob%20Selzer\.jpg#img/bob-selzer.jpg#g' \
    -e 's#\.\./\.\./Ski%20Club%20Era%201936-1956/Photos%201936-1956/Robert%20Kenna\.jpg#img/robert-kenna.jpg#g' \
    "$HERE/$f" > "$DIST/$f"
done

echo "Built $DIST"
