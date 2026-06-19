#!/bin/bash


set -e


read -rp "Enter interactors plan file path: " PLAN_FILE


if [ -z "$PLAN_FILE" ]; then
   echo "Error: No file path provided."
   exit 1
fi


if [ ! -f "$PLAN_FILE" ]; then
   echo "Error: File not found: $PLAN_FILE"
   exit 1
fi


read -rp "Enter high-level layer file path: " HIGH_LEVEL_FILE


if [ -z "$HIGH_LEVEL_FILE" ]; then
   echo "Error: No file path provided."
   exit 1
fi


if [ ! -f "$HIGH_LEVEL_FILE" ]; then
   echo "Error: File not found: $HIGH_LEVEL_FILE"
   exit 1
fi


PLAN_CONTENT=$(cat "$PLAN_FILE")
HIGH_LEVEL_CONTENT=$(cat "$HIGH_LEVEL_FILE")


PROMPT="Read the following interactors plan and the high-level layer it depends on.


PLAN:
---
$PLAN_CONTENT
---


HIGH-LEVEL LAYER:
---
$HIGH_LEVEL_CONTENT
---


The interactors below (calculateXXX, calculateYYY, calculateZZZ, etc.) are placeholders called from the high-level layer above.
Based on the plan and the high-level layer, implement these interactors following these steps:


1. Write interactor templates
\`\`\`
const calculateData = () => {
  return {
    xxx: calculateXXX()
    yyy: calculateYYY()
    zzz: calculateZZZ()
  }
}
\`\`\`


2. Write failed tests for the interactors.


Test the smallest function first:
\`\`\`
file: calculate_xxx.unit.test.ts
describe('Calculate XXX', () => {
...
})
\`\`\`


Test the biggest function last:
\`\`\`
file: calculate_data.unit.test.ts
describe('Calculate Data', () => {
...
})
\`\`\`


3. Implement the code to make all the tests pass.


Make the necessary code changes directly in this project."


echo "Processing: $PLAN_FILE (high-level layer: $HIGH_LEVEL_FILE)"
claude -p "$PROMPT" --permission-mode acceptEdits


echo ""
echo "Claude finish"