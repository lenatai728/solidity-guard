# Setup
```
npm install
```

# BATCH 1
## 1. compile the original SimpleBank.sol into V1.sol
```
npm run obfuscate contracts/original/SimpleBank.sol --rename -o contracts/obfuscated/SimpleBank/V1.sol
```
## 2. generate variants in bulk
```npm run variants```

## 3. run all tests (equivalence + rename hard cases)
```npm test```

# BATCH 2
## 1. compile the original SimpleBank.sol into V2.sol
```
node src/main.js contracts/original/SimpleBank.sol --opaque --density high -o tmp/ins.sol && cat tmp/ins.sol
node src/main.js contracts/original/SimpleBank.sol --opaque --density high -o tmp/opq.sol && cat tmp/opq.sol
node src/main.js contracts/original/SimpleBank.sol --insert --opaque --rename -o contracts/obfuscated/SimpleBank/V2.sol
```
## 2. generate variants in bulk
```npm run variants```
## 3. run all tests (equivalence + rename hard cases)
```npm test```
