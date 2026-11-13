# Setup (Linux/MacOS) at project repo root
## 1. Install and use Node.js 20 LTS
```
nvm install 20 && nvm use 20
```
## 2. install npm
```
npm install
```
# BATCH 1 (Identifier Renaming)
## 1. compile the original SimpleBank.sol into V1.sol
```
node src/main.js contracts/original/SimpleBank.sol --rename -o contracts/obfuscated/SimpleBank/V1.sol
```
## 2. generate variants in bulk
```npm run variants```

## 3. run all tests (equivalence + rename hard cases)
```npm test```

# BATCH 2 (Identifier Renaming, instruction insertion, opaque predicate)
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

# BATCH 3 (Identifier Renaming, instruction insertion, opaque predicate, control-flow flattening)
## 1. compile the original SimpleBank.sol into V2.sol
```
node src/main.js contracts/original/SimpleBank.sol --flatten -o tmp/flat.sol
node src/main.js contracts/original/SimpleBank.sol --flatten --flatten-encode xor -o tmp/flatx.sol
node src/main.js contracts/original/SimpleBank.sol --all -o contracts/obfuscated/SimpleBank/V3.sol
```
## 2. generate variants in bulk
```npm run variants```
## 3. run control-flow flattening tests only
```npx hardhat test --no-compile --grep "flattening"```
## 4. run all tests (equivalence + rename hard cases)
```npm test```

# BATCH 4 (add contracts, scenarios)
```
node src/main.js contracts/original/Voting.sol --all -o tmp/voting-all.sol
node src/main.js contracts/original/Escrow.sol --all --flatten-encode xor -o tmp/escrow-all.sol
npm run variants
npx hardhat test --no-compile --grep "Voting and Escrow"
npm test
```

# BATCH 5 (Evaluation of resilience)
## 1. Setup python virtual environment
```
python3 -m venv .venv
```
## 2. Get into python virtual environment
```
source .venv/bin/activate
```
## 3. Download required modules
```
pip install -r requirements.txt
```
## 5a (Evaluation of potency, stealth, cost and efficiency)
### 1. Run experiment (set with 5 seeds) 
```
EVAL_SEEDS=5 npm run eval:generate
npm run eval:metrics
npm run eval:gas
```
### 2. Generate results
```
npm run eval:aggregate
npm run eval:plot
```
## 5b (Evaluation of resilience)
### 1. Run experiment (set with 5 seeds) 
```
EVAL_SEEDS=5 npm run eval:generate
npm run eval:attacks
```
### 2. Generate results
```
npm run eval:aggregate
npm run eval:plot:resilience
```
## Full evaluation (potency, stealth, cost and efficiency)
### 1. Run experiment (set with 5 seeds) 
```
EVAL_SEEDS=5 npm run eval:generate
npm run eval
```
### 2. Generate results
```
npm run eval:aggregate
npm run eval:plot
npm run eval:plot:resilience
```