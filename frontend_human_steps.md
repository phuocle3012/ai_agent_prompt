# Chain of thoughts:
## Idea verification:
1. What is the format of data that backend return?
2. How many actions (buttons) should we put into the UI?
3. What data will go with which action?

## Components split:
1. How many components should we have based on the input & actions?
2. Are all components be able to be lay flat in the parent page/component without multi-level deep?
3. Are all data be called at the page level yet? - If not, move to the page level.
4. Are all logic be executed at the page level, calling the interactors file? - If not, extract the logic. 

## UI css:
1. Is the UI component rules exist yet? - If not, create css rules for color, margin, padding, etc.
2. Is the button standardized yet? - If not, create component for primary button, secondary button, icon button, etc.
3. Is all the label standardized yet? - If not, create anchored-text with size, color, etc. props
4. Is all the input standardized yet? - If not, create select input, text input, multi-select input, checkbox-input components etc.
5. Is all the modal standardized yet? - If not, create showLoadingOverlay(), hideLoadingOverlay(), full-screen modal, partial modal, etc.
6. Is all table standardized yet? - If not, created grid-data-table, which using grid to make a table with sticky header, even-odd row color, etc.
7. Do all styles independent from the html? - If not, move all inline styles to separate css file.
8. Do all javascript/typescript code logic independently? - If not, move the js/ts logic into interactors

