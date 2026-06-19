# Chain of thoughts
## Feature design

## Technical design
# Code process
1. Write the highest level flow
```
const xxxHandler = () => {
    const xxxProps = getData1()
    const xxxProps = getData2()
    ....
    const xxxData = calculateXXXData(reportProps)
    sendXXXToYYY(xxxData)
    send...(xxxData)
    return {
        ....    
    }
}
```
2. Write interactor templates
```
const calculateData = () => {
 return {
   xxx: calculateXXX()
   yyy: calculateYYY()
   zzz: calculateZZZ()
 }
}
```
3. Write failed test for interactor
```
Test small function first
file: calculate_xxx.unit.test.ts
describe('Calculate XXX', () => {
...
})
```

```
Test bigest function after
file: calculate_data.unit.test.ts
describe('Calculate Data', () => {
...
})
```
4. Implement the code to make all the tests passed