#!/bin/bash


set -e


read -rp "Enter requirement file path: " REQUIREMENT_FILE


if [ -z "$REQUIREMENT_FILE" ]; then
   echo "Error: No file path provided."
   exit 1
fi


if [ ! -f "$REQUIREMENT_FILE" ]; then
   echo "Error: File not found: $REQUIREMENT_FILE"
   exit 1
fi


# Derive plan file path: xxx_requirement.md -> xxx_plan.md
PLAN_FILE="${REQUIREMENT_FILE/_requirement.md/_plan.md}"


REQUIREMENT_CONTENT=$(cat "$REQUIREMENT_FILE")


PROMPT="Read the following requirement and extract all relevant information.


REQUIREMENT:
---
$REQUIREMENT_CONTENT
---


Based on this requirement, write a high-level plan that covers only high-level business rules.
Answer ALL of the following questions in the plan:


1. How many system involved? Tesu (lambda processor) / Skynet (django UI & report/audit DB) / 3rd party / Casino UI (FE) / FP API (update player data) etc.?
2. What does each system play in this request?
3. What data do we need?
4. Where to get the data?
  - Which sources? Databases or Drive files or maxwell events or what?
  - Which tables / tabs / columns / info?
  - Which filters?
5. What input do we receive?
6. What do we need to do with the input?
7. What output format is expected?
8. What do we need to do with the output?




Output the complete plan in markdown format only, with no additional commentary outside the plan."


echo "Processing: $REQUIREMENT_FILE"
claude -p "$PROMPT" > "$PLAN_FILE"


echo ""
echo "Claude finish"
echo "Plan written to: $PLAN_FILE"

