#!/bin/bash

# Script to generate CV PDF from Typst source
# Usage: ./make-cv.sh [output-filename]

OUTPUT_FILE=${1:-"correia_dimitri_cv.pdf"}

echo "Generating DimDim CV PDF..."
typst compile dimdim-cv.typ "$OUTPUT_FILE"

if [ $? -eq 0 ]; then
    echo "✅ CV generated successfully: $OUTPUT_FILE"
else
    echo "❌ Error generating CV"
    exit 1
fi
