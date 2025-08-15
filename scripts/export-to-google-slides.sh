#!/bin/bash

# Script to export DevOps master course content to Google Slides format

# Define the content directory
CONTENT_DIR="../content/slides"

# Define the output directory for Google Slides
OUTPUT_DIR="../output/google-slides"

# Create output directory if it doesn't exist
mkdir -p "$OUTPUT_DIR"

# Function to convert markdown to Google Slides format
convert_to_google_slides() {
    local slide_file="$1"
    local slide_title=$(head -n 1 "$slide_file" | sed 's/# //')
    local slide_content=$(tail -n +2 "$slide_file")

    echo "Creating slide for: $slide_title"
    echo "Title: $slide_title" >> "$OUTPUT_DIR/slides.txt"
    echo "Content: $slide_content" >> "$OUTPUT_DIR/slides.txt"
    echo "----------------------------------------" >> "$OUTPUT_DIR/slides.txt"
}

# Loop through each markdown file in the content directory
for slide in "$CONTENT_DIR"/*.md; do
    convert_to_google_slides "$slide"
done

echo "Export completed. Check the slides in $OUTPUT_DIR/slides.txt"