#!/bin/bash

set -e

read -rp "Enter data folder path: " DATA_FOLDER

if [ -z "$DATA_FOLDER" ]; then
    echo "Error: No folder path provided."
    exit 1
fi

if [ ! -d "$DATA_FOLDER" ]; then
    echo "Error: Folder not found: $DATA_FOLDER"
    exit 1
fi

WIKI_DIR="$DATA_FOLDER/wiki"
mkdir -p "$WIKI_DIR"

# Collect all file paths in the data folder for Claude to read
FILE_LIST=$(find "$DATA_FOLDER" -type f ! -path "$WIKI_DIR/*" | sort)

if [ -z "$FILE_LIST" ]; then
    echo "Error: No files found in $DATA_FOLDER"
    exit 1
fi

echo "Found files:"
echo "$FILE_LIST"
echo ""

PROMPT="You are building a data wiki from existing source files in a codebase. Do NOT assume or hallucinate anything — only document what is explicitly present in the files.

The following files exist in the data folder: $DATA_FOLDER

$FILE_LIST

Tasks:
0. What is the data about?
1. What is the data format?
2. If not json, write script to convert data into json. (convert-data.js).
3. What information the wiki should provide to user?
4. Extract data then group data into meaningful & useful group using tag/label system.
5. Implement wiki page using existing project structure in the src/
6. Indexing data for full-text search.
7. Write API for full-text search.
8. Implement full-text search for the wiki page.


STRICT RULES:
- Only document what is explicitly present in the files. Do not invent fields, relationships, or behavior.
- If something is unclear, add it to an ## UNCLEAR section in the wiki markdown.
- If something conflicts between files, add it to a ## CONFLICT section in the wiki markdown.
"

(cd "$PROJECT_DIR" && claude -p "$PROMPT" \
   --permission-mode acceptEdits \
   --allowedTools Read Write Edit Glob Grep)


echo ""
echo "Claude finished."
echo "Wiki build for $DATA_FOLDER"