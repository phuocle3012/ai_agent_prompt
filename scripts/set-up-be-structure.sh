#!/bin/bash


set -e


read -rp "Enter project folder path: " PROJECT_DIR


if [ -z "$PROJECT_DIR" ] || [ ! -d "$PROJECT_DIR" ]; then
   echo "Error: Project folder not found: $PROJECT_DIR"
   exit 1
fi


# Collect current project structure for Claude to analyse
FILE_LIST=$(find "$PROJECT_DIR/server" -type f | sort 2>/dev/null || echo "(no server folder found)")


PROMPT="You are a Node.js backend project structure expert working directly in the project at $PROJECT_DIR (this is your current directory). Analyse the existing project and set up or improve the server foundation following the rules below. Only create what is missing — do not overwrite files that already fulfil the rule.


Project root: $PROJECT_DIR


Existing server files:
$FILE_LIST


---


Rules to enforce (check each one, create only what is missing):

0. REFACTOR EXIST CODE
  - Does server.js exist inside src/ folder (of FE)
  - If yes, move it to server/ folder with the structure below

1. SERVER FOLDER
  - Does a Node.js server exist?
  - If not, set up a Node.js server in $PROJECT_DIR/server (same level as /src, which is the FE source root). Include a package.json with a start script and the necessary dependencies (e.g. express).


2. FOLDER STRUCTURE
  - Do the following empty folders exist under $PROJECT_DIR/server/src?
    - handlers/
    - interactors/
    - repositories/
  - If not, create them.


3. HELLO WORLD API
  - Does a hello world endpoint exist?
  - If not, create $PROJECT_DIR/server/src/handlers/hello-world-controller.js exposing a simple handler that returns a hello world response.


4. SERVER ENTRYPOINT
  - Does server.js exist at $PROJECT_DIR/server?
  - If not, create $PROJECT_DIR/server/server.js that starts an HTTP server and registers/exposes all APIs defined inside the handlers/ folder (including hello-world-controller.js).

---


Create or modify these files directly in the project using your file tools — do not print file contents in your response. When you are done, give a short bullet-point summary of the files you created or modified."


echo "Analysing project and setting up backend structure..."

(cd "$PROJECT_DIR" && claude -p "$PROMPT" \
   --permission-mode acceptEdits \
   --allowedTools Read Write Edit Glob Grep)


echo ""
echo "Claude finished."
echo "Backend structure updated at: $PROJECT_DIR/server"