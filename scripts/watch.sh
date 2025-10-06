#!/bin/bash

# Script to create the PDF when changes are detected

"$(dirname "$0")/make-cv.sh"
fswatch -o dimdim-cv.typ template/* assets/* | while read f; do
    "$(dirname "$0")/make-cv.sh"
    sleep 5 # To avoid too many re-runs
done
