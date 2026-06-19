# Layers of a handler method (Rest API / Event bridge listener):
1. Data layer
2. Logic layer
3. Action layer
4. Response layer

# How human do a task:
## Data layer:
1. What data do we need?
2. Where to get the data?
   - Which sources? Databases or Drive file or maxwell events or what? 
   - Which tables / tabs / columns / info?
   - Which filters?
3. Write repositories
4. Call repositories functions in the handler

## Logic layer:
1. What is the input we have? = all data pass from data layers in handler
2. What information do we need as output? 
3. How to combine input to formulate the output?
4. What is the final output?
5. Write methods to produce output from input
6. Call the single method that receive all input & return the output in handler

## Action layer:
1. What actions do we need to do after we have all the data processed into the expected output?
2. What is the Body Format of the action (emit event bridge, call 3rd party API, call google drive, upload to s3 etc.)
3. Call each action one by one in the handler

## Response layer:
1. Is this API return response to Front-end?
2. If yes, what does the expected format FE prefer to receive?
3. Write buildResponseForXXX() method and return to Client
