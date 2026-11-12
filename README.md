# Setup
```
npm install
```

# BATCH 1
## 1. compile the original SimpleBank.sol
```
npm run obfuscate contracts/original/SimpleBank.sol --rename -o contracts/obfuscated/SimpleBank/V1.sol
```
## 2. generate variants in bulk
```npm run variants```

## 3. run all tests (equivalence + rename hard cases)
```npm test```


