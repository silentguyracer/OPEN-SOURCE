#!/bin/bash
# ============================================================
# Script 5: Open Source Manifesto Generator
# Author: [Your Name] | Roll No: [Your Roll Number]
# Course: Open Source Software | VIT
# Description: Interactively asks the user three questions
#              and generates a personalised open source
#              philosophy statement, saved to a .txt file.
# ============================================================

# --- Aliases demonstration (as required by Unit 5 concepts) ---
# In a script, aliases require 'shopt -s expand_aliases' to work.
# They are shown here as a conceptual demonstration.
# In interactive shell use: alias today='date +%d\ %B\ %Y'
shopt -s expand_aliases
alias today='date "+%d %B %Y"'
alias greet='echo "Welcome to the Open Source Manifesto Generator"'

echo "================================================================"
greet
echo "================================================================"
echo ""
echo "  This tool will generate a personalised open source philosophy"
echo "  statement based on your answers to three questions."
echo ""
echo "  Your manifesto will be saved as a .txt file."
echo "----------------------------------------------------------------"
echo ""

# --- Interactive input using 'read' ---
# -p flag shows a prompt before waiting for input

read -p "  1. Name one open-source tool you use every day: " TOOL
echo ""

read -p "  2. In one word, what does 'freedom' mean to you? " FREEDOM
echo ""

read -p "  3. Name one thing you would build and share freely: " BUILD
echo ""

# --- Validate input: none of the fields should be empty ---
if [ -z "$TOOL" ] || [ -z "$FREEDOM" ] || [ -z "$BUILD" ]; then
    echo "  ERROR: All three fields are required. Please run the script again."
    exit 1
fi

# --- Capture date using alias defined above ---
DATE=$(today)

# --- Define output filename using current username ---
OUTPUT="manifesto_$(whoami).txt"

echo "----------------------------------------------------------------"
echo "  Generating your manifesto..."
echo "----------------------------------------------------------------"
echo ""

# --- Compose the manifesto using string concatenation and echo with >> ---
# Using > first to create/overwrite the file, then >> to append each paragraph

# Write header to file (overwrites any existing file)
echo "================================================================" > "$OUTPUT"
echo "  MY OPEN SOURCE MANIFESTO" >> "$OUTPUT"
echo "  Generated: $DATE" >> "$OUTPUT"
echo "  Author   : $(whoami)" >> "$OUTPUT"
echo "================================================================" >> "$OUTPUT"
echo "" >> "$OUTPUT"

# First paragraph: personal connection to open source tools
echo "Every day, I rely on $TOOL — a piece of software that someone built" >> "$OUTPUT"
echo "and chose to share with the world at no cost. That choice was not" >> "$OUTPUT"
echo "accidental. It was a statement: that knowledge, tools, and ideas" >> "$OUTPUT"
echo "belong to everyone who can use them." >> "$OUTPUT"
echo "" >> "$OUTPUT"

# Second paragraph: the meaning of freedom
echo "To me, freedom in software means $FREEDOM. The open source movement" >> "$OUTPUT"
echo "was built on exactly this idea — that when you give users the freedom" >> "$OUTPUT"
echo "to see, change, and share the code they depend on, you do not lose" >> "$OUTPUT"
echo "something. You build something larger than yourself." >> "$OUTPUT"
echo "" >> "$OUTPUT"

# Third paragraph: personal commitment
echo "One day, I intend to build $BUILD and release it freely. Not because" >> "$OUTPUT"
echo "it is required, but because I understand now what open source truly" >> "$OUTPUT"
echo "means: it is not just a licence. It is a philosophy — that the work" >> "$OUTPUT"
echo "we do is more valuable when others can stand on top of it." >> "$OUTPUT"
echo "" >> "$OUTPUT"

# Footer
echo "----------------------------------------------------------------" >> "$OUTPUT"
echo "  Written for the Open Source Audit | OSS NGMC Course | VIT    " >> "$OUTPUT"
echo "  Auditing: Linux Kernel (GPL v2)                               " >> "$OUTPUT"
echo "================================================================" >> "$OUTPUT"

# --- Confirm and display the saved manifesto ---
echo "  Manifesto saved to: $OUTPUT"
echo ""
echo "================================================================"

# Display the full file content using cat
cat "$OUTPUT"

echo ""
echo "================================================================"
echo "  Done. Share it — that is the open source way."
echo "================================================================"
