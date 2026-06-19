#!/bin/bash


set -e


read -rp "Enter high-level plan file path: " PLAN_FILE


if [ -z "$PLAN_FILE" ]; then
   echo "Error: No file path provided."
   exit 1
fi


if [ ! -f "$PLAN_FILE" ]; then
   echo "Error: File not found: $PLAN_FILE"
   exit 1
fi


PLAN_CONTENT=$(cat "$PLAN_FILE")


PROMPT="Read the following high-level plan.


HIGH-LEVEL PLAN:
---
$PLAN_CONTENT
---


Based on this plan, write the highest-level flow of the lambda handler, following this structure.
All repository classes and calculate/send/do methods are placeholders for the next implementation steps -
declare and call them, but do NOT implement their internals yet:


\`\`\`
const xxxHandler = () => {
    const xxxProps = new Repository1().getData1()
    const yyyProps = new Repository2().getData2()
    ....
    const xxxData = calculateXXXData(xxxProps, yyyProps)
    sendXXXToYYY(xxxData)
    doZZZ...(xxxData)
    doWWW...(xxxData)
    return {
        ....
    }
}
\`\`\`


After writing the handler, register the handler to server api or update to the start script (if its a build-time script).


Make the necessary code changes directly in this project."


echo "Processing: $PLAN_FILE"
claude -p "$PROMPT" --permission-mode acceptEdits


echo ""
echo "Claude finish"