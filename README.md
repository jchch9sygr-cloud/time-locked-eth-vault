# Time-Locked ETH Vault

A minimal Ethereum vault with time-locked withdrawals.

This project demonstrates a **clean protocol core** with a **small frontend** to interact with the contract.
The focus is on Solidity correctness, security patterns, and clear architecture — not UI complexity.

---

## Features

- ETH deposits with time-based lock
- Secure withdrawals (Checks–Effects–Interactions)
- Admin-controlled lock period
- Events for all state-changing actions
- Unit tests and invariant tests (Foundry)
- Minimal frontend (HTML + JS + ethers.js)

---

## Tech Stack

- Solidity (Vault contract)
- Foundry (testing & deployment)
- Anvil (local blockchain)
- ethers.js (frontend interaction)
- HTML / CSS / JavaScript (no framework)

---

## Project Structure

src/ Solidity contracts
test/ Unit & invariant tests
script/ Deployment scripts
frontend/ Minimal UI (HTML, JS, CSS)

---

## Usage (Local)

1. Start local chain  
   ```bash
   anvil

2. Deploy contract

forge script script/DeployTimeLockedVault.s.sol \
  --rpc-url http://127.0.0.1:8545 \
  --broadcast \
  --private-key <PRIVATE_KEY>


3. Open frontend

cd frontend
python3 -m http.server


4. Open browser

http://localhost:8000

---

Notes

The frontend is intentionally minimal.

All security rules are enforced on-chain.

This is a learning & demonstration project, not a production deployment.


