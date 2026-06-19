#!/bin/bash


set -e


read -rp "Enter project folder path: " PROJECT_DIR


if [ -z "$PROJECT_DIR" ] || [ ! -d "$PROJECT_DIR" ]; then
   echo "Error: Project folder not found: $PROJECT_DIR"
   exit 1
fi


# Collect current project structure for Claude to analyse
FILE_LIST=$(find "$PROJECT_DIR/src" -type f | sort 2>/dev/null || echo "(no src folder found)")


PROMPT="You are a React + TypeScript project structure expert working directly in the project at $PROJECT_DIR (this is your current directory). Analyse the existing project and set up or improve the UI foundation following the rules below. Only create what is missing — do not overwrite files that already fulfil the rule.


Project root: $PROJECT_DIR


Existing source files:
$FILE_LIST


---


Rules to enforce (check each one, create only what is missing):


1. UI CSS VARIABLES
  - Does a global CSS file with design-token variables exist (colors, spacing, border-radius, font sizes)?
  - If not, create src/styles/variables.css with CSS custom properties covering: primary/secondary/danger/neutral colors, spacing scale (4px base), border-radius, font sizes, box-shadows.


2. BUTTON COMPONENTS
  - Do standardised button components exist?
  - If not, create src/components/ui/Button/Button.tsx with variants: primary, secondary, danger, ghost, icon. Include Button.module.css. Export from src/components/ui/index.ts.


3. INPUT COMPONENTS
  - Do standardised input components exist?
  - If not, create: TextInput, SelectInput, MultiSelectInput, CheckboxInput — each in src/components/ui/<Name>/<Name>.tsx with its own <Name>.module.css. Export all from src/components/ui/index.ts.


4. MODAL / OVERLAY COMPONENTS
  - Do standardised modal utilities exist?
  - If not, create:
    - src/components/ui/Modal/Modal.tsx — full-screen and partial variants (controlled by a 'size' prop: 'full' | 'partial').
    - src/components/ui/LoadingOverlay/LoadingOverlay.tsx — full-screen spinner overlay.
    - src/context/OverlayContext.tsx — React context exposing showLoadingOverlay() and hideLoadingOverlay().
    - Export all from src/components/ui/index.ts.


5. DATA TABLE COMPONENT
  - Does a standardised grid-based data table exist?
  - If not, create src/components/ui/DataTable/DataTable.tsx using CSS Grid (not <table>), with: sticky header, alternating even/odd row colors, configurable columns prop, DataTable.module.css. Export from src/components/ui/index.ts.


6. ANCHORED TEXT COMPONENT
  - Does a standardised AnchoredText component exist?
  - If not, create src/components/ui/AnchoredText/AnchoredText.tsx with props:
    - label: string — the displayed text
    - href: string — the link target
    - size: 'xs' | 'sm' | 'md' | 'lg' | 'xl' — maps to font sizes from variables.css
    - color: 'primary' | 'secondary' | 'danger' | 'neutral' | 'inherit' — maps to color tokens
    - weight: 'regular' | 'medium' | 'bold' (optional, default regular)
    - target: '_blank' | '_self' (optional, default _self)
    - disabled: boolean (optional) — renders as non-clickable muted text when true
  - Include AnchoredText.module.css. Export from src/components/ui/index.ts.


7. NO INLINE STYLES
  - Scan all existing .tsx / .jsx files for inline style={{ }} usage.
  - For each file found, move all inline styles into a co-located <ComponentName>.module.css file and replace style={{ }} with className={styles.xxx}.
  - Output the updated .tsx file AND the new .module.css file.


8. LOGIC IN INTERACTORS
  - Scan all existing .tsx / .jsx files for business logic mixed into the component body (data transforms, API calls, derived state calculations — not simple useState/useEffect wiring).
  - For each file found, extract the logic into a co-located <ComponentName>.interactor.ts file, expose it as plain functions or a custom hook, and import it back into the component.
9. SET UP HOME PAGE
  - Set up package json file to start project
  - The Home page show all UI components with usage example & documents
---


Create or modify these files directly in the project using your file tools — do not print file contents in your response. When you are done, give a short bullet-point summary of the files you created or modified."


echo "Analysing project and setting up structure..."

(cd "$PROJECT_DIR" && claude -p "$PROMPT" \
   --permission-mode acceptEdits \
   --allowedTools Read Write Edit Glob Grep)


echo ""
echo "Claude finished."
echo "Project structure updated at: $PROJECT_DIR"

